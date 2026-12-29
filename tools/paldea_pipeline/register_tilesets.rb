# frozen_string_literal: true
# Registers Tilesets 30..36 (PC2089_Urban .. PC2089_Interiors) into LA BASE DE SKY/Data/Tilesets.rxdata
# with exact RPG Maker XP passability (passages), overhead priority (priorities), and terrain_tags
# read directly from tools/paldea_pipeline/tileset_manifest.json.

require "json"

REPO = "/home/antigravity/pokemon-protocolo-cero"
LBDS = File.join(REPO, "LA BASE DE SKY")
MANIFEST_PATH = File.join(REPO, "tools/paldea_pipeline/tileset_manifest.json")

class Tone
  attr_accessor :red, :green, :blue, :gray
  def initialize(r = 0, g = 0, b = 0, a = 0); @red = r.to_f; @green = g.to_f; @blue = b.to_f; @gray = a.to_f; end
  def _dump(_d); [@red, @green, @blue, @gray].pack("EEEE"); end
  def self._load(s); new(*s.unpack("EEEE")); end
end

class Color
  attr_accessor :red, :green, :blue, :alpha
  def initialize(r = 0, g = 0, b = 0, a = 255); @red = r.to_f; @green = g.to_f; @blue = b.to_f; @alpha = a.to_f; end
  def _dump(_d); [@red, @green, @blue, @alpha].pack("EEEE"); end
  def self._load(s); new(*s.unpack("EEEE")); end
end

class Table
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
      val = z
      z = 0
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

module RPG
  class Tileset
    attr_accessor :id, :name, :tileset_name, :autotile_names, :panorama_name, :panorama_hue,
                  :fog_name, :fog_hue, :fog_opacity, :fog_blend_type, :fog_zoom, :fog_sx, :fog_sy,
                  :battleback_name, :passages, :priorities, :terrain_tags
    def initialize
      @id = 0; @name = ""; @tileset_name = ""
      @autotile_names = Array.new(7, "")
      @panorama_name = ""; @panorama_hue = 0
      @fog_name = ""; @fog_hue = 0; @fog_opacity = 64; @fog_blend_type = 0
      @fog_zoom = 200; @fog_sx = 0; @fog_sy = 0
      @battleback_name = ""
      @passages = Table.new(384)
      @priorities = Table.new(384)
      @priorities[0, 0, 0] = 5
      @terrain_tags = Table.new(384)
    end
  end
end

manifest = JSON.parse(File.read(MANIFEST_PATH))
ts_path = File.join(LBDS, "Data/Tilesets.rxdata")
tilesets = Marshal.load(File.binread(ts_path))

# Pad array up to max tileset ID cleanly with empty RPG::Tileset stubs if needed
max_id = manifest["tilesets"].keys.map(&:to_i).max
while tilesets.size <= max_id
  stub = RPG::Tileset.new
  stub.id = tilesets.size
  tilesets << stub
end

manifest["tilesets"].each do |sid, meta|
  id = sid.to_i
  h_tiles = meta["height_tiles"].to_i
  total_slots = 384 + h_tiles * 8

  ts = RPG::Tileset.new
  ts.id = id
  ts.name = meta["name"]
  ts.tileset_name = meta["tileset_name"]
  ts.autotile_names = ["", "", "", "", "", "", ""]
  ts.passages = Table.new(total_slots)
  ts.priorities = Table.new(total_slots)
  ts.terrain_tags = Table.new(total_slots)

  # Default slot 0 = transparent passable
  ts.passages[0, 0, 0] = 0
  ts.priorities[0, 0, 0] = 5

  meta["assets"].each do |_key, a|
    tx = a["tx"].to_i
    ty = a["ty"].to_i
    tw = a["tw"].to_i
    th = a["th"].to_i
    pass_mode = a["passable"].to_s
    over_rows = a["overhead_rows"].to_i
    ttag = a["terrain_tag"].to_i
    door_dx = a["door_dx"]

    (0...th).each do |ry|
      (0...tw).each do |rx|
        tid = 384 + (ty + ry) * 8 + (tx + rx)
        # Priority: top overhead_rows render ABOVE player so Ari walks behind roofs/lamps/treetops!
        prio = (ry < over_rows) ? 3 : 0
        # Passage bitmask: 0 = passable, 15 (0x0F) = blocked all 4 directions
        passage = case pass_mode
                  when "walk", "tall_grass", "top_over"
                    0
                  when "building"
                    # Top overhead_rows are passable behind the roof; doorway on bottom row is passable!
                    if ry < over_rows
                      0
                    elsif !door_dx.nil? && ry == th - 1 && (rx == door_dx.to_i || rx == door_dx.to_i - 1)
                      0
                    else
                      15
                    end
                  else
                    # "solid" / "water"
                    (ry < over_rows) ? 0 : 15
                  end

        ts.passages[tid, 0, 0] = passage
        ts.priorities[tid, 0, 0] = prio
        ts.terrain_tags[tid, 0, 0] = ttag
      end
    end
  end

  tilesets[id] = ts
  puts format("Registered TS %2d: %-30s (%d slots, %d assets)", id, ts.name, total_slots, meta["assets"].size)
end

File.binwrite(ts_path, Marshal.dump(tilesets))
puts "Saved #{ts_path} cleanly (#{tilesets.size - 1} tilesets)"
