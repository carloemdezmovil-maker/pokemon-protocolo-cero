# Debug licenses: the tool signs and the game validates.
#
# Keys are generated in a temporary directory and licenses are signed
# with tools/debug_keys.rb to test the actual license format
# rather than duplicate the tool logic.

require "open3"
require "rbconfig"
require "tmpdir"

class TestDebugUnlock < EngineTest
  REPO = File.dirname(TestGame::GAME_DIR)
  TOOL = File.join(REPO, "tools", "debug_keys.rb")

  def test_default_generate_publish_sign_verify_and_game_unlock
    WriteGuard.unguarded do
      Dir.mktmpdir("debug_defaults") do |repo|
        game = File.join(repo, "LA BASE DE SKY")
        folder = File.join(game, "Data/Scripts/003_Technical/DebugLock")
        settings = File.join(game, "Data/Scripts/001_Settings")
        FileUtils.mkdir_p([File.join(repo, "tools"), folder, settings])
        FileUtils.cp(TOOL, File.join(repo, "tools/debug_keys.rb"))
        File.write(File.join(game, "Game.ini"), "[Game]\nTitle=#{System.game_title}\n")
        File.write(File.join(settings, "002_Settings.rb"), "GAME_VERSION = #{Settings::GAME_VERSION.to_s.dump}\n")
        %w[001_DebugEd25519.rb 002_DebugUnlock.rb 003_ReleaseGuard.rb].each do |name|
          FileUtils.cp(File.join(TestGame::GAME_DIR, "Data/Scripts/003_Technical/DebugLock", name), folder)
        end
        tool = File.join(repo, "tools/debug_keys.rb")
        output, state = Open3.capture2e(RbConfig.ruby, tool, "generate")
        assert state.success?, output
        public_script = File.join(folder, "000_DebugPublicKey.rb")
        assert File.file?(public_script)
        original = File.binread(public_script)
        File.delete(public_script)
        output, state = Open3.capture2e(RbConfig.ruby, tool, "publish")
        assert state.success?, output
        assert_equal original, File.binread(public_script)
        assert_equal [], Dir.glob(File.join(game, "Data/Scripts/003_Technical/*.rb"))
        [["sign", "--tester", "Integration", "--days", "1"], ["verify"]].each do |arguments|
          output, state = Open3.capture2e(RbConfig.ruby, tool, *arguments)
          assert state.success?, output
        end
        code = <<~RUBY
          module System
            def self.game_title
              #{System.game_title.dump}
            end
          end
          module Settings
            GAME_VERSION = #{Settings::GAME_VERSION.to_s.dump}
            BLOCK_DEBUG_IN_RELEASE = true
          end
          RELEASE_BUILD = true
          $DEBUG = $TEST = true
          Dir[#{File.join(folder, "*.rb").inspect}].sort.each { |path| load path }
          raise "Game rejected generated license" unless DebugUnlock.valid? && $DEBUG && $TEST
        RUBY
        output, state = Open3.capture2e(RbConfig.ruby, "--disable-gems", "-e", code, chdir: game)
        assert state.success?, output
      end
    end
  end

  def setup
    super
    @original = DebugUnlock.const_defined?(:PUBLIC_KEY_PEM, false) ? DebugUnlock.const_get(:PUBLIC_KEY_PEM) : nil
    WriteGuard.unguarded do
      @tmp = Dir.mktmpdir
      @private_key = File.join(@tmp, "debug_private.pem")
      @pem = File.join(@tmp, "debug_public.pem")
      @script = File.join(@tmp, "public_key.rb")
      @license = File.join(@tmp, "debug.lic")
      run_tool("generate", "--private", @private_key, "--public-script", @script, "--pem", @pem)
      set_public_key(File.read(@pem))
    end
    DebugUnlock.license_path = @license
    # Keep the log in the temporary directory so this test
    # does not modify the repository.
    DebugUnlock.log_path = File.join(@tmp, "debug_unlock.log")
    DebugUnlock.reset_cache!
  end

  def teardown
    WriteGuard.unguarded do
      DebugUnlock.send(:remove_const, :PUBLIC_KEY_PEM) if DebugUnlock.const_defined?(:PUBLIC_KEY_PEM, false)
      DebugUnlock.const_set(:PUBLIC_KEY_PEM, @original) if !@original.nil?
      FileUtils.remove_entry(@tmp) if @tmp && File.directory?(@tmp)
    end
    DebugUnlock.license_path = nil
    DebugUnlock.log_path = nil
    DebugUnlock.reset_cache!
  end

  def test_valid_license
    sign
    assert valid_license, "a correctly signed license should be valid"
    log = File.read(DebugUnlock.log_path)
    assert_includes log, "Licencia válida: tester=Ana"
    assert_includes log, read_license_fields["expires"]
  end

  def test_tool_still_verifies_license
    sign
    output = run_tool("verify", "--license", @license, "--pem", @pem)
    assert_includes output, "firma:   válida"
  end

  def test_sign_rejects_line_breaks_in_tester_and_game
    %w[--tester --game].each do |option|
      ["\r", "\n", "\r\n"].each do |line_break|
        output, state = Open3.capture2e(
          RbConfig.ruby, TOOL, "sign", "--tester", "Ana", "--game", System.game_title,
          "--private", @private_key, "--output", @license, option, "Ana#{line_break}injected=value"
        )
        refute state.success?, "sign must reject line breaks in #{option}"
        assert_includes output, "#{option} no admite saltos de línea."
        refute File.exist?(@license), "rejected input must not create a license"
      end
    end
  end

  def test_success_log_accepts_accented_tester
    sign(tester: "Álvaro")
    assert valid_license
    assert_includes File.read(DebugUnlock.log_path), "tester=Álvaro"
  end

  def test_validates_without_loading_libraries
    sign
    folder = File.join(TestGame::GAME_DIR, "Data", "Scripts", "003_Technical", "DebugLock")
    code = <<~RUBY
      module Kernel
        def require(name)
          raise LoadError, name
        end
      end
      module System
        def self.game_title
          #{System.game_title.dump}
        end
      end
      module Settings
        GAME_VERSION = #{Settings::GAME_VERSION.to_s.dump}
      end
      load #{File.join(folder, "001_DebugEd25519.rb").inspect}
      load #{@script.inspect}
      load #{File.join(folder, "002_DebugUnlock.rb").inspect}
      DebugUnlock.license_path = #{@license.inspect}
      DebugUnlock.log_path = #{DebugUnlock.log_path.inspect}
      paths = $LOAD_PATH.dup
      exit(DebugUnlock.valid? && DebugUnlock.valid? && $LOAD_PATH == paths ? 0 : 1)
    RUBY
    output, state = Open3.capture2e(RbConfig.ruby, "--disable-gems", "-e", code)
    assert state.success?, output
  end

  def test_malformed_public_key_logs_rejection_without_raising
    sign
    set_public_key("invalid PEM")
    refute valid_license
    assert_includes File.read(DebugUnlock.log_path), "La clave pública no se pudo leer"
  end

  def test_invalid_key_is_logged_even_if_license_is_unreadable
    write_file(@license, "garbage")
    set_public_key("invalid PEM")
    refute valid_license
    assert_includes File.read(DebugUnlock.log_path), "PEM Ed25519 inválido"
  end

  def test_tampered_license
    sign
    write_file(@license, File.read(@license).sub("tester=Ana", "tester=Ana (admin)"))
    refute valid_license, "a modified license should be invalid"
  end

  def test_expired_license
    sign(days: -1)
    refute valid_license, "an expired license should be invalid"
  end

  def test_license_for_another_game
    sign(game: "Another game")
    refute valid_license, "a license for another game should be invalid"
  end

  def test_license_for_another_version
    sign(version: "0.0.1")
    refute valid_license, "a license for another version should be invalid"
  end

  def test_no_license
    refute valid_license, "a missing license should be invalid"
    refute File.exist?(DebugUnlock.log_path)
    set_public_key("")
    DebugUnlock.reset_cache!
    refute valid_license
    refute File.exist?(DebugUnlock.log_path)
  end

  def test_no_public_key
    sign
    set_public_key("")
    refute valid_license, "a license without a public key should be invalid"
    assert_includes File.read(DebugUnlock.log_path), "El juego no tiene clave pública"
    assert_includes File.read(DebugUnlock.log_path), "tools/debug_keys.rb publish"
  end

  def test_log_truncates_in_new_session_and_appends_in_current_session
    write_file(DebugUnlock.log_path, "previous session\n")
    sign
    assert valid_license
    refute File.read(DebugUnlock.log_path).include?("previous session")
    assert valid_license
    assert_equal 1, File.readlines(DebugUnlock.log_path).length
    WriteGuard.unguarded { DebugUnlock.send(:log_result, "second line") }
    assert_equal 2, File.readlines(DebugUnlock.log_path).length
    DebugUnlock.reset_cache!
    write_file(@license, "garbage")
    refute valid_license
    log = File.read(DebugUnlock.log_path)
    refute log.include?("Licencia válida")
    refute log.include?("second line")
    assert_includes log, "campos obligatorios"
  end

  def test_log_write_error_does_not_invalidate_license
    sign
    DebugUnlock.log_path = @tmp
    assert valid_license
  end

  def test_publish_restores_key_without_invalidating_licenses
    sign
    original_private_key = File.binread(@private_key)
    original_public_key = File.binread(@pem)
    write_file(@script, "overwritten key")
    write_file(@pem, "overwritten key")
    run_tool("publish", "--private", @private_key, "--public-script", @script, "--pem", @pem)
    assert_equal original_private_key, File.binread(@private_key)
    assert_equal original_public_key, File.binread(@pem)
    assert_includes File.read(@script), original_public_key.lines[1].strip
    set_public_key(File.read(@pem))
    assert valid_license
    assert_includes run_tool("verify", "--license", @license, "--pem", @pem), "firma:   válida"
  end

  def test_publish_without_private_key_does_not_create_keys
    output, state = Open3.capture2e(RbConfig.ruby, TOOL, "publish",
                                    "--private", File.join(@tmp, "inexistente"),
                                    "--public-script", @script, "--pem", @pem)
    refute state.success?
    assert_includes output, "No existe la clave privada"
  end

  def test_license_for_any_version
    run_tool("sign", "--tester", "Ana", "--any-version", "--game", System.game_title,
             "--private", @private_key, "--output", @license)
    refute read_license_fields.key?("version")
    assert valid_license
    assert_includes run_tool("verify", "--license", @license, "--pem", @pem), "firma:   válida"
    write_file(@license, "version=#{Settings::GAME_VERSION}\n" + File.read(@license))
    DebugUnlock.reset_cache!
    refute valid_license
  end

  def test_removing_version_invalidates_signature
    sign
    assert_equal Settings::GAME_VERSION.to_s, read_license_fields["version"]
    write_file(@license, File.readlines(@license).reject { |line| line.start_with?("version=") }.join)
    refute valid_license
    output, state = Open3.capture2e(RbConfig.ruby, TOOL, "verify", "--license", @license, "--pem", @pem)
    refute state.success?
    assert_includes output, "INVÁLIDA"
  end

  def test_sign_defaults_to_current_version
    run_tool("sign", "--tester", "Ana", "--game", System.game_title,
             "--private", @private_key, "--output", @license)
    assert_equal Settings::GAME_VERSION.to_s, read_license_fields["version"]
    assert valid_license
  end

  def test_any_version_cannot_be_combined_with_version
    output, state = Open3.capture2e(RbConfig.ruby, TOOL, "sign", "--tester", "Ana",
                                    "--version", "1.0", "--any-version")
    refute state.success?
    assert_includes output, "No combines"
  end

  def test_release_with_correct_key
    output, state = check_release
    assert state.success?, output
    assert_includes output, "coincide con las claves locales"
  end

  def test_release_without_public_key_warns_without_aborting
    write_file(@script, "module DebugUnlock\n  PUBLIC_KEY_PEM = <<~PEM\n  PEM\nend\n")
    output, state = check_release
    assert state.success?, output
    assert_includes output, "ninguna licencia funcionará"
  end

  def test_release_with_mismatched_key_warns_without_tty
    write_file(@pem, OpenSSL::PKey.generate_key("ED25519").public_to_pem)
    output, state = check_release
    assert state.success?, output
    assert_includes output, "NO corresponde a debug_public.pem"
    assert_includes output, "ruby tools/debug_keys.rb publish"
    refute output.include?("¿Continuar")
  end

  def test_release_with_mismatched_private_key_requests_confirmation
    write_file(@private_key, OpenSSL::PKey.generate_key("ED25519").private_to_pem)
    output, state = check_release(tty: true, response: "\n")
    refute state.success?, output
    assert_includes output, "NO corresponde a debug_private.pem"
    assert_includes output, "[s/N]"
    output, state = check_release(tty: true, response: "s\n")
    assert state.success?, output
  end

  def test_release_with_invalid_key_warns
    write_file(@script, 'PUBLIC_KEY_PEM = "invalid"')
    output, state = check_release
    assert state.success?, output
    assert_includes output, "CLAVE DE DEBUG SIN VALIDAR"
  end

  def test_release_without_blocking_does_not_check_keys
    write_file(@script, "invalid")
    output, state = check_release(block_debug: false)
    assert state.success?, output
    assert_equal "", output
  end

  def test_release_without_local_keys_reports_without_aborting
    WriteGuard.unguarded { FileUtils.rm([@private_key, @pem]) }
    output, state = check_release
    assert state.success?, output
    assert_includes output, "sin claves locales para comparar"
  end

  def test_result_is_cached
    sign
    assert valid_license, "a correctly signed license should be valid"
    write_file(@license, "garbage")
    assert valid_license, "the result should remain cached"
  end

  def test_generate_does_not_overwrite_private_key
    output, state = Open3.capture2e(RbConfig.ruby, TOOL, "generate",
                                     "--private", @private_key, "--public-script", @script, "--pem", @pem)
    refute state.success?, "generate must not overwrite an existing private key"
    assert_includes output, "--force"
  end

  # The x64-mingw-ucrt folder contains Windows .so files. Prepending it to
  # $LOAD_PATH makes openssl and digest/sha2 load Windows binaries,
  # causing "invalid ELF header" on Linux and macOS.
  def test_does_not_prepend_windows_library
    sign
    valid_license
    platforms = Dir.glob(File.join(Dir.pwd, "Data", "Ruby Library *", "x64-*"))
    refute_empty platforms, "the game should include the Windows platform folder"
    return if RUBY_PLATFORM.match?(/mingw|mswin/i)
    platforms.each do |folder|
      refute $:.include?(folder),
             "the Windows platform folder must not enter $LOAD_PATH"
    end
  end

  private

  def read_license_fields
    File.readlines(@license).to_h { |line| line.chomp.split("=", 2) }
  end

  def check_release(block_debug: true, tty: false, response: "")
    game = File.join(@tmp, "game")
    WriteGuard.unguarded do
      settings = File.join(game, "Data/Scripts/001_Settings")
      technical = File.join(game, "Data/Scripts/003_Technical/DebugLock")
      FileUtils.mkdir_p([settings, technical])
      File.write(File.join(settings, "002_Settings.rb"), "BLOCK_DEBUG_IN_RELEASE = #{block_debug}\n")
      FileUtils.cp(@script, File.join(technical, "000_DebugPublicKey.rb"))
    end
    code = <<~RUBY
      load #{File.join(REPO, "tools/crear_release.rb").inspect}
      $stdin.define_singleton_method(:tty?) { #{tty} }
      check_debug_keys!(#{game.inspect}, #{@tmp.inspect})
    RUBY
    Open3.capture2e(RbConfig.ruby, "-e", code, stdin_data: response)
  end

  # The game logs rejections. Since the log is in the temporary
  # directory, disable the write guard to avoid a blocked-write
  # warning for each rejection.
  def valid_license
    WriteGuard.unguarded { DebugUnlock.valid? }
  end

  def set_public_key(pem)
    DebugUnlock.send(:remove_const, :PUBLIC_KEY_PEM) if DebugUnlock.const_defined?(:PUBLIC_KEY_PEM, false)
    DebugUnlock.const_set(:PUBLIC_KEY_PEM, pem)
  end

  def sign(output: @license, tester: "Ana", days: 30,
             game: System.game_title, version: Settings::GAME_VERSION)
    run_tool("sign", "--tester", tester, "--days=#{days}", "--game", game,
             "--version", version, "--private", @private_key, "--output", output)
  end

  def run_tool(*args)
    output, state = Open3.capture2e(RbConfig.ruby, TOOL, *args)
    assert state.success?, "tools/debug_keys.rb #{args.join(' ')} failed:\n#{output}"
    output
  end

  def write_file(path, content)
    WriteGuard.unguarded do
      File.open(path, "wb") { |file| file.write(content) }
    end
  end
end
