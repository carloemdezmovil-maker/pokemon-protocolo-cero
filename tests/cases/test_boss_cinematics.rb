# Pruebas de 008_BossCinematics.rb y 009_LinkCableAndDescarte.rb sobre EngineTest + BattleHelper:
#   - Diálogos mid-battle reactivos de Nadia y Kael (máximo 1 vez por hito)
#   - Apagón de Campo Eléctrico en Nadia al entrar en DESFASE
#   - Aspersores de emergencia apagando :Sun / :HarshSun en Mateo al entrar en DESFASE
#   - Sobrecarga del chip pirata de Bruno (y SW 232 ON): pirate_chip_fried? == true y sin recuperación de Alta Confianza
#   - Wrapper seguro with_partner para combates dobles con aliado
#   - Cable Enlace Analógico (:CABLEENLACE): GURDURR -> CONKELDURR, HAUNTER -> GENGAR, PIKACHU -> nil
#   - Pokémon salvajes «Descartados»: habilidad oculta, >= 2 IVs a 31, Marshal seguro y hook condicional

class TestBossCinematics < EngineTest
  include BattleTest

  def setup
    super
    @orig_game_map = $game_map
    ensure_boss_gamedata
    if defined?($game_switches) && $game_switches
      $game_switches[ProtocoloCero::BossCinematics::PIRATE_CHIP_SWITCH] = false
      $game_switches[ProtocoloCero::Descarte::FORCE_DESCARTE_SWITCH]    = false
    end
  end

  def teardown
    if defined?($game_switches) && $game_switches
      $game_switches[ProtocoloCero::BossCinematics::PIRATE_CHIP_SWITCH] = false
      $game_switches[ProtocoloCero::Descarte::FORCE_DESCARTE_SWITCH]    = false
    end
    $game_map = @orig_game_map
    $PokemonGlobal.partner = nil if defined?($PokemonGlobal) && $PokemonGlobal
    super
  end

  #-----------------------------------------------------------------------------
  # 1. Diálogos mid-battle reactivos de Nadia y Kael (máx. 1 vez por hito)
  #-----------------------------------------------------------------------------

  def test_nadia_mid_battle_dialogues_fire_at_most_once_per_milestone
    nadia_script = ProtocoloCero::BossCinematics::BOSS_SCRIPTS[[:LIDER_ORACULO, "Nadia"]]
    refute_nil nadia_script

    battle = run_boss_battle(
      player: [mon(:MEWTWO, level: 80, moves: [:PSYCHIC, :GROWL])],
      foe:    [
        mon(:VOLTORB, level: 5, hp: 1, moves: [:SPLASH]),
        mon(:MAGNETON, level: 60, moves: [:SPLASH])
      ],
      trainer_type: :LIDER_ORACULO,
      trainer_name: "Nadia",
      moves:  { 0 => [:PSYCHIC, :GROWL] },
      rounds: 2,
      seed:   42
    )

    tracker = battle.oracle_tracker
    assert battle.oracle_active?

    # :battle_start y :last_pokemon ya debieron dispararse al vencer al Voltorb y quedar solo Magneton
    assert_equal 1, count_exact_messages(battle, nadia_script[:battle_start]),
                 ":battle_start de Nadia debe mostrarse exactamente 1 vez"
    assert_equal 1, count_exact_messages(battle, nadia_script[:last_pokemon]),
                 ":last_pokemon de Nadia debe mostrarse exactamente 1 vez"

    # Bajar confianza por debajo de 40% (sin entrar aún en DESFASE: p.ej. 35%)
    tracker.modify_state(confidence_delta: -(tracker.prediction_confidence - 35), reason: :test_low_conf)
    assert_equal 1, count_exact_messages(battle, nadia_script[:low_confidence]),
                 ":low_confidence de Nadia debe dispararse al bajar de 40%"

    # Otra bajada por debajo de 40% (30%) NO debe repetir :low_confidence
    tracker.modify_state(confidence_delta: -5, reason: :test_low_conf_again)
    assert_equal 1, count_exact_messages(battle, nadia_script[:low_confidence]),
                 ":low_confidence no debe repetirse una segunda vez"

    # Disparar DESFASE -> :desync_start dispara 1 vez
    tracker.trigger_desync!
    assert_equal 1, count_exact_messages(battle, nadia_script[:desync_start]),
                 ":desync_start de Nadia debe dispararse al entrar en DESFASE"

    # Un segundo DESFASE y llamadas repetidas a trigger NO duplican ningún hito
    tracker.trigger_desync!
    ProtocoloCero::BossCinematics.trigger(battle, :battle_start)
    ProtocoloCero::BossCinematics.trigger(battle, :last_pokemon)
    assert_equal 1, count_exact_messages(battle, nadia_script[:battle_start])
    assert_equal 1, count_exact_messages(battle, nadia_script[:low_confidence])
    assert_equal 1, count_exact_messages(battle, nadia_script[:desync_start])
    assert_equal 1, count_exact_messages(battle, nadia_script[:last_pokemon])
  end

  def test_kael_mid_battle_dialogues_and_boss_table_completeness
    # Verificar que los 5 jefes clave están declarados en BOSS_SCRIPTS
    expected_bosses = [
      [:RIVAL_ORACULO, "Kael"],
      [:CORREDOR_ANALOGICO, "Bruno"],
      [:LIDER_ORACULO, "Nadia"],
      [:LIDER_ORACULO, "Mateo"],
      [:DIRECTOR_SYNAPSE, "Elena"]
    ]
    expected_bosses.each do |key|
      script = ProtocoloCero::BossCinematics::BOSS_SCRIPTS[key]
      refute_nil script, "Falta entrada en BOSS_SCRIPTS para #{key.inspect}"
      %i[battle_start low_confidence desync_start last_pokemon].each do |milestone|
        refute_empty script[milestone].to_s, "Falta hito #{milestone} para #{key.inspect}"
      end
    end

    kael_script = ProtocoloCero::BossCinematics::BOSS_SCRIPTS[[:RIVAL_ORACULO, "Kael"]]
    battle = run_boss_battle(
      player: [mon(:MEWTWO, level: 80, moves: [:PSYCHIC, :GROWL])],
      foe:    [
        mon(:PORYGON, level: 5, hp: 1, moves: [:SPLASH]),
        mon(:RIOLU, level: 60, moves: [:SPLASH])
      ],
      trainer_type: :RIVAL_ORACULO,
      trainer_name: "Kael",
      moves:  { 0 => [:PSYCHIC] },
      rounds: 1,
      seed:   42
    )

    tracker = battle.oracle_tracker
    assert_equal 1, count_exact_messages(battle, kael_script[:battle_start])
    assert_equal 1, count_exact_messages(battle, kael_script[:last_pokemon])

    # Bajar confianza a 36% (< 40%) -> :low_confidence 1 sola vez
    tracker.modify_state(confidence_delta: -(tracker.prediction_confidence - 36), reason: :test_kael_low)
    tracker.modify_state(confidence_delta: -4, reason: :test_kael_low_2)
    assert_equal 1, count_exact_messages(battle, kael_script[:low_confidence])

    # Entrar en DESFASE 2 veces -> :desync_start solo 1 vez
    tracker.modify_state(entropy_delta: 100, reason: :test_kael_desync)
    tracker.trigger_desync!
    assert_equal 1, count_exact_messages(battle, kael_script[:desync_start])
  end

  #-----------------------------------------------------------------------------
  # 2. Nadia Voss (Apagón de Nodo): DESFASE apaga Campo Eléctrico
  #-----------------------------------------------------------------------------

  def test_nadia_desync_shuts_down_electric_terrain
    battle = run_boss_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:GROWL])],
      foe:    [mon(:MAGNETON, level: 50, moves: [:SPLASH])],
      trainer_type: :LIDER_ORACULO,
      trainer_name: "Nadia",
      moves:  { 0 => [:GROWL] },
      rounds: 1,
      seed:   42,
      before_start: proc { |b|
        b.field.terrain         = :Electric
        b.field.terrainDuration = 5
      }
    )

    assert_equal :Electric, battle.field.terrain, "El Campo Eléctrico debe estar activo antes de DESFASE"
    battle.oracle_tracker.modify_state(entropy_delta: 100, reason: :test_blackout)

    assert battle.oracle_tracker.desynced?
    assert_equal :None, battle.field.terrain, "DESFASE contra Nadia debe apagar el Campo Eléctrico"
    assert_equal 0, battle.field.terrainDuration
    assert_message_matching(
      /\[NODO-7\] Sobrecarga en los racks: el Campo Eléctrico se ha apagado\./,
      battle
    )
  end

  #-----------------------------------------------------------------------------
  # 3. Mateo Cinder (Aspersores): DESFASE neutraliza :Sun y :HarshSun
  #-----------------------------------------------------------------------------

  def test_mateo_desync_sprinklers_clear_sun_and_harsh_sun
    battle_sun = run_boss_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:GROWL])],
      foe:    [mon(:ARCANINE, level: 50, moves: [:SPLASH])],
      trainer_type: :LIDER_ORACULO,
      trainer_name: "Mateo",
      moves:  { 0 => [:GROWL] },
      rounds: 1,
      seed:   42,
      before_start: proc { |b|
        b.field.weather         = :Sun
        b.field.weatherDuration = 5
      }
    )

    assert_equal :Sun, battle_sun.field.weather
    battle_sun.oracle_tracker.modify_state(entropy_delta: 100, reason: :test_sprinklers)

    assert battle_sun.oracle_tracker.desynced?
    assert_equal :None, battle_sun.field.weather, "DESFASE contra Mateo debe apagar el Sol"
    assert_equal 0, battle_sun.field.weatherDuration
    assert_message_matching(
      /\[FUNDICIÓN\] Aspersores de emergencia activados: el calor extremo cede\./,
      battle_sun
    )

    # También debe neutralizar :HarshSun
    battle_harsh = run_boss_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:GROWL])],
      foe:    [mon(:TORKOAL, level: 50, moves: [:SPLASH])],
      trainer_type: :LIDER_ORACULO,
      trainer_name: "Mateo",
      moves:  { 0 => [:GROWL] },
      rounds: 1,
      seed:   42,
      before_start: proc { |b|
        b.field.weather         = :HarshSun
        b.field.weatherDuration = -1
      }
    )

    battle_harsh.oracle_tracker.trigger_desync!
    assert_equal :None, battle_harsh.field.weather
    assert_equal 0, battle_harsh.field.weatherDuration
  end

  #-----------------------------------------------------------------------------
  # 4. Bruno "Mandíbula" y SW 232: sobrecarga del chip pirata en DESFASE
  #-----------------------------------------------------------------------------

  def test_bruno_pirate_chip_switch_fries_on_desync_and_never_recovers_high_confidence
    $game_switches[ProtocoloCero::BossCinematics::PIRATE_CHIP_SWITCH] = true

    battle = run_boss_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:TACKLE])],
      foe:    [mon(:MIGHTYENA, level: 50, moves: [:SPLASH])],
      trainer_type: :CORREDOR_ANALOGICO,
      trainer_name: "Bruno",
      moves:  { 0 => [:TACKLE] },
      rounds: 1,
      seed:   42
    )

    tracker = battle.oracle_tracker
    assert battle.oracle_active?, "SW 232 / Bruno debe activar ORÁCULO con el chip pirata"
    refute tracker.pirate_chip_fried?, "El chip pirata no debe estar frito antes de DESFASE"

    # Disparar DESFASE -> fríe el chip pirata
    tracker.modify_state(entropy_delta: 100, reason: :test_fry_chip)
    assert tracker.pirate_chip_fried?, "Al entrar en DESFASE pirate_chip_fried? debe ser true"
    assert_equal 0, tracker.prediction_confidence, "Confianza debe fijarse en 0 al freírse el chip"
    refute tracker.high_confidence?
    assert_message_matching(/\[CHIP PIRATA\]/i, battle)

    # Simular paso de los turnos de DESFASE: NO debe recuperar confianza a 55 ni Alta Confianza
    3.times { tracker.on_end_of_round }
    refute tracker.desynced?
    assert tracker.pirate_chip_fried?
    assert_equal 0, tracker.prediction_confidence, "Tras el DESFASE no debe recuperar confianza"
    refute tracker.high_confidence?

    # Incluso intentando subir confianza (ej. repitiendo ataques), jamás recupera Alta Confianza
    tracker.modify_state(confidence_delta: 80, reason: :predictable_repeat)
    assert_equal 0, tracker.prediction_confidence
    refute tracker.high_confidence?
  end

  def test_generic_trainer_with_switch_232_also_fries_pirate_chip_on_desync
    $game_switches[ProtocoloCero::BossCinematics::PIRATE_CHIP_SWITCH] = true

    battle = run_boss_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:TACKLE])],
      foe:    [mon(:SNORLAX, level: 50, moves: [:SPLASH])],
      trainer_type: :BUGCATCHER,
      trainer_name: "Maton",
      moves:  { 0 => [:TACKLE] },
      rounds: 1,
      seed:   42
    )

    tracker = battle.oracle_tracker
    assert battle.oracle_active?, "SW 232 debe activar el modo chip pirata incluso en un entrenador genérico"
    tracker.trigger_desync!
    assert tracker.pirate_chip_fried?
    assert_equal 0, tracker.prediction_confidence
    refute tracker.high_confidence?
    assert_message_matching(/\[CHIP PIRATA\]/i, battle)
  end

  #-----------------------------------------------------------------------------
  # 5. Combates dobles con aliado: with_partner
  #-----------------------------------------------------------------------------

  def test_with_partner_registers_and_deregisters_cleanly_even_on_error
    assert_nil $PokemonGlobal.partner

    seen_partner = nil
    result = ProtocoloCero::BossCinematics.with_partner(:VETERANO_LIGA, "Sora", 0) do
      seen_partner = $PokemonGlobal.partner
      :ok
    end

    assert_equal :ok, result
    refute_nil seen_partner, "Durante el bloque debe existir $PokemonGlobal.partner"
    assert_equal :VETERANO_LIGA, seen_partner[0]
    assert_equal "Sora", seen_partner[1]
    assert_nil $PokemonGlobal.partner, "Tras salir del bloque debe desregistrarse el aliado"

    # También limpia en ensure si ocurre una excepción dentro del bloque
    raised = false
    begin
      ProtocoloCero::BossCinematics.with_partner(:RIVAL_ORACULO, "Kael", 0) do
        refute_nil $PokemonGlobal.partner
        raise RuntimeError, "fallo simulado"
      end
    rescue RuntimeError
      raised = true
    end
    assert raised
    assert_nil $PokemonGlobal.partner, "with_partner debe limpiar el aliado incluso tras una excepción"
  end

  #-----------------------------------------------------------------------------
  # 6. Cable Enlace Analógico (:CABLEENLACE)
  #-----------------------------------------------------------------------------

  def test_link_cable_trade_evolution_species_and_evolve_headless
    gurdurr = mon(:GURDURR, level: 25, moves: [:LOWKICK])
    assert_equal :CONKELDURR, ProtocoloCero::LinkCable.trade_evolution_species(gurdurr)
    assert_equal :CONKELDURR, gurdurr.check_evolution_on_use_item(:CABLEENLACE)
    assert ItemHandlers.triggerUsableOnPokemon(:CABLEENLACE, gurdurr)

    evolved_gurdurr = ProtocoloCero::LinkCable.evolve!(gurdurr)
    assert_equal :CONKELDURR, evolved_gurdurr
    assert_equal :CONKELDURR, gurdurr.species

    haunter = mon(:HAUNTER, level: 28, moves: [:SHADOWBALL])
    assert_equal :GENGAR, ProtocoloCero::LinkCable.trade_evolution_species(haunter)
    assert_equal :GENGAR, haunter.check_evolution_on_use_item(:CABLEENLACE)
    evolved_haunter = ProtocoloCero::LinkCable.evolve!(haunter)
    assert_equal :GENGAR, evolved_haunter
    assert_equal :GENGAR, haunter.species

    # Especie sin evolución por intercambio devuelve nil y no evoluciona
    pikachu = mon(:PIKACHU, level: 20, moves: [:THUNDERSHOCK])
    assert_nil ProtocoloCero::LinkCable.trade_evolution_species(pikachu)
    assert_nil pikachu.check_evolution_on_use_item(:CABLEENLACE)
    assert_nil ProtocoloCero::LinkCable.evolve!(pikachu)
    assert_equal :PIKACHU, pikachu.species
    refute ItemHandlers.triggerUsableOnPokemon(:CABLEENLACE, pikachu)

    # :TradeSpecies y :TradeItem funcionan en solitario sin segundo Pokémon
    karrablast = mon(:KARRABLAST, level: 20, moves: [:PECK])
    assert_equal :ESCAVALIER, ProtocoloCero::LinkCable.trade_evolution_species(karrablast)

    porygon = mon(:PORYGON, level: 20, moves: [:TACKLE])
    assert_equal :PORYGON2, ProtocoloCero::LinkCable.trade_evolution_species(porygon)

    # ItemHandlers::UseOnPokemon avisa y devuelve false cuando el Pokémon no evoluciona por enlace
    shown = []
    fake_scene = Struct.new(:shown) do
      def pbDisplay(msg)
        shown << msg
      end
    end.new(shown)
    used = ItemHandlers.triggerUseOnPokemon(:CABLEENLACE, 1, pikachu, fake_scene)
    refute used
    assert shown.any? { |m| m.include?("Cable Enlace") }
  end

  #-----------------------------------------------------------------------------
  # 7. Pokémon salvajes «Descartados» (ProtocoloCero::Descarte)
  #-----------------------------------------------------------------------------

  def test_descarte_apply_grants_hidden_ability_two_perfect_ivs_and_marshals_cleanly
    assert_equal [80, 82, 86, 87], ProtocoloCero::Descarte::DESCARTE_MAPS
    assert_equal 12, ProtocoloCero::Descarte::DESCARTE_CHANCE
    assert_equal 234, ProtocoloCero::Descarte::FORCE_DESCARTE_SWITCH

    # Usar una especie con Habilidad Oculta real (PIKACHU -> :LIGHTNINGROD) y todos los IVs a 0
    pkmn = mon(:PIKACHU, level: 10, ivs: 0)
    refute pkmn.hasHiddenAbility?
    assert_equal 0, count_perfect_ivs(pkmn)

    assert ProtocoloCero::Descarte.apply!(pkmn)
    assert_equal 2, pkmn.ability_index, "apply! debe asignar ability_index = 2 si hay Habilidad Oculta"
    assert pkmn.hasHiddenAbility?
    assert_operator count_perfect_ivs(pkmn), :>=, 2, "apply! debe garantizar al menos 2 IVs a 31"
    assert ProtocoloCero::Descarte.descarte?(pkmn)
    assert_equal 1, pkmn.markings[0]
    assert_includes pkmn.obtain_text.to_s, "Descarte"

    # Compatibilidad limpia con Marshal (guardado/carga de partida)
    restored = Marshal.load(Marshal.dump(pkmn))
    assert_equal pkmn.species, restored.species
    assert_equal 2, restored.ability_index
    assert_operator count_perfect_ivs(restored), :>=, 2
    assert ProtocoloCero::Descarte.descarte?(restored)
  end

  def test_descarte_wild_hook_only_triggers_on_descarte_maps_or_switch_234
    fake_map_class = Struct.new(:map_id, :metadata)

    # Fuera de DESCARTE_MAPS y con SW 234 OFF -> nunca altera salvajes
    $game_map = fake_map_class.new(1, nil)
    $game_switches[ProtocoloCero::Descarte::FORCE_DESCARTE_SWITCH] = false

    wild_normal = mon(:PIKACHU, level: 8, ivs: 0)
    EventHandlers.trigger(:on_wild_pokemon_created, wild_normal)
    refute ProtocoloCero::Descarte.descarte?(wild_normal),
           "Fuera de DESCARTE_MAPS y con SW 234 OFF no debe aplicar Descarte"
    assert_equal 0, count_perfect_ivs(wild_normal)

    # Con SW 234 ON -> siempre aplica Descarte aunque el mapa no esté en DESCARTE_MAPS
    $game_switches[ProtocoloCero::Descarte::FORCE_DESCARTE_SWITCH] = true
    wild_forced = mon(:PIKACHU, level: 8, ivs: 0)
    EventHandlers.trigger(:on_wild_pokemon_created, wild_forced)
    assert ProtocoloCero::Descarte.descarte?(wild_forced),
           "Con SW 234 ON el hook :on_wild_pokemon_created debe aplicar Descarte"
    assert_equal 2, wild_forced.ability_index
    assert_operator count_perfect_ivs(wild_forced), :>=, 2

    # En un mapa de DESCARTE_MAPS (ej. 80) con SW 234 OFF -> respeta DESCARTE_CHANCE (12%)
    $game_switches[ProtocoloCero::Descarte::FORCE_DESCARTE_SWITCH] = false
    $game_map = fake_map_class.new(80, nil)
    srand(12345)
    hits = 0
    200.times do
      p_wild = mon(:PIKACHU, level: 8, ivs: 0)
      EventHandlers.trigger(:on_wild_pokemon_created, p_wild)
      hits += 1 if ProtocoloCero::Descarte.descarte?(p_wild)
    end
    assert_operator hits, :>, 0, "En mapa 80 (DESCARTE_MAPS) deben aparecer Descartes"
    assert_operator hits, :<, 200, "En mapa 80 debe aplicarse probabilidad (~12%), no 100%"
  end

  private

  def run_boss_battle(player:, foe:, trainer_type:, trainer_name:, moves: {},
                      rounds: 1, seed: nil, before_start: nil)
    srand(seed) if seed
    $player.party = player
    opponent = NPCTrainer.new(trainer_name, trainer_type)
    opponent.party = foe

    scene  = BattleTest::TestScene.new(moves: moves, max_rounds: rounds)
    battle = Battle.new(scene, player, foe, $player, opponent)
    battle.debug          = true
    battle.controlPlayer  = false
    battle.internalBattle = false
    before_start.call(battle) if before_start

    catch(BattleTest::TURN_LIMIT) { battle.pbStartBattle }
    battle
  end

  def count_exact_messages(battle, text)
    battle.scene.messages.count { |m| m == text }
  end

  def count_perfect_ivs(pkmn)
    count = 0
    GameData::Stat.each_main do |stat|
      count += 1 if pkmn.iv[stat.id].to_i >= Pokemon::IV_STAT_LIMIT
    end
    count
  end

  def ensure_boss_gamedata
    ProtocoloCero::ORACLE_TRAINER_TYPES.each do |tt_id, profile|
      next if GameData::TrainerType.exists?(tt_id)
      GameData::TrainerType.register({
        id:          tt_id,
        real_name:   profile[:label],
        gender:      2,
        base_money:  60,
        skill_level: profile[:tier] >= 3 ? 100 : 75,
        flags:       ["Oracle"]
      })
    end

    unless GameData::TrainerType.exists?(:CORREDOR_ANALOGICO)
      GameData::TrainerType.register({
        id:          :CORREDOR_ANALOGICO,
        real_name:   "Corredor Analógico",
        gender:      0,
        base_money:  40,
        skill_level: 50
      })
    end

    unless GameData::TrainerType.exists?(:VETERANO_LIGA)
      GameData::TrainerType.register({
        id:          :VETERANO_LIGA,
        real_name:   "Veterano de Liga",
        gender:      1,
        base_money:  80,
        skill_level: 85
      })
    end

    unless GameData::Item.exists?(:CABLEENLACE)
      GameData::Item.register({
        id:               :CABLEENLACE,
        real_name:        "Cable Enlace Analógico",
        real_name_plural: "Cables Enlace Analógicos",
        pocket:           1,
        price:            3000,
        field_use:        1,
        consumable:       true
      })
    end
  end
end
