#!/usr/bin/env ruby
# frozen_string_literal: true
# Zona Oeste Industrial — Ruta 2 (Cañón de Cobre), Fundición Cinder y sus Interiores
# Genera:
#   Map110 — Ruta 2: Cañón de Cobre       (48x30, TS 31)
#   Map111 — Fundición Cinder             (52x42, TS 31)
#   Map112 — Estadio de la Forja          (24x22, TS 36)
#   Map113 — Clínica Industrial Cinder    (20x15, TS 36)
#
# Respeta estrictamente tw x th del manifest (CERO solapes en capa 1) y NO toca MapInfos.rxdata.

require_relative "../paldea_map_lib"

module CinderZone
  include PaldeaBuilder

  # Subclase ligera con verificación estricta de colisiones/solapes en capa 1 y eventos
  class CheckedMapBuilder < PaldeaBuilder::MapBuilder
    attr_reader :placements, :w, :h, :ts_id

    def initialize(**kwargs)
      super(**kwargs)
      @occ = Array.new(@h) { Array.new(@w, nil) }
      @placements = []
      @event_coords = {}
    end

    def place_checked(key, dx, dy, z: 1)
      m = asset_meta(key)
      tw = m["tw"]
      th = m["th"]
      if dx < 0 || dy < 0 || dx + tw > @w || dy + th > @h
        raise "Out of bounds on Map#{@id}: #{key} (#{tw}x#{th}) at (#{dx},#{dy}) in #{@w}x#{@h}"
      end
      if z == 1
        (0...th).each do |ry|
          (0...tw).each do |rx|
            prev = @occ[dy + ry][dx + rx]
            if prev
              raise "Overlap on Map#{@id} at (#{dx + rx},#{dy + ry}): '#{key}' collides with '#{prev}'"
            end
          end
        end
        (0...th).each do |ry|
          (0...tw).each do |rx|
            @occ[dy + ry][dx + rx] = "#{key}@(#{dx},#{dy})"
          end
        end
        @placements << [key, dx, dy, tw, th]
      end
      place(key, dx, dy, z: z)
    end

    def place_row_checked(key, x0, y0, count, step_x: nil, z: 1)
      m = asset_meta(key)
      sx = step_x || m["tw"]
      count.times { |i| place_checked(key, x0 + i * sx, y0, z: z) }
    end

    def place_col_checked(key, x0, y0, count, step_y: nil, z: 1)
      m = asset_meta(key)
      sy = step_y || m["th"]
      count.times { |i| place_checked(key, x0, y0 + i * sy, z: z) }
    end

    def place_grass_patch(x0, y0, cols, rows)
      rows.times do |r|
        cols.times do |c|
          place_checked("tall_grass", x0 + c * 2, y0 + r * 2, z: 1)
        end
      end
    end

    def build_room_checked(wall_key:, floor_key:, exit_x:, exit_map:, exit_tx:, exit_ty:)
      build_room(
        wall_key: wall_key,
        floor_key: floor_key,
        exit_x: exit_x,
        exit_map: exit_map,
        exit_tx: exit_tx,
        exit_ty: exit_ty
      )
      # Marcar ocupación de paredes y alfombra de salida para validar cero solapes con mobiliario
      (0...@h).each do |y|
        (0...@w).each do |x|
          if y < 3 || x == 0 || x == @w - 1 || (y == @h - 1 && x != exit_x && x != exit_x + 1)
            @occ[y][x] = "room_wall"
          end
        end
      end
      @occ[@h - 2][exit_x] = "exit_mat"
      @occ[@h - 2][exit_x + 1] = "exit_mat"
      @event_coords[[exit_x, @h - 1]] = "Salida"
      @event_coords[[exit_x + 1, @h - 1]] = "Salida"
    end

    def add_npc_checked(name, x, y, sprite, dir: 2, move_type: 0, text: nil, step_anime: false)
      unless PaldeaBuilder::MANIFEST.fetch("characters").include?(sprite)
        raise "Unknown character sprite '#{sprite}' on Map#{@id}"
      end
      raise "Event collision on Map#{@id} at (#{x},#{y}): #{name} vs #{@event_coords[[x, y]]}" if @event_coords[[x, y]]
      @event_coords[[x, y]] = name
      add_npc(name, x, y, sprite, dir: dir, move_type: move_type, text: text, step_anime: step_anime)
    end

    def add_transfer_checked(name, x, y, dest_map_id, dest_x, dest_y, dir: 2)
      raise "Event collision on Map#{@id} at (#{x},#{y}): #{name} vs #{@event_coords[[x, y]]}" if @event_coords[[x, y]]
      @event_coords[[x, y]] = name
      add_transfer(name, x, y, dest_map_id, dest_x, dest_y, dir: dir)
    end

    # Conecta ambas hojas de la puerta doble (door_dx y door_dx - 1) al interior
    def add_double_door(name, bld_key, bx, by, dest_map_id, dest_x, dest_y, dir: 8)
      m = asset_meta(bld_key)
      door_x = bx + (m["door_dx"] || (m["tw"] / 2))
      door_y = by + m["th"] - 1
      add_transfer_checked(name, door_x, door_y, dest_map_id, dest_x, dest_y, dir: dir)
      add_transfer_checked("#{name} (Izq)", door_x - 1, door_y, dest_map_id, dest_x, dest_y, dir: dir)
      [door_x, door_y]
    end
  end

  # ============================================================================
  # 1. Map110 — Ruta 2: Cañón de Cobre (48x30, TS 31)
  # ============================================================================
  def self.build_map110
    b = CheckedMapBuilder.new(
      id: 110,
      name: "Ruta 2 — Cañón de Cobre",
      width: 48,
      height: 30,
      tileset_id: 31,
      bgm: "Route 2"
    )

    # --- CAPA 0: Suelo basáltico, carretera industrial, pasarelas y río de refrigerante fundido ---
    b.fill_tiled("ground_cinder", 0, 0, 48, 30, z: 0)

    # Carretera principal Este-Oeste (y=13..16) conectando Neo-Mesagosa <-> Fundición Cinder
    b.fill_tiled("ground_asphalt", 0, 13, 48, 4, z: 0)

    # Circuito norte de inspección y mantenimiento
    b.fill_tiled("ground_asphalt", 9, 5, 30, 1, z: 0)
    b.fill_tiled("walk_grate", 8, 6, 2, 7, z: 0)
    b.fill_tiled("walk_grate", 38, 6, 2, 7, z: 0)

    # Pasarelas hacia la cuenca geotérmica sur
    b.fill_tiled("walk_grate", 8, 17, 2, 5, z: 0)
    b.fill_tiled("walk_grate", 38, 17, 2, 5, z: 0)
    b.fill_tiled("ground_asphalt", 18, 21, 11, 4, z: 0)

    # Río vertical de refrigerante fundido (2 tiles de ancho: x=23..24, encaja exacto con lava_bridge 4x4)
    b.fill_tiled("ground_lava", 23, 3, 2, 24, z: 0)

    # --- CAPA 1: Acantilados basálticos (cliff_cinder 4x3) ---
    # Borde norte (y=0..2) y borde sur (y=27..29) completos
    b.place_row_checked("cliff_cinder", 0, 0, 12, z: 1)
    b.place_row_checked("cliff_cinder", 0, 27, 12, z: 1)

    # Estrechamientos rocosos en las bocas Oeste (x=0..3) y Este (x=44..47) dejando paso en y=12..17
    [3, 6, 9, 18, 21, 24].each do |cy|
      b.place_checked("cliff_cinder", 0, cy, z: 1)
      b.place_checked("cliff_cinder", 44, cy, z: 1)
    end
    # Contrafuertes interiores en las esquinas
    b.place_checked("cliff_cinder", 4, 3, z: 1)
    b.place_checked("cliff_cinder", 40, 3, z: 1)
    b.place_checked("cliff_cinder", 4, 24, z: 1)
    b.place_checked("cliff_cinder", 40, 24, z: 1)

    # --- CAPA 1: Puentes sobre lava (lava_bridge 4x4 en x=22..25) ---
    b.place_checked("lava_bridge", 22, 13, z: 1) # Puente principal de la carretera
    b.place_checked("lava_bridge", 22, 21, z: 1) # Puente industrial inferior

    # --- CAPA 1: Tuberías de cobre industriales (copper_pipe 4x2) ---
    [10, 14, 18, 26, 30, 34].each { |px| b.place_checked("copper_pipe", px, 3, z: 1) }
    [10, 14, 30, 34].each { |px| b.place_checked("copper_pipe", px, 25, z: 1) }

    # --- CAPA 1: Vallas de seguridad en las entradas del cañón (cyber_fence 4x2) ---
    b.place_checked("cyber_fence", 4, 11, z: 1)
    b.place_checked("cyber_fence", 40, 11, z: 1)
    b.place_checked("cyber_fence", 4, 17, z: 1)
    b.place_checked("cyber_fence", 40, 17, z: 1)

    # --- CAPA 1: Brazos robóticos (robot_arm 2x3) flanqueando los puentes ---
    b.place_checked("robot_arm", 20, 10, z: 1)
    b.place_checked("robot_arm", 26, 10, z: 1)
    b.place_checked("robot_arm", 19, 17, z: 1)
    b.place_checked("robot_arm", 27, 17, z: 1)

    # --- CAPA 1: Rejillas de vapor caminables (steam_grate 2x2) ---
    b.place_checked("steam_grate", 6, 14, z: 1)
    b.place_checked("steam_grate", 15, 14, z: 1)
    b.place_checked("steam_grate", 31, 14, z: 1)
    b.place_checked("steam_grate", 40, 14, z: 1)

    # --- CAPA 1: Farolas ámbar (lamp_amber 1x3) ---
    b.place_checked("lamp_amber", 11, 10, z: 1)
    b.place_checked("lamp_amber", 18, 10, z: 1)
    b.place_checked("lamp_amber", 29, 10, z: 1)
    b.place_checked("lamp_amber", 36, 10, z: 1)
    b.place_checked("lamp_amber", 11, 17, z: 1)
    b.place_checked("lamp_amber", 36, 17, z: 1)

    # --- CAPA 1: Barriles de refrigerante y moto aparcada ---
    b.place_checked("barrels", 5, 6, z: 1)
    b.place_checked("barrels", 41, 6, z: 1)
    b.place_checked("barrels", 14, 17, z: 1)
    b.place_checked("barrels", 32, 17, z: 1)
    b.place_checked("barrels", 5, 22, z: 1)
    b.place_checked("barrels", 41, 22, z: 1)
    b.place_checked("moto_side", 34, 12, z: 1)

    # --- CAPA 1: Amplios parches de hierba alta industrial (tall_grass 2x2) ---
    # 4 sectores salvajes (noroeste, noreste, suroeste, sureste) = 128 tiles de encuentro
    b.place_grass_patch(11, 6, 4, 2)  # x=11..18, y=6..9
    b.place_grass_patch(29, 6, 4, 2)  # x=29..36, y=6..9
    b.place_grass_patch(10, 20, 4, 2) # x=10..17, y=20..23
    b.place_grass_patch(30, 20, 4, 2) # x=30..37, y=20..23

    # --- TRANSFERS BIDIRECCIONALES ---
    # Salida Este hacia Neo-Mesagosa (Map105 x=2, y=27)
    (13..16).each do |ty|
      b.add_transfer_checked("Hacia Neo-Mesagosa", 47, ty, 105, 2, 27, dir: 6)
    end
    # Salida Oeste hacia Fundición Cinder (Map111 x=50, y=20)
    (13..16).each do |ty|
      b.add_transfer_checked("Hacia Fundición Cinder", 0, ty, 111, 50, 20, dir: 4)
    end

    # --- 6 NPCs y Drones con vida ---
    b.add_npc_checked(
      "Ingeniero Geotérmico", 19, 13, "pc2089_ingeniero",
      dir: 6, move_type: 0,
      text: [
        "El refrigerante fundido del Cañón de Cobre alimenta las turbinas de Cinder.",
        "Ten cuidado: el calor ha vuelto muy agresivos a los Pokémon de la chatarra."
      ]
    )
    b.add_npc_checked(
      "Operador Synapse", 33, 13, "pc2089_operador",
      dir: 4, move_type: 0,
      text: [
        "Control de Ruta 2. ORÁCULO exige mantener el flujo térmico al 100%.",
        "Si vas a desafiar al Líder Vulcano, mejor pasa antes por la clínica."
      ]
    )
    b.add_npc_checked(
      "Hacker del Cañón", 35, 11, "pc2089_hacker",
      dir: 2, move_type: 0,
      text: [
        "He pinchado la telemetría de estas tuberías de cobre.",
        "Los picos de energía de la Fundición se desvían en secreto hacia el Cráter Cero..."
      ]
    )
    b.add_npc_checked(
      "Ingeniero del Puente Sur", 20, 22, "pc2089_ingeniero",
      dir: 6, move_type: 0,
      text: [
        "El puente inferior casi nadie lo usa, pero por aquí abajo salen Pokémon raros.",
        "En las rejillas rotas del cañón siempre anidan tipos Acero y Fuego."
      ]
    )
    b.add_npc_checked(
      "Dron Térmico 01", 12, 15, "pc2089_dron",
      dir: 6, move_type: 1, step_anime: true,
      text: [
        "[DRON TÉRMICO]: Temperatura superficial: 64°C. Integridad del puente: ÓPTIMA."
      ]
    )
    b.add_npc_checked(
      "Dron Térmico 02", 28, 22, "pc2089_dron",
      dir: 4, move_type: 1, step_anime: true,
      text: [
        "[DRON TÉRMICO]: Escaneando fugas en la cuenca sur. Circulación permitida."
      ]
    )

    b
  end

  # ============================================================================
  # 2. Map111 — Fundición Cinder (52x42, TS 31)
  # ============================================================================
  def self.build_map111
    b = CheckedMapBuilder.new(
      id: 111,
      name: "Fundición Cinder",
      width: 52,
      height: 42,
      tileset_id: 31,
      bgm: "Cedolan City"
    )

    # --- CAPA 0: Suelo volcánico, avenidas de asfalto, pasarelas metálicas y canal geotérmico ---
    b.fill_tiled("ground_cinder", 0, 0, 52, 42, z: 0)

    # Avenida principal Este-Oeste (y=19..22) conectando entrada Ruta 2 -> puente superior -> centro
    b.fill_tiled("ground_asphalt", 6, 19, 46, 4, z: 0)

    # Avenida industrial Sur (y=29..32) conectando taller obrero -> patio turbinas -> puente sur -> patio SE
    b.fill_tiled("ground_asphalt", 6, 29, 40, 4, z: 0)

    # Gran Plaza de la Forja (norte-centro frente al Gimnasio)
    b.fill_tiled("ground_asphalt", 15, 11, 13, 8, z: 0)

    # Explanada de la Fábrica (noroeste)
    b.fill_tiled("ground_asphalt", 6, 13, 8, 6, z: 0)

    # Explanada de la Clínica (noreste)
    b.fill_tiled("ground_asphalt", 38, 14, 8, 5, z: 0)

    # Pasarelas metálicas (walk_grate 2x3, ancho exacto 2 para conservar líneas amarillas laterales)
    b.fill_tiled("walk_grate", 20, 11, 2, 9, z: 0)  # Pasarela ceremonial al Gimnasio de la Forja
    b.fill_tiled("walk_grate", 6, 23, 2, 6, z: 0)   # Pasarela oeste hacia el Taller Obrero
    b.fill_tiled("walk_grate", 22, 23, 2, 6, z: 0)  # Pasarela central entre avenidas
    b.fill_tiled("walk_grate", 41, 14, 2, 6, z: 0)  # Pasarela a la Clínica Industrial
    b.fill_tiled("walk_grate", 38, 23, 2, 6, z: 0)  # Pasarela al patio salvaje SE

    # Canal geotérmico vertical (x=33..34, y=3..38) dividiendo Distrito Este y Distrito Forja
    b.fill_tiled("ground_lava", 33, 3, 2, 36, z: 0)

    # --- CAPA 1: Marco perimetral de acantilados (cliff_cinder 4x3) y vallas (cyber_fence 4x2) ---
    b.place_row_checked("cliff_cinder", 0, 0, 13, z: 1)   # Norte y=0..2
    b.place_row_checked("cliff_cinder", 0, 39, 13, z: 1)  # Sur y=39..41
    # Borde Oeste completo (x=0..3, y=3..38)
    (3..36).step(3) { |cy| b.place_checked("cliff_cinder", 0, cy, z: 1) }
    # Borde Este (x=48..51) dejando abierta la entrada y=18..23 (salida real y=19..22)
    [3, 6, 9, 12, 15, 24, 27, 30, 33, 36].each do |cy|
      b.place_checked("cliff_cinder", 48, cy, z: 1)
    end

    # Vallas de seguridad industrial (cyber_fence 4x2)
    b.place_checked("cyber_fence", 14, 3, z: 1)
    b.place_checked("cyber_fence", 25, 3, z: 1)
    b.place_checked("cyber_fence", 38, 3, z: 1)
    b.place_checked("cyber_fence", 42, 3, z: 1)
    b.place_checked("cyber_fence", 44, 16, z: 1) # Control norte de la puerta Este
    b.place_checked("cyber_fence", 44, 24, z: 1) # Control sur de la puerta Este
    b.place_checked("cyber_fence", 6, 37, z: 1)
    b.place_checked("cyber_fence", 10, 37, z: 1)
    b.place_checked("cyber_fence", 20, 37, z: 1)
    b.place_checked("cyber_fence", 24, 37, z: 1)
    b.place_checked("cyber_fence", 38, 37, z: 1)
    b.place_checked("cyber_fence", 42, 37, z: 1)

    # --- CAPA 1: 2 Puentes sobre el canal geotérmico (lava_bridge 4x4 en x=32..35) ---
    b.place_checked("lava_bridge", 32, 19, z: 1) # Puente principal de la Avenida Cinder
    b.place_checked("lava_bridge", 32, 29, z: 1) # Puente sur de logística

    # --- CAPA 1: 4 EDIFICIOS REALES (CERO SOLAPES) ---
    # 1) Protagonista al norte-centro: gimnasio_forja (7x6, door_dx=3 -> puerta en x=21, y=10)
    b.place_checked("gimnasio_forja", 18, 5, z: 1)
    # 2) Clínica Industrial al noreste: clinica_forja (6x5, door_dx=3 -> puerta en x=42, y=13)
    b.place_checked("clinica_forja", 39, 9, z: 1)
    # 3) Megafábrica al noroeste: fabrica_forja (6x6, door_dx=2 -> puerta en x=9, y=12)
    b.place_checked("fabrica_forja", 7, 7, z: 1)
    # 4) Taller Obrero al suroeste: taller_obrero (6x5, door_dx=2 -> puerta en x=10, y=28)
    b.place_checked("taller_obrero", 8, 24, z: 1)

    # --- CAPA 1: Maquinaria, tuberías, brazos robóticos, vapor, farolas, barriles y motos ---
    # Tuberías de cobre alimentando la fábrica y las turbinas
    b.place_checked("copper_pipe", 6, 4, z: 1)
    b.place_checked("copper_pipe", 10, 4, z: 1)
    b.place_checked("copper_pipe", 28, 12, z: 1)
    b.place_checked("copper_pipe", 16, 25, z: 1)
    b.place_checked("copper_pipe", 25, 25, z: 1)
    b.place_checked("copper_pipe", 39, 6, z: 1)
    b.place_checked("copper_pipe", 43, 6, z: 1)

    # Brazos robóticos (robot_arm 2x3)
    b.place_checked("robot_arm", 15, 7, z: 1)   # Flanqueo izquierdo del Gimnasio
    b.place_checked("robot_arm", 26, 7, z: 1)   # Flanqueo derecho del Gimnasio
    b.place_checked("robot_arm", 5, 14, z: 1)   # Zona de carga de la Fábrica
    b.place_checked("robot_arm", 29, 24, z: 1)  # Grúa junto al canal sur
    b.place_checked("robot_arm", 36, 13, z: 1)  # Mantenimiento junto a la Clínica

    # Rejillas de vapor caminables (steam_grate 2x2)
    b.place_checked("steam_grate", 17, 14, z: 1)
    b.place_checked("steam_grate", 24, 14, z: 1)
    b.place_checked("steam_grate", 13, 20, z: 1)
    b.place_checked("steam_grate", 27, 20, z: 1)
    b.place_checked("steam_grate", 45, 20, z: 1)
    b.place_checked("steam_grate", 18, 30, z: 1)
    b.place_checked("steam_grate", 26, 30, z: 1)

    # Farolas ámbar (lamp_amber 1x3) iluminando plazas y avenidas
    [
      [15, 15], [27, 15], [7, 16], [30, 16],
      [37, 16], [46, 13], [15, 26], [28, 33],
      [37, 33], [15, 34]
    ].each { |lx, ly| b.place_checked("lamp_amber", lx, ly, z: 1) }

    # Barriles industriales (barrels 2x2)
    [
      [5, 10], [13, 10], [29, 7], [45, 9],
      [4, 26], [5, 33], [17, 34], [25, 34],
      [36, 25], [45, 26]
    ].each { |bx, by| b.place_checked("barrels", bx, by, z: 1) }

    # Motos industriales aparcadas (moto_side 2x1)
    b.place_checked("moto_side", 15, 24, z: 1)  # Frente al Taller Obrero
    b.place_checked("moto_side", 44, 14, z: 1)  # Junto a la Clínica
    b.place_checked("moto_side", 22, 35, z: 1)  # Patio sur

    # Zona pequeña de hierba alta industrial salvaje (SE: 3x2 bloques = 24 tiles)
    b.place_grass_patch(40, 32, 3, 2) # x=40..45, y=32..35

    # --- TRANSFERS BIDIRECCIONALES ---
    # Salida Este hacia Ruta 2 — Cañón de Cobre (Map110 x=2, y=14)
    (19..22).each do |ty|
      b.add_transfer_checked("Hacia Ruta 2 — Cañón de Cobre", 51, ty, 110, 2, 14, dir: 6)
    end

    # Puerta doble del Gimnasio de la Forja -> Map112 Estadio de la Forja (spawn x=11, y=19, dir=8)
    b.add_double_door("Estadio de la Forja", "gimnasio_forja", 18, 5, 112, 11, 19, dir: 8)

    # Puerta doble de la Clínica Industrial -> Map113 Clínica Industrial Cinder (spawn x=9, y=12, dir=8)
    b.add_double_door("Clínica Industrial Cinder", "clinica_forja", 39, 9, 113, 9, 12, dir: 8)

    # --- 14 NPCs y Drones (12+ requeridos) ---
    b.add_npc_checked(
      "Líder Vulcano", 21, 13, "pc2089_vulcano",
      dir: 2, move_type: 0,
      text: [
        "¡Bienvenido a Fundición Cinder, forastero! Soy Vulcano, el Maestro de la Forja.",
        "Aquí no dependemos de simulaciones: templamos acero real y corazones de fuego.",
        "Si buscas la Medalla Forja, entra al Estadio cuando estés listo."
      ]
    )
    b.add_npc_checked(
      "Ingeniero Jefe", 9, 14, "pc2089_ingeniero",
      dir: 2, move_type: 0,
      text: [
        "La Fundición Principal trabaja a tres turnos para abastecer a toda Neo-Mesagosa.",
        "Aunque ORÁCULO insiste en automatizarlo todo, sin manos humanas esto ardería."
      ]
    )
    b.add_npc_checked(
      "Ingeniero de Turbinas", 25, 28, "pc2089_ingeniero",
      dir: 8, move_type: 0,
      text: [
        "Las tuberías de cobre disipan el exceso de presión del canal geotérmico.",
        "Si escuchas silbar las rejillas de vapor, es buena señal."
      ]
    )
    b.add_npc_checked(
      "Ingeniero del Canal", 31, 18, "pc2089_ingeniero",
      dir: 6, move_type: 0,
      text: [
        "Dos puentes blindados cruzan el canal de refrigerante fundido.",
        "El norte lleva a la Plaza de la Forja; el sur conecta con el Taller Obrero."
      ]
    )
    b.add_npc_checked(
      "Operador de Acceso", 47, 18, "pc2089_operador",
      dir: 4, move_type: 0,
      text: [
        "Sector Oeste Industrial: Fundición Cinder.",
        "Mantén tus Poké Balls aseguradas cerca del canal de lava."
      ]
    )
    b.add_npc_checked(
      "Operador de Patrulla", 30, 32, "pc2089_operador",
      dir: 6, move_type: 1,
      text: [
        "El sindicato de mecánicos ha estado muy inquieto desde el último apagón.",
        "Nosotros solo cumplimos órdenes de seguridad de Synapse Corp."
      ]
    )
    b.add_npc_checked(
      "Obrero del Taller", 10, 30, "pc2089_ciudadano_a",
      dir: 6, move_type: 1,
      text: [
        "En el Taller 207 reparamos exoesqueletos y bicicletas magnéticas.",
        "Vulcano siempre nos echa una mano cuando falla algún horno."
      ]
    )
    b.add_npc_checked(
      "Ciudadana Técnica", 40, 16, "pc2089_ciudadano_b",
      dir: 2, move_type: 1,
      text: [
        "La Clínica Industrial Cinder tiene los mejores módulos de recuperación térmica.",
        "Entra ahí si vienes agotado del Cañón de Cobre."
      ]
    )
    b.add_npc_checked(
      "Hacker Sindical", 14, 27, "pc2089_hacker",
      dir: 2, move_type: 0,
      text: [
        "Psst... el tráfico cifrado de Synapse sale de los hornos a medianoche.",
        "Dicen que en Enclave Raíz saben descifrar sus paquetes."
      ]
    )
    b.add_npc_checked(
      "Hacker de Chatarra", 39, 31, "pc2089_hacker",
      dir: 6, move_type: 0,
      text: [
        "En ese parche de hierba metálica al sureste aparecen Pokémon increíbles.",
        "Se alimentan de la estática y el calor residual de la fundición."
      ]
    )
    b.add_npc_checked(
      "Analista Térmico", 16, 17, "pc2089_analista",
      dir: 6, move_type: 0,
      text: [
        "Registrando 1,420 kilovatios en la Plaza de la Forja.",
        "La acústica de esta ciudad vibra como un reactor vivo."
      ]
    )
    b.add_npc_checked(
      "Dron de Fundición 01", 26, 21, "pc2089_dron",
      dir: 4, move_type: 1, step_anime: true,
      text: [
        "[DRON CINDER-01]: Calidad del aire: NIVEL ÁMBAR. Filtros activos."
      ]
    )
    b.add_npc_checked(
      "Dron de Fundición 02", 37, 21, "pc2089_dron",
      dir: 6, move_type: 1, step_anime: true,
      text: [
        "[DRON CINDER-02]: Clínica Industrial abierta 24/7. Bienvenido a Cinder."
      ]
    )
    b.add_npc_checked(
      "Dron Escáner 03", 20, 32, "pc2089_dron",
      dir: 8, move_type: 1, step_anime: true,
      text: [
        "[DRON CINDER-03]: Supervisando bloque de turbinas sur. Sin anomalías."
      ]
    )

    b
  end

  # ============================================================================
  # 3. Map112 — Estadio de la Forja (24x22, TS 36)
  # ============================================================================
  def self.build_map112
    b = CheckedMapBuilder.new(
      id: 112,
      name: "Estadio de la Forja",
      width: 24,
      height: 22,
      tileset_id: 36,
      bgm: "Gym"
    )

    b.build_room_checked(
      wall_key: "wall_forge",
      floor_key: "floor_forge",
      exit_x: 11,
      exit_map: 111,
      exit_tx: 21,
      exit_ty: 11
    )

    # Arena central Pokécircuit (4x4 en x=10..13, y=9..12)
    b.place_checked("arena_pokecircuit", 10, 9, z: 1)

    # Brazos robóticos (robot_arm 2x2 en TS 36) flanqueando las 4 esquinas de la arena
    b.place_checked("robot_arm", 6, 8, z: 1)
    b.place_checked("robot_arm", 16, 8, z: 1)
    b.place_checked("robot_arm", 6, 12, z: 1)
    b.place_checked("robot_arm", 16, 12, z: 1)

    # Racks de servidores de telemetría (server_rack 2x3) contra el muro norte
    b.place_checked("server_rack", 2, 3, z: 1)
    b.place_checked("server_rack", 5, 3, z: 1)
    b.place_checked("server_rack", 17, 3, z: 1)
    b.place_checked("server_rack", 20, 3, z: 1)

    # Monolitos de energía flanqueando el estrado de Vulcano (monolith_int 1x2)
    b.place_checked("monolith_int", 8, 4, z: 1)
    b.place_checked("monolith_int", 15, 4, z: 1)

    # Cajas industriales de suministros (crates_crio 2x2) en laterales y esquinas inferiores
    b.place_checked("crates_crio", 2, 10, z: 1)
    b.place_checked("crates_crio", 20, 10, z: 1)
    b.place_checked("crates_crio", 2, 17, z: 1)
    b.place_checked("crates_crio", 20, 17, z: 1)

    # Bancos para retadores (bench_int 2x1)
    b.place_checked("bench_int", 6, 18, z: 1)
    b.place_checked("bench_int", 16, 18, z: 1)

    # --- Líder Vulcano + 4 retadores/ingenieros ---
    b.add_npc_checked(
      "Líder Vulcano", 11, 5, "pc2089_vulcano",
      dir: 2, move_type: 0,
      text: [
        "¡Has llegado al núcleo del Estadio de la Forja!",
        "En esta arena el calor no perdona. ¡Demuéstrame de qué aleación está hecho tu equipo!"
      ]
    )
    b.add_npc_checked(
      "Ingeniero de Arena I", 9, 15, "pc2089_ingeniero",
      dir: 6, move_type: 0,
      text: [
        "¡Antes de llegar a Vulcano tendrás que superar el circuito de calibración!",
        "Nuestros Pokémon de Acero resisten hasta las chispas del alto horno."
      ]
    )
    b.add_npc_checked(
      "Ingeniero de Arena II", 14, 15, "pc2089_ingeniero",
      dir: 4, move_type: 0,
      text: [
        "Los brazos robóticos ajustan la temperatura de la arena en cada turno.",
        "¡No bajes la guardia ni un segundo!"
      ]
    )
    b.add_npc_checked(
      "Retador del Horno", 5, 16, "pc2089_ciudadano_a",
      dir: 6, move_type: 0,
      text: [
        "Vine desde Neo-Mesagosa para ganar la Medalla Forja.",
        "El equipo de Vulcano me barrió en dos minutos... ¡pero voy a volver a intentarlo!"
      ]
    )
    b.add_npc_checked(
      "Retadora Analítica", 18, 16, "pc2089_hacker",
      dir: 4, move_type: 0,
      text: [
        "Estoy midiendo los patrones térmicos de la arena en mi terminal.",
        "Un buen ataque de tipo Agua o Tierra te dará mucha ventaja aquí dentro."
      ]
    )

    b
  end

  # ============================================================================
  # 4. Map113 — Clínica Industrial Cinder (20x15, TS 36)
  # ============================================================================
  def self.build_map113
    b = CheckedMapBuilder.new(
      id: 113,
      name: "Clínica Industrial Cinder",
      width: 20,
      height: 15,
      tileset_id: 36,
      bgm: "Poke Center"
    )

    b.build_room_checked(
      wall_key: "wall_forge",
      floor_key: "floor_synapse",
      exit_x: 9,
      exit_map: 111,
      exit_tx: 42,
      exit_ty: 14
    )

    # Mostrador de la clínica (clinic_counter 4x2 en x=8..11, y=3..4)
    b.place_checked("clinic_counter", 8, 3, z: 1)

    # Máquinas expendedoras (vending_pair 3x2 en x=15..17, y=3..4)
    b.place_checked("vending_pair", 15, 3, z: 1)

    # Cajas de suministros médicos criogénicos (crates_crio 2x2)
    b.place_checked("crates_crio", 2, 3, z: 1)
    b.place_checked("crates_crio", 2, 11, z: 1)

    # Servidor de diagnóstico clínico (server_rack 2x3)
    b.place_checked("server_rack", 5, 3, z: 1)

    # Bancos de espera (bench_int 2x1)
    b.place_checked("bench_int", 3, 8, z: 1)
    b.place_checked("bench_int", 15, 8, z: 1)
    b.place_checked("bench_int", 15, 11, z: 1)

    # Alfombra central de recepción (neon_rug 3x2, caminable)
    b.place_checked("neon_rug", 8, 8, z: 1)

    # --- Enfermera/Analista + 3 clientes ---
    b.add_npc_checked(
      "Analista Médica", 10, 5, "pc2089_analista",
      dir: 2, move_type: 0,
      text: [
        "Bienvenido a la Clínica Industrial Cinder.",
        "Nuestras cápsulas de enfriamiento rápido dejarán a tus Pokémon como nuevos."
      ]
    )
    b.add_npc_checked(
      "Ingeniero Descansando", 4, 9, "pc2089_ingeniero",
      dir: 8, move_type: 0,
      text: [
        "Menos mal que esta clínica tiene aire filtrado.",
        "Después de doce horas junto al canal fundido, uno necesita un respiro."
      ]
    )
    b.add_npc_checked(
      "Entrenadora de Paso", 14, 9, "pc2089_ciudadano_b",
      dir: 6, move_type: 0,
      text: [
        "El Líder Vulcano no se contiene ni un poco en el Estadio de la Forja.",
        "Pero cada vez que curo aquí a mi equipo siento que estoy más cerca de vencerle."
      ]
    )
    b.add_npc_checked(
      "Cliente en Expendedora", 16, 5, "pc2089_ciudadano_a",
      dir: 8, move_type: 0,
      text: [
        "Agua fría con electrolitos y refrigerante isotónico para Pokémon.",
        "¡En Fundición Cinder estas máquinas expendedoras son oro puro!"
      ]
    )

    b
  end

  # ============================================================================
  # Verificación integral sobre .rxdata y Tilesets.rxdata (passability + BFS)
  # ============================================================================
  class ::RPG::Tileset
    attr_accessor :id, :name, :tileset_name, :autotile_names, :panorama_name, :panorama_hue,
                  :fog_name, :fog_hue, :fog_opacity, :fog_blend_type, :fog_zoom, :fog_sx, :fog_sy,
                  :battleback_name, :passages, :priorities, :terrain_tags
  end

  def self.tile_passable?(map, ts, x, y)
    return false if x < 0 || y < 0 || x >= map.width || y >= map.height
    [2, 1, 0].each do |z|
      tid = map.data[x, y, z]
      next if tid == 0
      return false if (ts.passages[tid, 0, 0] & 0x0F) == 0x0F
      return true if ts.priorities[tid, 0, 0] == 0
    end
    true
  end

  def self.verify_map!(map_id, expected_w, expected_h, expected_ts, spawn_xy)
    path = File.join(PaldeaBuilder::LBDS, format("Data/Map%03d.rxdata", map_id))
    raise "Missing #{path}" unless File.exist?(path)

    map = Marshal.load(File.binread(path))
    tilesets = Marshal.load(File.binread(File.join(PaldeaBuilder::LBDS, "Data/Tilesets.rxdata")))
    ts = tilesets[map.tileset_id]
    raise "Map#{map_id} tileset mismatch: got #{map.tileset_id}, expected #{expected_ts}" unless map.tileset_id == expected_ts
    raise "Map#{map_id} size mismatch: got #{map.width}x#{map.height}, expected #{expected_w}x#{expected_h}" unless map.width == expected_w && map.height == expected_h
    raise "Map#{map_id} missing Tileset #{expected_ts} in Tilesets.rxdata" unless ts

    sx, sy = spawn_xy
    raise "Map#{map_id} spawn (#{sx},#{sy}) is NOT passable!" unless tile_passable?(map, ts, sx, sy)

    # Mapa de obstáculos por eventos NPC (sólidos)
    npc_pos = {}
    transfer_evs = []
    npc_evs = []
    map.events.each_value do |ev|
      p0 = ev.pages[0]
      if p0.trigger == 1
        transfer_evs << ev
        unless tile_passable?(map, ts, ev.x, ev.y)
          raise "Map#{map_id} transfer '#{ev.name}' at (#{ev.x},#{ev.y}) is NOT passable!"
        end
      else
        npc_evs << ev
        npc_pos[[ev.x, ev.y]] = ev.name
        unless tile_passable?(map, ts, ev.x, ev.y)
          raise "Map#{map_id} NPC '#{ev.name}' at (#{ev.x},#{ev.y}) stands on impassable tile!"
        end
        char_file = File.join(PaldeaBuilder::LBDS, "Graphics/Characters", "#{p0.graphic.character_name}.png")
        raise "Map#{map_id} missing character PNG: #{char_file}" unless File.exist?(char_file)
      end
    end

    # BFS de alcanzabilidad desde spawn_xy (tratando NPCs como sólidos que se tocan desde adyacentes)
    visited = { [sx, sy] => true }
    queue = [[sx, sy]]
    until queue.empty?
      cx, cy = queue.shift
      [[1, 0], [-1, 0], [0, 1], [0, -1]].each do |dx, dy|
        nx = cx + dx
        ny = cy + dy
        next if visited[[nx, ny]]
        next unless tile_passable?(map, ts, nx, ny)
        next if npc_pos[[nx, ny]]
        visited[[nx, ny]] = true
        queue << [nx, ny]
      end
    end

    transfer_evs.each do |ev|
      unless visited[[ev.x, ev.y]]
        raise "Map#{map_id} transfer '#{ev.name}' at (#{ev.x},#{ev.y}) is UNREACHABLE from spawn (#{sx},#{sy})!"
      end
    end
    npc_evs.each do |ev|
      adj_reached = [[1, 0], [-1, 0], [0, 1], [0, -1]].any? { |dx, dy| visited[[ev.x + dx, ev.y + dy]] }
      unless adj_reached
        raise "Map#{map_id} NPC '#{ev.name}' at (#{ev.x},#{ev.y}) is UNREACHABLE from spawn (#{sx},#{sy})!"
      end
    end

    size_bytes = File.size(path)
    puts format(
      "OK Map%03d: %2dx%-2d TS=%d | %2d NPCs, %2d transfers | %4d reachable tiles | %d bytes",
      map_id, map.width, map.height, map.tileset_id, npc_evs.size, transfer_evs.size, visited.size, size_bytes
    )
  end

  def self.run!
    maps = [
      [build_map110, 48, 30, 31, [45, 14]],
      [build_map111, 52, 42, 31, [50, 20]],
      [build_map112, 24, 22, 36, [11, 19]],
      [build_map113, 20, 15, 36, [9, 12]]
    ]

    maps.each do |builder, w, h, ts_id, spawn_xy|
      path = builder.save!
      puts "Saved #{path} (#{builder.placements.size} layer-1 placements)"
      verify_map!(builder.id, w, h, ts_id, spawn_xy)
    end
  end
end

CinderZone.run! if __FILE__ == $PROGRAM_NAME
