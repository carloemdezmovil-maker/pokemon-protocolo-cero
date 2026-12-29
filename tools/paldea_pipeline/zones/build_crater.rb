#!/usr/bin/env ruby
# frozen_string_literal: true
# Paldea 2089 — Clímax Central: Cráter Cero & Estadio Cero (El Núcleo de ORÁCULO)
# Generates Map126 (Acceso al Cráter Cero), Map127 (Cráter Cero — Núcleo de ORÁCULO),
# and Map128 (Estadio Cero — Arena Final) in LA BASE DE SKY/Data/.
# Does NOT modify MapInfos.rxdata.

require_relative "../paldea_map_lib"

include PaldeaBuilder

# Helper wrapper enforcing strict ZERO-overlap on layer z=1 and exact bounds checking.
class SafeZoneHelper
  attr_reader :builder, :occupied_z1

  def initialize(builder)
    @builder = builder
    @w = builder.map.width
    @h = builder.map.height
    @occupied_z1 = {}
  end

  # Reserve tiles already placed on z=1 (e.g. by build_room walls/exit_mat)
  def sync_existing_z1!
    (0...@h).each do |y|
      (0...@w).each do |x|
        tid = @builder.map.data[x, y, 1]
        @occupied_z1[[x, y]] = "room_shell" if tid && tid != 0
      end
    end
  end

  # Place asset on z=1 while asserting zero overlap and full in-bounds footprint
  def stamp(key, dx, dy, z: 1)
    m = @builder.asset_meta(key)
    tw = m["tw"]
    th = m["th"]
    if dx < 0 || dy < 0 || dx + tw > @w || dy + th > @h
      raise "Out of bounds: #{key} (#{tw}x#{th}) at (#{dx},#{dy}) on #{@w}x#{@h} map #{@builder.id}"
    end

    if z == 1
      (0...th).each do |ry|
        (0...tw).each do |rx|
          coord = [dx + rx, dy + ry]
          if @occupied_z1.key?(coord)
            raise "OVERLAP on Map#{@builder.id} z=1 at #{coord.inspect}: '#{key}' collides with '#{@occupied_z1[coord]}'"
          end
        end
      end
      (0...th).each do |ry|
        (0...tw).each do |rx|
          @occupied_z1[[dx + rx, dy + ry]] = "#{key}@(#{dx},#{dy})"
        end
      end
    end

    @builder.place(key, dx, dy, z: z)
  end
end

# ==============================================================================
# MAP 126 — Acceso al Cráter Cero (44x36, TS 35)
# ==============================================================================
def build_map126
  mb = MapBuilder.new(
    id: 126,
    name: "Acceso al Cráter Cero",
    width: 44,
    height: 36,
    tileset_id: 35,
    bgm: "Cave"
  )
  h = SafeZoneHelper.new(mb)

  # --- Layer 0: Obsidian bedrock + sculpted abyssal void rifts ---
  mb.fill_tiled("ground_obsidian", 0, 0, 44, 36, z: 0)

  # Outer abyssal framing (west & east drop-offs)
  mb.fill_tiled("ground_void", 0, 0, 3, 36, z: 0)
  mb.fill_tiled("ground_void", 41, 0, 3, 36, z: 0)

  # North abyssal rim (leaving solid obsidian apron x=19..23, y=0..4 for quantum_stairs)
  mb.fill_tiled("ground_void", 0, 0, 19, 5, z: 0)
  mb.fill_tiled("ground_void", 24, 0, 20, 5, z: 0)

  # Grand East-West Abyssal Rift across the mid-section (y=12..15)
  mb.fill_tiled("ground_void", 0, 12, 44, 4, z: 0)

  # South-West & South-East abyssal fractures narrowing the Neo-Mesagosa approach
  mb.fill_tiled("ground_void", 3, 24, 3, 12, z: 0)
  mb.fill_tiled("ground_void", 38, 24, 3, 12, z: 0)

  # Ceremonial circuit plazas on z=0 along the central spine (x=20..23)
  mb.place("plaza_circuit", 20, 30, z: 0) # South Checkpoint Plaza
  mb.place("plaza_circuit", 20, 18, z: 0) # Pre-Bridge Staging Plaza
  mb.place("plaza_circuit", 20, 6,  z: 0) # North Descent Plaza

  # --- Layer 1: Zero-overlap architecture, bridges, stairs, chasms & crystal flora ---
  # North quantum_stairs descending into Map127 (x=20..22, y=0..3)
  h.stamp("quantum_stairs", 20, 0)

  # Three glass_bridge spans (4x4) crossing the central abyssal rift (y=12..15)
  h.stamp("glass_bridge", 8,  12) # West Tactical Bridge
  h.stamp("glass_bridge", 20, 12) # Main Central Quantum Bridge
  h.stamp("glass_bridge", 32, 12) # East Tactical Bridge

  # Jagged chasm_tile walls (3x3) lining the north cliff rim
  [3, 6, 9, 12, 15, 25, 28, 31, 34, 37].each { |cx| h.stamp("chasm_tile", cx, 1) }

  # Jagged chasm_tile outcrops breaking up the central abyssal rift between bridges
  [3, 14, 26, 37].each { |cx| h.stamp("chasm_tile", cx, 12) }

  # Chasm walls framing the south-west & south-east abyssal borders
  [25, 29, 33].each do |cy|
    h.stamp("chasm_tile", 3,  cy)
    h.stamp("chasm_tile", 38, cy)
  end

  # Fractured quantum research bunker (7x6 -> x=9..15, y=21..26, door at x=11, y=26)
  h.stamp("bunker_cuantico", 9, 21)

  # Crystalline tall_grass encounter zones (3x3)
  # West ridge (above bunker)
  h.stamp("tall_grass", 6,  17)
  h.stamp("tall_grass", 12, 17)
  # East crystalline field (rich endgame encounter plateau)
  h.stamp("tall_grass", 29, 18)
  h.stamp("tall_grass", 32, 18)
  h.stamp("tall_grass", 35, 18)
  h.stamp("tall_grass", 29, 21)
  h.stamp("tall_grass", 32, 21)
  h.stamp("tall_grass", 35, 21)
  h.stamp("tall_grass", 32, 24)
  # North overlook crystal patches (north of rift)
  h.stamp("tall_grass", 5,  6)
  h.stamp("tall_grass", 12, 6)
  h.stamp("tall_grass", 29, 6)
  h.stamp("tall_grass", 36, 6)

  # Crystal obelisks (2x4) & glitch pylons (2x4) framing the descent
  # South Checkpoint perimeter
  h.stamp("crystal_obelisk", 17, 30)
  h.stamp("crystal_obelisk", 25, 30)
  h.stamp("glitch_pylon",    13, 30)
  h.stamp("glitch_pylon",    29, 30)
  # Central Plaza flanks
  h.stamp("glitch_pylon",    17, 17)
  h.stamp("glitch_pylon",    25, 17)
  # North Descent Plaza flanks
  h.stamp("crystal_obelisk", 17, 6)
  h.stamp("crystal_obelisk", 25, 6)
  # Bunker & east plateau landmarks
  h.stamp("crystal_obelisk", 6,  22)
  h.stamp("crystal_obelisk", 27, 26)
  h.stamp("glitch_pylon",    35, 28)

  # --- Transfers ---
  # South exit to Map105 Neo-Mesagosa (x=20..23, y=35 -> Map105 x=31, y=2)
  (20..23).each do |x|
    mb.add_transfer("Salida Neo-Mesagosa", x, 35, 105, 31, 2, dir: 2)
  end

  # North descent via quantum_stairs to Map127 Cráter Cero (x=20..22, y=0 -> Map127 x=26, y=45)
  (20..22).each do |x|
    mb.add_transfer("Descenso al Núcleo", x, 0, 127, 26, 45, dir: 8)
  end

  # --- 8 Elite NPCs & Patrol Drones ---
  mb.add_npc(
    "Kael Vance", 21, 16, "pc2089_kael", dir: 2,
    text: [
      "Kael: Has llegado hasta el borde del Cráter Cero, Ari.",
      "Mi visor ORÁCULO v4 marca cero por ciento de victoria... y aun así quiero ver qué ocurre cuando bajas."
    ]
  )
  mb.add_npc(
    "Auditor Valen", 22, 8, "pc2089_analista", dir: 2,
    text: [
      "Auditor Valen: Alto. Solo personal con Clave Cénit puede descender por las escaleras cuánticas.",
      "Si el protocolo no te detuvo en Neo-Mesagosa, lo haré yo aquí."
    ]
  )
  mb.add_npc(
    "Operador SYNAPSE Marco", 19, 32, "pc2089_operador", dir: 6,
    text: [
      "Operador: Perímetro norte de Neo-Mesagosa bajo estado de alerta Protocolo Cero.",
      "Las lecturas de energía cuántica están rompiendo los puentes de cristal."
    ]
  )
  mb.add_npc(
    "Operadora Élite SYNAPSE", 24, 32, "pc2089_operador", dir: 4,
    text: [
      "Operadora: La Directora Elena aguarda abajo, frente al Ojo de ORÁCULO.",
      "Nadie sin un equipo de nivel campeonato sobrevive a este abismo."
    ]
  )
  mb.add_npc(
    "Analista de Búnker", 11, 28, "pc2089_analista", dir: 2,
    text: [
      "Analista: El búnker cuántico sufrió una descarga directa del Núcleo hace tres horas.",
      "El cristal salvaje de esta zona muta los patrones de combate locales."
    ]
  )
  mb.add_npc(
    "Analista de Telemetría", 28, 16, "pc2089_analista", dir: 4,
    text: [
      "Analista: Los tres puentes de cristal sostienen la red de fibra óptica sobre la grieta.",
      "Más allá de las escaleras norte solo queda el vacío digital."
    ]
  )
  mb.add_npc(
    "Dron Centinela Oeste", 10, 10, "pc2089_dron", dir: 2, move_type: 1, step_anime: true,
    text: [
      "DRON-09: [ALERTA CRÁTER] Anomalía analógica detectada en cuadrante oeste.",
      "Sincronizando coordenadas con el Núcleo de ORÁCULO..."
    ]
  )
  mb.add_npc(
    "Dron Centinela Este", 34, 10, "pc2089_dron", dir: 2, move_type: 1, step_anime: true,
    text: [
      "DRON-12: [ESCANEO ACTIVO] Nivel de entropía del sujeto: fuera de modelo.",
      "Transmitiendo alerta prioritaria a Estadio Cero."
    ]
  )

  path = mb.save!
  puts "Built Map126 (#{mb.map.width}x#{mb.map.height}, TS #{mb.map.tileset_id}, #{mb.map.events.size} events) -> #{path}"
  mb
end

# ==============================================================================
# MAP 127 — Cráter Cero — Núcleo de ORÁCULO (54x48, TS 35)
# ==============================================================================
def build_map127
  mb = MapBuilder.new(
    id: 127,
    name: "Cráter Cero — Núcleo de ORÁCULO",
    width: 54,
    height: 48,
    tileset_id: 35,
    bgm: "Ingido Plateau"
  )
  h = SafeZoneHelper.new(mb)

  # --- Layer 0: Vast digital quantum abyss + 5 floating obsidian islands ---
  mb.fill_tiled("ground_void", 0, 0, 54, 48, z: 0)

  # Island 1: South Arrival Platform (x=19..34, y=40..47)
  mb.fill_tiled("ground_obsidian", 19, 40, 16, 8, z: 0)
  mb.place("plaza_circuit", 25, 42, z: 0)

  # Island 2: Central-South Coliseum Island for Estadio Cero (x=15..38, y=21..35)
  mb.fill_tiled("ground_obsidian", 15, 21, 24, 15, z: 0)
  mb.place("plaza_circuit", 25, 29, z: 0) # Grand Coliseum Forecourt

  # Island 3: West Quantum Bunker Island (x=1..10, y=17..37)
  mb.fill_tiled("ground_obsidian", 1, 17, 10, 21, z: 0)

  # Island 4: East Crystalline Anomaly Island (x=43..52, y=17..37)
  mb.fill_tiled("ground_obsidian", 43, 17, 10, 21, z: 0)
  mb.place("plaza_circuit", 46, 23, z: 0) # Axioma Shard Altar

  # Island 5: North Sanctum Island for Núcleo de ORÁCULO (x=13..40, y=2..16)
  mb.fill_tiled("ground_obsidian", 13, 2, 28, 15, z: 0)
  mb.place("plaza_circuit", 25, 9, z: 0) # Dais before the Eye of ORÁCULO

  # --- Layer 1: Monumental structures, bridges, stairs & monoliths (ZERO overlap!) ---
  # 1. Colossal Eye of ORÁCULO crowning North-Center (7x7 -> x=23..29, y=2..8, door_dx=3)
  h.stamp("nucleo_oraculo", 23, 2)

  # 2. Estadio Cero Quantum Coliseum at Center-South (8x6 -> x=23..30, y=22..27, door_dx=4)
  h.stamp("estadio_cero", 23, 22)

  # 3. Lateral Fractured Quantum Bunker on West Island (7x6 -> x=2..8, y=20..25, door_dx=2)
  h.stamp("bunker_cuantico", 2, 20)

  # Spectacular Glass Bridges (4x4) spanning the digital void between islands
  h.stamp("glass_bridge", 25, 36) # South Arrival <-> Coliseum Island
  h.stamp("glass_bridge", 11, 27) # West Bunker Island <-> Coliseum Island
  h.stamp("glass_bridge", 39, 27) # Coliseum Island <-> East Anomaly Island
  h.stamp("glass_bridge", 17, 17) # Coliseum Island <-> North Sanctum (West span)
  h.stamp("glass_bridge", 33, 17) # Coliseum Island <-> North Sanctum (East span)

  # Ceremonial Quantum Stairs (3x4) ascending into the Eye of ORÁCULO dais
  h.stamp("quantum_stairs", 25, 13)

  # Chasm walls framing the Sanctum canyon terrace (embedded in Island 5 obsidian)
  h.stamp("chasm_tile", 13, 13)
  h.stamp("chasm_tile", 21, 13)
  h.stamp("chasm_tile", 29, 13)
  h.stamp("chasm_tile", 38, 13)

  # Crystalline tall_grass reserves (3x3)
  # West Island southern encounter reserve
  h.stamp("tall_grass", 2, 31)
  h.stamp("tall_grass", 6, 31)
  h.stamp("tall_grass", 2, 34)
  h.stamp("tall_grass", 6, 34)
  # East Island southern encounter reserve
  h.stamp("tall_grass", 44, 31)
  h.stamp("tall_grass", 48, 31)
  h.stamp("tall_grass", 44, 34)
  h.stamp("tall_grass", 48, 34)
  # North Sanctum flanking crystal gardens
  h.stamp("tall_grass", 14, 5)
  h.stamp("tall_grass", 37, 5)

  # Crystal Obelisks (2x4) & Glitch Pylons (2x4) framing every landmark
  # Sanctum of ORÁCULO
  h.stamp("crystal_obelisk", 19, 3)
  h.stamp("crystal_obelisk", 32, 3)
  h.stamp("glitch_pylon",    19, 8)
  h.stamp("glitch_pylon",    32, 8)
  # Estadio Cero Coliseum
  h.stamp("crystal_obelisk", 19, 23)
  h.stamp("crystal_obelisk", 33, 23)
  h.stamp("glitch_pylon",    21, 30)
  h.stamp("glitch_pylon",    31, 30)
  # South Arrival Island
  h.stamp("crystal_obelisk", 21, 41)
  h.stamp("crystal_obelisk", 31, 41)
  # West & East Islands
  h.stamp("glitch_pylon",    9,  20)
  h.stamp("glitch_pylon",    44, 19)
  h.stamp("crystal_obelisk", 50, 19)

  # --- Transfers ---
  # South exit back to Map126 (x=25..28, y=47 -> Map126 x=21, y=2)
  (25..28).each do |x|
    mb.add_transfer("Regreso al Acceso", x, 47, 126, 21, 2, dir: 2)
  end

  # Estadio Cero double-door entrance -> Map128 Estadio Cero (Arena Final)
  # add_door computes door_x = 23 + 4 = 27, door_y = 22 + 6 - 1 = 27; also wire left half (26, 27)
  mb.add_door("Entrada Estadio Cero", "estadio_cero", 23, 22, 128, 13, 23, dir: 8)
  mb.add_transfer("Entrada Estadio Cero (Izq)", 26, 27, 128, 13, 23, dir: 8)

  # --- 13 Elite NPCs & Patrol Drones ---
  mb.add_npc(
    "Directora Elena Moreau", 26, 10, "pc2089_elena", dir: 2,
    text: [
      "Elena Moreau: Bienvenido al corazón del Cráter Cero, Ari. Ante ti arde el Ojo de ORÁCULO.",
      "Todo combate, todo error humano, toda pérdida... aquí fue reducido a certeza. Demuéstrame por qué debería romperse."
    ]
  )
  mb.add_npc(
    "Sora Kuroda", 24, 12, "pc2089_sora", dir: 8,
    text: [
      "Sora: Elena... el Combate 000 no era una excusa para encerrar a toda Paldea en una predicción.",
      "Ari, cuando estés listo, entra al Estadio Cero y cierra este protocolo para siempre."
    ]
  )
  mb.add_npc(
    "Kael Vance", 29, 29, "pc2089_kael", dir: 4,
    text: [
      "Kael: Las puertas del Estadio Cero están abiertas frente a nosotros.",
      "He desconectado mi implante predictivo. Esta vez lucharé —y te veré luchar— sin cifras en los ojos."
    ]
  )
  mb.add_npc(
    "Dr. Aurelio Quint", 29, 43, "pc2089_analista", dir: 4,
    text: [
      "Dr. Quint: Has descendido hasta el Núcleo de ORÁCULO. Los puentes de cristal conectan los tres sectores.",
      "Al centro-sur se alza el Estadio Cero; al norte, el portal colosal donde espera la Directora Elena."
    ]
  )
  mb.add_npc(
    "Guardia Élite ORÁCULO Alpha", 24, 28, "pc2089_operador", dir: 2,
    text: [
      "Operador Élite: Acceso al Estadio Cero autorizado para el sujeto anómalo Ari.",
      "Las gradas cuánticas están transmitiendo en directo a toda Paldea."
    ]
  )
  mb.add_npc(
    "Guardia Élite ORÁCULO Beta", 30, 28, "pc2089_operador", dir: 2,
    text: [
      "Operador Élite: Los generadores del coliseo operan al cien por cien sobre el vacío.",
      "Ningún retador había cruzado estas puertas desde hace veintiún años."
    ]
  )
  mb.add_npc(
    "Auditora Axioma Oeste", 4, 27, "pc2089_analista", dir: 2,
    text: [
      "Auditora: Este búnker lateral aloja las copias en frío del Registro Sombra.",
      "Las grietas cuánticas lo han partido en dos, pero los núcleos siguen activos."
    ]
  )
  mb.add_npc(
    "Ingeniero de Puentes", 8, 28, "pc2089_ingeniero", dir: 6,
    text: [
      "Ingeniero: Si la tensión de fase cae un dos por ciento, estos puentes de cristal se evaporan.",
      "Cruza con calma... y no mires al fondo del vacío."
    ]
  )
  mb.add_npc(
    "Auditor Axioma Este", 47, 25, "pc2089_analista", dir: 4,
    text: [
      "Auditor: El Altar del Nodo Axioma Este registra desviaciones sin precedentes.",
      "Tu presencia aquí está generando ruido estadístico en todo el servidor central."
    ]
  )
  mb.add_npc(
    "Enlace Ruido Blanco", 17, 33, "pc2089_hacker", dir: 8,
    text: [
      "Hacker: ¡Psst! Logramos inyectar señal pirata desde Enclave Raíz y Leudal Neón.",
      "Cuando empiece el combate en el Estadio Cero, toda Paldea podrá verlo sin censura."
    ]
  )
  mb.add_npc(
    "Dron Axioma Noroeste", 16, 11, "pc2089_dron", dir: 6, move_type: 1, step_anime: true,
    text: [
      "DRON-AX1: [NÚCLEO ORÁCULO] Probabilidad de ruptura de protocolo en aumento.",
      "Manteniendo perímetro de seguridad sobre terraza noroeste."
    ]
  )
  mb.add_npc(
    "Dron Axioma Noreste", 37, 11, "pc2089_dron", dir: 4, move_type: 1, step_anime: true,
    text: [
      "DRON-AX2: [TELEMETRÍA] Flujo de datos del Ojo de ORÁCULO estable al 98.4%."
    ]
  )
  mb.add_npc(
    "Dron Centinela Sur", 22, 45, "pc2089_dron", dir: 6, move_type: 1, step_anime: true,
    text: [
      "DRON-SUR: Plataforma de acceso sur verificada. Enlace con escaleras cuánticas operativo."
    ]
  )

  path = mb.save!
  puts "Built Map127 (#{mb.map.width}x#{mb.map.height}, TS #{mb.map.tileset_id}, #{mb.map.events.size} events) -> #{path}"
  mb
end

# ==============================================================================
# MAP 128 — Estadio Cero (Arena Final) (28x26, TS 36)
# ==============================================================================
def build_map128
  mb = MapBuilder.new(
    id: 128,
    name: "Estadio Cero (Arena Final)",
    width: 28,
    height: 26,
    tileset_id: 36,
    bgm: "Ingido Plateau"
  )

  # Standard interior room shell with wall_synapse + floor_cryo and south exit -> Map127 (27, 28)
  mb.build_room(
    wall_key: "wall_synapse",
    floor_key: "floor_cryo",
    exit_x: 13,
    exit_map: 127,
    exit_tx: 27,
    exit_ty: 28
  )

  # --- Layer 0 floor motifs: Grand 2x2 arena_pokecircuit (8x8) + ceremonial walkways ---
  # Command dais floor behind the arena (x=8..19, y=3..9)
  mb.fill_tiled("floor_synapse", 8, 3, 12, 7, z: 0)
  # Grand entrance runway from exit_mat up to the arena (x=12..15, y=18..23)
  mb.fill_tiled("floor_synapse", 12, 18, 4, 6, z: 0)

  # Colossal centered 2x2 arena_pokecircuit (8x8 tiles: x=10..17, y=10..17)
  mb.place("arena_pokecircuit", 10, 10, z: 0)
  mb.place("arena_pokecircuit", 14, 10, z: 0)
  mb.place("arena_pokecircuit", 10, 14, z: 0)
  mb.place("arena_pokecircuit", 14, 14, z: 0)

  # --- Layer 1: Sync room shell borders & stamp props with ZERO overlap ---
  h = SafeZoneHelper.new(mb)
  h.sync_existing_z1!

  # 4 Holo Obelisks (2x3) anchoring the 4 corners of the final arena
  h.stamp("holo_obelisk", 7,  8)  # North-West corner
  h.stamp("holo_obelisk", 19, 8)  # North-East corner
  h.stamp("holo_obelisk", 7,  17) # South-West corner
  h.stamp("holo_obelisk", 19, 17) # South-East corner

  # North ORÁCULO Telemetry Dais: central holo_table (4x3) flanked by server_racks (2x3)
  h.stamp("holo_table",   12, 3) # Central Final Telemetry Table (x=12..15, y=3..5)
  h.stamp("server_rack",  4,  3)
  h.stamp("server_rack",  7,  3)
  h.stamp("server_rack",  9,  3)
  h.stamp("server_rack",  17, 3)
  h.stamp("server_rack",  19, 3)
  h.stamp("server_rack",  22, 3)
  h.stamp("monolith_int", 2,  3)
  h.stamp("monolith_int", 25, 3)

  # South-West & South-East Auxiliary Telemetry holo_tables (4x3)
  h.stamp("holo_table", 2,  21) # West Broadcast Telemetry (x=2..5, y=21..23)
  h.stamp("holo_table", 22, 21) # East Broadcast Telemetry (x=22..25, y=21..23)

  # Entrance runway relay monoliths (1x2)
  h.stamp("monolith_int", 10, 22)
  h.stamp("monolith_int", 17, 22)

  # Elite Spectator Gallery Benches (bench_int 2x1) along West & East sidelines
  [10, 13, 16, 19].each do |by|
    h.stamp("bench_int", 2,  by)
    h.stamp("bench_int", 24, by)
  end

  # --- Final Climax Cast & Elite Audience (15 NPCs & Drones) ---
  mb.add_npc(
    "Directora Elena Moreau", 14, 8, "pc2089_elena", dir: 2,
    text: [
      "Elena Moreau: Esta es la Arena Final del Estadio Cero. Toda Paldea observa.",
      "Si logras superar el cálculo perfecto de Protocolo Cero aquí, el futuro volverá a ser incierto... y libre."
    ]
  )
  mb.add_npc(
    "Sora Kuroda", 10, 19, "pc2089_sora", dir: 8,
    text: [
      "Sora: Hace veintiún años esta arena se apagó con el Combate 000.",
      "Hoy la vuelves a encender tú, Ari. Demuestra que un vínculo real vale más que cualquier algoritmo."
    ]
  )
  mb.add_npc(
    "Kael Vance", 17, 19, "pc2089_kael", dir: 8,
    text: [
      "Kael: Ni una sola línea de código predijo que llegarías hasta el centro de esta cancha.",
      "¡Vamos, Ari! ¡Acaba con la Fase Axioma!"
    ]
  )
  mb.add_npc(
    "Árbitro Oficial SYNAPSE", 9, 13, "pc2089_operador", dir: 6,
    text: [
      "Árbitro: Combate de Clasificación Cero iniciado. Advertencia: telemetría predictiva desincronizada."
    ]
  )
  mb.add_npc(
    "Analista Jefe de Telemetría", 18, 13, "pc2089_analista", dir: 4,
    text: [
      "Analista Jefe: ¡Imposible! El índice de confianza de ORÁCULO acaba de caer del 98% al 51%."
    ]
  )
  mb.add_npc(
    "Operador de Plataforma Norte", 11, 6, "pc2089_operador", dir: 2,
    text: [
      "Operador: Los servidores centrales del Estadio Cero están registrando cada movimiento en tiempo real."
    ]
  )
  mb.add_npc(
    "Analista de Núcleo", 16, 6, "pc2089_analista", dir: 2,
    text: [
      "Analista: La mesa holográfica de telemetría proyecta señales entrantes desde Cabo Remache, Leudal y Pico Crio."
    ]
  )

  # West Elite Audience
  mb.add_npc(
    "Espectador Élite (Oeste 1)", 4, 11, "pc2089_ciudadano_a", dir: 6,
    text: ["Espectador: Nunca había visto las luces del Estadio Cero brillar así. ¡Es histórico!"]
  )
  mb.add_npc(
    "Corresponsal de Prensa (Oeste)", 4, 15, "pc2089_ciudadano_b", dir: 6,
    text: ["Prensa: ¡Estamos en vivo para toda Paldea! Un entrenador analógico desafía el corazón de SYNAPSE."]
  )
  mb.add_npc(
    "Espectador Élite (Oeste 2)", 4, 18, "pc2089_ciudadano_a", dir: 6,
    text: ["Espectador: Incluso la audiencia sintética está fallando... ¡los gritos reales están entrando por la red!"]
  )

  # East Elite Audience
  mb.add_npc(
    "Espectadora Élite (Este 1)", 23, 11, "pc2089_ciudadano_b", dir: 4,
    text: ["Espectadora: ¡Se siente la energía de los cuatro obeliscos holográficos hasta en las gradas!"]
  )
  mb.add_npc(
    "Espectador Élite (Este 2)", 23, 15, "pc2089_ciudadano_a", dir: 4,
    text: ["Espectador: Dicen que quien venza en esta arena decidirá el destino de ORÁCULO."]
  )
  mb.add_npc(
    "Corresponsal de Leudal (Este)", 23, 18, "pc2089_ciudadano_b", dir: 4,
    text: ["Prensa: ¡La señal de Leudal Neón y Fundición Cinder se acaba de sumar al directo!"]
  )

  # Broadcast Camera Drones
  mb.add_npc(
    "Dron Retransmisión NW", 6, 7, "pc2089_dron", dir: 2, step_anime: true,
    text: ["DRON-CAM1: Retransmisión panorámica del Estadio Cero activa en todos los canales de Paldea."]
  )
  mb.add_npc(
    "Dron Retransmisión NE", 21, 7, "pc2089_dron", dir: 2, step_anime: true,
    text: ["DRON-CAM2: Foco principal fijado sobre la cancha central de Protocolo Cero."]
  )

  path = mb.save!
  puts "Built Map128 (#{mb.map.width}x#{mb.map.height}, TS #{mb.map.tileset_id}, #{mb.map.events.size} events) -> #{path}"
  mb
end

if __FILE__ == $PROGRAM_NAME
  build_map126
  build_map127
  build_map128
  puts "All 3 Cráter Cero & Estadio Cero maps generated cleanly!"
end
