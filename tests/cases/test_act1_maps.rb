# Verifies the generated Act I maps (Map080.rxdata..Map087.rxdata), MapInfos,
# MapMetadata, and Region [2] Neo-Vértex TownMap Fly points.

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

class TestAct1Maps < EngineTest
  ACT1_MAP_IDS = (80..87).to_a.freeze

  def setup
    super
    @tilesets = load_data("Data/Tilesets.rxdata")
    @maps = ACT1_MAP_IDS.each_with_object({}) do |id, acc|
      path = format("Data/Map%03d.rxdata", id)
      assert File.exist?(path), "Falta #{path}"
      acc[id] = load_data(path)
    end
  end

  def test_act1_maps_have_valid_dimensions_tilesets_and_layers
    @maps.each do |id, map|
      assert_operator map.width, :>, 0, "Map#{id} width inválida"
      assert_operator map.height, :>, 0, "Map#{id} height inválida"
      ts = @tilesets[map.tileset_id]
      refute_nil ts, "Map#{id} usa tileset_id inválido #{map.tileset_id}"
      refute_empty map.events, "Map#{id} no tiene eventos"

      raw = map.data.instance_variable_get(:@raw)
      assert_equal map.width * map.height * 3, raw.length, "Map#{id} tamaño de Table inválido"

      passages = ts.passages.instance_variable_get(:@raw)
      ttags    = ts.terrain_tags.instance_variable_get(:@raw)

      walkable_count = 0
      solid_count = 0
      grass_count = 0
      water_count = 0

      (map.width * map.height).times do |i|
        tid = raw[i]
        next if tid.nil? || tid == 0
        p_val = passages[tid].to_i & 0x0F
        walkable_count += 1 if p_val == 0
        solid_count += 1 if p_val == 0x0F
        grass_count += 1 if ttags[tid].to_i == 2
        water_count += 1 if ttags[tid].to_i == 7
      end

      assert_operator walkable_count, :>, 20, "Map#{id} tiene muy pocos tiles transitables (#{walkable_count})"
      assert_operator solid_count, :>, 20, "Map#{id} tiene muy pocos bordes/muros sólidos (#{solid_count})"
      if [80, 84].include?(id)
        assert_operator grass_count, :>, 0, "Map#{id} necesita tiles de hierba (terrain_tag == 2)"
      end
      if id == 87
        assert_operator water_count, :>, 0, "Map087 necesita canales de agua (terrain_tag == 7)"
      end
    end
  end

  def test_all_transfer_warps_are_valid_walkable_and_connected
    warp_count = 0
    adjacency = Hash.new { |h, k| h[k] = [] }

    @maps.each do |src_id, map|
      map_warps = 0
      map.events.each_value do |ev|
        ev.pages.each do |page|
          page.list.each do |cmd|
            next unless cmd.code == 201 # Transfer Player
            mode, dest_id, dest_x, dest_y = cmd.parameters[0], cmd.parameters[1], cmd.parameters[2], cmd.parameters[3]
            assert_equal 0, mode, "Map#{src_id} EV #{ev.name}: Transfer debe ser directo (mode=0)"
            assert_includes ACT1_MAP_IDS, dest_id, "Map#{src_id} EV #{ev.name}: destino #{dest_id} fuera de 80..87"

            dest_map = @maps[dest_id]
            assert_operator dest_x, :>=, 0, "Map#{src_id} EV #{ev.name}: dest_x negativo"
            assert_operator dest_x, :<, dest_map.width, "Map#{src_id} EV #{ev.name}: dest_x fuera de rango"
            assert_operator dest_y, :>=, 0, "Map#{src_id} EV #{ev.name}: dest_y negativo"
            assert_operator dest_y, :<, dest_map.height, "Map#{src_id} EV #{ev.name}: dest_y fuera de rango"

            assert walkable_tile?(dest_map, dest_x, dest_y),
                   "Map#{src_id} EV #{ev.name} -> Map#{dest_id}(#{dest_x},#{dest_y}) no es transitable"

            blocking_ev = dest_map.events.values.find do |dev|
              dev.x == dest_x && dev.y == dest_y &&
                dev.pages.any? { |dp| dp.trigger == 1 || (!dp.through && !dp.graphic.character_name.empty?) }
            end
            assert_nil blocking_ev,
                       "Map#{src_id} EV #{ev.name} aterriza sobre evento '#{blocking_ev&.name}' en Map#{dest_id}(#{dest_x},#{dest_y})"

            adjacency[src_id] << dest_id unless adjacency[src_id].include?(dest_id)
            map_warps += 1
            warp_count += 1
          end
        end
      end
      assert_operator map_warps, :>=, 1, "Map#{src_id} debe tener al menos un warp de salida"
    end

    assert_operator warp_count, :>=, 14, "Se esperaban al menos 14 warps bidireccionales en el Acto I"

    # Verifica conectividad total desde Map080
    visited = {}
    queue = [80]
    while !queue.empty?
      cur = queue.shift
      next if visited[cur]
      visited[cur] = true
      adjacency[cur].each { |nxt| queue << nxt unless visited[nxt] }
    end
    assert_equal ACT1_MAP_IDS.sort, visited.keys.sort,
                 "Todos los mapas 80..87 deben ser alcanzables desde Map080"
  end

  def test_all_events_have_valid_positions_and_existing_character_sprites
    @maps.each do |id, map|
      map.events.each_value do |ev|
        assert_operator ev.x, :>=, 0
        assert_operator ev.x, :<, map.width
        assert_operator ev.y, :>=, 0
        assert_operator ev.y, :<, map.height
        assert walkable_tile?(map, ev.x, ev.y),
               "Map#{id} EV '#{ev.name}' en (#{ev.x},#{ev.y}) está colocado sobre tile no transitable"

        ev.pages.each do |pg|
          cname = pg.graphic.character_name.to_s
          next if cname.empty?
          sprite_path = File.join("Graphics", "Characters", "#{cname}.png")
          assert File.exist?(sprite_path),
                 "Map#{id} EV '#{ev.name}' referencia sprite inexistente: #{sprite_path}"
        end
      end
    end
  end

  def test_town_map_region_2_and_map_metadata_are_valid
    tm = GameData::TownMap.try_get(2)
    refute_nil tm, "Falta la región [2] Neo-Vértex en GameData::TownMap"
    assert_equal "Neo-Vértex", tm.real_name
    assert_equal "mapNeoVertex.png", tm.filename
    assert File.exist?(File.join("Graphics", "UI", "Town Map", tm.filename)),
           "Falta Graphics/UI/Town Map/#{tm.filename}"
    assert_operator tm.point.length, :>=, 17, "Se esperan al menos 17 puntos en TownMap [2]"

    fly_maps_seen = []
    tm.point.each do |pt|
      x, y, name, _poi, fly_map, fly_x, fly_y = pt
      assert_includes 0..29, x, "TownMap punto #{name}: x=#{x} fuera de 0..29"
      assert_includes 0..19, y, "TownMap punto #{name}: y=#{y} fuera de 0..19"
      next unless fly_map

      assert_includes ACT1_MAP_IDS, fly_map, "TownMap punto #{name}: Fly map #{fly_map} fuera de 80..87"
      dest_map = @maps[fly_map]
      assert_operator fly_x, :>=, 0
      assert_operator fly_x, :<, dest_map.width, "Fly point #{name} x=#{fly_x} fuera de Map#{fly_map}"
      assert_operator fly_y, :>=, 0
      assert_operator fly_y, :<, dest_map.height, "Fly point #{name} y=#{fly_y} fuera de Map#{fly_map}"
      assert walkable_tile?(dest_map, fly_x, fly_y),
             "Fly point #{name} -> Map#{fly_map}(#{fly_x},#{fly_y}) no es transitable"
      fly_maps_seen << fly_map
    end

    assert_equal ACT1_MAP_IDS, fly_maps_seen.uniq.sort,
                 "Todos los mapas 80..87 deben tener un Fly point en TownMap [2]"

    ACT1_MAP_IDS.each do |id|
      meta = GameData::MapMetadata.try_get(id)
      refute_nil meta, "Falta GameData::MapMetadata para Map#{id}"
      refute_nil meta.town_map_position, "Map#{id} sin MapPosition"
      assert_equal 2, meta.town_map_position[0], "Map#{id} debe apuntar a región [2] Neo-Vértex"
      if meta.teleport_destination
        hm_id, hx, hy = meta.teleport_destination
        assert_includes ACT1_MAP_IDS, hm_id
        assert walkable_tile?(@maps[hm_id], hx, hy),
               "HealingSpot de Map#{id} -> Map#{hm_id}(#{hx},#{hy}) no es transitable"
      end
    end
  end

  def test_map_infos_preserves_base_maps_and_adds_act1
    infos = load_data("Data/MapInfos.rxdata")
    assert_operator infos.size, :>=, 82, "MapInfos debe contener 74 base + 8 Acto I"

    # Mapas base clave intactos
    [1, 2, 3, 4, 7, 10, 22, 32, 55, 75].each do |base_id|
      refute_nil infos[base_id], "Se perdió el mapa base #{base_id} en MapInfos.rxdata"
      assert_operator infos[base_id].order, :<=, 74, "El orden del mapa base #{base_id} fue alterado"
    end

    ACT1_MAP_IDS.each_with_index do |id, idx|
      info = infos[id]
      refute_nil info, "Falta Map#{id} en MapInfos.rxdata"
      refute_empty info.name, "Map#{id} sin nombre en MapInfos.rxdata"
      assert_equal 75 + idx, info.order, "Orden esperado #{75 + idx} para Map#{id}"
    end
  end

  def test_event_scripts_reference_existing_trainers_and_items
    @maps.each do |id, map|
      map.events.each_value do |ev|
        ev.pages.each do |pg|
          script_blob = pg.list.select { |c| [355, 655, 111].include?(c.code) }
                          .map { |c| c.code == 111 ? (c.parameters[0] == 12 ? c.parameters[1].to_s : "") : c.parameters[0].to_s }
                          .join("\n")

          script_blob.scan(/TrainerBattle\.start\(\s*:([A-Z0-9_]+)\s*,\s*"([^"]+)"(?:\s*,\s*(\d+))?\s*\)/) do |ttype, tname, tver|
            ver = tver ? tver.to_i : 0
            assert GameData::Trainer.exists?(ttype.to_sym, tname, ver),
                   "Map#{id} EV '#{ev.name}' llama a entrenador inexistente: #{ttype},#{tname},#{ver}"
          end

          script_blob.scan(/(?:pbReceiveItem|pbItemBall)\(\s*:([A-Z0-9_]+)/) do |item_sym,|
            assert GameData::Item.exists?(item_sym.to_sym),
                   "Map#{id} EV '#{ev.name}' referencia objeto inexistente: :#{item_sym}"
          end

          script_blob.scan(/pbPokemonMart\(\s*\[([^\]]+)\]\s*\)/) do |list_str,|
            list_str.scan(/:([A-Z0-9_]+)/) do |item_sym,|
              assert GameData::Item.exists?(item_sym.to_sym),
                     "Map#{id} EV '#{ev.name}' vende objeto inexistente: :#{item_sym}"
            end
          end
        end
      end
    end
  end

  private

  def walkable_tile?(map, x, y)
    ts = @tilesets[map.tileset_id]
    passages = ts.passages.instance_variable_get(:@raw)
    raw = map.data.instance_variable_get(:@raw)
    w, h = map.width, map.height
    # Verifica las 3 capas como RPG Maker XP (de arriba abajo; el primer tile no-0 y prio==0 manda)
    priorities = ts.priorities.instance_variable_get(:@raw)
    [2, 1, 0].each do |z|
      tid = raw[z * w * h + y * w + x]
      next if tid.nil? || tid == 0
      p_val = passages[tid].to_i & 0x0F
      return false if p_val == 0x0F
      return true if priorities[tid].to_i == 0 && p_val == 0
    end
    false
  end
end
