#===============================================================================
# Pokémon: Protocolo Cero — QOL Permanente: Pokévial Infinito y Vuelo Siempre
#===============================================================================
# - Pokévial infinito desde que obtienes tu primer Pokémon + acceso directo en
#   el menú de Pausa (1 toque en PC y Android/NaviaXP).
# - Vuelo / Viaje Rápido siempre disponible sin exigir medallas ni un Pokémon
#   que conozca :FLY (incluso desde interiores, salvo zonas con flag DisableFly
#   o con el interruptor SW 239 ON para escenas/mazmorras cerradas).
# - Activa USE_HM_WITHOUT_LEARNING_THEM y CAN_FLY_FROM_TOWN_MAP por defecto.
#===============================================================================

if Object.const_defined?(:INFINITE_POKEVIAL)
  Object.send(:remove_const, :INFINITE_POKEVIAL)
end
INFINITE_POKEVIAL = true

if defined?(Settings)
  if Settings.const_defined?(:USE_HM_WITHOUT_LEARNING_THEM)
    Settings.send(:remove_const, :USE_HM_WITHOUT_LEARNING_THEM)
  end
  Settings::USE_HM_WITHOUT_LEARNING_THEM = true

  if Settings.const_defined?(:CAN_FLY_FROM_TOWN_MAP)
    Settings.send(:remove_const, :CAN_FLY_FROM_TOWN_MAP)
  end
  Settings::CAN_FLY_FROM_TOWN_MAP = true
end

module ProtocoloCero
  module FastQOL
    ALWAYS_ALLOW_FLY    = true
    ALLOW_FLY_INDOORS   = true
    AUTO_GRANT_POKEVIAL = true
    LOCK_FLY_SWITCH     = 239 # SW_BLOQUEAR_VUELO (para escenas cerradas o mazmorras)

    module_function

    def ensure_pokevial!
      return false unless AUTO_GRANT_POKEVIAL
      return false if !$bag || !$player || $player.party.empty?

      if !player_has_pokevial? && GameData::Item.exists?(:VIAL)
        $bag.add(:VIAL)
      end
      init_pokevial if defined?(init_pokevial)
      if $PokemonGlobal
        $PokemonGlobal.vial_charges = [($PokemonGlobal.vial_charges || 1), 1].max
        $PokemonGlobal.max_vial_charges = [($PokemonGlobal.max_vial_charges || 1), 1].max
      end
      true
    end

    def fly_blocked?
      return true if $game_switches && $game_switches[LOCK_FLY_SWITCH]

      metadata = $game_map&.metadata
      if metadata
        return true if metadata.respond_to?(:has_flag?) && metadata.has_flag?("DisableFly")
        return true if !ALLOW_FLY_INDOORS && !metadata.outdoor_map
      end
      false
    end

    def can_fly?(pkmn = nil, show_messages = false)
      return protocolo_cero_orig_pbCanFly?(pkmn, show_messages) unless ALWAYS_ALLOW_FLY

      if $game_player && $game_player.respond_to?(:can_map_transfer_with_follower?) &&
         !$game_player.can_map_transfer_with_follower?
        pbMessage(_INTL("No se puede usar cuando hay alguien contigo.")) if show_messages
        return false
      end

      if fly_blocked?
        pbMessage(_INTL("La señal de viaje rápido está bloqueada en esta zona.")) if show_messages
        return false
      end

      true
    end

    def fly_to_new_location(pkmn = nil, move = :FLY, &block)
      return protocolo_cero_orig_pbFlyToNewLocation(pkmn, move, &block) unless ALWAYS_ALLOW_FLY
      return false if !$game_temp || $game_temp.fly_destination.nil?

      if !pkmn && $player
        pkmn = if Settings::USE_HM_WITHOUT_LEARNING_THEM && $player.respond_to?(:get_pokemon_can_learn_move)
                 $player.get_pokemon_can_learn_move(move)
               elsif $player.respond_to?(:get_pokemon_with_move)
                 $player.get_pokemon_with_move(move)
               end
      end

      if pkmn && defined?(pbHiddenMoveAnimation) && pbHiddenMoveAnimation(pkmn)
        # Animación estándar ejecutada
      elsif pkmn
        pbMessage(_INTL("¡{1} usó {2}!", pkmn.name, GameData::Move.get(move).name)) if defined?(pbMessage)
      else
        pbMessage(_INTL("¡Despliegue rápido activado hacia el destino!")) if defined?(pbMessage)
      end

      $stats.fly_count += 1 if $stats && $stats.respond_to?(:fly_count=)
      perform_transfer = proc do
        pbSEPlay("Fly") if defined?(pbSEPlay)
        $game_temp.player_new_map_id    = $game_temp.fly_destination[0]
        $game_temp.player_new_x         = $game_temp.fly_destination[1]
        $game_temp.player_new_y         = $game_temp.fly_destination[2]
        $game_temp.player_new_direction = 2
        pbDismountBike if defined?(pbDismountBike)
        $scene.transfer_player if $scene && $scene.respond_to?(:transfer_player)
        $game_map.autoplay if $game_map && $game_map.respond_to?(:autoplay)
        $game_map.refresh if $game_map && $game_map.respond_to?(:refresh)
        block.call if block
        pbWait(0.25) if defined?(pbWait)
      end

      if defined?(pbFadeOutIn)
        pbFadeOutIn { perform_transfer.call }
      else
        perform_transfer.call
      end

      pbEraseEscapePoint if defined?(pbEraseEscapePoint)
      $game_temp.fly_destination = nil
      true
    end
  end
end

# Enganches limpios sobre pbCanFly? y pbFlyToNewLocation
unless Object.method_defined?(:protocolo_cero_orig_pbCanFly?) ||
       Object.private_method_defined?(:protocolo_cero_orig_pbCanFly?)
  alias protocolo_cero_orig_pbCanFly? pbCanFly?
  def pbCanFly?(pkmn = nil, show_messages = false)
    ProtocoloCero::FastQOL.can_fly?(pkmn, show_messages)
  end
end

unless Object.method_defined?(:protocolo_cero_orig_pbFlyToNewLocation) ||
       Object.private_method_defined?(:protocolo_cero_orig_pbFlyToNewLocation)
  alias protocolo_cero_orig_pbFlyToNewLocation pbFlyToNewLocation
  def pbFlyToNewLocation(pkmn = nil, move = :FLY, &block)
    ProtocoloCero::FastQOL.fly_to_new_location(pkmn, move, &block)
  end
end

# Otorga el Pokévial automáticamente al entrar en cualquier mapa con equipo
if defined?(EventHandlers)
  EventHandlers.add(:on_enter_map, :protocolo_cero_ensure_pokevial,
    proc { |_old_map_id|
      ProtocoloCero::FastQOL.ensure_pokevial!
    }
  )
end

# Accesos directos en el Menú de Pausa (cómodo en PC y Android/tablet)
if defined?(MenuHandlers)
  MenuHandlers.add(:pause_menu, :protocolo_cero_pokevial, {
    "name"      => _INTL("Pokévial"),
    "order"     => 35,
    "condition" => proc {
      next false if !$player || $player.party.empty?
      next false if $PokemonGlobal&.vial_locked
      next true
    },
    "effect"    => proc { |menu|
      pbPlayDecisionSE
      ProtocoloCero::FastQOL.ensure_pokevial!
      use_pokevial
      menu.pbRefresh
      next false
    }
  })

  MenuHandlers.add(:pause_menu, :protocolo_cero_fast_travel, {
    "name"      => _INTL("Vuelo"),
    "order"     => 36,
    "condition" => proc {
      next false if !$player || $player.party.empty?
      next ProtocoloCero::FastQOL.can_fly?(nil, false)
    },
    "effect"    => proc { |menu|
      pbPlayDecisionSE
      pbFadeOutIn do
        scene = PokemonRegionMap_Scene.new(-1, false)
        screen = PokemonRegionMapScreen.new(scene)
        ret = screen.pbStartFlyScreen
        $game_temp.fly_destination = ret if ret
        ($game_temp.fly_destination) ? menu.pbEndScene : menu.pbRefresh
      end
      next pbFlyToNewLocation
    }
  })
end
