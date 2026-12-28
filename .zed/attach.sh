#!/bin/sh
# Conecta Zed a un juego ya abierto (Maker Studio, Game_Linux con LBDS_DEBUG o Debugger/enabled).
# Zed ejecuta `rdbg --open --port N -c -- <este script>` y se conecta a N; este script
# reenvía N al puerto del juego (LBDS_DEBUG_PORT, por defecto 12345).
unset RUBYOPT RUBYLIB RUBY_DEBUG_ADDED_RUBYOPT RUBY_DEBUG_OPEN
exec ruby -e '
require "socket"
listen_port = Integer(ENV.fetch("RUBY_DEBUG_PORT"))
game_port = Integer(ENV["LBDS_DEBUG_PORT"] || "12345")
server = TCPServer.new("127.0.0.1", listen_port)
client = server.accept
begin
  game = TCPSocket.new("127.0.0.1", game_port)
rescue SystemCallError
  warn("[Debugger] No hay ningún juego escuchando en 127.0.0.1:#{game_port}. Inicia el juego con el depurador activo.")
  exit(1)
end
[[client, game], [game, client]].map do |from, to|
  Thread.new do
    IO.copy_stream(from, to) rescue nil
    to.close_write rescue nil
  end
end.each(&:join)
'
