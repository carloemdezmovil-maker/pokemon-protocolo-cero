module DebugEd25519
  PRIME = (1 << 255) - 19
  ORDER = (1 << 252) + 27742317777372353535851937790883648493
  CURVE = (-121665 * 121666.pow(PRIME - 2, PRIME)) % PRIME
  SQRT_MINUS_ONE = 2.pow((PRIME - 1) / 4, PRIME)
  IDENTITY = [0, 1, 1, 0].freeze
  BASE_X = 15112221349535400772501151409588531511454012693041857206046113283949847762202
  BASE_Y = 46316835694926478169428394003475163141307993866256225615783033603165251855960
  BASE = [BASE_X, BASE_Y, 1, BASE_X * BASE_Y % PRIME].freeze
  DER_PREFIX = ["302a300506032b6570032100"].pack("H*").freeze
  MASK_64 = (1 << 64) - 1
  SHA512_STATE = [
    0x6a09e667f3bcc908, 0xbb67ae8584caa73b, 0x3c6ef372fe94f82b, 0xa54ff53a5f1d36f1,
    0x510e527fade682d1, 0x9b05688c2b3e6c1f, 0x1f83d9abfb41bd6b, 0x5be0cd19137e2179
  ].freeze
  SHA512_CONSTANTS = [
    0x428a2f98d728ae22, 0x7137449123ef65cd, 0xb5c0fbcfec4d3b2f, 0xe9b5dba58189dbbc,
    0x3956c25bf348b538, 0x59f111f1b605d019, 0x923f82a4af194f9b, 0xab1c5ed5da6d8118,
    0xd807aa98a3030242, 0x12835b0145706fbe, 0x243185be4ee4b28c, 0x550c7dc3d5ffb4e2,
    0x72be5d74f27b896f, 0x80deb1fe3b1696b1, 0x9bdc06a725c71235, 0xc19bf174cf692694,
    0xe49b69c19ef14ad2, 0xefbe4786384f25e3, 0x0fc19dc68b8cd5b5, 0x240ca1cc77ac9c65,
    0x2de92c6f592b0275, 0x4a7484aa6ea6e483, 0x5cb0a9dcbd41fbd4, 0x76f988da831153b5,
    0x983e5152ee66dfab, 0xa831c66d2db43210, 0xb00327c898fb213f, 0xbf597fc7beef0ee4,
    0xc6e00bf33da88fc2, 0xd5a79147930aa725, 0x06ca6351e003826f, 0x142929670a0e6e70,
    0x27b70a8546d22ffc, 0x2e1b21385c26c926, 0x4d2c6dfc5ac42aed, 0x53380d139d95b3df,
    0x650a73548baf63de, 0x766a0abb3c77b2a8, 0x81c2c92e47edaee6, 0x92722c851482353b,
    0xa2bfe8a14cf10364, 0xa81a664bbc423001, 0xc24b8b70d0f89791, 0xc76c51a30654be30,
    0xd192e819d6ef5218, 0xd69906245565a910, 0xf40e35855771202a, 0x106aa07032bbd1b8,
    0x19a4c116b8d2d0c8, 0x1e376c085141ab53, 0x2748774cdf8eeb99, 0x34b0bcb5e19b48a8,
    0x391c0cb3c5c95a63, 0x4ed8aa4ae3418acb, 0x5b9cca4f7763e373, 0x682e6ff3d6b2b8a3,
    0x748f82ee5defb2fc, 0x78a5636f43172f60, 0x84c87814a1f0ab72, 0x8cc702081a6439ec,
    0x90befffa23631e28, 0xa4506cebde82bde9, 0xbef9a3f7b2c67915, 0xc67178f2e372532b,
    0xca273eceea26619c, 0xd186b8c721c0c207, 0xeada7dd6cde0eb1e, 0xf57d4f7fee6ed178,
    0x06f067aa72176fba, 0x0a637dc5a2c898a6, 0x113f9804bef90dae, 0x1b710b35131c471b,
    0x28db77f523047d84, 0x32caab7b40c72493, 0x3c9ebe0a15c9bebc, 0x431d67c49c100d4c,
    0x4cc5d4becb3e42b6, 0x597f299cfc657e2a, 0x5fcb6fab3ad6faec, 0x6c44198c4a475817
  ].freeze

  class << self
    def verify(key, signature, message)
      return false if !key.is_a?(String) || key.bytesize != 32
      return false if !signature.is_a?(String) || signature.bytesize != 64
      return false if !message.is_a?(String)
      scalar = integer(signature.byteslice(32, 32))
      return false if scalar >= ORDER
      key_point = decompress(key)
      signature_point = decompress(signature.byteslice(0, 32))
      return false if key_point.nil? || signature_point.nil?
      return false if identity?(multiply(key_point, 8))
      return false if identity?(multiply(signature_point, 8))
      challenge = integer(sha512(signature.byteslice(0, 32).b + key.b + message.b)) % ORDER
      equal?(multiply(BASE, scalar), add(signature_point, multiply(key_point, challenge)))
    rescue StandardError
      false
    end

    def key_from_pem(pem)
      return nil if !pem.is_a?(String)
      parts = pem.match(/\A\s*-----BEGIN PUBLIC KEY-----\s+([A-Za-z0-9+\/=\s]+?)\s+-----END PUBLIC KEY-----\s*\z/)
      return nil if parts.nil?
      der = parts[1].gsub(/\s/, "").unpack1("m0")
      return nil if der.bytesize != DER_PREFIX.bytesize + 32
      return nil if !der.start_with?(DER_PREFIX)
      der.byteslice(DER_PREFIX.bytesize, 32)
    rescue StandardError
      nil
    end

    def sha512(message)
      length = message.bytesize * 8
      blocks = message.b + "\x80".b
      blocks << "\0".b * ((112 - blocks.bytesize) % 128)
      blocks << [length >> 64, length & MASK_64].pack("Q>2")
      state = SHA512_STATE.dup
      (0...blocks.bytesize).step(128) do |start|
        words = blocks.byteslice(start, 128).unpack("Q>16")
        16.upto(79) do |index|
          previous = words[index - 15]
          recent = words[index - 2]
          previous_sigma = rotate(previous, 1) ^ rotate(previous, 8) ^ (previous >> 7)
          recent_sigma = rotate(recent, 19) ^ rotate(recent, 61) ^ (recent >> 6)
          words[index] = (words[index - 16] + previous_sigma + words[index - 7] + recent_sigma) & MASK_64
        end
        working = state.dup
        80.times do |index|
          final_sigma = rotate(working[4], 14) ^ rotate(working[4], 18) ^ rotate(working[4], 41)
          choose = (working[4] & working[5]) ^ (~working[4] & working[6])
          temporary = (working[7] + final_sigma + choose + SHA512_CONSTANTS[index] + words[index]) & MASK_64
          initial_sigma = rotate(working[0], 28) ^ rotate(working[0], 34) ^ rotate(working[0], 39)
          majority = (working[0] & working[1]) ^ (working[0] & working[2]) ^ (working[1] & working[2])
          working = [(temporary + initial_sigma + majority) & MASK_64,
                     working[0], working[1], working[2], (working[3] + temporary) & MASK_64,
                     working[4], working[5], working[6]]
        end
        state = state.each_index.map { |index| (state[index] + working[index]) & MASK_64 }
      end
      state.pack("Q>8")
    end

    private

    def rotate(value, bits)
      ((value >> bits) | (value << (64 - bits))) & MASK_64
    end

    def integer(bytes)
      bytes.unpack1("H*").scan(/../).reverse.join.to_i(16)
    end

    def decompress(bytes)
      compressed = integer(bytes)
      sign_bit = compressed >> 255
      coordinate_y = compressed & ((1 << 255) - 1)
      return nil if coordinate_y >= PRIME
      squared_y = coordinate_y * coordinate_y % PRIME
      denominator = (CURVE * squared_y + 1) % PRIME
      return nil if denominator.zero?
      squared_x = (squared_y - 1) * denominator.pow(PRIME - 2, PRIME) % PRIME
      coordinate_x = squared_x.pow((PRIME + 3) / 8, PRIME)
      coordinate_x = coordinate_x * SQRT_MINUS_ONE % PRIME if coordinate_x * coordinate_x % PRIME != squared_x
      return nil if coordinate_x * coordinate_x % PRIME != squared_x
      return nil if coordinate_x.zero? && sign_bit == 1
      coordinate_x = PRIME - coordinate_x if (coordinate_x & 1) != sign_bit
      [coordinate_x, coordinate_y, 1, coordinate_x * coordinate_y % PRIME]
    end

    def add(left, right)
      product_a = (left[1] - left[0]) * (right[1] - right[0]) % PRIME
      product_b = (left[1] + left[0]) * (right[1] + right[0]) % PRIME
      product_c = 2 * CURVE * left[3] * right[3] % PRIME
      product_d = 2 * left[2] * right[2] % PRIME
      difference = (product_b - product_a) % PRIME
      lower = (product_d - product_c) % PRIME
      upper = (product_d + product_c) % PRIME
      sum = (product_b + product_a) % PRIME
      [difference * lower % PRIME, upper * sum % PRIME,
       lower * upper % PRIME, difference * sum % PRIME]
    end

    def multiply(point, scalar)
      result = IDENTITY
      while scalar > 0
        result = add(result, point) if scalar.odd?
        point = add(point, point)
        scalar >>= 1
      end
      result
    end

    def equal?(left, right)
      left[0] * right[2] % PRIME == right[0] * left[2] % PRIME &&
        left[1] * right[2] % PRIME == right[1] * left[2] % PRIME
    end

    def identity?(point)
      equal?(point, IDENTITY)
    end
  end
end
