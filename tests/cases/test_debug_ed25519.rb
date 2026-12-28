require "digest"
require "openssl"
require "open3"
require "rbconfig"

class TestDebugEd25519 < TestCase
  VECTORS = [
    ["TEST 1",
     "d75a980182b10ab7d54bfed3c964073a0ee172f3daa62325af021a68f707511a", "",
     "e5564300c360ac729086e2cc806e828a84877f1eb8e5d974d873e065224901555fb8821590a33bacc61e39701cf9b46bd25bf5f0595bbe24655141438e7a100b"],
    ["TEST 2",
     "3d4017c3e843895a92b70aa74d1b7ebc9c982ccf2ec4968cc0cd55f12af4660c", "72",
     "92a009a9f0d4cab8720e820b5f642540a2b27b5416503f8fb3762223ebdb69da085ac1e43e15996e458f3613d0f11d8c387b2eaeb4302aeeb00d291612bb0c00"],
    ["TEST 3",
     "fc51cd8e6218a1a38da47ed00230f0580816ed13ba3303ac5deb911548908025", "af82",
     "6291d657deec24024827e69c3abe01a30ce548a284743a445e3680d7db5ac3ac18ff9b538d16f290ae67f760984dc6594a7c15e9716ed28dc027beceea1ec40a"],
    ["TEST SHA(abc)",
     "ec172b93ad5e563bf4932c70e1245034c35467ef2efd4d64ebf819683467e2bf",
     "ddaf35a193617abacc417349ae20413112e6fa4e89a97ea20a9eeee64b55d39a2192992a274fc1a836ba3c23a3feebbd454d4423643ce80e2a9ac94fa54ca49f",
     "dc2a4459e7369633a52b1bf277839a00201009a3efbf3ecb69bea2186c26b58909351fc9ac90b3ecfdfbc7c66431e0303dca179c138ac17ad9bef1177331a704"]
  ].freeze

  VECTORS.each_with_index do |vector, index|
    define_method("test_rfc8032_#{index + 1}") do
      name, key_hex, message_hex, signature_hex = vector
      key, message, signature = [key_hex, message_hex, signature_hex].map { |hex| [hex].pack("H*") }
      assert DebugEd25519.verify(key, signature, message), name
      refute DebugEd25519.verify(key, signature, message + "\0"), "#{name}: tampered message"
      refute DebugEd25519.verify(key, tamper(signature), message), "#{name}: tampered signature"
      refute DebugEd25519.verify(tamper(key), signature, message), "#{name}: tampered key"
    end
  end

  def test_sha512_padding_and_binary_bytes
    [0, 111, 112, 128, 239, 1000].each do |length|
      message = Array.new(length) { |index| index % 256 }.pack("C*")
      assert_equal Digest::SHA512.digest(message), DebugEd25519.sha512(message), "SHA-512: #{length} bytes"
    end
    assert_equal Digest::SHA512.digest("Pokémon"), DebugEd25519.sha512("Pokémon")
  end

  def test_random_openssl_signatures
    3.times do
      private_key = OpenSSL::PKey.generate_key("ED25519")
      key = DebugEd25519.key_from_pem(private_key.public_to_pem)
      refute_nil key
      [0, 1, 112, 1000].each do |length|
        message = OpenSSL::Random.random_bytes(length)
        signature = private_key.sign(nil, message)
        assert DebugEd25519.verify(key, signature, message)
        refute DebugEd25519.verify(key, signature, message + "\0")
      end
    end
  end

  def test_rejects_invalid_lengths_and_types
    key, message, signature = first_vector
    ["", key.byteslice(0, 31), key + "\0", nil, 32].each do |invalid|
      refute DebugEd25519.verify(invalid, signature, message)
    end
    ["", signature.byteslice(0, 63), signature + "\0", nil, 64].each do |invalid|
      refute DebugEd25519.verify(key, invalid, message)
    end
    refute DebugEd25519.verify(key, signature, nil)
  end

  def test_rejects_noncanonical_scalars
    key, message, signature = first_vector
    scalar = signature.byteslice(32, 32).unpack1("H*").scan(/../).reverse.join.to_i(16)
    [DebugEd25519::ORDER, scalar + DebugEd25519::ORDER, (1 << 256) - 1].each do |invalid|
      refute DebugEd25519.verify(key, signature.byteslice(0, 32) + encode_integer(invalid), message)
    end
  end

  def test_rejects_invalid_and_small_order_points
    key, message, signature = first_vector
    [DebugEd25519::PRIME, DebugEd25519::PRIME + 1, 2,
     1 | (1 << 255), 0, 1, DebugEd25519::PRIME - 1].each do |invalid|
      point = encode_integer(invalid)
      refute DebugEd25519.verify(point, signature, message)
      refute DebugEd25519.verify(key, point + signature.byteslice(32, 32), message)
    end
    identity = encode_integer(1)
    refute DebugEd25519.verify(identity, identity + encode_integer(0), "forgery")
  end

  def test_pem_requires_exact_ed25519_prefix_and_length
    key, = first_vector
    der = DebugEd25519::DER_PREFIX + key
    assert_equal key, DebugEd25519.key_from_pem(pem(der))
    assert_equal key, DebugEd25519.key_from_pem(pem(der).gsub("\n", "\r\n"))
    [tamper(der), der.byteslice(0, der.bytesize - 1), der + "\0"].each do |invalid|
      assert_nil DebugEd25519.key_from_pem(pem(invalid))
    end
    ["", nil, "-----BEGIN PUBLIC KEY-----\n!\n-----END PUBLIC KEY-----",
     pem(der).sub("PUBLIC KEY", "PRIVATE KEY"), pem(der) + "garbage"].each do |invalid|
      assert_nil DebugEd25519.key_from_pem(invalid)
    end
  end

  def test_load_order_and_no_dependencies
    folder = File.join(TestGame::GAME_DIR, "Data", "Scripts", "003_Technical", "DebugLock")
    names = %w[000_DebugPublicKey.rb 001_DebugEd25519.rb 002_DebugUnlock.rb 003_ReleaseGuard.rb]
    assert_equal names, Dir.children(folder).sort
    source = File.read(File.join(folder, "002_DebugUnlock.rb"))
    refute source.match?(/require\s*[\( ]\s*["']openssl["']/), "DebugUnlock must not load openssl"
    key, message, signature = first_vector
    code = <<~RUBY
      module Kernel
        def require(name)
          raise LoadError, name
        end
      end
      #{names.map { |name| File.join(folder, name) }.inspect}.each { |path| load path }
      exit(DebugEd25519.verify(#{key.dump}, #{signature.dump}, #{message.dump}) ? 0 : 1)
    RUBY
    output, state = Open3.capture2e(RbConfig.ruby, "--disable-gems", "-e", code)
    assert state.success?, output
  end

  private

  def first_vector
    _, key, message, signature = VECTORS.first
    [key, message, signature].map { |hex| [hex].pack("H*") }
  end

  def tamper(bytes)
    result = bytes.dup
    result.setbyte(0, result.getbyte(0) ^ 1)
    result
  end

  def encode_integer(number)
    Array.new(32) { |index| (number >> (8 * index)) & 255 }.pack("C*")
  end

  def pem(der)
    "-----BEGIN PUBLIC KEY-----\n#{[der].pack('m0')}\n-----END PUBLIC KEY-----\n"
  end
end
