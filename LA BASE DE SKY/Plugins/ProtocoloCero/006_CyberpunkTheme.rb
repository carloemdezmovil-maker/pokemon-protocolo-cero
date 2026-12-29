#===============================================================================
# Pokémon: Protocolo Cero — Tema Visual Cyberpunk y Windowskins Oscuras
#===============================================================================
# Registra las windowskins oscuras de Protocolo Cero en Essentials v21.1:
#   - Graphics/Windowskins/speech protocolo_cero.png  (96x48 RGBA, 9-slice HGSS)
#   - Graphics/Windowskins/choice protocolo_cero.png  (48x48 RGBA, 9-slice menú)
#
#-------------------------------------------------------------------------------
# Contraste automático de texto sobre fondo oscuro (verificado en Data/Scripts):
#-------------------------------------------------------------------------------
# En La Base de Sky (Essentials v21.1), el motor detecta automáticamente si una
# windowskin es oscura por luminancia de píxeles en `018_Objects and windows/`:
#
#   1) `003_MessageConfig.rb` (`isDarkWindowskin(windowskin)`):
#      - Para skins de diálogo `96x48`, evalúa `isDarkBackground` sobre el
#        cuerpo central `Rect.new(32, 16, 16, 16)` (luminancia < 160 => oscura).
#        `speech protocolo_cero.png` rellena esa región con `#0E141F`
#        (luminancia ≈ 19.5 < 160), por lo que devuelve `true`.
#      - Para skins de menú `48x48`, consulta el píxel central `(24, 24)`
#        (`width / 2, height / 2`). `choice protocolo_cero.png` coloca `#111827`
#        (luminancia ≈ 23.6 < 160) en toda la zona central `12..35`, devolviendo
#        también `true`.
#
#   2) `012_Messages.rb` (`pbMessagePreprocessText`) y `003_MessageConfig.rb`
#      (`get_text_colors_for_windowskin` / `getDefaultTextColors`):
#      - Cuando `isDarkWindowskin` es `true`, aplica automáticamente
#        `MessageConfig::LIGHT_TEXT_MAIN_COLOR`   (RGB 248, 248, 248) y
#        `MessageConfig::LIGHT_TEXT_SHADOW_COLOR` (RGB  72,  80,  88),
#        e invierte los pares base/sombra de los códigos de color `\c[n]` para
#        evitar texto oscuro ilegible sobre fondo oscuro.
#
#   3) `006_SpriteWindow_text.rb` (`Window_DrawableCommand#initialize` y
#      `Window_AdvancedTextPokemon#setSkin`) y `014_NameBox.rb`:
#      - Los menús seleccionables cargan `Graphics/UI/sel_arrow_white` en lugar
#        de la flecha negra, y el NameBox hereda `getDefaultTextColors` del
#        windowskin activo (salvo que el NPC tenga color personalizado en
#        `NameBox::NPCCOLORS`).
#
#   4) Helpers en este módulo (`dark_text_colors`, `apply_dark_text_colors`,
#      `apply_cyberpunk_frames!`):
#      - Permiten activar el tema cyberpunk desde eventos o forzar texto claro
#        explícito en ventanas personalizadas que no llamen a `setSkin`.
#===============================================================================
module ProtocoloCero
  module CyberpunkTheme
    SPEECH_SKIN_NAME = "speech protocolo_cero"
    MENU_SKIN_NAME   = "choice protocolo_cero"
    SPEECH_SKIN_PATH = "Graphics/Windowskins/#{SPEECH_SKIN_NAME}"
    MENU_SKIN_PATH   = "Graphics/Windowskins/#{MENU_SKIN_NAME}"

    # Paleta de referencia cyberpunk para ventanas o texto auxiliar
    PALETTE = {
      bg_speech:    [14, 20, 31],     # #0E141F
      bg_choice:    [17, 24, 39],     # #111827
      border_cyan:  [0, 229, 255],    # #00E5FF
      accent_pink:  [255, 42, 133],   # #FF2A85
      accent_amber: [245, 158, 11],   # #F59E0B
      text_light:   [248, 248, 248],  # MessageConfig::LIGHT_TEXT_MAIN_COLOR
      text_shadow:  [72, 80, 88]      # MessageConfig::LIGHT_TEXT_SHADOW_COLOR
    }.freeze

    module_function

    # Añade un nombre de windowskin a una constante Array de Settings sin
    # duplicar y sin fallar si el Array está congelado (frozen).
    def append_setting_skin(const_name, skin_name)
      return nil unless defined?(Settings) && Settings.const_defined?(const_name)
      list = Settings.const_get(const_name)
      return nil unless list.is_a?(Array)
      return list.index(skin_name) if list.include?(skin_name)

      if list.frozen?
        updated = (list + [skin_name]).freeze
        Settings.send(:remove_const, const_name)
        Settings.const_set(const_name, updated)
        return updated.index(skin_name)
      else
        list << skin_name
        return list.index(skin_name)
      end
    end

    # Sincroniza los rangos del menú de Opciones (`019_UI_Options.rb` /
    # `020_UI_Options_v22.rb`), que se evalúan al cargar Data/Scripts antes de
    # que se ejecuten los plugins.
    def sync_options_menu_ranges!
      return unless defined?(MenuHandlers) && MenuHandlers.respond_to?(:get)
      if defined?(Settings::SPEECH_WINDOWSKINS)
        speech_handler = MenuHandlers.get(:options_menu, :speech_frame) rescue nil
        if speech_handler.is_a?(Hash) && speech_handler["parameters"].is_a?(Range)
          speech_handler["parameters"] = 1..Settings::SPEECH_WINDOWSKINS.length
        end
      end
      if defined?(Settings::MENU_WINDOWSKINS)
        menu_handler = MenuHandlers.get(:options_menu, :menu_frame) rescue nil
        if menu_handler.is_a?(Hash) && menu_handler["parameters"].is_a?(Range)
          menu_handler["parameters"] = 1..Settings::MENU_WINDOWSKINS.length
        end
      end
    end

    # Registra ambas windowskins cyberpunk en Settings y actualiza Opciones.
    def register_windowskins!
      speech_idx = append_setting_skin(:SPEECH_WINDOWSKINS, SPEECH_SKIN_NAME)
      menu_idx   = append_setting_skin(:MENU_WINDOWSKINS, MENU_SKIN_NAME)
      sync_options_menu_ranges!
      return { speech_index: speech_idx, menu_index: menu_idx }
    end

    def speech_skin_index
      return nil unless defined?(Settings::SPEECH_WINDOWSKINS)
      Settings::SPEECH_WINDOWSKINS.index(SPEECH_SKIN_NAME)
    end

    def menu_skin_index
      return nil unless defined?(Settings::MENU_WINDOWSKINS)
      Settings::MENU_WINDOWSKINS.index(MENU_SKIN_NAME)
    end

    # Devuelve el par [base_color, shadow_color] de texto claro seguro para
    # marcos oscuros (idéntico al usado por Essentials en `isDarkWindowskin`).
    def dark_text_colors
      if defined?(MessageConfig::LIGHT_TEXT_MAIN_COLOR) &&
         defined?(MessageConfig::LIGHT_TEXT_SHADOW_COLOR)
        return [
          MessageConfig::LIGHT_TEXT_MAIN_COLOR,
          MessageConfig::LIGHT_TEXT_SHADOW_COLOR
        ]
      end
      if defined?(Color)
        return [
          Color.new(*PALETTE[:text_light]),
          Color.new(*PALETTE[:text_shadow])
        ]
      end
      [PALETTE[:text_light], PALETTE[:text_shadow]]
    end

    # Comprueba si una ruta o nombre corresponde a una skin oscura de Protocolo Cero.
    def cyberpunk_skin?(skin_name_or_path)
      return false if skin_name_or_path.nil?
      base = File.basename(skin_name_or_path.to_s, ".*").downcase
      base == SPEECH_SKIN_NAME || base == MENU_SKIN_NAME
    end

    # Aplica explícitamente colores de texto claro a cualquier ventana de
    # Essentials que soporte `baseColor=` / `shadowColor=`.
    def apply_dark_text_colors(window)
      return false if window.nil?
      main_color, shadow_color = dark_text_colors
      window.baseColor = main_color if window.respond_to?(:baseColor=)
      window.shadowColor = shadow_color if window.respond_to?(:shadowColor=)
      true
    end

    # Activa los marcos cyberpunk como marcos activos de diálogo y menú
    # (útil para el evento de inicio de partida o zonas de terminal SYNAPSE).
    def apply_cyberpunk_frames!
      register_windowskins!
      s_idx = speech_skin_index
      m_idx = menu_skin_index

      if defined?($PokemonSystem) && $PokemonSystem
        $PokemonSystem.textskin = s_idx if s_idx && $PokemonSystem.respond_to?(:textskin=)
        $PokemonSystem.frame    = m_idx if m_idx && $PokemonSystem.respond_to?(:frame=)
      end

      if defined?(MessageConfig)
        MessageConfig.pbSetSpeechFrame(SPEECH_SKIN_PATH) if MessageConfig.respond_to?(:pbSetSpeechFrame)
        MessageConfig.pbSetSystemFrame(MENU_SKIN_PATH) if MessageConfig.respond_to?(:pbSetSystemFrame)
      end

      { speech_index: s_idx, menu_index: m_idx }
    end
  end
end

# Registro automático al cargar el plugin (seguro en modo juego y headless)
ProtocoloCero::CyberpunkTheme.register_windowskins!
