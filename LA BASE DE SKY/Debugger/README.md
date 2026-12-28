# Depurador de Ruby (VS Code)

Breakpoints, paso a paso, variables y consola de evaluación sobre los scripts de `Data/Scripts` y `Plugins`.

## Requisitos

1. Ejecutable de mkxp compilado con `use_debugger=true` (opción por defecto). Sustituye `Game_Linux` / `Game.exe`.
2. Extensión de VS Code **VSCode rdbg Ruby Debugger** (`KoichiSasada.vscode-rdbg`).
3. Abrir `Scripts.code-workspace` (raíz del repositorio).

## Uso

1. `Terminal > Ejecutar tarea > LBDS: iniciar juego con depurador`.
2. Poner breakpoints en cualquier `.rb` de `Data/Scripts` o `Plugins`.
3. F5 con la configuración **LBDS: conectar al depurador**.

`...(esperar conexión)`: el juego no arranca hasta que VS Code se conecta. Úsalo para breakpoints de arranque (carga de scripts y plugins).

Por línea de comandos: variable `LBDS_DEBUG=1` (o `wait`) y, opcionalmente, `LBDS_DEBUG_PORT` (por defecto 12345).

## Lanzar desde Maker Studio (o desde Game.exe)

Crea el archivo `Debugger/enabled` (vacío o con `1`; con `wait` el juego espera a VS Code). Mientras exista, cualquier arranque del juego abre el depurador. Bórralo, o escribe `off`, para desactivarlo. Está en `.gitignore`.

1. Lanza el juego desde Maker Studio.
2. En VS Code, F5 con **LBDS: conectar al depurador**. Hay que repetirlo en cada arranque del juego.
3. Al llegar a un breakpoint, VS Code para el juego.

## Zed

La extensión Ruby de Zed no admite `host`/`port` en `attach`: siempre lanza `rdbg` ella misma. Por eso `.zed/debug.json` tiene dos perfiles (F4, `debugger: start`):

- **LBDS: conectar al depurador**: igual que en VS Code. Inicia antes el juego con el depurador activo (Maker Studio con `Debugger/enabled`, o `LBDS_DEBUG=1 ./Game_Linux debug`) y lanza este perfil. `.zed/attach.sh` reenvía a Zed el puerto del juego (`LBDS_DEBUG_PORT`, por defecto 12345).
- **LBDS: iniciar juego con depurador**: Zed lanza el juego (`.zed/launch.sh`) y este espera la conexión (como `LBDS_DEBUG=wait`).

Requisitos: Ruby del sistema y la gema `debug` instalada para tu usuario (`gem install debug --user-install`). Zed lanza `rdbg` sin `GEM_HOME`, así que no encuentra la copia privada que instala su extensión y falla con `can't find gem debug` (en Zed se ve como "process exited before debugger attached").

## Cómo funciona

- `Data/Scripts.rxdata` (script Main) carga `Debugger/debugger.rb` solo si existe `LBDS_DEBUG` o el archivo `Debugger/enabled`. Sin ninguno de los dos el juego se comporta igual que siempre.
- Con el depurador activo, los scripts se evalúan con su ruta real (`$lbds_debug`) en lugar del nombre corto. Por eso los backtraces muestran rutas completas.
- La extensión C de la gema `debug` va enlazada en el ejecutable (`binding/debugger` en mkxp, `System.load_debug_ext`). `lib/` contiene la parte Ruby de la gema `debug` 1.6.3 (parcheada, ver marcas `LBDS`) y las librerías estándar que necesita.
- Escucha solo en `127.0.0.1`.

## Límites

- Al parar en un breakpoint el juego se congela (ventana sin respuesta) hasta continuar.
- Plugins: la ruta real se deduce de `Plugins/<nombre del plugin>/<archivo>`. Si la carpeta no se llama igual que el plugin, sus breakpoints no se activan.
- Sin autocompletado en la consola de depuración (no se incluye `irb`).
- El código recargado con F6 se evalúa con ruta relativa: sus breakpoints no se activan hasta reiniciar el juego.
