# frozen_string_literal: true
require "json"

unless defined?(RPG::Tileset)
  module RPG
    class Tileset
      attr_accessor :id, :name, :tileset_name, :autotile_names, :passages, :priorities, :terrain_tags
    end
  end
end

class TestPaldea2089World < TestCase
  LBDS = File.expand_path("../../LA BASE DE SKY", __dir__)
  MANIFEST_PATH = File.expand_path("../../tools/paldea_pipeline/tileset_manifest.json", __dir__)

  def test_all_seven_custom_tilesets_exist_and_registered
    manifest = JSON.parse(File.read(MANIFEST_PATH))
    tilesets = Marshal.load(File.binread(File.join(LBDS, "Data/Tilesets.rxdata")))
    (30..36).each do |ts_id|
      ts = tilesets[ts_id]
      assert(!ts.nil?, "Tileset #{ts_id} missing from Tilesets.rxdata")
      png = File.join(LBDS, "Graphics/Tilesets", "#{ts.tileset_name}.png")
      assert(File.exist?(png), "Missing tileset image: #{png}")
      assert(manifest["tilesets"].key?(ts_id.to_s), "Missing manifest entry for TS #{ts_id}")
    end
  end

  def test_all_seventeen_custom_character_sprites_exist
    manifest = JSON.parse(File.read(MANIFEST_PATH))
    chars = manifest.fetch("characters")
    assert(chars.size >= 17, "Expected >=17 custom cyberpunk characters")
    chars.each do |name|
      png = File.join(LBDS, "Graphics/Characters", "#{name}.png")
      assert(File.exist?(png), "Missing character sprite: #{png}")
    end
  end

  def test_town_map_graphic_installed
    assert(File.exist?(File.join(LBDS, "Graphics/UI/Town Map/mapPaldea2089.png")), "Missing mapPaldea2089.png")
  end

  def test_all_29_paldea_maps_valid_with_living_npcs_and_valid_transfers
    map_infos = Marshal.load(File.binread(File.join(LBDS, "Data/MapInfos.rxdata")))
    loaded = {}
    (100..128).each do |id|
      assert(map_infos.key?(id), "Map#{id} missing from MapInfos.rxdata")
      p = File.join(LBDS, format("Data/Map%03d.rxdata", id))
      assert(File.exist?(p), "Missing #{p}")
      m = Marshal.load(File.binread(p))
      assert((30..39).include?(m.tileset_id), "Map#{id} should use bespoke Paldea 2089 tileset (30..39)")
      loaded[id] = m
    end

    (80..87).each do |old_id|
      assert(!map_infos.key?(old_id), "Obsolete Map#{old_id} still in MapInfos.rxdata")
    end

    total_npcs = 0
    total_transfers = 0
    loaded.each do |id, m|
      m.events.each_value do |ev|
        p0 = ev.pages[0]
        next unless p0
        if p0.graphic && !p0.graphic.character_name.to_s.empty?
          total_npcs += 1
          sp = File.join(LBDS, "Graphics/Characters", "#{p0.graphic.character_name}.png")
          assert(File.exist?(sp), "Map#{id} ev '#{ev.name}' references missing sprite #{sp}")
        end
        p0.list.each do |cmd|
          next unless cmd.code == 201
          total_transfers += 1
          dest_id, dx, dy = cmd.parameters[1], cmd.parameters[2], cmd.parameters[3]
          dest = loaded[dest_id]
          assert(!dest.nil?, "Map#{id} ev '#{ev.name}' transfers to unknown Map#{dest_id}")
          assert(dx >= 0 && dx < dest.width, "Map#{id} transfer x=#{dx} out of bounds for Map#{dest_id}")
          assert(dy >= 0 && dy < dest.height, "Map#{id} transfer y=#{dy} out of bounds for Map#{dest_id}")
        end
      end
    end

    assert(total_npcs >= 200, "Expected >=200 living NPCs/drones, got #{total_npcs}")
    assert(total_transfers >= 150, "Expected >=150 bidirectional transfers, got #{total_transfers}")
  end

  def test_cyberpunk_atmosphere_covers_all_29_maps
    assert(defined?(ProtocoloCero::Atmosphere), "ProtocoloCero::Atmosphere not loaded")
    (100..128).each do |id|
      biome = ProtocoloCero::Atmosphere.biome_for(id)
      assert(!biome.nil?, "Map#{id} missing atmosphere biome mapping")
    end
    assert_equal(:port_rain, ProtocoloCero::Atmosphere.biome_for(100))
    assert_equal(:metro_neon, ProtocoloCero::Atmosphere.biome_for(105))
    assert_equal(:forge_heat, ProtocoloCero::Atmosphere.biome_for(111))
    assert_equal(:canal_neon, ProtocoloCero::Atmosphere.biome_for(115))
    assert_equal(:cryo_snow, ProtocoloCero::Atmosphere.biome_for(120))
    assert_equal(:bio_sanctuary, ProtocoloCero::Atmosphere.biome_for(124))
    assert_equal(:crater_quantum, ProtocoloCero::Atmosphere.biome_for(127))
  end
end
