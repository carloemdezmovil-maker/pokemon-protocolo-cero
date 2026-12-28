module Input
  USE      = C
  BACK     = B
  ACTION   = A
  JUMPUP   = X
  JUMPDOWN = Y
  SPECIAL  = Z
  AUX1     = L
  AUX2     = R
  
  unless defined?(update_KGC_ScreenCapture)
    class << Input
      alias update_KGC_ScreenCapture update
    end
  end

  def self.update
    update_KGC_ScreenCapture
    pbScreenCapture if trigger?(Input::F8)
  end
end

module Mouse
  module_function

  # Devuelve la posición del mouse con respecto a la ventana del juego.
  def getMousePos(catch_anywhere = false)
    return nil unless Input.mouse_in_window || catch_anywhere
    return Input.mouse_x, Input.mouse_y
  end
end


#===============================================================================
# GAMEPAD VIBRATION SUPPORT
# Uses MKXP's SDL-backed controller rumble API.
#===============================================================================

module PadVibration
  def self.available?
    Input::Controller.respond_to?(:rumble_available?) && Input::Controller.rumble_available?
  end

  def self.vibrate(left, right, seconds = 0.5, pad_index = 0)
    return false if $PokemonSystem.pad_vibration == 1 || pad_index != 0
    return false unless available?
    duration_ms = [(seconds.to_f * 1000).to_i, 1].max
    Input::Controller.rumble(clamp01(left), clamp01(right), duration_ms)
  end

  def self.clamp01(v)
    v = v.to_f
    return 0.0 if v < 0.0
    return 1.0 if v > 1.0
    v
  end
end
