# frozen_string_literal: true
# Shared Paldea 2089 Map Builder Library (Manifest-Backed RGSS1 .rxdata Generator)
# Lets every swarm Map Architect stamp named bespoke assets from tileset_manifest.json,
# tile seamless ground/road/water/grass areas, place living animated NPCs & patrol drones,
# wire bidirectional doors/route transfer events, and save valid MapXXX.rxdata files cleanly.

require "json"
require "fileutils"

module PaldeaBuilder
  REPO = "/home/antigravity/pokemon-protocolo-cero"
  LBDS = File.join(REPO, "LA BASE DE SKY")
  MANIFEST = JSON.parse(File.read(File.join(REPO, "tools/paldea_pipeline/tileset_manifest.json")))

  class ::Tone
    attr_accessor :red, :green, :blue, :gray
    def initialize(r = 0, g = 0, b = 0, a = 0); @red = r.to_f; @green = g.to_f; @blue = b.to_f; @gray = a.to_f; end
    def _dump(_d); [@red, @green, @blue, @gray].pack("EEEE"); end
    def self._load(s); new(*s.unpack("EEEE")); end
  end

  class ::Color
    attr_accessor :red, :green, :blue, :alpha
    def initialize(r = 0, g = 0, b = 0, a = 255); @red = r.to_f; @green = g.to_f; @blue = b.to_f; @alpha = a.to_f; end
    def _dump(_d); [@red, @green, @blue, @alpha].pack("EEEE"); end
    def self._load(s); new(*s.unpack("EEEE")); end
  end

  class ::Table
    attr_reader :xsize, :ysize, :zsize, :raw
    def initialize(x, y = 1, z = 1)
      @dim = z > 1 ? 3 : (y > 1 ? 2 : 1)
      @xsize = x; @ysize = y; @zsize = z
      @raw = Array.new(x * y * z, 0)
    end

    def [](x, y = 0, z = 0)
      return 0 if x < 0 || y < 0 || z < 0 || x >= @xsize || y >= @ysize || z >= @zsize
      @raw[z * (@xsize * @ysize) + y * @xsize + x]
    end

    def []=(x, y, z = 0, val = nil)
      if val.nil?
        val = z; z = 0
      end
      return if x < 0 || y < 0 || z < 0 || x >= @xsize || y >= @ysize || z >= @zsize
      @raw[z * (@xsize * @ysize) + y * @xsize + x] = val.to_i
    end

    def _dump(_d)
      [@dim, @xsize, @ysize, @zsize, @raw.size].pack("VVVVV") + @raw.pack("s*")
    end

    def self._load(s)
      t = allocate
      dim, x, y, z, _n = s.unpack("VVVVV")
      t.instance_variable_set(:@dim, dim)
      t.instance_variable_set(:@xsize, x)
      t.instance_variable_set(:@ysize, y)
      t.instance_variable_set(:@zsize, z)
      t.instance_variable_set(:@raw, s[20..-1].unpack("s*"))
      t
    end
  end

  module ::RPG
    class AudioFile
      attr_accessor :name, :volume, :pitch
      def initialize(name = "", volume = 100, pitch = 100); @name = name; @volume = volume; @pitch = pitch; end
    end

    class MoveCommand
      attr_accessor :code, :parameters
      def initialize(code = 0, parameters = []); @code = code; @parameters = parameters; end
    end

    class MoveRoute
      attr_accessor :repeat, :skippable, :list
      def initialize; @repeat = true; @skippable = false; @list = [MoveCommand.new]; end
    end

    class EventCommand
      attr_accessor :code, :indent, :parameters
      def initialize(code = 0, indent = 0, parameters = []); @code = code; @indent = indent; @parameters = parameters; end
    end

    class Event
      attr_accessor :id, :name, :x, :y, :pages
      def initialize(x = 0, y = 0); @id = 0; @name = ""; @x = x; @y = y; @pages = [Page.new]; end

      class Page
        attr_accessor :condition, :graphic, :move_type, :move_speed, :move_frequency,
                      :move_route, :walk_anime, :step_anime, :direction_fix,
                      :through, :always_on_top, :trigger, :list
        def initialize
          @condition = Condition.new
          @graphic = Graphic.new
          @move_type = 0; @move_speed = 3; @move_frequency = 3
          @move_route = MoveRoute.new
          @walk_anime = true; @step_anime = false; @direction_fix = false
          @through = false; @always_on_top = false; @trigger = 0
          @list = [EventCommand.new]
        end

        class Condition
          attr_accessor :switch1_valid, :switch2_valid, :variable_valid, :self_switch_valid,
                        :switch1_id, :switch2_id, :variable_id, :variable_value, :self_switch_ch
          def initialize
            @switch1_valid = false; @switch2_valid = false; @variable_valid = false; @self_switch_valid = false
            @switch1_id = 1; @switch2_id = 1; @variable_id = 1; @variable_value = 0; @self_switch_ch = "A"
          end
        end

        class Graphic
          attr_accessor :tile_id, :character_name, :character_hue, :direction, :pattern, :opacity, :blend_type
          def initialize
            @tile_id = 0; @character_name = ""; @character_hue = 0
            @direction = 2; @pattern = 0; @opacity = 255; @blend_type = 0
          end
        end
      end
    end

    class Map
      attr_accessor :tileset_id, :width, :height, :autoplay_bgm, :bgm, :autoplay_bgs, :bgs,
                    :encounter_list, :encounter_step, :data, :events
      def initialize(width, height, tileset_id = 30)
        @tileset_id = tileset_id; @width = width; @height = height
        @autoplay_bgm = false; @bgm = AudioFile.new
        @autoplay_bgs = false; @bgs = AudioFile.new("", 80)
        @encounter_list = []; @encounter_step = 30
        @data = Table.new(width, height, 3)
        @events = {}
      end
    end

    class MapInfo
      attr_accessor :name, :parent_id, :order, :expanded, :scroll_x, :scroll_y
      def initialize(name = "", parent_id = 0, order = 0)
        @name = name; @parent_id = parent_id; @order = order
        @expanded = false; @scroll_x = 0; @scroll_y = 0
      end
    end
  end

  class MapBuilder
    attr_reader :map, :id, :name, :parent_id

    def initialize(id:, name:, width:, height:, tileset_id:, parent_id: 0, bgm: nil)
      @id = id
      @name = name
      @parent_id = parent_id
      @w = width
      @h = height
      @ts_id = tileset_id
      @assets = MANIFEST.fetch("tilesets").fetch(tileset_id.to_s).fetch("assets")
      @map = RPG::Map.new(width, height, tileset_id)
      if bgm
        @map.autoplay_bgm = true
        @map.bgm = RPG::AudioFile.new(bgm, 85, 100)
      end
      @next_ev = 1
    end

    def asset_meta(key)
      @assets.fetch(key.to_s) { raise KeyError, "Unknown asset '#{key}' in TS #{@ts_id}" }
    end

    def tid_at(meta, rx, ry)
      384 + (meta["ty"] + ry) * 8 + (meta["tx"] + rx)
    end

    # Fill a rectangle by seamlessly repeating an asset's (tw x th) pattern on layer z
    def fill_tiled(key, x0 = 0, y0 = 0, w = @w, h = @h, z: 0)
      m = asset_meta(key)
      tw = m["tw"]; th = m["th"]
      (y0...(y0 + h)).each do |y|
        next if y < 0 || y >= @h
        (x0...(x0 + w)).each do |x|
          next if x < 0 || x >= @w
          @map.data[x, y, z] = tid_at(m, (x - x0) % tw, (y - y0) % th)
        end
      end
    end

    # Stamp a complete multi-tile asset (building, tree, prop, bridge, staircase) at (dx, dy) on layer z
    def place(key, dx, dy, z: 1)
      m = asset_meta(key)
      tw = m["tw"]; th = m["th"]
      (0...th).each do |ry|
        (0...tw).each do |rx|
          tx = dx + rx; ty = dy + ry
          next if tx < 0 || ty < 0 || tx >= @w || ty >= @h
          @map.data[tx, ty, z] = tid_at(m, rx, ry)
        end
      end
      m
    end

    # Stamp a horizontal row of repeating assets (fences, trees, cliffs, walls)
    def place_row(key, x0, y0, count, step_x: nil, z: 1)
      m = asset_meta(key)
      sx = step_x || m["tw"]
      count.times { |i| place(key, x0 + i * sx, y0, z: z) }
    end

    # Stamp a vertical column of repeating assets (trees, walls, cliffs)
    def place_col(key, x0, y0, count, step_y: nil, z: 1)
      m = asset_meta(key)
      sy = step_y || m["th"]
      count.times { |i| place(key, x0, y0 + i * sy, z: z) }
    end

    # Standard interior room shell (wall along top 3 rows + solid border walls + floor fill)
    def build_room(wall_key:, floor_key:, exit_x: nil, exit_map: nil, exit_tx: nil, exit_ty: nil)
      fill_tiled(floor_key, 0, 0, @w, @h, z: 0)
      # Top wall across full width (3 tiles tall)
      place_row(wall_key, 0, 0, (@w + 1) / 2, step_x: 2, z: 1)
      # Left & right dark wall strips along x=0 and x=w-1
      wm = asset_meta(wall_key)
      wall_tid = tid_at(wm, 0, 0)
      (0...@h).each do |y|
        @map.data[0, y, 1] = wall_tid
        @map.data[@w - 1, y, 1] = wall_tid
      end
      # Bottom border leaving 2-tile doorway at exit_x
      (1...(@w - 1)).each do |x|
        next if exit_x && (x == exit_x || x == exit_x + 1)
        @map.data[x, @h - 1, 1] = wall_tid
      end
      if exit_x && exit_map
        place("exit_mat", exit_x, @h - 2, z: 1)
        add_transfer("Salida", exit_x, @h - 1, exit_map, exit_tx, exit_ty, dir: 2)
        add_transfer("Salida", exit_x + 1, @h - 1, exit_map, exit_tx, exit_ty, dir: 2)
      end
    end

    # Add a living NPC or patrolling drone with optional dialogue stub (ready for script phase!)
    def add_npc(name, x, y, sprite, dir: 2, move_type: 0, text: nil, step_anime: false)
      ev = RPG::Event.new(x, y)
      ev.id = @next_ev
      ev.name = name
      p0 = ev.pages[0]
      p0.graphic.character_name = sprite
      p0.graphic.direction = dir
      p0.move_type = move_type # 0=fixed, 1=random wander
      p0.move_speed = 3
      p0.move_frequency = 2
      p0.step_anime = step_anime
      p0.trigger = 0 # Action Button
      if text
        cmds = []
        lines = Array(text)
        cmds << RPG::EventCommand.new(101, 0, [lines.first])
        lines[1..].each { |l| cmds << RPG::EventCommand.new(401, 0, [l]) }
        cmds << RPG::EventCommand.new(0, 0, [])
        p0.list = cmds
      end
      @map.events[@next_ev] = ev
      @next_ev += 1
      ev
    end

    # Add a player-touch transfer event (doorway, staircase, route border)
    def add_transfer(name, x, y, dest_map_id, dest_x, dest_y, dir: 2)
      ev = RPG::Event.new(x, y)
      ev.id = @next_ev
      ev.name = name
      p0 = ev.pages[0]
      p0.trigger = 1 # Player Touch
      p0.list = [
        RPG::EventCommand.new(201, 0, [0, dest_map_id, dest_x, dest_y, dir, 0]),
        RPG::EventCommand.new(0, 0, [])
      ]
      @map.events[@next_ev] = ev
      @next_ev += 1
      ev
    end

    # Add a building door transfer automatically computed from a placed building's door_dx!
    def add_door(name, bld_key, bx, by, dest_map_id, dest_x, dest_y, dir: 8)
      m = asset_meta(bld_key)
      door_x = bx + (m["door_dx"] || (m["tw"] / 2))
      door_y = by + m["th"] - 1
      add_transfer(name, door_x, door_y, dest_map_id, dest_x, dest_y, dir: dir)
    end

    def save!
      path = File.join(LBDS, format("Data/Map%03d.rxdata", @id))
      File.binwrite(path, Marshal.dump(@map))
      path
    end
  end
end
