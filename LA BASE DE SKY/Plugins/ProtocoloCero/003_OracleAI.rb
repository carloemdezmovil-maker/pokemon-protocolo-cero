#===============================================================================
# Pokémon: Protocolo Cero — Hooks de Battle::AI y cálculo de combate ORÁCULO
#===============================================================================
module ProtocoloCero
  module AIHooks
    # En Alta Confianza, ORÁCULO estrecha el umbral de elección hacia la jugada óptima.
    # En DESFASE, afloja el umbral para que el ruido predictivo provoque decisiones subóptimas.
    def move_score_threshold
      base = super
      return base if !@battle&.oracle_active?
      return base if !@user || @user.side != 1
      tracker = @battle.oracle_tracker
      if tracker.high_confidence?
        return [base, ProtocoloCero::AI_HIGH_CONF_MIN_THRESHOLD].max
      elsif tracker.desynced?
        return [base * ProtocoloCero::AI_DESYNC_THRESHOLD_SCALE, ProtocoloCero::AI_DESYNC_MIN_THRESHOLD].max
      end
      base
    end

    # En DESFASE, inyecta ruido real en la puntuación de movimientos de la IA rival.
    def pbGetMoveScores
      choices = super
      return choices if !@battle&.oracle_active?
      return choices if !@user || @user.side != 1
      tracker = @battle.oracle_tracker
      return choices if !tracker.desynced?

      amp = ProtocoloCero::AI_DESYNC_NOISE_AMPLITUDE
      span = (amp * 2) + 1
      noise_log = []
      choices.each do |c|
        old_score = c[1]
        delta = pbAIRandom(span) - amp
        new_score = [Battle::AI::MOVE_FAIL_SCORE, old_score + delta].max
        c[1] = new_score
        noise_log.push({ move_index: c[0], old_score: old_score, delta: delta, new_score: new_score })
      end
      tracker.record_ai_noise(noise_log)
      PBDebug.log_ai("[ORÁCULO DESFASE] Ruido inyectado en puntuaciones: #{noise_log.inspect}")
      choices
    end
  end

  module MoveCalculationHooks
    # Ajustes de daño de ORÁCULO:
    # - Alta Confianza rival: +10% daño a menos que el objetivo tenga :ANTITELEMETRIA activa.
    # - DESFASE rival: +15% daño "Factor Humano" a favor del jugador.
    # En combates normales (oracle_active? == false) no altera nada.
    def pbCalcDamageMultipliers(user, target, numTargets, type, baseDmg, multipliers)
      super
      return if !@battle&.oracle_active?
      tracker = @battle.oracle_tracker

      if user.opposes?(0) && !target.opposes?(0)
        if tracker.high_confidence?
          neutralized = target.hasActiveAbility?(:ANTITELEMETRIA) && !target.beingMoldBroken?
          if !neutralized
            multipliers[:final_damage_multiplier] *= ProtocoloCero::HIGH_CONFIDENCE_DAMAGE_MULT
          end
        end
      elsif !user.opposes?(0) && target.opposes?(0)
        if tracker.desynced?
          multipliers[:final_damage_multiplier] *= ProtocoloCero::DESYNC_HUMAN_FACTOR_DAMAGE_MULT
        end
      end
    end

    # Ajuste de precisión táctica (+10%) de ORÁCULO en Alta Confianza (anulado por :ANTITELEMETRIA).
    def pbCalcAccuracyModifiers(user, target, modifiers)
      super
      return if !@battle&.oracle_active?
      tracker = @battle.oracle_tracker
      return if !tracker.high_confidence?
      return if !user.opposes?(0) || target.opposes?(0)
      return if target.hasActiveAbility?(:ANTITELEMETRIA) && !target.beingMoldBroken?
      modifiers[:accuracy_multiplier] *= ProtocoloCero::HIGH_CONFIDENCE_ACCURACY_MULT
    end
  end
end

class Battle::AI
  prepend ProtocoloCero::AIHooks
end

class Battle::Move
  prepend ProtocoloCero::MoveCalculationHooks
end

#===============================================================================
# Handler de scoring de IA en Alta Confianza ORÁCULO
# Inactivo al 100% fuera de combates ORÁCULO.
#===============================================================================
Battle::AI::Handlers::GeneralMoveAgainstTargetScore.add(:protocolo_cero_oracle_precision,
  proc { |score, move, user, target, ai, battle|
    next score if !battle&.oracle_active?
    next score if user.side != 1 || !target.opposes?(user)
    tracker = battle.oracle_tracker
    next score if !tracker.high_confidence?

    old_score = score
    if move.damagingMove?
      type_mod = move.move.pbCalcTypeMod(move.rough_type, user.battler, target.battler)
      est_dmg  = move.rough_damage
      if Effectiveness.super_effective?(type_mod)
        score += ProtocoloCero::AI_HIGH_CONF_SE_BONUS
      elsif Effectiveness.not_very_effective?(type_mod) && est_dmg < target.hp
        score -= ProtocoloCero::AI_HIGH_CONF_RESISTED_PENALTY
      end
      if est_dmg >= target.hp
        score += ProtocoloCero::AI_HIGH_CONF_KO_BONUS
      end
    end

    if score <= Battle::AI::MOVE_USELESS_SCORE
      score -= ProtocoloCero::AI_HIGH_CONF_USELESS_PENALTY
    end

    if score != old_score
      PBDebug.log_score_change(score - old_score, "[ORÁCULO Alta Confianza #{tracker.prediction_confidence}%]")
    end
    next score
  }
)
