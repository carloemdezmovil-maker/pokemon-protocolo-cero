# Pruebas del plugin ProtocoloCero (sistema táctico ORÁCULO) en combates reales headless.
#
# Funciona tanto sobre PBS base (registrando temporalmente en memoria los datos
# de GameData faltantes) como sobre los PBS ya compilados de Protocolo Cero.

class TestProtocoloCero < BattleTestCase
  # Escena que permite guionizar cambios tácticos en turnos concretos además de movimientos.
  class TacticalTestScene < BattleTest::TestScene
    def initialize(moves: {}, switches: {}, max_rounds: nil, confirm: false)
      super(moves: moves, max_rounds: max_rounds, confirm: confirm)
      @switches = switches
    end

    def pbCommandMenu(idxBattler, firstAction)
      return 2 if @switches[@round] && idxBattler == 0   # 2 = Cambiar Pokémon
      return 0
    end

    def pbPartyScreen(idxBattler, canCancel = false)
      target_party_idx = @switches[@round]
      if idxBattler == 0 && !target_party_idx.nil?
        return if yield target_party_idx, self
      end
      super
    end
  end

  def setup
    super
    ensure_protocolo_cero_gamedata
  end

  #-----------------------------------------------------------------------------
  # 1. Carga del plugin e inactividad en combates normales
  #-----------------------------------------------------------------------------

  def test_plugin_registered_and_loaded_cleanly
    assert PluginManager.installed?("Protocolo Cero"),
           "el plugin Protocolo Cero no está registrado en PluginManager"
    assert_equal "0.1.0", PluginManager.version("Protocolo Cero")
    assert_empty TestGame.load_errors,
                 "hubo errores al cargar scripts/plugins: #{TestGame.load_errors.inspect}"
  end

  def test_oracle_inactive_in_normal_trainer_and_wild_battles
    p_mon = mon(:PIKACHU, moves: [:GROWL])
    f_mon = mon(:SQUIRTLE, moves: [:SPLASH])

    normal_battle = run_battle(player: [p_mon], foe: [f_mon],
                               moves: { 0 => [:GROWL] }, rounds: 1, seed: 42)
    refute normal_battle.oracle_active?, "ORÁCULO no debería activarse contra :BUGCATCHER"
    assert_equal :INACTIVE, normal_battle.oracle_tracker.state_name
    refute_message_matching(/\[ORÁCULO\]/, normal_battle)

    # Combate salvaje (opponent = nil)
    p_wild = mon(:PIKACHU, moves: [:GROWL])
    f_wild = mon(:SQUIRTLE, moves: [:SPLASH])
    $player.party = [p_wild]
    scene = BattleTest::TestScene.new(moves: { 0 => [:GROWL] }, max_rounds: 1)
    wild_battle = Battle.new(scene, [p_wild], [f_wild], $player, nil)
    wild_battle.debug = true
    catch(BattleTest::TURN_LIMIT) { wild_battle.pbStartBattle }

    refute wild_battle.oracle_active?, "ORÁCULO no debería activarse en combates salvajes"
    refute_message_matching(/\[ORÁCULO\]/, wild_battle)
  end

  def test_oracle_activates_for_oracle_trainer_types_and_switch
    b1 = run_oracle_battle(
      player: [mon(:PIKACHU, moves: [:TACKLE])],
      foe:    [mon(:MAGNEMITE, moves: [:SPLASH])],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:TACKLE] }, rounds: 1, seed: 10
    )
    assert b1.oracle_active?
    assert_equal 75, b1.oracle_tracker.prediction_confidence
    assert_message_matching(/\[ORÁCULO\]/, b1)

    b2 = run_oracle_battle(
      player: [mon(:PIKACHU, moves: [:TACKLE])],
      foe:    [mon(:MAGNEMITE, moves: [:SPLASH])],
      trainer_type: :DIRECTOR_SYNAPSE,
      moves: { 0 => [:TACKLE] }, rounds: 1, seed: 10
    )
    assert b2.oracle_active?
    assert_equal 90, b2.oracle_tracker.prediction_confidence

    # Activación por switch configurable
    $game_switches[ProtocoloCero::FORCE_ORACLE_SWITCH] = true
    b3 = run_battle(
      player: [mon(:PIKACHU, moves: [:TACKLE])],
      foe:    [mon(:SQUIRTLE, moves: [:SPLASH])],
      moves: { 0 => [:TACKLE] }, rounds: 1, seed: 10
    )
    assert b3.oracle_active?, "FORCE_ORACLE_SWITCH debería activar ORÁCULO"
    assert_equal ProtocoloCero::DEFAULT_INITIAL_CONFIDENCE, b3.oracle_tracker.prediction_confidence
  end

  #-----------------------------------------------------------------------------
  # 2. Detección de patrones predecibles vs. jugadas disruptivas
  #-----------------------------------------------------------------------------

  def test_predictable_repeated_attack_raises_confidence_without_entropy
    battle = run_oracle_battle(
      player: [mon(:PIKACHU, level: 20, moves: [:TACKLE])],
      foe:    [mon(:SNORLAX, level: 50, moves: [:SPLASH])],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:TACKLE, :TACKLE] }, rounds: 2, seed: 42
    )

    tracker = battle.oracle_tracker
    assert_equal 0, tracker.entropy, "repetir un ataque directo no debe generar entropía"
    assert_equal 75 + ProtocoloCero::REPEAT_DIRECT_ATTACK_CONFIDENCE_GAIN,
                 tracker.prediction_confidence,
                 "repetir un ataque directo debe subir la confianza rival +6"
  end

  def test_disruptive_moves_build_entropy_and_drain_confidence
    battle = run_oracle_battle(
      player: [mon(:PIKACHU, level: 20, moves: [:GROWL, :QUICKATTACK, :BITE])],
      foe:    [mon(:SNORLAX, level: 60, moves: [:SPLASH])],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:GROWL, :QUICKATTACK, :BITE] }, rounds: 3, seed: 42
    )

    tracker = battle.oracle_tracker
    expected_entropy = ProtocoloCero::STATUS_MOVE_ENTROPY +
                       ProtocoloCero::PRIORITY_MOVE_ENTROPY +
                       ProtocoloCero::INDIRECT_MOVE_ENTROPY
    expected_conf = 75 -
                    ProtocoloCero::STATUS_MOVE_CONFIDENCE_DROP -
                    ProtocoloCero::PRIORITY_MOVE_CONFIDENCE_DROP -
                    ProtocoloCero::INDIRECT_MOVE_CONFIDENCE_DROP

    assert_equal expected_entropy, tracker.entropy
    assert_equal expected_conf, tracker.prediction_confidence
  end

  def test_tactical_switch_builds_entropy_and_drains_confidence
    p1 = mon(:PIKACHU, level: 30, moves: [:TACKLE])
    p2 = mon(:EEVEE, level: 30, moves: [:TACKLE])
    foe = mon(:SNORLAX, level: 50, moves: [:SPLASH])

    $player.party = [p1, p2]
    opponent = NPCTrainer.new("Operador", :OPERADOR_ORACULO)
    opponent.party = [foe]

    scene = TacticalTestScene.new(switches: { 1 => 1 }, max_rounds: 1)
    battle = Battle.new(scene, [p1, p2], [foe], $player, opponent)
    battle.debug = false
    catch(BattleTest::TURN_LIMIT) { battle.pbStartBattle }

    tracker = battle.oracle_tracker
    assert_equal ProtocoloCero::TACTICAL_SWITCH_ENTROPY, tracker.entropy
    assert_equal 80 - ProtocoloCero::TACTICAL_SWITCH_CONFIDENCE_DROP, tracker.prediction_confidence
  end

  #-----------------------------------------------------------------------------
  # 3. Disparo y recuperación de DESFASE
  #-----------------------------------------------------------------------------

  def test_desync_triggers_at_100_entropy_and_recovers_after_two_turns
    # 3 usos de :INTERFERENCIA (+35 cada uno = 105) -> dispara DESFASE en turno 3.
    # Luego 2 turnos completos en DESFASE (turnos 4 y 5) -> recupera al final del turno 5.
    battle_mid = run_oracle_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:INTERFERENCIA])],
      foe:    [mon(:SNORLAX, level: 60, moves: [:SPLASH])],
      trainer_type: :DIRECTOR_SYNAPSE,
      moves: { 0 => [:INTERFERENCIA] }, rounds: 3, seed: 42
    )
    tracker_mid = battle_mid.oracle_tracker
    assert tracker_mid.desynced?, "DESFASE debería haberse disparado al llegar a 100 de Entropía"
    assert_equal 2, tracker_mid.desync_turns
    assert_equal 0, tracker_mid.entropy
    assert_message_matching(/\[ORÁCULO\] ERROR DE PREDICCIÓN/, battle_mid)

    # Tras 2 rondas adicionales en DESFASE, debe recuperarse parcialmente a 55%
    battle_end = run_oracle_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:INTERFERENCIA, :SPLASH])],
      foe:    [mon(:SNORLAX, level: 60, moves: [:SPLASH])],
      trainer_type: :DIRECTOR_SYNAPSE,
      moves: { 0 => [:INTERFERENCIA, :INTERFERENCIA, :INTERFERENCIA, :SPLASH, :SPLASH] },
      rounds: 5, seed: 42
    )
    tracker_end = battle_end.oracle_tracker
    refute tracker_end.desynced?, "DESFASE debería haber terminado tras 2 turnos"
    assert_equal 0, tracker_end.desync_turns
    assert_equal ProtocoloCero::POST_DESYNC_RECOVERY_CONFIDENCE, tracker_end.prediction_confidence
    assert_message_matching(/recalibrado/i, battle_end)
  end

  def test_desync_also_triggers_when_confidence_reaches_25_or_less
    battle = run_oracle_battle(
      player: [mon(:PIKACHU, level: 20, moves: [:CORTACIRCUITO])],
      foe:    [mon(:SNORLAX, level: 80, moves: [:SPLASH])],
      trainer_type: :ANALISTA_SYNAPSE,   # arranca en 75; 3x -20 = 15 <= 25 (entropía 45 < 100)
      moves: { 0 => [:CORTACIRCUITO] }, rounds: 3, seed: 42
    )
    tracker = battle.oracle_tracker
    assert tracker.desynced?, "DESFASE debería dispararse cuando la confianza cae a <= 25"
    assert_equal 0, tracker.entropy
    assert_message_matching(/ERROR DE PREDICCIÓN/, battle)
  end

  #-----------------------------------------------------------------------------
  # 4. IA de ORÁCULO (Alta Confianza vs DESFASE) y multiplicadores de daño
  #-----------------------------------------------------------------------------

  def test_oracle_ai_high_confidence_bonus_and_desync_noise
    p_mon = mon(:GYARADOS, level: 80, moves: [:SPLASH])
    f_mon = mon(:JOLTEON, level: 30, moves: [:THUNDERBOLT, :TACKLE])

    # Combate normal con skill alto (sin ORÁCULO)
    b_normal = run_battle_with_trainer(
      player: [p_mon], foe: [f_mon], trainer_type: :LEADER_Brock,
      moves: { 0 => [:SPLASH] }, rounds: 1, seed: 77
    )
    normal_ai = prepare_foe_ai(b_normal)
    normal_scores = normal_ai.pbGetMoveScores.to_h { |c| [c[0], c[1]] }
    normal_threshold = normal_ai.move_score_threshold

    # Combate ORÁCULO en Alta Confianza
    b_oracle = run_battle_with_trainer(
      player: [mon(:GYARADOS, level: 80, moves: [:SPLASH])],
      foe:    [mon(:JOLTEON, level: 30, moves: [:THUNDERBOLT, :TACKLE])],
      trainer_type: :DIRECTOR_SYNAPSE,
      moves: { 0 => [:SPLASH] }, rounds: 1, seed: 77
    )
    oracle_ai = prepare_foe_ai(b_oracle)
    oracle_scores = oracle_ai.pbGetMoveScores.to_h { |c| [c[0], c[1]] }
    oracle_threshold = oracle_ai.move_score_threshold

    assert_operator oracle_scores[0], :>, normal_scores[0],
                    "Alta Confianza ORÁCULO debe bonificar movimientos supereficaces/letales"
    assert_operator oracle_threshold, :>=, ProtocoloCero::AI_HIGH_CONF_MIN_THRESHOLD
    assert_operator oracle_threshold, :>=, normal_threshold

    # Ahora activamos DESFASE y comprobamos que se inyecta ruido real y baja el umbral
    b_oracle.oracle_tracker.trigger_desync!(show_message: false)
    desync_threshold = oracle_ai.move_score_threshold
    assert_operator desync_threshold, :<, oracle_threshold,
                    "DESFASE debe relajar el umbral de selección de la IA"

    srand(99)
    oracle_ai.pbGetMoveScores
    refute_empty b_oracle.oracle_tracker.last_ai_noise,
                 "DESFASE debe registrar el ruido aplicado a las puntuaciones de la IA"
  end

  def test_high_confidence_damage_bonus_and_human_factor_in_desync
    # 1) Bono +10% daño rival en Alta Confianza vs entrenador normal
    p_norm = mon(:SNORLAX, level: 50, moves: [:SPLASH])
    run_battle_with_trainer(
      player: [p_norm], foe: [mon(:RATTATA, level: 50, moves: [:BODYSLAM])],
      trainer_type: :BUGCATCHER, moves: { 0 => [:SPLASH], 1 => [:BODYSLAM] },
      rounds: 1, seed: 1234
    )
    dmg_normal_foe = damage_taken(p_norm)

    p_oracle = mon(:SNORLAX, level: 50, moves: [:SPLASH])
    run_battle_with_trainer(
      player: [p_oracle], foe: [mon(:RATTATA, level: 50, moves: [:BODYSLAM])],
      trainer_type: :DIRECTOR_SYNAPSE, moves: { 0 => [:SPLASH], 1 => [:BODYSLAM] },
      rounds: 1, seed: 1234
    )
    dmg_oracle_foe = damage_taken(p_oracle)

    assert_operator dmg_oracle_foe, :>, dmg_normal_foe,
                    "ORÁCULO en Alta Confianza debe infligir +10% de daño (normal=#{dmg_normal_foe}, oracle=#{dmg_oracle_foe})"

    # 2) Bono "Factor Humano" (+15% daño jugador) cuando rival está en DESFASE
    foe_synced = mon(:SNORLAX, level: 50, moves: [:SPLASH])
    run_oracle_battle(
      player: [mon(:RATTATA, level: 50, moves: [:BODYSLAM])],
      foe:    [foe_synced],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:BODYSLAM] }, rounds: 1, seed: 555
    )
    dmg_synced = damage_taken(foe_synced)

    foe_desync = mon(:SNORLAX, level: 50, moves: [:SPLASH])
    run_oracle_battle(
      player: [mon(:RATTATA, level: 50, moves: [:BODYSLAM])],
      foe:    [foe_desync],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:BODYSLAM] }, rounds: 1, seed: 555,
      before_start: ->(b) { b.oracle_tracker.trigger_desync!(show_message: false) }
    )
    dmg_desync = damage_taken(foe_desync)

    assert_operator dmg_desync, :>, dmg_synced,
                    "Factor Humano en DESFASE debe aumentar el daño del jugador (synced=#{dmg_synced}, desync=#{dmg_desync})"
  end

  #-----------------------------------------------------------------------------
  # 5. Habilidades personalizadas (:IMPREDECIBLE, :ANTITELEMETRIA)
  #-----------------------------------------------------------------------------

  def test_ability_impredecible_triggers_on_switch_in
    p_mon = mon(:PIKACHU, level: 30, moves: [:TACKLE])
    p_mon.ability = :IMPREDECIBLE
    foe = mon(:SNORLAX, level: 60, moves: [:SPLASH])

    battle = run_oracle_battle(
      player: [p_mon], foe: [foe],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:TACKLE] }, rounds: 1, seed: 42
    )

    tracker = battle.oracle_tracker
    assert_equal ProtocoloCero::ABILITY_IMPREDECIBLE_ENTROPY, tracker.entropy
    assert_equal 75 - ProtocoloCero::ABILITY_IMPREDECIBLE_CONFIDENCE_DROP, tracker.prediction_confidence
    assert_message_matching(/impredecible/i, battle)
  end

  def test_ability_antitelemetria_neutralizes_oracle_bonus_and_reduces_damage
    p_plain = mon(:SNORLAX, level: 50, moves: [:SPLASH])
    run_battle_with_trainer(
      player: [p_plain], foe: [mon(:TAUROS, level: 50, moves: [:BODYSLAM])],
      trainer_type: :DIRECTOR_SYNAPSE,
      moves: { 0 => [:SPLASH] }, rounds: 1, seed: 777
    )
    dmg_without_ability = damage_taken(p_plain)

    p_anti = mon(:SNORLAX, level: 50, moves: [:SPLASH])
    p_anti.ability = :ANTITELEMETRIA
    run_battle_with_trainer(
      player: [p_anti], foe: [mon(:TAUROS, level: 50, moves: [:BODYSLAM])],
      trainer_type: :DIRECTOR_SYNAPSE,
      moves: { 0 => [:SPLASH] }, rounds: 1, seed: 777
    )
    dmg_with_ability = damage_taken(p_anti)

    assert_operator dmg_without_ability, :>, 0
    assert_operator dmg_with_ability, :<, dmg_without_ability,
                    ":ANTITELEMETRIA debe neutralizar el bono ORÁCULO y reducir el daño recibido"
    # Sin el +10% y con 0.85x, el ratio aproximado es 0.85 / 1.10 ~= 0.77
    ratio = dmg_with_ability.to_f / dmg_without_ability
    assert_operator ratio, :<, 0.85,
                    "la reducción combinada de :ANTITELEMETRIA fue insuficiente (ratio=#{ratio.round(3)})"
  end

  #-----------------------------------------------------------------------------
  # 6. Movimientos por FunctionCode personalizado
  #-----------------------------------------------------------------------------

  def test_move_oracle_interference_function_code
    p_mon = mon(:PIKACHU, level: 30, moves: [:INTERFERENCIA])
    foe   = mon(:MAGNEMITE, level: 50, moves: [:SPLASH])

    battle = run_oracle_battle(
      player: [p_mon], foe: [foe],
      trainer_type: :OPERADOR_ORACULO,
      moves: { 0 => [:INTERFERENCIA] }, rounds: 1, seed: 42
    )

    tracker = battle.oracle_tracker
    assert_equal(-1, battler(battle, 1).stages[:SPECIAL_ATTACK],
                 ":INTERFERENCIA debe bajar el Ataque Especial rival 1 nivel")
    assert_equal ProtocoloCero::MOVE_INTERFERENCIA_ENTROPY, tracker.entropy
    assert_equal 80 - ProtocoloCero::MOVE_INTERFERENCIA_CONFIDENCE_DROP, tracker.prediction_confidence
  end

  def test_move_blind_play_power_up_function_code
    foe_low = mon(:SNORLAX, level: 50, moves: [:SPLASH])
    run_oracle_battle(
      player: [mon(:PIKACHU, level: 50, moves: [:JUGADACIEGA])],
      foe:    [foe_low],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:JUGADACIEGA] }, rounds: 1, seed: 321
    )
    dmg_low_entropy = damage_taken(foe_low)

    foe_high = mon(:SNORLAX, level: 50, moves: [:SPLASH])
    run_oracle_battle(
      player: [mon(:PIKACHU, level: 50, moves: [:JUGADACIEGA])],
      foe:    [foe_high],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:JUGADACIEGA] }, rounds: 1, seed: 321,
      before_start: ->(b) { b.oracle_tracker.modify_state(entropy_delta: 60, show_message: false) }
    )
    dmg_high_entropy = damage_taken(foe_high)

    assert_operator dmg_low_entropy, :>, 0
    assert_operator dmg_high_entropy, :>, (dmg_low_entropy * 1.35).round,
                    ":JUGADACIEGA debe potenciar x1.5 con Entropía >= 50 (baja=#{dmg_low_entropy}, alta=#{dmg_high_entropy})"
  end

  def test_move_short_circuit_oracle_function_code
    p_mon = mon(:PIKACHU, level: 40, moves: [:CORTACIRCUITO])
    foe   = mon(:SNORLAX, level: 60, moves: [:SPLASH])

    battle = run_oracle_battle(
      player: [p_mon], foe: [foe],
      trainer_type: :OPERADOR_ORACULO,
      moves: { 0 => [:CORTACIRCUITO] }, rounds: 1, seed: 42
    )

    tracker = battle.oracle_tracker
    assert_operator damage_taken(foe), :>, 0, ":CORTACIRCUITO debe infligir daño"
    assert_equal ProtocoloCero::MOVE_CORTACIRCUITO_ENTROPY, tracker.entropy
    assert_equal 80 - ProtocoloCero::MOVE_CORTACIRCUITO_CONFIDENCE_DROP, tracker.prediction_confidence
  end

  #-----------------------------------------------------------------------------
  # 7. Objetos temáticos (:INHIBIDORSENAL, :CHIPRUIDO, :BATERIAESTATICA, :VISORANALOGICO)
  #-----------------------------------------------------------------------------

  def test_item_inhibidor_senal_triggers_once_and_consumes
    p_mon = mon(:PIKACHU, level: 30, moves: [:TACKLE], item: :INHIBIDORSENAL)
    foe   = mon(:SNORLAX, level: 60, moves: [:SPLASH])

    battle = run_oracle_battle(
      player: [p_mon], foe: [foe],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:TACKLE] }, rounds: 1, seed: 42
    )

    assert_equal ProtocoloCero::ITEM_INHIBIDORSENAL_ENTROPY, battle.oracle_tracker.entropy
    assert_nil battler(battle, 0).item_id, ":INHIBIDORSENAL debe consumirse tras activarse"
  end

  def test_item_chip_ruido_adds_extra_entropy_on_status_move
    p_mon = mon(:PIKACHU, level: 30, moves: [:GROWL], item: :CHIPRUIDO)
    foe   = mon(:SNORLAX, level: 60, moves: [:SPLASH])

    battle = run_oracle_battle(
      player: [p_mon], foe: [foe],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:GROWL] }, rounds: 1, seed: 42
    )

    expected = ProtocoloCero::STATUS_MOVE_ENTROPY + ProtocoloCero::ITEM_CHIPRUIDO_ENTROPY
    assert_equal expected, battle.oracle_tracker.entropy,
                 ":CHIPRUIDO debe sumar +10 Entropía adicional al usar movimiento de estado"
  end

  def test_item_bateria_estatica_usable_in_battle
    p_mon = mon(:PIKACHU, level: 30, moves: [:TACKLE])
    foe   = mon(:SNORLAX, level: 60, moves: [:SPLASH])

    oracle_battle = run_oracle_battle(
      player: [p_mon], foe: [foe],
      trainer_type: :OPERADOR_ORACULO,
      moves: { 0 => [:TACKLE] }, rounds: 1, seed: 42
    )
    b0 = battler(oracle_battle, 0)

    can_use = ItemHandlers.triggerCanUseInBattle(
      :BATERIAESTATICA, b0.pokemon, b0, nil, true, oracle_battle, oracle_battle.scene, false
    )
    assert can_use, ":BATERIAESTATICA debe poder usarse en combates ORÁCULO activos"

    ItemHandlers.triggerUseInBattle(:BATERIAESTATICA, b0, oracle_battle)
    assert_equal ProtocoloCero::ITEM_BATERIAESTATICA_ENTROPY, oracle_battle.oracle_tracker.entropy
    assert_equal 80 - ProtocoloCero::ITEM_BATERIAESTATICA_CONFIDENCE_DROP,
                 oracle_battle.oracle_tracker.prediction_confidence

    # En combate normal no debe tener efecto
    normal_battle = run_battle(
      player: [mon(:PIKACHU, moves: [:TACKLE])],
      foe:    [mon(:SQUIRTLE, moves: [:SPLASH])],
      moves: { 0 => [:TACKLE] }, rounds: 1, seed: 42
    )
    nb0 = battler(normal_battle, 0)
    refute ItemHandlers.triggerCanUseInBattle(
      :BATERIAESTATICA, nb0.pokemon, nb0, nil, true, normal_battle, normal_battle.scene, false
    ), ":BATERIAESTATICA no debería poder usarse fuera de combates ORÁCULO"
  end

  def test_visor_analogico_enables_detailed_telemetry_messages
    # Sin :VISORANALOGICO: sin mensajes [VISOR]
    b_no_visor = run_oracle_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:GROWL])],
      foe:    [mon(:SNORLAX, level: 60, moves: [:SPLASH])],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:GROWL] }, rounds: 1, seed: 42
    )
    refute_message_matching(/\[VISOR\]/, b_no_visor)

    # Con :VISORANALOGICO en la Mochila: muestra telemetría [VISOR]
    $bag.add(:VISORANALOGICO)
    b_visor = run_oracle_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:GROWL])],
      foe:    [mon(:SNORLAX, level: 60, moves: [:SPLASH])],
      trainer_type: :ANALISTA_SYNAPSE,
      moves: { 0 => [:GROWL] }, rounds: 1, seed: 42
    )
    assert_message_matching(/\[VISOR\]/, b_visor)
    assert_message_matching(/Entropía \+18%/, b_visor)
  end

  #-----------------------------------------------------------------------------
  # 8. Integración end-to-end con los PBS compilados y el contrato del Acto 1
  #-----------------------------------------------------------------------------

  # Lee directamente los .dat compilados (no GameData en memoria), para que el
  # registro de respaldo de ensure_protocolo_cero_gamedata no pueda enmascarar
  # un PBS que no se haya compilado.
  def test_compiled_pbs_contains_all_protocolo_cero_data
    trainer_types = load_data("Data/#{GameData::TrainerType::DATA_FILENAME}")
    trainers      = load_data("Data/#{GameData::Trainer::DATA_FILENAME}")
    abilities     = load_data("Data/#{GameData::Ability::DATA_FILENAME}")
    moves         = load_data("Data/#{GameData::Move::DATA_FILENAME}")
    items         = load_data("Data/#{GameData::Item::DATA_FILENAME}")

    %i[LIDER_ORACULO DIRECTOR_SYNAPSE RIVAL_ORACULO].each do |tt|
      assert trainer_types.key?(tt), "falta el tipo de entrenador #{tt} en trainer_types.dat"
    end
    nadia = trainers.values.find { |t| t.trainer_type == :LIDER_ORACULO && t.real_name == "Nadia" }
    refute_nil nadia, "falta el entrenador [LIDER_ORACULO, Nadia] en trainers.dat"
    assert GameData::Trainer.exists?(:LIDER_ORACULO, "Nadia")
    refute_empty nadia.pokemon, "Nadia debe tener equipo"

    %i[IMPREDECIBLE ANTITELEMETRIA].each do |ab|
      assert abilities.key?(ab), "falta la habilidad #{ab} en abilities.dat"
    end
    { INTERFERENCIA: "OracleInterference", JUGADACIEGA: "BlindPlayPowerUp",
      CORTACIRCUITO: "ShortCircuitOracle" }.each do |mv, code|
      assert moves.key?(mv), "falta el movimiento #{mv} en moves.dat"
      assert_equal code, moves[mv].function_code
    end
    %i[INHIBIDORSENAL CHIPRUIDO VISORANALOGICO BATERIAESTATICA
       PASEANALOGICO LICENCIAPROVISIONAL].each do |it|
      assert items.key?(it), "falta el objeto #{it} en items.dat"
    end
    %i[VISORANALOGICO PASEANALOGICO LICENCIAPROVISIONAL].each do |key_item|
      assert_equal 8, items[key_item].pocket, "#{key_item} debe ir al bolsillo de Objetos Clave"
      assert items[key_item].is_key_item?, "#{key_item} debe ser KeyItem"
      refute items[key_item].consumable, "#{key_item} no debe ser consumible"
    end
  end

  # SW 230 activa ORÁCULO contra un entrenador normal, VAR 204 fija la confianza
  # inicial (50) y al terminar se vuelcan VAR 203/205, se apaga SW 230 y se limpia VAR 204.
  # 50 -> INTERFERENCIA (e35 c35) -> JUGADACIEGA (e39 c33, KO) -> CORTACIRCUITO (c13 => DESFASE, KO)
  def test_act1_switch_and_base_confidence_full_battle_exports_variables
    $game_switches[ProtocoloCero::BATTLE_ORACLE_SWITCH]       = true
    $game_variables[ProtocoloCero::BASE_CONFIDENCE_VARIABLE]  = 50
    $game_variables[ProtocoloCero::FINAL_ENTROPY_VARIABLE]    = 999
    $game_variables[ProtocoloCero::DESYNC_COUNT_VARIABLE]     = 999

    battle = run_battle(
      player: [mon(:MEWTWO, level: 100, moves: [:INTERFERENCIA, :JUGADACIEGA, :CORTACIRCUITO])],
      foe:    [mon(:MAGIKARP, level: 5, moves: [:SPLASH]), mon(:MAGIKARP, level: 5, moves: [:SPLASH])],
      moves:  { 0 => [:INTERFERENCIA, :JUGADACIEGA, :CORTACIRCUITO] },
      rounds: nil, seed: 42
    )

    tracker = battle.oracle_tracker
    assert battle.oracle_active?, "SW 230 debe activar ORÁCULO"
    assert_equal Battle::Outcome::WIN, battle.decision, "el combate debía terminar con victoria"
    assert_equal 3, battle.scene.round, "INTERFERENCIA, JUGADACIEGA y CORTACIRCUITO: 3 rondas (turnCount=#{battle.turnCount})"
    assert_equal 1, tracker.desync_count, "VAR 204 = 50 debe llevar al DESFASE con CORTACIRCUITO"
    assert_equal tracker.entropy, $game_variables[ProtocoloCero::FINAL_ENTROPY_VARIABLE]
    assert_equal 0, $game_variables[ProtocoloCero::FINAL_ENTROPY_VARIABLE]
    assert_equal 1, $game_variables[ProtocoloCero::DESYNC_COUNT_VARIABLE]
    assert_equal 0, $game_variables[ProtocoloCero::BASE_CONFIDENCE_VARIABLE], "VAR 204 debe limpiarse"
    refute $game_switches[ProtocoloCero::BATTLE_ORACLE_SWITCH], "SW 230 debe apagarse al terminar"
  end

  # Combate completo contra el Líder ORÁCULO (88) con los movimientos reales:
  # INTERFERENCIA (+35) -> JUGADACIEGA (+4, KO) -> CORTACIRCUITO (+15, KO) = 54 sin DESFASE.
  def test_oracle_leader_full_battle_exports_final_entropy_and_desyncs
    $game_variables[ProtocoloCero::FINAL_ENTROPY_VARIABLE] = 999
    $game_variables[ProtocoloCero::DESYNC_COUNT_VARIABLE]  = 999

    battle = run_oracle_battle(
      player: [mon(:MEWTWO, level: 100, moves: [:INTERFERENCIA, :JUGADACIEGA, :CORTACIRCUITO])],
      foe:    [mon(:MAGIKARP, level: 5, moves: [:SPLASH]), mon(:MAGIKARP, level: 5, moves: [:SPLASH])],
      trainer_type: :LIDER_ORACULO,
      moves:  { 0 => [:INTERFERENCIA, :JUGADACIEGA, :CORTACIRCUITO] },
      rounds: nil, seed: 42
    )

    tracker = battle.oracle_tracker
    assert_equal Battle::Outcome::WIN, battle.decision
    expected_entropy = ProtocoloCero::MOVE_INTERFERENCIA_ENTROPY +
                       ProtocoloCero::VARIED_ATTACK_ENTROPY +
                       ProtocoloCero::MOVE_CORTACIRCUITO_ENTROPY
    assert_equal expected_entropy, tracker.entropy
    assert_equal 0, tracker.desync_count
    assert_equal expected_entropy, $game_variables[ProtocoloCero::FINAL_ENTROPY_VARIABLE]
    assert_equal 0, $game_variables[ProtocoloCero::DESYNC_COUNT_VARIABLE]
  end

  def test_non_oracle_battle_end_leaves_act1_variables_untouched
    $game_variables[ProtocoloCero::FINAL_ENTROPY_VARIABLE]   = 999
    $game_variables[ProtocoloCero::DESYNC_COUNT_VARIABLE]    = 999
    $game_variables[ProtocoloCero::BASE_CONFIDENCE_VARIABLE] = 40

    battle = run_battle(
      player: [mon(:MEWTWO, level: 100, moves: [:JUGADACIEGA])],
      foe:    [mon(:MAGIKARP, level: 5, moves: [:SPLASH])],
      moves:  { 0 => [:JUGADACIEGA] }, rounds: nil, seed: 42
    )

    refute battle.oracle_active?
    assert_equal Battle::Outcome::WIN, battle.decision
    assert_equal 999, $game_variables[ProtocoloCero::FINAL_ENTROPY_VARIABLE]
    assert_equal 999, $game_variables[ProtocoloCero::DESYNC_COUNT_VARIABLE]
    assert_equal 40, $game_variables[ProtocoloCero::BASE_CONFIDENCE_VARIABLE],
                 "VAR 204 solo se consume en combates ORÁCULO"
  end

  #-----------------------------------------------------------------------------
  # 9. HUD gráfico cyberpunk de telemetría ORÁCULO y verificación de assets PNG
  #-----------------------------------------------------------------------------

  # Stub mínimo de escena visual para probar SceneTelemetryHooks con Viewport real.
  class VisualHudSceneHarness
    attr_reader :sprites, :viewport

    def initialize(battle)
      @battle   = battle
      @viewport = Viewport.new(0, 0, 512, 384)
      @sprites  = {}
    end

    def pbInitSprites; end
    def pbRefresh; end
    def pbRefreshEverything; end
    def pbDisposeSprites; end
    def pbEndBattle(_result); end
    def pbDisplayMessage(_msg, _brief = false); end
    alias pbDisplay pbDisplayMessage

    prepend ProtocoloCero::SceneTelemetryHooks
  end

  # Bitmap espía para verificar llamadas reales de dibujo (fill_rect y draw_text).
  class RecordingBitmap < Bitmap
    attr_reader :rects, :texts

    def initialize(width, height)
      super(width, height)
      @rects = []
      @texts = []
    end

    def clear
      @rects.clear
      @texts.clear
    end

    def fill_rect(x, y, width, height = nil, color = nil)
      if x.is_a?(Rect)
        @rects << [x.x, x.y, x.width, x.height, y]
      else
        @rects << [x, y, width, height, color]
      end
    end

    def mkxp_draw_text(x, y = nil, width = nil, height = nil, text = "", _align = 0)
      if x.is_a?(Rect)
        @texts << y.to_s
      else
        @texts << text.to_s
      end
    end
  end

  def test_telemetry_hud_state_modes_colors_ratios_and_desync
    # 1) Combate normal sin ORÁCULO -> HUD oculto
    normal_battle = run_battle(
      player: [mon(:PIKACHU, moves: [:GROWL])],
      foe:    [mon(:SQUIRTLE, moves: [:SPLASH])],
      moves:  { 0 => [:GROWL] }, rounds: 1, seed: 42
    )
    hud_inactive = ProtocoloCero::Telemetry.hud_state(normal_battle.oracle_tracker)
    refute hud_inactive[:visible], "el HUD no debe mostrarse fuera de combates ORÁCULO"
    assert_equal :hidden, hud_inactive[:mode]
    refute hud_inactive[:show_bars]

    # 2) Combate ORÁCULO SIN :VISORANALOGICO y TELEMETRY_SWITCH OFF -> indicador minimalista
    oracle_battle = run_oracle_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:TACKLE])],
      foe:    [mon(:SNORLAX, level: 60, moves: [:SPLASH])],
      trainer_type: :ANALISTA_SYNAPSE,
      moves:  { 0 => [:TACKLE] }, rounds: 1, seed: 42
    )
    tracker = oracle_battle.oracle_tracker

    hud_minimal = ProtocoloCero::Telemetry.hud_state(tracker)
    assert hud_minimal[:visible], "el indicador minimalista debe mostrarse en combates ORÁCULO"
    assert_equal :minimal, hud_minimal[:mode]
    refute hud_minimal[:detailed]
    refute hud_minimal[:show_bars]
    assert_equal "[ORÁCULO ACTIVO]", hud_minimal[:status_text]
    assert_equal "#0B1018", hud_minimal[:bg_hex]
    assert_equal [11, 16, 24, 215], hud_minimal[:bg_rgba]
    assert_equal "#00E5FF", hud_minimal[:border_hex]
    assert_nil hud_minimal[:conf_value], "sin Visor Analógico no debe revelar Confianza numérica"
    assert_nil hud_minimal[:ent_value],  "sin Visor Analógico no debe revelar Entropía numérica"
    assert_nil hud_minimal[:conf_text]
    assert_nil hud_minimal[:ent_text]

    # 3) Con :VISORANALOGICO en Mochila -> modo completo con barras, umbrales y colores por estado
    $bag.add(:VISORANALOGICO)
    tracker.modify_state(entropy_delta: 20, show_message: false) # CONF=75%, ENT=20% (Alta Confianza)
    hud_high = ProtocoloCero::Telemetry.hud_state(tracker)
    assert hud_high[:visible]
    assert_equal :full, hud_high[:mode]
    assert hud_high[:detailed]
    assert hud_high[:show_bars]
    assert_equal "ORÁCULO", hud_high[:status_text]
    assert_equal "#0B1018", hud_high[:bg_hex]
    assert_equal [11, 16, 24, 215], hud_high[:bg_rgba]
    assert_equal "#00E5FF", hud_high[:border_hex]
    assert_equal [0, 229, 255, 255], hud_high[:border_rgba]
    assert_equal "#00E5FF", hud_high[:conf_bar_hex]
    assert_equal "#FF2A85", hud_high[:ent_bar_hex]
    assert_in_delta 0.75, hud_high[:conf_ratio], 0.0001
    assert_in_delta 0.20, hud_high[:ent_ratio], 0.0001
    assert_equal "75%", hud_high[:conf_text]
    assert_equal "20%", hud_high[:ent_text]
    assert_equal [0.25, 0.60], hud_high[:conf_ticks]
    refute hud_high[:glitch]

    # 4) Estado INESTABLE (Confianza < 60% sin llegar a DESFASE <= 25%) -> borde ámbar #F59E0B
    tracker.modify_state(entropy_delta: 45, confidence_delta: -30, show_message: false) # CONF=45%, ENT=65%
    hud_unstable = ProtocoloCero::Telemetry.hud_state(tracker)
    assert_equal "INESTABLE", hud_unstable[:status_text]
    assert_equal "#F59E0B", hud_unstable[:border_hex]
    assert_equal [245, 158, 11, 255], hud_unstable[:border_rgba]
    assert_in_delta 0.45, hud_unstable[:conf_ratio], 0.0001
    assert_in_delta 0.65, hud_unstable[:ent_ratio], 0.0001
    assert_equal "45%", hud_unstable[:conf_text]
    assert_equal "65%", hud_unstable[:ent_text]
    refute hud_unstable[:glitch]

    # 5) Estado DESFASE -> borde magenta/glitch #FF2A85 y etiqueta compacta ¡DESFASE 2T! -> 1T
    tracker.trigger_desync!(show_message: false)
    hud_desync = ProtocoloCero::Telemetry.hud_state(tracker)
    assert_equal "¡DESFASE 2T!", hud_desync[:status_text]
    assert_equal "#FF2A85", hud_desync[:border_hex]
    assert_equal [255, 42, 133, 255], hud_desync[:border_rgba]
    assert hud_desync[:glitch]
    assert_equal 2, hud_desync[:desync_turns]
    assert_in_delta 0.0, hud_desync[:ent_ratio], 0.0001

    tracker.on_end_of_round
    assert_equal "¡DESFASE 1T!", ProtocoloCero::Telemetry.hud_state(tracker)[:status_text]

    # 6) TELEMETRY_SWITCH habilita modo detallado aunque se retire :VISORANALOGICO
    $bag.remove(:VISORANALOGICO)
    assert_equal :minimal, ProtocoloCero::Telemetry.hud_state(tracker)[:mode]
    $game_switches[ProtocoloCero::TELEMETRY_SWITCH] = true
    assert_equal :full, ProtocoloCero::Telemetry.hud_state(tracker)[:mode]
  end

  def test_cyberpunk_hud_bitmap_rendering_and_scene_lifecycle_dispose
    $bag.add(:VISORANALOGICO)
    battle = run_oracle_battle(
      player: [mon(:PIKACHU, level: 30, moves: [:TACKLE])],
      foe:    [mon(:SNORLAX, level: 60, moves: [:SPLASH])],
      trainer_type: :OPERADOR_ORACULO,
      moves:  { 0 => [:TACKLE] }, rounds: 1, seed: 42
    )
    tracker = battle.oracle_tracker
    tracker.modify_state(entropy_delta: 40, show_message: false) # CONF=80%, ENT=40%

    # Verificación directa del dibujado en Bitmap (fondo, barras CONF/ENT, marcas 25%/60% y textos)
    spy_bmp = RecordingBitmap.new(
      ProtocoloCero::SceneTelemetryHooks::HUD_WIDTH,
      ProtocoloCero::SceneTelemetryHooks::HUD_HEIGHT
    )
    full_state = ProtocoloCero::Telemetry.hud_state(tracker, detailed: true)
    assert ProtocoloCero::Telemetry.render_hud_bitmap(spy_bmp, full_state)

    assert_includes spy_bmp.texts, "ORÁCULO"
    assert_includes spy_bmp.texts, "CONF"
    assert_includes spy_bmp.texts, "ENT"
    assert_includes spy_bmp.texts, "80%"
    assert_includes spy_bmp.texts, "40%"

    # Comprobar marca de umbral 25% (x = 44 + 30 = 74) y 60% (x = 44 + 72 = 116) sobre CONF
    tick_xs = spy_bmp.rects.select { |r| r[2] == 1 && r[3] == ProtocoloCero::Telemetry::BAR_OUTER_H + 2 }.map(&:first)
    assert_includes tick_xs, 74,  "falta la marca visual del umbral 25% en la barra CONF"
    assert_includes tick_xs, 116, "falta la marca visual del umbral 60% en la barra CONF"

    # En modo minimalista (sin Visor) solo debe dibujar [ORÁCULO ACTIVO] sin números
    min_state = ProtocoloCero::Telemetry.hud_state(tracker, detailed: false)
    assert ProtocoloCero::Telemetry.render_hud_bitmap(spy_bmp, min_state)
    assert_includes spy_bmp.texts, "[ORÁCULO ACTIVO]"
    refute spy_bmp.texts.any? { |t| t.include?("%") }, "el modo minimalista no debe dibujar porcentajes"

    # Verificación del ciclo de vida completo en escena visual (512x384, z=200, sin fugas al dispose)
    visual_scene = VisualHudSceneHarness.new(battle)
    battle.instance_variable_set(:@scene, visual_scene)
    visual_scene.pbInitSprites

    hud_sprite = visual_scene.sprites[ProtocoloCero::SceneTelemetryHooks::HUD_SPRITE_KEY]
    refute_nil hud_sprite, "pbInitSprites debe crear el sprite del HUD en combates ORÁCULO"
    assert hud_sprite.visible
    assert_equal 200, hud_sprite.z
    assert_equal 210, hud_sprite.hud_bitmap.width
    assert_equal 44,  hud_sprite.hud_bitmap.height
    # Esquina superior derecha (x=296, y=4..48): no solapa databox enemigo (x<=244, y>=36) ni menú inferior (y>=288)
    assert_operator hud_sprite.x, :>, 244
    assert_operator hud_sprite.y + hud_sprite.hud_bitmap.height, :<, 288

    initial_renders = hud_sprite.render_count
    tracker.modify_state(confidence_delta: -30, entropy_delta: 20, show_message: false) # pasa a INESTABLE
    assert_operator hud_sprite.render_count, :>, initial_renders
    assert_equal "INESTABLE", hud_sprite.last_state[:status_text]

    tracker.trigger_desync!(show_message: false) # entra en DESFASE
    assert_equal "¡DESFASE 2T!", hud_sprite.last_state[:status_text]

    tracker.on_end_of_round
    tracker.on_end_of_round # sale de DESFASE (recupera a 55% -> INESTABLE)
    assert_equal "INESTABLE", hud_sprite.last_state[:status_text]

    hud_bmp_ref = hud_sprite.hud_bitmap
    visual_scene.pbEndBattle(Battle::Outcome::WIN)
    assert hud_sprite.disposed?, "pbEndBattle debe hacer dispose del sprite del HUD"
    assert hud_bmp_ref.disposed?, "pbEndBattle debe hacer dispose del Bitmap del HUD sin fugas"
    assert_nil visual_scene.sprites[ProtocoloCero::SceneTelemetryHooks::HUD_SPRITE_KEY]
  end

  def test_full_oracle_battle_in_debug_scene_no_visuals_with_hud_active
    $bag.add(:VISORANALOGICO)
    battle = run_oracle_battle(
      player: [mon(:MEWTWO, level: 85, moves: [:INTERFERENCIA, :CORTACIRCUITO, :JUGADACIEGA])],
      foe:    [
        mon(:SNORLAX, level: 40, moves: [:SPLASH]),
        mon(:MAGNEMITE, level: 20, moves: [:SPLASH])
      ],
      trainer_type: :ANALISTA_SYNAPSE,
      moves:  { 0 => [:INTERFERENCIA, :INTERFERENCIA, :INTERFERENCIA, :JUGADACIEGA, :CORTACIRCUITO] },
      rounds: nil, seed: 101
    )

    assert_equal Battle::Outcome::WIN, battle.decision
    assert_operator battle.oracle_tracker.desync_count, :>=, 1
  end

  def test_protocolo_cero_assets_exist_with_valid_png_headers
    graphics_dir = File.join(TestGame::GAME_DIR, "Graphics")
    trainer_ids = %w[
      ANALISTA_SYNAPSE OPERADOR_ORACULO AUDITOR_CIRCUITO CORREDOR_DATOS
      LIDER_ORACULO DIRECTOR_SYNAPSE RIVAL_ORACULO
      CORREDOR_ANALOGICO HACKER_SUBSUELO VETERANO_LIGA
    ]
    item_ids = %w[
      VISORANALOGICO INHIBIDORSENAL CHIPRUIDO
      BATERIAESTATICA PASEANALOGICO LICENCIAPROVISIONAL
    ]

    expected_assets = []
    item_ids.each do |id|
      expected_assets << [File.join(graphics_dir, "Items", "#{id}.png"), 48, 48]
    end
    expected_assets << [File.join(graphics_dir, "Windowskins", "speech protocolo_cero.png"), 96, 48]
    expected_assets << [File.join(graphics_dir, "Windowskins", "choice protocolo_cero.png"), 48, 48]
    trainer_ids.each do |id|
      expected_assets << [File.join(graphics_dir, "Trainers", "#{id}.png"), 128, 128]
      expected_assets << [File.join(graphics_dir, "Characters", "trainer_#{id}.png"), 128, 192]
    end

    assert_equal 28, expected_assets.length
    expected_assets.each do |path, exp_w, exp_h|
      rel = path.sub("#{TestGame::GAME_DIR}/", "")
      assert File.exist?(path), "falta el asset PNG requerido: #{rel}"
      width, height = read_png_dimensions(path)
      assert_equal [exp_w, exp_h], [width, height],
                   "dimensiones PNG incorrectas en #{rel}: esperado #{exp_w}x#{exp_h}, obtenido #{width}x#{height}"
    end
  end

  private

  # Lee y valida la firma PNG de 8 bytes y el chunk IHDR sin depender de gems externas.
  def read_png_dimensions(path)
    header = File.unguarded_open(path, "rb") { |f| f.read(24) }
    assert(!header.nil? && header.bytesize == 24, "cabecera PNG truncada en #{path}")
    png_sig = "\x89PNG\r\n\x1a\n".b
    assert_equal png_sig, header.byteslice(0, 8), "firma PNG inválida en #{path}"
    ihdr_len = header.byteslice(8, 4).unpack1("N")
    assert_equal 13, ihdr_len, "longitud IHDR inesperada en #{path}"
    assert_equal "IHDR", header.byteslice(12, 4), "primer chunk no es IHDR en #{path}"
    header.byteslice(16, 8).unpack("N2")
  end

  def run_oracle_battle(player:, foe:, trainer_type: :ANALISTA_SYNAPSE, moves: {},
                        rounds: 1, seed: nil, before_start: nil)
    run_battle_with_trainer(
      player: player, foe: foe, trainer_type: trainer_type,
      moves: moves, rounds: rounds, seed: seed, before_start: before_start
    )
  end

  def run_battle_with_trainer(player:, foe:, trainer_type:, moves: {},
                              rounds: 1, seed: nil, before_start: nil)
    srand(seed) if seed
    $player.party = player
    opponent = NPCTrainer.new("Rival", trainer_type)
    opponent.party = foe

    scene  = BattleTest::TestScene.new(moves: moves, max_rounds: rounds)
    battle = Battle.new(scene, player, foe, $player, opponent)
    battle.debug          = true
    battle.controlPlayer  = false
    battle.internalBattle = false
    before_start.call(battle) if before_start

    catch(BattleTest::TURN_LIMIT) { battle.pbStartBattle }
    return battle
  end

  def prepare_foe_ai(battle)
    ai = battle.instance_variable_get(:@battleAI)
    ai.create_ai_objects
    ai.set_up(1)
    ai
  end

  # Registra en memoria los datos de GameData de Protocolo Cero si aún no están en los PBS compilados.
  def ensure_protocolo_cero_gamedata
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

    {
      :IMPREDECIBLE   => { real_name: "Impredecible", real_description: "Altera la lectura de ORÁCULO al entrar." },
      :ANTITELEMETRIA => { real_name: "Antitelemetría", real_description: "Bloquea el cálculo predictivo enemigo." }
    }.each do |ab_id, data|
      next if GameData::Ability.exists?(ab_id)
      GameData::Ability.register(data.merge(id: ab_id))
    end

    {
      :INTERFERENCIA => {
        real_name: "Interferencia", type: :ELECTRIC, category: 2, power: 0,
        accuracy: 100, total_pp: 15, target: :NearOther, priority: 0,
        function_code: "OracleInterference", flags: ["CanProtect", "CanMirrorMove"]
      },
      :JUGADACIEGA => {
        real_name: "Jugada Ciega", type: :DARK, category: 0, power: 70,
        accuracy: 100, total_pp: 15, target: :NearOther, priority: 0,
        function_code: "BlindPlayPowerUp", flags: ["Contact", "CanProtect", "CanMirrorMove"]
      },
      :CORTACIRCUITO => {
        real_name: "Cortocircuito", type: :STEEL, category: 1, power: 75,
        accuracy: 100, total_pp: 10, target: :NearOther, priority: 0,
        function_code: "ShortCircuitOracle", flags: ["CanProtect", "CanMirrorMove"]
      }
    }.each do |move_id, data|
      next if GameData::Move.exists?(move_id)
      GameData::Move.register(data.merge(id: move_id))
    end

    {
      :INHIBIDORSENAL => {
        real_name: "Inhibidor Señal", real_name_plural: "Inhibidores Señal",
        pocket: 1, price: 2000, consumable: true
      },
      :CHIPRUIDO => {
        real_name: "Chip Ruido", real_name_plural: "Chips Ruido",
        pocket: 1, price: 4000, consumable: false
      },
      :BATERIAESTATICA => {
        real_name: "Batería Estática", real_name_plural: "Baterías Estáticas",
        pocket: 7, price: 1500, battle_use: 5, consumable: true
      },
      :VISORANALOGICO => {
        real_name: "Visor Analógico", real_name_plural: "Visores Analógicos",
        pocket: 8, price: 0, field_use: 2, consumable: false
      }
    }.each do |item_id, data|
      next if GameData::Item.exists?(item_id)
      GameData::Item.register(data.merge(id: item_id))
    end
  end
end
