#!/bin/sh
# Lanzador para Zed (.zed/debug.json). Zed ejecuta `rdbg --open --port N -c -- <este script>`
# y le pasa el puerto en RUBY_DEBUG_PORT. El depurador del juego va embebido en el
# ejecutable, así que se descartan las variables que rdbg inyecta para Ruby del sistema.
cd "$(dirname "$0")/../LA BASE DE SKY" || exit 1
unset RUBYOPT RUBYLIB RUBY_DEBUG_ADDED_RUBYOPT RUBY_DEBUG_OPEN
[ -n "$RUBY_DEBUG_PORT" ] && export LBDS_DEBUG_PORT="$RUBY_DEBUG_PORT"
export LBDS_DEBUG="${LBDS_DEBUG:-wait}"
exec ./Game_Linux debug "$@"
