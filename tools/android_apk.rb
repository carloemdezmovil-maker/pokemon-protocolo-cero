# Empaqueta un juego preparado usando únicamente Ruby y un APK base de MKXP-Z.
require "digest"
require "stringio"
require "tempfile"
require_relative "android/zip"
require_relative "android/manifest"
require_relative "android/signer"

module AndroidApk
  APPLICATION_ID = /\A[a-zA-Z][a-zA-Z0-9_]*(?:\.[a-zA-Z][a-zA-Z0-9_]*)+\z/
  ICON_PATHS = %w[res/mipmap/mkxpz_game_icon.png res/mipmap-xxxhdpi-v4/mkxpz_game_icon.png].freeze
  SKIP_NAMES = %w[Game_Linux AGENTS.md CLAUDE.md skills-lock.json].freeze
  SKIP_DIRS = %w[lib64 graphify-out poke_updater MapExporter].freeze
  SKIP_EXTENSIONS = %w[.exe .dll .lnk .url .desktop .zip .apk].freeze

  module_function

  def excluded?(name, directory, root: false)
    name.start_with?(".") || SKIP_NAMES.include?(name) ||
      (directory && (SKIP_DIRS.include?(name) || (root && name == "_RELEASES"))) ||
      SKIP_EXTENSIONS.include?(File.extname(name).downcase) || name.end_with?(".makerstudio")
  end

  def game_files(root, relative = "", ancestors = [])
    directory = File.join(root, relative)
    real = File.realpath(directory)
    raise Error, "Enlace circular en el juego: #{directory}" if ancestors.include?(real)
    ancestors = ancestors + [real]
    Dir.children(directory).flat_map do |name|
      path = File.join(directory, name)
      is_directory = File.directory?(path)
      next [] if excluded?(name, is_directory, root: relative.empty?)
      unless name.valid_encoding? && !name.include?("\\") && !name.include?("\0")
        raise Error, "Nombre de archivo no válido para Android: #{path.inspect}"
      end
      child = relative.empty? ? name : "#{relative}/#{name}"
      if is_directory
        game_files(root, child, ancestors)
      else
        raise Error, "No es un archivo regular: #{path}" unless File.file?(path)
        raise Error, "Archivo de 4 GB o más: #{path}" if File.size(path) >= UINT32_MAX
        [[child, path]]
      end
    end
  end

  def png_icon(path)
    raise Error, "El icono PNG supera 16 MB." if File.size(path) > 16 * BUFFER_SIZE
    data = File.binread(path)
    unless data.start_with?("\x89PNG\r\n\x1a\n".b) && data.bytesize >= 33 && data.byteslice(12, 4) == "IHDR"
      raise Error, "El icono debe ser un PNG cuadrado (se recomienda 192×192)."
    end
    width, height = data.byteslice(16, 8).unpack("NN")
    raise Error, "El icono PNG debe ser cuadrado y medir entre 1 y 4096 px." unless width == height && (1..4096).cover?(width)
    offset = 8
    image_data = false
    ended = false
    while offset < data.bytesize
      raise Error, "Icono PNG truncado." if offset + 12 > data.bytesize
      size = data.byteslice(offset, 4).unpack1("N")
      type = data.byteslice(offset + 4, 4)
      raise Error, "Chunk PNG fuera del archivo." if offset + 12 + size > data.bytesize
      content = data.byteslice(offset + 4, size + 4)
      crc = data.byteslice(offset + 8 + size, 4).unpack1("N")
      raise Error, "CRC incorrecto en el icono PNG." unless Zlib.crc32(content) == crc
      image_data ||= type == "IDAT" && size.positive?
      offset += 12 + size
      if type == "IEND"
        ended = size.zero? && offset == data.bytesize
        break
      end
    end
    raise Error, "El icono PNG no contiene una imagen completa." unless image_data && ended
    # ponytail: Android escala el mismo PNG en ambas densidades; usar variantes si se necesita más nitidez.
    data
  end

  def build(base_apk:, game_dir:, output:, application_id:, label:, version_code:, version_name:,
            key_path: File.join(__dir__, "keys/android.pem"), icon: nil)
    raise Error, "applicationId no válido: usa un paquete Java con puntos." unless application_id.is_a?(String) && APPLICATION_ID.match?(application_id)
    unless version_code.is_a?(Integer) && (1..2_100_000_000).cover?(version_code)
      raise Error, "versionCode debe ser un entero entre 1 y 2100000000."
    end
    [label, version_name].each do |value|
      raise Error, "Nombre y versión deben ser texto no vacío sin NUL." unless value.is_a?(String) && value.valid_encoding? && !value.strip.empty? && !value.include?("\0")
    end
    raise Error, "No se encontró el APK base: #{base_apk}" unless File.file?(base_apk)
    raise Error, "No se encontró la carpeta preparada del juego: #{game_dir}" unless File.directory?(game_dir)
    output = File.expand_path(output)
    game_dir = File.realpath(game_dir)
    if output == File.expand_path(base_apk) || output.start_with?(game_dir + File::SEPARATOR)
      raise Error, "El APK de salida debe estar fuera del juego y ser distinto del APK base."
    end
    files = game_files(game_dir).sort_by { |relative, _| "game/#{relative}".b }
    raise Error, "La carpeta del juego está vacía." if files.empty?
    icon_data = png_icon(icon) if icon && !icon.empty?
    FileUtils.mkdir_p(File.dirname(output))
    File.open(base_apk, "rb") do |source|
      base = Zip::Reader.new(source)
      names = base.entries.map(&:name)
      raise Error, "El APK base ya contiene un juego." if names.any? { |name| name.start_with?("assets/game/") || name == "assets/game.version" }
      unless names.include?("AndroidManifest.xml") && (ICON_PATHS - names).empty?
        raise Error, "APK base incompatible: faltan el manifest o los iconos de ruta fija."
      end
      if base.entries.any? { |entry| entry.name.match?(%r{\Alib/[^/]+/[^/]+\.so\z}) && entry.method != 0 }
        raise Error, "Las bibliotecas del APK base deben estar sin comprimir."
      end
      manifest_entry = base.entries.find { |entry| entry.name == "AndroidManifest.xml" }
      manifest = Manifest.rewrite(base.data(manifest_entry), application_id: application_id, label: label,
                                  version_code: version_code, version_name: version_name)
      key, certificate = Signer.identity(key_path)
      Tempfile.create(["mkxpz-unsigned-", ".apk"], File.dirname(output), binmode: true) do |unsigned|
        writer = Zip::Writer.new(unsigned)
        base.entries.each do |entry|
          # Descarta la firma JAR anterior; v2 se encuentra fuera de las entradas ZIP.
          next if entry.name.match?(%r{\AMETA-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))\z}i)
          if entry.name == "AndroidManifest.xml"
            writer.add(entry.name, StringIO.new(manifest), stored: true)
          elsif icon_data && ICON_PATHS.include?(entry.name)
            writer.add(entry.name, StringIO.new(icon_data), stored: true)
          else
            base.copy(entry, writer)
          end
        end
        marker = Digest::SHA256.new
        files.each do |relative, path|
          hash = Digest::SHA256.new
          stored = %w[graphics audio].include?(relative.split("/", 2).first.downcase)
          File.open(path, "rb") { |file| writer.add("assets/game/#{relative}", file, stored: stored, digest: hash) }
          # Igual que: sha256sum --zero game/... | sha256sum (orden LC_ALL=C).
          marker.update(hash.hexdigest + "  game/".b + relative.b + "\0".b)
        end
        writer.add("assets/game.version", StringIO.new(marker.hexdigest + "\n"))
        writer.finish
        Tempfile.create(["mkxpz-signed-", ".apk"], File.dirname(output), binmode: true) do |signed|
          Signer.sign(unsigned, signed, writer, key, certificate)
          signed.close
          File.rename(signed.path, output)
          # Tempfile crea con 0600; el APK final se lee como cualquier release.
          File.chmod(0o666 & ~File.umask, output)
        end
      end
    end
    output
  end
end
