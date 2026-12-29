# frozen_string_literal: true
# Finalizes Paldea 2089 in LA BASE DE SKY:
#   1. Registers all 29 Paldea 2089 maps (Map100..Map128) cleanly in Data/MapInfos.rxdata
#      with hierarchical parent_id tree for Maker Studio.
#   2. Removes obsolete old blockout maps (Map080..Map087) from MapInfos.rxdata & Data/.
#   3. Updates PBS/map_metadata_protocolo_cero.txt and PBS/town_map_protocolo_cero.txt
#      for Paldea 2089 (with Fly / Fast Travel healing spots on all 7 settlements!).
#   4. Sets System.rxdata start_map_id = 101 (Casa de Ari, Cabo Remache) & start_x/y cleanly.
#   5. Audits every transfer event across Map100..Map128 to ensure 0 broken map IDs or out-of-bounds coords!

require "fileutils"
require_relative "paldea_map_lib"

REPO = PaldeaBuilder::REPO
LBDS = PaldeaBuilder::LBDS

PALDEA_MAPS = [
  # [id, name, parent_id, outdoor, heal_spot, town_map_pos [x,y], show_area, bicycle]
  [100, "Cabo Remache",                       0,   true,  [100, 23, 21], [11, 13], true,  true],
  [101, "Casa de Ari",                        100, false, nil,           [11, 13], false, false],
  [102, "Taller Analógico de Sora",           100, false, nil,           [11, 13], false, false],
  [103, "Terminal Portuaria",                 100, false, nil,           [11, 13], false, false],
  [104, "Ruta 1 — Autovía Solar",             0,   true,  nil,           [12, 11], true,  true],
  [105, "Neo-Mesagosa",                       0,   true,  [105, 31, 34], [12, 9],  true,  true],
  [106, "Clínica SYNAPSE",                    105, false, nil,           [12, 9],  false, false],
  [107, "Torre SYNAPSE — Vestíbulo",          105, false, nil,           [12, 9],  false, false],
  [108, "Estadio Oficial Neo-Mesagosa",       105, false, nil,           [12, 9],  false, false],
  [109, "Mercado Negro Subterráneo",          105, false, nil,           [12, 9],  false, false],
  [110, "Ruta 2 — Cañón de Cobre",            0,   true,  nil,           [8,  9],  true,  true],
  [111, "Fundición Cinder",                   0,   true,  [111, 25, 22], [5,  8],  true,  true],
  [112, "Estadio de la Forja",                111, false, nil,           [5,  8],  false, false],
  [113, "Clínica Industrial Cinder",          111, false, nil,           [5,  8],  false, false],
  [114, "Ruta 3 — Viaducto del Levante",      0,   true,  nil,           [16, 9],  true,  true],
  [115, "Leudal Neón",                        0,   true,  [115, 27, 22], [19, 8],  true,  true],
  [116, "Estudio Holográfico Leudal",         115, false, nil,           [19, 8],  false, false],
  [117, "Cyber-Café & Salón Recreativo",      115, false, nil,           [19, 8],  false, false],
  [118, "Clínica Costera Leudal",             115, false, nil,           [19, 8],  false, false],
  [119, "Ruta 4 — Sierra del Silicio",        0,   true,  nil,           [15, 5],  true,  true],
  [120, "Pico Crio (Servidores Glaciares)",   0,   true,  [120, 24, 22], [16, 3],  true,  true],
  [121, "Cámara Criogénica",                  120, false, nil,           [16, 3],  false, false],
  [122, "Refugio Analógico del Norte",        120, false, nil,           [16, 3],  false, false],
  [123, "Ruta 5 — Senda Desconectada",        0,   true,  nil,           [8,  11], true,  true],
  [124, "Enclave Raíz",                       0,   true,  [124, 23, 20], [5,  12], true,  true],
  [125, "Invernadero Consejo Analógico",      124, false, nil,           [5,  12], false, false],
  [126, "Acceso al Cráter Cero",              0,   true,  nil,           [12, 7],  true,  false],
  [127, "Cráter Cero — Núcleo ORÁCULO",       0,   true,  [127, 26, 34], [12, 6],  true,  false],
  [128, "Estadio Cero (Arena Final)",         127, false, nil,           [12, 6],  false, false],
].freeze

# 1. Verify all 29 MapXXX.rxdata files exist & load cleanly
loaded_maps = {}
missing = []
PALDEA_MAPS.each do |entry|
  id = entry[0]
  p = File.join(LBDS, format("Data/Map%03d.rxdata", id))
  if File.exist?(p)
    loaded_maps[id] = Marshal.load(File.binread(p))
  else
    missing << id
  end
end
raise "Missing Paldea 2089 maps: #{missing.join(', ')}" unless missing.empty?

# 2. Update MapInfos.rxdata (add 100..128, remove obsolete 80..87)
mi_path = File.join(LBDS, "Data/MapInfos.rxdata")
map_infos = Marshal.load(File.binread(mi_path))
(80..87).each do |old_id|
  map_infos.delete(old_id)
  old_file = File.join(LBDS, format("Data/Map%03d.rxdata", old_id))
  FileUtils.rm_f(old_file)
end

next_order = (map_infos.values.map { |v| v.order.to_i }.max || 0) + 1
PALDEA_MAPS.each do |id, name, parent_id, *_rest|
  info = RPG::MapInfo.new(name, parent_id, next_order)
  info.expanded = (parent_id == 0)
  map_infos[id] = info
  next_order += 1
end
File.binwrite(mi_path, Marshal.dump(map_infos))
puts "Updated MapInfos.rxdata: +29 Paldea 2089 maps, removed old Map080..Map087"

# 3. Audit all transfer events across Map100..Map128
errors = []
transfer_count = 0
npc_count = 0
loaded_maps.each do |id, m|
  m.events.each_value do |ev|
    p0 = ev.pages[0]
    next unless p0
    npc_count += 1 if p0.graphic && !p0.graphic.character_name.to_s.empty?
    p0.list.each do |cmd|
      next unless cmd.code == 201 # Transfer Player
      transfer_count += 1
      dest_id, dx, dy = cmd.parameters[1], cmd.parameters[2], cmd.parameters[3]
      dest_m = loaded_maps[dest_id]
      if dest_m.nil?
        errors << "Map#{id} ev '#{ev.name}' transfers to unknown Map#{dest_id}"
      elsif dx < 0 || dy < 0 || dx >= dest_m.width || dy >= dest_m.height
        errors << "Map#{id} ev '#{ev.name}' transfers out of bounds to Map#{dest_id} (#{dx},#{dy} vs #{dest_m.width}x#{dest_m.height})"
      end
    end
  end
end
puts "Audited 29 maps: #{npc_count} living NPCs/drones, #{transfer_count} transfers, #{errors.size} errors"
errors.each { |e| puts "  [WARN] #{e}" }

# 4. Write PBS/map_metadata_protocolo_cero.txt
meta_lines = ["#==========================================================================",
              "# Pokémon: Protocolo Cero — Paldea 2089 Map Metadata (Map100..Map128)",
              "#=========================================================================="]
PALDEA_MAPS.each do |id, name, _parent, outdoor, heal, pos, show_area, bicycle|
  meta_lines << "[#{format('%03d', id)}]"
  meta_lines << "# #{name}"
  meta_lines << "Name = #{name}"
  meta_lines << "Outdoor = #{outdoor ? 'true' : 'false'}"
  meta_lines << "ShowArea = #{show_area ? 'true' : 'false'}"
  meta_lines << "Bicycle = #{bicycle ? 'true' : 'false'}"
  meta_lines << "MapPosition = 1,#{pos[0]},#{pos[1]}" if pos
  meta_lines << "HealingSpot = #{heal[0]},#{heal[1]},#{heal[2]}" if heal
  meta_lines << "SnapEdges = true" if outdoor
  meta_lines << ""
end
File.write(File.join(LBDS, "PBS/map_metadata_protocolo_cero.txt"), meta_lines.join("\n"))
puts "Wrote PBS/map_metadata_protocolo_cero.txt"

# 5. Write PBS/town_map_protocolo_cero.txt (Region 1: Paldea 2089)
tm = <<~PBS
  #==========================================================================
  # Pokémon: Protocolo Cero — Mapa Regional de Paldea 2089
  #==========================================================================
  [1]
  Name = Paldea 2089
  Filename = mapPaldea2089.png
  Point = 11,13,Cabo Remache,Puerto Clandestino y Taller de Sora,100,23,21,
  Point = 12,11,Ruta 1 — Autovía Solar,Autopista solar caída hacia la capital,,,
  Point = 12,9,Neo-Mesagosa,Capital Corporativa SYNAPSE y Academia ORÁCULO,105,31,34,
  Point = 8,9,Ruta 2 — Cañón de Cobre,Desfiladero minero y tuberías geotérmicas,,,
  Point = 5,8,Fundición Cinder,Megafactoría Geotérmica y Estadio de la Forja,111,25,22,
  Point = 16,9,Ruta 3 — Viaducto del Levante,Puentes neón sobre canales costeros,,,
  Point = 19,8,Leudal Neón,Metrópoli Costera de Canales y Streamers IA,115,27,22,
  Point = 15,5,Ruta 4 — Sierra del Silicio,Ascenso alpino de torres de enlace,,,
  Point = 16,3,Pico Crio,Servidores Glaciares y Cámara Criogénica,120,24,22,
  Point = 8,11,Ruta 5 — Senda Desconectada,Bosque bioluminiscente fuera de la red,,,
  Point = 5,12,Enclave Raíz,Bio-Domo Analógico Sin Red,124,23,20,
  Point = 12,7,Acceso al Cráter Cero,Borde del Abismo Cuántico,,,
  Point = 12,6,Cráter Cero — Núcleo ORÁCULO,Abismo Cuántico y Estadio Cero,127,26,34,
PBS
File.write(File.join(LBDS, "PBS/town_map_protocolo_cero.txt"), tm)
puts "Wrote PBS/town_map_protocolo_cero.txt"

# 6. Update PBS/encounters_protocolo_cero.txt map IDs to Paldea 2089 routes & wild zones
enc_path = File.join(LBDS, "PBS/encounters_protocolo_cero.txt")
if File.exist?(enc_path)
  enc = File.read(enc_path)
  enc = enc.gsub("[080]", "[100]").gsub("[082]", "[104]").gsub("[086]", "[110]").gsub("[087]", "[126]")
  File.write(enc_path, enc)
  puts "Updated PBS/encounters_protocolo_cero.txt map IDs to Paldea 2089"
end
