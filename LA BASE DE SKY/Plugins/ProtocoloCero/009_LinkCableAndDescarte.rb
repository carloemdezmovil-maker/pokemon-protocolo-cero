#===============================================================================
# Pokémon: Protocolo Cero — Cable Enlace Analógico y Encuentros «Descartados»
#===============================================================================
# Añade sin modificar 001–007 del plugin ni PBS base:
#   1. ProtocoloCero::LinkCable (:CABLEENLACE) — Evolución por enlace 100%
#      en solitario (PC y Android) respetando género/hora sin requerir otro
#      jugador ni Pokémon externo.
#   2. ProtocoloCero::Descarte — Pokémon salvajes marcados como «Descarte» en
#      zonas del Subsuelo / Canales (mapas 80, 82, 86, 87 o SW 234 ON), con
#      Habilidad Oculta (si existe), >= 2 IVs a 31 y marca limpia serializable.
#===============================================================================

module ProtocoloCero
  #-----------------------------------------------------------------------------
  # Cable Enlace Analógico (:CABLEENLACE)
  #-----------------------------------------------------------------------------
  module LinkCable
    ITEM_ID = :CABLEENLACE

    TRADE_METHODS = %i[
      Trade
      TradeMale
      TradeFemale
      TradeDay
      TradeNight
      TradeItem
      TradeSpecies
    ].freeze

    module_function

    # Busca una evolución por intercambio válida para `pkmn` sin exigir conexión
    # online ni un segundo Pokémon externo. Respeta género, franja horaria y
    # prioridad por objeto equipado en evoluciones ramificadas (:TradeItem).
    # @param pkmn [Pokemon]
    # @return [Symbol, nil] ID de especie destino o nil si no evoluciona por enlace
    def trade_evolution_species(pkmn)
      return nil if pkmn.nil?
      return nil if pkmn.egg? || (pkmn.respond_to?(:shadowPokemon?) && pkmn.shadowPokemon?)
      return nil if pkmn.hasItem?(:EVERSTONE)
      return nil if pkmn.hasAbility?(:BATTLEBOND)

      sp_data = pkmn.species_data
      return nil if !sp_data

      evos = sp_data.get_evolutions(true)
      return nil if !evos || evos.empty?

      fallback_trade_item = nil

      evos.each do |evo|
        new_species, method, parameter = evo[0], evo[1], evo[2]
        next if !TRADE_METHODS.include?(method)

        resolved = resolve_target_species(new_species, method)

        case method
        when :Trade, :TradeSpecies
          return resolved
        when :TradeMale
          return resolved if pkmn.male?
        when :TradeFemale
          return resolved if pkmn.female?
        when :TradeDay
          return resolved if !defined?(PBDayNight) || PBDayNight.isDay?
        when :TradeNight
          return resolved if !defined?(PBDayNight) || PBDayNight.isNight?
        when :TradeItem
          if parameter.nil? || pkmn.hasItem?(parameter)
            return resolved
          end
          fallback_trade_item ||= resolved
        end
      end

      fallback_trade_item
    end

    # Evoluciona `pkmn` en modo lógico/headless (sin depender de escenas gráficas).
    # @param pkmn [Pokemon]
    # @return [Symbol, nil] especie evolucionada o nil si no procede
    def evolve!(pkmn)
      new_species = trade_evolution_species(pkmn)
      return nil if !new_species

      preserved_ability = if ProtocoloCero::Descarte.special_ability?(pkmn.ability_id)
                            pkmn.ability_id
                          end

      pkmn.action_after_evolution(new_species) if pkmn.respond_to?(:action_after_evolution)
      was_fainted = pkmn.fainted?
      pkmn.species = new_species
      pkmn.ability = preserved_ability if preserved_ability
      pkmn.hp = 0 if was_fainted
      pkmn.calc_stats
      pkmn.ready_to_evolve = false if pkmn.respond_to?(:ready_to_evolve=)

      if defined?($player) && $player && $player.respond_to?(:pokedex) && $player.pokedex
        $player.pokedex.register(pkmn)
        $player.pokedex.set_owned(new_species)
      end

      new_species
    end

    def resolve_target_species(new_species, method)
      if defined?(GameData::Species) &&
         !GameData::Species.form_evolution_target?(new_species) &&
         method.to_s =~ /Form(\d+)$/
        form_number = $1.to_i
        return GameData::Species.get_species_form(new_species, form_number).id
      end
      new_species
    end
  end

  #-----------------------------------------------------------------------------
  # Pokémon salvajes «Descartados» de SYNAPSE
  #-----------------------------------------------------------------------------
  module Descarte
    DESCARTE_MAPS          = [80, 82, 86, 87].freeze
    DESCARTE_CHANCE        = 12
    FORCE_DESCARTE_SWITCH  = 234
    MIN_PERFECT_IVS        = 2
    DESCARTE_MARKING_INDEX = 0
    DESCARTE_NOTE          = "Descarte SYNAPSE"
    SPECIAL_ABILITIES      = %i[ANTITELEMETRIA IMPREDECIBLE].freeze

    module_function

    def special_ability?(ability_id)
      return false if ability_id.nil?
      SPECIAL_ABILITIES.include?(ability_id.to_sym)
    end

    def force_descarte_switch_on?
      return false if !defined?($game_switches) || $game_switches.nil?
      !!$game_switches[FORCE_DESCARTE_SWITCH]
    end

    def descarte_map?(map_id)
      return false if map_id.nil?
      DESCARTE_MAPS.include?(map_id.to_i)
    end

    def descarte?(pkmn)
      return false if pkmn.nil?
      note_match = pkmn.obtain_text.to_s.include?("Descarte")
      mark_match = pkmn.markings.is_a?(Array) && pkmn.markings[DESCARTE_MARKING_INDEX].to_i > 0
      note_match || mark_match
    end

    # Marca a `pkmn` como Descartado de forma limpia (100% compatible con Marshal):
    # - Asigna Habilidad Oculta (ability_index = 2) si la especie dispone de ella.
    # - Garantiza al menos 2 IVs a 31 (IV_STAT_LIMIT) y recalcula stats.
    # - Añade marca de caja (markings[0] = 1) y nota limpia en obtain_text.
    def apply!(pkmn)
      return false if pkmn.nil?

      sp_data = pkmn.species_data
      if sp_data && sp_data.hidden_abilities && !sp_data.hidden_abilities.empty?
        pkmn.ability_index = 2
      end

      max_iv = Pokemon::IV_STAT_LIMIT
      main_stats = []
      GameData::Stat.each_main { |s| main_stats.push(s.id) }

      perfect_stats = main_stats.select { |stat_id| pkmn.iv[stat_id].to_i >= max_iv }
      needed = MIN_PERFECT_IVS - perfect_stats.length
      if needed > 0
        candidates = main_stats - perfect_stats
        candidates.sample(needed).each do |stat_id|
          pkmn.iv[stat_id] = max_iv
        end
      end

      pkmn.markings = [] if !pkmn.markings.is_a?(Array)
      pkmn.markings[DESCARTE_MARKING_INDEX] = 1

      current_note = pkmn.obtain_text.to_s
      if current_note.empty?
        pkmn.obtain_text = DESCARTE_NOTE
      elsif !current_note.include?("Descarte")
        pkmn.obtain_text = "#{current_note} (#{DESCARTE_NOTE})"
      end

      pkmn.calc_stats
      true
    end
  end
end

#===============================================================================
# Handlers de objeto para :CABLEENLACE (Essentials v21.1)
#===============================================================================
if defined?(ItemHandlers)
  ItemHandlers::UsableOnPokemon.add(:CABLEENLACE,
    proc { |_item, pkmn|
      next !ProtocoloCero::LinkCable.trade_evolution_species(pkmn).nil?
    }
  )

  ItemHandlers::UseOpensScreen.add(:CABLEENLACE,
    proc { |_item| next true }
  )

  ItemHandlers::UseOnPokemon.add(:CABLEENLACE,
    proc { |_item, _qty, pkmn, scene|
      if pkmn.shadowPokemon?
        scene.pbDisplay(_INTL("No tendría ningún efecto."))
        next false
      end
      new_species = ProtocoloCero::LinkCable.trade_evolution_species(pkmn)
      if !new_species
        scene.pbDisplay(_INTL("{1} no puede evolucionar con el Cable Enlace Analógico.", pkmn.name))
        next false
      end
      pbFadeOutInWithMusic do
        evo = PokemonEvolutionScene.new
        evo.pbStartScreen(pkmn, new_species)
        evo.pbEvolution
        evo.pbEndScreen
        if defined?(PokemonPartyScreen) && scene.is_a?(PokemonPartyScreen)
          scene.pbRefreshAnnotations(proc { |p| !ProtocoloCero::LinkCable.trade_evolution_species(p).nil? })
          scene.pbRefresh
        end
      end
      next true
    }
  )
end

# Integración con las anotaciones "APTO / NO APTO" de la Mochila para :CABLEENLACE
module ProtocoloCero
  module LinkCablePokemonHooks
    def check_evolution_on_use_item(item_used)
      item_id = item_used.respond_to?(:id) ? item_used.id : item_used&.to_sym
      if item_id == ProtocoloCero::LinkCable::ITEM_ID
        return ProtocoloCero::LinkCable.trade_evolution_species(self)
      end
      super
    end
  end
end

class Pokemon
  prepend ProtocoloCero::LinkCablePokemonHooks
end

#===============================================================================
# Hook de encuentros salvajes «Descartados» (inactivo fuera de DESCARTE_MAPS/SW 234)
#===============================================================================
if defined?(EventHandlers)
  EventHandlers.add(:on_wild_pokemon_created, :protocolo_cero_descarte,
    proc { |pkmn|
      next if pkmn.nil?
      if ProtocoloCero::Descarte.force_descarte_switch_on?
        ProtocoloCero::Descarte.apply!(pkmn)
        next
      end
      map_id = (defined?($game_map) && $game_map) ? $game_map.map_id : nil
      next if !ProtocoloCero::Descarte.descarte_map?(map_id)
      next if rand(100) >= ProtocoloCero::Descarte::DESCARTE_CHANCE
      ProtocoloCero::Descarte.apply!(pkmn)
    }
  )
end
