#!/usr/bin/env ruby
# frozen_string_literal: true
# Zone Builder: Sur & Capital (Cabo Remache, Ruta 1 Autovía Solar, Neo-Mesagosa + all interiors)
# Generates real RGSS1 .rxdata maps: Map100 .. Map109 in LA BASE DE SKY/Data/
# Does NOT touch MapInfos.rxdata.

require_relative "../paldea_map_lib"

module PaldeaZones
  module SouthAndMetro
    include PaldeaBuilder

    # Strict collision-checked placement helper for layer 1+ assets so ZERO assets overlap or clip.
    class CheckedPlacer
      def initialize(mb)
        @mb = mb
        @w = mb.map.width
        @h = mb.map.height
        @occ = { 1 => {}, 2 => {} }
      end

      def place(key, dx, dy, z: 1, allow_overlap: false)
        m = @mb.asset_meta(key)
        tw = m["tw"].to_i
        th = m["th"].to_i
        if dx < 0 || dy < 0 || dx + tw > @w || dy + th > @h
          raise "Out-of-bounds asset '#{key}' (#{tw}x#{th}) at (#{dx},#{dy}) on Map#{@mb.id} (#{@w}x#{@h})"
        end
        if !allow_overlap && @occ.key?(z)
          (0...th).each do |ry|
            (0...tw).each do |rx|
              coord = [dx + rx, dy + ry]
              if (prev = @occ[z][coord])
                raise "Overlap on Map#{@mb.id} z=#{z} at #{coord.inspect}: '#{key}' collided with '#{prev}'"
              end
              @occ[z][coord] = "#{key}@(#{dx},#{dy})"
            end
          end
        end
        @mb.place(key, dx, dy, z: z)
      end

      def place_row(key, x0, y0, count, step_x: nil, z: 1)
        m = @mb.asset_meta(key)
        sx = step_x || m["tw"].to_i
        count.times { |i| place(key, x0 + i * sx, y0, z: z) }
      end

      def place_col(key, x0, y0, count, step_y: nil, z: 1)
        m = @mb.asset_meta(key)
        sy = step_y || m["th"].to_i
        count.times { |i| place(key, x0, y0 + i * sy, z: z) }
      end

      # Wires both passable tiles of a building's 2-tile doorway (door_dx - 1 and door_dx).
      def add_wide_door(name, bld_key, bx, by, dest_map_id, dest_x, dest_y, dir: 8)
        m = @mb.asset_meta(bld_key)
        door_dx = (m["door_dx"] || (m["tw"] / 2)).to_i
        door_y = by + m["th"].to_i - 1
        @mb.add_transfer(name, bx + door_dx, door_y, dest_map_id, dest_x, dest_y, dir: dir)
        if door_dx > 0
          @mb.add_transfer(name, bx + door_dx - 1, door_y, dest_map_id, dest_x, dest_y, dir: dir)
        end
      end
    end

    def self.build_all!
      paths = []
      paths << build_map100_cabo_remache
      paths << build_map101_casa_ari
      paths << build_map102_taller_sora
      paths << build_map103_terminal_portuaria
      paths << build_map104_ruta1_autovia_solar
      paths << build_map105_neo_mesagosa
      paths << build_map106_clinica_synapse
      paths << build_map107_torre_synapse
      paths << build_map108_estadio_neo_mesagosa
      paths << build_map109_mercado_negro
      paths
    end

    # =========================================================================
    # Map100 — Cabo Remache (48x38, TS 30)
    # =========================================================================
    def self.build_map100_cabo_remache
      mb = MapBuilder.new(
        id: 100, name: "Cabo Remache", width: 48, height: 38,
        tileset_id: 30, bgm: "Lappet Town"
      )
      cp = CheckedPlacer.new(mb)

      # --- Layer 0: Base terrain ---
      mb.fill_tiled("ground_asphalt", 0, 0, 48, 38, z: 0)

      # Wild grassy coastal outskirts (NW & NE)
      mb.fill_tiled("ground_turf", 2, 4, 16, 10, z: 0)
      mb.fill_tiled("ground_turf", 30, 4, 16, 8, z: 0)
      mb.fill_tiled("tall_grass", 4, 5, 10, 6, z: 0)
      mb.fill_tiled("tall_grass", 33, 5, 10, 4, z: 0)

      # Nocturnal sea in lower third
      mb.fill_tiled("ground_sea", 0, 28, 48, 10, z: 0)

      # Main asphalt street network & central slate plaza
      mb.fill_tiled("road_asphalt", 21, 0, 6, 24, z: 0)
      mb.fill_tiled("road_asphalt", 4, 18, 40, 3, z: 0)
      mb.fill_tiled("ground_slate", 17, 12, 14, 10, z: 0)
      mb.place("plaza_circuit", 22, 14, z: 0)

      # Waterfront boardwalk promenade & south port piers over the sea
      mb.fill_tiled("walk_boardwalk", 2, 22, 44, 2, z: 0)
      mb.fill_tiled("walk_boardwalk", 20, 24, 24, 10, z: 0)
      mb.fill_tiled("walk_boardwalk", 12, 29, 8, 4, z: 0) # West lookout jetty

      # --- Layer 1: Natural perimeter (dark_pine 2x4) leaving north exit x=21..26 open ---
      [0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 28, 30, 32, 34, 36, 38, 40, 42, 44, 46].each do |x|
        cp.place("dark_pine", x, 0, z: 1)
      end
      [4, 8, 12, 16, 20].each do |y|
        cp.place("dark_pine", 0, y, z: 1)
        cp.place("dark_pine", 46, y, z: 1)
      end

      # Coastal cliffs separating town from sea (left & far right of pier)
      [0, 4, 8, 12, 16, 44].each { |x| cp.place("coastal_cliff", x, 24, z: 1) }

      # Fences around tall_grass reserves (leaving clear entrances) & cliffside railing
      cp.place("cyber_fence", 4, 11, z: 1)
      cp.place("cyber_fence", 12, 11, z: 1)
      cp.place("cyber_fence", 32, 9, z: 1)
      cp.place("cyber_fence", 40, 9, z: 1)
      cp.place("cyber_fence", 4, 22, z: 1)
      cp.place("cyber_fence", 8, 22, z: 1)
      cp.place("cyber_fence", 12, 22, z: 1)

      # --- Buildings (verified non-overlapping) ---
      # Casa de Ari (mercado_datos 6x5, door_dx=4 -> doors at x=9,10 y=17)
      cp.place("mercado_datos", 6, 13, z: 1)
      cp.add_wide_door("Casa de Ari", "mercado_datos", 6, 13, 101, 8, 12, dir: 8)

      # Puesto de fideos de Tía Rosario (ramen_kiosk 3x3)
      cp.place("ramen_kiosk", 13, 15, z: 1)

      # Taller Analógico de Sora (taller_sora 6x5, door_dx=4 -> doors at x=34,35 y=17)
      cp.place("taller_sora", 31, 13, z: 1)
      cp.add_wide_door("Taller de Sora", "taller_sora", 31, 13, 102, 9, 14, dir: 8)

      # Clínica Neón portuaria (clinica_neon 6x5, landmark / automated branch)
      cp.place("clinica_neon", 39, 13, z: 1)

      # Terminal Portuaria sobre el muelle (terminal_puerto 7x5, door_dx=5 -> doors at x=35,36 y=29)
      cp.place("terminal_puerto", 31, 25, z: 1)
      cp.add_wide_door("Terminal Portuaria", "terminal_puerto", 31, 25, 103, 10, 14, dir: 8)

      # --- Streetlights, motos, benches, puddles, bollards, urban detail ---
      [[20, 4], [27, 4], [20, 9], [27, 9], [18, 12], [29, 12], [18, 20], [29, 20], [20, 26], [27, 26], [39, 26], [42, 26]].each do |lx, ly|
        cp.place("lamp_cyan", lx, ly, z: 1)
      end
      [[5, 16], [38, 16], [19, 31]].each { |lx, ly| cp.place("lamp_pink", lx, ly, z: 1) }

      cp.place("bollard_holo", 21, 24, z: 1)
      cp.place("bollard_holo", 26, 24, z: 1)
      cp.place("bollard_holo", 21, 31, z: 1)
      cp.place("bollard_holo", 26, 31, z: 1)
      cp.place("monolith", 17, 22, z: 1)

      cp.place("moto_side", 3, 17, z: 1)
      cp.place("moto_side", 37, 21, z: 1)
      cp.place("moto_front", 29, 16, z: 1)
      cp.place("moto_front", 40, 28, z: 1)

      cp.place("bench", 18, 15, z: 1)
      cp.place("bench", 27, 15, z: 1)
      cp.place("bench", 23, 32, z: 1)

      cp.place("elec_box", 3, 15, z: 1)
      cp.place("elec_box", 39, 24, z: 1)
      cp.place("trash_bin", 16, 17, z: 1)
      cp.place("trash_bin", 30, 17, z: 1)

      # Rain puddles (walkable overlays on z: 1)
      [[22, 7], [24, 19], [12, 20], [33, 21], [23, 27]].each { |px, py| cp.place("puddle", px, py, z: 1) }

      # Overhead floating drone props on z: 2
      cp.place("drone_prop", 23, 13, z: 2)
      cp.place("drone_prop", 35, 24, z: 2)

      # --- North exit to Map104 (Ruta 1 — Autovía Solar Caída) ---
      (21..26).each do |x|
        mb.add_transfer("Ruta 1 Norte", x, 0, 104, 16, 44, dir: 8)
      end

      # --- 13 Living NPCs with pc2089_* sprites ---
      mb.add_npc("Sora Kuroda", 34, 19, "pc2089_sora", dir: 2, text: [
        "Sora: Si buscas respuestas fuera de ORÁCULO, entra a mi taller.",
        "Aquí todavía afinamos equipos Pokémon sin un solo chip de SYNAPSE."
      ])
      mb.add_npc("Tía Rosario", 15, 19, "pc2089_rosario", dir: 2, text: [
        "Tía Rosario: ¡Ari! Antes de subir por la Autovía Solar, tómate un caldo caliente.",
        "Cabo Remache sigue latiendo gracias a los que no vendemos nuestra señal."
      ])
      mb.add_npc("Kael Vance", 24, 5, "pc2089_kael", dir: 2, text: [
        "Kael: Mi visor ORÁCULO v4 calcula un 91% de derrota si sales sin licencia.",
        "Demuéstrame en Ruta 1 que el entrenamiento analógico aún vale algo."
      ])
      mb.add_npc("Corredor Analógico", 9, 12, "pc2089_ari", dir: 2, text: [
        "Corredor: ¿Te gusta mi chaqueta? Es el corte clásico de mensajeros de Cabo Remache.",
        "La hierba vallada del puerto está llena de Pokémon que escapan de los drones."
      ])
      mb.add_npc("Operador Clínica", 41, 18, "pc2089_operador", dir: 2, text: [
        "Operador SYNAPSE: Esta sucursal portuaria opera bajo toque de queda automático.",
        "Para atención biométrica oficial, acuda a la Clínica SYNAPSE en Neo-Mesagosa."
      ])
      mb.add_npc("Operador Portuario", 34, 30, "pc2089_operador", dir: 2, text: [
        "Operador: Control aduanero activo. La Terminal Portuaria exige permiso para el ferry."
      ])
      mb.add_npc("Ingeniero del Muelle", 24, 29, "pc2089_ingeniero", dir: 6, move_type: 1, text: [
        "Ingeniero: Las grúas son viejas, pero nunca se cuelgan con actualizaciones de ORÁCULO."
      ])
      mb.add_npc("Hacker Vigía", 14, 30, "pc2089_hacker", dir: 6, text: [
        "Hacker: Desde este espigón interceptamos paquetes sueltos de Neo-Mesagosa.",
        "Recuerda la frecuencia 7.3 cuando bajes al Mercado Negro."
      ])
      mb.add_npc("Ciudadano Portuario", 21, 16, "pc2089_ciudadano_a", dir: 2, move_type: 1, text: [
        "Vecino: Mi lentilla ORÁCULO Lite dice que va a llover toda la semana en el puerto."
      ])
      mb.add_npc("Ciudadana Visitante", 26, 17, "pc2089_ciudadano_b", dir: 4, move_type: 1, text: [
        "Visitante: Qué extraño ver farolas de neón reflejándose sobre madera vieja y salitre."
      ])
      mb.add_npc("Analista de Campo", 10, 21, "pc2089_analista", dir: 8, text: [
        "Analista: Zona de baja telemetría confirmada. Demasiadas jaulas Faraday en este barrio."
      ])
      mb.add_npc("Dron Censal 1", 23, 11, "pc2089_dron", dir: 2, move_type: 1, step_anime: true, text: [
        "[DRON CENSAL]: Escaneo biométrico en curso... Sin perfil SYNAPSE detectado."
      ])
      mb.add_npc("Dron Censal 2", 28, 27, "pc2089_dron", dir: 4, move_type: 1, step_anime: true, text: [
        "[DRON PORTUARIO]: Perímetro marítimo de Cabo Remache bajo vigilancia nominal."
      ])

      mb.save!
    end

    # =========================================================================
    # Map101 — Casa de Ari (18x14, TS 36)
    # =========================================================================
    def self.build_map101_casa_ari
      mb = MapBuilder.new(
        id: 101, name: "Casa de Ari", width: 18, height: 14,
        tileset_id: 36, parent_id: 100, bgm: "Lappet Town"
      )
      mb.build_room(wall_key: "wall_workshop", floor_key: "floor_wood",
                    exit_x: 8, exit_map: 100, exit_tx: 10, exit_ty: 18)
      cp = CheckedPlacer.new(mb)

      cp.place("cyber_bed", 2, 4, z: 1)
      cp.place("hacker_desk", 6, 3, z: 1)
      cp.place("monolith_int", 11, 3, z: 1)
      cp.place("neon_rug", 7, 7, z: 1)
      cp.place("bench_int", 13, 5, z: 1)
      cp.place("bench_int", 13, 8, z: 1)
      cp.place("bio_planter", 2, 10, z: 1)
      cp.place("crates_crio", 14, 10, z: 1)

      mb.add_npc("Tía Rosario", 12, 7, "pc2089_rosario", dir: 4, text: [
        "Tía Rosario: Buenos días, Ari. Sora dejó un recado urgente en el escritorio.",
        "Pásate por su Taller Analógico en el barrio este antes de salir del puerto."
      ])

      mb.save!
    end

    # =========================================================================
    # Map102 — Taller Analógico de Sora (20x16, TS 36)
    # =========================================================================
    def self.build_map102_taller_sora
      mb = MapBuilder.new(
        id: 102, name: "Taller Analógico de Sora", width: 20, height: 16,
        tileset_id: 36, parent_id: 100, bgm: "Lab"
      )
      mb.build_room(wall_key: "wall_workshop", floor_key: "floor_workshop",
                    exit_x: 9, exit_map: 100, exit_tx: 35, exit_ty: 18)
      cp = CheckedPlacer.new(mb)

      cp.place("hacker_desk", 2, 3, z: 1)
      cp.place("hacker_desk", 15, 3, z: 1)
      cp.place("server_rack", 6, 3, z: 1)
      cp.place("server_rack", 12, 3, z: 1)
      cp.place("holo_table", 8, 7, z: 1)
      cp.place("robot_arm", 3, 8, z: 1)
      cp.place("robot_arm", 15, 8, z: 1)
      cp.place("neon_rug", 8, 11, z: 1)
      cp.place("crates_crio", 2, 12, z: 1)
      cp.place("crates_crio", 16, 12, z: 1)

      mb.add_npc("Sora Kuroda", 10, 6, "pc2089_sora", dir: 2, text: [
        "Sora: Bienvenido a la última jaula Faraday decente del sur de Paldea.",
        "Aquí elegirás a tu compañero y calibraremos el Visor Analógico contra ORÁCULO."
      ])
      mb.add_npc("Aprendiz Tuerca", 5, 10, "pc2089_hacker", dir: 6, text: [
        "Tuerca: Cada golpe imprevisto dispara la Entropía y vuelve ciego al predictor SYNAPSE."
      ])
      mb.add_npc("Dron Reprogramado", 14, 11, "pc2089_dron", dir: 4, move_type: 1, step_anime: true, text: [
        "[DRON ANALÓGICO]: Telemetría desconectada. Modo de diagnóstico local activo."
      ])

      mb.save!
    end

    # =========================================================================
    # Map103 — Terminal Portuaria (22x16, TS 36)
    # =========================================================================
    def self.build_map103_terminal_portuaria
      mb = MapBuilder.new(
        id: 103, name: "Terminal Portuaria", width: 22, height: 16,
        tileset_id: 36, parent_id: 100, bgm: "Poke Mart"
      )
      mb.build_room(wall_key: "wall_synapse", floor_key: "floor_forge",
                    exit_x: 10, exit_map: 100, exit_tx: 36, exit_ty: 30)
      cp = CheckedPlacer.new(mb)

      cp.place("bar_counter", 9, 4, z: 1)
      cp.place("crates_crio", 2, 4, z: 1)
      cp.place("crates_crio", 5, 4, z: 1)
      cp.place("crates_crio", 2, 7, z: 1)
      cp.place("vending_pair", 16, 3, z: 1)
      cp.place("monolith_int", 7, 8, z: 1)
      cp.place("monolith_int", 14, 8, z: 1)
      cp.place("bench_int", 16, 9, z: 1)
      cp.place("bench_int", 16, 12, z: 1)
      cp.place("bench_int", 3, 12, z: 1)

      mb.add_npc("Capitán e Ingeniero", 10, 3, "pc2089_ingeniero", dir: 2, text: [
        "Capitán: El ferry costero hacia Leudal Neón zarpa cuando la aduana suelte el amarre.",
        "Tráeme un Pase Costero y cruzaremos el estrecho sin pasar por radares."
      ])
      mb.add_npc("Operador de Aduanas", 6, 10, "pc2089_operador", dir: 6, text: [
        "Operador: Todos los pasajeros deben atravesar los arcos escáner SYNAPSE."
      ])
      mb.add_npc("Ingeniero de Carga", 4, 7, "pc2089_ingeniero", dir: 4, text: [
        "Mecánico: Estas cajas vienen de Fundición Cinder; todavía queman al tacto."
      ])
      mb.add_npc("Viajero de Neo-Mesagosa", 18, 10, "pc2089_ciudadano_a", dir: 4, text: [
        "Viajero: Dicen que el Estadio de Neo-Mesagosa tiene entradas agotadas para Nadia Voss."
      ])
      mb.add_npc("Pasajera Costera", 4, 11, "pc2089_ciudadano_b", dir: 6, move_type: 1, text: [
        "Pasajera: Ojalá el barco salga pronto; prefiero el mar al tráfico de la Autovía Solar."
      ])

      mb.save!
    end

    # =========================================================================
    # Map104 — Ruta 1 — Autovía Solar Caída (36x46, TS 30)
    # =========================================================================
    def self.build_map104_ruta1_autovia_solar
      mb = MapBuilder.new(
        id: 104, name: "Ruta 1 — Autovía Solar Caída", width: 36, height: 46,
        tileset_id: 30, bgm: "Route 1"
      )
      cp = CheckedPlacer.new(mb)

      # --- Layer 0: Base terrain ---
      mb.fill_tiled("ground_turf", 0, 0, 36, 46, z: 0)

      # Central vertical solar highway
      mb.fill_tiled("road_asphalt", 14, 0, 8, 46, z: 0)

      # Lateral metallic service grates
      mb.fill_tiled("walk_grate", 11, 4, 3, 38, z: 0)
      mb.fill_tiled("walk_grate", 22, 4, 3, 38, z: 0)

      # Mid-route toll plaza terrace & northern roadside rest area
      mb.fill_tiled("ground_slate", 9, 20, 18, 6, z: 0)
      mb.fill_tiled("ground_slate", 22, 8, 10, 7, z: 0)

      # Large wild tall_grass patches
      mb.fill_tiled("tall_grass", 3, 29, 8, 12, z: 0)
      mb.fill_tiled("tall_grass", 25, 28, 8, 12, z: 0)
      mb.fill_tiled("tall_grass", 3, 6, 8, 12, z: 0)
      mb.fill_tiled("tall_grass", 25, 16, 8, 9, z: 0)

      # --- Layer 1: Pine borders (leaving north & south highway x=14..21 completely open) ---
      [0, 2, 4, 6, 8, 10, 12, 22, 24, 26, 28, 30, 32, 34].each do |x|
        cp.place("dark_pine", x, 0, z: 1)
      end
      [2, 4, 6, 8, 10, 12, 22, 24, 26, 28, 30, 32].each do |x|
        cp.place("dark_pine", x, 42, z: 1)
      end
      [4, 8, 12, 16, 20, 24, 28, 32, 36, 40].each do |y|
        cp.place("dark_pine", 0, y, z: 1)
        cp.place("dark_pine", 34, y, z: 1)
      end
      cp.place("elec_box", 0, 44, z: 1)
      cp.place("elec_box", 34, 44, z: 1)

      # Roadside Ramen Kiosk & rest stop
      cp.place("ramen_kiosk", 27, 9, z: 1)
      cp.place("lamp_pink", 26, 9, z: 1)
      cp.place("bench", 24, 11, z: 1)
      cp.place("bench", 30, 12, z: 1)
      cp.place("moto_side", 25, 13, z: 1)

      # Highway guardrails (cyber_fence 4x2)
      [[10, 18], [22, 18], [10, 26], [22, 26], [10, 40], [22, 40]].each do |fx, fy|
        cp.place("cyber_fence", fx, fy, z: 1)
      end

      # Streetlights along highway shoulders
      [6, 14, 22, 30, 38].each do |ly|
        cp.place("lamp_cyan", 13, ly, z: 1)
        cp.place("lamp_cyan", 22, ly, z: 1)
      end

      # Tollgate bollards, signpost monolith, parked bikes, puddles
      cp.place("bollard_holo", 14, 21, z: 1)
      cp.place("bollard_holo", 21, 21, z: 1)
      cp.place("monolith", 23, 4, z: 1)
      cp.place("moto_side", 11, 33, z: 1)
      cp.place("moto_side", 23, 35, z: 1)
      cp.place("moto_side", 11, 10, z: 1)
      cp.place("moto_front", 24, 21, z: 1)

      [[16, 11], [18, 19], [15, 29], [19, 37], [17, 41]].each { |px, py| cp.place("puddle", px, py, z: 1) }

      # --- Route Transfers (South -> Map100, North -> Map105) ---
      (14..21).each do |x|
        mb.add_transfer("Cabo Remache Sur", x, 45, 100, 23, 2, dir: 2)
        mb.add_transfer("Neo-Mesagosa Norte", x, 0, 105, 31, 52, dir: 8)
      end

      # --- 7 Route Trainers / Citizens / Patrol Drones ---
      mb.add_npc("Corredora Lena", 12, 35, "pc2089_ciudadano_b", dir: 6, text: [
        "Lena: ¡Alto ahí! En la Autovía Solar probamos nuestros equipos sin predicciones."
      ])
      mb.add_npc("Hacker Vera", 23, 28, "pc2089_hacker", dir: 4, text: [
        "Vera: Los paneles rotos generan estática natural; ideal para entrenar Pokémon rebeldes."
      ])
      mb.add_npc("Operador de Peaje", 18, 22, "pc2089_operador", dir: 2, text: [
        "Operador SYNAPSE: Control de acceso a la Meseta. Solo entrenadores evaluados avanzan."
      ])
      mb.add_npc("Kael Vance", 17, 5, "pc2089_kael", dir: 8, text: [
        "Kael: Mira esas luces al norte... Neo-Mesagosa no perdona a los nostálgicos.",
        "Nos veremos en las escaleras de la Plaza de la Señal."
      ])
      mb.add_npc("Viajero del Kiosco", 28, 12, "pc2089_ciudadano_a", dir: 8, text: [
        "Viajero: Un bol de ramen caliente bajo la lluvia antes de entrar a la capital."
      ])
      mb.add_npc("Dron de Autopista 1", 16, 16, "pc2089_dron", dir: 2, move_type: 1, step_anime: true, text: [
        "[DRON VIAL]: Radar de tráfico en Autovía Solar A-4. Sin anomalías."
      ])
      mb.add_npc("Dron de Autopista 2", 20, 32, "pc2089_dron", dir: 8, move_type: 1, step_anime: true, text: [
        "[DRON VIAL]: Escaneando fauna eléctrica en cunetas laterales."
      ])

      mb.save!
    end

    # =========================================================================
    # Map105 — Neo-Mesagosa (64x54, TS 30) — Gran Capital Corporativa SYNAPSE
    # =========================================================================
    def self.build_map105_neo_mesagosa
      mb = MapBuilder.new(
        id: 105, name: "Neo-Mesagosa", width: 64, height: 54,
        tileset_id: 30, bgm: "Cedolan City"
      )
      cp = CheckedPlacer.new(mb)

      # --- Layer 0: Base & Grand Metropolitan Plan ---
      mb.fill_tiled("ground_asphalt", 0, 0, 64, 54, z: 0)

      # Upper Skyline Corporate Terrace & Cráter Cero North Courtyard
      mb.fill_tiled("ground_slate", 12, 5, 40, 12, z: 0)
      mb.fill_tiled("ground_slate", 24, 0, 16, 7, z: 0)

      # Main Avenues (connecting ALL 6 external portals seamlessly!)
      mb.fill_tiled("road_asphalt", 29, 0, 6, 5, z: 0)    # North-Center Gate -> Map126
      mb.fill_tiled("road_asphalt", 29, 37, 6, 17, z: 0)  # South Avenue -> Map104
      mb.fill_tiled("road_asphalt", 0, 26, 64, 4, z: 0)   # Grand West-East Axis -> Map110 & Map114
      mb.fill_tiled("road_asphalt", 0, 42, 29, 3, z: 0)   # SW Off-Grid Alley -> Map123
      mb.fill_tiled("road_asphalt", 35, 42, 21, 3, z: 0)  # SE District Street
      mb.fill_tiled("road_asphalt", 52, 0, 4, 26, z: 0)   # NE Sierra Avenue -> Map119

      # West & East District metallic sidewalks
      mb.fill_tiled("walk_grate", 6, 20, 15, 6, z: 0)
      mb.fill_tiled("walk_grate", 6, 30, 15, 11, z: 0)
      mb.fill_tiled("walk_grate", 43, 20, 15, 6, z: 0)
      mb.fill_tiled("walk_grate", 43, 30, 15, 11, z: 0)

      # Enorme Plaza de la Señal Central (20x16) + Giant 8x8 Plaza Circuit!
      mb.fill_tiled("ground_slate", 22, 21, 20, 16, z: 0)
      mb.place("plaza_circuit", 28, 24, z: 0)
      mb.place("plaza_circuit", 32, 24, z: 0)
      mb.place("plaza_circuit", 28, 28, z: 0)
      mb.place("plaza_circuit", 32, 28, z: 0)

      # Small urban bio-strips at southern city corners
      mb.fill_tiled("ground_turf", 4, 46, 8, 4, z: 0)
      mb.fill_tiled("tall_grass", 5, 47, 6, 2, z: 0)
      mb.fill_tiled("ground_turf", 54, 46, 6, 4, z: 0)
      mb.fill_tiled("tall_grass", 55, 47, 4, 2, z: 0)

      # --- Layer 1: Escalera Monumental LED (double 3x4 = 6 tiles wide!) ---
      cp.place("led_stairs", 29, 17, z: 1)
      cp.place("led_stairs", 32, 17, z: 1)

      # Terrace balustrade flanking the Monumental LED Stairs
      [12, 16, 20, 24, 36, 40, 44, 48].each { |fx| cp.place("cyber_fence", fx, 17, z: 1) }

      # --- Perimeter pines leaving ALL 6 regional gateways wide open ---
      # Top border (open at x=28..35 for Map126 and x=52..55 for Map119)
      (0..26).step(2) { |x| cp.place("dark_pine", x, 0, z: 1) }
      (36..50).step(2) { |x| cp.place("dark_pine", x, 0, z: 1) }
      [56, 58, 60, 62].each { |x| cp.place("dark_pine", x, 0, z: 1) }

      # Bottom border (open at x=28..35 for Map104)
      (0..26).step(2) { |x| cp.place("dark_pine", x, 50, z: 1) }
      (36..62).step(2) { |x| cp.place("dark_pine", x, 50, z: 1) }

      # Left border (open at y=24..31 for Map110 and y=40..45 for Map123)
      [4, 8, 12, 16, 20, 32, 36, 46].each { |y| cp.place("dark_pine", 0, y, z: 1) }

      # Right border (open at y=24..31 for Map114)
      [4, 8, 12, 16, 20, 32, 36, 40, 44].each { |y| cp.place("dark_pine", 62, y, z: 1) }
      cp.place("elec_box", 62, 48, z: 1)

      # --- Iconic Skyline & District Buildings (ZERO overlaps!) ---
      # 1. Skyline Center-North: Torre SYNAPSE (6x8, door_dx=3 -> doors at x=31,32 y=14)
      cp.place("torre_synapse", 29, 7, z: 1)
      cp.add_wide_door("Torre SYNAPSE", "torre_synapse", 29, 7, 107, 12, 18, dir: 8)

      # Corporate Skyline Wing Landmarks flanking Torre SYNAPSE
      cp.place("clinica_neon", 14, 8, z: 1)
      cp.place("mercado_datos", 44, 8, z: 1)

      # 2. Distrito Oeste: Estadio Oficial de Neo-Mesagosa (estadio_ia 7x5, door_dx=3 -> doors at x=13,14 y=24)
      cp.place("estadio_ia", 11, 20, z: 1)
      cp.add_wide_door("Estadio Neo-Mesagosa", "estadio_ia", 11, 20, 108, 11, 22, dir: 8)

      # 3. Distrito Oeste: Clínica SYNAPSE (clinica_neon 6x5, door_dx=3 -> doors at x=14,15 y=35)
      cp.place("clinica_neon", 12, 31, z: 1)
      cp.add_wide_door("Clínica SYNAPSE", "clinica_neon", 12, 31, 106, 9, 13, dir: 8)

      # 4. Distrito Oeste: Ramen Kiosk nocturno (3x3)
      cp.place("ramen_kiosk", 6, 33, z: 1)

      # 5. Distrito Este: Mercado de Datos (mercado_datos 6x5)
      cp.place("mercado_datos", 44, 20, z: 1)

      # 6. Distrito Este: Entrada al Mercado Negro Subterráneo (taller_sora 6x5, door_dx=4 -> doors at x=47,48 y=38)
      cp.place("taller_sora", 44, 34, z: 1)
      cp.add_wide_door("Mercado Negro", "taller_sora", 44, 34, 109, 12, 16, dir: 8)

      # SE Night Ramen Kiosk
      cp.place("ramen_kiosk", 52, 35, z: 1)

      # --- Plaza de la Señal & Metropolitan Props ---
      # Urban bonsais framing the 4 corners of Plaza de la Señal
      [[23, 21], [39, 21], [23, 33], [39, 33]].each { |bx, by| cp.place("urban_bonsai", bx, by, z: 1) }

      # Holographic bollards around the giant plaza_circuit
      [[27, 23], [36, 23], [27, 31], [36, 31]].each { |bx, by| cp.place("bollard_holo", bx, by, z: 1) }

      # Corporate holo tubes flanking Torre SYNAPSE on the Skyline Terrace
      [[22, 10], [26, 10], [37, 10], [41, 10]].each { |tx, ty| cp.place("tube_holo", tx, ty, z: 1) }

      # Cyan & Pink streetlights
      [
        [26, 21], [37, 21], [26, 34], [37, 34],
        [28, 39], [35, 39], [28, 46], [35, 46],
        [28, 15], [35, 15], [51, 14], [56, 14]
      ].each { |lx, ly| cp.place("lamp_cyan", lx, ly, z: 1) }

      [[10, 23], [10, 34], [19, 34], [43, 37], [51, 23], [51, 37]].each do |lx, ly|
        cp.place("lamp_pink", lx, ly, z: 1)
      end

      # Monoliths (gate checkpoints & directional wayfinders)
      [[27, 5], [36, 5], [51, 4], [4, 24], [58, 24], [4, 40]].each do |mx, my|
        cp.place("monolith", mx, my, z: 1)
      end

      # Benches
      [[23, 25], [39, 25], [23, 31], [39, 31], [22, 14], [40, 14]].each do |bx, by|
        cp.place("bench", bx, by, z: 1)
      end

      # Parked motorcycles
      [[44, 40], [47, 40], [51, 31], [24, 46], [37, 46]].each { |mx, my| cp.place("moto_side", mx, my, z: 1) }
      cp.place("moto_front", 51, 39, z: 1)
      cp.place("moto_front", 19, 37, z: 1)

      # Neon rain puddles (walkable overlays on z: 1)
      [[29, 22], [33, 33], [25, 28], [37, 27], [31, 41], [30, 48], [16, 27], [47, 27]].each do |px, py|
        cp.place("puddle", px, py, z: 1)
      end

      # Overhead patrol drone props on z: 2
      cp.place("drone_prop", 31, 26, z: 2)
      cp.place("drone_prop", 25, 13, z: 2)
      cp.place("drone_prop", 37, 13, z: 2)

      # --- All 6 Regional Gateway Transfers (aligned with peer zone architects) ---
      (29..34).each { |x| mb.add_transfer("Ruta 1 Sur", x, 53, 104, 17, 2, dir: 2) }
      (26..29).each { |y| mb.add_transfer("Ruta 2 Oeste", 0, y, 110, 46, 14, dir: 4) }
      (26..29).each { |y| mb.add_transfer("Ruta 3 Este", 63, y, 114, 2, 14, dir: 6) }
      (42..44).each { |y| mb.add_transfer("Ruta 5 Suroeste", 0, y, 123, 42, 16, dir: 4) }
      (52..55).each { |x| mb.add_transfer("Ruta 4 Noreste", x, 0, 119, 17, 44, dir: 8) }
      (29..34).each { |x| mb.add_transfer("Cráter Cero Norte", x, 0, 126, 21, 34, dir: 8) }

      # --- 19 Living NPCs & Patrol Drones ---
      mb.add_npc("Kael Vance", 31, 21, "pc2089_kael", dir: 2, text: [
        "Kael: Bienvenido a la Plaza de la Señal, Ari. Aquí ORÁCULO mide cada paso.",
        "Si superas a Nadia Voss en el Estadio Oeste, empezaré a tomarme en serio tu método."
      ])
      mb.add_npc("Líder Nadia Voss", 15, 25, "pc2089_nadia", dir: 2, text: [
        "Nadia Voss: ¿Un entrenador sin implante en Neo-Mesagosa? Fascinante.",
        "Entra al Estadio Oficial cuando estés listo; quiero oír cuánto ruido haces."
      ])
      mb.add_npc("Guardia Cráter O", 28, 3, "pc2089_operador", dir: 2, text: [
        "Operador SYNAPSE: Compuerta Norte hacia el Cráter Cero. Acceso restringido al Consejo."
      ])
      mb.add_npc("Guardia Cráter E", 35, 3, "pc2089_operador", dir: 2, text: [
        "Operador SYNAPSE: Nadie desciende al Núcleo de ORÁCULO sin autorización de Elena Moreau."
      ])
      mb.add_npc("Guardia Torre", 30, 15, "pc2089_operador", dir: 2, text: [
        "Operador: Sede Central de SYNAPSE Corp. El vestíbulo está abierto a aspirantes del Circuito."
      ])
      mb.add_npc("Control Oeste", 5, 25, "pc2089_operador", dir: 6, text: [
        "Operador: Avenida del Cobre hacia Ruta 2 y Fundición Cinder. Precaución térmica."
      ])
      mb.add_npc("Control Este", 59, 25, "pc2089_operador", dir: 4, text: [
        "Operador: Viaducto del Levante hacia Ruta 3 y Leudal Neón."
      ])
      mb.add_npc("Analista Plaza", 34, 26, "pc2089_analista", dir: 4, text: [
        "Analista: La Plaza de la Señal procesa tres millones de pronósticos de combate al día."
      ])
      mb.add_npc("Analista Datos", 46, 25, "pc2089_analista", dir: 2, text: [
        "Analista: En el Mercado de Datos cotizan los índices de eficiencia de cada gimnasio."
      ])
      mb.add_npc("Hacker Mercado Negro", 45, 39, "pc2089_hacker", dir: 2, text: [
        "Hacker: ¿Ves ese viejo taller del distrito este? Baja las escaleras...",
        "Ahí abajo el Mercado Negro vende hardware que SYNAPSE no puede rastrear."
      ])
      mb.add_npc("Hacker Senda SO", 5, 43, "pc2089_hacker", dir: 6, text: [
        "Hacker: Por el callejón suroeste se llega a la Senda Desconectada y al Enclave Raíz."
      ])
      mb.add_npc("Ingeniero Sierra", 53, 6, "pc2089_ingeniero", dir: 2, text: [
        "Ingeniero: El acceso noreste sube directo a la Sierra del Silicio y a Pico Crio."
      ])
      mb.add_npc("Ciudadano Plaza", 26, 27, "pc2089_ciudadano_a", dir: 2, move_type: 1, text: [
        "Ciudadano: Desde que Julian Aster lleva diez años invicto, nadie se sorprende en la Liga."
      ])
      mb.add_npc("Ciudadana Plaza", 36, 29, "pc2089_ciudadano_b", dir: 4, move_type: 1, text: [
        "Ciudadana: ¡Mira los LEDs de la escalera monumental! Dicen que brillan según el índice ORÁCULO."
      ])
      mb.add_npc("Ciudadano Clínica", 18, 36, "pc2089_ciudadano_a", dir: 4, move_type: 1, text: [
        "Entrenador: La Clínica SYNAPSE cura en segundos, pero te escanea todo el equipo."
      ])
      mb.add_npc("Ciudadana Ramen", 8, 36, "pc2089_ciudadano_b", dir: 8, text: [
        "Clienta: Nada supera unos fideos nocturnos bajo la lluvia de neón de Neo-Mesagosa."
      ])
      mb.add_npc("Dron Censal Plaza", 31, 34, "pc2089_dron", dir: 2, move_type: 1, step_anime: true, text: [
        "[DRON CENSAL]: Cobertura ORÁCULO al 99.8% en Plaza de la Señal."
      ])
      mb.add_npc("Dron Patrulla Oeste", 20, 27, "pc2089_dron", dir: 6, move_type: 1, step_anime: true, text: [
        "[DRON URBANO]: Tránsito fluido en Avenida del Cobre."
      ])
      mb.add_npc("Dron Patrulla Este", 43, 28, "pc2089_dron", dir: 4, move_type: 1, step_anime: true, text: [
        "[DRON URBANO]: Anomalía electromagnética menor detectada en el sector sureste."
      ])

      mb.save!
    end

    # =========================================================================
    # Map106 — Clínica SYNAPSE (20x15, TS 36)
    # =========================================================================
    def self.build_map106_clinica_synapse
      mb = MapBuilder.new(
        id: 106, name: "Clínica SYNAPSE", width: 20, height: 15,
        tileset_id: 36, parent_id: 105, bgm: "Poke Center"
      )
      mb.build_room(wall_key: "wall_synapse", floor_key: "floor_synapse",
                    exit_x: 9, exit_map: 105, exit_tx: 15, exit_ty: 36)
      cp = CheckedPlacer.new(mb)

      cp.place("clinic_counter", 8, 4, z: 1)
      cp.place("vending_pair", 2, 4, z: 1)
      cp.place("server_rack", 15, 3, z: 1)
      cp.place("monolith_int", 6, 3, z: 1)
      cp.place("monolith_int", 13, 3, z: 1)
      cp.place("holo_obelisk", 2, 9, z: 1)
      cp.place("neon_rug", 8, 9, z: 1)
      cp.place("bench_int", 14, 9, z: 1)
      cp.place("bench_int", 14, 11, z: 1)

      mb.add_npc("Enfermera SYNAPSE", 9, 3, "pc2089_analista", dir: 2, text: [
        "Enfermera: Bienvenido a la Clínica SYNAPSE. Restauraremos a tu equipo al instante.",
        "Nota del sistema: no se detecta perfil biométrico ORÁCULO en este entrenador."
      ])
      mb.add_npc("Operador Mart", 3, 6, "pc2089_operador", dir: 2, text: [
        "Operador: Suministros aprobados por la Liga Unificada disponibles en el módulo."
      ])
      mb.add_npc("Paciente Entrenador", 13, 10, "pc2089_ciudadano_a", dir: 6, text: [
        "Entrenador: Si mi Pokémon baja de eficiencia 30, el sistema lo marcará como Descarte..."
      ])
      mb.add_npc("Dron Sanitario", 6, 11, "pc2089_dron", dir: 6, move_type: 1, step_anime: true, text: [
        "[DRON MÉDICO]: Ambiente estéril verificado. Sin partículas de lluvia."
      ])

      mb.save!
    end

    # =========================================================================
    # Map107 — Torre SYNAPSE — Vestíbulo (26x20, TS 36)
    # =========================================================================
    def self.build_map107_torre_synapse
      mb = MapBuilder.new(
        id: 107, name: "Torre SYNAPSE — Vestíbulo", width: 26, height: 20,
        tileset_id: 36, parent_id: 105, bgm: "Ingido Plateau"
      )
      mb.build_room(wall_key: "wall_synapse", floor_key: "floor_synapse",
                    exit_x: 12, exit_map: 105, exit_tx: 32, exit_ty: 15)
      cp = CheckedPlacer.new(mb)

      # Giant central holographic table & flanking holo obelisks
      cp.place("holo_table", 11, 8, z: 1)
      cp.place("holo_obelisk", 7, 7, z: 1)
      cp.place("holo_obelisk", 17, 7, z: 1)

      # Archive server racks lining west & east halls
      [4, 9, 14].each do |ry|
        cp.place("server_rack", 2, ry, z: 1)
        cp.place("server_rack", 22, ry, z: 1)
      end

      # Reception desk, atrium planters, elevator monoliths & waiting benches
      cp.place("clinic_counter", 11, 13, z: 1)
      cp.place("bio_planter", 6, 3, z: 1)
      cp.place("bio_planter", 17, 3, z: 1)
      cp.place("monolith_int", 10, 3, z: 1)
      cp.place("monolith_int", 15, 3, z: 1)
      cp.place("bench_int", 6, 15, z: 1)
      cp.place("bench_int", 18, 15, z: 1)

      mb.add_npc("Elena Moreau", 12, 5, "pc2089_elena", dir: 2, text: [
        "Elena Moreau: ORÁCULO eliminó el caos que destruyó Ciudad Brasa hace décadas.",
        "Si vienes a desafiar el orden de Paldea 2089, asegúrate de entender el precio."
      ])
      mb.add_npc("Recepcionista ORÁCULO", 12, 12, "pc2089_analista", dir: 2, text: [
        "Recepción: Bienvenido a la Torre SYNAPSE. La mesa holográfica proyecta la red regional."
      ])
      mb.add_npc("Guardia Ascensor O", 11, 4, "pc2089_operador", dir: 2, text: [
        "Guardia: Ascensor privado de Operaciones. Solo personal de Nivel Cénit."
      ])
      mb.add_npc("Guardia Ascensor E", 14, 4, "pc2089_operador", dir: 2, text: [
        "Guardia: Todos los registros históricos están sincronizados con el Núcleo."
      ])
      mb.add_npc("Kael Vance", 8, 14, "pc2089_kael", dir: 6, text: [
        "Kael: ¿Qué haces aquí? Solo recogía un informe médico... no saques conclusiones."
      ])
      mb.add_npc("Ejecutivo SYNAPSE", 19, 13, "pc2089_ciudadano_a", dir: 4, move_type: 1, text: [
        "Ejecutivo: En el mapa holográfico hay un punto ciego al noroeste... nadie habla de ello."
      ])
      mb.add_npc("Dron de Vestíbulo", 16, 11, "pc2089_dron", dir: 4, move_type: 1, step_anime: true, text: [
        "[DRON CORPORATIVO]: Bienvenido a SYNAPSE. Precisión, calma y futuro."
      ])

      mb.save!
    end

    # =========================================================================
    # Map108 — Estadio Oficial de Neo-Mesagosa (24x24, TS 36)
    # =========================================================================
    def self.build_map108_estadio_neo_mesagosa
      mb = MapBuilder.new(
        id: 108, name: "Estadio Oficial de Neo-Mesagosa", width: 24, height: 24,
        tileset_id: 36, parent_id: 105, bgm: "Gym"
      )
      mb.build_room(wall_key: "wall_synapse", floor_key: "floor_neon",
                    exit_x: 11, exit_map: 105, exit_tx: 14, exit_ty: 25)
      cp = CheckedPlacer.new(mb)

      # Crisp corporate challenger aisle & north leader dais on layer 0
      mb.fill_tiled("floor_synapse", 10, 16, 4, 7, z: 0)
      mb.fill_tiled("floor_synapse", 8, 4, 8, 4, z: 0)

      # Grand 8x8 central arena_pokecircuit (2x2 of 4x4)
      cp.place("arena_pokecircuit", 8, 8, z: 1)
      cp.place("arena_pokecircuit", 12, 8, z: 1)
      cp.place("arena_pokecircuit", 8, 12, z: 1)
      cp.place("arena_pokecircuit", 12, 12, z: 1)

      # 4 Holo Obelisks framing the arena
      [[5, 6], [17, 6], [5, 14], [17, 14]].each { |ox, oy| cp.place("holo_obelisk", ox, oy, z: 1) }

      # Telemetry stations, server racks, spectator benches & entrance pylons
      cp.place("server_rack", 2, 4, z: 1)
      cp.place("server_rack", 20, 4, z: 1)
      cp.place("hacker_desk", 2, 18, z: 1)
      cp.place("hacker_desk", 19, 18, z: 1)
      [[2, 10], [2, 13], [20, 10], [20, 13]].each { |bx, by| cp.place("bench_int", bx, by, z: 1) }
      cp.place("monolith_int", 9, 19, z: 1)
      cp.place("monolith_int", 14, 19, z: 1)

      mb.add_npc("Líder Nadia Voss", 11, 5, "pc2089_nadia", dir: 2, text: [
        "Nadia Voss: ¡Bienvenido al Estadio Oficial de Neo-Mesagosa!",
        "ORÁCULO dice que mis tipos Eléctrico y Acero cerrarán esto en cinco turnos. Sorpréndeme."
      ])
      mb.add_npc("Operador Marco", 7, 17, "pc2089_operador", dir: 6, text: [
        "Marco: Antes de pisar la pista central tendrás que romper mi secuencia predictiva."
      ])
      mb.add_npc("Analista Clara", 16, 17, "pc2089_analista", dir: 4, text: [
        "Clara: Cada circuito del estadio registra tu cadencia táctica en tiempo real."
      ])
      mb.add_npc("Comisario de Pista", 10, 21, "pc2089_ciudadano_a", dir: 6, text: [
        "Comisario: ¡Consejo para aspirantes! Los movimientos imprevisibles desestabilizan a Nadia."
      ])
      mb.add_npc("Espectador Estadio", 3, 11, "pc2089_ciudadano_a", dir: 6, text: [
        "Espectador: ¡Por fin un combate sin apuestas resueltas de antemano!"
      ])
      mb.add_npc("Espectadora Estadio", 20, 11, "pc2089_ciudadano_b", dir: 4, text: [
        "Espectadora: ¡Sube la Entropía, retador! Queremos ver chispear los obeliscos."
      ])
      mb.add_npc("Dron Cámara Oeste", 7, 9, "pc2089_dron", dir: 6, step_anime: true, text: [
        "[CÁMARA 01]: Retransmisión en directo para todo Neo-Mesagosa."
      ])
      mb.add_npc("Dron Cámara Este", 16, 9, "pc2089_dron", dir: 4, step_anime: true, text: [
        "[CÁMARA 02]: Enfocando el circuito central del Estadio Oficial."
      ])

      mb.save!
    end

    # =========================================================================
    # Map109 — Mercado Negro Subterráneo (26x18, TS 36)
    # =========================================================================
    def self.build_map109_mercado_negro
      mb = MapBuilder.new(
        id: 109, name: "Mercado Negro Subterráneo", width: 26, height: 18,
        tileset_id: 36, parent_id: 105, bgm: "Game Corner"
      )
      mb.build_room(wall_key: "wall_neon", floor_key: "floor_workshop",
                    exit_x: 12, exit_map: 105, exit_tx: 48, exit_ty: 39)
      cp = CheckedPlacer.new(mb)

      cp.place("bar_counter", 3, 4, z: 1)
      cp.place("monolith_int", 9, 4, z: 1)
      cp.place("ramen_kiosk", 11, 3, z: 1)
      cp.place("vending_pair", 16, 4, z: 1)
      cp.place("hacker_desk", 20, 4, z: 1)
      cp.place("server_rack", 22, 7, z: 1)

      [[2, 9], [5, 9], [2, 13], [21, 12], [23, 12]].each { |cx, cy| cp.place("crates_crio", cx, cy, z: 1) }
      cp.place("neon_rug", 11, 9, z: 1)
      cp.place("neon_rug", 16, 11, z: 1)
      cp.place("bench_int", 8, 12, z: 1)
      cp.place("bench_int", 16, 9, z: 1)

      mb.add_npc("Don Rufino", 4, 3, "pc2089_ingeniero", dir: 2, text: [
        "Don Rufino: Baja la voz, chico. Aquí tenemos Chips de Ruido e Inhibidores de Señal.",
        "Todo sin número de serie y sin ojos de SYNAPSE."
      ])
      mb.add_npc("Hacker Zeta", 21, 6, "pc2089_hacker", dir: 2, text: [
        "Zeta: Bienvenido a la Frecuencia 7.3. Ruido Blanco te estaba siguiendo la pista.",
        "Tenemos informes filtrados sobre Fundición Cinder y el Enclave Raíz."
      ])
      mb.add_npc("Hacker Firmware", 17, 7, "pc2089_hacker", dir: 2, text: [
        "Hacker: He liberado estas máquinas expendedoras; ahora aceptan créditos analógicos."
      ])
      mb.add_npc("Sora Kuroda", 19, 13, "pc2089_sora", dir: 4, text: [
        "Sora: Buen trabajo encontrando este túnel. Desde aquí coordinamos la red fuera de línea."
      ])
      mb.add_npc("Corredor de Datos", 6, 11, "pc2089_analista", dir: 6, text: [
        "Traficante: ¿Tienes telemetría sin filtrar? Pago bien por datos que confundan a ORÁCULO."
      ])
      mb.add_npc("Cliente del Ramen", 12, 7, "pc2089_ciudadano_a", dir: 8, text: [
        "Corredor: El mejor ramen clandestino de toda la meseta, a dos pisos bajo el asfalto."
      ])
      mb.add_npc("Informante Nocturna", 9, 13, "pc2089_ciudadano_b", dir: 6, move_type: 1, text: [
        "Informante: Si buscas Pokémon Descarte con Antitelemetría, pregunta entre las cajas."
      ])

      mb.save!
    end
  end
end

if __FILE__ == $PROGRAM_NAME
  paths = PaldeaZones::SouthAndMetro.build_all!
  puts "=== Paldea 2089 South & Metro Builder ==="
  paths.each do |p|
    puts format("  [OK] %-48s (%6d bytes)", File.basename(p), File.size(p))
  end
  puts "Generated #{paths.size} maps cleanly."
end
