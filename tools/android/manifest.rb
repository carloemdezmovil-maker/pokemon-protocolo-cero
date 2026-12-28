# Reescribe AXML manteniendo los índices de recursos y los chunks desconocidos.
module AndroidApk
  module Manifest
    module_function

    def uint16(data, offset)
      bytes = data.byteslice(offset, 2)
      raise Error, "AXML truncado." unless bytes && bytes.bytesize == 2
      bytes.unpack1("v")
    end

    def uint32(data, offset)
      bytes = data.byteslice(offset, 4)
      raise Error, "AXML truncado." unless bytes && bytes.bytesize == 4
      bytes.unpack1("V")
    end

    def chunks(data)
      result = []
      offset = uint16(data, 2)
      raise Error, "AndroidManifest.xml no es AXML." unless uint16(data, 0) == 3 && uint32(data, 4) == data.bytesize && offset == 8
      while offset < data.bytesize
        size = uint32(data, offset + 4)
        header_size = uint16(data, offset + 2)
        raise Error, "Chunk AXML no válido." if header_size < 8 || size < header_size || offset + size > data.bytesize
        result << data.byteslice(offset, size)
        offset += size
      end
      result
    end

    def read_length(data, offset, utf8)
      unit = utf8 ? 1 : 2
      value = utf8 ? data.getbyte(offset) : uint16(data, offset)
      raise Error, "String AXML truncado." unless value
      high = utf8 ? 0x80 : 0x8000
      return [value, offset + unit] if (value & high).zero?
      rest = utf8 ? data.getbyte(offset + unit) : uint16(data, offset + unit)
      raise Error, "Longitud AXML truncada." unless rest
      [((value & (high - 1)) << (utf8 ? 8 : 16)) | rest, offset + 2 * unit]
    end

    def strings(pool)
      raise Error, "String pool AXML no compatible." unless uint16(pool, 2) == 28 && uint32(pool, 12).zero?
      count = uint32(pool, 8)
      utf8 = (uint32(pool, 16) & 0x100) != 0
      start = uint32(pool, 20)
      raise Error, "Índice de strings AXML incorrecto." if start < 28 + 4 * count || start > pool.bytesize
      Array.new(count) do |index|
        offset = start + uint32(pool, 28 + 4 * index)
        length, offset = read_length(pool, offset, utf8)
        length, offset = read_length(pool, offset, true) if utf8
        size = length * (utf8 ? 1 : 2)
        value = pool.byteslice(offset, size)
        raise Error, "String AXML fuera del pool." unless value && value.bytesize == size
        value.force_encoding(utf8 ? Encoding::UTF_8 : Encoding::UTF_16LE).encode(Encoding::UTF_8)
      end
    end

    def string_pool(values)
      # ponytail: emitir UTF-16 simplifica el escritor; añadir UTF-8 si el manifest crece mucho.
      body = "".b
      offsets = values.map do |value|
        offset = body.bytesize
        encoded = value.encode(Encoding::UTF_16LE).b
        length = encoded.bytesize / 2
        body << (length < 0x8000 ? [length].pack("v") : [(length >> 16) | 0x8000, length & 0xffff].pack("vv"))
        body << encoded << "\0\0".b
        offset
      end
      body << "\0".b * (-body.bytesize % 4)
      start = 28 + 4 * values.size
      [1, 28, start + body.bytesize, values.size, 0, 0, start, 0].pack("vvVVVVVV") + offsets.pack("V*") + body
    end

    def attributes(parts, values)
      attributes = {}
      parts.each do |part|
        next unless uint16(part, 0) == 0x0102
        element = values.fetch(uint32(part, 20))
        start = 16 + uint16(part, 24)
        stride = uint16(part, 26)
        count = uint16(part, 28)
        raise Error, "Atributos AXML no válidos." if stride < 20 || start + stride * count > part.bytesize
        count.times do |index|
          offset = start + stride * index
          name = values.fetch(uint32(part, offset + 4))
          attributes[[element, name]] = [part, offset]
        end
      end
      attributes
    end

    def rewrite(data, application_id:, label:, version_code:, version_name:)
      parts = chunks(data)
      pool_index = parts.index { |part| uint16(part, 0) == 1 }
      raise Error, "Falta el string pool AXML." unless pool_index
      values = strings(parts[pool_index])
      attrs = attributes(parts, values)
      package_part, package_offset = attrs.fetch(["manifest", "package"])
      old_package = values.fetch(uint32(package_part, package_offset + 16))
      raise Error, "Se requiere el APK base io.github.mkxpz.base." unless old_package == "io.github.mkxpz.base"
      values.map! { |value| value == old_package || value.start_with?(old_package + ".") ? application_id + value.delete_prefix(old_package) : value }
      { ["manifest", "versionName"] => version_name, ["application", "label"] => label }.each do |attribute, value|
        part, offset = attrs.fetch(attribute)
        raise Error, "#{attribute.last} debe ser un literal en el APK base." unless part.getbyte(offset + 15) == 3
        index = values.size
        values << value
        part[offset + 8, 4] = [index].pack("V")
        part[offset + 16, 4] = [index].pack("V")
      end
      part, offset = attrs.fetch(["manifest", "versionCode"])
      raise Error, "versionCode AXML no es entero." unless part.getbyte(offset + 15) == 0x10
      part[offset + 8, 4] = [UINT32_MAX].pack("V")
      part[offset + 16, 4] = [version_code].pack("V")
      parts[pool_index] = string_pool(values)
      body = parts.join
      [3, 8, body.bytesize + 8].pack("vvV") + body
    rescue KeyError, IndexError, EncodingError => error
      raise Error, "Manifest del APK base incompatible: #{error.message}"
    end
  end
end
