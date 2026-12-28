require "tmpdir"
require "stringio"
require "json"
# El shim RGSS redefine File; las herramientas de escritorio se prueban en Ruby normal.
if defined?(WriteGuard)
  require "open3"
  require "rbconfig"

  class TestAndroidApk < TestCase
    def test_packager_in_system_ruby
      tests = File.expand_path("..", __dir__)
      output, status = Open3.capture2e(
        RbConfig.ruby, "-I", tests, "-r", "framework", "-r", __FILE__,
        "-e", "exit(TestRunner.run(verbose: true) ? 0 : 1)"
      )
      assert status.success?, output
    end
  end
else
  require_relative "../../tools/android_apk"
  require_relative "../../tools/android/release"

  class TestAndroidApk < TestCase
    def scratch(&block)
      run = proc { Dir.mktmpdir("android-apk-test-", &block) }
      defined?(WriteGuard) ? WriteGuard.unguarded(&run) : run.call
    end

    def quiet(input = "")
      previous = [$stdin, $stdout, $stderr]
      $stdin, $stdout, $stderr = StringIO.new(input), StringIO.new, StringIO.new
      result = yield
      [result, $stdout.string + $stderr.string]
    ensure
      $stdin, $stdout, $stderr = previous
    end

    def png
      chunk = proc { |type, data| [data.bytesize].pack("N") + type + data + [Zlib.crc32(type + data)].pack("N") }
      "\x89PNG\r\n\x1a\n".b + chunk.call("IHDR", [1, 1, 8, 6, 0, 0, 0].pack("NNCCCCC")) +
        chunk.call("IDAT", Zlib.deflate("\0\xff\0\0\xff".b)) + chunk.call("IEND", "".b)
    end

    def fixture_manifest(utf8: false)
      values = %w[manifest package versionCode versionName application label permission uses-permission name
                  io.github.mkxpz.base __MKXPZ_VERSION_NAME__ __MKXPZ_APP_LABEL__
                  io.github.mkxpz.base.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION
                  io.github.mkxpz.android.SplashActivity io.github.mkxpz.base.fangamelauncher]
      pool = AndroidApk::Manifest.string_pool(values)
      if utf8
        data = "".b
        offsets = values.map do |value|
          offset = data.bytesize
          data << [value.length, value.bytesize].pack("CC") << value << "\0"
          offset
        end
        data << "\0" * (-data.bytesize % 4)
        start = 28 + offsets.size * 4
        pool = [1, 28, start + data.bytesize, offsets.size, 0, 0x100, start, 0].pack("vvVVVVVV") + offsets.pack("V*") + data
      end
      node = proc do |element, attrs|
        attributes = attrs.map do |name, value|
          type = value.is_a?(Integer) ? 0x10 : 3
          encoded = value.is_a?(Integer) ? value : values.index(value)
          [0xffffffff, values.index(name), type == 3 ? encoded : 0xffffffff, 8, 0, type, encoded].pack("VVVvCCV")
        end.join
        [0x102, 16, 36 + attributes.bytesize, 1, 0xffffffff, 0xffffffff, values.index(element),
         20, 20, attrs.size, 0, 0, 0].pack("vvVVVVVvvvvvv") + attributes
      end
      ending = proc { |element| [0x103, 16, 24, 1, 0xffffffff, 0xffffffff, values.index(element)].pack("vvVVVVV") }
      body = pool + node.call("manifest", { "package" => values[9], "versionCode" => 1, "versionName" => values[10] })
      %w[permission uses-permission].each do |element|
        body << node.call(element, { "name" => values[12] }) << ending.call(element)
      end
      body << node.call("application", { "label" => values[11] }) << ending.call("application") << ending.call("manifest")
      [3, 8, body.bytesize + 8].pack("vvV") + body
    end

    def fixture(folder, native: "native")
      base = File.join(folder, "base.apk")
      File.open(base, "w+b") do |io|
        writer = AndroidApk::Zip::Writer.new(io)
        writer.add("AndroidManifest.xml", StringIO.new(fixture_manifest))
        writer.add("resources.arsc", StringIO.new("resources"), stored: true)
        writer.add("classes.dex", StringIO.new("dex\n"))
        writer.add("lib/arm64-v8a/libmain.so", StringIO.new(native), stored: true)
        AndroidApk::ICON_PATHS.each { |name| writer.add(name, StringIO.new(png), stored: true) }
        writer.add("META-INF/OLD.SF", StringIO.new("old signature"))
        writer.add("META-INF/OLD.RSA", StringIO.new("old key"))
        writer.finish
      end
      game = File.join(folder, "game")
      FileUtils.mkdir_p(game)
      {
        "Game.ini" => "[Game]\nTitle=Prueba\n", "Graphics/á.png" => png, "Audio/test.ogg" => "audio",
        "Data/Scripts.rxdata" => "scripts", ".secret" => "private", "Game.exe" => "exe", "nested/other.DLL" => "dll",
        "lib64/library.so" => "desktop", "source.ZIP" => "zip", "mkxpz-android.apk" => "base", "_RELEASES/old.apk" => "old"
      }.each do |name, content|
        file = File.join(game, name)
        FileUtils.mkdir_p(File.dirname(file))
        File.binwrite(file, content)
      end
      { base_apk: base, game_dir: game, output: File.join(folder, "game.apk"), application_id: "com.autor.prueba",
        label: "Pokémon 🦆", version_code: 123, version_name: "1.2.3", key_path: File.join(folder, "keys/android.pem") }
    end

    def test_manifest_rewrites_all_package_permissions_and_unicode_literals
      [false, true].each do |utf8|
        result = AndroidApk::Manifest.rewrite(fixture_manifest(utf8: utf8), application_id: "org.otro.juego",
                                             label: "Pokémon 🦆", version_code: 456, version_name: "2.0 β")
        parts = AndroidApk::Manifest.chunks(result)
        values = AndroidApk::Manifest.strings(parts.first)
        refute values.any? { |value| value.start_with?("io.github.mkxpz.base") }
        assert_includes values, "org.otro.juego.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION"
        assert_includes values, "io.github.mkxpz.android.SplashActivity"
        # Authority del proveedor de guardados del launcher: <paquete>.fangamelauncher.
        assert_includes values, "org.otro.juego.fangamelauncher"
        attrs = AndroidApk::Manifest.attributes(parts, values)
        %w[permission uses-permission].each do |element|
          part, offset = attrs.fetch([element, "name"])
          assert_equal "org.otro.juego.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION", values.fetch(AndroidApk::Manifest.uint32(part, offset + 16))
        end
        part, offset = attrs.fetch(["manifest", "versionCode"])
        assert_equal 456, AndroidApk::Manifest.uint32(part, offset + 16)
        part, offset = attrs.fetch(["application", "label"])
        assert_equal "Pokémon 🦆", values.fetch(AndroidApk::Manifest.uint32(part, offset + 16))
        assert_equal AndroidApk::Manifest.uint32(part, offset + 8), AndroidApk::Manifest.uint32(part, offset + 16)
        assert_includes values, "2.0 β"
      end
    end

    def test_package_contents_compression_alignment_icons_hash_and_key_reuse
      scratch do |folder|
        options = fixture(folder)
        icon = File.join(folder, "icon.png")
        File.binwrite(icon, png)
        _result, message = quiet { AndroidApk.build(**options, icon: icon) }
        assert_includes message, "Si la pierdes"
        key = File.binread(options[:key_path])
        File.open(options[:output], "rb") do |io|
          zip = AndroidApk::Zip::Reader.new(io)
          names = zip.entries.map(&:name)
          expected = %w[assets/game/Audio/test.ogg assets/game/Data/Scripts.rxdata assets/game/Game.ini assets/game/Graphics/á.png]
          assert_equal expected.sort, names.grep(%r{\Aassets/game/}).sort
          refute names.include?("META-INF/OLD.SF")
          refute names.include?("META-INF/OLD.RSA")
          zip.entries.each do |entry|
            stored = entry.name.match?(%r{\Aassets/game/(?:Graphics|Audio)/}) || entry.name.start_with?("lib/") ||
                     entry.name == "resources.arsc" || AndroidApk::ICON_PATHS.include?(entry.name)
            assert_equal 0, entry.method if stored
            assert_equal 8, entry.method if %w[assets/game/Data/Scripts.rxdata assets/game/Game.ini].include?(entry.name)
            assert_equal png, zip.data(entry) if AndroidApk::ICON_PATHS.include?(entry.name)
            io.seek(entry.offset + 26)
            lengths = io.read(4).unpack("vv")
            data_offset = entry.offset + 30 + lengths.sum
            assert_equal 0, data_offset % (entry.name.end_with?(".so") ? 16384 : 4) if entry.method.zero?
          end
          hashes = expected.sort_by(&:b).map do |name|
            relative = name.delete_prefix("assets/")
            content = zip.data(zip.entries.find { |entry| entry.name == name })
            Digest::SHA256.hexdigest(content) + "  " + relative + "\0"
          end.join
          marker = zip.entries.find { |entry| entry.name == "assets/game.version" }
          assert_equal Digest::SHA256.hexdigest(hashes) + "\n", zip.data(marker)
        end
        _, message = quiet { AndroidApk.build(**options, version_code: 124) }
        refute message.include?("creada la clave")
        assert_equal key, File.binread(options[:key_path])
      end
    end

    def read_lp(bytes, offset = 0)
      size = bytes.byteslice(offset, 4).unpack1("V")
      [bytes.byteslice(offset + 4, size), offset + 4 + size]
    end

    # Verificador independiente para fixtures pequeñas; el SDK verifica los APK reales.
    def verified_digest(bytes)
      ending = bytes.byteslice(-22, 22)
      cd_size, cd_offset = ending.byteslice(12, 8).unpack("VV")
      assert_equal "APK Sig Block 42", bytes.byteslice(cd_offset - 16, 16)
      block_size = bytes.byteslice(cd_offset - 24, 8).unpack1("Q<")
      start = cd_offset - block_size - 8
      assert_equal block_size, bytes.byteslice(start, 8).unpack1("Q<")
      assert_equal 0x7109871a, bytes.byteslice(start + 16, 4).unpack1("V")
      signers, = read_lp(bytes, start + 20)
      signer, = read_lp(signers)
      signed_data, position = read_lp(signer)
      signatures, position = read_lp(signer, position)
      public_der, = read_lp(signer, position)
      digests, position = read_lp(signed_data)
      certificates, = read_lp(signed_data, position)
      cert_der, = read_lp(certificates)
      cert = OpenSSL::X509::Certificate.new(cert_der)
      assert_equal cert.public_key.to_der, public_der
      signature_record, = read_lp(signatures)
      assert_equal 0x0103, signature_record.unpack1("V")
      signature, = read_lp(signature_record, 4)
      assert cert.public_key.verify("SHA256", signature, signed_data)
      digest_record, = read_lp(digests)
      digest, = read_lp(digest_record, 4)
      ending[16, 4] = [start].pack("V")
      sections = [bytes.byteslice(0, start), bytes.byteslice(cd_offset, cd_size), ending]
      chunks = sections.flat_map { |section| (0...section.bytesize).step(1048576).map { |i| section.byteslice(i, 1048576) } }
      actual = Digest::SHA256.digest("\x5a".b + [chunks.size].pack("V") + chunks.map do |chunk|
        Digest::SHA256.digest("\xa5".b + [chunk.bytesize].pack("V") + chunk)
      end.join)
      digest == actual
    end

    def test_v2_signature_binds_zip_contents_and_directory
      scratch do |folder|
        options = fixture(folder, native: "z" * (1048576 + 7))
        quiet { AndroidApk.build(**options) }
        bytes = File.binread(options[:output])
        assert verified_digest(bytes)
        bytes.setbyte(100, bytes.getbyte(100) ^ 1)
        refute verified_digest(bytes)
      end
    end

    def test_zip_unsigned_offsets_above_two_gigabytes_and_four_gigabyte_refusal
      scratch do |folder|
        path = File.join(folder, "sparse.zip")
        File.open(path, "w+b") do |io|
          io.seek(0x80000010)
          writer = AndroidApk::Zip::Writer.new(io)
          writer.add("data", StringIO.new("large offset"), stored: true)
          writer.finish
          zip = AndroidApk::Zip::Reader.new(io)
          assert_equal "large offset", zip.data(zip.entries.first)
          io.truncate(0xffffffff)
          assert_raises(AndroidApk::Error) { AndroidApk::Zip::Reader.new(io) }
        end
      end
    end

    def test_invalid_inputs_keep_existing_output_and_key
      scratch do |folder|
        options = fixture(folder)
        File.binwrite(options[:output], "previous APK")
        assert_raises(AndroidApk::Error) { AndroidApk.build(**options, application_id: "invalid") }
        assert_raises(AndroidApk::Error) { AndroidApk.build(**options, version_code: 0) }
        assert_equal "previous APK", File.binread(options[:output])
        icon = File.join(folder, "invalid.png")
        File.binwrite(icon, png.byteslice(0...-4))
        assert_raises(AndroidApk::Error) { AndroidApk.build(**options, icon: icon) }
        damaged = png.dup
        damaged.setbyte(40, damaged.getbyte(40) ^ 1)
        File.binwrite(icon, damaged)
        assert_raises(AndroidApk::Error) { AndroidApk.build(**options, icon: icon) }
        FileUtils.mkdir_p(File.dirname(options[:key_path]))
        File.binwrite(options[:key_path], "broken PEM")
        assert_raises(AndroidApk::Error) { AndroidApk.build(**options) }
        assert_equal "broken PEM", File.binread(options[:key_path])
        assert_equal "previous APK", File.binread(options[:output])
        assert_raises(AndroidApk::Error) { AndroidApk::Manifest.rewrite("bad", application_id: "org.a", label: "a", version_code: 1, version_name: "1") }
      end
    end

    def test_release_skip_missing_base_and_persisted_settings_increment
      scratch do |folder|
        options = fixture(folder)
        settings = File.join(folder, "android.json")
        args = { game_root: folder, prepared_dir: options[:game_dir], output: options[:output],
                 version: "1.0", label: "Mi juego", settings_path: settings }
        result, = quiet("\n") { AndroidApk::Release.generate(**args) }
        assert_nil result
        result, message = quiet("s\n") { AndroidApk::Release.generate(**args) }
        assert_nil result
        assert_includes message, "falta"
        FileUtils.cp(options[:base_apk], File.join(folder, "mkxpz-android.apk"))
        result, message = quiet("s\nincorrecto\ncom.autor.juego\n\n") { AndroidApk::Release.generate(**args) }
        assert_equal options[:output], result
        assert_includes message, "Identificador no válido"
        assert_equal({ "applicationId" => "com.autor.juego", "icon" => "", "versionCode" => 1 }, JSON.parse(File.read(settings)))
        result, message = quiet("s\n") { AndroidApk::Release.generate(**args, version: "1.1") }
        assert_equal options[:output], result
        refute message.include?("applicationId del juego")
        refute message.include?("Icono PNG cuadrado")
        assert_equal 2, JSON.parse(File.read(settings))["versionCode"]
      end
    end
  end
end
