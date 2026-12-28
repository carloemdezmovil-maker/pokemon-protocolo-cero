#===============================================================================
# Pokémon: Protocolo Cero — Estado táctico ORÁCULO adjunto a Battle
#===============================================================================
module ProtocoloCero
  class OracleTracker
    attr_reader :battle
    attr_reader :prediction_confidence
    attr_reader :entropy
    attr_reader :desync_turns
    attr_reader :action_history
    attr_reader :desync_count
    attr_reader :last_event_summary
    attr_reader :trainer_profile
    attr_reader :last_ai_noise

    MAX_HISTORY = 10

    def initialize(battle, forced: false, initial_confidence: nil)
      @battle                = battle
      @active                = false
      @trainer_profile       = nil
      @prediction_confidence = ProtocoloCero::DEFAULT_INITIAL_CONFIDENCE
      @entropy               = ProtocoloCero::MIN_ENTROPY
      @desync_turns          = 0
      @desync_count          = 0
      @action_history        = []
      @last_event_summary    = nil
      @last_ai_noise         = []
      @in_attack_phase       = false
      @skip_next_desync_tick = false
      @used_event_base_confidence = false
      @battle_end_reported   = false

      detect_activation(forced: forced, initial_confidence: initial_confidence)
    end

    def active?
      @active
    end

    def desynced?
      @active && @desync_turns > 0
    end

    def high_confidence?
      @active && !desynced? && @prediction_confidence >= ProtocoloCero::HIGH_CONFIDENCE_THRESHOLD
    end

    def state_name
      return :INACTIVE if !@active
      return :DESFASE if desynced?
      return :ALTA_CONFIANZA if @prediction_confidence >= ProtocoloCero::HIGH_CONFIDENCE_THRESHOLD
      return :CRITICO if @prediction_confidence <= ProtocoloCero::DESYNC_CONFIDENCE_THRESHOLD
      :INESTABLE
    end

    def activate!(initial_confidence: nil, profile: nil)
      @active = true
      @trainer_profile = profile if profile
      if !initial_confidence.nil?
        @prediction_confidence = ProtocoloCero.clamp(
          initial_confidence.to_i,
          ProtocoloCero::MIN_CONFIDENCE,
          ProtocoloCero::MAX_CONFIDENCE
        )
      end
      sync_variables
      refresh_scene_telemetry
      self
    end

    def enter_attack_phase
      @in_attack_phase = true
    end

    def leave_attack_phase
      @in_attack_phase = false
    end

    def record_ai_noise(entries)
      @last_ai_noise = entries
    end

    # Aplica cambios a Entropía y Confianza, verificando disparo de DESFASE.
    def modify_state(entropy_delta: 0, confidence_delta: 0, reason: nil, show_message: true)
      return false if !@active

      if desynced?
        # Durante DESFASE el modelo está recalibrándose: no se acumula entropía ni se reinicia el contador.
        @entropy = 0
        @last_event_summary = { reason: reason, entropy_delta: 0, confidence_delta: 0, desynced: true }
        sync_variables
        refresh_scene_telemetry
        return false
      end

      old_entropy    = @entropy
      old_confidence = @prediction_confidence

      @entropy = ProtocoloCero.clamp(
        @entropy + entropy_delta.to_i,
        ProtocoloCero::MIN_ENTROPY,
        ProtocoloCero::MAX_ENTROPY
      )
      @prediction_confidence = ProtocoloCero.clamp(
        @prediction_confidence + confidence_delta.to_i,
        ProtocoloCero::MIN_CONFIDENCE,
        ProtocoloCero::MAX_CONFIDENCE
      )

      actual_entropy_delta    = @entropy - old_entropy
      actual_confidence_delta = @prediction_confidence - old_confidence

      @last_event_summary = {
        reason:           reason,
        entropy_delta:    actual_entropy_delta,
        confidence_delta: actual_confidence_delta,
        entropy:          @entropy,
        confidence:       @prediction_confidence,
        desynced:         false
      }

      sync_variables

      if show_message && (actual_entropy_delta != 0 || actual_confidence_delta != 0)
        ProtocoloCero::Telemetry.report_delta(
          @battle, actual_entropy_delta, actual_confidence_delta, reason
        )
      end

      if @entropy >= ProtocoloCero::DESYNC_ENTROPY_THRESHOLD ||
         @prediction_confidence <= ProtocoloCero::DESYNC_CONFIDENCE_THRESHOLD
        trigger_desync!(show_message: show_message)
        return true
      end

      refresh_scene_telemetry
      true
    end

    def trigger_desync!(show_message: true)
      return false if !@active

      @desync_turns          = ProtocoloCero::DESYNC_DURATION_TURNS
      @entropy               = ProtocoloCero::MIN_ENTROPY
      @desync_count         += 1
      @skip_next_desync_tick = true if @in_attack_phase

      @last_event_summary = {
        reason:     :desync_triggered,
        entropy:    @entropy,
        confidence: @prediction_confidence,
        desynced:   true
      }

      sync_variables
      ProtocoloCero::Telemetry.report_desync_triggered(@battle) if show_message
      refresh_scene_telemetry
      true
    end

    # Registra un movimiento ejecutado por un Pokémon del bando del jugador.
    def record_player_move(user, move, targets = [])
      return false if !@active || user.nil? || move.nil? || user.opposes?(0)

      last_action = @action_history.last
      entry = {
        turn:          @battle.turnCount,
        battler_index: user.index,
        kind:          :move,
        move_id:       move.id,
        function_code: move.function_code,
        category:      move.category,
        priority:      move.pbPriority(user),
        disruptive:    false
      }

      # Los movimientos exclusivos de Protocolo Cero gestionan su propio impacto en ORÁCULO.
      if ProtocoloCero::ORACLE_DEDICATED_FUNCTION_CODES.include?(move.function_code)
        entry[:disruptive] = true
        push_history(entry)
        return true
      end

      # 1) Patrón predecible: repetir el mismo movimiento ofensivo directo
      if move.damagingMove? && last_action && last_action[:kind] == :move &&
         last_action[:move_id] == move.id
        entry[:disruptive] = false
        push_history(entry)
        modify_state(
          entropy_delta:    0,
          confidence_delta: ProtocoloCero::REPEAT_DIRECT_ATTACK_CONFIDENCE_GAIN,
          reason:           :predictable_repeat
        )
        return true
      end

      # 2) Jugadas disruptivas / impredecibles
      if move.statusMove?
        entry[:disruptive] = true
        push_history(entry)
        modify_state(
          entropy_delta:    ProtocoloCero::STATUS_MOVE_ENTROPY,
          confidence_delta: -ProtocoloCero::STATUS_MOVE_CONFIDENCE_DROP,
          reason:           :status_move
        )
      elsif entry[:priority] > 0
        entry[:disruptive] = true
        push_history(entry)
        modify_state(
          entropy_delta:    ProtocoloCero::PRIORITY_MOVE_ENTROPY,
          confidence_delta: -ProtocoloCero::PRIORITY_MOVE_CONFIDENCE_DROP,
          reason:           :priority_move
        )
      elsif indirect_effect_move?(move)
        entry[:disruptive] = true
        push_history(entry)
        modify_state(
          entropy_delta:    ProtocoloCero::INDIRECT_MOVE_ENTROPY,
          confidence_delta: -ProtocoloCero::INDIRECT_MOVE_CONFIDENCE_DROP,
          reason:           :indirect_move
        )
      elsif last_action && last_action[:kind] == :move && last_action[:move_id] != move.id
        # Variar a otro ataque directo diferente aporta una ligera variación táctica
        entry[:disruptive] = true
        push_history(entry)
        modify_state(
          entropy_delta:    ProtocoloCero::VARIED_ATTACK_ENTROPY,
          confidence_delta: -ProtocoloCero::VARIED_ATTACK_CONFIDENCE_DROP,
          reason:           :varied_attack
        )
      else
        # Primer ataque directo sin historial previo: establece patrón base
        push_history(entry)
      end

      true
    end

    # Registra un cambio táctico voluntario del jugador durante la fase de ataque.
    def record_player_switch(battler)
      return false if !@active || battler.nil? || battler.opposes?(0)

      push_history({
        turn:          @battle.turnCount,
        battler_index: battler.index,
        kind:          :switch,
        move_id:       nil,
        pokemon_id:    battler.species,
        disruptive:    true
      })

      modify_state(
        entropy_delta:    ProtocoloCero::TACTICAL_SWITCH_ENTROPY,
        confidence_delta: -ProtocoloCero::TACTICAL_SWITCH_CONFIDENCE_DROP,
        reason:           :tactical_switch
      )
      true
    end

    def on_end_of_round
      return if !@active
      return if !desynced?

      if @skip_next_desync_tick
        @skip_next_desync_tick = false
        refresh_scene_telemetry
        return
      end

      @desync_turns -= 1
      if @desync_turns <= 0
        @desync_turns = 0
        @prediction_confidence = [
          @prediction_confidence,
          ProtocoloCero::POST_DESYNC_RECOVERY_CONFIDENCE
        ].max
        @last_event_summary = {
          reason:     :desync_recovered,
          entropy:    @entropy,
          confidence: @prediction_confidence,
          desynced:   false
        }
        sync_variables
        ProtocoloCero::Telemetry.report_desync_recovered(@battle)
      end

      refresh_scene_telemetry
    end

    # Exporta el resultado del combate ORÁCULO a las variables del Acto 1:
    # VAR 203 = Entropía final, VAR 205 = nº de DESFASES; apaga SW 230 y,
    # si se consumió, limpia VAR 204 para que no se filtre al siguiente combate.
    def on_battle_end
      return false if !@active || @battle_end_reported
      @battle_end_reported = true
      if defined?($game_variables) && $game_variables
        $game_variables[ProtocoloCero::FINAL_ENTROPY_VARIABLE] = @entropy
        $game_variables[ProtocoloCero::DESYNC_COUNT_VARIABLE]  = @desync_count
        if @used_event_base_confidence && ProtocoloCero::CLEAR_BASE_CONFIDENCE_AFTER_BATTLE
          $game_variables[ProtocoloCero::BASE_CONFIDENCE_VARIABLE] = 0
        end
      end
      if defined?($game_switches) && $game_switches
        $game_switches[ProtocoloCero::BATTLE_ORACLE_SWITCH] = false
      end
      $game_map.need_refresh = true if defined?($game_map) && $game_map && $game_map.respond_to?(:need_refresh=)
      true
    end

    private

    def detect_activation(forced:, initial_confidence:)
      oracle_opponent = nil
      if @battle.trainerBattle? && @battle.opponent
        oracle_opponent = @battle.opponent.find { |t| ProtocoloCero.oracle_trainer?(t) }
      end

      rule_forced = @battle.rules && (@battle.rules[:oracle] || @battle.rules["oracle"])
      switch_forced = @battle.trainerBattle? && ProtocoloCero.force_oracle_switch?

      if forced || rule_forced || oracle_opponent || switch_forced
        @active = true
        @trainer_profile = ProtocoloCero.profile_for_trainer(oracle_opponent)
        event_conf = ProtocoloCero.event_base_confidence
        base_conf = if !initial_confidence.nil?
                      initial_confidence
                    elsif event_conf
                      @used_event_base_confidence = true
                      event_conf
                    elsif @battle.rules && @battle.rules[:oracle_confidence]
                      @battle.rules[:oracle_confidence]
                    elsif oracle_opponent
                      ProtocoloCero.initial_confidence_for(oracle_opponent)
                    else
                      ProtocoloCero::DEFAULT_INITIAL_CONFIDENCE
                    end
        @prediction_confidence = ProtocoloCero.clamp(
          base_conf.to_i,
          ProtocoloCero::MIN_CONFIDENCE,
          ProtocoloCero::MAX_CONFIDENCE
        )
        sync_variables
      end
    end

    def push_history(entry)
      @action_history.push(entry)
      @action_history.shift while @action_history.length > MAX_HISTORY
    end

    def indirect_effect_move?(move)
      return false if !move.damagingMove?
      return true if move.addlEffect.to_i > 0
      return true if move.respond_to?(:flinchingMove?) && move.flinchingMove?
      return true if ProtocoloCero::INDIRECT_ATTACK_FUNCTION_CODES.include?(move.function_code)
      false
    end

    def sync_variables
      return if !ProtocoloCero::SYNC_GAME_VARIABLES
      return if !defined?($game_variables) || $game_variables.nil?
      $game_variables[ProtocoloCero::ORACLE_ENTROPY_VARIABLE]    = @entropy
      $game_variables[ProtocoloCero::ORACLE_CONFIDENCE_VARIABLE] = @prediction_confidence
    end

    def refresh_scene_telemetry
      return if !@battle || !@battle.scene
      if @battle.scene.respond_to?(:pbRefreshOracleTelemetry)
        @battle.scene.pbRefreshOracleTelemetry
      end
    end
  end

  #-----------------------------------------------------------------------------
  # Hooks limpios sobre Battle y Battle::Battler
  #-----------------------------------------------------------------------------
  module BattleHooks
    attr_reader :oracle_tracker

    def initialize(*args)
      super
      @oracle_tracker = ProtocoloCero::OracleTracker.new(self)
    end

    def oracle_active?
      @oracle_tracker ? @oracle_tracker.active? : false
    end

    def enable_oracle!(initial_confidence: nil)
      @oracle_tracker ||= ProtocoloCero::OracleTracker.new(self, forced: true, initial_confidence: initial_confidence)
      @oracle_tracker.activate!(initial_confidence: initial_confidence)
    end

    def pbStartBattleSendOut(sendOuts)
      super
      if oracle_active?
        ProtocoloCero::Telemetry.report_battle_start(self)
        @scene.pbRefreshOracleTelemetry if @scene&.respond_to?(:pbRefreshOracleTelemetry)
      end
    end

    def pbAttackPhase
      @oracle_tracker.enter_attack_phase if oracle_active?
      super
    ensure
      @oracle_tracker.leave_attack_phase if oracle_active?
    end

    def pbAttackPhaseSwitch
      if !oracle_active?
        return super
      end
      switching_player_indices = []
      @battlers.each_with_index do |b, i|
        next if !b || b.fainted? || b.opposes?(0)
        next if !@choices[i] || @choices[i][0] != :SwitchOut
        switching_player_indices.push(i)
      end
      super
      return if decided?
      switching_player_indices.each do |idx|
        b = @battlers[idx]
        next if !b || b.fainted?
        @oracle_tracker.record_player_switch(b)
      end
    end

    def pbEndOfRoundPhase
      super
      @oracle_tracker.on_end_of_round if oracle_active? && !decided?
    end

    def pbEndOfBattle
      ret = super
      @oracle_tracker.on_battle_end if oracle_active?
      ret
    end
  end

  module BattlerHooks
    def pbEffectsAfterMove(user, targets, move, numHits)
      if @battle.oracle_active? && user && !user.opposes?(0)
        if !(user.lastMoveFailed && numHits == 0)
          @battle.oracle_tracker.record_player_move(user, move, targets)
        end
      end
      super
    end
  end
end

class Battle
  prepend ProtocoloCero::BattleHooks
end

class Battle::Battler
  prepend ProtocoloCero::BattlerHooks
end
