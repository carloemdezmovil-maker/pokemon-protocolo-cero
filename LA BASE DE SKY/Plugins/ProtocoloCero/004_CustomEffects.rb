#===============================================================================
# Pokémon: Protocolo Cero — Habilidades, Movimientos (FunctionCode) y Objetos
#===============================================================================

module ProtocoloCero
  module_function

  # Efecto compartido para :BATERIAESTATICA (compatible con BattleUse Direct u OnBattler)
  def apply_bateria_estatica(battler, battle)
    return false if !battle&.oracle_active?
    battle.pbCommonAnimation("UseItem", battler)
    battle.pbDisplay(_INTL("¡La Batería Estática descarga ruido electromagnético contra la red ORÁCULO!"))
    battle.oracle_tracker.modify_state(
      entropy_delta:    ProtocoloCero::ITEM_BATERIAESTATICA_ENTROPY,
      confidence_delta: -ProtocoloCero::ITEM_BATERIAESTATICA_CONFIDENCE_DROP,
      reason:           :item_bateriaestatica
    )
    true
  end
end

#===============================================================================
# HABILIDADES TEMÁTICAS
#===============================================================================

# :IMPREDECIBLE — Al entrar al campo contra ORÁCULO: +20 Entropía, -10 Confianza.
Battle::AbilityEffects::OnSwitchIn.add(:IMPREDECIBLE,
  proc { |ability, battler, battle, switch_in|
    next if !battle&.oracle_active?
    next if battler.opposes?(0)
    battle.pbShowAbilitySplash(battler)
    battle.pbDisplay(_INTL("¡La naturaleza impredecible de {1} desestabiliza las lecturas de ORÁCULO!",
                           battler.pbThis(true)))
    battle.oracle_tracker.modify_state(
      entropy_delta:    ProtocoloCero::ABILITY_IMPREDECIBLE_ENTROPY,
      confidence_delta: -ProtocoloCero::ABILITY_IMPREDECIBLE_CONFIDENCE_DROP,
      reason:           :ability_impredecible
    )
    battle.pbHideAbilitySplash(battler)
  }
)

# :ANTITELEMETRIA — Anula el bono de daño/precisión de ORÁCULO (en 003_OracleAI.rb)
# y reduce un 15% el daño recibido mientras el rival tenga Confianza >= 60 y sin desfase.
Battle::AbilityEffects::DamageCalcFromTarget.add(:ANTITELEMETRIA,
  proc { |ability, user, target, move, mults, power, type|
    battle = target.battle
    next if !battle&.oracle_active?
    next if target.opposes?(0) || !user.opposes?(0)
    next if !battle.oracle_tracker.high_confidence?
    mults[:final_damage_multiplier] *= ProtocoloCero::ANTITELEMETRIA_DAMAGE_MULT
  }
)

#===============================================================================
# MOVIMIENTOS PERSONALIZADOS (FunctionCodes registrados como Battle::Move::<Code>)
#===============================================================================

# FunctionCode: "OracleInterference" (movimiento :INTERFERENCIA)
# +35 Entropía, -15 Confianza contra ORÁCULO y baja el Ataque Especial del objetivo 1 nivel.
class Battle::Move::OracleInterference < Battle::Move::TargetStatDownMove
  def initialize(battle, move)
    super
    @statDown = [:SPECIAL_ATTACK, 1]
  end

  def pbFailsAgainstTarget?(user, target, show_message)
    return false if damagingMove?
    # Contra ORÁCULO el movimiento sigue funcionando para alterar la telemetría
    # incluso si el Ataque Especial del objetivo ya está al mínimo.
    return false if @battle.oracle_active? && !user.opposes?(0)
    return super
  end

  def pbEffectAgainstTarget(user, target)
    return if damagingMove?
    if target.pbCanLowerStatStage?(@statDown[0], user, self)
      target.pbLowerStatStage(@statDown[0], @statDown[1], user)
    end
    apply_oracle_interference(user)
  end

  def pbAdditionalEffect(user, target)
    super
    apply_oracle_interference(user)
  end

  private

  def apply_oracle_interference(user)
    return if !@battle.oracle_active? || user.opposes?(0)
    @battle.pbDisplay(_INTL("¡{1} inyecta interferencia directa en la señal de ORÁCULO!", user.pbThis))
    @battle.oracle_tracker.modify_state(
      entropy_delta:    ProtocoloCero::MOVE_INTERFERENCIA_ENTROPY,
      confidence_delta: -ProtocoloCero::MOVE_INTERFERENCIA_CONFIDENCE_DROP,
      reason:           :move_interferencia
    )
  end
end

# FunctionCode: "BlindPlayPowerUp" (movimiento :JUGADACIEGA)
# Potencia base x1.5 si ORÁCULO está en DESFASE o Entropía >= 50.
class Battle::Move::BlindPlayPowerUp < Battle::Move
  def pbBasePower(baseAmt, user, target)
    if @battle&.oracle_active?
      tracker = @battle.oracle_tracker
      if tracker.desynced? || tracker.entropy >= ProtocoloCero::MOVE_JUGADACIEGA_ENTROPY_THRESHOLD
        baseAmt = (baseAmt * ProtocoloCero::MOVE_JUGADACIEGA_POWER_MULT).round
      end
    end
    return baseAmt
  end
end

# FunctionCode: "ShortCircuitOracle" (movimiento :CORTACIRCUITO)
# Ataque especial (dañino) que al golpear drena -20 Confianza y suma +15 Entropía.
class Battle::Move::ShortCircuitOracle < Battle::Move
  def pbEffectAfterAllHits(user, target)
    return if target.damageState.unaffected
    return if !@battle&.oracle_active? || user.opposes?(0)
    @battle.pbDisplay(_INTL("¡El cortocircuito perturba el núcleo predictivo de ORÁCULO!"))
    @battle.oracle_tracker.modify_state(
      entropy_delta:    ProtocoloCero::MOVE_CORTACIRCUITO_ENTROPY,
      confidence_delta: -ProtocoloCero::MOVE_CORTACIRCUITO_CONFIDENCE_DROP,
      reason:           :move_cortacircuito
    )
  end
end

# Handlers de IA para los FunctionCodes personalizados
Battle::AI::Handlers::MoveBasePower.add("BlindPlayPowerUp",
  proc { |power, move, user, target, ai, battle|
    if battle&.oracle_active?
      tracker = battle.oracle_tracker
      if tracker.desynced? || tracker.entropy >= ProtocoloCero::MOVE_JUGADACIEGA_ENTROPY_THRESHOLD
        next (power * ProtocoloCero::MOVE_JUGADACIEGA_POWER_MULT).round
      end
    end
    next power
  }
)

Battle::AI::Handlers::MoveEffectAgainstTargetScore.add("OracleInterference",
  proc { |score, move, user, target, ai, battle|
    if target.battler.pbCanLowerStatStage?(:SPECIAL_ATTACK, user.battler, move.move)
      score += 10
    end
    next score
  }
)

#===============================================================================
# OBJETOS EQUIPADOS Y USABLES EN COMBATE
#===============================================================================

# :INHIBIDORSENAL — Equipado: +25 Entropía una vez al entrar al campo y se consume.
Battle::ItemEffects::OnSwitchIn.add(:INHIBIDORSENAL,
  proc { |item, battler, battle|
    next if !battle&.oracle_active?
    next if battler.opposes?(0)
    next if battle.oracle_tracker.desynced?
    battle.pbCommonAnimation("UseItem", battler)
    battle.pbDisplay(_INTL("¡El {2} de {1} satura los sensores de ORÁCULO!",
                           battler.pbThis(true), battler.itemName))
    battle.oracle_tracker.modify_state(
      entropy_delta:    ProtocoloCero::ITEM_INHIBIDORSENAL_ENTROPY,
      confidence_delta: 0,
      reason:           :item_inhibidorsenal
    )
    battler.pbConsumeItem
  }
)

# :CHIPRUIDO — Equipado: +10 Entropía adicional al usar un movimiento de estado.
Battle::ItemEffects::AfterMoveUseFromUser.add(:CHIPRUIDO,
  proc { |item, user, targets, move, numHits, battle|
    next if !battle&.oracle_active?
    next if user.opposes?(0)
    next if !move.statusMove?
    next if user.lastMoveFailed && numHits == 0
    next if battle.oracle_tracker.desynced?
    battle.pbDisplay(_INTL("¡El {2} de {1} amplifica la señal de ruido táctico!",
                           user.pbThis(true), user.itemName))
    battle.oracle_tracker.modify_state(
      entropy_delta:    ProtocoloCero::ITEM_CHIPRUIDO_ENTROPY,
      confidence_delta: 0,
      reason:           :item_chipruido
    )
  }
)

# :BATERIAESTATICA — Usable en combate: -20 Confianza y +20 Entropía.
ItemHandlers::CanUseInBattle.add(:BATERIAESTATICA,
  proc { |item, pokemon, battler, move, firstAction, battle, scene, showMessages|
    if !battle&.oracle_active? || battle.oracle_tracker.desynced?
      scene.pbDisplay(_INTL("No tendría ningún efecto.")) if showMessages
      next false
    end
    next true
  }
)

ItemHandlers::UseInBattle.add(:BATERIAESTATICA,
  proc { |item, battler, battle|
    ProtocoloCero.apply_bateria_estatica(battler, battle)
  }
)

ItemHandlers::BattleUsableOnBattler.add(:BATERIAESTATICA,
  proc { |item, battler|
    battle = battler&.battle
    next !!(battle&.oracle_active? && !battle.oracle_tracker.desynced?)
  }
)

ItemHandlers::BattleUseOnBattler.add(:BATERIAESTATICA,
  proc { |item, battler, scene|
    ProtocoloCero.apply_bateria_estatica(battler, battler.battle)
  }
)

# :VISORANALOGICO — Objeto clave: diagnóstico rápido desde la Mochila.
ItemHandlers::UseFromBag.add(:VISORANALOGICO,
  proc { |item|
    pbMessage(_INTL("Visor Analógico calibrado. Mostrará telemetría de ORÁCULO en tiempo real durante el combate."))
    next 0
  }
)
