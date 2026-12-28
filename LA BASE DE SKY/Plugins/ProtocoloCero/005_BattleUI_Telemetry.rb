#===============================================================================
# Pokémon: Protocolo Cero — Telemetría de combate y HUD opcional seguro
#===============================================================================
module ProtocoloCero
  module Telemetry
    module_function

    def status_label(tracker)
      return "INACTIVO" if !tracker&.active?
      return "DESFASE (#{tracker.desync_turns}t)" if tracker.desynced?
      return "ALTA PRECISIÓN" if tracker.high_confidence?
      return "CRÍTICO" if tracker.prediction_confidence <= ProtocoloCero::DESYNC_CONFIDENCE_THRESHOLD
      "INESTABLE"
    end

    def format_status(tracker)
      return "" if !tracker&.active?
      sprintf("[ORÁCULO] CONF: %d%% | ENT: %d%% | %s",
              tracker.prediction_confidence, tracker.entropy, status_label(tracker))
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
  # HUD minimalista cyberpunk para Battle::Scene (100% seguro en headless y Android)
  #-----------------------------------------------------------------------------
  module SceneTelemetryHooks
    HUD_SPRITE_KEY = "oracleTelemetry"
    HUD_WIDTH      = 212
    HUD_HEIGHT     = 34
    HUD_Z          = 190

    def pbInitSprites
      super
      pbCreateOracleTelemetrySprite
    end

    def pbRefreshOracleTelemetry
      return if !@battle || !@sprites
      sprite = @sprites[HUD_SPRITE_KEY]
      if !@battle.oracle_active? || !ProtocoloCero.telemetry_enabled?
        sprite.visible = false if sprite && !sprite.disposed?
        return
      end
      pbCreateOracleTelemetrySprite if !sprite || sprite.disposed?
      sprite = @sprites[HUD_SPRITE_KEY]
      return if !sprite || sprite.disposed? || !sprite.bitmap || sprite.bitmap.disposed?

      tracker = @battle.oracle_tracker
      bmp = sprite.bitmap
      bmp.clear

      # Marco cyberpunk minimalista (fondo oscuro translúcido + borde neón según estado)
      bg_color     = Color.new(10, 16, 26, 210)
      border_color = if tracker.desynced?
                       Color.new(255, 72, 96, 255)    # Rojo alerta en DESFASE
                     elsif tracker.high_confidence?
                       Color.new(0, 224, 255, 255)    # Cian ORÁCULO en Alta Confianza
                     else
                       Color.new(255, 196, 48, 255)   # Ámbar en estado inestable
                     end
      bmp.fill_rect(0, 0, HUD_WIDTH, HUD_HEIGHT, border_color)
      bmp.fill_rect(1, 1, HUD_WIDTH - 2, HUD_HEIGHT - 2, bg_color)

      pbSetSmallFont(bmp) if respond_to?(:pbSetSmallFont, true) || defined?(pbSetSmallFont)
      text_color   = Color.new(232, 244, 255)
      shadow_color = Color.new(16, 24, 36)
      line1 = sprintf("ORÁCULO  %s", ProtocoloCero::Telemetry.status_label(tracker))
      line2 = sprintf("CONF %3d%%   ENT %3d%%", tracker.prediction_confidence, tracker.entropy)
      pbDrawTextPositions(bmp, [
        [line1, 8, 2,  0, border_color, shadow_color],
        [line2, 8, 16, 0, text_color,   shadow_color]
      ])
      sprite.visible = true
    rescue StandardError
      # Nunca permitir que el HUD visual interrumpa el combate en dispositivos/shims mínimos
      nil
    end

    private

    def pbCreateOracleTelemetrySprite
      return if !@battle&.oracle_active? || !ProtocoloCero.telemetry_enabled?
      return if !@viewport || !@sprites
      return if !defined?(Sprite) || !defined?(Bitmap)
      screen_w = (defined?(Graphics) && Graphics.respond_to?(:width)) ? Graphics.width : 512
      return if screen_w < HUD_WIDTH + 16

      sprite = Sprite.new(@viewport)
      sprite.bitmap  = Bitmap.new(HUD_WIDTH, HUD_HEIGHT)
      sprite.x       = [screen_w - HUD_WIDTH - 8, 8].max
      sprite.y       = 6
      sprite.z       = HUD_Z
      sprite.visible = false
      @sprites[HUD_SPRITE_KEY] = sprite
      pbRefreshOracleTelemetry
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
  def pbRefreshOracleTelemetry; end
end
