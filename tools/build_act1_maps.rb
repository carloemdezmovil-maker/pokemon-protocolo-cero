#!/usr/bin/env ruby
# frozen_string_literal: true

#===============================================================================
# Pokémon: Protocolo Cero — Generador de Mapas .rxdata del Acto I (Neo-Vértex)
#===============================================================================
# Construye los 8 mapas binarios RGSS1 reales (Map080.rxdata..Map087.rxdata) y
# registra sus entradas en Data/MapInfos.rxdata preservando intactos los 74
# mapas base [001]..[075].
#
# Uso:
#   ruby tools/build_act1_maps.rb
#
# Todos los IDs de tiles se validan en tiempo de ejecución contra
# LA BASE DE SKY/Data/Tilesets.rxdata (passages, priorities, terrain_tags).
#===============================================================================

require "fileutils"

ROOT_DIR = File.expand_path("..", __dir__)
GAME_DIR = File.join(ROOT_DIR, "LA BASE DE SKY")
DATA_DIR = File.join(GAME_DIR, "Data")

require_relative "../tests/rgss_shim"

unless defined?(RPG::Tileset)
  module RPG
    class Tileset
      attr_accessor :id, :name, :tileset_name, :autotile_names, :panorama_name,
                    :panorama_hue, :fog_name, :fog_hue, :fog_opacity,
                    :fog_blend_type, :fog_zoom, :fog_sx, :fog_sy,
                    :battleback_name, :passages, :priorities, :terrain_tags
    end
  end
end

#===============================================================================
# Utilidades de Tabla RGSS1 y verificación de Tileset
#===============================================================================
module Act1MapBuilder
  # IDs de tiles reales verificados contra Data/Tilesets.rxdata y sus PNGs
  # (0% placeholders rojos; passability & terrain_tags verificados al vuelo).
  TILES = {
    outside: {
      tileset_id: 1,
      void:       384,  # negro sólido (pass=0x0f)
      border:     800,  # borde perimetral sólido (pass=0x0f)
      border_alt: 808,  # borde perimetral sólido 2 (pass=0x0f)
      wall:       2736, # fachada urbana moderna (pass=0x0f)
      wall_top:   2722, # cornisa edificio urbano (pass=0x0f)
      wall_win:   2737, # fachada con ventana (pass=0x0f)
      fence:      1681, # valla urbana sólida (pass=0x0f)
      ground:     385,  # terreno base transitable (pass=0x00)
      road:       658,  # calzada/plaza urbana transitable (pass=0x00)
      sidewalk_n: 650,  # acera borde norte transitable (pass=0x00)
      sidewalk_s: 666,  # acera borde sur transitable (pass=0x00)
      pave_a:     789,  # baldosa urbana A transitable (pass=0x00)
      pave_b:     790,  # baldosa urbana B transitable (pass=0x00)
      grass:      390   # hierba/encuentros salvajes (pass=0x40, terrain_tag=2)
    },
    factory: {
      tileset_id: 11,
      void:       465,  # borde negro sólido (pass=0x0f)
      wall:       425,  # panel industrial sólido (pass=0x0f)
      wall_alt:   429,  # panel industrial con conductos (pass=0x0f)
      wall_low:   449,  # zócalo metálico sólido (pass=0x0f)
      floor:      489,  # rejilla metálica transitable (pass=0x00)
      floor_alt:  493,  # hormigón industrial transitable (pass=0x00)
      mat_tech:   503,  # placa técnica amarilla transitable (pass=0x00)
      exit_mat:   515,  # alfombra roja de salida transitable (pass=0x00)
      terminal_a: 568,  # osciloscopio / consola (pass=0x0f)
      terminal_b: 570,  # consola análisis verde (pass=0x0f)
      crate:      574   # caja industrial sólida (pass=0x0f)
    },
    gyms: {
      tileset_id: 14,
      void:       384,  # negro sólido (pass=0x0f)
      wall:       401,  # muro técnico sólido (pass=0x0f)
      wall_alt:   402,  # muro técnico B sólido (pass=0x0f)
      wall_dark:  1424, # barrera/jaula azul oscuro sólida (pass=0x0f)
      pillar:     985,  # pilar sólido (pass=0x0f)
      floor:      442,  # suelo arena general transitable (pass=0x00)
      ring:       1078, # suelo ring eléctrico transitable (pass=0x00)
      ring_edge:  1097, # borde ring transitable (pass=0x00)
      accent:     1426, # pasillo metálico verdoso transitable (pass=0x00)
      carpet:     1515  # pasillo amarillo/dorado transitable (pass=0x00)
    },
    trainer_tower: {
      tileset_id: 20,
      void:       394,  # negro sólido (pass=0x0f)
      wall:       401,  # muro estadio cristal sólido (pass=0x0f)
      wall_low:   408,  # zócalo morado/gris sólido (pass=0x0f)
      server:     627,  # torre servidor sólida (pass=0x0f)
      server_top: 619,  # tope servidor sólida (pass=0x0f)
      barrier:    498,  # barrera/mostrador sólida (pass=0x8f)
      floor:      440,  # suelo azul limpio transitable (pass=0x00)
      floor_alt:  449,  # suelo azul oscuro transitable (pass=0x00)
      path:       656,  # pasarela dorada transitable (pass=0x00)
      path_alt:   666   # suelo dorado/centro transitable (pass=0x00)
    },
    underground: {
      tileset_id: 21,
      void:       384,  # negro/marco túnel sólido (pass=0x0f)
      wall_top:   385,  # muro superior túnel sólido (pass=0x0f)
      wall:       394,  # pared gris hormigón sólida (pass=0x0f)
      pillar:     452,  # poste/consola sólida (pass=0x0f)
      lamp:       428,  # baliza luminosa sólida (pass=0x0f)
      floor:      402,  # suelo túnel estándar transitable (pass=0x00)
      floor_cyan: 406,  # pasillo técnico cian transitable (pass=0x00)
      floor_red:  422,  # suelo óxido/ladrillo transitable (pass=0x00)
      floor_alt:  390   # suelo hormigón claro transitable (pass=0x00)
    },
    caves: {
      tileset_id: 6,
      wall:       1305, # roca/muro subterráneo sólido (pass=0x0f)
      wall_alt:   513,  # pared de canal sólida (pass=0x0f)
      floor:      1386, # pasarela refrigerada transitable (pass=0x00)
      floor_alt:  610,  # suelo de grava/roca transitable (pass=0x00)
      water:      48    # agua refrigerante (autotile 1, pass=0x0f, terrain_tag=7)
    }
  }.freeze

  # Canvas 3D para construir Table RGSS1 con @raw exacto:
  # índice plano = z * (width * height) + y * width + x
  class MapCanvas
    attr_reader :width, :height, :tileset_id, :raw

    def initialize(width, height, tileset_id)
      @width = width
      @height = height
      @tileset_id = tileset_id
      @raw = Array.new(width * height * 3, 0)
    end

    def idx(x, y, z)
      raise "Coordenada fuera de rango (#{x},#{y},#{z}) en #{@width}x#{@height}" if x < 0 || x >= @width || y < 0 || y >= @height || z < 0 || z >= 3
      z * (@width * @height) + y * @width + x
    end

    def set(x, y, tid, z = 0)
      @raw[idx(x, y, z)] = tid.to_i
    end

    def get(x, y, z = 0)
      @raw[idx(x, y, z)]
    end

    def fill_rect(x0, y0, x1, y1, tid, z = 0)
      (y0..y1).each do |y|
        (x0..x1).each do |x|
          set(x, y, tid, z)
        end
      end
    end

    def draw_border(tid, thickness = 1, z = 0)
      thickness.times do |t|
        fill_rect(t, t, @width - 1 - t, t, tid, z)
        fill_rect(t, @height - 1 - t, @width - 1 - t, @height - 1 - t, tid, z)
        fill_rect(t, t, t, @height - 1 - t, tid, z)
        fill_rect(@width - 1 - t, t, @width - 1 - t, @height - 1 - t, tid, z)
      end
    end

    def draw_building(x0, y0, x1, y1, top_tid:, wall_tid:, window_tid: nil, door_x: nil, floor_tid: nil)
      fill_rect(x0, y0, x1, y0, top_tid, 0)
      fill_rect(x0, y0 + 1, x1, y1, wall_tid, 0) if y1 > y0
      if window_tid && y1 > y0 + 1
        ((x0 + 1)..(x1 - 1)).step(2) do |wx|
          set(wx, y0 + 1, window_tid, 0)
        end
      end
      if door_x && floor_tid
        set(door_x, y1, floor_tid, 0)
      end
    end

    def to_table
      tbl = Table.new(@width, @height, 3)
      tbl.instance_variable_set(:@raw, @raw.dup)
      tbl
    end
  end

  # DSL ligero para ensamblar listas válidas de RPG::EventCommand (RGSS1)
  class CmdBuilder
    attr_reader :list

    def initialize
      @list = []
      @indent = 0
    end

    def cmd(code, *params)
      @list << RPG::EventCommand.new(code, @indent, params)
    end

    def comment(text)
      cmd(108, text.to_s)
    end

    def text(*lines)
      clean = lines.flatten.map(&:to_s).reject(&:empty?)
      return if clean.empty?
      # Divide en cuadros de máximo 3 líneas para lectura limpia en móvil/PC
      clean.each_slice(3) do |slice|
        cmd(101, slice[0])
        slice[1..].each { |l| cmd(401, l) }
      end
    end

    def script(code_str)
      lines = code_str.to_s.lines.map(&:rstrip).reject(&:empty?)
      return if lines.empty?
      cmd(355, lines[0])
      lines[1..].each { |l| cmd(655, l) }
    end

    def switch(id, value)
      cmd(121, id, id, value ? 0 : 1)
    end

    def var_set(id, value)
      cmd(122, id, id, 0, 0, value.to_i)
    end

    def var_add(id, value)
      cmd(122, id, id, 1, 0, value.to_i)
    end

    def self_switch(letter, value = true)
      cmd(123, letter.to_s, value ? 0 : 1)
    end

    def play_se(name, volume = 80, pitch = 100)
      cmd(250, RPG::AudioFile.new(name, volume, pitch))
    end

    def play_me(name, volume = 100, pitch = 100)
      cmd(249, RPG::AudioFile.new(name, volume, pitch))
    end

    def wait(frames)
      cmd(106, frames.to_i)
    end

    def tone(r, g, b, gray, frames)
      cmd(223, Tone.new(r, g, b, gray), frames.to_i)
    end

    def transfer(map_id, x, y, direction = 2, fade_type = 0)
      cmd(201, 0, map_id.to_i, x.to_i, y.to_i, direction.to_i, fade_type.to_i)
    end

    def if_script(expr, &block)
      cmd(111, 12, expr.to_s)
      @indent += 1
      block.call(self)
      cmd(0)
      @indent -= 1
      cmd(412)
    end

    def if_else_script(expr, on_true, on_false)
      cmd(111, 12, expr.to_s)
      @indent += 1
      on_true.call(self)
      cmd(0)
      @indent -= 1
      cmd(411)
      @indent += 1
      on_false.call(self)
      cmd(0)
      @indent -= 1
      cmd(412)
    end

    def choices(options, cancel_type: 0, &block)
      cmd(102, options, cancel_type)
      branches = {}
      yield(branches)
      options.each_with_index do |label, idx|
        cmd(402, idx, label)
        @indent += 1
        branches[idx]&.call(self)
        cmd(0)
        @indent -= 1
      end
      cmd(404)
    end

    def finalize
      @list << RPG::EventCommand.new(0, 0, [])
      @list
    end
  end

  # Constructor de eventos RPG::Event con múltiples páginas y condiciones limpias
  class EventBuilder
    def self.build(id, name, x, y, &block)
      ev = RPG::Event.new(x, y)
      ev.id = id
      ev.name = name
      ev.pages = []
      builder = new(ev)
      block.call(builder)
      ev.pages << RPG::Event::Page.new if ev.pages.empty?
      ev
    end

    def initialize(event)
      @event = event
    end

    def page(graphic: "", direction: 2, trigger: 0, through: false,
             switch1: nil, switch2: nil, variable: nil, self_switch: nil,
             step_anime: false, direction_fix: false, &block)
      pg = RPG::Event::Page.new
      pg.graphic.character_name = graphic.to_s
      pg.graphic.direction = direction
      pg.trigger = trigger
      pg.through = through
      pg.step_anime = step_anime
      pg.direction_fix = direction_fix

      if switch1
        pg.condition.switch1_valid = true
        pg.condition.switch1_id = switch1
      end
      if switch2
        pg.condition.switch2_valid = true
        pg.condition.switch2_id = switch2
      end
      if variable
        pg.condition.variable_valid = true
        pg.condition.variable_id = variable[0]
        pg.condition.variable_value = variable[1]
      end
      if self_switch
        pg.condition.self_switch_valid = true
        pg.condition.self_switch_ch = self_switch.to_s
      end

      cb = CmdBuilder.new
      block.call(cb) if block
      pg.list = cb.finalize
      @event.pages << pg
      pg
    end
  end

  # Helper de mapa completo
  class MapBuilder
    attr_reader :map_id, :name, :canvas, :events, :bgm

    def initialize(map_id, name, width, height, tileset_key, bgm_name: "", bgm_volume: 85, bgm_pitch: 100)
      @map_id = map_id
      @name = name
      @palette = TILES.fetch(tileset_key)
      @canvas = MapCanvas.new(width, height, @palette[:tileset_id])
      @events = {}
      @next_event_id = 1
      @bgm = bgm_name.empty? ? nil : RPG::AudioFile.new(bgm_name, bgm_volume, bgm_pitch)
    end

    def pal(key)
      @palette.fetch(key)
    end

    def add_event(name, x, y, &block)
      id = @next_event_id
      @next_event_id += 1
      ev = EventBuilder.build(id, name, x, y, &block)
      @events[id] = ev
      ev
    end

    def add_warp(name, x, y, dest_map, dest_x, dest_y, dir: 2, graphic: "FlechaSalida",
                 se: "Door exit", require_switch: nil, blocked_msg: nil)
      add_event(name, x, y) do |e|
        if require_switch && blocked_msg
          e.page(graphic: graphic, trigger: 1, through: true) do |c|
            c.text(*blocked_msg)
          end
          e.page(graphic: graphic, trigger: 1, through: true, switch1: require_switch) do |c|
            c.play_se(se, 80, 100)
            c.transfer(dest_map, dest_x, dest_y, dir, 0)
          end
        else
          e.page(graphic: graphic, trigger: 1, through: true) do |c|
            c.play_se(se, 80, 100)
            c.transfer(dest_map, dest_x, dest_y, dir, 0)
          end
        end
      end
    end

    def add_item_ball(name, x, y, item_sym, qty = 1)
      add_event(name, x, y) do |e|
        e.page(graphic: "Object ball", trigger: 0) do |c|
          c.if_script("pbItemBall(:#{item_sym}, #{qty})") do |ok|
            ok.self_switch("A", true)
          end
        end
        e.page(graphic: "", trigger: 0, through: true, self_switch: "A")
      end
    end

    def add_sign(name, x, y, *lines)
      add_event(name, x, y) do |e|
        e.page(graphic: "", trigger: 0) do |c|
          c.text(*lines)
        end
      end
    end

    def to_rpg_map
      m = RPG::Map.new(@canvas.width, @canvas.height)
      m.tileset_id = @canvas.tileset_id
      if @bgm
        m.autoplay_bgm = true
        m.bgm = @bgm
      end
      m.data = @canvas.to_table
      m.events = @events
      m
    end
  end

  #=============================================================================
  # MAPA 080 — Barrio Remache (Hub Subsuelo, 36×28, TS 1 Outside)
  #=============================================================================
  def self.build_map_080
    mb = MapBuilder.new(80, "Barrio Remache", 36, 28, :outside, bgm_name: "Game Corner", bgm_volume: 85, bgm_pitch: 85)
    c = mb.canvas

    # Base urbana transitable y bordes sólidos
    c.fill_rect(0, 0, 35, 27, mb.pal(:ground))
    c.draw_border(mb.pal(:border), 2)

    # Bulevar central Norte-Sur (x=16..20) y Avenida Este-Oeste (y=12..16)
    c.fill_rect(16, 2, 20, 25, mb.pal(:road))
    c.fill_rect(2, 12, 34, 16, mb.pal(:road))
    c.fill_rect(2, 12, 34, 12, mb.pal(:sidewalk_n))
    c.fill_rect(2, 16, 34, 16, mb.pal(:sidewalk_s))
    c.fill_rect(16, 12, 20, 16, mb.pal(:pave_a)) # Plaza central Remache (Fly: 18,14)

    # Accesos de warp transitables (Norte ascensor 18,2; Este callejón 34,14)
    c.fill_rect(17, 2, 19, 3, mb.pal(:pave_b))
    c.set(18, 2, mb.pal(:pave_b))
    c.fill_rect(32, 13, 34, 15, mb.pal(:road))

    # Edificio: Taller de Sora (Oeste-Norte: x=6..14, y=6..11, puerta en 10,11)
    c.draw_building(6, 6, 14, 11,
                    top_tid: mb.pal(:wall_top), wall_tid: mb.pal(:wall),
                    window_tid: mb.pal(:wall_win), door_x: 10, floor_tid: mb.pal(:pave_b))

    # Edificio: Puesto de Tía Rosario (Este-Sur: x=22..30, y=18..22, mostrador/acceso abierto al norte)
    c.draw_building(22, 19, 30, 23,
                    top_tid: mb.pal(:wall_top), wall_tid: mb.pal(:wall),
                    window_tid: mb.pal(:wall_win))
    c.fill_rect(22, 17, 30, 18, mb.pal(:pave_b))

    # Edificio: Bloque Residencial / Subestación (Este-Norte: x=24..31, y=5..9)
    c.draw_building(24, 5, 31, 9,
                    top_tid: mb.pal(:wall_top), wall_tid: mb.pal(:wall),
                    window_tid: mb.pal(:wall_win))

    # Zonas de encuentros salvajes callejeros (TerrainTag 2 = grass/390)
    # Zona A (Suroeste: x=3..13, y=18..24) y Zona B (Noreste: x=22..32, y=10..11)
    c.fill_rect(4, 18, 13, 24, mb.pal(:grass))
    c.fill_rect(23, 10, 31, 11, mb.pal(:grass))

    # Vallas urbanas decorativas
    c.fill_rect(4, 4, 14, 4, mb.pal(:fence))
    c.fill_rect(22, 4, 31, 4, mb.pal(:fence))

    # --- WARPS BIDIRECCIONALES ---
    mb.add_warp("Warp_TallerSora", 10, 11, 81, 10, 13, dir: 8, graphic: "doors3", se: "Door enter")
    mb.add_warp("Warp_CallejonSilicio", 34, 14, 82, 3, 11, dir: 6, graphic: "FlechaSalida", se: "Door exit")
    mb.add_warp("Warp_AscensorDistritoMedio", 18, 2, 84, 17, 21, dir: 8, graphic: "doors6", se: "Door slide")

    # --- EVENTOS CANÓNICOS ---
    # Cartel de bienvenida Barrio Remache
    mb.add_sign("Cartel_Remache", 15, 13,
      "BARRIO REMACHE — Subsuelo Analógico (Sector 09)",
      "Oeste: Taller de Sora | Este: Callejón del Silicio",
      "Norte: Ascensor al Distrito Medio (SYNAPSE)")

    # Tía Rosario (curación gratuita + diálogo)
    mb.add_event("Tia_Rosario", 26, 18) do |e|
      e.page(graphic: "NPC 16", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Tía Rosario: Trae para acá a tus compañeros, \\PN.",
                  "Un caldo caliente y un reinicio analógico curan",
                  "mejor que cualquier clínica de SYNAPSE.")
        c_ev.play_me("Pkmn healing", 100, 100)
        c_ev.script("$player.heal_party")
        c_ev.text("Tía Rosario: Listos al 100%. Y sin enviar ni un",
                  "solo byte de telemetría a la superficie.")
      end
    end

    # Dron Censo D1 (Decisión moral D1: aceptar/rechazar ORÁCULO Lite -> SW 203, VAR 213, VAR 209/210)
    mb.add_event("Dron_Censo_D1", 18, 9) do |e|
      e.page(graphic: "NPC 05", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Dron Censo SYNAPSE: Ciudadano sin chip detectado.",
                  "Se ofrece instalación gratuita de ORÁCULO Lite",
                  "para regularizar su perfil biométrico.")
        c_ev.choices(["Rechazar ORÁCULO Lite (Analógico)", "Aceptar registro Lite (SYNAPSE)"], cancel_type: 1) do |b|
          b[0] = proc do |sub|
            sub.switch(203, false)
            sub.var_add(209, 6)  # REP_SUBSUELO +6
            sub.var_add(213, 5)  # VAR_PERFIL_RIESGO +5
            sub.text("Dron Censo: Negativa registrada. Perfil de riesgo",
                     "elevado. Tránsito restringido al Subsuelo.")
            sub.self_switch("A", true)
          end
          b[1] = proc do |sub|
            sub.switch(203, true)
            sub.var_add(210, 6)  # REP_SYNAPSE +6
            sub.var_add(213, -3) # VAR_PERFIL_RIESGO -3
            sub.text("Dron Censo: Registro provisional emitido.",
                     "SYNAPSE agradece su cooperación actuarial.")
            sub.self_switch("A", true)
          end
        end
      end
      e.page(graphic: "NPC 05", direction: 2, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Dron Censo: Trámite biométrico archivado.",
                  "Mantenga la distancia de seguridad, ciudadano.")
      end
    end

    # Zeta (Colectivo Ruido Blanco)
    mb.add_event("Zeta_Remache", 21, 13) do |e|
      e.page(graphic: "NPC 02", direction: 4, trigger: 0) do |c_ev|
        c_ev.text("Zeta: ¿Sora ya te dio el Visor Analógico?",
                  "En el Callejón del Silicio al Este te esperan",
                  "nuestros técnicos. Rompe la predicción de ORÁCULO.")
      end
    end

    # El Chispas — SQ-1 (:q_lote_404, SW 240..243)
    mb.add_event("El_Chispas_SQ1", 23, 17) do |e|
      e.page(graphic: "NPC 14", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("El Chispas: Se me escapó un Trubbish raro del Lote 404",
                  "con precinto RFID. Se esconde tras las cajas",
                  "al este del puesto de Rosario. ¡Sácalo antes que SYNAPSE!")
        c_ev.switch(240, true)
        c_ev.script(<<~RUBY)
          ProtocoloCero::QuestLog.start(
            :q_lote_404,
            "Lote 404: El Perro sin Número",
            "Un Trubbish de Neo-Vértex con precinto RFID se esconde tras el puesto de Rosario.",
            "Localiza al Trubbish tras las cajas del puesto en Barrio Remache.",
            category: :side
          )
        RUBY
      end
      e.page(graphic: "NPC 14", direction: 2, trigger: 0, switch1: 240) do |c_ev|
        c_ev.text("El Chispas: Sigue buscando detrás del puesto de",
                  "Rosario, a la derecha. Escucharás el pitido RFID.")
      end
      e.page(graphic: "NPC 14", direction: 2, trigger: 0, switch1: 242) do |c_ev|
        c_ev.text("El Chispas: Gracias por ocuparte del Lote 404.",
                  "Aquí abajo nadie cuida de los Descartes salvo nosotros.")
      end
    end

    # Evento B de SQ-1: Hallazgo del Trubbish NV (form=2) tras el puesto de Rosario
    mb.add_event("SQ1_Trubbish_Lote404", 31, 20) do |e|
      e.page(graphic: "", trigger: 0, through: true)
      e.page(graphic: "Object ball", trigger: 0, switch1: 240) do |c_ev|
        c_ev.text("¡Bip... bip! Entre cajas aparece un Trubbish NV",
                  "cubierto de placas base con un precinto RFID.",
                  "Un Auditor de SYNAPSE ofrece 1.500 Cr. por él.")
        c_ev.switch(241, true)
        c_ev.script('ProtocoloCero::QuestLog.advance(:q_lote_404, "Decide: rescatar al Trubbish NV o entregarlo al auditor.")')
        c_ev.choices(["Rescatarlo y cortar el precinto (Trubbish NV)", "Entregarlo al Auditor (1.500 Cr. + Inhibidor)"], cancel_type: 1) do |b|
          b[0] = proc do |sub|
            sub.script(<<~RUBY)
              pkmn = Pokemon.new(:TRUBBISH, 8)
              pkmn.form = 2
              ProtocoloCero::Descarte.apply!(pkmn)
              pkmn.iv[:HP] = 31; pkmn.iv[:DEFENSE] = 31; pkmn.iv[:SPECIAL_DEFENSE] = 31
              pkmn.calc_stats
              pbAddPokemon(pkmn)
              $game_variables[209] += 6
              $game_switches[243] = true
              $game_switches[242] = true
              ProtocoloCero::QuestLog.complete(:q_lote_404, objective: "Trubbish NV rescatado y sin precinto RFID.")
            RUBY
            sub.text("Cortas el precinto con ayuda del visor de Sora.",
                     "¡Trubbish de Neo-Vértex (Descarte) se une a ti!")
          end
          b[1] = proc do |sub|
            sub.script(<<~RUBY)
              $player.money += 1500
              pbReceiveItem(:INHIBIDORSENAL, 1)
              $game_variables[210] += 5
              $game_variables[213] += 5
              $game_switches[243] = false
              $game_switches[242] = true
              ProtocoloCero::QuestLog.complete(:q_lote_404, objective: "Lote 404 devuelto al auditor por créditos y hardware.")
            RUBY
            sub.text("El Auditor deposita 1.500 créditos y te entrega",
                     "un Inhibidor de Señal confiscado.")
          end
        end
      end
      e.page(graphic: "", trigger: 0, through: true, switch1: 242)
    end

    # Berta — SQ-3 (:q_via_muerta, SW 248..251)
    mb.add_event("Berta_SQ3", 29, 13) do |e|
      e.page(graphic: "NPC 18", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Berta: Fui maquinista de la Línea 0 once años atrás.",
                  "En el vagón 03 sellado quedó la caja negra.",
                  "Recupérala y te daré mi Cable Enlace Analógico.")
        c_ev.switch(248, true)
        c_ev.script(<<~RUBY)
          ProtocoloCero::QuestLog.start(
            :q_via_muerta,
            "Vía Muerta, Último Tren",
            "Berta te pide recuperar la caja negra del vagón 03 en Línea 0.",
            "Entra en Línea 0 desde el Callejón del Silicio y abre el vagón 03.",
            category: :side
          )
        RUBY
      end
      e.page(graphic: "NPC 18", direction: 2, trigger: 0, switch1: 248) do |c_ev|
        c_ev.text("Berta: El acceso a Línea 0 está al fondo del",
                  "Callejón del Silicio. Ten cuidado con los Noibat.")
      end
      e.page(graphic: "NPC 18", direction: 2, trigger: 0, switch1: 250) do |c_ev|
        c_ev.text("Berta: Usa bien ese Cable Enlace Analógico.",
                  "Sirve para evolucionar Pokémon de intercambio sin red.")
      end
    end

    # Objetos en suelo
    mb.add_item_ball("Item_BateriaEstatica_080", 14, 15, :BATERIAESTATICA, 1)
    mb.add_item_ball("Item_Potion_080", 7, 23, :POTION, 2)

    mb
  end

  #=============================================================================
  # MAPA 081 — Taller de Sora Kuroda (20×16, TS 11 Factory)
  #=============================================================================
  def self.build_map_081
    mb = MapBuilder.new(81, "Taller de Sora", 20, 16, :factory, bgm_name: "Lab", bgm_volume: 90, bgm_pitch: 92)
    c = mb.canvas

    # Marco sólido y paredes superiores
    c.fill_rect(0, 0, 19, 15, mb.pal(:void))
    c.fill_rect(2, 1, 17, 2, mb.pal(:wall))
    c.fill_rect(6, 1, 13, 1, mb.pal(:wall_alt))
    c.fill_rect(2, 3, 17, 13, mb.pal(:floor))
    c.fill_rect(5, 8, 14, 11, mb.pal(:floor_alt)) # Tatami / zona sparring táctico
    c.set(10, 14, mb.pal(:exit_mat))              # Salida visual hacia [080]
    c.set(10, 13, mb.pal(:mat_tech))

    # Osciloscopios y mobiliario en pared norte (y=3, sólido)
    c.set(3, 3, mb.pal(:terminal_a))
    c.set(4, 3, mb.pal(:terminal_b))
    c.set(15, 3, mb.pal(:crate))
    c.set(16, 3, mb.pal(:crate))

    # Warp salida a [080] Barrio Remache (10,12)
    mb.add_warp("Warp_SalidaTaller", 10, 14, 80, 10, 12, dir: 2, graphic: "FlechaSalida", se: "Door exit")

    # Sora Kuroda (entrega :VISORANALOGICO, :PASEANALOGICO, combate tutorial 0 y mentoría 1)
    mb.add_event("Sora_Kuroda", 10, 6) do |e|
      # Página 1: antes de elegir inicial (SW 206 OFF)
      e.page(graphic: "trainer_VETERANO_LIGA", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Sora Kuroda: Bienvenido a Analógica Cero, \\PN.",
                  "Elige uno de los tres Pokémon descartados por",
                  "ORÁCULO sobre la mesa: Houndour, Timburr o Zorua.")
        c_ev.switch(201, true)
        c_ev.switch(205, true)
        c_ev.var_set(202, 30)
      end
      # Página 2: tras elegir inicial (SW 206 ON) -> entrega Visor + Pase + Tutorial Sora v0
      e.page(graphic: "trainer_VETERANO_LIGA", direction: 2, trigger: 0, switch1: 206) do |c_ev|
        c_ev.text("Sora Kuroda: Buena elección. Toma este Visor",
                  "Analógico sin antena y mi Pase Analógico para",
                  "cruzar los túneles de Línea 0.")
        c_ev.script(<<~RUBY)
          pbReceiveItem(:VISORANALOGICO, 1) unless $bag.has?(:VISORANALOGICO)
          pbReceiveItem(:PASEANALOGICO, 1) unless $bag.has?(:PASEANALOGICO)
          pbReceiveItem(:CHIPRUIDO, 1)
          $game_switches[207] = true
          $game_switches[230] = true
          $game_switches[231] = true
          $game_variables[204] = 60
          setBattleRule("canLose")
          TrainerBattle.start(:VETERANO_LIGA, "Sora", 0)
          $game_switches[230] = false
          $game_switches[231] = false
          $game_switches[208] = true
          $game_variables[202] = 50
        RUBY
        c_ev.text("Sora Kuroda: Recuerda esto: provocar un DESFASE",
                  "rompe el cálculo de SYNAPSE. Cuando ganes la",
                  "Copa Cortocircuito, vuelve para tu graduación.")
      end
      # Página 3: tras tutorial (SW 208 ON), antes de ganar Copa
      e.page(graphic: "trainer_VETERANO_LIGA", direction: 2, trigger: 0, switch1: 208) do |c_ev|
        c_ev.text("Sora Kuroda: Explora el Callejón del Silicio y",
                  "demuestra tu valía en la Arena «El Relé».",
                  "Cuando seas campeón, haremos el duelo de mentoría.")
      end
      # Página 4: tras ganar Copa (SW 218 ON) -> Mentoría Sora v1 -> SW 220
      e.page(graphic: "trainer_VETERANO_LIGA", direction: 2, trigger: 0, switch1: 218) do |c_ev|
        c_ev.text("Sora Kuroda: Campeón de El Relé... Es hora de tu",
                  "examen de graduación con mi emulador ORÁCULO.",
                  "¡Demuéstrame que dominas la Entropía!")
        c_ev.script(<<~RUBY)
          $player.heal_party
          $game_switches[120] = true
          won = TrainerBattle.start(:VETERANO_LIGA, "Sora", 1)
          $game_switches[120] = false
          if won
            $game_switches[220] = true
            $game_variables[202] = 90
          end
        RUBY
        c_ev.text("Sora Kuroda: Has superado mi prueba. Ya estás",
                  "listo para subir al Distrito Medio y desafiar",
                  "a Nadia Voss en el Estadio Nodo-7.")
      end
      # Página 5: tras graduación (SW 220 ON)
      e.page(graphic: "trainer_VETERANO_LIGA", direction: 2, trigger: 0, switch1: 220) do |c_ev|
        c_ev.text("Sora Kuroda: No dejes que SYNAPSE te convierta",
                  "en una fila más de su hoja de cálculo, \\PN.")
      end
    end

    # 3 Cápsulas de Iniciales (HOUNDOUR, TIMBURR, ZORUA Nv. 5 con SW 206)
    starters = [
      ["Capsula_Houndour", 8,  4, :HOUNDOUR, "Houndour (Siniestro/Fuego)", 1],
      ["Capsula_Timburr",  10, 4, :TIMBURR,  "Timburr (Lucha — evoluciona con Cable Enlace)", 2],
      ["Capsula_Zorua",    12, 4, :ZORUA,    "Zorua (Siniestro — Ilusión táctica)", 3]
    ]
    starters.each do |ev_name, sx, sy, species, label, var_val|
      mb.add_event(ev_name, sx, sy) do |e|
        e.page(graphic: "Object ball", trigger: 0) do |c_ev|
          c_ev.text("Cápsula analógica: #{label}, Nv. 5.",
                    "¿Quieres elegir a #{species.to_s.capitalize} como inicial?")
          c_ev.choices(["Elegir este Pokémon", "Mirar las otras cápsulas"], cancel_type: 2) do |b|
            b[0] = proc do |sub|
              sub.script(<<~RUBY)
                pbAddPokemon(:#{species}, 5)
                $game_variables[207] = #{var_val}
                $game_variables[202] = 40
                $game_switches[206] = true
                ProtocoloCero::FastQOL.ensure_pokevial! if defined?(ProtocoloCero::FastQOL)
              RUBY
              sub.text("¡Has elegido a #{species.to_s.capitalize}! Habla ahora",
                       "con Sora Kuroda para recibir tu Visor Analógico.")
            end
          end
        end
        e.page(graphic: "", trigger: 0, through: true, switch1: 206)
      end
    end

    # Terminal Analógica (Dificultad + Diario de Misiones + PC Local)
    mb.add_event("Terminal_Analogica", 4, 4) do |e|
      e.page(graphic: "", trigger: 0) do |c_ev|
        c_ev.text("TERMINAL ANALÓGICA LOCAL — Sin conexión SYNAPSE.",
                  "Selecciona un módulo del sistema:")
        c_ev.choices(["Cambiar Dificultad", "Abrir Diario de Contratos", "Acceder al PC", "Salir"], cancel_type: 4) do |b|
          b[0] = proc { |sub| sub.script("ProtocoloCero::Difficulty.choose_difficulty_prompt") }
          b[1] = proc { |sub| sub.script("ProtocoloCero::QuestLog.show_menu") }
          b[2] = proc { |sub| sub.script("pbPokeCenterPC") }
        end
      end
    end

    # Estación de curación médica
    mb.add_event("BioRegenerador_Sora", 6, 4) do |e|
      e.page(graphic: "Healing balls 1", trigger: 0) do |c_ev|
        c_ev.play_me("Pkmn healing", 100, 100)
        c_ev.script("$player.heal_party")
        c_ev.text("Bio-regenerador analógico completado.",
                  "Equipo restaurado al 100% sin telemetría.")
      end
    end

    mb
  end

  #=============================================================================
  # MAPA 082 — Callejón del Silicio (32×22, TS 21 Underground Path)
  #=============================================================================
  def self.build_map_082
    mb = MapBuilder.new(82, "Callejón del Silicio", 32, 22, :underground, bgm_name: "Game Corner", bgm_volume: 85, bgm_pitch: 95)
    c = mb.canvas

    # Túnel subterráneo con paredes sólidas y pasillo principal
    c.fill_rect(0, 0, 31, 21, mb.pal(:void))
    c.draw_border(mb.pal(:void), 1)
    c.fill_rect(1, 1, 30, 2, mb.pal(:wall_top))
    c.fill_rect(2, 3, 29, 19, mb.pal(:floor))

    # Pasillo central Este-Oeste (y=10..12) y acceso Sur a Arena El Relé (x=15..17)
    c.fill_rect(2, 10, 30, 12, mb.pal(:floor_red))
    c.fill_rect(15, 12, 17, 20, mb.pal(:floor_red))

    # Zona de conductos térmicos (suelo cian para encuentros Cave + repetidores)
    c.fill_rect(4, 14, 12, 18, mb.pal(:floor_cyan))
    c.fill_rect(19, 14, 27, 18, mb.pal(:floor_cyan))

    # Muros divisorios parciales de puestos de hardware
    c.fill_rect(4, 8, 12, 8, mb.pal(:wall))
    c.fill_rect(19, 8, 27, 8, mb.pal(:wall))
    c.set(13, 3, mb.pal(:lamp))
    c.set(18, 3, mb.pal(:lamp))

    # Warps bidireccionales
    mb.add_warp("Warp_VolverRemache", 2, 11, 80, 33, 14, dir: 4, graphic: "FlechaSalida", se: "Door exit")
    mb.add_warp("Warp_ArenaElRele", 16, 20, 83, 12, 17, dir: 8, graphic: "doors3", se: "Door enter")
    mb.add_warp("Warp_Linea0", 30, 11, 86, 3, 11, dir: 6, graphic: "FlechaSalida", se: "Door exit")

    # Kael Vance v0 (SW 230=true, VAR 204=55, canLose, TrainerBattle.start(:RIVAL_ORACULO, "Kael", 0))
    mb.add_event("Kael_Vance_082", 10, 11) do |e|
      e.page(graphic: "trainer_RIVAL_ORACULO", direction: 4, trigger: 0) do |c_ev|
        c_ev.text("Kael Vance: ¿Todavía con ese cacharro sin nube?",
                  "ORÁCULO v4 ya ha proyectado tu derrota en",
                  "cuatro turnos. Vamos a comprobar los datos.")
        c_ev.script(<<~RUBY)
          $game_switches[230] = true
          $game_variables[204] = 55
          setBattleRule("canLose")
          TrainerBattle.start(:RIVAL_ORACULO, "Kael", 0)
          $game_switches[230] = false
          $game_switches[210] = true
          $game_variables[202] = 60
        RUBY
        c_ev.text("Kael Vance: Interesante desviación estadística...",
                  "Nos veremos arriba, cuando consigas una licencia",
                  "real en la Plaza SYNAPSE.")
        c_ev.self_switch("A", true)
      end
      e.page(graphic: "", trigger: 0, through: true, self_switch: "A")
    end

    # Traficante de Firmware (Tienda Protocolo Cero)
    mb.add_event("Mercader_Firmware", 8, 5) do |e|
      e.page(graphic: "NPC 19", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Traficante: Hardware limpio, sin telemetría.",
                  "¿Qué módulo buscas hoy?")
        c_ev.script("pbPokemonMart([:INHIBIDORSENAL, :CHIPRUIDO, :BATERIAESTATICA, :POKEBALL, :POTION, :PARALYZEHEAL])")
      end
    end

    # Don Cosme — SQ-2 (:q_frecuencia_73, SW 244..247)
    mb.add_event("Don_Cosme_SQ2", 15, 5) do |e|
      e.page(graphic: "NPC 12", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Don Cosme: 7.3 MHz... la frecuencia del antiguo",
                  "Estadio Municipal. Un Murkrow NV bloquea el",
                  "repetidor del conducto sur. Límpialo por mí.")
        c_ev.switch(244, true)
        c_ev.script(<<~RUBY)
          ProtocoloCero::QuestLog.start(
            :q_frecuencia_73,
            "Frecuencia 7.3",
            "Don Cosme pide despejar el repetidor ocupado por un Murkrow de Neo-Vértex.",
            "Inspecciona el repetidor del conducto sureste en el Callejón del Silicio.",
            category: :contract
          )
        RUBY
      end
      e.page(graphic: "NPC 12", direction: 2, trigger: 0, switch1: 244) do |c_ev|
        c_ev.text("Don Cosme: El repetidor principal está en el",
                  "conducto sureste. Cuidado con las descargas.")
      end
      e.page(graphic: "NPC 12", direction: 2, trigger: 0, switch1: 245) do |c_ev|
        c_ev.text("Don Cosme: ¡Repetidor despejado! Te sueldo el",
                  "filtro de Escaneo Descarte. Zeta quiere la banda",
                  "7.3 para Ruido Blanco. ¿A quién se la entregas?")
        c_ev.choices(["Restaurar la señal para Don Cosme (MT Mofa)", "Desviar la banda a Zeta (Tutor Jugada Ciega)"], cancel_type: 1) do |b|
          b[0] = proc do |sub|
            sub.script(<<~RUBY)
              $game_variables[209] += 8
              pbReceiveItem(:TM12, 1)
              $game_switches[247] = true
              $game_switches[246] = true
              ProtocoloCero::QuestLog.complete(:q_frecuencia_73, objective: "Frecuencia 7.3 restaurada para el archivo de Don Cosme.")
            RUBY
            sub.text("Don Cosme: Gracias... vuelve a sonar la grada.",
                     "Recibes MT12 (Mofa) y el filtro Descarte.")
          end
          b[1] = proc do |sub|
            sub.script(<<~RUBY)
              $game_variables[212] += 10
              pbMoveTutorChoose(:JUGADACIEGA)
              $game_switches[247] = false
              $game_switches[246] = true
              ProtocoloCero::QuestLog.complete(:q_frecuencia_73, objective: "Frecuencia 7.3 desviada al Colectivo Ruido Blanco.")
            RUBY
            sub.text("Zeta: ¡Brutal! Medio distrito sin drones durante",
                     "diez minutos. Disfruta de Jugada Ciega.")
          end
        end
      end
      e.page(graphic: "NPC 12", direction: 2, trigger: 0, switch1: 246) do |c_ev|
        c_ev.text("Don Cosme: Tu Visor ya lleva el filtro 7.3.",
                  "Te ayudará a reconocer a los Descartes.")
      end
    end

    # Repetidor SQ-2 (encuentro garantizado Murkrow NV form=1 Descarte)
    mb.add_event("Repetidor_SQ2", 24, 16) do |e|
      e.page(graphic: "", trigger: 0, through: true)
      e.page(graphic: "Object ball", trigger: 0, switch1: 244) do |c_ev|
        c_ev.text("¡Chispazos de 7.3 MHz! Un Murkrow de Neo-Vértex",
                  "con plumaje de cobre defiende el repetidor.")
        c_ev.script(<<~RUBY)
          $game_switches[234] = true
          pkmn = Pokemon.new(:MURKROW, 10)
          pkmn.form = 1
          ProtocoloCero::Descarte.apply!(pkmn)
          WildBattle.start(pkmn)
          $game_switches[234] = false
          $game_switches[245] = true
          ProtocoloCero::QuestLog.advance(:q_frecuencia_73, "Repetidor despejado. Vuelve con Don Cosme para decidir el destino de la banda 7.3.")
        RUBY
      end
      e.page(graphic: "", trigger: 0, through: true, switch1: 245)
    end

    # Contacto Ruido Blanco (Zeta) — entrega :INHIBIDORSENAL y abre Línea 0 / El Relé
    mb.add_event("Zeta_Silicio", 23, 5) do |e|
      e.page(graphic: "NPC 02", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Zeta: Toma un Inhibidor de Señal y una Batería",
                  "Estática de parte de Ruido Blanco. Ya tienes",
                  "paso libre hacia El Relé y la Línea 0.")
        c_ev.script(<<~RUBY)
          pbReceiveItem(:INHIBIDORSENAL, 1)
          pbReceiveItem(:BATERIAESTATICA, 1)
          $game_switches[212] = true
          $game_switches[238] = true
          $game_variables[202] = 70
        RUBY
        c_ev.self_switch("A", true)
      end
      e.page(graphic: "NPC 02", direction: 2, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Zeta: Entra al sur para la Copa Cortocircuito en",
                  "«El Relé», o al este para explorar Línea 0.")
      end
    end

    # Corredor Brais (TrainerBattle.start(:CORREDOR_ANALOGICO, "Brais"))
    mb.add_event("Corredor_Brais", 8, 16) do |e|
      e.page(graphic: "trainer_CORREDOR_ANALOGICO", direction: 6, trigger: 0) do |c_ev|
        c_ev.text("Corredor Brais: Si no aguantas los conductos,",
                  "ni te acerques al ring de «El Relé». ¡Vamos!")
        c_ev.if_script('TrainerBattle.start(:CORREDOR_ANALOGICO, "Brais")') do |won|
          won.text("Brais: Buen ritmo. Tienes madera analógica.")
          won.self_switch("A", true)
        end
      end
      e.page(graphic: "trainer_CORREDOR_ANALOGICO", direction: 6, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Brais: En El Relé no valen las excusas.")
      end
    end

    # Objeto en suelo: :CHIPRUIDO
    mb.add_item_ball("Item_ChipRuido_082", 6, 17, :CHIPRUIDO, 1)
    mb.add_item_ball("Item_ParalyzeHeal_082", 26, 17, :PARALYZEHEAL, 2)

    mb
  end

  #=============================================================================
  # MAPA 083 — Arena Clandestina «El Relé» (24×20, TS 14 Gyms)
  #=============================================================================
  def self.build_map_083
    mb = MapBuilder.new(83, "Arena «El Relé»", 24, 20, :gyms, bgm_name: "Battle Frontier", bgm_volume: 85, bgm_pitch: 95)
    c = mb.canvas

    # Estructura interior de jaula Faraday y ring central
    c.fill_rect(0, 0, 23, 19, mb.pal(:void))
    c.fill_rect(2, 1, 21, 2, mb.pal(:wall))
    c.fill_rect(2, 3, 21, 17, mb.pal(:floor))
    c.fill_rect(5, 6, 18, 13, mb.pal(:ring))      # Ring central
    c.fill_rect(5, 6, 18, 6, mb.pal(:ring_edge))
    c.fill_rect(5, 13, 18, 13, mb.pal(:ring_edge))
    c.fill_rect(11, 14, 13, 18, mb.pal(:carpet))  # Acceso lobby (Fly: 12,16; Warp: 12,18)
    c.set(12, 18, mb.pal(:accent))

    # Pilares de jaula Faraday en las 4 esquinas del ring
    [[4, 5], [19, 5], [4, 14], [19, 14]].each { |px, py| c.set(px, py, mb.pal(:wall_dark)) }

    # Warp salida a [082] Callejón del Silicio (16,19)
    mb.add_warp("Warp_SalidaArena", 12, 18, 82, 16, 19, dir: 8, graphic: "FlechaSalida", se: "Door exit")

    # Estación de curación rápida
    mb.add_event("Curacion_Arena", 4, 16) do |e|
      e.page(graphic: "Healing balls 1", trigger: 0) do |c_ev|
        c_ev.play_me("Pkmn healing", 100, 100)
        c_ev.script("$player.heal_party")
        c_ev.text("Batería médica de El Relé: equipo curado.")
      end
    end

    # Don Rufino (organizador Copa Cortocircuito)
    mb.add_event("Don_Rufino", 12, 4) do |e|
      e.page(graphic: "NPC 15", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Don Rufino: Bienvenido a la Copa Cortocircuito.",
                  "Derrota a Tuerca, Lena y Bruno en el ring",
                  "para proclamarte campeón del Subsuelo.")
        c_ev.switch(214, true)
        c_ev.var_set(202, 80)
      end
    end

    # Ronda 1: Tuerca
    mb.add_event("Tuerca_R1", 7, 9) do |e|
      e.page(graphic: "trainer_CORREDOR_ANALOGICO", direction: 6, trigger: 0) do |c_ev|
        c_ev.text("Tuerca: Ronda 1 de la Copa Cortocircuito.",
                  "¡Sin visores ni algoritmos, solo instinto!")
        c_ev.if_script('TrainerBattle.start(:CORREDOR_ANALOGICO, "Tuerca")') do |won|
          won.switch(215, true)
          won.var_set(208, 1)
          won.script("$player.heal_party")
          won.text("Tuerca: ¡Bien jugado! Lena te espera en el ring.")
          won.self_switch("A", true)
        end
      end
      e.page(graphic: "trainer_CORREDOR_ANALOGICO", direction: 6, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Tuerca: Suerte contra Lena y Bruno, campeón.")
      end
    end

    # Ronda 2: Lena
    mb.add_event("Lena_R2", 16, 9) do |e|
      e.page(graphic: "trainer_CORREDOR_ANALOGICO", direction: 4, trigger: 0) do |c_ev|
        c_ev.text("Lena «Lente Roto»: Semifinal de la Copa.",
                  "Leamos el aire, sin porcentajes en la sien.")
        c_ev.if_script('TrainerBattle.start(:CORREDOR_ANALOGICO, "Lena")') do |won|
          won.switch(216, true)
          won.var_set(208, 2)
          won.script("$player.heal_party")
          won.text("Lena: Increíble lectura. Cuidado con Bruno:",
                   "lleva un chip pirata sobrecargado.")
          won.self_switch("A", true)
        end
      end
      e.page(graphic: "trainer_CORREDOR_ANALOGICO", direction: 4, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Lena: Bruno espera en el centro del ring.")
      end
    end

    # Final: Bruno «Mandíbula» (SW 230=true, SW 232=true, VAR 204=45 + Decisión D2)
    mb.add_event("Bruno_Final", 12, 8) do |e|
      e.page(graphic: "trainer_CORREDOR_ANALOGICO", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Bruno «Mandíbula»: Final de la Copa Cortocircuito.",
                  "Mi chip pirata predice cada golpe. ¡Necesito",
                  "este premio y nadie me lo va a quitar!")
        c_ev.script(<<~RUBY)
          $game_switches[230] = true
          $game_switches[232] = true
          $game_variables[204] = 45
          won = TrainerBattle.start(:CORREDOR_ANALOGICO, "Bruno")
          $game_switches[230] = false
          $game_switches[232] = false
          $game_switches[217] = true if won
          $game_switches[218] = true if won
          $game_variables[208] = 3 if won
        RUBY
        c_ev.if_script("$game_switches[217]") do |won|
          won.text("El chip pirata de Bruno echa chispas. La grada",
                   "exige saber qué harás con él (Decisión D2):")
          won.choices(["Perdonar a Bruno y destruir el chip", "Denunciar a Bruno ante la Comisión"], cancel_type: 1) do |b|
            b[0] = proc do |sub|
              sub.switch(219, true)
              sub.var_add(209, 8)
              sub.text("Rompes el chip pirata sin delatarlo.",
                       "El Subsuelo te respeta. Habla con Orduña.")
            end
            b[1] = proc do |sub|
              sub.switch(219, false)
              sub.var_add(211, 8)
              sub.text("Entregas el chip pirata como prueba oficial.",
                       "Habla con el Inspector Orduña junto a la salida.")
            end
          end
          won.self_switch("A", true)
        end
      end
      e.page(graphic: "trainer_CORREDOR_ANALOGICO", direction: 2, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Bruno: Has ganado limpio. Vuelve con Sora o",
                  "habla con el Inspector Orduña.")
      end
    end

    # Nico «el Ciego» — SQ-4 (:q_cuota_cero, SW 252..255)
    mb.add_event("Nico_ElCiego_SQ4", 7, 16) do |e|
      e.page(graphic: "NPC 20", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Nico «el Ciego»: Aposté todo contra ti y ahora",
                  "el Mercado Gris me exige un duelo de exhibición.",
                  "Si ganas provocando un DESFASE, perdonan mi deuda.")
        c_ev.switch(252, true)
        c_ev.script(<<~RUBY)
          ProtocoloCero::QuestLog.start(
            :q_cuota_cero,
            "Apuesta de Cuota Cero",
            "Los corredores del Mercado Gris exigen un duelo amañado o una victoria con DESFASE.",
            "Combate en El Relé: déjate ganar o vence provocando al menos 1 DESFASE.",
            category: :contract
          )
        RUBY
        c_ev.choices(["Aceptar combate de exhibición ahora", "Más tarde"], cancel_type: 2) do |b|
          b[0] = proc do |sub|
            sub.script(<<~RUBY)
              $game_switches[253] = true
              $game_switches[120] = true
              $game_variables[204] = 55
              setBattleRule("canLose")
              won = TrainerBattle.start(:CORREDOR_ANALOGICO, "Brais")
              $game_switches[120] = false
              desyncs = $game_variables[205].to_i
              if won && desyncs >= 1
                pbReceiveItem(:CHIPRUIDO, 1)
                pbReceiveItem(:BLACKSLUDGE, 1)
                $game_variables[209] += 8
                $game_switches[255] = true
                $game_switches[254] = true
                ProtocoloCero::QuestLog.complete(:q_cuota_cero, objective: "Cuota reventada con DESFASE. Nico libre.")
              elsif !won
                $player.money += 2000
                $game_variables[213] += 8
                $game_switches[255] = false
                $game_switches[254] = true
                ProtocoloCero::QuestLog.complete(:q_cuota_cero, objective: "Combate cedido. Deuda saldada y 2.000 Cr.")
              end
            RUBY
          end
        end
      end
      e.page(graphic: "NPC 20", direction: 2, trigger: 0, switch1: 254) do |c_ev|
        c_ev.text("Nico: Gracias por sacar mi cuello de esa deuda,",
                  "\\PN. No volveré a fiarme de un chip de cuotas.")
      end
    end

    # Inspector Ismael Orduña (entrega :LICENCIAPROVISIONAL tras SW 217)
    mb.add_event("Inspector_Orduna", 18, 16) do |e|
      e.page(graphic: "trainer_AUDITOR_CIRCUITO", direction: 4, trigger: 0) do |c_ev|
        c_ev.text("Inspector Ismael Orduña: Observo esta arena en",
                  "nombre de la Comisión. Gana la Copa y hablaremos",
                  "de tu autorización para el Distrito Medio.")
      end
      e.page(graphic: "trainer_AUDITOR_CIRCUITO", direction: 4, trigger: 0, switch1: 217) do |c_ev|
        c_ev.text("Inspector Ismael Orduña: Has ganado sin implante",
                  "ORÁCULO. Te expido la Licencia Provisional para",
                  "subir al Distrito Medio y competir en Nodo-7.")
        c_ev.script(<<~RUBY)
          pbReceiveItem(:LICENCIAPROVISIONAL, 1) unless $bag.has?(:LICENCIAPROVISIONAL)
          $game_switches[220] = true
        RUBY
        c_ev.self_switch("A", true)
      end
      e.page(graphic: "trainer_AUDITOR_CIRCUITO", direction: 4, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Inspector Orduña: Ya tienes tu Licencia Provisional.",
                  "El Estadio Nodo-7 te espera en el Distrito Medio.")
      end
    end

    mb
  end

  #=============================================================================
  # MAPA 084 — Distrito Medio / Acceso Nodo-7 (34×24, TS 1 Outside)
  #=============================================================================
  def self.build_map_084
    mb = MapBuilder.new(84, "Distrito Medio", 34, 24, :outside, bgm_name: "Cedolan City", bgm_volume: 85, bgm_pitch: 90)
    c = mb.canvas

    # Plaza corporativa limpia y bordes sólidos
    c.fill_rect(0, 0, 33, 23, mb.pal(:pave_a))
    c.draw_border(mb.pal(:border_alt), 2)

    # Avenida principal Norte-Sur (x=15..19) y transversal Este-Oeste (y=11..13)
    c.fill_rect(15, 2, 19, 22, mb.pal(:road))
    c.fill_rect(2, 11, 32, 13, mb.pal(:road))
    c.fill_rect(15, 16, 19, 18, mb.pal(:pave_b)) # Plaza central (Fly: 17,17)
    c.set(17, 2, mb.pal(:pave_b))                # Acceso Estadio Nodo-7
    c.set(17, 22, mb.pal(:pave_b))               # Acceso Ascensor Remache
    c.set(32, 12, mb.pal(:pave_b))               # Compuerta mantenimiento Canales [087]

    # Edificio Oeste: Clínica SYNAPSE (x=4..11, y=5..9)
    c.draw_building(4, 5, 11, 9,
                    top_tid: mb.pal(:wall_top), wall_tid: mb.pal(:wall),
                    window_tid: mb.pal(:wall_win))

    # Edificio Este: Sede Datos ORÁCULO (x=22..29, y=5..9)
    c.draw_building(22, 5, 29, 9,
                    top_tid: mb.pal(:wall_top), wall_tid: mb.pal(:wall),
                    window_tid: mb.pal(:wall_win))

    # Jardineras / techos verdes urbanos con encuentros salvajes (TerrainTag 2 = 390)
    c.fill_rect(4, 15, 12, 19, mb.pal(:grass))
    c.fill_rect(22, 15, 29, 19, mb.pal(:grass))

    # Warps bidireccionales
    mb.add_warp("Warp_BajarRemache", 17, 22, 80, 18, 3, dir: 2, graphic: "doors6", se: "Door slide")
    mb.add_warp("Warp_EstadioNodo7", 17, 2, 85, 12, 21, dir: 8, graphic: "doors6", se: "Door slide")
    mb.add_warp("Warp_CanalesMantenimiento", 32, 12, 87, 25, 11, dir: 4, graphic: "doors3", se: "Door enter")

    # Clínica SYNAPSE (Terminal de curación exterior)
    mb.add_event("Clinica_SYNAPSE", 8, 10) do |e|
      e.page(graphic: "Healing balls 1", trigger: 0) do |c_ev|
        c_ev.text("Terminal Médica SYNAPSE: Usuario sin implante.",
                  "Probabilidad estimada en Circuito 01: 3.1%.",
                  "Procediendo a restauración estándar.")
        c_ev.play_me("Pkmn healing", 100, 100)
        c_ev.script("$player.heal_party; $game_switches[221] = true")
      end
    end

    # Entrenador SYNAPSE: Iker
    mb.add_event("Iker_SYNAPSE", 15, 15) do |e|
      e.page(graphic: "trainer_CORREDOR_DATOS", direction: 6, trigger: 0) do |c_ev|
        c_ev.text("Corredor de Datos Iker: Anomalía detectada en",
                  "Plaza Financiera. Validando perfil en combate.")
        c_ev.if_script('TrainerBattle.start(:CORREDOR_DATOS, "Iker")') do |won|
          won.text("Iker: Telemetría perdida... informaré al Nodo.")
          won.self_switch("A", true)
        end
      end
      e.page(graphic: "trainer_CORREDOR_DATOS", direction: 6, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Iker: Anomalía registrada en el servidor.")
      end
    end

    # Analista SYNAPSE: Clara
    mb.add_event("Clara_SYNAPSE", 19, 10) do |e|
      e.page(graphic: "trainer_ANALISTA_SYNAPSE", direction: 4, trigger: 0) do |c_ev|
        c_ev.text("Analista Clara: Tu varianza supera el margen",
                  "tolerable de ORÁCULO. Recalibraremos ahora.")
        c_ev.if_script('TrainerBattle.start(:ANALISTA_SYNAPSE, "Clara")') do |won|
          won.text("Clara: Error del 14%. Inaceptable.")
          won.self_switch("A", true)
        end
      end
      e.page(graphic: "trainer_ANALISTA_SYNAPSE", direction: 4, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Clara: Reiniciando modelo de combate...")
      end
    end

    # Operador ORÁCULO: Marco
    mb.add_event("Marco_ORACULO", 15, 7) do |e|
      e.page(graphic: "trainer_OPERADOR_ORACULO", direction: 6, trigger: 0) do |c_ev|
        c_ev.text("Operador Marco: Control perimetral del Estadio",
                  "Nodo-7. Nadie pasa sin superar mi simulación.")
        c_ev.if_script('TrainerBattle.start(:OPERADOR_ORACULO, "Marco")') do |won|
          won.text("Marco: Acceso concedido. Nadia te observa.")
          won.self_switch("A", true)
        end
      end
      e.page(graphic: "trainer_OPERADOR_ORACULO", direction: 6, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Marco: La simulación recomienda cautela.")
      end
    end

    # Kael Vance v1 (RIVAL_ORACULO,Kael,1 — usa self_switch A para NO pisar SW 239 LOCK_FLY_SWITCH!)
    mb.add_event("Kael_Vance_084", 17, 5) do |e|
      e.page(graphic: "trainer_RIVAL_ORACULO", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Kael Vance: Has llegado hasta Nodo-7, \\PN.",
                  "Ahora estoy al 100% con ORÁCULO v4. No dejaré",
                  "que te estrelles contra Nadia Voss sin probarte.")
        c_ev.script(<<~RUBY)
          $game_switches[230] = true
          $game_variables[204] = 65
          won = TrainerBattle.start(:RIVAL_ORACULO, "Kael", 1)
          $game_switches[230] = false
          $game_switches[221] = true
          $game_variables[202] = 100 if won
        RUBY
        c_ev.if_script("$game_variables[202] >= 100") do |won|
          won.text("Kael Vance: Has vuelto a provocar un DESFASE...",
                   "Adelante. El Estadio Nodo-7 es todo tuyo.")
          won.self_switch("A", true)
        end
      end
      e.page(graphic: "trainer_RIVAL_ORACULO", direction: 2, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Kael Vance: Nadia Voss te espera dentro del",
                  "Estadio Nodo-7. No me decepciones.")
      end
    end

    # Tomás — SQ-5 (:q_turno_noche, SW 256..259)
    mb.add_event("Tomas_SQ5", 28, 12) do |e|
      e.page(graphic: "NPC 22", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Tomás: Un Bronzor de Neo-Vértex ha atascado la",
                  "válvula criogénica en los Canales al Este.",
                  "Sácalo vivo sin que Seguridad arruine mi beca.")
        c_ev.switch(256, true)
        c_ev.script(<<~RUBY)
          ProtocoloCero::QuestLog.start(
            :q_turno_noche,
            "Turno de Noche en Nodo-7",
            "Un Bronzor de Neo-Vértex atasca la válvula criogénica de los Canales.",
            "Cruza la compuerta Este a Canales de Refrigeración y despeja la válvula.",
            category: :side
          )
        RUBY
      end
      e.page(graphic: "NPC 22", direction: 2, trigger: 0, switch1: 256) do |c_ev|
        c_ev.text("Tomás: La compuerta de mantenimiento está justo",
                  "a mi derecha. Baja a los Canales de Refrigeración.")
      end
      e.page(graphic: "NPC 22", direction: 2, trigger: 0, switch1: 257) do |c_ev|
        c_ev.text("Tomás: ¡Válvula despejada! Pero hay una grieta...",
                  "¿Guardas el secreto o informas a Nadia Voss?")
        c_ev.choices(["Proteger la beca de Tomás (MT43 Voltiocambio)", "Informar a Nadia Voss (MT17 Protección)"], cancel_type: 1) do |b|
          b[0] = proc do |sub|
            sub.script(<<~RUBY)
              pbReceiveItem(:TM43, 1)
              $game_variables[209] += 6
              $game_switches[259] = true
              $game_switches[258] = true
              ProtocoloCero::QuestLog.complete(:q_turno_noche, objective: "Bronzor NV a salvo y beca de Tomás protegida.")
            RUBY
            sub.text("Tomás: Gracias... Toma MT43 (Voltiocambio).")
          end
          b[1] = proc do |sub|
            sub.script(<<~RUBY)
              pbReceiveItem(:TM17, 1)
              $game_variables[211] += 6
              $game_variables[210] += 4
              $game_switches[259] = false
              $game_switches[258] = true
              ProtocoloCero::QuestLog.complete(:q_turno_noche, objective: "Fuga reportada a Nadia Voss; seguridad restaurada.")
            RUBY
            sub.text("Nadia (intercom): Evitaste un colapso térmico.",
                     "Toma MT17 (Protección) del armario técnico.")
          end
        end
      end
      e.page(graphic: "NPC 22", direction: 2, trigger: 0, switch1: 258) do |c_ev|
        c_ev.text("Tomás: La compuerta hacia los Canales queda abierta",
                  "como atajo permanente para ti.")
      end
    end

    mb.add_item_ball("Item_BateriaEstatica_084", 26, 20, :BATERIAESTATICA, 2)

    mb
  end

  #=============================================================================
  # MAPA 085 — Estadio Nodo-7 / 1ª Líder Nadia Voss (24×24, TS 20 Trainer Tower)
  #=============================================================================
  def self.build_map_085
    mb = MapBuilder.new(85, "Estadio Nodo-7", 24, 24, :trainer_tower, bgm_name: "Gym", bgm_volume: 90, bgm_pitch: 88)
    c = mb.canvas

    # Base de estadio tecnológico vacío con torres de servidores en los flancos
    c.fill_rect(0, 0, 23, 23, mb.pal(:void))
    c.fill_rect(2, 1, 21, 2, mb.pal(:wall))
    c.fill_rect(2, 3, 21, 21, mb.pal(:floor))
    c.fill_rect(10, 4, 14, 22, mb.pal(:path))     # Pasillo central hacia Nadia
    c.fill_rect(8, 3, 16, 7, mb.pal(:path_alt))   # Tarima de Líder Nadia Voss
    c.set(12, 22, mb.pal(:floor_alt))             # Salida a [084]

    # Torres de servidores flanqueando las gradas vacías
    (4..18).step(3) do |sy|
      c.set(3, sy, mb.pal(:server_top))
      c.set(3, sy + 1, mb.pal(:server))
      c.set(20, sy, mb.pal(:server_top))
      c.set(20, sy + 1, mb.pal(:server))
    end

    # Warp salida a [084] Distrito Medio (17,3)
    mb.add_warp("Warp_SalidaEstadio", 12, 22, 84, 17, 3, dir: 2, graphic: "FlechaSalida", se: "Door exit")

    # Comisario de Pista (consejos tácticos + Batería Estática)
    mb.add_event("Comisario_Nodo7", 9, 20) do |e|
      e.page(graphic: "NPC 15", direction: 6, trigger: 0) do |c_ev|
        c_ev.text("Comisario de Circuito: Bienvenido al Estadio",
                  "Nodo-7. Nadia Voss domina Eléctrico y Acero.",
                  "Inyecta ruido en las 3 consolas o desafíala.")
        c_ev.script("pbReceiveItem(:BATERIAESTATICA, 1)")
        c_ev.self_switch("A", true)
      end
      e.page(graphic: "NPC 15", direction: 6, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Comisario: Provocar un DESFASE apaga el Campo",
                  "Eléctrico de Nadia Voss. ¡Mucha suerte!")
      end
    end

    # 3 Consolas de Telemetría (SW 235, SW 236, SW 237)
    [
      ["Consola_NodoAlfa",  6,  16, 235, "Nodo Alfa"],
      ["Consola_NodoBeta",  17, 16, 236, "Nodo Beta"],
      ["Consola_NodoGamma", 12, 11, 237, "Nodo Gamma"]
    ].each do |cname, cx, cy, sw_id, label|
      mb.add_event(cname, cx, cy) do |e|
        e.page(graphic: "Object ball", trigger: 0) do |c_ev|
          c_ev.play_se("Computer open", 80, 100)
          c_ev.switch(sw_id, true)
          c_ev.text("[VISOR ANALÓGICO] Paquetes de entropía inyectados",
                    "en #{label}. Telemetría del estadio degradada.")
        end
        e.page(graphic: "", trigger: 0, through: true, switch1: sw_id)
      end
    end

    # JEFA DEL ACTO 1: Líder Nadia Voss (LIDER_ORACULO,Nadia)
    mb.add_event("Lider_Nadia_Voss", 12, 5) do |e|
      e.page(graphic: "trainer_LIDER_ORACULO", direction: 2, trigger: 0) do |c_ev|
        c_ev.text("Nadia Voss: Un estadio vacío para miles de",
                  "personas... ORÁCULO prometió seguridad absoluta.",
                  "Veamos si tu estilo analógico rompe el 99.4%.")
        c_ev.script(<<~RUBY)
          $game_switches[230] = true
          $game_variables[204] = 70
          setBattleRule("terrain", :Electric)
          won = TrainerBattle.start(:LIDER_ORACULO, "Nadia")
          $game_switches[230] = false
          if won
            $player.badges[0] = true
            $game_switches[223] = true
            $game_switches[224] = true
            $game_variables[202] = 110
          end
        RUBY
        c_ev.if_script("$game_switches[223]") do |won|
          won.play_me("Badge get", 100, 100)
          won.text("¡Has obtenido la Insignia Nodo del 1er Circuito!",
                   "Nadia Voss: Has demostrado que la entropía real",
                   "no cabe en una tabla. Decisión D3: Registro Descarte.")
          won.choices(["Exigir que Nadia libere el Registro Descarte", "Aceptar el pacto gradual de auditoría"], cancel_type: 1) do |b|
            b[0] = proc do |sub|
              sub.switch(225, true)
              sub.var_add(209, 10)
              sub.text("Nadia Voss: Publicaré los expedientes hoy mismo,",
                       "aunque el Consejo de SYNAPSE me sancione.")
            end
            b[1] = proc do |sub|
              sub.switch(225, false)
              sub.var_add(211, 8)
              sub.text("Nadia Voss: Iniciaremos una auditoría formal",
                       "con el Inspector Orduña. Gracias por tu temple.")
            end
          end
          won.text("[HOLOGRAMA — ELENA MOREAU]: Fascinante, \\PN.",
                   "Has roto el Nodo-7. El Segundo Circuito te",
                   "espera en la Fundición de Mateo Cinder.")
          won.switch(226, true)
          won.switch(227, true)
          won.var_set(201, 2)
          won.var_set(202, 120)
        end
      end
      e.page(graphic: "trainer_LIDER_ORACULO", direction: 2, trigger: 0, switch1: 223) do |c_ev|
        c_ev.text("Nadia Voss: Tu victoria ya está en toda la red.",
                  "Prepárate para la Fundición Cinder (Acto II).")
      end
    end

    # Holograma de Elena Moreau (aparece tras derrotar a Nadia)
    mb.add_event("Holograma_Elena", 12, 8) do |e|
      e.page(graphic: "", trigger: 0, through: true)
      e.page(graphic: "trainer_DIRECTOR_SYNAPSE", direction: 2, trigger: 0, switch1: 226) do |c_ev|
        c_ev.text("Elena Moreau (Holograma): La entropía humana es",
                  "una variable fascinante. Demuestra que no fue",
                  "suerte en el Segundo Circuito.")
      end
    end

    mb
  end

  #=============================================================================
  # MAPA 086 — Línea 0 / Metro Abandonado (34×22, TS 21 Underground Path)
  #=============================================================================
  def self.build_map_086
    mb = MapBuilder.new(86, "Línea 0", 34, 22, :underground, bgm_name: "Cave", bgm_volume: 85, bgm_pitch: 90)
    c = mb.canvas

    # Túnel largo de metro abandonado (encuentros Cave/CaveNight en todo el mapa)
    c.fill_rect(0, 0, 33, 21, mb.pal(:void))
    c.draw_border(mb.pal(:void), 1)
    c.fill_rect(1, 1, 32, 2, mb.pal(:wall_top))
    c.fill_rect(2, 3, 31, 19, mb.pal(:floor))

    # Vías centrales (suelo cian técnico) y andén norte/sur (suelo hormigón)
    c.fill_rect(2, 9, 32, 13, mb.pal(:floor_cyan))
    c.fill_rect(6, 4, 27, 7, mb.pal(:floor_alt))
    c.fill_rect(6, 15, 27, 18, mb.pal(:floor_red))

    # Columnas estructurales del andén
    [8, 16, 24].each do |px|
      c.set(px, 8, mb.pal(:wall))
      c.set(px, 14, mb.pal(:wall))
    end

    # Warps bidireccionales
    mb.add_warp("Warp_VolverSilicio", 2, 11, 82, 29, 11, dir: 4, graphic: "FlechaSalida", se: "Door exit")
    mb.add_warp("Warp_CanalesRefrig", 32, 11, 87, 3, 11, dir: 6, graphic: "FlechaSalida", se: "Door exit")

    # Hacker Vera (HACKER_SUBSUELO,Vera)
    mb.add_event("Hacker_Vera", 13, 11) do |e|
      e.page(graphic: "trainer_HACKER_SUBSUELO", direction: 4, trigger: 0) do |c_ev|
        c_ev.text("Hacker Vera: Línea 0 es zona muerta para",
                  "SYNAPSE. Veamos si pasas mi cortafuegos.")
        c_ev.if_script('TrainerBattle.start(:HACKER_SUBSUELO, "Vera")') do |won|
          won.text("Vera: Has reventado mi firewall sin implante.")
          won.self_switch("A", true)
        end
      end
      e.page(graphic: "trainer_HACKER_SUBSUELO", direction: 4, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Vera: En el vagón 03 del andén norte anidan",
                  "Noibat de Neo-Vértex. Ten cuidado.")
      end
    end

    # Vagón Sellado 03 — SQ-3 (:q_via_muerta -> Noibat NV form=1 + :CABLEENLACE + 2x :BATERIAESTATICA)
    mb.add_event("Vagon_Sellado_SQ3", 21, 5) do |e|
      e.page(graphic: "Object ball", trigger: 0) do |c_ev|
        c_ev.text("Vagón 03 sellado de Línea 0. Al forzar la puerta,",
                  "¡un Noibat de Neo-Vértex (Descarte) salta del nido!")
        c_ev.script(<<~RUBY)
          $game_switches[234] = true
          pkmn = Pokemon.new(:NOIBAT, 12)
          pkmn.form = 1
          ProtocoloCero::Descarte.apply!(pkmn)
          WildBattle.start(pkmn)
          $game_switches[234] = false
          $game_switches[249] = true
          ProtocoloCero::QuestLog.start(
            :q_via_muerta,
            "Vía Muerta, Último Tren",
            "Caja negra del vagón 03 recuperada en Línea 0.",
            "Decide a quién entregar la caja negra.",
            category: :side
          ) unless ProtocoloCero::QuestLog.started?(:q_via_muerta)
          ProtocoloCero::QuestLog.advance(:q_via_muerta, "Caja negra recuperada: elige entre el Inspector Orduña o Berta.")
        RUBY
        c_ev.text("Encuentras la caja negra y un Cable Enlace Analógico",
                  "en la cabina. ¿A quién entregas la caja negra?")
        c_ev.choices(["Entregar al Inspector Orduña (prueba pública)", "Devolver a Berta (pensión + 1.200 Cr.)"], cancel_type: 1) do |b|
          b[0] = proc do |sub|
            sub.script(<<~RUBY)
              pbReceiveItem(:CABLEENLACE, 1)
              pbReceiveItem(:BATERIAESTATICA, 2)
              $game_variables[211] += 8
              $game_switches[251] = true
              $game_switches[250] = true
              ProtocoloCero::QuestLog.complete(:q_via_muerta, objective: "Caja negra entregada a Orduña como prueba oficial.")
            RUBY
            sub.text("Recibes Cable Enlace Analógico y 2 Baterías",
                     "Estáticas. Orduña abre expediente público.")
          end
          b[1] = proc do |sub|
            sub.script(<<~RUBY)
              pbReceiveItem(:CABLEENLACE, 1)
              pbReceiveItem(:BATERIAESTATICA, 2)
              $player.money += 1200
              $game_variables[209] += 5
              $game_switches[251] = false
              $game_switches[250] = true
              ProtocoloCero::QuestLog.complete(:q_via_muerta, objective: "Caja negra devuelta a Berta para su pensión.")
            RUBY
            sub.text("Recibes Cable Enlace Analógico, 2 Baterías",
                     "Estáticas y 1.200 créditos de Berta.")
          end
        end
        c_ev.self_switch("A", true)
      end
      e.page(graphic: "", trigger: 0, through: true, self_switch: "A")
    end

    mb.add_item_ball("Item_BateriaEstatica_086", 26, 16, :BATERIAESTATICA, 1)

    mb
  end

  #=============================================================================
  # MAPA 087 — Canales de Refrigeración (28×22, TS 6 Caves — Cave + Water)
  #=============================================================================
  def self.build_map_087
    mb = MapBuilder.new(87, "Canales de Refrigeración", 28, 22, :caves, bgm_name: "Cave", bgm_volume: 85, bgm_pitch: 82)
    c = mb.canvas

    # Cueva / galería técnica con canales de agua refrigerante (TerrainTag 7)
    c.fill_rect(0, 0, 27, 21, mb.pal(:wall))
    c.fill_rect(2, 2, 25, 19, mb.pal(:floor))
    c.fill_rect(2, 9, 26, 13, mb.pal(:floor_alt)) # Pasarela central Este-Oeste (Fly: 14,11)

    # Canales de agua refrigerante norte y sur (surfables y pescables!)
    c.fill_rect(5, 3, 22, 6, mb.pal(:water))
    c.fill_rect(5, 15, 22, 18, mb.pal(:water))
    # Puente peatonal hacia plataforma norte (válvula) y sur (objeto)
    c.fill_rect(13, 6, 15, 9, mb.pal(:floor))
    c.fill_rect(13, 13, 15, 16, mb.pal(:floor))
    c.fill_rect(12, 3, 16, 5, mb.pal(:floor))   # Plataforma válvula criogénica
    c.fill_rect(12, 17, 16, 18, mb.pal(:floor)) # Plataforma objeto inhibidor

    # Warps bidireccionales
    mb.add_warp("Warp_VolverLinea0", 2, 11, 86, 31, 11, dir: 4, graphic: "FlechaSalida", se: "Door exit")
    mb.add_warp("Warp_SubirDistritoMedio", 26, 11, 84, 31, 12, dir: 4, graphic: "FlechaSalida", se: "Door exit")

    # Corredora Kira (CORREDOR_ANALOGICO,Kira)
    mb.add_event("Corredora_Kira", 9, 11) do |e|
      e.page(graphic: "trainer_CORREDOR_ANALOGICO", direction: 4, trigger: 0) do |c_ev|
        c_ev.text("Corredora Kira: Estos canales enfrían todo el",
                  "Nodo-7. Si vas hacia arriba, demuestra tu nivel.")
        c_ev.if_script('TrainerBattle.start(:CORREDOR_ANALOGICO, "Kira")') do |won|
          won.text("Kira: Empiezo a entender por qué Sora confía en ti.")
          won.self_switch("A", true)
        end
      end
      e.page(graphic: "trainer_CORREDOR_ANALOGICO", direction: 4, trigger: 0, self_switch: "A") do |c_ev|
        c_ev.text("Kira: En la plataforma norte hay un Bronzor muy",
                  "raro atascado en la válvula de nitrógeno.")
      end
    end

    # Punto de encuentro Descarte (SW 234) — Bronzor NV form=1 (SQ-5 Válvula Criogénica)
    mb.add_event("Valvula_Descarte_Bronzor", 14, 4) do |e|
      e.page(graphic: "Object ball", trigger: 0) do |c_ev|
        c_ev.text("Un Bronzor de Neo-Vértex cubierto de escarcha",
                  "y cableado bloquea la válvula criogénica.")
        c_ev.script(<<~RUBY)
          $game_switches[234] = true
          pkmn = Pokemon.new(:BRONZOR, 17)
          pkmn.form = 1
          ProtocoloCero::Descarte.apply!(pkmn)
          WildBattle.start(pkmn)
          $game_switches[234] = false
          $game_switches[257] = true
          if ProtocoloCero::QuestLog.started?(:q_turno_noche)
            ProtocoloCero::QuestLog.advance(:q_turno_noche, "Válvula despejada. Vuelve con Tomás en Distrito Medio.")
          end
        RUBY
        c_ev.text("¡Válvula criogénica despejada! Vuelve con Tomás",
                  "en el Distrito Medio para cerrar el informe.")
        c_ev.self_switch("A", true)
      end
      e.page(graphic: "", trigger: 0, through: true, self_switch: "A")
    end

    # Objeto en suelo: :INHIBIDORSENAL
    mb.add_item_ball("Item_InhibidorSenal_087", 14, 18, :INHIBIDORSENAL, 1)

    mb
  end

  #=============================================================================
  # Validación de tileset & Table._dump roundtrip
  #=============================================================================
  def self.verify_tileset_definitions!(tilesets)
    TILES.each do |group, defs|
      ts = tilesets[defs[:tileset_id]]
      raise "Tileset #{defs[:tileset_id]} inexistente" unless ts
      pass = ts.passages.instance_variable_get(:@raw)
      tt   = ts.terrain_tags.instance_variable_get(:@raw)

      defs.each do |role, tid|
        next if role == :tileset_id
        raise "Tile #{tid} fuera de rango en TS #{defs[:tileset_id]}" if tid < 0 || tid >= pass.length
        p_val = pass[tid] & 0x0F
        if %i[void border border_alt wall wall_top wall_win wall_alt wall_low wall_dark fence pillar server server_top lamp crate terminal_a terminal_b barrier].include?(role)
          raise "Tile sólido #{group}.#{role} (#{tid}) tiene pass=0x#{pass[tid].to_s(16)}" unless p_val == 0x0F
        elsif %i[ground road sidewalk_n sidewalk_s pave_a pave_b floor floor_alt floor_cyan floor_red mat_tech exit_mat ring ring_edge accent carpet path path_alt].include?(role)
          raise "Tile transitable #{group}.#{role} (#{tid}) tiene pass=0x#{pass[tid].to_s(16)}" unless p_val == 0
        elsif role == :grass
          raise "Tile grass #{group}.#{role} (#{tid}) debe tener terrain_tag==2 (tiene #{tt[tid]})" unless tt[tid] == 2
        elsif role == :water
          raise "Tile water #{group}.#{role} (#{tid}) debe tener terrain_tag==7 (tiene #{tt[tid]})" unless tt[tid] == 7
        end
      end
    end
  end

  def self.verify_roundtrip!(map_id, expected_map, path)
    reloaded = Marshal.load(File.binread(path))
    raise "Map#{map_id}: width mismatch" unless reloaded.width == expected_map.width
    raise "Map#{map_id}: height mismatch" unless reloaded.height == expected_map.height
    raise "Map#{map_id}: tileset mismatch" unless reloaded.tileset_id == expected_map.tileset_id

    exp_raw = expected_map.data.instance_variable_get(:@raw)
    got_raw = reloaded.data.instance_variable_get(:@raw)
    raise "Map#{map_id}: Table size mismatch (#{got_raw.length} != #{exp_raw.length})" unless got_raw.length == exp_raw.length
    raise "Map#{map_id}: Table content mismatch after Marshal roundtrip" unless got_raw == exp_raw
    raise "Map#{map_id}: events count mismatch" unless reloaded.events.size == expected_map.events.size
  end

  def self.update_map_infos!(built_maps)
    path = File.join(DATA_DIR, "MapInfos.rxdata")
    infos = load_data(path)

    # Preserva intactos todos los mapas base (1..75)
    base_max_order = infos.reject { |k, _| (80..87).include?(k) }.values.map(&:order).max || 0

    parents = {
      80 => [0,  true],
      81 => [80, false],
      82 => [80, true],
      83 => [82, false],
      84 => [0,  true],
      85 => [84, false],
      86 => [82, true],
      87 => [86, false]
    }

    built_maps.each_with_index do |mb, idx|
      info = RPG::MapInfo.new
      info.name = mb.name
      info.parent_id = parents[mb.map_id][0]
      info.expanded = parents[mb.map_id][1]
      info.order = base_max_order + 1 + idx
      info.scroll_x = 0
      info.scroll_y = 0
      infos[mb.map_id] = info
    end

    WriteGuard.unguarded do
      save_data(infos, path)
    end
    infos
  end

  def self.run!
    tilesets = load_data(File.join(DATA_DIR, "Tilesets.rxdata"))
    verify_tileset_definitions!(tilesets)
    puts "[OK] Tilesets verificados contra Data/Tilesets.rxdata"

    builders = [
      build_map_080,
      build_map_081,
      build_map_082,
      build_map_083,
      build_map_084,
      build_map_085,
      build_map_086,
      build_map_087
    ]

    builders.each do |mb|
      rpg_map = mb.to_rpg_map
      path = File.join(DATA_DIR, format("Map%03d.rxdata", mb.map_id))
      WriteGuard.unguarded do
        save_data(rpg_map, path)
      end
      verify_roundtrip!(mb.map_id, rpg_map, path)
      puts format("  [OK] Map%03d.rxdata — %-24s (%2dx%2d, TS %2d, %2d eventos)",
                  mb.map_id, mb.name, rpg_map.width, rpg_map.height, rpg_map.tileset_id, rpg_map.events.size)
    end

    infos = update_map_infos!(builders)
    puts "[OK] MapInfos.rxdata actualizado (#{infos.size} mapas totales: 74 base + 8 Acto I)"
  end
end

if __FILE__ == $PROGRAM_NAME
  Act1MapBuilder.run!
end
