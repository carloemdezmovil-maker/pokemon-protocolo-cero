module RecargaF6
  @mtimes = {}

  def self.archivos
    return Dir.glob("Data/Scripts/**/*.rb") + Dir.glob("Plugins/**/*.rb") +
           Dir.glob("PBS/*.{txt,json}")
  end

  def self.foto
    @mtimes = {}
    archivos.each { |f| @mtimes[f] = File.mtime(f) }
  end

  def self.recargar
    cambiados = archivos.select { |f| @mtimes[f] != File.mtime(f) }
    scripts   = cambiados.select { |f| f.end_with?(".rb") }
    pbs       = cambiados.any? { |f| f.start_with?("PBS/") }
    errores   = []
    scripts.each do |f|
      echoln("[F6] Recargando #{f}")
      begin
        eval(File.read(f), TOPLEVEL_BINDING, f)
      rescue Exception => e
        errores.push("#{File.basename(f)}: #{e.message}")
      end
    end
    if pbs
      echoln("[F6] Recompilando PBS")
      begin
        FileLineData.clear
        Compiler.compile_pbs_files
        pbClearData
      rescue Exception => e
        errores.push("PBS: #{e.message}")
      end
    end
    foto
    errores.each { |e| echoln("[F6] Error: #{e}") }
    if cambiados.empty?
      pbMessage(_INTL("F6: no hay cambios que recargar."))
    elsif errores.empty?
      pbMessage(_INTL("F6: {1} script(s) recargado(s){2}.", scripts.length, (pbs) ? _INTL(" y PBS") : ""))
    else
      pbMessage(_INTL("F6: {1} error(es). Revisa la consola.", errores.length))
    end
  end
end

RecargaF6.foto