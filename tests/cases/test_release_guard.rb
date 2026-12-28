require "open3"
require "rbconfig"
require "tmpdir"
require "fileutils"
require "zlib"
require "openssl"

class TestReleaseGuard < TestCase
  def test_real_loader_and_packagers_preserve_debug_lock_order
    repo = File.dirname(TestGame::GAME_DIR)
    code = <<~'RUBY'
      require "zlib"
      repo = ARGV.fetch(0)
      load File.join(repo, "tools/crear_release.rb")
      combiner = File.read(File.join(repo, "tools/scripts_combine.rb"))
      eval(combiner.sub(/^Scripts\.from_folder\(release: ARGV\.include\?\("--release"\)\)\s*\z/, ""))
      Dir.chdir(File.join(repo, "LA BASE DE SKY")) do
        sections = Marshal.load(File.binread("Data/Scripts.rxdata"))
        loader = sections.map { |section| Zlib::Inflate.inflate(section[2]) }.find do |source|
          source.include?("def load_scripts_from_folder(path)")
        end
        raise "Missing development loader" unless loader
        loaded = []
        receiver = Object.new
        receiver.define_singleton_method(:eval) do |source, _binding, filename|
          loaded << [filename, source]
        end
        receiver.instance_eval(loader)
        technical = "Data/Scripts/003_Technical"
        names = %w[000_DebugPublicKey.rb 001_DebugEd25519.rb 002_DebugUnlock.rb 003_ReleaseGuard.rb]
        loose = Dir.children(technical).select { |name| File.file?(File.join(technical, name)) }.sort
        following = Dir.children("Data/Scripts/004_Debugging").sort.first
        expected = loose + names + [following]
        start = loaded.index { |filename, source| filename == loose.first && source == File.read(File.join(technical, loose.first)) }
        raise "Incorrect DebugLock load order" unless start && loaded[start, expected.length].map(&:first) == expected
        [method(:aggregate_scripts), Scripts.method(:aggregate_from_folder)].each do |aggregate|
          packed = []
          aggregate.call("Data/Scripts", packed)
          sources = packed.reject { |section| section[1] == "==================" || section[1].start_with?("[[ ") }
                          .map { |section| Zlib::Inflate.inflate(section[2]).force_encoding("UTF-8") }
          raise "Packager differs from development loader" unless sources == loaded.map(&:last)
        end
      end
    RUBY
    output, state = Open3.capture2e(RbConfig.ruby, "-e", code, repo)
    assert state.success?, output
  end

  def test_combine_without_flag_does_not_add_marker
    check_combine(false)
  end

  def test_combine_release_adds_marker_as_first_section
    check_combine(true)
  end

  def test_combine_warns_about_empty_key_only_in_blocked_release
    tool = File.expand_path("../../tools/scripts_combine.rb", __dir__)
    WriteGuard.unguarded do
      [[false, true, false], [true, false, false], [true, true, false], [true, true, true]].each do |release, block_debug, key_present|
        Dir.mktmpdir("release_debug") do |folder|
          FileUtils.cp(tool, folder)
          settings = File.join(folder, "Data/Scripts/001_Settings")
          FileUtils.mkdir_p(settings)
          File.write(File.join(settings, "002_Settings.rb"), "BLOCK_DEBUG_IN_RELEASE = #{block_debug}\n")
          if key_present
            key_folder = File.join(folder, "Data/Scripts/003_Technical/DebugLock")
            FileUtils.mkdir_p(key_folder)
            pem = OpenSSL::PKey.generate_key("ED25519").public_to_pem
            File.write(File.join(key_folder, "000_DebugPublicKey.rb"), "PUBLIC_KEY_PEM = <<~PEM\n#{pem}PEM\n")
          end
          arguments = release ? ["--release"] : []
          output, state = Open3.capture2e(RbConfig.ruby, "scripts_combine.rb", *arguments, chdir: folder)
          assert state.success?, output
          assert_equal release && block_debug && !key_present, output.include?("ninguna licencia funcionará")
          assert_includes output, "ruby ../tools/debug_keys.rb publish" if release && block_debug && !key_present
          assert_includes output, "clave pública presente" if key_present
        end
      end
    end
  end

  def test_extract_skips_marker_and_allows_recombining_for_development
    extractor = File.expand_path("../../tools/scripts_extract.rb", __dir__)
    combiner = File.expand_path("../../tools/scripts_combine.rb", __dir__)
    WriteGuard.unguarded do
      Dir.mktmpdir("release_extract") do |folder|
        FileUtils.mkdir_p(File.join(folder, "Data"))
        sections = [[1, "RELEASE_BUILD", Zlib::Deflate.deflate("RELEASE_BUILD = true\n")]]
        10.times { |index| sections << [index + 2, "Script#{index}", Zlib::Deflate.deflate("value = #{index}\n")] }
        file = File.join(folder, "Data/Scripts.rxdata")
        File.binwrite(file, Marshal.dump(sections))
        output, state = Open3.capture2e(RbConfig.ruby, extractor, chdir: folder)
        assert state.success?, output
        extracted = Dir[File.join(folder, "Data/Scripts/**/*.rb")].sort
        assert_equal 10, extracted.length
        assert_equal (0...10).map { |index| "value = #{index}\n" }, extracted.map { |file| File.read(file) }
        output, state = Open3.capture2e(RbConfig.ruby, combiner, chdir: folder)
        assert state.success?, output
        assert_equal sections.drop(1).map { |section| section.drop(1) }, Marshal.load(File.binread(file)).map { |section| section.drop(1) }
      end
    end
  end

  private

  def check_combine(release)
    tool = File.expand_path("../../tools/scripts_combine.rb", __dir__)
    WriteGuard.unguarded do
      Dir.mktmpdir("release_combine") do |folder|
        # The documented invocation copies only this script into the game folder.
        FileUtils.cp(tool, folder)
        FileUtils.mkdir_p(File.join(folder, "Data/Scripts"))
        File.write(File.join(folder, "Data/Scripts/001_Main.rb"), "value = 1\n")
        arguments = release ? ["--release"] : []
        output, state = Open3.capture2e(RbConfig.ruby, "scripts_combine.rb", *arguments, chdir: folder)
        assert state.success?, output
        sections = Marshal.load(File.binread(File.join(folder, "Data/Scripts.rxdata")))
        expected = [["Main", "value = 1\n"]]
        expected.unshift(["RELEASE_BUILD", "RELEASE_BUILD = true\n"]) if release
        assert_equal expected, sections.map { |section| [section[1], Zlib::Inflate.inflate(section[2])] }
      end
    end
  end

  public

  def test_release_build_is_first_packed_section
    tool = File.expand_path("../../tools/crear_release.rb", __dir__)
    code = <<~'CODE'
      require "tmpdir"
      require ARGV.fetch(0)
      Dir.mktmpdir("release_guard") do |folder|
        pack_scripts(folder)
        sections = Marshal.load(File.binread(File.join(folder, "Data/Scripts.rxdata")))
        raise "Incorrect marker title" unless sections.first[1] == "RELEASE_BUILD"
        raise "Missing initial release marker" unless Zlib::Inflate.inflate(sections.first[2]) == "RELEASE_BUILD = true\n"
        raise "Missing game scripts" unless sections.length > 1
      end
    CODE
    output, state = Open3.capture2e(RbConfig.ruby, "-e", code, tool)
    assert state.success?, output
  end

  def test_guard_only_blocks_releases_without_valid_license_and_reapplies
    file = File.expand_path("../../LA BASE DE SKY/Data/Scripts/003_Technical/DebugLock/003_ReleaseGuard.rb", __dir__)
    code = <<~'CODE'
      code = File.read(ARGV.fetch(0))
      cases = [
        [nil, true, nil, true], [true, false, nil, true],
        [true, true, nil, false], [true, true, true, true],
        [true, true, false, false], [true, true, :error, false],
        [false, true, nil, true]
      ]
      cases.each do |release, block_debug, license, expected|
        environment = Module.new
        environment.const_set(:RELEASE_BUILD, release) unless release.nil?
        settings = Module.new
        settings.const_set(:BLOCK_DEBUG_IN_RELEASE, block_debug)
        environment.const_set(:Settings, settings)
        unless license.nil?
          unlock = Module.new
          unlock.define_singleton_method(:valid?) do
            raise Exception, "Unreadable license" if license == :error
            license
          end
          environment.const_set(:DebugUnlock, unlock)
        end
        # Simulate startup and an F12 restart by evaluating twice.
        2.times do
          $DEBUG = $TEST = true
          environment.module_eval(code, ARGV.fetch(0))
          raise "Incorrect debug state: #{[release, block_debug, license].inspect}" unless $DEBUG == expected && $TEST == expected
        end
      end
    CODE
    output, state = Open3.capture2e(RbConfig.ruby, "-e", code, file)
    assert state.success?, output
  end
end
