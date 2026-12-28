# Genera releases jugables en _RELEASES y las comprime.
# Los scripts y las traducciones se empaquetan solo en la copia de release.
# Una es Windows y Linux juntas. La otra es solo macOS.
# En macOS, "Abrir en Mac.command" hace la primera apertura (cuarentena y firma).
#
#   ruby tools/crear_release.rb

require "fileutils"
require "find"
require "open3"
require "rbconfig"
require "zlib"
require_relative "android/release"

WINDOWS = RUBY_PLATFORM.match?(/mswin|mingw|cygwin/i)
# The game folder lives next to tools/, not inside it.
ROOT = File.expand_path("../LA BASE DE SKY", __dir__)
RELEASES_DIR = File.join(ROOT, "_RELEASES")

PLUGIN_RXDATA = File.join(ROOT, "Data/PluginScripts.rxdata")
SCRIPTS_DIR = File.join(ROOT, "Data/Scripts")
VERSION_ASSIGN = /^\s*GAME_VERSION\s*=\s*["']([^"']+)["']/
MAC_APP_ZIP = "Z-universal.app.zip"
MARYN_ENCRYPTER_DIR = File.expand_path("../../Maryn Encrypter", ROOT)

SKIP_EXT = %w[.xcf .psd .kra .pdn .log].freeze
SKIP_ROOT_FILES = %w[
  luts_log.txt
  _uniq_es_61_130.txt
  Game.rxproj
  Z-universal.app.zip
  mkxpz-android.apk
  Z-universal-macos-template.zip
  debug.lic
  debug_unlock.log
].freeze

def die(message)
  warn message
  exit 1
end

# cmd.exe en español devuelve las rutas en CP850. El script está en UTF-8.
# Sin esto, "Pokémon" en una ruta y "más" en el mensaje no se pueden juntar.
def utf8(text)
  return text unless text.is_a?(String)
  return text if text.encoding == Encoding::UTF_8 && text.valid_encoding?
  text.encode(Encoding::UTF_8, invalid: :replace, undef: :replace)
rescue Encoding::UndefinedConversionError, Encoding::InvalidByteSequenceError
  text.dup.force_encoding(Encoding::UTF_8).scrub
end

def relative_to_root(path)
  utf8(path).delete_prefix(utf8(ROOT) + File::SEPARATOR).tr("\\", "/")
end

def each_ruby_file(dir)
  return unless File.directory?(dir)
  Find.find(dir) do |path|
    next unless File.file?(path) && File.extname(path).casecmp(".rb").zero?
    yield path
  end
end

def assigned_game_version(path)
  File.read(path, encoding: "UTF-8")[VERSION_ASSIGN, 1]
rescue StandardError
  nil
end

# La base define GAME_VERSION. Si un plugin la vuelve a asignar, esa es la que vale.
# Sin plugin, se queda la de Data/Scripts.
def read_version
  base = nil
  base_from = nil
  each_ruby_file(SCRIPTS_DIR) do |path|
    version = assigned_game_version(path)
    next unless version
    base = version
    base_from = path
  end

  plugins = []
  each_ruby_file(File.join(ROOT, "Plugins")) do |path|
    version = assigned_game_version(path)
    next unless version
    plugins << [path, version]
  end

  if plugins.length == 1
    path, version = plugins[0]
    puts "Versión #{version}, tomada de #{relative_to_root(path)}"
    return version
  end
  if plugins.length > 1
    plugins.each { |path, version| puts "  #{relative_to_root(path)} = #{version}" }
    path, version = plugins.max_by { |plugin_path, _version| plugin_path }
    puts "Varios plugins asignan GAME_VERSION. Se usa #{version} de #{relative_to_root(path)}."
    return version
  end
  if base
    puts "Versión #{base}, tomada de #{relative_to_root(base_from)}"
    return base
  end
  die("No se encontró GAME_VERSION en Data/Scripts ni en Plugins.")
end

def check_debug_keys!(game_root = ROOT, keys_dir = File.expand_path("../tools/keys", game_root))
  settings = File.join(game_root, "Data/Scripts/001_Settings/002_Settings.rb")
  return unless File.file?(settings)
  return unless File.read(settings, encoding: "UTF-8").match?(/^\s*BLOCK_DEBUG_IN_RELEASE\s*=\s*true\b/)

  script = File.join(game_root, "Data/Scripts/003_Technical/DebugLock/000_DebugPublicKey.rb")
  source = File.file?(script) ? File.read(script, encoding: "UTF-8") : ""
  pem = source[/^\s*PUBLIC_KEY_PEM\s*=\s*<<[~-]PEM[^\n]*\n(.*?)^\s*PEM\s*$/m, 1] ||
        source[/^\s*PUBLIC_KEY_PEM\s*=\s*["']([^"']*)["']/, 1]
  if (pem && pem.strip.empty?) || source.empty?
    puts "Debug protegido: el juego no tiene clave pública; el debug quedará bloqueado para todos y ninguna licencia funcionará."
    puts "Para habilitar licencias: ruby tools/debug_keys.rb publish y vuelve a generar la release."
    return
  end

  begin
    require "openssl"
    public_key = OpenSSL::PKey.read(pem.to_s.lines.map(&:strip).join("\n"))
    raise "La clave pública del script no es Ed25519." unless public_key.oid == "ED25519"
    local_paths = %w[debug_private.pem debug_public.pem].map { |name| File.join(keys_dir, name) }.select { |path| File.file?(path) }
    local_paths.each do |path|
      local_key = OpenSSL::PKey.read(File.read(path))
      raise "La clave pública del script NO corresponde a #{File.basename(path)}." unless local_key.public_to_der == public_key.public_to_der
    end
    puts "Debug protegido: clave pública Ed25519 válida; #{local_paths.empty? ? 'sin claves locales para comparar' : 'coincide con las claves locales disponibles'}."
    return
  rescue StandardError, LoadError => error
    warn "\n!!! AVISO: CLAVE DE DEBUG SIN VALIDAR !!!\n#{error.message}\nLas licencias firmadas pueden no valer en esta release.\nRepara las claves con: ruby tools/debug_keys.rb publish\n"
  end
  return unless $stdin.tty?
  print "¿Continuar de todos modos? [s/N] "
  $stdout.flush
  die("Release cancelada: revisa la clave pública.") unless $stdin.gets&.strip&.match?(/\A(?:s|si|sí|y|yes)\z/i)
end

def plugin_sources_stale?
  die("Falta #{PLUGIN_RXDATA}. Abre el juego en debug para compilar los plugins y vuelve a lanzar este script.") unless File.file?(PLUGIN_RXDATA)
  compiled_at = File.mtime(PLUGIN_RXDATA)
  stale = []
  Find.find(File.join(ROOT, "Plugins")) do |path|
    next unless File.file?(path)
    base = File.basename(path)
    next unless base == "meta.txt" || File.extname(base).casecmp(".rb").zero?
    stale << path if File.mtime(path) > compiled_at
  end
  return if stale.empty?

  shown = stale.first(12).map { |path| "  " + relative_to_root(path) }
  extra = stale.length - shown.length
  shown << "  y #{extra} más" if extra.positive?
  die(<<~MSG.chomp)
    PluginScripts.rxdata está más viejo que estos archivos de Plugins:
    #{shown.join("\n")}
    Abre el juego en debug para que se recompilen y vuelve a lanzar este script.
  MSG
end

# .rb de datos que el juego abre por nombre (por ejemplo trainers_custom.rb).
# Los scripts del plugin van compilados en PluginScripts.rxdata y no se copian.
def referenced_data_scripts
  @referenced_data_scripts ||= begin
    names = {}
    [SCRIPTS_DIR, File.join(ROOT, "Plugins")].each do |dir|
      each_ruby_file(dir) do |path|
        File.read(path, encoding: "UTF-8").scan(/["']([^"']+\.rb)["']/) do |match|
          names[File.basename(match[0])] = true
        end
      rescue StandardError
        next
      end
    end
    names
  end
end

def plugin_data_file?(rel)
  base = File.basename(rel)
  return false if base.start_with?(".")
  ext = File.extname(base).downcase
  return false if ext == ".txt" && base.casecmp("meta.txt").zero?
  return true if ext == ".json" || ext == ".txt"
  return false unless ext == ".rb" && referenced_data_scripts[base]
  !File.file?(File.join(ROOT, File.dirname(rel), "meta.txt"))
end

def contains_plugin_data?(dir)
  Dir.children(dir).any? do |name|
    child = File.join(dir, name)
    rel = relative_to_root(child)
    File.directory?(child) ? contains_plugin_data?(child) : plugin_data_file?(rel)
  end
end

def plugin_kept?(rel)
  full = File.join(ROOT, rel)
  return plugin_data_file?(rel) if File.file?(full)
  return true if rel == "Plugins"
  return false unless File.directory?(full)
  contains_plugin_data?(full)
end

def excluded?(rel)
  rel = rel.tr("\\", "/")
  base = File.basename(rel)
  return true if base == "desktop.ini" || base == "Thumbs.db"
  return true if SKIP_EXT.include?(File.extname(base).downcase)
  return true if SKIP_ROOT_FILES.include?(rel)
  return true if rel.match?(/\AGame_.*\.rxdata\z/i)
  return true if rel.match?(/\AText_/)
  return true if %w[_RELEASES _de_tmp PBS Saves .git Debugger graphify-out 0\ RELEASE].any? { |dir| rel == dir || rel.start_with?(dir + "/") }
  return true if rel == "Data/Scripts" || rel.start_with?("Data/Scripts/")
  return true if rel == "Data/ScriptsBackup.rxdata"
  return true if rel == "pokes_layout/backup" || rel.start_with?("pokes_layout/backup/")
  if rel == "Plugins" || rel.start_with?("Plugins/")
    return false if plugin_kept?(rel)
    return true
  end
  false
end

def show_progress(done, total)
  width = 32
  filled = total.zero? ? 0 : done * width / total
  bar = ("#" * filled) + ("-" * (width - filled))
  $stdout.print(format("\r  [%s] %d/%d", bar, done, total).ljust(64))
  $stdout.flush
end

def collect_files(root, rel = "", list = nil, &skip)
  list ||= []
  dir = rel.empty? ? root : File.join(root, rel)
  Dir.children(dir).each do |name|
    name = utf8(name)
    child_rel = rel.empty? ? name : "#{rel}/#{name}"
    source = File.join(root, child_rel)
    next if skip && skip.call(child_rel, source)
    if File.directory?(source)
      collect_files(root, child_rel, list, &skip)
    else
      list << [child_rel, source]
    end
  end
  list
end

def copy_files(pairs, destination_root)
  total = pairs.length
  show_progress(0, total) unless total.zero?
  pairs.each_with_index do |(rel, source), index|
    target = File.join(destination_root, rel)
    FileUtils.mkdir_p(File.dirname(target))
    FileUtils.cp(source, target)
    show_progress(index + 1, total)
  end
  $stdout.puts unless total.zero?
  total
end

def copy_project(destination)
  files = collect_files(ROOT) { |rel, _source| excluded?(rel) }
  copy_files(files, destination)
end


def filename_to_id(filename)
  filename = filename.encode("UTF-8", invalid: :replace, undef: :replace, replace: "?")
  filename[/^[^_]*_(\d+)/] ? $1.to_i : 0
end

def filename_to_title(filename)
  filename = filename.encode("UTF-8", invalid: :replace, undef: :replace, replace: "?")
  title = File.basename(filename, File.extname(filename)).split("_", 2).last || "unnamed"
  title = title.strip
  title.empty? ? "unnamed" : title
end

def aggregate_scripts(path, scripts, level = 0)
  files = []
  folders = []
  Dir.foreach(path) do |entry|
    next if entry == "." || entry == ".."
    full = File.join(path, entry)
    File.directory?(full) ? folders << entry : files << entry
  end

  file_id = 0
  files.sort.each do |file|
    file_id = [file_id + 1, filename_to_id(file)].max
    content = File.open(File.join(path, file), "rb:UTF-8") { |handle| handle.read }
    scripts << [rand(999_999), filename_to_title(file), Zlib::Deflate.deflate(content)]
  end

  folders.sort.each do |folder|
    scripts << [rand(999_999), "==================", Zlib::Deflate.deflate("")] if level.zero?
    scripts << [rand(999_999), "[[ #{filename_to_title(folder)} ]]", Zlib::Deflate.deflate("")]
    aggregate_scripts(File.join(path, folder), scripts, level + 1)
  end
end

def pack_scripts(release_root)
  die("Falta #{SCRIPTS_DIR}. No se puede armar Scripts.rxdata.") unless File.directory?(SCRIPTS_DIR)
  scripts = []
  aggregate_scripts(SCRIPTS_DIR, scripts)
  die("Data/Scripts no tiene scripts para empaquetar.") if scripts.empty?
  # Keep this marker in sync with tools/scripts_combine.rb (standalone script).
  scripts.unshift([rand(999_999), "RELEASE_BUILD", Zlib::Deflate.deflate("RELEASE_BUILD = true\n")])
  target = File.join(release_root, "Data/Scripts.rxdata")
  FileUtils.mkdir_p(File.dirname(target))
  File.binwrite(target, Marshal.dump(scripts))
  puts "Scripts empaquetados en la release (#{scripts.length} secciones)."
end

def validate_release_inputs!
  required_files = %w[Game.ini Game.exe Game_Linux Z-universal.app.zip Data/PluginScripts.rxdata]
  missing = required_files.reject { |rel| File.file?(File.join(ROOT, rel)) }
  missing << "Data/Scripts" unless File.directory?(SCRIPTS_DIR) && !Dir.empty?(SCRIPTS_DIR)
  unless WINDOWS
    missing << "comando zip" unless system("zip", "-v", out: File::NULL, err: File::NULL)
    missing << "comando unzip" unless system("unzip", "-v", out: File::NULL, err: File::NULL)
  end
  die("Faltan requisitos para crear la release:\n  #{missing.join("\n  ")}") unless missing.empty?
end

def write_pu_config(version)
  path = File.join(ROOT, "pu_config")
  unless File.file?(path)
    puts "Aviso: no hay pu_config en el proyecto, no se escribe la versión."
    return
  end
  text = File.binread(path).force_encoding(Encoding::UTF_8)
  line = "CURRENT_GAME_VERSION=#{version}"
  newline = text.include?("\r\n") ? "\r\n" : "\n"
  if text.sub!(/^CURRENT_GAME_VERSION\s*=[^\r\n]*/, line)
    puts "pu_config del proyecto actualizado a #{version}."
  else
    text += newline unless text.end_with?("\n")
    text += "#{line}#{newline}"
    puts "pu_config del proyecto no tenía CURRENT_GAME_VERSION. Añadida #{version}."
  end
  File.binwrite(path, text.b)
end


MAC_LAUNCHER = "Abrir en Mac.command"

def mac_launcher_script
  <<~'SH'.gsub("\r\n", "\n")
    #!/bin/bash
    # Primera vez en Mac: clic derecho sobre este archivo y "Abrir".
    cd "$(dirname "$0")" || exit 1
    app=""
    for candidate in *.app; do
      if [ -d "$candidate" ]; then
        app=$candidate
        break
      fi
    done
    if [ -z "$app" ]; then
      echo "No hay ninguna .app en esta carpeta."
      echo "Descomprime el zip y ejecuta este archivo al lado de la app."
      read -r -p "Pulsa Intro para cerrar."
      exit 1
    fi
    echo "Preparando $app"
    echo "Esto solo hace falta la primera vez que abres esta version."
    if ! xattr -dr com.apple.quarantine "$app"; then
      echo "No se pudo quitar la cuarentena. Mueve esta carpeta al Escritorio y vuelve a ejecutar este archivo."
      read -r -p "Pulsa Intro para cerrar."
      exit 1
    fi
    if [ -d "$app/Contents/MacOS" ]; then
      chmod -R u+x "$app/Contents/MacOS"
    fi
    if [ -d "$app/Contents/Frameworks" ]; then
      chmod -R u+x "$app/Contents/Frameworks"
    fi
    echo "Firmando la app. Puede tardar un poco."
    if ! codesign --force --deep --sign - "$app"; then
      echo "No se pudo firmar la app."
      read -r -p "Pulsa Intro para cerrar."
      exit 1
    fi
    echo "Listo."
    open "$app"
  SH
end

def write_mac_launcher(mac_root)
  path = File.join(mac_root, MAC_LAUNCHER)
  File.binwrite(path, mac_launcher_script.encode(Encoding::UTF_8))
  puts "Launcher de macOS: #{MAC_LAUNCHER}"
end

def zip_release(folder, zip_path, mac_permissions = false)
  FileUtils.rm_f(zip_path)
  # Usa el tar del sistema en Windows, no el de MSYS2 que puede fallar con rutas Windows.
  tar = File.join(ENV.fetch("SystemRoot", "C:/Windows"), "System32", "tar.exe") if WINDOWS
  tar = "tar" if !WINDOWS || !File.file?(tar)
  puts "Comprimiendo #{File.basename(zip_path)}. Puede tardar unos minutos."
  started = Time.now
  spinning = true
  ticker = Thread.new do
    frames = ["|", "/", "-", "\\"]
    frame = 0
    while spinning
      elapsed = (Time.now - started).to_i
      line = format("\r  %s comprimiendo... %d:%02d", frames[frame % frames.length], elapsed / 60, elapsed % 60)
      $stdout.print(line.ljust(64))
      $stdout.flush
      frame += 1
      sleep 0.4
    end
  end
  ok = if WINDOWS
    system(tar, "-a", "-c", "-f", zip_path, "-C", File.dirname(folder), File.basename(folder))
  else
    system("zip", "-qr", zip_path, File.basename(folder), chdir: File.dirname(folder))
  end
  spinning = false
  ticker.join
  $stdout.puts
  die("tar no pudo crear #{zip_path}. La carpeta de la release sí está en #{folder}.") unless ok && File.file?(zip_path)
  stamp_mac_zip_permissions(zip_path) if mac_permissions
  megabytes = File.size(zip_path) / 1024.0 / 1024.0
  puts format("Zip creado (%.0f MB).", megabytes)
end

def ask_encrypt_release?
  print "¿Generar también versiones encriptadas para Windows/Linux y macOS con Maryn Encrypter? [s/N] "
  $stdout.flush
  answer = $stdin.gets
  answer&.strip&.match?(/\A(?:s|si|sí|y|yes)\z/i) || false
end

def maryn_encrypter_executable(host_os = RbConfig::CONFIG["host_os"])
  executable = case host_os
  when /mswin|mingw|cygwin/i
    "MarynEncrypter-cli.exe"
  when /darwin/i
    return nil
  when /linux/i
    "MarynEncrypter-x86_64.AppImage"
  else
    return nil
  end
  File.join(MARYN_ENCRYPTER_DIR, "dist", executable)
end

def validate_encrypter!(executable)
  die("No se encontró el ejecutable de Maryn Encrypter: #{executable}") unless File.file?(executable)
  if File.extname(executable) == ".AppImage" && !File.executable?(executable)
    die("MarynEncrypter-x86_64.AppImage no tiene permiso de ejecución.")
  end
end

def encrypt_release_copy(executable, source, destination, zip_path, mac_permissions = false)
  FileUtils.cp_r(source, destination)
  project = mac_permissions ? File.join(destination, "Z-universal.app", "Contents", "Game") : destination
  puts "Encriptando Graphics en #{File.basename(zip_path)}."
  environment = {}
  environment["APPIMAGE_EXTRACT_AND_RUN"] = "1" if File.extname(executable) == ".AppImage"
  stdout, stderr, status = Open3.capture3(
    environment,
    executable,
    "--project", project, "--dir", "Graphics", "--cleanup",
  )
  print stdout unless stdout.empty?
  warn stderr unless stderr.empty?
  die("Maryn Encrypter falló; no se creó #{File.basename(zip_path)}.") unless status.success?
  FileUtils.rm_rf(File.join(project, "backup"))
  zip_release(destination, zip_path, mac_permissions)
  FileUtils.rm_rf(destination)
end

# tar en Windows no guarda el bit de ejecución de Unix. macOS lo necesita para
# lanzar Contents/MacOS y para que "Abrir en Mac.command" se pueda abrir.
# Ese permiso va en la cabecera del zip, así que se escribe después de comprimir.
def mac_entry_directory?(name, external)
  path = name.dup.force_encoding(Encoding::ASCII_8BIT)
  return true if path.end_with?("/".b, "\\".b)
  return true if (external & 0x10) != 0
  ((external >> 16) & 0o170000) == 0o040000
end

def mac_entry_mode(name, external)
  return 0o40755 if mac_entry_directory?(name, external)
  path = name.dup.force_encoding(Encoding::ASCII_8BIT).gsub("\\".b, "/".b).downcase
  executable = path.include?("/contents/macos/".b) ||
               path.end_with?(".dylib".b, ".so".b, ".command".b, ".sh".b)
  executable ? 0o100755 : 0o100644
end

def sysread_exact(file, size)
  return "".b if size.zero?
  buf = +"".b
  while buf.bytesize < size
    buf << file.sysread(size - buf.bytesize)
  end
  buf
rescue EOFError
  die("El zip de macOS se cortó al leer la cabecera.")
end

def zip_eocd_offset(file)
  size = file.sysseek(0, IO::SEEK_END)
  tail_size = [size, 22 + 65_535].min
  file.sysseek(size - tail_size)
  data = sysread_exact(file, tail_size)
  marker = "PK\x05\x06".b
  idx = data.rindex(marker)
  while idx
    comment_len = data.byteslice(idx + 20, 2).unpack1("v")
    return size - tail_size + idx if idx + 22 + comment_len == data.bytesize
    idx = data.rindex(marker, idx - 1)
  end
  die("No se encontró el directorio central del zip de macOS.")
end

def zip_central_directory(file)
  eocd_at = zip_eocd_offset(file)
  file.sysseek(eocd_at)
  _sig, _disk, _cd_disk, _entries_disk, entries, _cd_size, cd_offset, _comment_len =
    sysread_exact(file, 22).unpack("VvvvvVVv")
  if entries == 0xFFFF || cd_offset == 0xFFFFFFFF
    file.sysseek(eocd_at - 20)
    sig, _disk64, zip64_at, _disks = sysread_exact(file, 20).unpack("VVQV")
    die("El zip de macOS dice ser ZIP64 pero no tiene el localizador.") unless sig == 0x07064b50
    file.sysseek(zip64_at)
    sig, _size, _made, _need, _disk, _cd_disk, _entries_disk, entries, _cd_size, cd_offset =
      sysread_exact(file, 56).unpack("VQvvVVQQQQ")
    die("El directorio ZIP64 del zip de macOS no es válido.") unless sig == 0x06064b50
  end
  [cd_offset, entries]
end

def mac_zip_entries(file)
  offset, count = zip_central_directory(file)
  file.sysseek(offset)
  entries = []
  count.times do
    pos = file.sysseek(0, IO::SEEK_CUR)
    header = sysread_exact(file, 46)
    sig, made, _need, _flags, _method, _time, _date, _crc, _comp, _uncomp,
      name_len, extra_len, comment_len, _disk, _internal, external, _local =
      header.unpack("VvvvvvvVVVvvvvvVV")
    die("El zip de macOS tiene una cabecera central no reconocida.") unless sig == 0x02014b50
    die("El zip de macOS tiene un nombre demasiado largo para ajustar permisos.") if name_len == 0xFFFF
    name = sysread_exact(file, name_len)
    sysread_exact(file, extra_len + comment_len)
    entries << [pos, made, name, external]
  end
  entries
end

def stamp_mac_zip_permissions(zip_path)
  executables = 0
  File.open(zip_path, "r+b") do |file|
    planned = mac_zip_entries(file).map do |pos, made, name, external|
      mode = mac_entry_mode(name, external)
      executables += 1 if mode == 0o100755
      spec = made & 0xFF
      spec = 20 if spec < 20
      dos = mac_entry_directory?(name, external) ? 0x10 : 0
      [pos, (3 << 8) | spec, ((mode & 0xFFFF) << 16) | dos]
    end
    die("El zip de macOS no incluye el ejecutable de la app.") if executables.zero?
    planned.each do |pos, made_unix, external|
      file.sysseek(pos + 4)
      file.syswrite([made_unix].pack("v"))
      file.sysseek(pos + 38)
      file.syswrite([external].pack("V"))
    end
    planned.each do |pos, made_unix, external|
      file.sysseek(pos + 4)
      got_made = sysread_exact(file, 2).unpack1("v")
      file.sysseek(pos + 38)
      got_external = sysread_exact(file, 4).unpack1("V")
      die("No se pudieron escribir los permisos de macOS en el zip.") unless got_made == made_unix && got_external == external
    end
  end
  puts "Permisos de macOS escritos en el zip (#{executables} ejecutables)."
end

# Ejecutables y librerías que solo sirven en Windows o Linux.
MAC_SKIP = %w[
  Game.exe
  Game_Linux
  RGSS104E.dll
  x64-msvcrt-ruby310.dll
  zlib1.dll
  libgcc_s_seh-1.dll
  libgomp-1.dll
  libwinpthread-1.dll
  Partida guardada.lnk
  lib64
].freeze

def mac_only_file?(rel)
  top = rel.split("/", 2).first
  MAC_SKIP.include?(top)
end

# Misma compilación que "Compilar texto traducido" del menú debug, para todas
# las carpetas Text_*_* de la raíz. El .dat se escribe en la release, no en el proyecto.
MESSAGE_TYPE_ASSIGN = /^\s*([A-Z][A-Z0-9_]*)\s*=\s*(\d+)\b/

def message_type_ids
  ids = {}
  paths = []
  [SCRIPTS_DIR, File.join(ROOT, "Plugins")].each do |dir|
    each_ruby_file(dir) { |path| paths << path }
  end
  paths.sort.each do |path|
    in_module = false
    File.foreach(path, encoding: "UTF-8") do |line|
      unless in_module
        in_module = true if line.match?(/^module MessageTypes\b/)
        next
      end
      break if line.match?(/^end\b/) || line.match?(/^\s*(?:module_function|def)\b/)
      match = line.match(MESSAGE_TYPE_ASSIGN)
      ids[match[1]] = match[2].to_i if match
    end
  rescue StandardError
    next
  end
  ids
end

def denormalize_text(value)
  return value unless value.match?(/<<[rnt1\[\]]>>/)
  value.gsub("<<r>>", "\r")
       .gsub("<<n>>", "\n")
       .gsub("<<t>>", "\t")
       .gsub("<<1>>", "\u0001")
       .gsub("<<[>>", "[")
       .gsub("<<]>>", "]")
end

def string_to_key(str)
  return str unless str&.match?(/[\r\n\t\u0001]|^\s+|\s+$|\s{2,}/)
  key = str.dup
  key.gsub!(/^\s+/, "")
  key.gsub!(/\s+$/, "")
  key.gsub!(/\s{2,}/, " ")
  key
end

def each_text_section(path)
  lineno = 1
  have_section = false
  section_name = nil
  last_section = []
  label = relative_to_root(path)
  File.open(path, "rb") do |file|
    file.each_line do |line|
      if lineno == 1
        while line.bytesize >= 3 &&
              line.getbyte(0) == 0xEF && line.getbyte(1) == 0xBB && line.getbyte(2) == 0xBF
          line = line.byteslice(3..)
        end
      end
      line.force_encoding(Encoding::UTF_8)
      unless line.match?(/^#/) || line.match?(/^\s*$/)
        if (match = line.match(/^\s*\[\s*(.+?)\s*\]\s*$/))
          yield last_section, section_name if have_section
          last_section = []
          section_name = match[1]
          have_section = true
        else
          die("#{label}:#{lineno}: se esperaba una sección al principio del archivo.") if section_name.nil?
          last_section.push(line.strip)
        end
      end
      lineno += 1
    end
  end
  yield last_section, section_name if have_section
rescue SystemExit
  raise
rescue StandardError => e
  die("No se puede leer #{relative_to_root(path)}: #{utf8(e.message)}")
end

def store_text_section(all_text, section_name, contents, ids, path)
  return if contents.empty?
  label = relative_to_root(path)
  section_id = -1
  is_map = false
  if section_name.to_i != 0
    section_id = section_name.to_i
  elsif ids.key?(section_name)
    section_id = ids[section_name]
  elsif (match = section_name.match(/^Map(\d+)$/i))
    is_map = true
    section_id = match[1].to_i
  end
  die("#{label}: nombre de sección #{section_name} no válido.") if section_id.negative?

  if contents[0].match?(/^\d+$/)
    die("#{label}: la sección #{section_name} no puede ser una lista ordenada.") if is_map
    if contents.length % 3 != 0
      die("#{label}: el recuento de líneas de la sección #{section_name} no es divisible por 3.")
    end
    text_hash = []
    item_length = 3
  else
    if contents.length.odd?
      die("#{label}: la sección #{section_name} tiene un número impar de entradas.")
    end
    text_hash = {}
    item_length = 2
  end

  i = 0
  while i < contents.length
    if item_length == 3
      unless contents[i].match?(/^\d+$/)
        die("#{label}: se esperaba un número en la sección #{section_name}, se obtuvo #{contents[i]}.")
      end
      key = contents[i].to_i
      i += 1
    else
      key = string_to_key(denormalize_text(contents[i]))
    end
    value = contents[i + 1]
    die("#{label}: la sección #{section_name} termina a medias.") if value.nil?
    text_hash[key] = denormalize_text(value)
    i += 2
  end

  event_id = ids.fetch("EVENT_TEXTS")
  all_text[event_id] ||= [] if is_map
  target = is_map ? all_text[event_id][section_id] : all_text[section_id]
  if target
    if text_hash.is_a?(Hash)
      text_hash.each_key { |key| target[key] = text_hash[key] if text_hash[key] }
    else
      text_hash.each_with_index { |line, j| target[j] = line if line }
    end
  elsif is_map
    all_text[event_id][section_id] = text_hash
  else
    all_text[section_id] = text_hash
  end
end

def compile_text_folder(folder, dat_path, ids)
  files = Dir.children(folder).map { |name| utf8(name) }
             .select { |name| File.extname(name).casecmp(".txt").zero? }
             .sort
  die("#{File.basename(folder)} no tiene archivos .txt.") if files.empty?
  all_text = []
  files.each do |name|
    path = File.join(folder, name)
    each_text_section(path) do |contents, section_name|
      store_text_section(all_text, section_name, contents, ids, path)
    end
  end
  FileUtils.mkdir_p(File.dirname(dat_path))
  File.open(dat_path, "wb") { |file| Marshal.dump(all_text, file) }
  files.length
end

def text_language_folders
  Dir.children(ROOT).map { |name| utf8(name) }.select do |name|
    name.match?(/\AText_.+_.+\z/) && File.directory?(File.join(ROOT, name))
  end.sort
end

def compile_translated_texts(release_root)
  folders = text_language_folders
  if folders.empty?
    puts "No hay carpetas Text_*; se omite la compilación de traducciones."
    return
  end
  ids = message_type_ids
  die("No se encontraron los tipos de mensaje en Data/Scripts ni en Plugins.") unless ids["EVENT_TEXTS"]
  puts "Compilando textos de #{folders.length} idiomas."
  folders.each do |folder|
    suffix = folder.sub(/\AText_/, "")
    target = File.join(release_root, "Data", "messages_#{suffix}.dat")
    count = compile_text_folder(File.join(ROOT, folder), target, ids)
    puts "  #{folder} -> Data/messages_#{suffix}.dat (#{count} archivos)."
  end
end

# Descomprime el .app que ya está en la raíz y mete ahí el juego ya copiado.
# mkxp-z en macOS lee los datos desde Contents/Game.
def install_mac_app(game_root, mac_root)
  zip = File.join(ROOT, MAC_APP_ZIP)
  die("Falta #{MAC_APP_ZIP}.") unless File.file?(zip)
  FileUtils.rm_rf(mac_root)
  FileUtils.mkdir_p(mac_root)
  staging = File.join(mac_root, "_mac_app")
  FileUtils.mkdir_p(staging)
  ok = if WINDOWS
    quoted_zip = "'" + zip.gsub("'", "''") + "'"
    quoted_dest = "'" + staging.gsub("'", "''") + "'"
    system("powershell", "-NoProfile", "-Command", "Expand-Archive -LiteralPath #{quoted_zip} -DestinationPath #{quoted_dest} -Force")
  else
    system("unzip", "-q", zip, "-d", staging)
  end
  app = File.join(staging, "Z-universal.app")
  die("No se pudo extraer #{MAC_APP_ZIP}.") unless ok && File.directory?(app)
  dest = File.join(mac_root, "Z-universal.app")
  FileUtils.mv(app, dest)
  FileUtils.rm_rf(staging)

  game = File.join(dest, "Contents", "Game")
  FileUtils.rm_rf(game)
  FileUtils.mkdir_p(game)
  puts "Copiando el juego dentro de la app."
  files = collect_files(game_root) { |rel, _source| mac_only_file?(rel) }
  copy_files(files, game)
  puts "App de macOS lista: Z-universal.app (el juego está en Contents/Game)."
end

if $PROGRAM_NAME == __FILE__
  check_debug_keys!
  validate_release_inputs!
  encrypter = maryn_encrypter_executable
  if encrypter
    encrypt_release = ask_encrypt_release?
  else
    puts "Se omite la encriptación: no hay un ejecutable de Maryn Encrypter disponible para este sistema."
    encrypt_release = false
  end
  validate_encrypter!(encrypter) if encrypt_release
  version = read_version
  plugin_sources_stale?
  title = File.foreach(File.join(ROOT, "Game.ini"), encoding: "UTF-8").find { |line| line.match?(/^Title\s*=/i) }&.split("=", 2)&.last&.strip
  die("No se encontró Title en Game.ini.") if title.nil? || title.empty?
  name = "#{title.gsub(/[^[:alnum:]]+/, "_").sub(/\A_+|_+\z/, "")}_v#{version}"
  desktop_name = "#{name}_Windows_Linux"
  mac_name = "#{name}_macOS"
  desktop_folder = File.join(RELEASES_DIR, desktop_name)
  mac_folder = File.join(RELEASES_DIR, mac_name)
  desktop_zip = File.join(RELEASES_DIR, "#{desktop_name}.zip")
  mac_zip = File.join(RELEASES_DIR, "#{mac_name}.zip")

  if File.directory?(RELEASES_DIR)
    puts "Vaciando _RELEASES."
    FileUtils.rm_rf(RELEASES_DIR)
  end
  FileUtils.mkdir_p(RELEASES_DIR)

  puts "Copiando el proyecto a #{desktop_folder}"
  count = copy_project(desktop_folder)
  puts "Copiados #{count} archivos."

  compile_translated_texts(desktop_folder)
  pack_scripts(desktop_folder)
  android_apk = AndroidApk::Release.generate(
    game_root: ROOT, prepared_dir: desktop_folder,
    output: File.join(RELEASES_DIR, "#{name}_Android.apk"), version: version, label: title
  )
  # MakerStudio se queda. Sus capas 4+ no son gráficos sueltos: el plugin las
  # carga al entrar al mapa y las dibuja en partida. Quitarlo deja el mapa sin esas capas.
  install_mac_app(desktop_folder, mac_folder)
  write_mac_launcher(mac_folder)
  zip_release(desktop_folder, desktop_zip)
  zip_release(mac_folder, mac_zip, true)
  if encrypt_release
    encrypt_release_copy(
      encrypter,
      desktop_folder,
      File.join(RELEASES_DIR, "#{desktop_name}_encrypted"),
      File.join(RELEASES_DIR, "#{desktop_name}_encrypted.zip")
    )
    encrypt_release_copy(
      encrypter,
      mac_folder,
      File.join(RELEASES_DIR, "#{mac_name}_encrypted"),
      File.join(RELEASES_DIR, "#{mac_name}_encrypted.zip"),
      true
    )
  end
  write_pu_config(version)
  FileUtils.rm_rf([desktop_folder, mac_folder])
  puts "Carpetas temporales de release eliminadas."
  puts "Release lista:"
  puts "  #{desktop_zip}"
  puts "  #{mac_zip}"
  puts "  #{android_apk}" if android_apk
  puts "Windows y Linux: Game.exe y Game_Linux."
  puts "macOS: Z-universal.app. La primera vez, clic derecho en \"#{MAC_LAUNCHER}\" y Abrir."
  puts
end
