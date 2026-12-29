#===============================================================================
# Pokémon: Protocolo Cero — Telemetría de combate y HUD gráfico cyberpunk
#===============================================================================
module ProtocoloCero
  module Telemetry
    HUD_BG_HEX             = "#0B1018"
    HUD_BG_RGBA            = [11, 16, 24, 215].freeze
    HUD_CYAN_HEX           = "#00E5FF"
    HUD_CYAN_RGBA          = [0, 229, 255, 255].freeze
    HUD_AMBER_HEX          = "#F59E0B"
    HUD_AMBER_RGBA         = [245, 158, 11, 255].freeze
    HUD_MAGENTA_HEX        = "#FF2A85"
    HUD_MAGENTA_RGBA       = [255, 42, 133, 255].freeze
    MINIMAL_INDICATOR_TEXT = "[ORÁCULO ACTIVO]"

    # Geometría interna de las barras del HUD (ancho interior = 120 px para que
    # 25% = +30 px y 60% = +72 px caigan en columnas enteras exactas).
    BAR_X       = 43
    BAR_OUTER_W = 122
    BAR_INNER_W = 120
    BAR_OUTER_H = 7
    BAR_INNER_H = 5
    CONF_BAR_Y  = 21
    ENT_BAR_Y   = 33

    MINIMAL_BADGE_W = 152
    MINIMAL_BADGE_H = 22

    module_function

    def status_label(tracker)
      return "INACTIVO" if !tracker&.active?
      return "DESFASE (#{tracker.desync_turns}t)" if tracker.desynced?
      return "ALTA PRECISIÓN" if tracker.high_confidence?
      return "CRÍTICO" if tracker.prediction_confidence <= ProtocoloCero::DESYNC_CONFIDENCE_THRESHOLD
      "INESTABLE"
    end

    # Etiqueta compacta para la cabecera del HUD gráfico (~210x44 px).
    def hud_status_label(tracker)
      return "INACTIVO" if !tracker&.active?
      return "¡DESFASE #{tracker.desync_turns}T!" if tracker.desynced?
      return "ORÁCULO" if tracker.high_confidence?
      "INESTABLE"
    end

    def format_status(tracker)
      return "" if !tracker&.active?
      sprintf("[ORÁCULO] CONF: %d%% | ENT: %d%% | %s",
              tracker.prediction_confidence, tracker.entropy, status_label(tracker))
    end

    # Calcula el estado declarativo completo del HUD para un OracleTracker dado.
    # Respeta el contrato del GDD: sin :VISORANALOGICO (y con TELEMETRY_SWITCH OFF),
    # oculta cifras y barras exactas y muestra únicamente "[ORÁCULO ACTIVO]".
    def hud_state(tracker, detailed: ProtocoloCero.telemetry_enabled?)
      ticks = [
        ProtocoloCero::DESYNC_CONFIDENCE_THRESHOLD / 100.0,
        ProtocoloCero::HIGH_CONFIDENCE_THRESHOLD / 100.0
      ].freeze

      if !tracker&.active?
        return {
          visible:       false,
          mode:          :hidden,
          detailed:      false,
          state:         :INACTIVE,
          status_text:   "INACTIVO",
          bg_hex:        HUD_BG_HEX,
          bg_rgba:       HUD_BG_RGBA,
          border_hex:    HUD_CYAN_HEX,
          border_rgba:   HUD_CYAN_RGBA,
          conf_bar_hex:  HUD_CYAN_HEX,
          conf_bar_rgba: HUD_CYAN_RGBA,
          ent_bar_hex:   HUD_MAGENTA_HEX,
          ent_bar_rgba:  HUD_MAGENTA_RGBA,
          show_bars:     false,
          conf_value:    nil,
          ent_value:     nil,
          conf_ratio:    0.0,
          ent_ratio:     0.0,
          conf_text:     nil,
          ent_text:      nil,
          conf_ticks:    ticks,
          glitch:        false,
          desync_turns:  0
        }
      end

      desynced = tracker.desynced?

      if !detailed
        b_hex, b_rgba = desynced ? [HUD_MAGENTA_HEX, HUD_MAGENTA_RGBA] : [HUD_CYAN_HEX, HUD_CYAN_RGBA]
        return {
          visible:       true,
          mode:          :minimal,
          detailed:      false,
          state:         tracker.state_name,
          status_text:   MINIMAL_INDICATOR_TEXT,
          bg_hex:        HUD_BG_HEX,
          bg_rgba:       HUD_BG_RGBA,
          border_hex:    b_hex,
          border_rgba:   b_rgba,
          conf_bar_hex:  HUD_CYAN_HEX,
          conf_bar_rgba: HUD_CYAN_RGBA,
          ent_bar_hex:   HUD_MAGENTA_HEX,
          ent_bar_rgba:  HUD_MAGENTA_RGBA,
          show_bars:     false,
          conf_value:    nil,
          ent_value:     nil,
          conf_ratio:    0.0,
          ent_ratio:     0.0,
          conf_text:     nil,
          ent_text:      nil,
          conf_ticks:    ticks,
          glitch:        desynced,
          desync_turns:  tracker.desync_turns
        }
      end

      conf_val = ProtocoloCero.clamp(
        tracker.prediction_confidence.to_i,
        ProtocoloCero::MIN_CONFIDENCE,
        ProtocoloCero::MAX_CONFIDENCE
      )
      ent_val = ProtocoloCero.clamp(
        tracker.entropy.to_i,
        ProtocoloCero::MIN_ENTROPY,
        ProtocoloCero::MAX_ENTROPY
      )

      b_hex, b_rgba = if desynced
                        [HUD_MAGENTA_HEX, HUD_MAGENTA_RGBA]
                      elsif tracker.high_confidence?
                        [HUD_CYAN_HEX, HUD_CYAN_RGBA]
                      else
                        [HUD_AMBER_HEX, HUD_AMBER_RGBA]
                      end

      {
        visible:       true,
        mode:          :full,
        detailed:      true,
        state:         tracker.state_name,
        status_text:   hud_status_label(tracker),
        bg_hex:        HUD_BG_HEX,
        bg_rgba:       HUD_BG_RGBA,
        border_hex:    b_hex,
        border_rgba:   b_rgba,
        conf_bar_hex:  HUD_CYAN_HEX,
        conf_bar_rgba: HUD_CYAN_RGBA,
        ent_bar_hex:   HUD_MAGENTA_HEX,
        ent_bar_rgba:  HUD_MAGENTA_RGBA,
        show_bars:     true,
        conf_value:    conf_val,
        ent_value:     ent_val,
        conf_ratio:    conf_val / 100.0,
        ent_ratio:     ent_val / 100.0,
        conf_text:     "#{conf_val}%",
        ent_text:      "#{ent_val}%",
        conf_ticks:    ticks,
        glitch:        desynced,
        desync_turns:  tracker.desync_turns
      }
    end

    # Dibuja el estado del HUD sobre un Bitmap real (210x44 px).
    def render_hud_bitmap(bmp, state)
      return false if !bmp || (bmp.respond_to?(:disposed?) && bmp.disposed?)
      bmp.clear
      return false if !state || !state[:visible]

      configure_hud_font(bmp)

      w            = bmp.width
      h            = bmp.height
      bg_color     = Color.new(*state[:bg_rgba])
      border_color = Color.new(*state[:border_rgba])
      cyan_color   = Color.new(*HUD_CYAN_RGBA)
      amber_color  = Color.new(*HUD_AMBER_RGBA)
      mag_color    = Color.new(*HUD_MAGENTA_RGBA)
      shadow_color = Color.new(4, 7, 12, 235)

      if state[:mode] == :minimal
        bw = [MINIMAL_BADGE_W, w].min
        bh = [MINIMAL_BADGE_H, h].min
        bx = w - bw
        by = 0

        bmp.fill_rect(bx + 1, by + 1, bw - 2, bh - 2, bg_color)
        draw_frame_outline(bmp, bx, by, bw, bh, border_color)
        bmp.fill_rect(bx + 1, by + 1, 2, bh - 2, border_color)
        bmp.fill_rect(bx + 16, by, 20, 1, cyan_color) if state[:glitch]
        bmp.fill_rect(bx + 7, by + 9, 4, 4, border_color)
        draw_hud_text(bmp, state[:status_text], bx + bw - 8, by + 6, :right, border_color, shadow_color)
        return true
      end

      # Fondo oscuro translúcido (#0B1018, alpha 215) + marco neón cyberpunk
      bmp.fill_rect(1, 1, w - 2, h - 2, bg_color)
      draw_frame_outline(bmp, 0, 0, w, h, border_color)
      bmp.fill_rect(1, 1, 2, h - 2, border_color)
      bmp.fill_rect(0, 0, 6, 2, border_color)
      bmp.fill_rect(w - 6, h - 2, 6, 2, border_color)

      if state[:glitch]
        # Acentos glitch de desincronización (magenta #FF2A85 + cortes cian #00E5FF)
        bmp.fill_rect(20, 0, 22, 1, cyan_color)
        bmp.fill_rect(w - 50, h - 1, 26, 1, cyan_color)
        bmp.fill_rect(1, 15, 2, 6, cyan_color)
      end

      text_light   = Color.new(236, 246, 255, 255)
      text_muted   = Color.new(148, 176, 200, 255)
      divider_col  = Color.new(28, 42, 60, 210)
      track_border = Color.new(34, 49, 70, 240)
      track_bg     = Color.new(18, 26, 38, 240)
      conf_sheen   = Color.new(140, 246, 255, 220)
      ent_sheen    = Color.new(255, 140, 188, 220)

      # Cabecera compacta: LED + identificador VISOR + etiqueta de estado
      bmp.fill_rect(7, 7, 4, 4, border_color)
      draw_hud_text(bmp, "VISOR", 14, 6, :left, text_muted, shadow_color)
      draw_hud_text(bmp, state[:status_text], w - 6, 6, :right, border_color, shadow_color)
      bmp.fill_rect(6, 17, w - 12, 1, divider_col)

      # Fila 1: CONF (barra cian #00E5FF + marcas en 25% y 60% + porcentaje)
      draw_hud_text(bmp, "CONF", 6, 18, :left, cyan_color, shadow_color)
      bmp.fill_rect(BAR_X, CONF_BAR_Y, BAR_OUTER_W, BAR_OUTER_H, track_border)
      bmp.fill_rect(BAR_X + 1, CONF_BAR_Y + 1, BAR_INNER_W, BAR_INNER_H, track_bg)
      conf_fill_w = (BAR_INNER_W * state[:conf_ratio].to_f).round
      if conf_fill_w > 0
        bmp.fill_rect(BAR_X + 1, CONF_BAR_Y + 1, conf_fill_w, BAR_INNER_H, cyan_color)
        bmp.fill_rect(BAR_X + 1, CONF_BAR_Y + 1, conf_fill_w, 1, conf_sheen)
      end
      Array(state[:conf_ticks]).each_with_index do |tick_ratio, idx|
        tick_x   = BAR_X + 1 + (BAR_INNER_W * tick_ratio.to_f).round
        tick_col = (idx == 0) ? mag_color : amber_color
        bmp.fill_rect(tick_x, CONF_BAR_Y - 1, 1, BAR_OUTER_H + 2, tick_col)
      end
      draw_hud_text(bmp, state[:conf_text], w - 6, 18, :right, text_light, shadow_color)

      # Fila 2: ENT (barra magenta neón #FF2A85 de 0 a 100% + porcentaje)
      draw_hud_text(bmp, "ENT", 6, 30, :left, mag_color, shadow_color)
      bmp.fill_rect(BAR_X, ENT_BAR_Y, BAR_OUTER_W, BAR_OUTER_H, track_border)
      bmp.fill_rect(BAR_X + 1, ENT_BAR_Y + 1, BAR_INNER_W, BAR_INNER_H, track_bg)
      ent_fill_w = (BAR_INNER_W * state[:ent_ratio].to_f).round
      if ent_fill_w > 0
        bmp.fill_rect(BAR_X + 1, ENT_BAR_Y + 1, ent_fill_w, BAR_INNER_H, mag_color)
        bmp.fill_rect(BAR_X + 1, ENT_BAR_Y + 1, ent_fill_w, 1, ent_sheen)
      end
      draw_hud_text(bmp, state[:ent_text], w - 6, 30, :right, text_light, shadow_color)
      true
    end

    def configure_hud_font(bmp)
      if Kernel.respond_to?(:pbSetTinyFont, true)
        pbSetTinyFont(bmp)
      elsif Kernel.respond_to?(:pbSetSmallFont, true)
        pbSetSmallFont(bmp)
      elsif bmp.respond_to?(:font) && bmp.font
        bmp.font.size = 15 if bmp.font.respond_to?(:size=)
      end
    end

    def draw_frame_outline(bmp, x, y, w, h, color)
      bmp.fill_rect(x, y, w, 1, color)
      bmp.fill_rect(x, y + h - 1, w, 1, color)
      bmp.fill_rect(x, y + 1, 1, h - 2, color)
      bmp.fill_rect(x + w - 1, y + 1, 1, h - 2, color)
    end

    def draw_hud_text(bmp, text, x, y, align, base_color, shadow_color = nil)
      str = text.to_s
      return if str.empty?
      size   = bmp.text_size(str)
      text_w = size.width + 2
      text_h = size.height
      draw_x = case align
               when :right, 1  then x - size.width
               when :center, 2 then x - (size.width / 2)
               else x
               end
      if shadow_color && shadow_color.alpha > 0
        bmp.font.color = shadow_color
        bmp.draw_text(draw_x + 1, y + 1, text_w, text_h, str, 0)
      end
      if base_color && base_color.alpha > 0
        bmp.font.color = base_color
        bmp.draw_text(draw_x, y, text_w, text_h, str, 0)
      end
    end

    def report_battle_start(battle)
      return if !battle&.oracle_active?
      tracker = battle.oracle_tracker
      if ProtocoloCero.telemetry_enabled?
        battle.pbDisplay(_INTL("[VISOR] Enlace táctico interceptado. {1}", format_status(tracker)))
      else
        battle.pbDisplay(_INTL("[ORÁCULO] El modelo predictivo del rival está analizando tus patrones."))
      end
    end

    def report_delta(battle, entropy_delta, confidence_delta, reason = nil)
      return if !battle&.oracle_active?
      return if !ProtocoloCero.telemetry_enabled?
      tracker = battle.oracle_tracker

      if reason == :predictable_repeat && confidence_delta > 0
        battle.pbDisplay(_INTL("[VISOR] Patrón repetitivo detectado. Confianza +{1}% ({2}%).",
                               confidence_delta, tracker.prediction_confidence))
        return
      end

      parts = []
      if entropy_delta != 0
        sign = entropy_delta > 0 ? "+" : ""
        parts.push("Entropía #{sign}#{entropy_delta}%")
      end
      if confidence_delta != 0
        sign = confidence_delta > 0 ? "+" : ""
        parts.push("Confianza #{sign}#{confidence_delta}%")
      end
      return if parts.empty?

      battle.pbDisplay(_INTL("[VISOR] {1} -> [CONF {2}% | ENT {3}%]",
                             parts.join(" | "), tracker.prediction_confidence, tracker.entropy))
    end

    def report_desync_triggered(battle)
      return if !battle&.oracle_active?
      tracker = battle.oracle_tracker
      battle.pbDisplay(_INTL("[ORÁCULO] ERROR DE PREDICCIÓN — RECALIBRANDO MODELO..."))
      if ProtocoloCero.telemetry_enabled?
        battle.pbDisplay(_INTL("[VISOR] DESFASE activo ({1} turnos). Factor Humano (+15% daño) habilitado.",
                               tracker.desync_turns))
      end
    end

    def report_desync_recovered(battle)
      return if !battle&.oracle_active?
      tracker = battle.oracle_tracker
      if ProtocoloCero.telemetry_enabled?
        battle.pbDisplay(_INTL("[ORÁCULO] Modelo recalibrado. Confianza restablecida al {1}%.",
                               tracker.prediction_confidence))
      else
        battle.pbDisplay(_INTL("[ORÁCULO] El modelo predictivo del rival se ha recalibrado."))
      end
    end
  end

  #-----------------------------------------------------------------------------
  # Sprite propietario de su Bitmap (evita fugas de textura al hacer dispose y
  # mantiene propiedades legibles también bajo el shim headless de tests).
  #-----------------------------------------------------------------------------
  class OracleHudSprite < (defined?(::Sprite) ? ::Sprite : Object)
    attr_reader   :hud_bitmap
    attr_reader   :last_state
    attr_reader   :render_count
    attr_accessor :last_signature

    def initialize(width, height, viewport = nil)
      super(viewport) if defined?(::Sprite)
      @hud_bitmap     = Bitmap.new(width, height)
      @hud_disposed   = false
      @hud_visible    = false
      @hud_x          = 0
      @hud_y          = 0
      @hud_z          = 0
      @hud_color      = Color.new(0, 0, 0, 0)
      @last_state     = nil
      @last_signature = nil
      @render_count   = 0
      self.bitmap     = @hud_bitmap if respond_to?(:bitmap=)
    end

    def bitmap
      b = defined?(super) ? super : nil
      b.nil? ? @hud_bitmap : b
    end

    def visible
      v = defined?(super) ? super : nil
      v.nil? ? @hud_visible : v
    end

    def visible=(val)
      @hud_visible = !!val
      super(val) if defined?(super)
    end

    def x
      v = defined?(super) ? super : nil
      v.nil? ? @hud_x : v
    end

    def x=(val)
      @hud_x = val.to_i
      super(@hud_x) if defined?(super)
    end

    def y
      v = defined?(super) ? super : nil
      v.nil? ? @hud_y : v
    end

    def y=(val)
      @hud_y = val.to_i
      super(@hud_y) if defined?(super)
    end

    def z
      v = defined?(super) ? super : nil
      v.nil? ? @hud_z : v
    end

    def z=(val)
      @hud_z = val.to_i
      super(@hud_z) if defined?(super)
    end

    def color
      c = defined?(super) ? super : nil
      c.nil? ? @hud_color : c
    end

    def color=(val)
      @hud_color = val
      super(val) if defined?(super)
    end

    def refresh_with_state(state, force: false)
      return false if disposed? || !@hud_bitmap || @hud_bitmap.disposed?
      sig = [
        state[:visible], state[:mode], state[:status_text],
        state[:border_hex], state[:conf_value], state[:ent_value],
        state[:glitch], state[:desync_turns]
      ]
      if !force && @last_signature == sig
        self.visible = !!state[:visible]
        return false
      end
      @last_signature = sig
      @last_state     = state
      if state[:visible]
        ProtocoloCero::Telemetry.render_hud_bitmap(@hud_bitmap, state)
        @render_count += 1
        self.visible = true
      else
        @hud_bitmap.clear
        self.visible = false
      end
      true
    end

    def disposed?
      @hud_disposed || (defined?(super) ? (super rescue true) : false)
    end

    def dispose
      return if @hud_disposed
      @hud_disposed   = true
      @last_signature = nil
      if @hud_bitmap && !@hud_bitmap.disposed?
        @hud_bitmap.dispose
      end
      super if defined?(super)
    end
  end

  #-----------------------------------------------------------------------------
  # Hooks de HUD cyberpunk sobre Battle::Scene (512x384 4:3, PC y Android).
  # Nota geométrica verificada en 031_Scene/007_Battle_Scene_Objects.rb:
  # El databox enemigo ocupa la esquina superior izquierda (x=-16..244, y=36..118
  # en individuales; x=-4..256, y=2..163 en dobles) y el menú táctil inferior
  # ocupa y=288..384. La esquina superior derecha (x=296..506, y=4..48, 210x44,
  # z=200) queda 100% libre en combates individuales, dobles y triples.
  #-----------------------------------------------------------------------------
  module SceneTelemetryHooks
    HUD_SPRITE_KEY = "oracleTelemetry"
    HUD_WIDTH      = 210
    HUD_HEIGHT     = 44
    HUD_MARGIN_X   = 6
    HUD_MARGIN_Y   = 4
    HUD_Z          = 200

    def pbInitSprites
      super
      pbCreateOracleTelemetrySprite
    end

    def pbRefresh
      super
      pbRefreshOracleTelemetry
    end

    def pbRefreshEverything
      super
      pbRefreshOracleTelemetry(force: true)
    end

    def pbDisposeSprites
      pbDisposeOracleTelemetrySprite
      super
    end

    def pbEndBattle(result)
      super
    ensure
      pbDisposeOracleTelemetrySprite
    end

    def pbRefreshOracleTelemetry(force: false)
      return if !@battle || !@sprites
      sprite = @sprites[HUD_SPRITE_KEY]
      if !@battle.oracle_active?
        sprite.visible = false if sprite && !sprite.disposed?
        return
      end
      if !sprite || sprite.disposed?
        pbCreateOracleTelemetrySprite
        return
      end
      state = ProtocoloCero::Telemetry.hud_state(@battle.oracle_tracker)
      sprite.refresh_with_state(state, force: force)
    rescue StandardError
      # Nunca permitir que el HUD visual interrumpa el combate en shims mínimos
      nil
    end

    def pbDisposeOracleTelemetrySprite
      return if !@sprites
      sprite = @sprites.delete(HUD_SPRITE_KEY)
      sprite.dispose if sprite && !sprite.disposed?
    rescue StandardError
      nil
    end

    private

    def pbCreateOracleTelemetrySprite
      return if !@battle&.oracle_active?
      return if !@viewport || !@sprites
      return if !defined?(Sprite) || !defined?(Bitmap)
      if defined?(pbDisposed?)
        return if pbDisposed?(@viewport)
      elsif @viewport.respond_to?(:disposed?) && @viewport.disposed?
        return
      end

      screen_w = (defined?(Graphics) && Graphics.respond_to?(:width)) ? Graphics.width : 512
      return if screen_w < HUD_WIDTH + (HUD_MARGIN_X * 2)

      pbDisposeOracleTelemetrySprite if @sprites[HUD_SPRITE_KEY]

      sprite = ProtocoloCero::OracleHudSprite.new(HUD_WIDTH, HUD_HEIGHT, @viewport)
      sprite.x       = [screen_w - HUD_WIDTH - HUD_MARGIN_X, HUD_MARGIN_X].max
      sprite.y       = HUD_MARGIN_Y
      sprite.z       = HUD_Z
      sprite.visible = false
      @sprites[HUD_SPRITE_KEY] = sprite

      state = ProtocoloCero::Telemetry.hud_state(@battle.oracle_tracker)
      sprite.refresh_with_state(state, force: true)
    rescue StandardError
      nil
    end
  end
end

class Battle::Scene
  prepend ProtocoloCero::SceneTelemetryHooks
end

class Battle::DebugSceneNoVisuals
  # No-op seguro para combates headless y tests sin gráficos
  def pbRefreshOracleTelemetry(*); end
  def pbDisposeOracleTelemetrySprite; end
end
