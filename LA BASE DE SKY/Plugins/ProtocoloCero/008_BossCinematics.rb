#===============================================================================
# Pokémon: Protocolo Cero — Cinemáticas de Jefes, Efectos de Arena y Aliados
#===============================================================================
# Extiende 001–007 mediante `prepend` limpio sobre ProtocoloCero::OracleTracker
# y Battle sin modificar los archivos anteriores ni alterar combates genéricos.
#
# Incluye:
#   1. ProtocoloCero::BossCinematics::BOSS_SCRIPTS — Diálogos reactivos mid-battle
#      (máximo 1 vez por hito en cada combate):
#        :battle_start, :low_confidence (< 40%), :desync_start, :last_pokemon.
#   2. Efectos mecánicos de arena/jefe ligados a DESFASE:
#        - Nadia Voss (Apagón de Nodo): apaga :Electric al disparar DESFASE.
#        - Mateo Cinder (Aspersores): apaga :Sun / :HarshSun al disparar DESFASE.
#        - Bruno "Mandíbula" / SW 232 (Chip Pirata): fríe el implante al disparar
#          DESFASE, fija prediction_confidence = 0 y marca pirate_chip_fried = true
#          impidiendo recuperar Alta Confianza durante el resto del combate.
#   3. ProtocoloCero::BossCinematics.with_partner(trainer_type, name, party_id = 0)
#      — Wrapper seguro sobre pbRegisterPartner / pbDeregisterPartner para
#      combates dobles con aliado (ej. Ari + Sora, Ari + Kael).
#===============================================================================

module ProtocoloCero
  module BossCinematics
    PIRATE_CHIP_SWITCH             = 232
    LOW_CONFIDENCE_THRESHOLD       = 40
    PIRATE_CHIP_INITIAL_CONFIDENCE = 50

    NADIA_BLACKOUT_MSG = "[NODO-7] Sobrecarga en los racks: el Campo Eléctrico se ha apagado."
    MATEO_SPRINKLER_MSG = "[FUNDICIÓN] Aspersores de emergencia activados: el calor extremo cede."
    PIRATE_CHIP_FRIED_MSG = "[CHIP PIRATA] Sobrecarga por feedback: el implante se ha frito y la Confianza cae al 0%."

    BOSS_SCRIPTS = {
      [:RIVAL_ORACULO, "Kael"] => {
        battle_start:   "Kael: Probabilidad de que elijas tu ataque más fuerte: 74%. Te leo desde que teníamos doce años.",
        low_confidence: "Kael: ¿Por qué parpadea el margen...? Algo falla. No lo estoy viendo.",
        desync_start:   "Kael: ¡Ghh—! Mi visor va con retraso... Dos turnos en blanco.",
        last_pokemon:   "Kael: Su ritmo ya no coincide con los números de v4. Vamos... enséñame qué estoy olvidando."
      }.freeze,
      [:CORREDOR_ANALOGICO, "Bruno"] => {
        battle_start:   "Bruno: No hay nada personal. Gano porque el visor me dice cuándo. Si pierdo, vuelvo al barro.",
        low_confidence: "Bruno: Oye... no, no, no... ¿por qué chispea esta cosa en la sien?",
        desync_start:   "Bruno: ¡Arde! ¡Quema en la sien! ¡Quitádmelo!",
        last_pokemon:   "Bruno: Sin chip y contra las cuerdas... pero todavía no me has tumbado.",
        pirate_chip:    true
      }.freeze,
      [:LIDER_ORACULO, "Nadia"] => {
        battle_start:   "Nadia: Siguiente turno: usarás un ataque directo. Probabilidad del 71%.",
        low_confidence: "Nadia: El modelo diverge... 38%... 31%. ¿Qué clase de datos estás metiendo?",
        desync_start:   "Nadia: ...Silencio. Dos turnos de silencio. No recordaba cuánto asusta no saber el siguiente paso.",
        last_pokemon:   "Nadia: Bien. Si los números no bastan, te enseñaré por qué llegué a Líder antes de v3.",
        desync_effect:  :nadia_blackout
      }.freeze,
      [:LIDER_ORACULO, "Mateo"] => {
        battle_start:   "Mateo: Veinte años aquí abajo. ORÁCULO salvó a media cuadrilla y echó a la otra media. Aguanta el calor.",
        low_confidence: "Mateo: Los sensores térmicos están bailando... No te ajustas a ninguna curva de la fundición.",
        desync_start:   "Mateo: ¡Ja! Has saltado los sensores de seguridad del horno. Hacía años que nadie me mojaba la arena.",
        last_pokemon:   "Mateo: Si caes ahora, nadie te culpará. Si aguantas esto... tendré que escuchar lo que dices.",
        desync_effect:  :mateo_sprinklers
      }.freeze,
      [:DIRECTOR_SYNAPSE, "Elena"] => {
        battle_start:   "Elena: Treinta años eliminando lo impredecible. Veamos cuánto resiste tu entropía frente al núcleo.",
        low_confidence: "Elena: Interesante. La desviación estadística supera el umbral de contención de SYNAPSE.",
        desync_start:   "Elena: Desfase real en el núcleo central... Así que la variable humana nunca fue ruido.",
        last_pokemon:   "Elena: Último activo en pista. Demuéstrame que equivocarme merece la pena."
      }.freeze
    }.freeze

    module_function

    def boss_key_for(battle)
      return nil if !battle&.trainerBattle? || !battle.opponent
      battle.opponent.each do |trainer|
        next if !trainer
        key = [trainer.trainer_type&.to_sym, trainer.name.to_s]
        return key if BOSS_SCRIPTS.key?(key)
      end
      nil
    end

    def script_for(battle)
      key = boss_key_for(battle)
      key ? BOSS_SCRIPTS[key] : nil
    end

    def pirate_chip_switch_on?
      return false if !defined?($game_switches) || $game_switches.nil?
      !!$game_switches[PIRATE_CHIP_SWITCH]
    end

    def pirate_chip_active?(battle)
      return false if !battle&.trainerBattle?
      return true if pirate_chip_switch_on?
      script = script_for(battle)
      !!(script && script[:pirate_chip])
    end

    # Dispara un hito de diálogo reactivo como máximo 1 vez por combate.
    def trigger(battle, milestone, show_message: true)
      return false if !battle
      script = script_for(battle)
      return false if !script
      line = script[milestone]
      return false if !line || line.empty?

      triggered = battle.boss_cinematics_triggered
      return false if triggered.include?(milestone)

      triggered.push(milestone)
      battle.pbDisplay(_INTL(line)) if show_message
      true
    end

    # Comprueba si al jefe solo le queda 1 Pokémon con vida (en equipos de 2+).
    def check_last_pokemon(battle)
      return false if !battle&.trainerBattle? || battle.decided?
      return false if !script_for(battle)
      party = battle.pbParty(1)
      return false if !party || party.length <= 1
      return false if battle.pbAbleCount(1) != 1
      trigger(battle, :last_pokemon)
    end

    # Aplica diálogo y efectos mecánicos de jefe / chip pirata al entrar en DESFASE.
    def on_desync_triggered(battle, tracker, show_message: true)
      return false if !battle || !tracker
      trigger(battle, :desync_start, show_message: show_message)

      script = script_for(battle)
      case script && script[:desync_effect]
      when :nadia_blackout
        apply_nadia_blackout(battle, show_message: show_message)
      when :mateo_sprinklers
        apply_mateo_sprinklers(battle, show_message: show_message)
      end

      if tracker.pirate_chip_battle? || pirate_chip_active?(battle)
        apply_pirate_chip_overload(battle, tracker, show_message: show_message)
      end
      true
    end

    def apply_nadia_blackout(battle, show_message: true)
      return false if !battle&.field || battle.field.terrain != :Electric
      old_terrain = battle.field.terrain
      battle.field.terrain         = :None
      battle.field.terrainDuration = 0
      battle.pbDisplay(_INTL(NADIA_BLACKOUT_MSG)) if show_message
      battle.allBattlers(true).each do |b|
        b.pbCheckFormOnTerrainChange if b.respond_to?(:pbCheckFormOnTerrainChange)
        b.pbAbilityOnTerrainChange(old_terrain) if b.respond_to?(:pbAbilityOnTerrainChange)
        b.pbItemOnTerrainChange(old_terrain) if b.respond_to?(:pbItemOnTerrainChange)
      end
      true
    end

    def apply_mateo_sprinklers(battle, show_message: true)
      return false if !battle&.field
      return false if ![:Sun, :HarshSun].include?(battle.field.weather)
      old_weather = battle.field.weather
      battle.field.weather         = :None
      battle.field.weatherDuration = 0
      battle.pbDisplay(_INTL(MATEO_SPRINKLER_MSG)) if show_message
      battle.allBattlers(true).each do |b|
        b.pbCheckFormOnWeatherChange if b.respond_to?(:pbCheckFormOnWeatherChange)
        b.pbAbilityOnWeatherChange(old_weather) if b.respond_to?(:pbAbilityOnWeatherChange)
        b.pbItemOnWeatherChange(old_weather) if b.respond_to?(:pbItemOnWeatherChange)
      end
      true
    end

    def apply_pirate_chip_overload(battle, tracker, show_message: true)
      return false if tracker.pirate_chip_fried?
      tracker.fry_pirate_chip!
      battle.pbDisplay(_INTL(PIRATE_CHIP_FRIED_MSG)) if show_message
      true
    end

    # Wrapper seguro sobre pbRegisterPartner / pbDeregisterPartner para eventos
    # de combates dobles con aliado (ej. Ari + Sora, Ari + Kael).
    # Con bloque: registra el aliado, ejecuta el bloque y garantiza la limpieza
    # en `ensure` incluso si ocurre una excepción.
    # Sin bloque: registra el aliado y devuelve $PokemonGlobal.partner.
    def with_partner(trainer_type, name, party_id = 0)
      previous_partner = (defined?($PokemonGlobal) && $PokemonGlobal) ? $PokemonGlobal.partner : nil
      register_partner_safely(trainer_type, name, party_id)
      return ($PokemonGlobal ? $PokemonGlobal.partner : true) if !block_given?

      begin
        yield
      ensure
        deregister_partner_safely(previous_partner)
      end
    end

    def register_partner_safely(trainer_type, name, party_id = 0)
      if defined?($game_player) && $game_player && respond_to?(:pbRegisterPartner, true)
        pbRegisterPartner(trainer_type, name, party_id)
        return true
      end
      # Respaldo seguro para entornos headless sin $game_player
      tr_type = GameData::TrainerType.get(trainer_type).id
      trainer = pbLoadTrainer(tr_type, name, party_id)
      raise ArgumentError, "No existe entrenador aliado [#{tr_type}, #{name}, #{party_id}]" if !trainer
      EventHandlers.trigger(:on_trainer_load, trainer) if defined?(EventHandlers)
      trainer.party.each do |pkmn|
        pkmn.owner = Pokemon::Owner.new_from_trainer(trainer)
        pkmn.calc_stats
      end
      $PokemonGlobal.partner = [tr_type, name, trainer.id, trainer.party] if defined?($PokemonGlobal) && $PokemonGlobal
      true
    end

    def deregister_partner_safely(previous_partner = nil)
      if respond_to?(:pbDeregisterPartner, true)
        pbDeregisterPartner
      elsif defined?($PokemonGlobal) && $PokemonGlobal
        $PokemonGlobal.partner = nil
      end
      if !previous_partner.nil? && defined?($PokemonGlobal) && $PokemonGlobal
        $PokemonGlobal.partner = previous_partner
      end
      true
    end
  end

  #-----------------------------------------------------------------------------
  # Hooks limpios sobre ProtocoloCero::OracleTracker (via prepend)
  #-----------------------------------------------------------------------------
  module BossCinematicsTrackerHooks
    attr_reader :pirate_chip_fried

    def initialize(battle, forced: false, initial_confidence: nil)
      @pirate_chip_fried  = false
      @pirate_chip_battle = false
      super
    end

    def pirate_chip_fried?
      !!@pirate_chip_fried
    end

    def pirate_chip_battle?
      !!@pirate_chip_battle
    end

    def fry_pirate_chip!
      @pirate_chip_fried     = true
      @prediction_confidence = ProtocoloCero::MIN_CONFIDENCE
      sync_variables
      refresh_scene_telemetry
      true
    end

    def high_confidence?
      return false if @pirate_chip_fried
      super
    end

    def modify_state(entropy_delta: 0, confidence_delta: 0, reason: nil, show_message: true)
      if @pirate_chip_fried
        @prediction_confidence = ProtocoloCero::MIN_CONFIDENCE
        @entropy               = ProtocoloCero::MIN_ENTROPY
        @last_event_summary    = {
          reason:           reason,
          entropy_delta:    0,
          confidence_delta: 0,
          entropy:          @entropy,
          confidence:       @prediction_confidence,
          desynced:         desynced?,
          pirate_chip_fried: true
        }
        sync_variables
        refresh_scene_telemetry
        return false
      end

      was_desynced = desynced?
      ret = super
      if @active && !was_desynced && !desynced? && !@pirate_chip_fried &&
         @prediction_confidence < ProtocoloCero::BossCinematics::LOW_CONFIDENCE_THRESHOLD
        ProtocoloCero::BossCinematics.trigger(@battle, :low_confidence, show_message: show_message)
      end
      ret
    end

    def trigger_desync!(show_message: true)
      ret = super
      return ret if !ret
      ProtocoloCero::BossCinematics.on_desync_triggered(@battle, self, show_message: show_message)
      ret
    end

    def on_end_of_round
      if @pirate_chip_fried && @active && desynced?
        if @skip_next_desync_tick
          @skip_next_desync_tick = false
          refresh_scene_telemetry
          return
        end
        @desync_turns -= 1
        if @desync_turns <= 0
          @desync_turns          = 0
          @prediction_confidence = ProtocoloCero::MIN_CONFIDENCE
          @entropy               = ProtocoloCero::MIN_ENTROPY
          @last_event_summary    = {
            reason:            :pirate_chip_fried,
            entropy:           @entropy,
            confidence:        @prediction_confidence,
            desynced:          false,
            pirate_chip_fried: true
          }
          sync_variables
        end
        refresh_scene_telemetry
        return
      end
      super
    end

    def on_battle_end
      ret = super
      if @pirate_chip_battle && defined?($game_switches) && $game_switches
        $game_switches[ProtocoloCero::BossCinematics::PIRATE_CHIP_SWITCH] = false
      end
      ret
    end

    private

    def detect_activation(forced:, initial_confidence:)
      super
      if ProtocoloCero::BossCinematics.pirate_chip_active?(@battle)
        @pirate_chip_battle = true
        if !@active
          @active = true
          event_conf = ProtocoloCero.event_base_confidence
          base_conf = if !initial_confidence.nil?
                        initial_confidence
                      elsif event_conf
                        @used_event_base_confidence = true
                        event_conf
                      elsif @battle.rules && @battle.rules[:oracle_confidence]
                        @battle.rules[:oracle_confidence]
                      else
                        ProtocoloCero::BossCinematics::PIRATE_CHIP_INITIAL_CONFIDENCE
                      end
          if defined?(ProtocoloCero::Difficulty)
            base_conf = ProtocoloCero::Difficulty.adjust_initial_confidence(base_conf)
          end
          @prediction_confidence = ProtocoloCero.clamp(
            base_conf.to_i,
            ProtocoloCero::MIN_CONFIDENCE,
            ProtocoloCero::MAX_CONFIDENCE
          )
          sync_variables
        end
      end
    end
  end

  #-----------------------------------------------------------------------------
  # Hooks limpios sobre Battle (via prepend)
  #-----------------------------------------------------------------------------
  module BossCinematicsBattleHooks
    def initialize(*args)
      @boss_cinematics_triggered = []
      super
    end

    def boss_cinematics_triggered
      @boss_cinematics_triggered ||= []
    end

    def pbStartBattleSendOut(sendOuts)
      super
      ProtocoloCero::BossCinematics.trigger(self, :battle_start)
    end

    def pbSendOut(sendOuts, startBattle = false)
      super
      if !startBattle && sendOuts.any? { |entry| entry[0] && entry[0].odd? }
        ProtocoloCero::BossCinematics.check_last_pokemon(self)
      end
    end

    def pbEndOfRoundPhase
      super
      ProtocoloCero::BossCinematics.check_last_pokemon(self) if !decided?
    end
  end
end

class ProtocoloCero::OracleTracker
  prepend ProtocoloCero::BossCinematicsTrackerHooks
end

class Battle
  prepend ProtocoloCero::BossCinematicsBattleHooks
end
