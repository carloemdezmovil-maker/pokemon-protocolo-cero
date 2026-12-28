# Depurador de Ruby para VS Code (gema `debug`, protocolo DAP).
# Lo carga el script Main (Data/Scripts.rxdata) solo si existe la variable de
# entorno LBDS_DEBUG o el archivo Debugger/enabled (así funciona al lanzar el
# juego desde Maker Studio). Valores (variable, o contenido del archivo):
#   LBDS_DEBUG=1     el juego arranca y el depurador se puede conectar cuando quieras
#   LBDS_DEBUG=wait  el juego espera a que VS Code se conecte (para breakpoints de arranque)
#   off o 0          desactivado (así lo deja el mod de Maker Studio sin borrar el archivo)
# Puerto: LBDS_DEBUG_PORT (por defecto 12345), solo en 127.0.0.1.

module LBDSDebugger
  DEFAULT_PORT = "12345"

  # El juego arranca con $DEBUG activo y Ruby imprime cada excepción capturada con
  # rescue, también las internas del depurador (rbconfig, evaluar nombres al pasar
  # el ratón), las expresiones fallidas de la consola o del panel Watch, y avisa de variables sin usar en la gema. Este filtro descarta solo
  # esas líneas.
  class StderrFilter
    NOISE = %r{\A(?:Exception `[\w:]+' at (?:[^\n]*[/\\]Debugger[/\\]lib[/\\]|\(DEBUG CONSOLE\))|[^\n]*[/\\]Debugger[/\\]lib[/\\][^\n]*: warning: )}

    def initialize(io)
      @io = io
    end

    def write(*args)
      text = args.join
      return text.bytesize if text.b.match?(NOISE)
      @io.write(text)
    end

    def method_missing(name, *args, &block)
      @io.send(name, *args, &block)
    end

    def respond_to_missing?(name, include_private = false)
      @io.respond_to?(name, include_private)
    end
  end

  def self.start
    mode = ENV["LBDS_DEBUG"] || File.read(File.join(__dir__, "enabled")).strip
    return if ["off", "0"].include?(mode.downcase)
    if !System.respond_to?(:load_debug_ext)
      warn("[Debugger] Este ejecutable no incluye el depurador. Usa un mkxp compilado con use_debugger=true.")
      return
    end
    $LOAD_PATH.unshift(File.join(__dir__, "lib"))
    ENV["RUBY_DEBUG_HOST"] = "127.0.0.1"
    ENV["RUBY_DEBUG_PORT"] = ENV["LBDS_DEBUG_PORT"] || DEFAULT_PORT
    # Ruta real de la carpeta del juego: los scripts se evalúan con ruta absoluta
    # para que los breakpoints de VS Code coincidan (ver Main y PluginManager).
    $lbds_debug = File.realpath(".")
    $stderr = StderrFilter.new($stderr)
    require(mode == "wait" ? "debug/open" : "debug/open_nonstop")
  rescue Exception => e
    $lbds_debug = nil
    warn("[Debugger] No se pudo iniciar: #{e.class}: #{e.message}")
  end
end

LBDSDebugger.start
