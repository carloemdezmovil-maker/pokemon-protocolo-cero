# APK Android con Ruby

Solo necesitas el Ruby del sistema con sus bibliotecas estándar (`openssl`,
`zlib`, etc.). No se invocan Java, Gradle, SDK, NDK, zipalign ni apksigner.
Android mínimo: 8.0 (API 26), dispositivo ARM de 64 bits.

## Desde crear_release.rb

1. El APK base de MKXP-Z viene con La Base de Sky: `mkxpz-android.apk`, junto a
   `Game.ini` y `Z-universal.app.zip`. Si lo borraste, cópialo de nuevo desde
   la base (se publica también en las releases del motor como
   `mkxpz-android-base.apk`; renómbralo).
2. Ejecuta `ruby tools/crear_release.rb` y responde **s** a
   `¿Generar también el APK de Android? (s/N)`.
3. La primera vez, introduce un identificador como `com.tuautor.tujuego` y,
   opcionalmente, la ruta a un PNG cuadrado. Intro conserva el icono de la base.
   Recomendado: 192×192; no se redimensiona, Android escala el mismo PNG para
   ambas densidades. Una ruta relativa de icono parte de la carpeta del juego.
4. Recoge `_RELEASES/<nombre>_Android.apk`. Se incluye en el resumen final.

El paso usa la copia de release después de compilar textos y empaquetar scripts,
antes de borrar las carpetas temporales. No incluye el APK base en las releases
de escritorio. Si falta la plantilla o falla Android, lo indica y continúa con
las releases de escritorio. Responder N mantiene el flujo de escritorio.

`tools/android.json` guarda `applicationId`, `icon` y el último `versionCode`.
El código se incrementa en cada intento aceptado (un fallo puede dejar un hueco).
El nombre visible sale de `Title` en `Game.ini`; `versionName` sale de
`GAME_VERSION`, como las otras releases. Edita el JSON para cambiar el icono.
Mantén el identificador para que una actualización conserve los datos de la app.

La primera compilación crea `tools/keys/android.pem`: clave RSA privada y
certificado autofirmado. **Haz una copia de seguridad privada. Si pierdes esa
clave, no podrás actualizar las instalaciones existentes.** No la distribuyas.
La clave y los ajustes locales están ignorados por Git; no se regeneran claves
existentes dañadas. El mismo identificador y certificado permiten actualizar;
identificadores distintos tienen sus propios datos y guardados.

## Usar la biblioteca con otra release preparada

Guarda este ejemplo como un script Ruby o adapta sus rutas:

```ruby
require_relative "tools/android_apk"

AndroidApk.build(
  base_apk: "LA BASE DE SKY/mkxpz-android.apk",
  game_dir: "/ruta/a/la/release/preparada",
  output: "/ruta/de/salida/Mi_Juego_Android.apk",
  application_id: "com.tuautor.tujuego",
  label: "Mi juego",
  version_code: 1,
  version_name: "1.0",
  # icon: "/ruta/a/icono.png", # opcional; PNG cuadrado
  key_path: "tools/keys/android.pem"
)
```

La carpeta debe estar lista para jugar: la biblioteca no compila los scripts
sueltos ni las traducciones. La salida debe quedar fuera de esa carpeta.
La biblioteca no incrementa versiones por sí sola; el flujo de release sí.

## Formato y límites

- Reescribe el string pool del manifest binario, incluidos los permisos derivados
  del paquete, la etiqueta y la versión. Parchea también `versionCode`. Las clases
  Java y `resources.arsc` mantienen su identidad interna.
- Usa los PNG fijos `res/mipmap/mkxpz_game_icon.png` y
  `res/mipmap-xxxhdpi-v4/mkxpz_game_icon.png`. Una plantilla incompatible se rechaza.
- Copia bajo `assets/game/`. Graphics/Audio van sin compresión; el instalador los
  lee directamente desde el APK. El resto va deflated y se extrae al arrancar.
- Excluye los mismos archivos de escritorio que `android/package-game.sh`:
  ocultos, EXE/DLL/LNK/URL/DESKTOP/ZIP/APK (extensiones sin distinguir mayúsculas),
  `lib64/`, `Game_Linux`, `graphify-out/`, `poke_updater/`, `MapExporter/`,
  `AGENTS.md`, `CLAUDE.md`, `skills-lock.json`, `*.makerstudio` y `_RELEASES/` raíz.
  Materializa enlaces simbólicos a archivos/carpetas; rechaza ciclos y archivos
  especiales. No escribe en el origen.
- `game.version` es el SHA-256 de los registros `sha256sum --zero` de cada
  archivo, con nombres `game/<ruta>` ordenados por bytes (`LC_ALL=C`), igual que
  el script del motor. Un cambio de nombre o contenido cambia el marcador.
- Escribe ZIP clásico por bloques de 1 MB. No carga el juego entero en RAM.
  Admite offsets de más de 2 GB; rechaza APK de 4 GB o más, ZIP64 y más de
  65534 entradas. Necesita espacio para un APK temporal sin firma y otro firmado
  (y, si existe, la salida anterior), además de la copia de release de escritorio.
- Alinea entradas STORED a 4 bytes y bibliotecas `.so` a 16 KB. Conserva las
  bibliotecas sin comprimir, como exige `extractNativeLibs=false` en la plantilla.
- Firma con APK Signature Scheme v2, RSA-2048/SHA-256. No hace falta firma v1 en
  API 26. Descarta firmas anteriores. La salida anterior solo se sustituye una
  vez terminado y sincronizado el archivo nuevo.

## Verificación

Pruebas de la herramienta, sin arrancar ni cargar el motor:

```bash
ruby -I tests -r framework -r ./tests/cases/test_android_apk -e 'exit(TestRunner.run(verbose: true) ? 0 : 1)'
```

También entran en `ruby tests/run.rb -n TestAndroidApk` con el runner habitual.
Cubren manifest UTF-8/UTF-16, permisos, Unicode, contenido/hash, compresión,
alineación, firma y alteración de datos, claves, ajustes persistentes, offsets
superiores a 2 GB y rechazo de 4 GB.

El mantenedor puede comprobar el resultado con `apksigner verify --verbose`,
`aapt2 dump badging` y `zipalign -c -P 16 -v 4`; el maker no necesita esas herramientas.
En el teléfono: instalar, comprobar nombre/icono y arranque, cargar partida,
abrir menús, probar gráficos/audio y guardar/recargar. Para actualizar: conservar
identificador y clave, generar otra versión y comprobar que conserve la partida.
Revisar `errorlog.txt`, `mkxp.log` y logcat si falla.
