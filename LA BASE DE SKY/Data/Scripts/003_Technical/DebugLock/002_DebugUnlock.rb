#===============================================================================
# Debug licenses (layer 2 of release debug protection).
#
# DebugUnlock.valid? returns true when debug.lic beside the executable
# has a valid Ed25519 signature, matches this game and has not
# expired. Layer 1 (003_ReleaseGuard.rb) uses this to preserve
# debug mode for licensed testers.
#
# No public key, no file or any error returns false.
# The result is cached: the license is read once per session.
#
# The license file is plain text containing key=value lines:
#
#   tester=Name
#   game=Game title
#   version=1.0.0
#   expires=2026-12-16
#   signature=BASE64
#
# The Ed25519 signature covers the preceding lines (excluding signature) in
# that exact order. tools/debug_keys.rb generates the public key.
#===============================================================================

module DebugUnlock
  # License filename beside the executable.
  LICENSE_FILE = "debug.lic".freeze
  # Canonical order of signed fields.
  SIGNED_FIELDS = %w[tester game version expires].freeze
  # Session license log filename beside the executable.
  LOG_FILE = "debug_unlock.log".freeze

  class << self
    # License path, overridden only by tests.
    attr_writer :license_path

    def license_path
      @license_path ||= File.join(Dir.pwd, LICENSE_FILE)
    end

    # Log path, overridden only by tests.
    attr_writer :log_path

    def log_path
      @log_path ||= File.join(Dir.pwd, LOG_FILE)
    end

    # True if the debug license is valid. Never raises.
    def valid?
      return @cache unless @cache.nil?
      @cache = check
    end

    # Simulate another session by clearing cached state. Tests only.
    def reset_cache!
      @cache = nil
      @log_started = false
    end

    private

    def check
      path = license_path
      return false if !File.exist?(path)
      return reject_license("El juego no tiene clave pública: ejecuta tools/debug_keys.rb publish y vuelve a generar la release.") if public_key.strip.empty?
      key = read_public_key
      return false if key.nil?
      validate(File.open(path, "rb") { |file| file.read }, key)
    rescue StandardError => error
      log_result("No se pudo leer la licencia: #{error.class}: #{error.message}")
      false
    end

    def validate(text, key)
      data = read_fields(text)
      return reject_license("La licencia no tiene los campos obligatorios.") if data.nil?
      signature = decode_signature(data["signature"])
      return reject_license("La firma no es base64 válido.") if signature.nil?
      return reject_license("La firma no coincide con la clave pública.") if !DebugEd25519.verify(key, signature, signed_data(data))
      return reject_license("La licencia es de otro juego.") if !valid_game?(data)
      return reject_license("La licencia es de otra versión del juego.") if !valid_version?(data)
      return reject_license("La licencia caducó el #{data['expires']}.") if expired?(data["expires"])
      tester = data["tester"].dup.force_encoding("UTF-8").scrub
      log_result("Licencia válida: tester=#{tester}, caduca el #{data['expires']}.")
      true
    end

    def reject_license(reason)
      log_result(reason)
      false
    end

    # Signed fields in canonical order, preserving the same bytes
    # that the tool signed.
    def signed_data(data)
      parts = []
      SIGNED_FIELDS.each do |field|
        next if !data.key?(field)
        parts << ("#{field}=".b + data[field].to_s.b)
      end
      parts.join("\n".b)
    end

    def read_fields(text)
      data = {}
      text.each_line do |line|
        line = line.chomp
        next if line.empty?
        key, value = line.split("=", 2)
        next if key.nil? || value.nil?
        data[key] = value
      end
      %w[tester game expires signature].each do |field|
        return nil if !data.key?(field)
      end
      data
    end

    def decode_signature(text)
      return nil if text.nil? || text.empty?
      text.unpack1("m0")
    rescue ArgumentError
      nil
    end

    def public_key
      return "" if !defined?(PUBLIC_KEY_PEM)
      PUBLIC_KEY_PEM.to_s
    end

    def read_public_key
      key = DebugEd25519.key_from_pem(public_key)
      log_result("La clave pública no se pudo leer: PEM Ed25519 inválido. Ejecuta tools/debug_keys.rb publish y vuelve a generar la release.") if key.nil?
      key
    rescue StandardError => error
      log_result("La clave pública no se pudo leer: #{error.message}")
      nil
    end

    def valid_game?(data)
      title = begin
        System.game_title.to_s
      rescue StandardError
        ""
      end
      return false if title.empty?
      data["game"] == title.b
    end

    def valid_version?(data)
      return true if !data.key?("version")
      return false if !defined?(Settings::GAME_VERSION)
      data["version"] == Settings::GAME_VERSION.to_s.b
    end

    # The license remains valid through the end of the expires day.
    def expired?(expires)
      parts = expires.to_s.match(/\A(\d{4})-(\d{2})-(\d{2})\z/)
      return true if parts.nil?
      now = Time.now
      date = [parts[1].to_i, parts[2].to_i, parts[3].to_i]
      today = [now.year, now.month, now.day]
      # Array has no < operator (removed in Ruby 1.9); compare with <=>.
      return true if (date <=> today) < 0
      false
    end

    # Write results to the console in debug mode and to the
    # log file. Never show messages to the player.
    def log_result(reason)
      text = "[DebugUnlock] #{reason}"
      begin
        File.open(log_path, @log_started ? "a" : "w") do |file|
          file.puts("[#{Time.now}] #{text}")
        end
        @log_started = true
      rescue StandardError
        nil
      end
      echoln(text) if respond_to?(:echoln, true)
    rescue StandardError
      nil
    end
  end
end
