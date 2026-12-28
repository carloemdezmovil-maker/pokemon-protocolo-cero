#===============================================================================
# Pokémon: Protocolo Cero — Configuración del sistema táctico ORÁCULO
#===============================================================================
module ProtocoloCero
  # Switches y variables configurables (opcionales para eventos/mapas)
  FORCE_ORACLE_SWITCH       = 120   # Activa ORÁCULO en cualquier combate de entrenador
  TELEMETRY_SWITCH          = 121   # Muestra telemetría detallada aunque falte Visor Analógico
  ORACLE_ENTROPY_VARIABLE   = 120   # Variable opcional para exportar Entropía
  ORACLE_CONFIDENCE_VARIABLE = 121  # Variable opcional para exportar Confianza
  SYNC_GAME_VARIABLES       = false # Mantener false por defecto para no pisar eventos base

  # Contrato con la narrativa del Acto 1 (docs/design/ACT1_SCRIPT.md).
  # Estos siempre se leen/escriben (no dependen de SYNC_GAME_VARIABLES).
  BATTLE_ORACLE_SWITCH        = 230 # SW_BATALLA_ORACULO: el próximo combate usa ORÁCULO; se apaga al terminar
  FINAL_ENTROPY_VARIABLE      = 203 # VAR_ENTROPIA_FINAL: Entropía al terminar el combate ORÁCULO
  BASE_CONFIDENCE_VARIABLE    = 204 # VAR_CONFIANZA_BASE: si > 0, confianza inicial del próximo combate ORÁCULO
  DESYNC_COUNT_VARIABLE       = 205 # VAR_DESFASES_COMBATE: nº de DESFASES en el último combate ORÁCULO
  CLEAR_BASE_CONFIDENCE_AFTER_BATTLE = true # Limpia VAR 204 a 0 tras consumirla

  # Perfiles de entrenadores con implante / red ORÁCULO
  ORACLE_TRAINER_TYPES = {
    :ANALISTA_SYNAPSE => { initial_confidence: 75, tier: 1, label: "Analista Synapse" },
    :CORREDOR_DATOS   => { initial_confidence: 78, tier: 1, label: "Corredor de Datos" },
    :OPERADOR_ORACULO => { initial_confidence: 80, tier: 1, label: "Operador ORÁCULO" },
    :AUDITOR_CIRCUITO => { initial_confidence: 82, tier: 2, label: "Auditor de Circuito" },
    :RIVAL_ORACULO    => { initial_confidence: 84, tier: 2, label: "Rival ORÁCULO" },
    :LIDER_ORACULO    => { initial_confidence: 88, tier: 3, label: "Líder ORÁCULO" },
    :DIRECTOR_SYNAPSE => { initial_confidence: 90, tier: 3, label: "Director Synapse" }
  }.freeze

  # Etiquetas opcionales en PBS/trainer_types.txt o flags de entrenador
  ORACLE_TRAINER_FLAGS = %w[OracleTrainer Oracle ORACULO Synapse].freeze

  # Límites y umbrales de estado
  MIN_CONFIDENCE                  = 0
  MAX_CONFIDENCE                  = 100
  MIN_ENTROPY                     = 0
  MAX_ENTROPY                     = 100
  DEFAULT_INITIAL_CONFIDENCE      = 75
  HIGH_CONFIDENCE_THRESHOLD       = 60
  DESYNC_CONFIDENCE_THRESHOLD     = 25
  DESYNC_ENTROPY_THRESHOLD        = 100
  DESYNC_DURATION_TURNS           = 2
  POST_DESYNC_RECOVERY_CONFIDENCE = 55

  # Deltas de detección de patrones del jugador
  REPEAT_DIRECT_ATTACK_CONFIDENCE_GAIN = 6

  STATUS_MOVE_ENTROPY                  = 18
  STATUS_MOVE_CONFIDENCE_DROP          = 8

  TACTICAL_SWITCH_ENTROPY              = 20
  TACTICAL_SWITCH_CONFIDENCE_DROP      = 10

  PRIORITY_MOVE_ENTROPY                = 14
  PRIORITY_MOVE_CONFIDENCE_DROP        = 6

  INDIRECT_MOVE_ENTROPY                = 12
  INDIRECT_MOVE_CONFIDENCE_DROP        = 6

  VARIED_ATTACK_ENTROPY                = 4
  VARIED_ATTACK_CONFIDENCE_DROP        = 2

  # Multiplicadores de combate
  HIGH_CONFIDENCE_DAMAGE_MULT          = 1.10   # +10% daño rival en Alta Confianza (anulado por :ANTITELEMETRIA)
  HIGH_CONFIDENCE_ACCURACY_MULT        = 1.10   # +10% precisión rival en Alta Confianza (anulado por :ANTITELEMETRIA)
  ANTITELEMETRIA_DAMAGE_MULT           = 0.85   # -15% daño recibido con :ANTITELEMETRIA si confianza >= 60
  DESYNC_HUMAN_FACTOR_DAMAGE_MULT      = 1.15   # +15% daño del jugador contra rival en DESFASE

  # Parámetros de IA ORÁCULO
  AI_HIGH_CONF_SE_BONUS                = 18
  AI_HIGH_CONF_KO_BONUS                = 22
  AI_HIGH_CONF_RESISTED_PENALTY        = 15
  AI_HIGH_CONF_USELESS_PENALTY         = 15
  AI_HIGH_CONF_MIN_THRESHOLD           = 0.96
  AI_DESYNC_NOISE_AMPLITUDE            = 35     # Ruido uniforme en [-35, +35]
  AI_DESYNC_THRESHOLD_SCALE            = 0.55
  AI_DESYNC_MIN_THRESHOLD              = 0.35

  # Efectos personalizados (habilidades, movimientos y objetos)
  ABILITY_IMPREDECIBLE_ENTROPY         = 20
  ABILITY_IMPREDECIBLE_CONFIDENCE_DROP = 10

  MOVE_INTERFERENCIA_ENTROPY           = 35
  MOVE_INTERFERENCIA_CONFIDENCE_DROP   = 15

  MOVE_CORTACIRCUITO_ENTROPY           = 15
  MOVE_CORTACIRCUITO_CONFIDENCE_DROP   = 20

  MOVE_JUGADACIEGA_ENTROPY_THRESHOLD   = 50
  MOVE_JUGADACIEGA_POWER_MULT          = 1.5

  ITEM_INHIBIDORSENAL_ENTROPY          = 25
  ITEM_CHIPRUIDO_ENTROPY               = 10
  ITEM_BATERIAESTATICA_ENTROPY         = 20
  ITEM_BATERIAESTATICA_CONFIDENCE_DROP = 20

  # FunctionCodes dedicados que gestionan su propio impacto en ORÁCULO
  ORACLE_DEDICATED_FUNCTION_CODES = %w[
    OracleInterference
    ShortCircuitOracle
  ].freeze

  # FunctionCodes de ataques con efecto táctico indirecto aunque addlEffect sea 0
  INDIRECT_ATTACK_FUNCTION_CODES = %w[
    SwitchOutUserDamagingMove
    SwitchOutTargetDamagingMove
    RemoveTargetItem
    LowerTargetAttack1
    LowerTargetDefense1
    LowerTargetSpAtk1
    LowerTargetSpDef1
    LowerTargetSpeed1
    LowerTargetAccuracy1
    LowerTargetEvasion1
    ResetTargetStatStages
    ResetAllBattlersStatStages
    BindTarget
    FlinchTarget
    FlinchTargetFailsIfNotUserFirstTurn
    RemoveUserBindingAndEntryHazards
    RemoveScreens
    HealUserByHalfOfDamageDone
    HealUserByThreeQuartersOfDamageDone
    TrapTargetInBattle
  ].freeze

  module_function

  def oracle_trainer_type?(trainer_type)
    return false if trainer_type.nil?
    ORACLE_TRAINER_TYPES.key?(trainer_type.to_sym)
  end

  def oracle_trainer?(trainer)
    return false if trainer.nil?
    return true if oracle_trainer_type?(trainer.trainer_type)
    if trainer.respond_to?(:flags) && trainer.flags.is_a?(Array)
      return true if (trainer.flags & ORACLE_TRAINER_FLAGS).any?
    end
    false
  end

  def profile_for_trainer(trainer)
    return nil if trainer.nil?
    ORACLE_TRAINER_TYPES[trainer.trainer_type&.to_sym]
  end

  def initial_confidence_for(trainer)
    profile = profile_for_trainer(trainer)
    profile ? profile[:initial_confidence] : DEFAULT_INITIAL_CONFIDENCE
  end

  def force_oracle_switch?
    return false if !defined?($game_switches) || $game_switches.nil?
    !!($game_switches[FORCE_ORACLE_SWITCH] || $game_switches[BATTLE_ORACLE_SWITCH])
  end

  # Confianza inicial personalizada escrita por eventos (VAR 204). nil si no hay (<= 0).
  def event_base_confidence
    return nil if !defined?($game_variables) || $game_variables.nil?
    value = $game_variables[BASE_CONFIDENCE_VARIABLE]
    return nil if !value.is_a?(Numeric) || value <= 0
    value.to_i
  end

  def has_visor_analogico?
    return false if !defined?($bag) || $bag.nil?
    return false if !defined?(GameData::Item) || !GameData::Item.exists?(:VISORANALOGICO)
    !!$bag.has?(:VISORANALOGICO)
  end

  def telemetry_enabled?
    return true if has_visor_analogico?
    return true if defined?($game_switches) && $game_switches && $game_switches[TELEMETRY_SWITCH]
    false
  end

  def clamp(value, min_val, max_val)
    return min_val if value < min_val
    return max_val if value > max_val
    value
  end
end
