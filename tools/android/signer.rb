# APK Signature Scheme v2: RSA PKCS#1 v1.5 con SHA-256 (Android API 24+).
require "openssl"
require "fileutils"

module AndroidApk
  module Signer
    ALGORITHM = 0x0103
    V2_BLOCK_ID = 0x7109871a
    MAGIC = "APK Sig Block 42".b
    module_function

    def identity(path)
      if !File.exist?(path)
        key = OpenSSL::PKey::RSA.new(2048)
        certificate = OpenSSL::X509::Certificate.new
        certificate.version = 2
        certificate.serial = OpenSSL::BN.rand(128).to_i
        certificate.subject = certificate.issuer = OpenSSL::X509::Name.parse("/CN=MKXP-Z Android")
        certificate.public_key = key.public_key
        certificate.not_before = Time.now - 300
        certificate.not_after = Time.now + 30 * 365 * 86400
        certificate.sign(key, OpenSSL::Digest.new("SHA256"))
        FileUtils.mkdir_p(File.dirname(path))
        File.open(path, File::WRONLY | File::CREAT | File::EXCL, 0o600) do |file|
          file.write(key.to_pem + certificate.to_pem)
          file.flush
          file.fsync
        end
        warn "AVISO: creada la clave de Android en #{path}. Haz una copia de seguridad. Si la pierdes, no podrás actualizar las instalaciones existentes del juego. No la compartas."
      end
      pem = File.binread(path)
      key = OpenSSL::PKey.read(pem)
      cert_pem = pem[/-----BEGIN CERTIFICATE-----.*?-----END CERTIFICATE-----/m]
      raise Error, "Falta el certificado en #{path}; no se regenerará la clave." unless cert_pem
      certificate = OpenSSL::X509::Certificate.new(cert_pem)
      unless key.is_a?(OpenSSL::PKey::RSA) && key.private? && key.n.num_bits >= 2048 &&
             certificate.check_private_key(key) && certificate.not_after > Time.now
        raise Error, "Clave o certificado Android no válido: #{path}. Restaura tu copia de seguridad."
      end
      [key, certificate]
    rescue OpenSSL::OpenSSLError => error
      raise Error, "No se pudo leer la clave Android #{path}: #{error.message}. No se regenerará."
    end

    def lp(bytes)
      [bytes.bytesize].pack("V") + bytes
    end

    def content_digest(io, directory_offset, directory_size, ending)
      lengths = [directory_offset, directory_size, ending.bytesize]
      count = lengths.sum { |size| (size + BUFFER_SIZE - 1) / BUFFER_SIZE }
      aggregate = OpenSSL::Digest.new("SHA256")
      aggregate.update("\x5a".b + [count].pack("V"))
      io.rewind
      lengths.first(2).each do |length|
        while length.positive?
          buffer = Zip.read_exact(io, [length, BUFFER_SIZE].min)
          aggregate.update(OpenSSL::Digest.digest("SHA256", "\xa5".b + [buffer.bytesize].pack("V") + buffer))
          length -= buffer.bytesize
        end
      end
      aggregate.update(OpenSSL::Digest.digest("SHA256", "\xa5".b + [ending.bytesize].pack("V") + ending))
      aggregate.digest
    end

    def block(digest, key, certificate)
      digests = lp([ALGORITHM].pack("V") + lp(digest))
      signed_data = lp(digests) + lp(lp(certificate.to_der)) + lp("")
      signatures = lp([ALGORITHM].pack("V") + lp(key.sign("SHA256", signed_data)))
      signer = lp(signed_data) + lp(signatures) + lp(key.public_key.to_der)
      value = lp(lp(signer))
      pair = [value.bytesize + 4].pack("Q<") + [V2_BLOCK_ID].pack("V") + value
      size = [pair.bytesize + 24].pack("Q<")
      size + pair + size + MAGIC
    end

    def sign(source, destination, writer, key, certificate)
      source.flush
      digest = content_digest(source, writer.directory_offset, writer.directory_size, writer.ending)
      signature = block(digest, key, certificate)
      raise Error, "APK firmado de 4 GB o más; reduce los datos." if source.size + signature.bytesize >= UINT32_MAX
      source.rewind
      IO.copy_stream(source, destination, writer.directory_offset)
      destination.write(signature)
      IO.copy_stream(source, destination, writer.directory_size)
      ending = writer.ending.dup
      ending[16, 4] = [writer.directory_offset + signature.bytesize].pack("V")
      destination.write(ending)
      destination.flush
      destination.fsync
    end
  end
end
