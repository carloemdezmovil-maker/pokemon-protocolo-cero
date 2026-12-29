#===============================================================================
# Pokémon: Protocolo Cero — Sistemas QOL, Dificultad y Diario (Escuela Eric Lostie)
#===============================================================================
# Añade sin modificar 001–006 del plugin ni romper el comportamiento base en :STANDARD:
#   1. ProtocoloCero::Difficulty — Modos :STORY, :STANDARD, :EXPERT + Level Cap por insignias
#      + bloqueo de curación de Mochila en combates de entrenador.
#   2. ProtocoloCero::QuestLog   — Diario de misiones principales y contratos del Subsuelo
#      persistido en $PokemonGlobal.
#   3. Integración segura con MenuHandlers (Pausa y Opciones) y Maker Studio.
#===============================================================================

class PokemonGlobalMetadata
  attr_accessor :protocolo_cero_difficulty
  attr_accessor :protocolo_cero_quests
  attr_accessor :protocolo_cero_soft_cap
  attr_accessor :protocolo_cero_block_bag_healing

  unless method_defined?(:protocolo_cero_qol_orig_initialize)
    alias protocolo_cero_qol_orig_initialize initialize
    def initialize
      protocolo_cero_qol_orig_initialize
      @protocolo_cero_difficulty        = :STANDARD
      @protocolo_cero_quests            = {}
      @protocolo_cero_soft_cap          = false
      @protocolo_cero_block_bag_healing = nil
    end
  end
end

module ProtocoloCero
  #-----------------------------------------------------------------------------
  # Selector de Dificultad y Level Cap por Insignias
  #-----------------------------------------------------------------------------
  module Difficulty
    BADGE_LEVEL_CAPS             = [22, 35, 42, 48, 52, 56, 60, 65].freeze
    EXPERT_MAX_INITIAL_CONFIDENCE = 98
    SOFT_CAP_EXP_MULTIPLIER      = 0.10

    PROFILES = {
      STORY: {
        id:                       :STORY,
        name:                     "Modo Historia",
        short_name:               "Historia",
        description:              "Narrativa cyberpunk sin farmeo: Confianza ORÁCULO -15%, Entropía ×1.25, sin Level Cap.",
        initial_confidence_delta: -15,
        max_initial_confidence:   100,
        entropy_gain_mult:        1.25,
        level_cap_mode:           :none,
        block_bag_healing:        false
      }.freeze,
      STANDARD: {
        id:                       :STANDARD,
        name:                     "Modo Estándar",
        short_name:               "Estándar",
        description:              "Experiencia equilibrada de Protocolo Cero con valores base y Level Cap suave opcional.",
        initial_confidence_delta: 0,
        max_initial_confidence:   100,
        entropy_gain_mult:        1.0,
        level_cap_mode:           :soft_optional,
        block_bag_healing:        false
      }.freeze,
      EXPERT: {
        id:                       :EXPERT,
        name:                     "Modo Experto",
        short_name:               "Experto",
        description:              "Reto Analógico (estilo Añil/Ópalo Difícil): Confianza +10% (tope 98), Entropía ×0.85, Level Cap estricto y sin curación de Mochila en combates de entrenador.",
        initial_confidence_delta: 10,
        max_initial_confidence:   EXPERT_MAX_INITIAL_CONFIDENCE,
        entropy_gain_mult:        0.85,
        level_cap_mode:           :strict,
        block_bag_healing:        true
      }.freeze
    }.freeze

    MODE_ORDER = %i[STORY STANDARD EXPERT].freeze

    module_function

    def normalize(mode, fallback: nil)
      if mode.nil?
        return fallback unless fallback.nil?
        raise ArgumentError, "El modo de dificultad no puede ser nil"
      end
      sym = mode.to_s.strip.upcase.to_sym
      return sym if PROFILES.key?(sym)
      return fallback unless fallback.nil?
      raise ArgumentError, "Modo de dificultad inválido: #{mode.inspect}"
    end

    def current
      return :STANDARD if !defined?($PokemonGlobal) || $PokemonGlobal.nil?
      normalize($PokemonGlobal.protocolo_cero_difficulty, fallback: :STANDARD)
    end

    def set(mode)
      sym = normalize(mode)
      if defined?($PokemonGlobal) && $PokemonGlobal
        $PokemonGlobal.protocolo_cero_difficulty = sym
        $PokemonGlobal.protocolo_cero_block_bag_healing = nil
      end
      sym
    end

    def profile(mode = current)
      PROFILES[normalize(mode, fallback: :STANDARD)]
    end

    def story?
      current == :STORY
    end

    def standard?
      current == :STANDARD
    end

    def expert?
      current == :EXPERT
    end

    def initial_confidence_delta(mode = current)
      profile(mode)[:initial_confidence_delta]
    end

    def max_initial_confidence(mode = current)
      profile(mode)[:max_initial_confidence]
    end

    def entropy_gain_multiplier(mode = current)
      profile(mode)[:entropy_gain_mult]
    end

    def adjust_initial_confidence(base_confidence, mode = current)
      p = profile(mode)
      return ProtocoloCero.clamp(base_confidence.to_i, ProtocoloCero::MIN_CONFIDENCE, ProtocoloCero::MAX_CONFIDENCE) if p[:id] == :STANDARD
      adjusted = base_confidence.to_i + p[:initial_confidence_delta]
      ProtocoloCero.clamp(adjusted, ProtocoloCero::MIN_CONFIDENCE, p[:max_initial_confidence])
    end

    def scale_entropy_gain(delta, mode = current)
      val = delta.to_i
      return val if val <= 0
      mult = entropy_gain_multiplier(mode)
      return val if mult == 1.0
      [(val * mult).round, 1].max
    end

    def soft_cap_enabled?
      return false if !defined?($PokemonGlobal) || $PokemonGlobal.nil?
      !!$PokemonGlobal.protocolo_cero_soft_cap
    end

    def soft_cap_enabled=(value)
      return false if !defined?($PokemonGlobal) || $PokemonGlobal.nil?
      $PokemonGlobal.protocolo_cero_soft_cap = !!value
    end

    def level_cap_mode(mode = current)
      case normalize(mode, fallback: :STANDARD)
      when :EXPERT   then :strict
      when :STANDARD then soft_cap_enabled? ? :soft : :none
      else :none
      end
    end

    def level_cap_active?(mode = current)
      level_cap_mode(mode) != :none
    end

    def current_badge_count
      return 0 if !defined?($player) || $player.nil? || !$player.respond_to?(:badge_count)
      $player.badge_count.to_i
    end

    # Devuelve el tope de nivel según insignias (o nil si el modo actual no aplica Level Cap
    # o si ya se han superado las 8 insignias). Pasar ignore_mode: true permite consultar la tabla.
    def level_cap_for_badges(badges = nil, mode: current, ignore_mode: false)
      return nil if !ignore_mode && !level_cap_active?(mode)
      count = badges.nil? ? current_badge_count : badges.to_i
      return nil if count < 0 || count >= BADGE_LEVEL_CAPS.length
      BADGE_LEVEL_CAPS[count]
    end

    # Ajusta la ganancia de EXP de un Pokémon según el Level Cap del modo actual.
    def cap_exp_gain(pkmn, exp, badges: nil, mode: current)
      return exp if pkmn.nil? || exp <= 0
      cap_mode = level_cap_mode(mode)
      return exp if cap_mode == :none
      cap = level_cap_for_badges(badges, mode: mode, ignore_mode: true)
      return exp if cap.nil?

      if cap_mode == :strict
        max_exp = pkmn.growth_rate.minimum_exp_for_level(cap)
        return 0 if pkmn.exp >= max_exp
        allowed = max_exp - pkmn.exp
        return [exp, allowed].min
      elsif cap_mode == :soft
        return exp if pkmn.level < cap
        return [(exp * SOFT_CAP_EXP_MULTIPLIER).floor, 1].max
      end
      exp
    end

    def block_bag_healing?(mode = current)
      if defined?($PokemonGlobal) && $PokemonGlobal && !$PokemonGlobal.protocolo_cero_block_bag_healing.nil?
        return !!$PokemonGlobal.protocolo_cero_block_bag_healing
      end
      !!profile(mode)[:block_bag_healing]
    end

    def block_bag_healing=(value)
      return nil if !defined?($PokemonGlobal) || $PokemonGlobal.nil?
      $PokemonGlobal.protocolo_cero_block_bag_healing = value.nil? ? nil : !!value
    end

    def healing_item_blocked_in_battle?(item, battle, pkmn = nil, battler = nil)
      return false if !item || !battle
      return false if !battle.trainerBattle?
      return false if !block_bag_healing?
      if pkmn && !battle.pbParty(0).include?(pkmn)
        return false
      elsif battler && battler.opposes?(0)
        return false
      end
      item_data = GameData::Item.try_get(item)
      return false if !item_data
      !!item_data.is_healing_item?
    end

    # Selector seguro de dificultad para eventos de Maker Studio (PC y Android/NaviaXP).
    def choose_difficulty_prompt
      return current unless respond_to?(:pbMessage, true)
      labels = MODE_ORDER.map do |mode|
        p = PROFILES[mode]
        (mode == current) ? "#{p[:name]} [Actual]" : p[:name]
      end
      labels << _INTL("Cancelar")
      default_idx = MODE_ORDER.index(current) || 1
      msg = _INTL("Selecciona la dificultad de Protocolo Cero.\nActual: {1}", profile[:name])
      choice = pbMessage(msg, labels, labels.length, nil, default_idx)
      return current if choice.nil? || choice < 0 || choice >= MODE_ORDER.length

      selected = set(MODE_ORDER[choice])
      p = profile(selected)
      pbMessage(_INTL("{1} activado.\n{2}", p[:name], p[:description]))
      selected
    end
  end

  #-----------------------------------------------------------------------------
  # Diario de Contratos y Misiones (persistido en $PokemonGlobal)
  #-----------------------------------------------------------------------------
  module QuestLog
    CATEGORIES = %i[main contract side].freeze

    module_function

    def store
      if defined?($PokemonGlobal) && $PokemonGlobal
        $PokemonGlobal.protocolo_cero_quests ||= {}
        return $PokemonGlobal.protocolo_cero_quests
      end
      @fallback_store ||= {}
    end

    def normalize_id(id)
      raise ArgumentError, "El ID de misión no puede ser nil" if id.nil?
      sym = id.to_sym
      raise ArgumentError, "El ID de misión no puede estar vacío" if sym.empty?
      sym
    end

    def start(id, title, summary = "", objective = "", category: :main, force: false)
      quest_id = normalize_id(id)
      quests = store
      return quests[quest_id] if quests.key?(quest_id) && !force

      cat = CATEGORIES.include?(category.to_sym) ? category.to_sym : :main
      obj_str = objective.to_s
      quests[quest_id] = {
        id:           quest_id,
        title:        title.to_s,
        summary:      summary.to_s,
        objective:    obj_str,
        category:     cat,
        status:       :active,
        history:      obj_str.empty? ? [] : [obj_str],
        started_step: (defined?($PokemonGlobal) && $PokemonGlobal&.respond_to?(:stepcount)) ? $PokemonGlobal.stepcount.to_i : 0,
        completed_at: nil
      }
    end

    def advance(id, objective, summary: nil)
      quest_id = normalize_id(id)
      quest = store[quest_id]
      return nil if quest.nil? || quest[:status] == :completed

      obj_str = objective.to_s
      quest[:objective] = obj_str
      quest[:summary]   = summary.to_s unless summary.nil?
      if !obj_str.empty? && quest[:history].last != obj_str
        quest[:history].push(obj_str)
      end
      quest
    end

    def complete(id, objective: nil)
      quest_id = normalize_id(id)
      quest = store[quest_id]
      return nil if quest.nil?

      unless objective.nil?
        obj_str = objective.to_s
        quest[:objective] = obj_str
        quest[:history].push(obj_str) if !obj_str.empty? && quest[:history].last != obj_str
      end
      quest[:status] = :completed
      quest[:completed_at] = (defined?($PokemonGlobal) && $PokemonGlobal&.respond_to?(:stepcount)) ? $PokemonGlobal.stepcount.to_i : 0
      quest
    end

    def get(id)
      store[normalize_id(id)]
    end

    def started?(id)
      store.key?(normalize_id(id))
    end

    def active?(id)
      q = get(id)
      !q.nil? && q[:status] == :active
    end

    def completed?(id)
      q = get(id)
      !q.nil? && q[:status] == :completed
    end

    def all_quests
      store.values
    end

    def active_quests
      store.values.select { |q| q[:status] == :active }
    end

    def completed_quests
      store.values.select { |q| q[:status] == :completed }
    end

    def clear!
      store.clear
    end

    def format_quest_detail(quest)
      cat_label = case quest[:category]
                  when :contract then "Contrato del Subsuelo"
                  when :side     then "Encargo Secundario"
                  else "Misión Principal"
                  end
      status_label = (quest[:status] == :completed) ? "COMPLETADA" : "ACTIVA"
      lines = ["[#{cat_label} · #{status_label}] #{quest[:title]}"]
      lines << quest[:summary] unless quest[:summary].to_s.empty?
      lines << "Objetivo: #{quest[:objective]}" unless quest[:objective].to_s.empty?
      lines.join("\n")
    end

    # Visor interactivo para NPC o Menú de Pausa (compatible con PC y Android/NaviaXP).
    def show_menu
      return nil unless respond_to?(:pbMessage, true)
      quests = active_quests + completed_quests
      if quests.empty?
        pbMessage(_INTL("Diario de Contratos vacío.\nExplora Barrio Remache o habla con Sora para recibir encargos."))
        return nil
      end

      loop do
        commands = quests.map do |q|
          tag = (q[:status] == :completed) ? "[OK]" : "[*]"
          "#{tag} #{q[:title]}"
        end
        commands << _INTL("Cerrar")
        header = _INTL("Diario de Contratos ({1} activas, {2} completadas):",
                       active_quests.length, completed_quests.length)
        choice = pbMessage(header, commands, commands.length)
        break if choice.nil? || choice < 0 || choice >= quests.length
        pbMessage(format_quest_detail(quests[choice]))
      end
      true
    end
  end

  #-----------------------------------------------------------------------------
  # Hooks limpios sobre OracleTracker y Battle (sin editar 001–006 ni Data/Scripts)
  #-----------------------------------------------------------------------------
  module OracleDifficultyHooks
    def activate!(initial_confidence: nil, profile: nil)
      adjusted = initial_confidence.nil? ? nil : ProtocoloCero::Difficulty.adjust_initial_confidence(initial_confidence)
      super(initial_confidence: adjusted, profile: profile)
    end

    def modify_state(entropy_delta: 0, confidence_delta: 0, reason: nil, show_message: true)
      scaled_entropy = ProtocoloCero::Difficulty.scale_entropy_gain(entropy_delta)
      super(
        entropy_delta:    scaled_entropy,
        confidence_delta: confidence_delta,
        reason:           reason,
        show_message:     show_message
      )
    end

    private

    def detect_activation(forced:, initial_confidence:)
      super
      if @active
        @prediction_confidence = ProtocoloCero::Difficulty.adjust_initial_confidence(@prediction_confidence)
        sync_variables
      end
    end
  end

  module BattleQOLHooks
    def pbApplyExpBonuses(exp, pkmn, idxParty)
      exp, isOutsider = super
      capped_exp = ProtocoloCero::Difficulty.cap_exp_gain(pkmn, exp)
      pkmn.calc_stats if capped_exp <= 0 && exp > 0 && pkmn
      return capped_exp, isOutsider
    end

    def pbCanUseItemOnPokemon?(item, pkmn, battler, scene, showMessages = true)
      if ProtocoloCero::Difficulty.healing_item_blocked_in_battle?(item, self, pkmn, battler)
        if showMessages && scene
          scene.pbDisplay(_INTL("En {1} no puedes usar objetos curativos en combates de entrenador.",
                                ProtocoloCero::Difficulty.profile[:name]))
        end
        return false
      end
      super
    end
  end
end

class ProtocoloCero::OracleTracker
  prepend ProtocoloCero::OracleDifficultyHooks
end

class Battle
  prepend ProtocoloCero::BattleQOLHooks
end

#-------------------------------------------------------------------------------
# Integración en Menú de Pausa y Menú de Opciones (solo con partida iniciada)
#-------------------------------------------------------------------------------
if defined?(MenuHandlers)
  MenuHandlers.add(:pause_menu, :protocolo_cero_quests, {
    "name"      => _INTL("Diario"),
    "order"     => 45,
    "condition" => proc { next !($PokemonGlobal.nil?) },
    "effect"    => proc { |menu|
      pbPlayDecisionSE
      menu.pbHideMenu
      ProtocoloCero::QuestLog.show_menu
      menu.pbRefresh
      menu.pbShowMenu
      next false
    }
  })

  if defined?(Settings)
    use_new_options = defined?(Settings::USE_NEW_OPTIONS_UI) && Settings::USE_NEW_OPTIONS_UI
    diff_params = [_INTL("Historia"), _INTL("Estándar"), _INTL("Experto")]
    bool_params = [_INTL("No"), _INTL("Sí")]

    MenuHandlers.add(:options_menu, :protocolo_cero_difficulty, {
      "page"        => :gameplay,
      "name"        => _INTL("Dificultad"),
      "order"       => 85,
      "type"        => use_new_options ? :array : EnumOption,
      "parameters"  => use_new_options ? proc { diff_params } : diff_params,
      "description" => _INTL("Ajusta ORÁCULO, Entropía, Level Cap y reglas de combate de Protocolo Cero."),
      "condition"   => proc { next !($PokemonGlobal.nil?) },
      "get_proc"    => proc { next ProtocoloCero::Difficulty::MODE_ORDER.index(ProtocoloCero::Difficulty.current) || 1 },
      "set_proc"    => proc { |value, _scene|
        mode = ProtocoloCero::Difficulty::MODE_ORDER[value.to_i] || :STANDARD
        ProtocoloCero::Difficulty.set(mode)
      }
    })

    MenuHandlers.add(:options_menu, :protocolo_cero_soft_cap, {
      "page"        => :gameplay,
      "name"        => _INTL("Level Cap suave"),
      "order"       => 86,
      "type"        => use_new_options ? :toggle : EnumOption,
      "parameters"  => use_new_options ? proc { bool_params } : bool_params,
      "description" => _INTL("En Modo Estándar, reduce la EXP obtenida al alcanzar el nivel del próximo Líder."),
      "condition"   => proc { next !($PokemonGlobal.nil?) && ProtocoloCero::Difficulty.standard? },
      "get_proc"    => proc { next ProtocoloCero::Difficulty.soft_cap_enabled? ? 1 : 0 },
      "set_proc"    => proc { |value, _scene| ProtocoloCero::Difficulty.soft_cap_enabled = (value == 1) }
    })

    MenuHandlers.add(:options_menu, :protocolo_cero_block_healing, {
      "page"        => :gameplay,
      "name"        => _INTL("Sin curar en batalla"),
      "order"       => 87,
      "type"        => use_new_options ? :toggle : EnumOption,
      "parameters"  => use_new_options ? proc { bool_params } : bool_params,
      "description" => _INTL("Regla tipo Locke: impide usar objetos curativos de la Mochila frente a entrenadores."),
      "condition"   => proc { next !($PokemonGlobal.nil?) && !ProtocoloCero::Difficulty.expert? },
      "get_proc"    => proc { next ProtocoloCero::Difficulty.block_bag_healing? ? 1 : 0 },
      "set_proc"    => proc { |value, _scene| ProtocoloCero::Difficulty.block_bag_healing = (value == 1) }
    })
  end
end
