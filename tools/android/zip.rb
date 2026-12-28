# ZIP clásico por bloques: no carga los archivos del juego en memoria.
require "zlib"

module AndroidApk
  class Error < StandardError; end
  UINT32_MAX = 0xffffffff
  BUFFER_SIZE = 1024 * 1024

  # ponytail: ZIP clásico hasta 65534 entradas y <4 GB; añadir ZIP64 si los juegos superan esos límites.
  module Zip
    Entry = Struct.new(:name, :method, :crc, :compressed_size, :size, :offset, keyword_init: true)

    def self.read_exact(io, size)
      data = io.read(size)
      raise Error, "ZIP truncado." unless data && data.bytesize == size
      data
    end

    class Reader
      attr_reader :entries

      def initialize(io)
        @io = io
        raise Error, "APK de 4 GB o más; ZIP64 no está soportado." if io.size >= UINT32_MAX
        io.seek([io.size - 65557, 0].max)
        tail = io.read
        position = tail.rindex("PK\x05\x06".b)
        raise Error, "No se encontró el directorio ZIP del APK." unless position
        ending = tail.byteslice(position..)
        raise Error, "Final ZIP no válido." unless ending.bytesize >= 22
        _signature, disk, cd_disk, disk_count, count, length, offset, comment = ending.unpack("VvvvvVVv")
        unless disk.zero? && cd_disk.zero? && disk_count == count && ending.bytesize == 22 + comment
          raise Error, "ZIP multipartes o final ZIP no válido."
        end
        if count == 0xffff || length == UINT32_MAX || offset == UINT32_MAX
          raise Error, "ZIP64 no está soportado (máximo 65534 archivos y menos de 4 GB)."
        end
        raise Error, "Directorio ZIP fuera del APK." if offset + length > io.size - ending.bytesize
        io.seek(offset)
        @entries = []
        names = {}
        count.times do
          header = Zip.read_exact(io, 46).unpack("VvvvvvvVVVvvvvvVV")
          sig, _made, _need, flags, method, _time, _date, crc, compressed, size,
            name_size, extra_size, comment_size, start_disk, _internal, _external, local = header
          unless sig == 0x02014b50 && start_disk.zero? && (flags & 1).zero? && [0, 8].include?(method)
            raise Error, "Entrada ZIP no compatible."
          end
          raise Error, "Entrada ZIP64 no compatible." if [compressed, size, local].include?(UINT32_MAX)
          name = Zip.read_exact(io, name_size).force_encoding(Encoding::UTF_8)
          unless name.valid_encoding? && !name.start_with?("/") && !name.include?("\\") &&
                 !name.split("/").any? { |part| part == ".." || part == "." } && !names[name]
            raise Error, "Ruta ZIP no válida o duplicada: #{name.inspect}"
          end
          names[name] = true
          Zip.read_exact(io, extra_size + comment_size)
          @entries << Entry.new(name: name, method: method, crc: crc, compressed_size: compressed, size: size, offset: local)
        end
        raise Error, "Tamaño del directorio ZIP incorrecto." unless io.pos == offset + length
        @data_end = offset
      end

      def data(entry)
        raise Error, "Entrada demasiado grande para leer en memoria." if entry.size > 16 * BUFFER_SIZE
        seek_entry(entry)
        compressed = Zip.read_exact(@io, entry.compressed_size)
        if entry.method == 8
          inflater = Zlib::Inflate.new(-Zlib::MAX_WBITS)
          begin
            data = inflater.inflate(compressed) + inflater.finish
          ensure
            inflater.close
          end
        else
          data = compressed
        end
        unless data.bytesize == entry.size && Zlib.crc32(data) == entry.crc
          raise Error, "CRC o tamaño incorrecto: #{entry.name}"
        end
        data
      end

      def copy(entry, writer)
        seek_entry(entry)
        writer.copy(entry, @io)
      end

      private

      def seek_entry(entry)
        @io.seek(entry.offset)
        header = Zip.read_exact(@io, 30).unpack("VvvvvvVVVvv")
        raise Error, "Cabecera local ZIP incorrecta." unless header[0] == 0x04034b50 && header[3] == entry.method
        name = Zip.read_exact(@io, header[-2]).force_encoding(Encoding::UTF_8)
        raise Error, "Nombre local ZIP incorrecto." unless name == entry.name
        @io.seek(header[-1], IO::SEEK_CUR)
        raise Error, "Datos ZIP fuera del APK." if @io.pos + entry.compressed_size > @data_end
      end
    end

    class Writer
      attr_reader :directory_offset, :directory_size, :ending

      def initialize(io)
        @io = io
        @entries = []
        @names = {}
      end

      def copy(entry, source)
        offset = start_entry(entry.name, entry.method)
        IO.copy_stream(source, @io, entry.compressed_size)
        finish_entry(entry.name, entry.method, entry.crc, entry.compressed_size, entry.size, offset)
      end

      def add(name, source, stored: false, digest: nil)
        method = stored ? 0 : 8
        offset = start_entry(name, method)
        data_offset = @io.pos
        crc = size = 0
        deflater = Zlib::Deflate.new(Zlib::DEFAULT_COMPRESSION, -Zlib::MAX_WBITS) unless stored
        begin
          while (buffer = source.read(BUFFER_SIZE))
            size += buffer.bytesize
            check_size(size)
            crc = Zlib.crc32(buffer, crc)
            digest&.update(buffer)
            @io.write(stored ? buffer : deflater.deflate(buffer))
            check_size(@io.pos)
          end
          @io.write(deflater.finish) if deflater
        ensure
          deflater&.close
        end
        finish_entry(name, method, crc, @io.pos - data_offset, size, offset)
      end

      def finish
        @directory_offset = @io.pos
        @entries.each { |record| @io.write(record) }
        @directory_size = @io.pos - @directory_offset
        @ending = [0x06054b50, 0, 0, @entries.size, @entries.size, @directory_size, @directory_offset, 0].pack("VvvvvVVv")
        @io.write(@ending)
        check_size(@io.pos)
      end

      private

      def check_size(size)
        raise Error, "APK de 4 GB o más; reduce los datos del juego." if size >= UINT32_MAX
      end

      def start_entry(name, method)
        raise Error, "Demasiados archivos: ZIP clásico admite hasta 65534." if @entries.size >= 65534
        raise Error, "Entrada duplicada: #{name}" if @names[name]
        @names[name] = true
        name = name.encode(Encoding::UTF_8).b
        raise Error, "Nombre ZIP demasiado largo." if name.bytesize > 65535
        offset = @io.pos
        alignment = name.match?(%r{\Alib/[^/]+/[^/]+\.so\z}) ? 16384 : 4
        padding = method.zero? ? (-(offset + 30 + name.bytesize)) % alignment : 0
        padding += alignment if padding.positive? && padding < 4
        extra = padding.zero? ? "".b : [0xffff, padding - 4].pack("vv") + "\0".b * (padding - 4)
        @io.write([0x04034b50, 20, 0x800, method, 0, 0x21, 0, 0, 0, name.bytesize, extra.bytesize].pack("VvvvvvVVVvv"))
        @io.write(name)
        @io.write(extra)
        offset
      end

      def finish_entry(name, method, crc, compressed, size, offset)
        check_size(@io.pos)
        position = @io.pos
        @io.seek(offset + 14)
        @io.write([crc, compressed, size].pack("VVV"))
        @io.seek(position)
        encoded = name.encode(Encoding::UTF_8).b
        @entries << [0x02014b50, 20, 20, 0x800, method, 0, 0x21, crc, compressed, size,
                     encoded.bytesize, 0, 0, 0, 0, 0, offset].pack("VvvvvvvVVVvvvvvVV") + encoded
      end
    end
  end
end
