# Paso opcional de crear_release.rb; los datos del juego ya deben estar preparados.
require "json"

module AndroidApk
  module Release
    module_function

    def ask(message)
      print message
      $stdout.flush
      answer = $stdin.gets
      answer&.strip
    end

    def generate(game_root:, prepared_dir:, output:, version:, label:,
                 settings_path: File.expand_path("../android.json", __dir__))
      answer = ask("¿Generar también el APK de Android? (s/N) ")
      return nil unless answer&.match?(/\A(?:s|si|sí|y|yes)\z/i)
      base = File.join(game_root, "mkxpz-android.apk")
      unless File.file?(base)
        puts "Se omite Android: falta #{base}. Viene con La Base de Sky: cópialo de nuevo desde la base."
        return nil
      end
      begin
        require_relative "../android_apk"
      rescue LoadError => error
        warn "Se omite Android: falta una biblioteca estándar de Ruby (#{error.message})."
        return nil
      end
      settings = File.file?(settings_path) ? JSON.parse(File.read(settings_path, encoding: "UTF-8")) : {}
      raise Error, "#{settings_path} debe contener un objeto JSON." unless settings.is_a?(Hash)
      unless settings.key?("applicationId")
        loop do
          id = ask("applicationId del juego (ejemplo: com.autor.mijuego; conservar para las actualizaciones): ")
          raise Error, "Entrada cancelada; no se genera el APK." unless id
          if APPLICATION_ID.match?(id)
            settings["applicationId"] = id
            break
          end
          puts "Identificador no válido: al menos dos segmentos, cada uno empieza por una letra; solo letras ASCII, números y _."
        end
      end
      unless settings.key?("icon")
        settings["icon"] = ask("Icono PNG cuadrado (ruta relativa al juego o absoluta; Intro usa el icono base): ")
      end
      unless settings["applicationId"].is_a?(String) && APPLICATION_ID.match?(settings["applicationId"]) && settings["icon"].is_a?(String)
        raise Error, "applicationId o icon no válidos en #{settings_path}."
      end
      previous = settings.fetch("versionCode", 0)
      unless previous.is_a?(Integer) && (0...2_100_000_000).cover?(previous)
        raise Error, "versionCode no válido en #{settings_path}."
      end
      settings["versionCode"] = previous + 1
      icon = settings["icon"].empty? ? nil : File.expand_path(settings["icon"], game_root)
      AndroidApk.png_icon(icon) if icon
      # Reserva el código antes de generar: un fallo puede dejar un hueco, nunca reutiliza un código ya entregado.
      Tempfile.create(["android-settings-", ".json"], File.dirname(settings_path), binmode: true) do |file|
        file.write(JSON.pretty_generate(settings) + "\n")
        file.flush
        file.fsync
        file.close
        File.rename(file.path, settings_path)
      end
      puts "Generando APK Android #{settings['applicationId']} (versionCode #{settings['versionCode']})."
      AndroidApk.build(base_apk: base, game_dir: prepared_dir, output: output,
                      application_id: settings["applicationId"], label: label, version_code: settings["versionCode"],
                      version_name: version, icon: icon, key_path: File.join(File.dirname(settings_path), "keys/android.pem"))
      puts "APK Android creado: #{output}"
      output
    rescue StandardError => error
      warn "Se omite Android: #{error.message}"
      nil
    end
  end
end
