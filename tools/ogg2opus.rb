#!/usr/bin/env ruby
# frozen_string_literal: true

# Converts Ogg Vorbis files to Opus, rescaling the loop tags.
#
# Opus always plays at 48 kHz, but LOOPSTART / LOOPLENGTH are sample counts at
# the source rate. This script scales them by 48000 / source_rate so the loop
# lands on the same moment. Requires ffmpeg and ffprobe (with libopus) on PATH
# and the MKXP-Z build that includes Opus support.
#
# Usage:
#   ruby tools/ogg2opus.rb [-b 96k] [-o OUTDIR] [--ext .opus|.ogg] FILE_OR_DIR...
#
# Without -o the converted file is written next to each input. Inputs are never
# deleted. Use "--ext .ogg" together with -o to keep the filenames the game
# already references (Opus inside an Ogg container).

require "json"
require "open3"
require "optparse"
require "fileutils"

OPUS_RATE = 48_000
LOOP_TAGS = %w[LOOPSTART LOOPLENGTH].freeze

# Returns [codec_name, sample_rate, tags] for the first audio stream.
def probe(path)
  out, status = Open3.capture2(
    "ffprobe", "-v", "error", "-select_streams", "a:0",
    "-show_entries", "stream=codec_name,sample_rate:stream_tags:format_tags",
    "-of", "json", path
  )
  raise "ffprobe failed for #{path}" unless status.success?

  data = JSON.parse(out)
  stream = data.fetch("streams").first
  # Vorbis keeps comments on the stream; some muxers put them on the format.
  tags = (data.dig("format", "tags") || {}).merge(stream["tags"] || {})
  [stream["codec_name"], stream["sample_rate"].to_i, tags]
end

def convert(src, dst, bitrate)
  codec, rate, tags = probe(src)
  if codec == "opus"
    puts "skip (already opus): #{src}"
    return
  end

  meta = tags.reject { |key, _| LOOP_TAGS.include?(key.upcase) }
  loop_tags = tags.select { |key, _| LOOP_TAGS.include?(key.upcase) }
                  .transform_keys(&:upcase)
  unless loop_tags.empty?
    scale = OPUS_RATE.fdiv(rate)
    loop_tags.each { |key, value| meta[key] = (value.to_i * scale).round.to_s }
    puts format("%s: loop tags x%.5f (%d -> %d Hz)", File.basename(src), scale, rate, OPUS_RATE)
  end

  cmd = ["ffmpeg", "-nostdin", "-loglevel", "error", "-y", "-i", src,
         "-map_metadata", "-1", "-c:a", "libopus", "-b:a", bitrate]
  meta.each { |key, value| cmd.push("-metadata", "#{key}=#{value}") }
  cmd << dst
  raise "ffmpeg failed for #{src}" unless system(*cmd)

  puts "#{src} -> #{dst} (#{File.size(src) / 1024} KiB -> #{File.size(dst) / 1024} KiB)"
end

options = { bitrate: "96k", ext: ".opus", outdir: nil }
parser = OptionParser.new do |opts|
  opts.banner = "Usage: ruby tools/ogg2opus.rb [options] FILE_OR_DIR..."
  opts.on("-b", "--bitrate RATE", "Opus bitrate (default 96k)") { |v| options[:bitrate] = v }
  opts.on("-o", "--outdir DIR", "Write results here instead of next to the input") { |v| options[:outdir] = v }
  opts.on("--ext EXT", %w[.opus .ogg], "Output extension: .opus (default) or .ogg") { |v| options[:ext] = v }
end
parser.parse!

if ARGV.empty?
  puts parser
  exit 1
end

files = ARGV.flat_map do |path|
  File.directory?(path) ? Dir.glob(File.join(path, "**", "*.ogg")).sort : [path]
end

files.each do |src|
  dir = options[:outdir] || File.dirname(src)
  dst = File.join(dir, File.basename(src, ".*") + options[:ext])
  if File.expand_path(dst) == File.expand_path(src)
    puts "skip (output would overwrite input, use -o): #{src}"
    next
  end
  FileUtils.mkdir_p(dir)
  convert(src, dst, options[:bitrate])
end
