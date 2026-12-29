#!/usr/bin/env ruby
# frozen_string_literal: true
# Paldea 2089 Map Architect: North Alpine (Ruta 4 Sierra del Silicio & Pico Crio)
# and Southwest Bioluminescent (Ruta 5 Senda Desconectada & Enclave Raiz) + all interiors.
# Generates Map119.rxdata .. Map125.rxdata in LA BASE DE SKY/Data/ (does NOT touch MapInfos.rxdata).

require_relative "../paldea_map_lib"

module CrioAndRaizBuilder
  include PaldeaBuilder

  # Tracks occupied bounding boxes per layer so zero unintended overlaps can ever occur.
  class CheckedBuilder
    attr_reader :mb

    def initialize(**kwargs)
      @mb = PaldeaBuilder::MapBuilder.new(**kwargs)
      @w = kwargs[:width]
      @h = kwargs[:height]
      @occupied = Hash.new { |h, k| h[k] = {} } # z => { [x,y] => label }
    end

    def fill_tiled(key, x0 = 0, y0 = 0, w = @w, h = @h, z: 0, track: false)
      if track
        (y0...(y0 + h)).each do |y|
          (x0...(x0 + w)).each do |x|
            claim_tile!(z, x, y, "#{key}(fill)")
          end
        end
      end
      @mb.fill_tiled(key, x0, y0, w, h, z: z)
    end

    def place(key, dx, dy, z: 1)
      m = @mb.asset_meta(key)
      tw = m["tw"]
      th = m["th"]
      if dx < 0 || dy < 0 || dx + tw > @w || dy + th > @h
        raise "Out of bounds on Map#{@mb.id}: '#{key}' (#{tw}x#{th}) at (#{dx},#{dy}) in #{@w}x#{@h}"
      end
      (dy...(dy + th)).each do |y|
        (dx...(dx + tw)).each do |x|
          claim_tile!(z, x, y, "#{key}@(#{dx},#{dy})")
        end
      end
      @mb.place(key, dx, dy, z: z)
    end

    def place_row(key, x0, y0, count, step_x: nil, z: 1)
      m = @mb.asset_meta(key)
      sx = step_x || m["tw"]
      count.times { |i| place(key, x0 + i * sx, y0, z: z) }
    end

    def place_col(key, x0, y0, count, step_y: nil, z: 1)
      m = @mb.asset_meta(key)
      sy = step_y || m["th"]
      count.times { |i| place(key, x0, y0 + i * sy, z: z) }
    end

    def build_room(**kwargs)
      @mb.build_room(**kwargs)
      # Mark shell walls & exit mat on z=1 as occupied so interior props never collide with walls/mat
      (0...@w).each do |x|
        (0..2).each { |y| @occupied[1][[x, y]] = "wall_top" }
        @occupied[1][[x, @h - 1]] = "wall_bottom"
      end
      (0...@h).each do |y|
        @occupied[1][[0, y]] = "wall_left"
        @occupied[1][[@w - 1, y]] = "wall_right"
      end
      if kwargs[:exit_x]
        ex = kwargs[:exit_x]
        @occupied[1][[ex, @h - 2]] = "exit_mat"
        @occupied[1][[ex + 1, @h - 2]] = "exit_mat"
      end
    end

    def add_npc(name, x, y, sprite, **opts)
      if x < 0 || y < 0 || x >= @w || y >= @h
        raise "NPC '#{name}' out of bounds at (#{x},#{y}) on Map#{@mb.id}"
      end
      @mb.add_npc(name, x, y, sprite, **opts)
    end

    def add_transfer(name, x, y, dest_map_id, dest_x, dest_y, dir: 2)
      @mb.add_transfer(name, x, y, dest_map_id, dest_x, dest_y, dir: dir)
    end

    # Wires both passable bottom tiles of a 2-tile building doorway (door_dx and door_dx - 1)
    def add_double_door(name, bld_key, bx, by, dest_map_id, dest_x, dest_y, dir: 8)
      m = @mb.asset_meta(bld_key)
      door_x = bx + (m["door_dx"] || (m["tw"] / 2))
      door_y = by + m["th"] - 1
      @mb.add_transfer(name, door_x, door_y, dest_map_id, dest_x, dest_y, dir: dir)
      if door_x - 1 >= bx
        @mb.add_transfer("#{name} (Izq)", door_x - 1, door_y, dest_map_id, dest_x, dest_y, dir: dir)
      end
    end

    def save!
      @mb.save!
    end

    private

    def claim_tile!(z, x, y, label)
      prev = @occupied[z][[x, y]]
      if prev
        raise "OVERLAP on Map#{@mb.id} z=#{z} at (#{x},#{y}): '#{label}' collides with '#{prev}'"
      end
      @occupied[z][[x, y]] = label
    end
  end

  # ============================================================================
  # 1. Map119 — Ruta 4 — Sierra del Silicio (36x46, TS 33)
  # ============================================================================
  def self.build_map119
    b = CheckedBuilder.new(
      id: 119,
      name: "Ruta 4 - Sierra del Silicio",
      width: 36,
      height: 46,
      tileset_id: 33,
      bgm: "Route 3"
    )

    # Layer 0: Base snow + alpine walkways & slate terraces
    b.fill_tiled("ground_snow", 0, 0, 36, 46, z: 0)

    # South entrance approach from Neo-Mesagosa (x=16..19, y=36..45)
    b.fill_tiled("walk_grate", 16, 36, 4, 10, z: 0)
    # Lower-east relay terrace (x=16..27, y=32..35)
    b.fill_tiled("ground_slate", 16, 32, 12, 4, z: 0)
    # Mid-east ascent (x=24..27, y=21..31)
    b.fill_tiled("walk_grate", 24, 21, 4, 11, z: 0)
    # Central-west terrace west of lower ice_bridge (x=8..19, y=21..24)
    b.fill_tiled("ground_slate", 8, 21, 12, 4, z: 0)
    # Mid-west ascent (x=8..11, y=9..20)
    b.fill_tiled("walk_grate", 8, 9, 4, 12, z: 0)
    # Upper-central relay terrace east of upper ice_bridge (x=16..25, y=9..11)
    b.fill_tiled("ground_slate", 16, 9, 10, 3, z: 0)
    # Final north climb to Pico Crio (x=16..19, y=0..8)
    b.fill_tiled("walk_grate", 16, 0, 4, 9, z: 0)

    # Layer 1: Mountain perimeter cliffs (snow_cliff 4x4)
    # West & east cliff walls (y=0..43)
    b.place_col("snow_cliff", 0, 0, 11, z: 1)
    b.place_col("snow_cliff", 32, 0, 11, z: 1)
    # North cliff ridge leaving x=16..19 open
    [4, 8, 12, 20, 24, 28].each { |x| b.place("snow_cliff", x, 0, z: 1) }
    # South cliff ridge leaving x=16..19 open
    [4, 8, 12, 20, 24, 28].each { |x| b.place("snow_cliff", x, 42, z: 1) }

    # Internal alpine cliff spurs shaping the winding pass & bridge gorges
    b.place("snow_cliff", 12, 28, z: 1) # x=12..15, y=28..31
    b.place("snow_cliff", 16, 28, z: 1) # x=16..19, y=28..31
    b.place("snow_cliff", 20, 24, z: 1) # south flank of lower bridge (x=20..23, y=24..27)
    b.place("snow_cliff", 20, 17, z: 1) # north flank of lower bridge (x=20..23, y=17..20)
    b.place("snow_cliff", 12, 12, z: 1) # south flank of upper bridge (x=12..15, y=12..15)
    b.place("snow_cliff", 12, 5, z: 1)  # north flank of upper bridge (x=12..15, y=5..8)

    # Glacial Ice Bridges (4x3, walkable on z=1)
    b.place("ice_bridge", 20, 21, z: 1) # spans x=20..23, y=21..23 between east & west terraces
    b.place("ice_bridge", 12, 9, z: 1)  # spans x=12..15, y=9..11 between west & upper-central terraces

    # Forests of snow_pine (2x4, z=1)
    [
      # Southwest snow grove
      [4, 34], [6, 34], [4, 38], [6, 38], [8, 38], [10, 38],
      # Mid-west pine wall
      [4, 22], [6, 22], [4, 14], [6, 14], [4, 6], [6, 6],
      # Southeast snow grove
      [28, 34], [30, 34], [28, 38], [30, 38],
      # East pine ridges
      [28, 22], [30, 22], [30, 14], [28, 6], [30, 6],
      # Mid-central alpine grove
      [16, 13], [18, 13]
    ].each { |x, y| b.place("snow_pine", x, y, z: 1) }

    # Large Glacial Tall Grass Zones (2x2 tiled on z=1, terrain_tag=2)
    b.fill_tiled("tall_grass", 4, 26, 8, 8, z: 1, track: true)   # SW glacial meadow (4..11, 26..33)
    b.fill_tiled("tall_grass", 24, 12, 6, 8, z: 1, track: true)  # Mid-east snow basin (24..29, 12..19)
    b.fill_tiled("tall_grass", 20, 4, 8, 4, z: 1, track: true)   # North-east high plateau (20..27, 4..7)
    b.fill_tiled("tall_grass", 20, 36, 8, 6, z: 1, track: true)  # South-east snowfield (20..27, 36..41)
    b.fill_tiled("tall_grass", 12, 34, 4, 4, z: 1, track: true)  # South-west roadside drift (12..15, 34..37)

    # Cryo Lamps (1x3) & Supply Crates (3x2)
    [
      [15, 39], # South-west entrance lantern (15, 39..41)
      [28, 31], # Lower-east terrace corner (28, 31..33)
      [23, 28], # Mid-east climb (23, 28..30)
      [16, 17], # Central lookout (16, 17..19)
      [7, 18],  # Mid-west ridge (7, 18..20)
      [26, 8]   # Upper terrace beacon (26, 8..10)
    ].each { |x, y| b.place("lamp_crio", x, y, z: 1) }

    [
      [25, 32], # Lower-east relay supply drop (25..27, 32..33)
      [12, 25], # Central terrace cryo crates (12..14, 25..26)
      [22, 9]   # Upper terrace repeater crates (22..24, 9..10)
    ].each { |x, y| b.place("crates_crio", x, y, z: 1) }

    # 7 Living NPCs & Patrol Drones
    b.add_npc(
      "Dron Quitanieves R4-A", 18, 38, "pc2089_dron",
      dir: 2, move_type: 1, step_anime: true,
      text: ["[DRON CENSAL R4-A]: Despejando nieve en pasarela sur.", "Temperatura exterior: -14 C. Cobertura ORACULO estable."]
    )
    b.add_npc(
      "Operador SYNAPSE Sierra", 21, 33, "pc2089_operador",
      dir: 4,
      text: ["Operador SYNAPSE: La fibra optica de Sierra del Silicio", "aprovecha el hielo alpino para enfriar los nodos de Pico Crio."]
    )
    b.add_npc(
      "Analista Termica Vega", 26, 26, "pc2089_analista",
      dir: 4,
      text: ["Analista Vega: Los puentes de hielo aguantan tormentas extremas,", "pero los Pokemon glaciales de la hierba alta no perdonan descuidos."]
    )
    b.add_npc(
      "Montanero Analogico", 13, 22, "pc2089_ciudadano_a",
      dir: 6,
      text: ["Montanero: Si el frio te cala hasta los huesos, busca el Refugio", "Analogico al oeste de Pico Crio. Alli sirven caldo y cero rastreo."]
    )
    b.add_npc(
      "Dron Censal Alpino R4-B", 9, 15, "pc2089_dron",
      dir: 6, move_type: 1, step_anime: true,
      text: ["[DRON CENSAL R4-B]: Escaneando entrenadores en paso alpino.", "Advertencia: anomalias de senal detectadas en la vertiente suroeste."]
    )
    b.add_npc(
      "Analista Criogenico Soren", 18, 10, "pc2089_analista",
      dir: 2,
      text: ["Analista Soren: Ya casi llegas a Pico Crio.", "La Dra. Ilse Crio espera en la Camara Criogenica del norte."]
    )
    b.add_npc(
      "Operador de Cumbre", 18, 4, "pc2089_operador",
      dir: 4,
      text: ["Operador: Al cruzar este paso entras en el perimetro de servidores", "glaciares de Pico Crio. Manten a tu equipo abrigado."]
    )

    # Bidirectional Route Transfers (exact brief #38 coordinates)
    (16..19).each do |x|
      b.add_transfer("Hacia Neo-Mesagosa", x, 45, 105, 53, 2, dir: 2)
      b.add_transfer("Hacia Pico Crio", x, 0, 120, 24, 38, dir: 8)
    end

    b.save!
  end

  # ============================================================================
  # 2. Map120 — Pico Crio (Servidores Glaciares) (50x40, TS 33)
  # ============================================================================
  def self.build_map120
    b = CheckedBuilder.new(
      id: 120,
      name: "Pico Crio",
      width: 50,
      height: 40,
      tileset_id: 33,
      bgm: "Lerucean Town"
    )

    # Layer 0: Base snow + slate terraces + metallic walkways
    b.fill_tiled("ground_snow", 0, 0, 50, 40, z: 0)

    # Main Central Cryo Avenue (x=23..26, y=12..39)
    b.fill_tiled("walk_grate", 23, 12, 4, 28, z: 0)
    # Central Observatory Plaza (x=18..31, y=19..26)
    b.fill_tiled("ground_slate", 18, 19, 14, 8, z: 0)
    # North Gym Sanctuary Terrace (x=19..30, y=11..15)
    b.fill_tiled("ground_slate", 19, 11, 12, 5, z: 0)
    # Northwest Tower Esplanade connecting Torre Crio to Central Avenue (x=8..22, y=12..14)
    b.fill_tiled("walk_grate", 8, 12, 15, 3, z: 0)
    # West Analog Refuge Terrace (x=6..13, y=21..28)
    b.fill_tiled("ground_slate", 6, 21, 8, 8, z: 0)
    # East Cooling Plant Terrace (x=36..44, y=20..26)
    b.fill_tiled("ground_slate", 36, 20, 9, 7, z: 0)
    # South-east Glacier Park walkway (x=27..35, y=29..31)
    b.fill_tiled("walk_grate", 27, 29, 9, 3, z: 0)

    # Layer 1: Mountain Enclosure (snow_cliff 4x4 & snow_pine 2x4)
    # North cliff ridge (x=0..47, y=0..3) + corner pine (48..49, 0..3)
    b.place_row("snow_cliff", 0, 0, 12, z: 1)
    b.place("snow_pine", 48, 0, z: 1)
    # West cliff wall (x=0..3, y=4..39)
    b.place_col("snow_cliff", 0, 4, 9, z: 1)
    # East cliff wall (x=46..49, y=4..39)
    b.place_col("snow_cliff", 46, 4, 9, z: 1)
    # South cliff ridge leaving x=22..27 open for south gate (x=23..26, y=39)
    [4, 8, 12, 16].each { |x| b.place("snow_cliff", x, 36, z: 1) }
    b.place("snow_pine", 20, 36, z: 1)
    b.place("snow_pine", 28, 36, z: 1)
    [30, 34, 38, 42].each { |x| b.place("snow_cliff", x, 36, z: 1) }

    # 4 Bespoke Real Cryo Buildings — ZERO overlap
    # 1. Gimnasio Crio (6x6, door_dx=3 -> door at x=24..25, y=11)
    b.place("gimnasio_crio", 22, 6, z: 1)
    # 2. Torre Crio (5x7, door_dx=2 -> x=9..13, y=5..11)
    b.place("torre_crio", 9, 5, z: 1)
    # 3. Refugio Crio (6x5, door_dx=3 -> door at x=9..10, y=25)
    b.place("refugio_crio", 7, 21, z: 1)
    # 4. Planta Crio (6x6, door_dx=2 -> x=37..42, y=14..19)
    b.place("planta_crio", 37, 14, z: 1)

    # Ice Bridges (4x3, z=1) linking West Refuge & East Cooling Plant to Central Plaza
    b.place("ice_bridge", 14, 22, z: 1) # x=14..17, y=22..24
    b.place("ice_bridge", 32, 22, z: 1) # x=32..35, y=22..24

    # Alpine Tall Grass Zones (2x2 tiled on z=1)
    b.fill_tiled("tall_grass", 36, 28, 8, 6, z: 1, track: true) # SE glacial drift (36..43, 28..33)
    b.fill_tiled("tall_grass", 34, 6, 10, 4, z: 1, track: true) # NE alpine reserve (34..43, 6..9)

    # Snow Pines framing districts (2x4, z=1)
    [
      [5, 6], [15, 6], [30, 6], [44, 6],
      [4, 15], [4, 29], [6, 31], [12, 31], [14, 31],
      [44, 20], [44, 28],
      [18, 30], [29, 32]
    ].each { |x, y| b.place("snow_pine", x, y, z: 1) }

    # Cryo Street Lamps (1x3, z=1)
    [
      [21, 9], [28, 9],   # Flanking Gimnasio Crio
      [19, 18], [30, 18], # North corners of Central Plaza
      [19, 25], [30, 25], # South corners of Central Plaza
      [13, 26],           # Beside Refugio Crio entrance
      [36, 17], [43, 17], # Flanking Planta Crio
      [22, 33], [27, 33]  # South entrance gate
    ].each { |x, y| b.place("lamp_crio", x, y, z: 1) }

    # Cryo Supply Crates (3x2, z=1)
    [
      [37, 21], # Liquid-nitrogen canisters by Planta Crio (37..39, 21..22)
      [15, 10], # Relay hardware beside Torre Crio (15..17, 10..11)
      [6, 29],  # Analog refuge firewood & blankets (6..8, 29..30)
      [30, 13]  # Cryo server maintenance crates (30..32, 13..14)
    ].each { |x, y| b.place("crates_crio", x, y, z: 1) }

    # 12 Living NPCs & Drones (Dr. Crio, analistas, ingenieros, ciudadanos, drones)
    b.add_npc(
      "Dra. Ilse Crio Havel", 25, 13, "pc2089_crio",
      dir: 2,
      text: ["Dra. Crio: El frio conserva lo que el mundo prefiere olvidar.", "Cuando estes listo, entra en la Camara Criogenica para nuestra prueba."]
    )
    b.add_npc(
      "Analista Criogenico Quint", 21, 14, "pc2089_analista",
      dir: 6,
      text: ["Analista Quint: Pico Crio refrigera el 40% de los servidores", "predictivos de ORACULO. Aqui cada grado cuenta."]
    )
    b.add_npc(
      "Analista de Torre Crio", 11, 13, "pc2089_analista",
      dir: 2,
      text: ["Analista: Desde la Torre Crio monitorizamos el Archivo 9.", "Algunas capsulas llevan decadas en estasis sin autorizacion."]
    )
    b.add_npc(
      "Ingeniero de Planta A", 40, 21, "pc2089_ingeniero",
      dir: 2,
      text: ["Ingeniero: La Planta Criogenica bombea nitrogeno liquido las 24 horas.", "Sin ella, los nucleos de Neo-Mesagosa arderian en minutos."]
    )
    b.add_npc(
      "Ingeniero Termico B", 41, 24, "pc2089_ingeniero",
      dir: 4, move_type: 1,
      text: ["Ingeniero: Los puentes de hielo se calientan por induccion para que", "nadie resbale. Tecnologia limpia sobre roca helada."]
    )
    b.add_npc(
      "Ciudadano Alpino A", 21, 22, "pc2089_ciudadano_a",
      dir: 6, move_type: 1,
      text: ["Ciudadano: Si necesitas curar a tus Pokemon y descansar sin camaras,", "cruza el puente oeste hacia el Refugio Analogico del Norte."]
    )
    b.add_npc(
      "Ciudadano Montanero B", 28, 24, "pc2089_ciudadano_b",
      dir: 4,
      text: ["Montanero: Dicen que al suroeste de Paldea hay un bosque entero", "donde las senales de SYNAPSE mueren al instante."]
    )
    b.add_npc(
      "Operador SYNAPSE Custodia", 22, 32, "pc2089_operador",
      dir: 6,
      text: ["Operador SYNAPSE: Bienvenido a Pico Crio, sector de alta prioridad.", "Manten tu dispositivo visible en las pasarelas."]
    )
    b.add_npc(
      "Guia del Refugio", 11, 27, "pc2089_ciudadano_a",
      dir: 2,
      text: ["Guia del Refugio: Pasa, pasa! Aqui dentro hay fuego de verdad,", "sopa caliente y radio de onda corta sin interferencias."]
    )
    b.add_npc(
      "Dron Termico Crio-01", 26, 20, "pc2089_dron",
      dir: 2, move_type: 1, step_anime: true,
      text: ["[DRON TERMICO CRIO-01]: Nucleos glaciares al 99.4% de eficiencia.", "Nivel de escarcha en plaza central dentro de parametros."]
    )
    b.add_npc(
      "Dron Perimetral Crio-02", 34, 23, "pc2089_dron",
      dir: 4, move_type: 1, step_anime: true,
      text: ["[DRON CRIO-02]: Vigilando acceso a Planta Criogenica.", "Circulacion autorizada para portadores de Pase de Circuito."]
    )
    b.add_npc(
      "Dron de Torre Crio-03", 16, 17, "pc2089_dron",
      dir: 2, move_type: 1, step_anime: true,
      text: ["[DRON CRIO-03]: Patrulla perimetral de Torre de Servidores Glaciares."]
    )

    # Transfers: South Exit to Map119 + Building Doors to Map121 & Map122
    (23..26).each do |x|
      b.add_transfer("Hacia Ruta 4", x, 39, 119, 17, 2, dir: 2)
    end
    b.add_double_door("Camara Criogenica", "gimnasio_crio", 22, 6, 121, 11, 20, dir: 8)
    b.add_double_door("Refugio Analogico", "refugio_crio", 7, 21, 122, 9, 14, dir: 8)

    b.save!
  end

  # ============================================================================
  # 3. Map121 — Camara Criogenica (24x22, TS 36)
  # ============================================================================
  def self.build_map121
    b = CheckedBuilder.new(
      id: 121,
      name: "Camara Criogenica",
      width: 24,
      height: 22,
      tileset_id: 36,
      bgm: "Gym"
    )

    b.build_room(
      wall_key: "wall_cryo",
      floor_key: "floor_cryo",
      exit_x: 11,
      exit_map: 120,
      exit_tx: 25,
      exit_ty: 12
    )

    # Central Battle Arena on floor layer (4x4, walkable)
    b.place("arena_pokecircuit", 10, 9, z: 0)

    # 4 Cryo Stasis Pods (2x3) framing north research wing
    b.place("cryo_pod", 2, 4, z: 1)  # Pod 1: Archivo 9
    b.place("cryo_pod", 5, 4, z: 1)  # Pod 2
    b.place("cryo_pod", 17, 4, z: 1) # Pod 3
    b.place("cryo_pod", 20, 4, z: 1) # Pod 4

    # Cryo telemetry monoliths flanking Dr. Crio's dais (1x2)
    b.place("monolith_int", 8, 4, z: 1)
    b.place("monolith_int", 15, 4, z: 1)

    # Server Racks (2x3) along west & east walls
    b.place("server_rack", 2, 10, z: 1)
    b.place("server_rack", 2, 14, z: 1)
    b.place("server_rack", 20, 10, z: 1)
    b.place("server_rack", 20, 14, z: 1)

    # Cryo Supply Crates (2x2 in TS 36) flanking entrance corridor
    b.place("crates_crio", 5, 17, z: 1)
    b.place("crates_crio", 17, 17, z: 1)

    # Dr. Crio + Analistas + Ingeniero
    b.add_npc(
      "Dra. Ilse Crio Havel", 11, 6, "pc2089_crio",
      dir: 2,
      text: ["Dra. Crio: Bienvenido a la Camara Criogenica.", "Aqui preservamos la memoria viva de Paldea bajo cero.", "Demuestrame si tu vinculo resiste el hielo absoluto!"]
    )
    b.add_npc(
      "Analista Criogenica Clara", 7, 11, "pc2089_analista",
      dir: 6,
      text: ["Analista Clara: Antes de enfrentarte a la Dra. Crio,", "tendras que superar nuestros modelos de combate glacial."]
    )
    b.add_npc(
      "Analista Criogenico Nilo", 16, 11, "pc2089_analista",
      dir: 4,
      text: ["Analista Nilo: La pista del Poke-Circuito esta calibrada a -4 C.", "Cada movimiento deja una estela de datos congelados."]
    )
    b.add_npc(
      "Analista Archivo 9", 4, 8, "pc2089_analista",
      dir: 8,
      text: ["Analista: Esta capsula contiene al especimen del Archivo 9.", "La Dra. Crio dice que lo protege, pero... sigue sonando con correr libre."]
    )
    b.add_npc(
      "Ingeniero de Nitrogeno", 18, 8, "pc2089_ingeniero",
      dir: 8,
      text: ["Ingeniero: Presion de capsulas estable. Si alguna se abre,", "las alarmas de toda la sierra sonaran al instante."]
    )

    b.save!
  end

  # ============================================================================
  # 4. Map122 — Refugio Analogico del Norte (20x16, TS 36)
  # ============================================================================
  def self.build_map122
    b = CheckedBuilder.new(
      id: 122,
      name: "Refugio Analogico del Norte",
      width: 20,
      height: 16,
      tileset_id: 36,
      bgm: "Poke Center"
    )

    b.build_room(
      wall_key: "wall_cryo",
      floor_key: "floor_wood",
      exit_x: 9,
      exit_map: 120,
      exit_tx: 10,
      exit_ty: 26
    )

    # Healing & Warm Broth Counter (4x2)
    b.place("clinic_counter", 8, 4, z: 1) # x=8..11, y=4..5 (open behind at y=3)
    # Shortwave Analog Radio Desk (3x2)
    b.place("hacker_desk", 14, 4, z: 1)   # x=14..16, y=4..5
    # Two Cozy Rest Bunks (cyber_bed 2x3)
    b.place("cyber_bed", 2, 4, z: 1)      # x=2..3, y=4..6
    b.place("cyber_bed", 2, 8, z: 1)      # x=2..3, y=8..10
    # Supply Crates (crates_crio 2x2)
    b.place("crates_crio", 2, 12, z: 1)   # x=2..3, y=12..13
    b.place("crates_crio", 16, 12, z: 1)  # x=16..17, y=12..13
    # Cozy Rug (3x2, walk) & Benches (2x1)
    b.place("neon_rug", 8, 8, z: 1)       # x=8..10, y=8..9
    b.place("bench_int", 6, 11, z: 1)     # x=6..7, y=11
    b.place("bench_int", 12, 11, z: 1)    # x=12..13, y=11

    # 4 Warm, Lively NPCs
    b.add_npc(
      "Tia Rosario", 10, 3, "pc2089_rosario",
      dir: 2,
      text: ["Tia Rosario: Que alegria verte a salvo del vendaval, cielo!", "Toma un caldo caliente; tus Pokemon descansaran como nunca aqui."]
    )
    b.add_npc(
      "Operador de Radio Analogica", 15, 6, "pc2089_hacker",
      dir: 8,
      text: ["Operador de Radio: Cero pantallas de SYNAPSE en esta cabaña.", "Solo onda corta directa con el Enclave Raiz."]
    )
    b.add_npc(
      "Guia del Enclave Raiz", 14, 9, "pc2089_raiz",
      dir: 4,
      text: ["Guia de Raiz: Cuando bajes hacia el suroeste por la Senda Desconectada,", "guarda tu GPS: alli mandan los hongos luminosos y el musgo."]
    )
    b.add_npc(
      "Viajero del Norte", 7, 12, "pc2089_ciudadano_b",
      dir: 6,
      text: ["Viajero: La Dra. Crio domina el tipo Hielo y Agua en su Camara.", "Trae movimientos de Acero, Fuego o Electrico si quieres vencerla."]
    )

    b.save!
  end

  # ============================================================================
  # 5. Map123 — Ruta 5 — Senda Desconectada (44x32, TS 34)
  # ============================================================================
  def self.build_map123
    b = CheckedBuilder.new(
      id: 123,
      name: "Ruta 5 - Senda Desconectada",
      width: 44,
      height: 32,
      tileset_id: 34,
      bgm: "Natural Park"
    )

    # Layer 0: Bioluminescent turf + winding moss paths
    b.fill_tiled("ground_bio", 0, 0, 44, 32, z: 0)
    # Main East-West Off-Grid Forest Trail (y=15..18 across full map)
    b.fill_tiled("moss_path", 0, 15, 44, 4, z: 0)
    # Southern Scenic Glade Loop (x=14..31, y=23..25) + vertical connectors
    b.fill_tiled("moss_path", 14, 23, 18, 3, z: 0)
    b.fill_tiled("moss_path", 14, 19, 3, 4, z: 0)
    b.fill_tiled("moss_path", 29, 19, 3, 4, z: 0)

    # Layer 1: Turquoise Stream flowing North->South (x=20..23, y=0..31)
    b.fill_tiled("ground_stream", 20, 0, 4, 32, z: 1, track: true)

    # Layer 2: Two Rustic Wooden Bridges (4x3, walk) crossing the stream!
    b.place("wood_bridge", 20, 15, z: 2) # Main central bridge (x=20..23, y=15..17)
    b.place("wood_bridge", 20, 23, z: 2) # Southern glade bridge (x=20..23, y=23..25)

    # Layer 1: Dense Bioluminescent Canopy Borders (bio_willow 4x4 & dark_pine 2x4)
    # North border (y=0..3, leaving stream x=20..23 open)
    [0, 4, 12, 16, 24, 28, 36, 40].each { |x| b.place("bio_willow", x, 0, z: 1) }
    [8, 10, 32, 34].each { |x| b.place("dark_pine", x, 0, z: 1) }
    # South border (y=28..31, leaving stream x=20..23 open)
    [0, 8, 16, 24, 32, 40].each { |x| b.place("bio_willow", x, 28, z: 1) }
    [4, 6, 12, 14, 28, 30, 36, 38].each { |x| b.place("dark_pine", x, 28, z: 1) }
    # West border (x=0..3, leaving y=15..18 open for Enclave Raiz)
    [4, 8, 19, 23].each { |y| b.place("bio_willow", 0, y, z: 1) }
    b.place("wood_lantern", 0, 12, z: 1)
    b.place("mushrooms", 2, 13, z: 1)
    # East border (x=40..43, leaving y=15..18 open for Neo-Mesagosa)
    [4, 8, 19, 23].each { |y| b.place("bio_willow", 40, y, z: 1) }
    b.place("wood_lantern", 42, 12, z: 1)
    b.place("mushrooms", 40, 13, z: 1)

    # Interior scenic trees framing glades
    [
      [12, 4], [28, 4], [6, 20], [34, 20]
    ].each { |x, y| b.place("bio_willow", x, y, z: 1) }
    [
      [16, 4], [24, 4], [4, 20], [38, 20]
    ].each { |x, y| b.place("dark_pine", x, y, z: 1) }

    # Bioluminescent Tall Grass Patches (2x2 tiled on z=1)
    b.fill_tiled("tall_grass", 4, 6, 8, 8, z: 1, track: true)    # NW glowing fern patch (4..11, 6..13)
    b.fill_tiled("tall_grass", 32, 6, 8, 8, z: 1, track: true)   # NE glowing fern patch (32..39, 6..13)
    b.fill_tiled("tall_grass", 10, 19, 4, 4, z: 1, track: true)  # SW trailside patch (10..13, 19..22)
    b.fill_tiled("tall_grass", 6, 24, 8, 4, z: 1, track: true)   # SW deep hollow (6..13, 24..27)
    b.fill_tiled("tall_grass", 24, 19, 4, 4, z: 1, track: true)  # SE riverbank grass (24..27, 19..22)

    # Vine-Covered Dead Servers (dead_server 2x3, z=1)
    [
      [16, 9],  # NW fallen SYNAPSE repeater
      [26, 9],  # NE moss-eaten server monolith
      [34, 24], # SE Drone/Server graveyard relic 1
      [37, 25]  # SE Drone/Server graveyard relic 2
    ].each { |x, y| b.place("dead_server", x, y, z: 1) }

    # Wooden Forest Lanterns (wood_lantern 2x3, z=1)
    [
      [18, 12], # West approach to Main Bridge
      [24, 12], # East approach to Main Bridge
      [18, 20], # West approach to South Bridge
      [32, 19]  # SE glade beacon
    ].each { |x, y| b.place("wood_lantern", x, y, z: 1) }

    # Bioluminescent Mushroom Clusters (mushrooms 2x2, z=1)
    [
      [14, 11],
      [28, 12],
      [18, 26],
      [26, 26],
      [30, 13]
    ].each { |x, y| b.place("mushrooms", x, y, z: 1) }

    # 6 Living Off-Grid NPCs (pc2089_hacker, pc2089_raiz, pc2089_ciudadano_a)
    b.add_npc(
      "Guardian del Bosque Este", 35, 16, "pc2089_raiz",
      dir: 6,
      text: ["Guardian de Raiz: Acabas de cruzar la linea de sombra.", "Aqui los satelites de ORACULO no nos ven. Respira tranquilo."]
    )
    b.add_npc(
      "Hacker de Ruido Blanco", 32, 24, "pc2089_hacker",
      dir: 6,
      text: ["Hacker: Mira estos viejos servidores devorados por las lianas...", "La naturaleza siempre acaba reclamando su ancho de banda."]
    )
    b.add_npc(
      "Peregrino Desconectado", 25, 16, "pc2089_ciudadano_a",
      dir: 4, move_type: 1,
      text: ["Peregrino: Escuchas eso? Es el arroyo, sin pitidos ni alertas.", "Merece la pena caminar hasta el Enclave Raiz solo por este silencio."]
    )
    b.add_npc(
      "Botanica del Arroyo", 17, 16, "pc2089_raiz",
      dir: 6,
      text: ["Botanica: Estos hongos bioluminiscentes absorben interferencias", "electromagneticas y las devuelven como luz esmeralda."]
    )
    b.add_npc(
      "Informante de Ruido", 16, 24, "pc2089_hacker",
      dir: 8,
      text: ["Informante: Sora y el Sabio Raiz ya te esperan en el Invernadero.", "Sigue el sendero hacia el oeste y llegaras al Enclave."]
    )
    b.add_npc(
      "Exploradora Analogica", 6, 16, "pc2089_ciudadano_a",
      dir: 6,
      text: ["Exploradora: Bienvenido a la antesala del Enclave Raiz!", "Aqui ningun Pokemon es descartado por un algoritmo."]
    )

    # Bidirectional Route Transfers (exact brief #38 coordinates)
    (15..18).each do |y|
      b.add_transfer("Hacia Neo-Mesagosa", 43, y, 105, 2, 43, dir: 6)
      b.add_transfer("Hacia Enclave Raiz", 0, y, 124, 46, 18, dir: 4)
    end

    b.save!
  end

  # ============================================================================
  # 6. Map124 — Enclave Raiz (48x38, TS 34)
  # ============================================================================
  def self.build_map124
    b = CheckedBuilder.new(
      id: 124,
      name: "Enclave Raiz",
      width: 48,
      height: 38,
      tileset_id: 34,
      bgm: "Lappet Town"
    )

    # Layer 0: Bioluminescent turf + moss plazas & paths
    b.fill_tiled("ground_bio", 0, 0, 48, 38, z: 0)

    # Main East Approach from Senda Desconectada (x=36..47, y=17..20)
    b.fill_tiled("moss_path", 36, 17, 12, 4, z: 0)
    # Central Sanctuary Plaza (x=16..31, y=15..22)
    b.fill_tiled("moss_path", 16, 15, 16, 8, z: 0)
    # North Processional Forecourt to Invernadero (x=20..27, y=11..14)
    b.fill_tiled("moss_path", 20, 11, 8, 4, z: 0)
    # West Path to Casa Bunker (x=7..15, y=16..19)
    b.fill_tiled("moss_path", 7, 16, 9, 4, z: 0)
    # South Path connecting Botica Raiz, Plaza & Bridge 2 (x=8..31, y=27..29 + vertical link)
    b.fill_tiled("moss_path", 8, 27, 24, 3, z: 0)
    b.fill_tiled("moss_path", 21, 23, 4, 4, z: 0)
    # East Windmill & Orchard Loop (x=37..42, y=13..16 & x=38..41, y=21..29 & x=36..37, y=27..29)
    b.fill_tiled("moss_path", 37, 13, 6, 4, z: 0)
    b.fill_tiled("moss_path", 38, 21, 4, 9, z: 0)
    b.fill_tiled("moss_path", 36, 27, 2, 3, z: 0)

    # Layer 1: Turquoise Stream flowing North->South (x=32..35, y=0..37)
    b.fill_tiled("ground_stream", 32, 0, 4, 38, z: 1, track: true)

    # Layer 2: 2 Rustic Wooden Bridges (4x3, walk) spanning the sanctuary stream
    b.place("wood_bridge", 32, 17, z: 2) # Main Sanctuary Bridge (x=32..35, y=17..19)
    b.place("wood_bridge", 32, 27, z: 2) # South Garden Bridge (x=32..35, y=27..29)

    # Layer 1: Forest Canopy Perimeter (bio_willow 4x4 & dark_pine 2x4)
    # North border (y=0..3, leaving stream x=32..35 open)
    [0, 4, 8, 12, 16, 20, 24, 28, 36, 40, 44].each { |x| b.place("bio_willow", x, 0, z: 1) }
    # South border (y=34..37, leaving stream x=32..35 open)
    [0, 4, 8, 12, 16, 20, 24, 28, 36, 40, 44].each { |x| b.place("bio_willow", x, 34, z: 1) }
    # West border (x=0..3, y=4..31 + mushrooms at y=32..33)
    [4, 8, 12, 16, 20, 24, 28].each { |y| b.place("bio_willow", 0, y, z: 1) }
    b.place("mushrooms", 0, 32, z: 1)
    b.place("mushrooms", 2, 32, z: 1)
    # East border (x=44..47, leaving y=17..20 wide open!)
    [4, 8, 12, 21, 25, 29].each { |y| b.place("bio_willow", 44, y, z: 1) }

    # Accent Dark Pines (2x4) framing the enclave clearings
    [
      [4, 6], [4, 22], [4, 28],
      [14, 5], [29, 5],
      [42, 22]
    ].each { |x, y| b.place("dark_pine", x, y, z: 1) }

    # 4 Bespoke Solarpunk / Off-Grid Buildings — ZERO overlap
    # 1. Invernadero (7x6, door_dx=3 -> protagonist at north! x=20..26, y=5..10)
    b.place("invernadero", 20, 5, z: 1)
    # 2. Casa Bunker (6x6, door_dx=3 -> x=7..12, y=10..15)
    b.place("casa_bunker", 7, 10, z: 1)
    # 3. Botica Raiz (6x5, door_dx=2 -> x=8..13, y=22..26)
    b.place("botica_raiz", 8, 22, z: 1)
    # 4. Taller Molino (6x5, door_dx=3 -> x=37..42, y=8..12)
    b.place("taller_molino", 37, 8, z: 1)

    # Protected Wildlife Tall Grass Reserve (2x2 tiled on z=1)
    b.fill_tiled("tall_grass", 16, 30, 12, 4, z: 1, track: true) # South Discard Sanctuary (16..27, 30..33)
    b.fill_tiled("tall_grass", 36, 30, 6, 4, z: 1, track: true)  # East Orchard Reserve (36..41, 30..33)

    # Vine-Covered Dead Servers (memorials of disconnected grid, 2x3, z=1)
    [
      [28, 11], # East of Invernadero forecourt (28..29, 11..13)
      [15, 23], # Between Botica & Plaza (15..16, 23..25)
      [36, 22]  # East riverbank memorial (36..37, 22..24)
    ].each { |x, y| b.place("dead_server", x, y, z: 1) }

    # Wooden Bioluminescent Lanterns (2x3, z=1)
    [
      [18, 8], [27, 8], # Flanking the grand Invernadero
      [30, 14],         # North of Bridge 1 west bank
      [30, 21],         # South of Bridge 1 west bank
      [14, 13],         # Plaza northwest corner
      [42, 13]          # Welcome lantern by East Gate
    ].each { |x, y| b.place("wood_lantern", x, y, z: 1) }

    # Glowing Mushroom Clusters (2x2, z=1)
    [
      [18, 6], [27, 6],
      [5, 16],
      [12, 31],
      [28, 24],
      [42, 26]
    ].each { |x, y| b.place("mushrooms", x, y, z: 1) }

    # 12 Living Off-Grid NPCs (Sabio Raiz, Sora, hackers analogicos, ciudadanos; ZERO drones!)
    b.add_npc(
      "Sabio Raiz Camila", 23, 13, "pc2089_raiz",
      dir: 2,
      text: ["Sabio Raiz: Bienvenido al Enclave Raiz, joven entrenador.", "El Consejo Analogico te aguarda dentro del Invernadero."]
    )
    b.add_npc(
      "Sora Kuroda", 21, 16, "pc2089_sora",
      dir: 2,
      text: ["Sora: Por fin llegamos sin drones pisandonos los talones, Ari.", "Entra al Invernadero cuando estes listo; es hora de contarlo todo."]
    )
    b.add_npc(
      "Hacker Analogico Vera", 18, 18, "pc2089_hacker",
      dir: 6,
      text: ["Vera: Nuestras mallas de cobre y raices bloquean el 100% de", "la telemetria de ORACULO. Aqui tu libertad es real."]
    )
    b.add_npc(
      "Hacker del Molino Nox", 39, 14, "pc2089_hacker",
      dir: 2,
      text: ["Nox: El Taller Molino genera energia limpia con el arroyo y el viento.", "No necesitamos ni un vatio de la red corporativa."]
    )
    b.add_npc(
      "Hacker Vigia del Puente", 31, 18, "pc2089_hacker",
      dir: 6,
      text: ["Vigia: Si has cruzado la Senda Desconectada a pie,", "te has ganado el respeto de todo el Enclave."]
    )
    b.add_npc(
      "Botanica de la Botica", 10, 27, "pc2089_raiz",
      dir: 2,
      text: ["Botanica: En la Botica Raiz preparamos balsamos de esporas", "para sanar a los Pokemon Descarte que logran escapar."]
    )
    b.add_npc(
      "Guardian de Descartes", 22, 28, "pc2089_raiz",
      dir: 2, move_type: 1,
      text: ["Guardian: En los prados del sur viven libres los Pokemon que", "SYNAPSE etiqueto como defectuosos. Miralos brillar!"]
    )
    b.add_npc(
      "Ciudadano Refugiado A", 10, 17, "pc2089_ciudadano_a",
      dir: 2, move_type: 1,
      text: ["Refugiado: Deje mi piso en Neo-Mesagosa por esta Casa Bunker.", "Por primera vez en diez anos duermo sin puntuacion social."]
    )
    b.add_npc(
      "Ciudadana Artesana B", 26, 19, "pc2089_ciudadano_b",
      dir: 4, move_type: 1,
      text: ["Artesana: Las piedras de musgo reflejan la luz de los sauces.", "Es el lugar mas hermoso de toda Paldea."]
    )
    b.add_npc(
      "Ciudadano Horticultor A", 39, 28, "pc2089_ciudadano_a",
      dir: 4,
      text: ["Horticultor: El arroyo turquesa riega todo el santuario.", "Ni la sequia ni las torres de SYNAPSE pudieron secarlo."]
    )
    b.add_npc(
      "Ciudadana Bienvenida B", 42, 18, "pc2089_ciudadano_b",
      dir: 4,
      text: ["Vecina: Bienvenido, viajero! Descansa junto al agua", "antes de subir al gran Invernadero del norte."]
    )
    b.add_npc(
      "Hacker Cartografo", 28, 28, "pc2089_hacker",
      dir: 8,
      text: ["Cartografo: Estamos trazando los tuneles antiguos bajo la sierra.", "El Consejo dice que llevan directos al borde del Crater Cero."]
    )

    # Transfers: East Exit to Map123 + Invernadero Door to Map125
    (17..20).each do |y|
      b.add_transfer("Hacia Ruta 5", 47, y, 123, 2, 16, dir: 6)
    end
    b.add_double_door("Invernadero del Consejo", "invernadero", 20, 5, 125, 11, 16, dir: 8)

    b.save!
  end

  # ============================================================================
  # 7. Map125 — Invernadero del Consejo Analogico (24x18, TS 36)
  # ============================================================================
  def self.build_map125
    b = CheckedBuilder.new(
      id: 125,
      name: "Invernadero del Consejo Analogico",
      width: 24,
      height: 18,
      tileset_id: 36,
      bgm: "Natural Park"
    )

    b.build_room(
      wall_key: "wall_raiz",
      floor_key: "floor_wood",
      exit_x: 11,
      exit_map: 124,
      exit_tx: 23,
      exit_ty: 11
    )

    # 4 Bioluminescent Planters (bio_planter 3x2) framing the greenhouse hall
    b.place("bio_planter", 2, 4, z: 1)   # NW (2..4, 4..5)
    b.place("bio_planter", 2, 10, z: 1)  # SW (2..4, 10..11)
    b.place("bio_planter", 19, 4, z: 1)  # NE (19..21, 4..5)
    b.place("bio_planter", 19, 10, z: 1) # SE (19..21, 10..11)

    # Disconnected & Repurposed Council Holo-Table (4x3) at center
    b.place("holo_table", 10, 6, z: 1)   # x=10..13, y=6..8

    # Analog Archive & Decryption Desk (hacker_desk 3x2)
    b.place("hacker_desk", 6, 13, z: 1)  # x=6..8, y=13..14

    # Bioluminescent Mushrooms (2x2)
    b.place("mushrooms", 2, 7, z: 1)     # West nave (2..3, 7..8)
    b.place("mushrooms", 20, 7, z: 1)    # East nave (20..21, 7..8)
    b.place("mushrooms", 15, 13, z: 1)   # South-east botanical corner (15..16, 13..14)

    # Council Benches (bench_int 2x1)
    b.place("bench_int", 6, 9, z: 1)     # West council seating (6..7, 9)
    b.place("bench_int", 16, 9, z: 1)    # East council seating (16..17, 9)
    b.place("bench_int", 3, 14, z: 1)    # SW bench (3..4, 14)
    b.place("bench_int", 19, 14, z: 1)   # SE bench (19..20, 14)

    # Sabio Raiz + Sora + 4 Consejo Members (6 NPCs total)
    b.add_npc(
      "Sabio Raiz Camila", 11, 4, "pc2089_raiz",
      dir: 2,
      text: ["Sabio Raiz: Esta mesa holografica pertenecio a SYNAPSE.", "La desconectamos para trazar mapas en papel y escuchar a los Pokemon.", "Si superas la prueba del Consejo, te abriremos la ruta al Crater Cero."]
    )
    b.add_npc(
      "Sora Kuroda", 8, 6, "pc2089_sora",
      dir: 6,
      text: ["Sora: Yo ayude a disenar el primer prototipo de ORACULO hace anos.", "Por eso vine al Enclave Raiz: para detener Protocolo Cero contigo, Ari."]
    )
    b.add_npc(
      "Consejero Botanico", 15, 6, "pc2089_raiz",
      dir: 4,
      text: ["Consejero Botanico: Ningun Pokemon deberia ser optimizado sin su", "voluntad. Nuestra fuerza nace de la confianza, no de la estadistica."]
    )
    b.add_npc(
      "Consejera de Ruido Blanco", 7, 12, "pc2089_hacker",
      dir: 2,
      text: ["Consejera de Ruido: La Clave Cenit esta lista en esta terminal", "analogica. Con ella podras abrir el nucleo blindado del Crater Cero."]
    )
    b.add_npc(
      "Consejero Comunitario", 17, 11, "pc2089_ciudadano_a",
      dir: 4,
      text: ["Consejero Comunitario: Representamos a todos los pueblos fuera", "de la cobertura. Cuenta con nuestro apoyo en el asalto final."]
    )
    b.add_npc(
      "Consejera de la Liga Analogica", 9, 10, "pc2089_ciudadano_b",
      dir: 8,
      text: ["Consejera de la Liga: La Liga Analogica y el Enclave Raiz caminan", "juntos hoy. Lleva nuestra voz hasta el Estadio Cero!"]
    )

    b.save!
  end

  def self.build_all!
    outputs = [
      build_map119,
      build_map120,
      build_map121,
      build_map122,
      build_map123,
      build_map124,
      build_map125
    ]
    outputs.each { |p| puts "Generated: #{p} (#{File.size(p)} bytes)" }
  end
end

CrioAndRaizBuilder.build_all! if __FILE__ == $PROGRAM_NAME
