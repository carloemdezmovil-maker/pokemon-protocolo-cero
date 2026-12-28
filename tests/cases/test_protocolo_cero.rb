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

  private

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
