#!/usr/bin/env ruby
# frozen_string_literal: true
# Paldea 2089 — Zona Este Costera: Ruta 3 (Viaducto del Levante), Leudal Neón e Interiores
# Generates Map114..Map118 (.rxdata) in LA BASE DE SKY/Data/ using PaldeaBuilder.

require_relative "../paldea_map_lib"

module PaldeaZones
  module Leudal
    extend self

    # Safe wrapper around MapBuilder#place on layer 1 that enforces ZERO overlapping footprints
    class CheckedMap
      attr_reader :builder

      def initialize(**kwargs)
        @builder = PaldeaBuilder::MapBuilder.new(**kwargs)
        @w = kwargs[:width]
        @h = kwargs[:height]
        @occupied_z1 = {}
      end

      def fill_tiled(key, x0 = 0, y0 = 0, w = @w, h = @h, z: 0)
        @builder.fill_tiled(key, x0, y0, w, h, z: z)
      end

      def place(key, dx, dy, z: 1, check_overlap: true)
        m = @builder.asset_meta(key)
        tw = m["tw"]
        th = m["th"]
        if z == 1 && check_overlap
          (0...th).each do |ry|
            (0...tw).each do |rx|
              tx = dx + rx
              ty = dy + ry
              if tx < 0 || ty < 0 || tx >= @w || ty >= @h
                raise "Out of bounds placing '#{key}' (#{tw}x#{th}) at (#{dx},#{dy}) on Map#{@builder.id}"
              end
              if @occupied_z1[[tx, ty]]
                raise "Overlap on Map#{@builder.id} at (#{tx},#{ty}): '#{key}' collides with '#{@occupied_z1[[tx, ty]]}'"
              end
              @occupied_z1[[tx, ty]] = "#{key}@(#{dx},#{dy})"
            end
          end
        end
        @builder.place(key, dx, dy, z: z)
      end

      # Fill a region with a multi-tile z=1 asset (e.g. tall_grass) with overlap checking
      def place_grid(key, x0, y0, cols, rows, z: 1)
        m = @builder.asset_meta(key)
        tw = m["tw"]
        th = m["th"]
        rows.times do |r|
          cols.times do |c|
            place(key, x0 + c * tw, y0 + r * th, z: z)
          end
        end
      end

      def build_room(**kwargs)
        @builder.build_room(**kwargs)
        # Mark walls and exit_mat as occupied on z=1 so furniture never overwrites them
        (0...@w).each do |x|
          (0..2).each { |y| @occupied_z1[[x, y]] = "room_wall" }
          @occupied_z1[[x, @h - 1]] = "room_wall"
        end
        (0...@h).each do |y|
          @occupied_z1[[0, y]] = "room_wall"
          @occupied_z1[[@w - 1, y]] = "room_wall"
        end
        if kwargs[:exit_x]
          ex = kwargs[:exit_x]
          @occupied_z1[[ex, @h - 2]] = "exit_mat"
          @occupied_z1[[ex + 1, @h - 2]] = "exit_mat"
        end
      end

      def add_npc(*args, **kwargs)
        @builder.add_npc(*args, **kwargs)
      end

      def add_transfer(*args, **kwargs)
        @builder.add_transfer(*args, **kwargs)
      end

      # Wire BOTH passable doorway tiles (door_dx - 1 and door_dx) on a building's bottom row
      def add_double_door(name, bld_key, bx, by, dest_map_id, dest_x, dest_y, dir: 8)
        m = @builder.asset_meta(bld_key)
        door_dx = m["door_dx"] || (m["tw"] / 2)
        door_y = by + m["th"] - 1
        @builder.add_transfer("#{name} L", bx + door_dx - 1, door_y, dest_map_id, dest_x, dest_y, dir: dir)
        @builder.add_transfer("#{name} R", bx + door_dx, door_y, dest_map_id, dest_x, dest_y, dir: dir)
      end

      def save!
        @builder.save!
      end
    end

    # =========================================================================
    # Map114: Ruta 3 — Viaducto del Levante (48x30, TS 32)
    # =========================================================================
    def build_map114
      m = CheckedMap.new(
        id: 114,
        name: "Ruta 3 — Viaducto del Levante",
        width: 48,
        height: 30,
        tileset_id: 32,
        bgm: "Route 3"
      )

      # 1. Base ocean & illuminated neon canals across full map
      m.fill_tiled("canal_water", 0, 0, 48, 30, z: 0)

      # 2. Three elevated coastal platforms divided by two vertical canals (x=13..15 and x=32..34)
      #    West platform: x=1..12, y=4..25 (+ west gateway x=0, y=12..17)
      m.fill_tiled("ground_asphalt", 1, 4, 12, 22, z: 0)
      m.fill_tiled("ground_slate", 0, 12, 13, 6, z: 0)
      m.fill_tiled("walk_boardwalk", 0, 13, 13, 3, z: 0)
      m.fill_tiled("walk_boardwalk", 2, 4, 10, 3, z: 0)
      m.fill_tiled("walk_boardwalk", 2, 23, 10, 3, z: 0)

      #    Central viaduct island: x=16..31, y=4..25
      m.fill_tiled("ground_asphalt", 16, 4, 16, 22, z: 0)
      m.fill_tiled("ground_slate", 16, 11, 16, 8, z: 0)
      m.fill_tiled("walk_boardwalk", 16, 13, 16, 3, z: 0)
      m.fill_tiled("walk_boardwalk", 18, 4, 12, 3, z: 0)
      m.fill_tiled("walk_boardwalk", 18, 23, 12, 3, z: 0)

      #    East platform: x=35..46, y=4..25 (+ east gateway x=47, y=12..17)
      m.fill_tiled("ground_asphalt", 35, 4, 12, 22, z: 0)
      m.fill_tiled("ground_slate", 35, 12, 13, 6, z: 0)
      m.fill_tiled("walk_boardwalk", 35, 13, 13, 3, z: 0)
      m.fill_tiled("walk_boardwalk", 36, 4, 10, 3, z: 0)
      m.fill_tiled("walk_boardwalk", 36, 23, 10, 3, z: 0)

      # 3. Arched neon canal bridges (5x4) spanning both canals cleanly
      #    Main viaduct crossings aligned with y=13..16 corridor
      m.place("canal_bridge", 12, 13, z: 1) # West Canal main bridge (x=12..16, y=13..16)
      m.place("canal_bridge", 31, 13, z: 1) # East Canal main bridge (x=31..35, y=13..16)
      #    Secondary scenic service crossings
      m.place("canal_bridge", 12, 21, z: 1) # West Canal south loop (x=12..16, y=21..24)
      m.place("canal_bridge", 31, 6, z: 1)  # East Canal north loop (x=31..35, y=6..9)

      # 4. Neon tall_grass (2x2) patches along north and south terraces
      m.place_grid("tall_grass", 4, 7, 3, 2, z: 1)   # West north (x=4..9, y=7..10)
      m.place_grid("tall_grass", 2, 18, 3, 2, z: 1)  # West south (x=2..7, y=18..21)
      m.place_grid("tall_grass", 19, 7, 4, 2, z: 1)  # Center north (x=19..26, y=7..10)
      m.place_grid("tall_grass", 20, 18, 4, 2, z: 1) # Center south (x=20..27, y=18..21)
      m.place_grid("tall_grass", 38, 7, 3, 2, z: 1)  # East north (x=38..43, y=7..10)
      m.place_grid("tall_grass", 37, 18, 3, 2, z: 1) # East south (x=37..42, y=18..21)

      # 5. Cyber palms (2x4) framing the waterfront corners
      [
        [1, 4], [10, 4],
        [17, 4], [28, 4],
        [44, 4],
        [17, 21], [44, 21]
      ].each { |x, y| m.place("cyber_palm", x, y, z: 1) }

      # 6. Floating holographic jellyfish beacons (2x4)
      [
        [17, 9],  # Center west beacon
        [28, 9],  # Center east beacon
        [36, 9]   # East welcome beacon
      ].each { |x, y| m.place("holo_jelly", x, y, z: 1) }

      # 7. Magenta cyberpunk street lamps (2x3)
      [
        [1, 9], [10, 9], [10, 17],
        [29, 17],
        [45, 9], [45, 17]
      ].each { |x, y| m.place("lamp_magenta", x, y, z: 1) }

      # 8. Rest stops: vending_pair (3x2), benches (2x1), parked motorcycles (2x1)
      m.place("vending_pair", 22, 4, z: 1)
      m.place("vending_pair", 38, 23, z: 1)

      m.place("bench", 19, 5, z: 1)
      m.place("bench", 26, 5, z: 1)
      m.place("bench", 4, 24, z: 1)

      m.place("moto_side", 8, 23, z: 1)
      m.place("moto_side", 21, 24, z: 1)
      m.place("moto_side", 41, 11, z: 1)

      # 9. Walkable neon puddles (2x1) on z=2 so they overlay wet stone cleanly
      [
        [6, 12], [22, 12], [25, 16], [39, 12], [42, 16]
      ].each { |x, y| m.place("puddle", x, y, z: 2, check_overlap: false) }

      # 10. Six living NPCs & patrolling drones
      m.add_npc(
        "Operador del Viaducto", 8, 12, "pc2089_operador",
        dir: 2, move_type: 0,
        text: [
          "OPERADOR: Bienvenido al Viaducto del Levante.",
          "Los canales reflejan las antenas de Leudal Neón al este."
        ]
      )
      m.add_npc(
        "Dron Baliza 01", 19, 12, "pc2089_dron",
        dir: 2, move_type: 1, step_anime: true,
        text: [
          "DRON-01: [BEEP] Humedad costera al 78%. Nivel de señal neón: ÓPTIMO."
        ]
      )
      m.add_npc(
        "Analista Costera", 24, 16, "pc2089_analista",
        dir: 8, move_type: 0,
        text: [
          "ANALISTA: Los Pokémon Eléctricos y de Agua prosperan en la hierba neón.",
          "¡Cuidado al cruzar los puentes si buscas combates!"
        ]
      )
      m.add_npc(
        "Corredor de Neón", 24, 6, "pc2089_ciudadano_b",
        dir: 2, move_type: 1,
        text: [
          "CORREDOR: Nada supera una bebida fría junto al canal tras salir de Neo-Mesagosa."
        ]
      )
      m.add_npc(
        "Dron Baliza 02", 38, 16, "pc2089_dron",
        dir: 8, move_type: 1, step_anime: true,
        text: [
          "DRON-02: [BEEP] Acceso a Leudal Neón a 100 metros. Transmisión de Lyra en directo."
        ]
      )
      m.add_npc(
        "Vigilante del Levante", 43, 12, "pc2089_ciudadano_b",
        dir: 2, move_type: 0,
        text: [
          "VIGILANTE: Sigue recto hacia el este para entrar en Leudal Neón.",
          "Verás los hologramas del Estudio de Lyra iluminando el cielo."
        ]
      )

      # 11. Route transfers
      #     West exit -> Map105 Neo-Mesagosa (x=61, y=27)
      (13..16).each do |y|
        m.add_transfer("Hacia Neo-Mesagosa", 0, y, 105, 61, 27, dir: 4)
      end
      #     East exit -> Map115 Leudal Neón (x=2, y=21)
      (13..16).each do |y|
        m.add_transfer("Hacia Leudal Neon", 47, y, 115, 2, 21, dir: 6)
      end

      m.save!
    end

    # =========================================================================
    # Map115: Leudal Neón (56x44, TS 32)
    # =========================================================================
    def build_map115
      m = CheckedMap.new(
        id: 115,
        name: "Leudal Neón",
        width: 56,
        height: 44,
        tileset_id: 32,
        bgm: "Cedolan City"
      )

      # 1. Full coastal bay & canal water base
      m.fill_tiled("canal_water", 0, 0, 56, 44, z: 0)

      # 2. Four districts carved by:
      #    - West Vertical Canal: x=16..18
      #    - East Vertical Canal: x=37..39
      #    - Central Horizontal Canal: y=24..26 (between x=16 and x=39)

      #    Barrio Oeste (Llegada, Clínica Costera y Parque Neón): x=2..15, y=3..40
      m.fill_tiled("ground_asphalt", 2, 3, 14, 38, z: 0)
      m.fill_tiled("ground_slate", 0, 19, 16, 6, z: 0)      # West gateway & main boulevard base
      m.fill_tiled("walk_boardwalk", 0, 20, 16, 3, z: 0)    # Main entry boardwalk (y=20..22)
      m.fill_tiled("ground_slate", 3, 9, 11, 10, z: 0)      # Clinic plaza
      m.fill_tiled("walk_boardwalk", 2, 3, 14, 3, z: 0)     # NW waterfront quay
      m.fill_tiled("walk_boardwalk", 2, 38, 14, 3, z: 0)    # SW waterfront quay
      m.fill_tiled("road_asphalt", 11, 15, 2, 23, z: 0)     # North-south west avenue

      #    Isla Norte-Central (Plaza Protagonista del Estudio Holográfico): x=19..36, y=3..23
      m.fill_tiled("ground_slate", 19, 3, 18, 21, z: 0)
      m.fill_tiled("walk_boardwalk", 19, 3, 18, 3, z: 0)    # North bay quay
      m.fill_tiled("walk_boardwalk", 19, 20, 18, 3, z: 0)   # Main central boulevard
      m.fill_tiled("road_asphalt", 27, 14, 2, 10, z: 0)     # Studio grand approach

      #    Central North-South Causeway across horizontal canal (y=24..26) joining Ramen Plaza (y=27..28)
      m.fill_tiled("ground_slate", 26, 24, 4, 4, z: 0)
      m.fill_tiled("road_asphalt", 27, 24, 2, 4, z: 0)

      #    Isla Sur-Central (Malecón del Ramen): x=19..36, y=27..40
      m.fill_tiled("ground_asphalt", 19, 27, 18, 14, z: 0)
      m.fill_tiled("ground_slate", 21, 28, 14, 10, z: 0)    # Ramen plaza
      m.fill_tiled("ground_slate", 26, 27, 4, 2, z: 0)      # Seamless causeway landing
      m.fill_tiled("walk_boardwalk", 19, 32, 6, 3, z: 0)    # South bridge promenade
      m.fill_tiled("walk_boardwalk", 19, 38, 18, 3, z: 0)   # South bay quay

      #    Barrio Este (Distrito Arcade & Streamers): x=40..52, y=3..40
      m.fill_tiled("ground_asphalt", 40, 3, 13, 38, z: 0)
      m.fill_tiled("ground_slate", 40, 10, 12, 17, z: 0)    # Arcade neon plaza
      m.fill_tiled("walk_boardwalk", 40, 3, 13, 3, z: 0)    # NE bay mirador quay
      m.fill_tiled("walk_boardwalk", 40, 20, 12, 3, z: 0)   # East main promenade
      m.fill_tiled("walk_boardwalk", 40, 38, 13, 3, z: 0)   # SE waterfront quay

      # 3. Exactly THREE iconic canal_bridge (5x4) crossings connecting the districts
      m.place("canal_bridge", 15, 19, z: 1) # Bridge 1: Barrio Oeste <-> Isla Norte-Central
      m.place("canal_bridge", 36, 19, z: 1) # Bridge 2: Isla Norte-Central <-> Barrio Este
      m.place("canal_bridge", 15, 31, z: 1) # Bridge 3: Barrio Oeste <-> Isla Sur-Central

      # 4. Four bespoke Leudal buildings — ZERO overlaps!
      m.place("clinica_leudal", 4, 10, z: 1)  # x=4..9,   y=10..14 (door_dx=4 -> doors x=7,8 y=14)
      m.place("estudio_holo", 25, 7, z: 1)    # x=25..30, y=7..13  (door_dx=3 -> doors x=27,28 y=13)
      m.place("salon_arcade", 43, 12, z: 1)   # x=43..48, y=12..16 (door_dx=3 -> doors x=45,46 y=16)
      m.place("bar_ramen", 25, 29, z: 1)      # x=25..30, y=29..33 (door_dx=2 -> doors x=26,27 y=33)

      # 5. Coastal neon tall_grass (2x2) zones
      m.place_grid("tall_grass", 4, 28, 3, 4, z: 1)  # SW coastal park (x=4..9, y=28..35)
      m.place_grid("tall_grass", 43, 30, 3, 3, z: 1) # SE coastal garden (x=43..48, y=30..35)

      # 6. Floating holo_jelly (2x4) landmarks
      [
        [21, 9],  [33, 9],  # Flanking Estudio Holográfico
        [22, 15], [32, 15], # Studio central plaza beacons
        [41, 6],  [50, 13], # Barrio Este beacons
        [33, 30]            # Isla Sur-Central ramen lantern beacon
      ].each { |x, y| m.place("holo_jelly", x, y, z: 1) }

      # 7. Cyber palms (2x4) along the bays and canals
      [
        [2, 4],   [13, 4],
        [20, 3],  [34, 3],
        [50, 4],
        [2, 24],  [12, 36],
        [20, 35], [34, 35],
        [50, 35]
      ].each { |x, y| m.place("cyber_palm", x, y, z: 1) }

      # 8. Magenta cyberpunk lamps (2x3) framing bridges and plazas
      [
        [13, 16], [13, 23],
        [20, 16], [34, 16],
        [40, 16], [40, 23],
        [21, 28], [49, 25]
      ].each { |x, y| m.place("lamp_magenta", x, y, z: 1) }

      # 9. Vending machine pairs (3x2)
      [
        [10, 12], # Next to Clínica Leudal
        [40, 10], # Arcade north-west corner
        [49, 18], # Arcade east promenade
        [31, 35]  # Ramen waterfront plaza
      ].each { |x, y| m.place("vending_pair", x, y, z: 1) }

      # 10. Waterfront benches (2x1)
      [
        [6, 6],   [9, 6],
        [23, 5],  [31, 5],
        [45, 5],
        [23, 36], [28, 36],
        [45, 38]
      ].each { |x, y| m.place("bench", x, y, z: 1) }

      # 11. Parked neon motorcycles (2x1)
      [
        [4, 17],  [13, 28],
        [25, 19],
        [43, 24], [46, 24]
      ].each { |x, y| m.place("moto_side", x, y, z: 1) }

      # 12. Reflective neon puddles (2x1) on z=2 (walkable)
      [
        [6, 16],  [8, 22],
        [24, 17], [29, 17], [26, 22],
        [44, 18], [47, 22],
        [25, 35], [42, 27]
      ].each { |x, y| m.place("puddle", x, y, z: 2, check_overlap: false) }

      # 13. Sixteen living NPCs & drones across all four districts
      m.add_npc(
        "Lider Lyra", 27, 16, "pc2089_lyra",
        dir: 2, move_type: 0,
        text: [
          "LYRA: ¡Hola, holo-espectadores de toda Paldea 2089!",
          "¿Vienes a desafiar el Estudio Holográfico de Leudal? ¡Te espero dentro en directo!"
        ]
      )
      m.add_npc(
        "Dron Camara 01", 25, 16, "pc2089_dron",
        dir: 6, move_type: 0, step_anime: true,
        text: ["DRON-CAM1: [REC ●] Enfocando a Líder Lyra. Audiencia actual: 2,4 millones."]
      )
      m.add_npc(
        "Dron Camara 02", 29, 16, "pc2089_dron",
        dir: 4, move_type: 0, step_anime: true,
        text: ["DRON-CAM2: [REC ●] Ángulo secundario estable. Reflejos de neón calibrados."]
      )
      m.add_npc(
        "Operadora de Canal", 6, 20, "pc2089_operador",
        dir: 2, move_type: 1,
        text: [
          "OPERADORA: ¡Bienvenido a Leudal Neón, la ciudad de los canales y streamers IA!",
          "Tienes la Clínica Costera justo al norte si tu equipo necesita recargar energía."
        ]
      )
      m.add_npc(
        "Fan de Lyra", 27, 18, "pc2089_ciudadano_a",
        dir: 8, move_type: 0,
        text: ["FAN: ¡Lyra está grabando el especial nocturno! ¡Salimos en el holograma gigante!"]
      )
      m.add_npc(
        "Streamer Local", 29, 18, "pc2089_ciudadano_b",
        dir: 8, move_type: 0,
        text: ["STREAMER: En Leudal, si tu combate no hace saltar chispas de neón, ¡no eres tendencia!"]
      )
      m.add_npc(
        "Analista de Audiencias", 23, 21, "pc2089_analista",
        dir: 6, move_type: 1,
        text: [
          "ANALISTA: Los servidores de SYNAPSE procesan cada combate emitido desde esta isla.",
          "Pero a veces los drones detectan anomalías de Protocolo Cero bajo el agua..."
        ]
      )
      m.add_npc(
        "Hacker de Canales", 42, 18, "pc2089_hacker",
        dir: 2, move_type: 1,
        text: [
          "HACKER: El Salón Recreativo y Cyber-Café del este es el mejor sitio para desconectar",
          "de las cámaras predictivas. ¡Pásate por dentro!"
        ]
      )
      m.add_npc(
        "Jugador Arcade", 47, 19, "pc2089_ciudadano_b",
        dir: 8, move_type: 0,
        text: ["JUGADOR: ¡Nadie ha superado mi puntuación en las cabinas neón esta semana!"]
      )
      m.add_npc(
        "Miradora del Puerto", 45, 7, "pc2089_ciudadano_a",
        dir: 8, move_type: 0,
        text: ["CIUDADANA: Por la noche, las medusas holográficas se reflejan en toda la bahía."]
      )
      m.add_npc(
        "Dron Repartidor", 45, 27, "pc2089_dron",
        dir: 2, move_type: 1, step_anime: true,
        text: ["DRON-ENVÍO: [BEEP] Pedido de ramen eléctrico rumbo al Distrito Arcade."]
      )
      m.add_npc(
        "Maestro del Ramen", 28, 34, "pc2089_operador",
        dir: 2, move_type: 0,
        text: [
          "CHEF: ¡Ramen Neón recién hecho junto al canal! Caldo de algas luminiscentes.",
          "Si buscas el salón completo con máquinas arcade, cruza al Distrito Este."
        ]
      )
      m.add_npc(
        "Comensal Nocturno", 24, 35, "pc2089_ciudadano_a",
        dir: 8, move_type: 0,
        text: ["COMENSAL: Este malecón huele a salitre, lluvia y caldo caliente. Insuperable."]
      )
      m.add_npc(
        "Ingeniero Hidraulico", 11, 16, "pc2089_ingeniero",
        dir: 6, move_type: 0,
        text: [
          "INGENIERO: Mantengo los tres puentes de vidrio neón y la pasarela central.",
          "Sin ellos, las mareas de Leudal aislarían el Estudio Holográfico."
        ]
      )
      m.add_npc(
        "Entrenadora Costera", 11, 31, "pc2089_analista",
        dir: 4, move_type: 1,
        text: [
          "ENTRENADORA: La hierba neón de la costa suroeste atrae Pokémon rarísimos.",
          "Ideal para entrenar antes de enfrentarte a Lyra."
        ]
      )
      m.add_npc(
        "Dron Patrulla Sur", 27, 27, "pc2089_dron",
        dir: 2, move_type: 1, step_anime: true,
        text: ["DRON-SUR: [BEEP] Pasarela del canal central despejada. Tránsito seguro."]
      )

      # 14. Bidirectional Door Transfers -> Map116, Map117, Map118 + Bar Ramen flavor trigger
      m.add_double_door("Puerta Estudio Holo", "estudio_holo", 25, 7, 116, 12, 20, dir: 8)
      m.add_double_door("Puerta Salon Arcade", "salon_arcade", 43, 12, 117, 11, 14, dir: 8)
      m.add_double_door("Puerta Clinica Leudal", "clinica_leudal", 4, 10, 118, 10, 13, dir: 8)

      #     Interactive flavor event at Bar Ramen doorway (no mismatched warp)
      m.add_npc(
        "Cartel Bar Ramen", 26, 33, "",
        dir: 2, move_type: 0,
        text: [
          "BAR DE RAMEN NEÓN — Barra exterior abierta 24h.",
          "Habla con el chef en la terraza o visita el Cyber-Café & Salón Recreativo al este."
        ]
      )

      # 15. West Exit -> Map114 Ruta 3 (x=45, y=14)
      (20..23).each do |y|
        m.add_transfer("Hacia Ruta 3", 0, y, 114, 45, 14, dir: 4)
      end

      m.save!
    end

    # =========================================================================
    # Map116: Estudio Holográfico de Leudal (24x22, TS 36)
    # =========================================================================
    def build_map116
      m = CheckedMap.new(
        id: 116,
        name: "Estudio Holográfico de Leudal",
        width: 24,
        height: 22,
        tileset_id: 36,
        bgm: "Gym"
      )

      m.build_room(
        wall_key: "wall_neon",
        floor_key: "floor_neon",
        exit_x: 11,
        exit_map: 115,
        exit_tx: 28,
        exit_ty: 14
      )

      # Central Poké-Circuit broadcast battle arena (4x4, walkable)
      m.place("arena_pokecircuit", 10, 9, z: 1)

      # Flanking neon rugs (3x2, walkable) for studio audience zones
      m.place("neon_rug", 6, 15, z: 1)
      m.place("neon_rug", 15, 15, z: 1)

      # Two iconic holographic jellyfish projectors (2x3)
      m.place("holo_jelly", 5, 8, z: 1)
      m.place("holo_jelly", 17, 8, z: 1)

      # Central director holo_table (4x3) + flanking signal monoliths (1x2)
      m.place("holo_table", 10, 4, z: 1)
      m.place("monolith_int", 8, 4, z: 1)
      m.place("monolith_int", 15, 4, z: 1)

      # Server racks (2x3) powering the holographic broadcast
      m.place("server_rack", 2, 3, z: 1)
      m.place("server_rack", 4, 3, z: 1)
      m.place("server_rack", 18, 3, z: 1)
      m.place("server_rack", 20, 3, z: 1)

      # Broadcast control consoles (3x2) & guest benches (2x1)
      m.place("hacker_desk", 2, 13, z: 1)
      m.place("hacker_desk", 19, 13, z: 1)
      m.place("bench_int", 3, 18, z: 1)
      m.place("bench_int", 19, 18, z: 1)

      # Living Gym Leader & broadcast crew (7 NPCs/drones)
      m.add_npc(
        "Lider Lyra", 11, 7, "pc2089_lyra",
        dir: 2, move_type: 0,
        text: [
          "LYRA: ¡Luces, drones, acción! Bienvenido al Estudio Holográfico de Leudal.",
          "¿Listo para deslumbrar a toda Paldea sobre el circuito de combate?"
        ]
      )
      m.add_npc(
        "Director de Emision", 3, 15, "pc2089_operador",
        dir: 8, move_type: 0,
        text: ["DIRECTOR: Mezclador de cámaras listo. ¡Entramos en directo en 3, 2, 1!"]
      )
      m.add_npc(
        "Tecnica de Hologramas", 20, 15, "pc2089_analista",
        dir: 8, move_type: 0,
        text: ["TÉCNICA: Proyectores de medusas al 100%. La arena Poké-Circuito brilla al máximo."]
      )
      m.add_npc(
        "Dron Camara A", 8, 10, "pc2089_dron",
        dir: 6, move_type: 0, step_anime: true,
        text: ["DRON-A: [EN DIRECTO] Capturando plano general de la arena."]
      )
      m.add_npc(
        "Dron Camara B", 15, 10, "pc2089_dron",
        dir: 4, move_type: 0, step_anime: true,
        text: ["DRON-B: [EN DIRECTO] Medición de amperaje y espectacularidad activa."]
      )
      m.add_npc(
        "Streamer Invitada", 7, 16, "pc2089_ciudadano_a",
        dir: 8, move_type: 1,
        text: ["STREAMER: ¡Los seguidores del chat están apostando por un combate legendario!"]
      )
      m.add_npc(
        "Recepcionista del Plato", 15, 18, "pc2089_ciudadano_b",
        dir: 4, move_type: 0,
        text: [
          "GUÍA: ¡Bienvenido al Gimnasio de Leudal Neón!",
          "Lyra domina estrategias eléctricas y combos de alta sincronización. ¡Mucha suerte!"
        ]
      )

      m.save!
    end

    # =========================================================================
    # Map117: Cyber-Café & Salón Recreativo (22x16, TS 36)
    # =========================================================================
    def build_map117
      m = CheckedMap.new(
        id: 117,
        name: "Cyber-Café & Salón Recreativo",
        width: 22,
        height: 16,
        tileset_id: 36,
        bgm: "Game Corner"
      )

      m.build_room(
        wall_key: "wall_neon",
        floor_key: "floor_neon",
        exit_x: 10,
        exit_map: 115,
        exit_tx: 46,
        exit_ty: 17
      )

      # West cyber-bar & ramen kiosk
      m.place("ramen_kiosk", 2, 3, z: 1)  # x=2..4, y=3..5
      m.place("bar_counter", 6, 4, z: 1)  # x=6..9, y=4..5 (bartender behind at y=3)

      # East arcade, vending & LAN gaming zone
      m.place("vending_pair", 12, 3, z: 1)  # x=12..14, y=3..4
      m.place("hacker_desk", 16, 3, z: 1)   # x=16..18, y=3..4
      m.place("monolith_int", 20, 3, z: 1)  # x=20, y=3..4
      m.place("hacker_desk", 14, 7, z: 1)   # x=14..16, y=7..8
      m.place("holo_jelly", 19, 8, z: 1)    # x=19..20, y=8..10

      # Neon rugs (3x2, walkable) & lounge benches (2x1)
      m.place("neon_rug", 3, 9, z: 1)
      m.place("neon_rug", 9, 9, z: 1)
      m.place("bench_int", 3, 12, z: 1)
      m.place("bench_int", 15, 11, z: 1)

      # 6 lively NPCs & service drone
      m.add_npc(
        "Barista Neon", 7, 3, "pc2089_operador",
        dir: 2, move_type: 0,
        text: [
          "BARISTA: ¡Bienvenido al Cyber-Café de Leudal!",
          "Ramen humeante, café sintético y la mejor red arcade de la costa."
        ]
      )
      m.add_npc(
        "Hacker Gamer", 17, 5, "pc2089_hacker",
        dir: 8, move_type: 0,
        text: [
          "HACKER: Shhh... estoy a punto de batir el récord mundial de Simulador Cero.",
          "Dicen que los servidores del Estudio esconden archivos de 2089."
        ]
      )
      m.add_npc(
        "Jugadora Pro", 15, 9, "pc2089_ciudadano_a",
        dir: 8, move_type: 0,
        text: ["JUGADORA: ¿Un combate amistoso en red local o prefieres retar a Lyra primero?"]
      )
      m.add_npc(
        "Cliente del Ramen", 6, 6, "pc2089_ciudadano_b",
        dir: 8, move_type: 0,
        text: ["CLIENTE: Este bol de ramen picante devuelve la vida después de cruzar el viaducto."]
      )
      m.add_npc(
        "Analista Nocturna", 4, 10, "pc2089_analista",
        dir: 6, move_type: 1,
        text: ["ANALISTA: Aquí nos reunimos los técnicos del puerto cuando termina el turno."]
      )
      m.add_npc(
        "Dron Camarero", 11, 7, "pc2089_dron",
        dir: 2, move_type: 1, step_anime: true,
        text: ["DRON-CAFÉ: [BEEP] Refresco de bayas neón servido a 4 grados."]
      )

      m.save!
    end

    # =========================================================================
    # Map118: Clínica Costera Leudal (20x15, TS 36)
    # =========================================================================
    def build_map118
      m = CheckedMap.new(
        id: 118,
        name: "Clínica Costera Leudal",
        width: 20,
        height: 15,
        tileset_id: 36,
        bgm: "Poke Center"
      )

      m.build_room(
        wall_key: "wall_neon",
        floor_key: "floor_synapse",
        exit_x: 9,
        exit_map: 115,
        exit_tx: 8,
        exit_ty: 15
      )

      # Central healing counter (4x2)
      m.place("clinic_counter", 8, 4, z: 1) # x=8..11, y=4..5

      # Symmetric soothing holo_jelly beacons (2x3)
      m.place("holo_jelly", 2, 3, z: 1)
      m.place("holo_jelly", 17, 3, z: 1)

      # Medical diagnostic server & supply vending machines
      m.place("server_rack", 5, 3, z: 1)    # x=5..6, y=3..5
      m.place("vending_pair", 13, 3, z: 1)  # x=13..15, y=3..4

      # Reception carpet (3x2, walkable), triage terminal (3x2) & waiting benches (2x1)
      m.place("neon_rug", 8, 8, z: 1)
      m.place("hacker_desk", 15, 8, z: 1)
      m.place("bench_int", 3, 9, z: 1)
      m.place("bench_int", 3, 11, z: 1)
      m.place("bench_int", 15, 12, z: 1)

      # Medical staff, trainers & healing drone (6 NPCs)
      m.add_npc(
        "Enfermera Jefe", 9, 3, "pc2089_operador",
        dir: 2, move_type: 0,
        text: [
          "ENFERMERA: ¡Bienvenido a la Clínica Costera de Leudal!",
          "Nuestros módulos SYNAPSE restauran a tus Pokémon en segundos."
        ]
      )
      m.add_npc(
        "Asistente Medica", 12, 5, "pc2089_operador",
        dir: 2, move_type: 0,
        text: [
          "ASISTENTE: ¿Necesitas atención inmediata tras un combate en el Estadio de Lyra?",
          "El mostrador principal está siempre operativo."
        ]
      )
      m.add_npc(
        "Medica de Campo", 16, 10, "pc2089_analista",
        dir: 8, move_type: 0,
        text: [
          "MÉDICA: Monitorizamos la salud eléctrica de los Pokémon de la zona costera.",
          "Las luces de medusa holográfica reducen el estrés post-combate."
        ]
      )
      m.add_npc(
        "Entrenador Costero", 5, 9, "pc2089_ciudadano_b",
        dir: 4, move_type: 1,
        text: ["ENTRENADOR: Mi equipo quedó agotado en Ruta 3, pero aquí los dejan como nuevos."]
      )
      m.add_npc(
        "Entrenadora de Leudal", 13, 6, "pc2089_ciudadano_a",
        dir: 8, move_type: 0,
        text: ["ENTRENADORA: Siempre compro bebidas frescas en la máquina antes de retar a Lyra."]
      )
      m.add_npc(
        "Dron Medico", 6, 7, "pc2089_dron",
        dir: 6, move_type: 1, step_anime: true,
        text: ["DRON-MED: [BEEP] Signos vitales estables. Nivel de carga al 100%."]
      )

      m.save!
    end

    def build_all!
      paths = [
        build_map114,
        build_map115,
        build_map116,
        build_map117,
        build_map118
      ]
      paths.each { |p| puts "Generated: #{p}" }
      paths
    end
  end
end

if __FILE__ == $PROGRAM_NAME
  PaldeaZones::Leudal.build_all!
end
