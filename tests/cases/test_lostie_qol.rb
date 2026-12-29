# Pruebas unitarias de 007_LostieQOL.rb sobre EngineTest:
#   - Modo por defecto :STANDARD (compatibilidad total con tests existentes)
#   - Modos :STORY y :EXPERT (Confianza inicial ORÁCULO, Entropía y tope 98)
#   - Level Cap por Insignias [22, 35, 42, 48, 52, 56, 60, 65] y freno de EXP real
#   - Bloqueo de objetos curativos en Mochila en combates de entrenador
#   - Diario de Contratos / Misiones ProtocoloCero::QuestLog (start -> advance -> complete)

class TestLostieQOL < EngineTest
  include BattleTest

  def setup
    super
    ensure_qol_gamedata
  end

  def test_default_difficulty_is_standard_and_preserves_base_behavior
    assert_equal :STANDARD, ProtocoloCero::Difficulty.current
    assert_equal :STANDARD, $PokemonGlobal.protocolo_cero_difficulty
    assert ProtocoloCero::Difficulty.standard?
    refute ProtocoloCero::Difficulty.story?
    refute ProtocoloCero::Difficulty.expert?
    assert_nil ProtocoloCero::Difficulty.level_cap_for_badges
    refute ProtocoloCero::Difficulty.block_bag_healing?

    assert_equal 75, ProtocoloCero::Difficulty.adjust_initial_confidence(75)
    assert_equal 18, ProtocoloCero::Difficulty.scale_entropy_gain(18)

    battle = run_oracle_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:GROWL])],
      foe:    [mon(:SNORLAX, level: 60, moves: [:SPLASH])],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:GROWL] }, rounds: 1, seed: 42
    )
    tracker = battle.oracle_tracker
    assert_equal ProtocoloCero::STATUS_MOVE_ENTROPY, tracker.entropy
    assert_equal 75 - ProtocoloCero::STATUS_MOVE_CONFIDENCE_DROP, tracker.prediction_confidence
  end

  def test_story_mode_confidence_entropy_and_no_level_cap
    assert_equal :STORY, ProtocoloCero::Difficulty.set(:STORY)
    assert ProtocoloCero::Difficulty.story?
    refute ProtocoloCero::Difficulty.block_bag_healing?
    assert_nil ProtocoloCero::Difficulty.level_cap_for_badges(0)
    assert_nil ProtocoloCero::Difficulty.level_cap_for_badges(3)

    assert_equal 60, ProtocoloCero::Difficulty.adjust_initial_confidence(75)
    assert_equal 0, ProtocoloCero::Difficulty.adjust_initial_confidence(10)
    assert_equal 23, ProtocoloCero::Difficulty.scale_entropy_gain(18)
    assert_equal 25, ProtocoloCero::Difficulty.scale_entropy_gain(20)

    battle = run_oracle_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:GROWL])],
      foe:    [mon(:SNORLAX, level: 60, moves: [:SPLASH])],
      trainer_type: :ANALISTA_SYNAPSE, # base 75 -> 60 en :STORY
      moves: { 0 => [:GROWL] }, rounds: 1, seed: 42
    )
    tracker = battle.oracle_tracker
    assert_equal 23, tracker.entropy
    assert_equal 60 - ProtocoloCero::STATUS_MOVE_CONFIDENCE_DROP, tracker.prediction_confidence
  end

  def test_expert_mode_confidence_cap_98_and_entropy_scaling
    assert_equal :EXPERT, ProtocoloCero::Difficulty.set(:EXPERT)
    assert ProtocoloCero::Difficulty.expert?
    assert ProtocoloCero::Difficulty.block_bag_healing?

    assert_equal 85, ProtocoloCero::Difficulty.adjust_initial_confidence(75)
    assert_equal 98, ProtocoloCero::Difficulty.adjust_initial_confidence(90)
    assert_equal 98, ProtocoloCero::Difficulty.adjust_initial_confidence(100)
    assert_equal 15, ProtocoloCero::Difficulty.scale_entropy_gain(18)
    assert_equal 17, ProtocoloCero::Difficulty.scale_entropy_gain(20)

    # :DIRECTOR_SYNAPSE tiene base 90: +10 = 100 -> debe quedar topado en 98
    battle = run_oracle_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:GROWL])],
      foe:    [mon(:SNORLAX, level: 60, moves: [:SPLASH])],
      trainer_type: :DIRECTOR_SYNAPSE,
      moves: { 0 => [:GROWL] }, rounds: 1, seed: 42
    )
    tracker = battle.oracle_tracker
    assert_equal 15, tracker.entropy
    assert_equal 98 - ProtocoloCero::STATUS_MOVE_CONFIDENCE_DROP, tracker.prediction_confidence
  end

  def test_badge_level_cap_table_and_strict_exp_enforcement_in_battle
    $game_map ||= Struct.new(:map_id).new(0)
    expected_caps = [22, 35, 42, 48, 52, 56, 60, 65]
    assert_equal expected_caps, ProtocoloCero::Difficulty::BADGE_LEVEL_CAPS

    ProtocoloCero::Difficulty.set(:EXPERT)
    expected_caps.each_with_index do |cap, badges|
      assert_equal cap, ProtocoloCero::Difficulty.level_cap_for_badges(badges)
    end
    assert_nil ProtocoloCero::Difficulty.level_cap_for_badges(8)

    # Progresión dinámica con $player.receive_badge
    assert_equal 22, ProtocoloCero::Difficulty.level_cap_for_badges
    $player.receive_badge(0)
    assert_equal 35, ProtocoloCero::Difficulty.level_cap_for_badges
    $player.receive_badge(1)
    assert_equal 42, ProtocoloCero::Difficulty.level_cap_for_badges

    # Reiniciar insignias (0) para probar el freno real de EXP al tope 22 en combate
    $player.badges.fill(false)
    assert_equal 22, ProtocoloCero::Difficulty.level_cap_for_badges

    capped_mon = mon(:MEWTWO, level: 22, moves: [:PSYCHIC])
    exp_before = capped_mon.exp
    run_battle(
      player: [capped_mon],
      foe:    [mon(:SNORLAX, level: 45, moves: [:SPLASH])],
      moves:  { 0 => [:PSYCHIC] },
      rounds: nil, seed: 42, internal: true
    )
    assert_equal 22, capped_mon.level, "En :EXPERT no debe subir del Level Cap 22"
    assert_equal exp_before, capped_mon.exp, "En :EXPERT no debe ganar EXP una vez alcanzado el Level Cap"

    # Un Pokémon en nivel 21 sube hasta 22 y se frena exactamente en el tope 22
    near_cap_mon = mon(:MEWTWO, level: 21, moves: [:PSYCHIC])
    run_battle(
      player: [near_cap_mon],
      foe:    [mon(:BLISSEY, level: 60, hp: 1, moves: [:SPLASH])],
      moves:  { 0 => [:PSYCHIC] },
      rounds: nil, seed: 42, internal: true
    )
    assert_equal 22, near_cap_mon.level, "Debe detenerse exactamente al alcanzar el Level Cap 22"
    assert_equal near_cap_mon.growth_rate.minimum_exp_for_level(22), near_cap_mon.exp

    # En :STANDARD (por defecto, sin soft cap), el mismo Pokémon de nivel 22 gana EXP normalmente
    ProtocoloCero::Difficulty.set(:STANDARD)
    standard_mon = mon(:MEWTWO, level: 22, moves: [:PSYCHIC])
    std_exp_before = standard_mon.exp
    run_battle(
      player: [standard_mon],
      foe:    [mon(:BLISSEY, level: 60, hp: 1, moves: [:SPLASH])],
      moves:  { 0 => [:PSYCHIC] },
      rounds: nil, seed: 42, internal: true
    )
    assert_operator standard_mon.exp, :>, std_exp_before
    assert_operator standard_mon.level, :>, 22

    # Soft cap opcional en :STANDARD reduce EXP al 10%
    ProtocoloCero::Difficulty.soft_cap_enabled = true
    assert_equal 22, ProtocoloCero::Difficulty.level_cap_for_badges
    assert_equal 100, ProtocoloCero::Difficulty.cap_exp_gain(standard_mon, 1000)
  end

  def test_expert_blocks_healing_items_from_bag_in_trainer_battles
    p_mon = mon(:PIKACHU, level: 20, moves: [:TACKLE], hp: 10)
    foe   = mon(:SNORLAX, level: 40, moves: [:SPLASH])

    # :STANDARD permite curación en bolsa
    ProtocoloCero::Difficulty.set(:STANDARD)
    b_std = run_oracle_battle(
      player: [p_mon], foe: [foe],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:TACKLE] }, rounds: 1, seed: 42
    )
    assert b_std.pbCanUseItemOnPokemon?(:POTION, p_mon, battler(b_std, 0), b_std.scene, false)

    # :EXPERT bloquea :POTION / :FULLRESTORE pero mantiene utilizable :BATERIAESTATICA
    ProtocoloCero::Difficulty.set(:EXPERT)
    p_exp = mon(:PIKACHU, level: 20, moves: [:TACKLE], hp: 10)
    b_exp = run_oracle_battle(
      player: [p_exp], foe: [mon(:SNORLAX, level: 40, moves: [:SPLASH])],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:TACKLE] }, rounds: 1, seed: 42
    )
    refute b_exp.pbCanUseItemOnPokemon?(:POTION, p_exp, battler(b_exp, 0), b_exp.scene, true)
    refute b_exp.pbCanUseItemOnPokemon?(:FULLRESTORE, p_exp, battler(b_exp, 0), b_exp.scene, false)
    assert_message_matching(/Modo Experto/i, b_exp)
    assert ItemHandlers.triggerCanUseInBattle(
      :BATERIAESTATICA, p_exp, battler(b_exp, 0), nil, true, b_exp, b_exp.scene, false
    )

    # Flag independiente también funciona en :STANDARD para lockes personalizados
    ProtocoloCero::Difficulty.set(:STANDARD)
    ProtocoloCero::Difficulty.block_bag_healing = true
    refute b_std.pbCanUseItemOnPokemon?(:POTION, p_mon, battler(b_std, 0), b_std.scene, false)
  end

  def test_quest_log_lifecycle_and_global_persistence
    assert_empty ProtocoloCero::QuestLog.active_quests
    assert_empty ProtocoloCero::QuestLog.completed_quests

    q = ProtocoloCero::QuestLog.start(
      :copa_cortocircuito,
      "Copa Cortocircuito",
      "Torneo clandestino en la Arena El Relé del Subsuelo.",
      "Consigue al menos 2 Pokémon e inscríbete con Zeta.",
      category: :contract
    )
    assert_equal :copa_cortocircuito, q[:id]
    assert_equal :contract, q[:category]
    assert_equal :active, q[:status]
    assert ProtocoloCero::QuestLog.started?(:copa_cortocircuito)
    assert ProtocoloCero::QuestLog.active?(:copa_cortocircuito)
    refute ProtocoloCero::QuestLog.completed?(:copa_cortocircuito)
    assert_equal 1, ProtocoloCero::QuestLog.active_quests.length
    assert $PokemonGlobal.protocolo_cero_quests.equal?(ProtocoloCero::QuestLog.store)

    # Llamar start de nuevo sobre un ID existente no sobrescribe su progreso
    ProtocoloCero::QuestLog.start(:copa_cortocircuito, "Otro", "Otro", "Otro")
    assert_equal "Copa Cortocircuito", ProtocoloCero::QuestLog.get(:copa_cortocircuito)[:title]

    # Advance actualiza objetivo y registra historial
    ProtocoloCero::QuestLog.advance(:copa_cortocircuito, "Vence a Kira en la final.")
    assert_equal "Vence a Kira en la final.", ProtocoloCero::QuestLog.get(:copa_cortocircuito)[:objective]
    assert_equal 2, ProtocoloCero::QuestLog.get(:copa_cortocircuito)[:history].length

    # Segunda misión paralela
    ProtocoloCero::QuestLog.start(
      :acto1_nadia,
      "Insignia Nodo",
      "Desafía a Nadia Voss en Estadio Nodo-7.",
      "Obtén la Licencia Provisional."
    )
    assert_equal 2, ProtocoloCero::QuestLog.active_quests.length

    # Complete marca como completada y bloquea avances posteriores
    done = ProtocoloCero::QuestLog.complete(:copa_cortocircuito)
    assert_equal :completed, done[:status]
    refute ProtocoloCero::QuestLog.active?(:copa_cortocircuito)
    assert ProtocoloCero::QuestLog.completed?(:copa_cortocircuito)
    assert_equal [:acto1_nadia], ProtocoloCero::QuestLog.active_quests.map { |x| x[:id] }
    assert_equal [:copa_cortocircuito], ProtocoloCero::QuestLog.completed_quests.map { |x| x[:id] }
    assert_nil ProtocoloCero::QuestLog.advance(:copa_cortocircuito, "Paso tardío")
  end

  def test_maker_studio_prompt_and_quest_menu_with_safe_pbmessage
    messages_seen = []
    stub_responses = [2, 0, 0, 1] # choose_difficulty -> 2 (:EXPERT) + ok; QuestLog -> 0 (ver detalle) + ok + 1 (cerrar)

    original_pb_message = Object.instance_method(:pbMessage)
    Object.send(:define_method, :pbMessage) do |msg, commands = nil, *_rest|
      messages_seen << msg
      commands ? (stub_responses.shift || 0) : 0
    end

    begin
      selected = ProtocoloCero::Difficulty.choose_difficulty_prompt
      assert_equal :EXPERT, selected
      assert_equal :EXPERT, ProtocoloCero::Difficulty.current

      ProtocoloCero::QuestLog.start(:encargo_sora, "Calibrar Visor", "Prueba en el Taller.", "Habla con Sora.")
      assert ProtocoloCero::QuestLog.show_menu
      assert messages_seen.any? { |m| m.include?("Modo Experto") }
      assert messages_seen.any? { |m| m.include?("Calibrar Visor") }
    ensure
      Object.send(:define_method, :pbMessage, original_pb_message)
    end
  end

  def test_infinite_pokevial_auto_granted_and_never_depletes
    assert_equal true, INFINITE_POKEVIAL
    assert_equal true, Settings::USE_HM_WITHOUT_LEARNING_THEM
    assert_equal true, Settings::CAN_FLY_FROM_TOWN_MAP

    injured = mon(:HOUNDOUR, level: 8, moves: [:EMBER], hp: 3)
    $player.party = [injured]

    assert ProtocoloCero::FastQOL.ensure_pokevial!
    assert player_has_pokevial?
    assert_operator vial_charges, :>=, 1

    original_pb_message = Object.instance_method(:pbMessage)
    original_pb_me_play = Object.instance_method(:pbMEPlay)
    Object.send(:define_method, :pbMessage) { |*_args| 0 }
    Object.send(:define_method, :pbMEPlay)  { |*_args| nil }
    begin
      charges_before = vial_charges
      heal_party_with_pokevial
      assert_equal injured.totalhp, injured.hp
      assert_equal charges_before, vial_charges
      assert $bag.has?(:VIAL)
      refute $bag.has?(:EMPTYVIAL)
    ensure
      Object.send(:define_method, :pbMessage, original_pb_message)
      Object.send(:define_method, :pbMEPlay, original_pb_me_play)
    end
  end

  def test_always_fly_works_with_zero_badges_and_without_fly_pokemon
    $player.badges = Array.new(8, false)
    $player.party = [mon(:HOUNDOUR, level: 5, moves: [:EMBER])]
    $game_switches[ProtocoloCero::FastQOL::LOCK_FLY_SWITCH] = false

    # Sin medallas ni Pokémon con :FLY debe permitir volar siempre
    assert pbCanFly?(nil, false)

    # Respetando SW 239 (SW_BLOQUEAR_VUELO) para escenas cerradas
    $game_switches[ProtocoloCero::FastQOL::LOCK_FLY_SWITCH] = true
    refute pbCanFly?(nil, false)
    $game_switches[ProtocoloCero::FastQOL::LOCK_FLY_SWITCH] = false
    assert pbCanFly?(nil, false)
  end

  def test_always_fly_executes_fast_travel_without_fly_pokemon
    $player.badges = Array.new(8, false)
    $player.party = [mon(:ZORUA, level: 6, moves: [:SCRATCH])]
    $game_temp.fly_destination = [80, 12, 10]
    messages = []

    original_pb_message = Object.instance_method(:pbMessage)
    original_pb_se_play = Object.instance_method(:pbSEPlay)
    original_pb_wait    = Object.instance_method(:pbWait)
    original_fade       = Object.instance_method(:pbFadeOutIn)
    Object.send(:define_method, :pbMessage)  { |msg, *_rest| messages << msg; 0 }
    Object.send(:define_method, :pbSEPlay)   { |*_args| nil }
    Object.send(:define_method, :pbWait)     { |*_args| nil }
    Object.send(:define_method, :pbFadeOutIn) { |&blk| blk.call if blk }
    begin
      assert pbFlyToNewLocation
      assert_equal 80, $game_temp.player_new_map_id
      assert_equal 12, $game_temp.player_new_x
      assert_equal 10, $game_temp.player_new_y
      assert_nil $game_temp.fly_destination
      assert messages.any? { |m| m.include?("Despliegue rápido") }
    ensure
      Object.send(:define_method, :pbMessage, original_pb_message)
      Object.send(:define_method, :pbSEPlay, original_pb_se_play)
      Object.send(:define_method, :pbWait, original_pb_wait)
      Object.send(:define_method, :pbFadeOutIn, original_fade)
    end
  end

  def test_pause_menu_registers_pokevial_and_fast_travel_shortcuts
    refute_nil MenuHandlers.get(:pause_menu, :protocolo_cero_pokevial)
    refute_nil MenuHandlers.get(:pause_menu, :protocolo_cero_fast_travel)
  end

  private

  def run_oracle_battle(player:, foe:, trainer_type: :ANALISTA_SYNAPSE, moves: {}, rounds: 1, seed: nil)
    srand(seed) if seed
    $player.party = player
    opponent = NPCTrainer.new("Rival", trainer_type)
    opponent.party = foe

    scene  = BattleTest::TestScene.new(moves: moves, max_rounds: rounds)
    battle = Battle.new(scene, player, foe, $player, opponent)
    battle.debug          = true
    battle.controlPlayer  = false
    battle.internalBattle = false

    catch(BattleTest::TURN_LIMIT) { battle.pbStartBattle }
    battle
  end

  def ensure_qol_gamedata
    ProtocoloCero::ORACLE_TRAINER_TYPES.each do |tt_id, profile|
      next if GameData::TrainerType.exists?(tt_id)
      GameData::TrainerType.register({
        id:          tt_id,
        real_name:   profile[:label],
        gender:      2,
        base_money:  60,
        skill_level: profile[:tier] >= 3 ? 100 : (profile[:tier] == 2 ? 75 : 50),
        flags:       ["Oracle"]
      })
    end
    unless GameData::Item.exists?(:BATERIAESTATICA)
      GameData::Item.register({
        id:               :BATERIAESTATICA,
        real_name:        "Batería Estática",
        real_name_plural: "Baterías Estáticas",
        pocket:           7,
        price:            1500,
        battle_use:       5,
        consumable:       true
      })
    end
  end
end
