# Guía Operativa Local (PC + Android/Tablet) — Regreso a Madrid (3 de Enero)

> **Proyecto**: *Pokémon: Protocolo Cero* (sobre **La Base de Sky v1.3.2** / Pokémon Essentials v21.1)  
> **Objetivo**: Que el **3 de enero**, nada más sentarte frente a tu PC en Madrid, puedas clonar el repositorio, ejecutar los tests en 5 segundos, abrir los mapas en **Maker Studio**, probar el juego en escritorio y empaquetar tu primera build jugable para **móvil o tablet Android** sin pelearte con SDKs ni configuraciones oscuras.

---

## 1. Prerrequisitos en tu PC (Checklist de 5 minutos)

Solo necesitas **4 herramientas** instaladas en tu máquina (Windows, Linux o macOS):

1. **Git** (`git --version`) — Para clonar y sincronizar el repositorio con GitHub.
2. **Ruby 3.1 a 3.4** (`ruby -v`) — Con sus librerías estándar (`openssl`, `zlib`).
   - *Windows*: Instala **Ruby+Devkit 3.2 o 3.3 (x64)** desde [RubyInstaller.org](https://rubyinstaller.org/).
   - *Linux (Ubuntu/Debian)*: `sudo apt install ruby-full unzip zip`
   - *macOS*: Usa `brew install ruby` (Ruby 3.1+ en `PATH`).
   - **No hace falta instalar ninguna `gem`** para correr tests, generar la wiki ni compilar el APK de Android.
3. **Maker Studio** — El editor visual moderno multiplataforma compatible de serie con La Base de Sky (`La Base de Sky.makerstudio`) para pintar mapas con capas 4+, editar eventos y gestionar tilesets. *(Opcionalmente, en Windows también existe `Game.rxproj` para RPG Maker XP clásico, pero **Maker Studio** es el flujo recomendado).*
4. **VS Code** (o **Zed**) — Para editar plugins Ruby, PBS y documentación, y conectar el depurador paso a paso integrado en La Base de Sky.

> **¿Hace falta Android Studio, Java, Gradle, SDK o NDK para sacar versión Android?**  
> **NO.** La Base de Sky incorpora un empaquetador y firmador APK v2 escrito 100 % en Ruby puro (`tools/android_apk.rb`) sobre la plantilla nativa `LA BASE DE SKY/mkxpz-android.apk`.

---

## 2. Paso 1 — Clonar el Repositorio en Madrid

Abre tu terminal (PowerShell / Windows Terminal, Bash o Zsh) en la carpeta donde guardes tus proyectos y ejecuta:

```bash
git clone https://github.com/carloemdezmovil-maker/pokemon-protocolo-cero.git
cd pokemon-protocolo-cero
```

### Mapa rápido de lo que acabas de clonar
- `LA BASE DE SKY/` -> **Carpeta real del motor y del juego** (contiene `Game.exe`, `Game_Linux`, `mkxp.json`, `Game.ini`, `La Base de Sky.makerstudio`, `mkxpz-android.apk`, `PBS/`, `Plugins/ProtocoloCero/`, `Data/`, `Graphics/`, `Audio/`).
- `docs/` -> **Biblia y planos del proyecto**:
  - `docs/design/` -> GDD, Lore de Neo-Vértex, Facciones/Personajes, Guion del Acto 1 y Balanceo.
  - `docs/world/MAP_BLUEPRINTS_ACT1.md` -> Planos ASCII con coordenadas, switches y warps de los 6 mapas base del Acto 1.
  - `docs/world/NEO_VERTEX_REGION_ATLAS.md` -> Atlas completo de Neo-Vértex (`30×20` en `mapNeoVertex.png`), transición entre actos y planos detallados de Acto II y III (`[088]`–`[098]`).
  - `docs/agent-workflow/AGENT_WORKFLOW_SKILLS.md` -> Metodología multi-agente para seguir desarrollando con IA sin romper el motor.
- `tests/` -> Suite de pruebas automatizadas **headless** (combates, IA ORÁCULO, integridad de PBS, mapas del Acto 1, aridad de métodos Ruby y empaquetador Android).
- `tools/` -> Scripts de producción (`build_act1_maps.rb`, `crear_release.rb`, `android_apk.rb`, `make_macos.rb`, `ogg2opus.rb`, `debug_keys.rb`).
- `wiki/` -> Generador visual de wiki web estática para jugadores (`ruby wiki/generate.rb`).

---

## 3. Paso 2 — Verificar que Todo Funciona con la Suite Headless (Sin Abrir Ventana)

Antes siquiera de abrir el editor gráfico, comprueba en terminal que los scripts del motor, el plugin `ProtocoloCero` y todos los archivos `PBS/*_protocolo_cero.txt` compilan y pasan las pruebas:

```bash
# Ejecutar TODA la suite de tests (motor + combates + PBS + Protocolo Cero + APK)
ruby tests/run.rb -v

# Ejecutar únicamente los tests del sistema ORÁCULO / Entropía / Desfase
ruby tests/run.rb -n TestProtocoloCero -v

# Verificar integridad cruzada de todos los PBS (entrenadores, movimientos, objetos, habilidades)
ruby tests/run.rb -n TestPbsIntegrity -v
```

> **Detalle técnico importante de `tests/harness.rb` (¡recuérdalo al editar PBS!)**:  
> Como `Data/*.dat` está en `.gitignore`, en un `git clone` recién bajado `Data/species.dat` no existe y **`ruby tests/run.rb` compilará automáticamente todos los PBS la primera vez**.  
> En ejecuciones posteriores, si `Data/species.dat` ya existe en tu disco, el harness **no sobreescribe tus `.dat` locales**. Por tanto, si modificas archivos `PBS/*_protocolo_cero.txt` a mano y quieres validar su compilación limpia desde terminal sin abrir el juego:
> - **Linux / macOS**: `rm -f "LA BASE DE SKY/Data/"*.dat && ruby tests/run.rb -v`
> - **PowerShell (Windows)**: `Remove-Item "LA BASE DE SKY\Data\*.dat" -Force; ruby tests/run.rb -v`

---

## 4. Paso 3 — Configurar Identidad del Proyecto (`Game.ini` y `mkxp.json`)

Antes de crear tu primera partida guardada definitiva o tu primera APK, personaliza el título en estos dos archivos dentro de `LA BASE DE SKY/`:

1. **`LA BASE DE SKY/Game.ini`** *(evita tildes aquí porque Windows/RGSS lo usa para rutas por defecto; `crear_release.rb` también toma `Title` como etiqueta base)*:
   ```ini
   [Game]
   Library=RGSS104E.dll
   Scripts=Data\Scripts.rxdata
   Title=Pokemon Protocolo Cero
   RTP1=
   RTP2=
   RTP3=
   ```
2. **`LA BASE DE SKY/mkxp.json`** *(aquí **sí** puedes usar tildes y dos puntos para la barra de título de la ventana, y fijar una carpeta de guardado limpia sin acentos)*:
   ```jsonc
   "windowTitle": "Pokémon: Protocolo Cero — v0.1.0",
   "dataPathOrg": "ProtocoloCero",
   "dataPathApp": "Pokemon Protocolo Cero",
   ```
3. **Versión del juego (`GAME_VERSION`)**: `tools/crear_release.rb` detecta automáticamente `GAME_VERSION` si la defines en `Plugins/ProtocoloCero/` (o usa la de `Data/Scripts/001_Settings/002_Settings.rb`).

---

## 5. Paso 4 — Abrir el Proyecto en Maker Studio y Construir Mapas

1. Abre **Maker Studio**.
2. Selecciona **Abrir Proyecto** y apunta al archivo:
   ```text
   pokemon-protocolo-cero/LA BASE DE SKY/La Base de Sky.makerstudio
   ```
3. Abre en una segunda pantalla (o en VS Code) [`docs/world/MAP_BLUEPRINTS_ACT1.md`](world/MAP_BLUEPRINTS_ACT1.md) y [`docs/world/NEO_VERTEX_REGION_ATLAS.md`](world/NEO_VERTEX_REGION_ATLAS.md) para consultar la geometría y el plan completo de la región.

### 4.5 Mapas del Acto I ya preconstruidos (`Map080`–`Map087`) y Mapa Regional (`mapNeoVertex.png`)

Al abrir `LA BASE DE SKY/La Base de Sky.makerstudio` el **3 de enero** en Madrid **no empiezas con un lienzo vacío**: los **8 mapas completos del Acto I (`Map080.rxdata`–`Map087.rxdata`)** y el mapa regional **`mapNeoVertex.png`** ya vienen generados e inscritos en `Data/MapInfos.rxdata` (conservando intactos los mapas base `1..75` de referencia).

- **Qué incluyen ya de serie:** suelos transitables, muros con colisión sólida, zonas de hierba/cueva para encuentros salvajes, **warps bidireccionales** entre todos los distritos, NPCs clave (Sora Kuroda, Tía Rosario, Zeta, Don Rufino, Orduña, Berta, Don Cosme, El Chispas, Nico, Tomás), entrenadores de historia/Copa/Nodo-7, las **3 cápsulas de iniciales** (`Houndour`, `Timburr`, `Zorua`), las **5 misiones secundarias** (`ProtocoloCero::QuestLog`) y los selectores de dificultad en la terminal del taller.
- **Tu trabajo en Maker Studio:** abrir cada mapa y **embellecerlo visualmente** en Capas 4+ con los tilesets cyberpunk de [`CYBERPUNK_ASSETS_CATALOG.md`](world/CYBERPUNK_ASSETS_CATALOG.md) (neones, charcos, tuberías, cables, hologramas y tonos de pantalla) sin tener que cablear eventos básicos desde cero.

| Map ID | Mapa preconstruido | Tileset base en `La Base de Sky` | Contenido funcional ya montado |
| :---: | :--- | :--- | :--- |
| **`[080]`** | **Barrio Remache** | `TS 1 Outside` | Hub del Subsuelo, Tía Rosario (curación), Dron Censo (`D1`), Zeta, SQ-1, SQ-3, warps a `[081]`, `[082]` y `[084]`. |
| **`[081]`** | **Taller de Sora Kuroda** | `TS 11 Factory` | Sora (`VETERANO_LIGA,Sora` 0 y 1), cápsulas de iniciales, `:VISORANALOGICO`, terminal de dificultad/diario. |
| **`[082]`** | **Callejón del Silicio** | `TS 21 Underground Path` | 1er choque con Kael (`RIVAL_ORACULO,Kael,0`), Don Cosme (SQ-2), Brais, `:CHIPRUIDO`, warps a `[080]`, `[083]` y `[086]`. |
| **`[083]`** | **Arena Clandestina «El Relé»** | `TS 14 Gyms` | Copa Cortocircuito (Don Rufino, Tuerca, Lena, Bruno con `SW 232` y `D2`), Nico (SQ-4), Inspector Orduña (`:LICENCIAPROVISIONAL`). |
| **`[084]`** | **Distrito Medio (Plaza SYNAPSE)** | `TS 1 Outside` | Entrenadores SYNAPSE (`Iker`, `Clara`, `Kael,1`, `Marco`), Tomás (SQ-5), enlace `[080]` ↔ `[085]`. |
| **`[085]`** | **Estadio Nodo-7** | `TS 20 Trainer Tower` | **Nadia Voss** (`LIDER_ORACULO,Nadia`), 1ª Insignia, Decisión `D3` y cierre holográfico de Elena Moreau. |
| **`[086]`** | **Línea 0 (Metro Abandonado)** | `TS 21 Underground Path` | Encuentros `Cave` (`TRUBBISH_2`, `NOIBAT_1`), Hacker `Vera`, vagón sellado SQ-3 (`:CABLEENLACE` + `:BATERIAESTATICA`). |
| **`[087]`** | **Canales de Refrigeración** | `TS 21 Underground Path` / `Caves` | Encuentros `Cave` (`BRONZOR_1`), Corredora `Kira`, punto Descarte (`SW 234`), `:INHIBIDORSENAL`. |

- **Mapa regional (`Town Map` — Región `[2]`):** el archivo `LA BASE DE SKY/Graphics/UI/Town Map/mapNeoVertex.png` (`480 × 320 px`, rejilla `30 × 20`) ya está en su carpeta y conectado mediante `PBS/town_map_protocolo_cero.txt` y `PBS/map_metadata_protocolo_cero.txt` (`MapPosition = 2,x,y`), incluyendo puntos de Vuelo (`Fly`) y la proyección completa de Actos II–III (`[088]`–`[098]`, ver [`NEO_VERTEX_REGION_ATLAS.md`](world/NEO_VERTEX_REGION_ATLAS.md)).

#### Cómo teletransportarte directo a Barrio Remache (`[080]`) en tus pruebas
1. **Desde el menú Debug en partida (`F9`) *(sin tocar archivos)*:**
   - Arranca el juego en modo debug (`./Game_Linux debug` o `.\Game.exe debug`).
   - En cualquier partida cargada o nueva, pulsa **`F9`** → **`Opciones de campo...`** → **`Saltar a mapa`** y selecciona **`080: Barrio Remache`** (o **`081: Taller de Sora`**) para aparecer directamente en el Acto I.
2. **Arrancando siempre en Barrio Remache al pulsar *Nueva Partida* (`PBS/metadata.txt`):**
   - Abre `LA BASE DE SKY/PBS/metadata.txt` (sección `[0]`) y cambia temporalmente la línea `Home`:
     ```ini
     # Antes (mapa base de inicio de La Base de Sky):
     # Home = 3,7,5,8
     # Para aparecer directamente en Barrio Remache [080] (ajusta X,Y a una casilla libre):
     Home = 80,18,16,2
     ```
   - Pulsa **`F6`** dentro del juego en debug (o arranca manteniendo **`Ctrl`**) para recompilar `PBS/metadata.txt`. *(Recuerda restaurar el `Home` definitivo cuando conectes la escena del Prólogo `P-01`/`P-02`.)*

#### Cómo regenerar `Map080`–`Map087` desde cero (opcional)
Si necesitas reconstruir la estructura limpia de los 8 mapas o resetear alguno a su plantilla base, ejecuta desde la raíz del repositorio:
```bash
ruby tools/build_act1_maps.rb
ruby tests/run.rb -n TestAct1Maps -v
```
> **Precaución antes de regenerar:** `tools/build_act1_maps.rb` sobrescribe `Data/Map080.rxdata`–`Data/Map087.rxdata` y actualiza sus entradas en `Data/MapInfos.rxdata` (respetando los mapas `1..75`). Si ya has pintado decoración manual en Capas 4+ dentro de Maker Studio, **haz `git commit` o copia de seguridad** de `LA BASE DE SKY/Data/` antes de relanzar el generador.

### Reglas de oro con Maker Studio en La Base de Sky
- **Capas 4+ (`Plugins/MakerStudio`)**: Cuando usas capas superiores a la 3 en Maker Studio (ideales para neones cyberpunk, hologramas, cables y barandillas), Maker Studio genera datos que el plugin `LA BASE DE SKY/Plugins/MakerStudio` renderiza en partida. **`tools/crear_release.rb` ya conserva `Plugins/MakerStudio` automáticamente**; no borres esa carpeta cuando empaquetes una build.
- **Puentes sin eventos (`TerrainTag 15`)**: En La Base de Sky v1.3.2 los puentes configurados con `TerrainTag 15` en el tileset gestionan solos el paso superior/inferior del jugador. Para NPCs bajo o sobre pasarelas (como en `[080]` Distrito Bajo y `[084]` Plaza SYNAPSE), pon un comentario `s:Bridge_up` o `s:Bridge_down` al inicio de la página del evento.
- **Depurador Ruby paso a paso en VS Code / Zed**:
  - Abre `Scripts.code-workspace` en VS Code e instala la extensión **VSCode rdbg Ruby Debugger** (`KoichiSasada.vscode-rdbg`).
  - Lanza `Terminal > Ejecutar tarea > LBDS: iniciar juego con depurador` y pulsa `F5` (**LBDS: conectar al depurador**).
  - Si lanzas el juego directamente desde el botón *Play* de Maker Studio y quieres enganchar breakpoints de VS Code, crea un archivo vacío `LA BASE DE SKY/Debugger/enabled` (está en `.gitignore`; bórralo cuando no quieras depurar).

---

## 6. Paso 5 — Compilar PBS/Plugins y Jugar en PC (Windows / Linux / macOS)

### En Windows
```powershell
cd "LA BASE DE SKY"
.\Game.exe debug
```

### En Linux (Nativo x86_64 — sin Wine ni Proton)
```bash
cd "LA BASE DE SKY"
chmod +x Game_Linux
./Game_Linux debug
```

### En macOS (Apple Silicon / Intel Universal)
Desde la raíz del repositorio puedes generar un `.app` nativo (`Z-universal.app` con backend Metal activado en `mkxp.json` mediante `"preferMetalRenderer": true`):
```bash
ruby tools/make_macos.rb "LA BASE DE SKY" "LA BASE DE SKY/Z-universal-macos-template.zip" "Pokemon Protocolo Cero"
```
*(La primera vez en macOS, mueve la `.app` a `/Applications`, haz clic derecho -> **Abrir**, o limpia cuarentena con `xattr -cr "/Applications/Pokemon Protocolo Cero.app"`).*

### Atajos Imprescindibles del Modo Debug en Partida
| Tecla | Acción en La Base de Sky v1.3.2 |
| :---: | :--- |
| **`Ctrl` (al arrancar)** | Mantén pulsado `Ctrl` justo al abrir la ventana en modo `debug` para **forzar recompilación completa** de todos los `PBS/*.txt`, mapas y `Plugins/` (`Data/PluginScripts.rxdata`). |
| **`F6`** | **Recarga en caliente (`RecargaF6`)**: recarga al vuelo cualquier `.rb` modificado en `Plugins/` o `Data/Scripts/` **y recompila `PBS/*.txt`** sin cerrar ni reiniciar la ventana del juego. |
| **`F12`** | Soft-reset inmediato del juego. |
| **`F3`** | Abre la **Easy Debug Terminal** para evaluar expresiones Ruby en vivo (p. ej. probar objetos, curar o activar switches `101..113`). |
| **`F1`** | Menú nativo de controles de MKXP-Z (teclado y mando; también accesible desde `Pausa > Controles`). |
| **`Alt` (`LALT`)** | Activa/cambia las **3 velocidades de Turbo** (configurable para combate/overworld). |
| **`F` (en listas Debug)** | Buscador instantáneo por texto dentro del editor de interruptores, variables y animaciones. |
| **`Ctrl` (caminando)** | Atraviesa paredes en modo debug. |

---

## 7. Paso 6 — Generar y Probar en Móvil y Tablet Android

La Base de Sky ofrece **dos caminos reales** para jugar en Android (teléfono o tablet). Usa la **Ruta A** para builds serias, distribución a amigos/testers y máximo rendimiento, y la **Ruta B** si algún día quieres copiar archivos sueltos rápidamente.

---

### Ruta A (Recomendada): APK Nativa ARM64 con `tools/crear_release.rb` (`mkxpz-android.apk`)

El motor incluye `LA BASE DE SKY/mkxpz-android.apk` (runtime nativo MKXP-Z para **Android 8.0+ / API 26, ARM de 64 bits**) y la librería `tools/android_apk.rb`, que reescribe el `AndroidManifest.xml` binario, inyecta el icono, empaqueta los assets alineados y firma el APK con **APK Signature Scheme v2 (RSA-2048/SHA-256)** usando únicamente Ruby estándar.

#### Paso A.1 — Compila los plugins una vez antes de hacer release
`tools/crear_release.rb` verifica mediante `plugin_sources_stale?` que `LA BASE DE SKY/Data/PluginScripts.rxdata` exista y sea **más reciente** que todos los archivos `.rb` y `meta.txt` dentro de `LA BASE DE SKY/Plugins/`.
- Si editaste `Plugins/ProtocoloCero/`, abre una vez el juego en PC en modo `debug` (`.\Game.exe debug` o `./Game_Linux debug` manteniendo `Ctrl`) y ciérralo al llegar a la pantalla de título. Eso deja `Data/PluginScripts.rxdata` y `Data/*.dat` recién compilados.

#### Paso A.2 — Prepara un icono cuadrado (opcional pero recomendado)
- Guarda un PNG cuadrado de **`192 × 192` píxeles** (por ejemplo `LA BASE DE SKY/Graphics/Icons/app_icon_192.png`). El empaquetador valida el CRC de todos los chunks PNG y lo inyecta en `res/mipmap/mkxpz_game_icon.png` y `res/mipmap-xxxhdpi-v4/mkxpz_game_icon.png`.

#### Paso A.3 — Ejecuta el generador de releases desde la raíz del repo
```bash
ruby tools/crear_release.rb
```
El asistente interactivo:
1. Comprobará la clave de bloqueo de debug en release (`BLOCK_DEBUG_IN_RELEASE = true` en `002_Settings.rb`; si algún día quieres expedir hasta 2 licencias de debug firmadas para testers, ejecuta antes `ruby tools/debug_keys.rb publish`).
2. Creará las copias limpias de release (excluyendo `PBS/`, `Data/Scripts/` sueltos, `.xcf/.psd`, ejecutables sobrantes, etc.) y empaquetará los scripts.
3. Te preguntará:
   ```text
   ¿Generar también el APK de Android? (s/N)
   ```
   Responde **`s`**.
4. **Solo la primera vez**, te pedirá:
   - `applicationId`: escribe **`com.protocolocero.game`** *(usa formato paquete Java con puntos, sin guiones ni ñ)*.
   - `Icono PNG cuadrado`: escribe la ruta relativa desde `LA BASE DE SKY` (ej. `Graphics/Icons/app_icon_192.png`) o pulsa `Intro` para usar el icono por defecto de la base.
5. Recoge tus paquetes listos en **`LA BASE DE SKY/_RELEASES/`**:
   - `<Titulo>_v<Version>_Windows_Linux.zip`
   - `<Titulo>_v<Version>_macOS.zip`
   - **`<Titulo>_v<Version>_Android.apk`** <- **¡Cópialo a tu móvil o tablet Android por USB / Google Drive / LocalSend e instálalo!**

#### ¡ADVERTENCIA CRÍTICA SOBRE LA CLAVE DE FIRMA ANDROID!
La primera vez que generas el APK se crean dos archivos locales (ambos ignorados por `.gitignore` para que nadie robe tu firma en GitHub):
- **`tools/keys/android.pem`**: Tu clave privada RSA-2048 y certificado autofirmado.
- **`tools/android.json`**: Guarda tu `applicationId` (`com.protocolocero.game`), ruta de `icon` y el `versionCode` autoincremental (`1`, `2`, `3`...).

> **HAZ UNA COPIA DE SEGURIDAD PRIVADA DE `tools/keys/android.pem` Y `tools/android.json`** (en tu gestor de contraseñas o nube privada).  
> Android exige que toda actualización de una app conserve **exactamente el mismo `applicationId` y el mismo certificado `android.pem`** (con `versionCode` mayor). Si pierdes `android.pem`, tus jugadores y tú tendréis que desinstalar la app anterior para instalar una nueva versión, perdiendo las partidas guardadas internas de Android.

#### Compilación directa de APK por script (sin generar zips de Windows/macOS)
Si ya tienes una carpeta de release preparada y solo quieres regenerar un APK rápido mediante `tools/android_apk.rb`:
```ruby
require_relative "tools/android_apk"

AndroidApk.build(
  base_apk: "LA BASE DE SKY/mkxpz-android.apk",
  game_dir: "/ruta/a/carpeta_release_preparada",
  output: "/ruta/fuera_del_juego/ProtocoloCero_Android.apk",
  application_id: "com.protocolocero.game",
  label: "Pokémon: Protocolo Cero",
  version_code: 2,
  version_name: "0.1.0",
  key_path: "tools/keys/android.pem"
)
```

#### Optimización de peso para móvil: Audio `.opus` y límites del formato APK
- En `tools/android_apk.rb`, las carpetas `Graphics/` y `Audio/` se guardan **STORED (sin comprimir, alineadas a 4 bytes y librerías `.so` a 16 KB)** para que MKXP-Z las lea en streaming directo sin extraerlas ni gastar el doble de almacenamiento en el teléfono. El resto (`Data/`) va comprimido (`deflate`) y se extrae en la primera carga según el hash SHA-256 `assets/game.version`.
- Para que tu APK pese mucho menos en móvil sin perder calidad musical cyberpunk, convierte tus pistas `.ogg` a **`.opus`** usando la herramienta incluida en el repo:
  ```bash
  ruby tools/ogg2opus.rb
  ```
- Límites técnicos del APK: tamaño total `< 4 GB` y menos de `65.534` archivos.

---

### Ruta B (Alternativa para pruebas sin APK): NaviaXP / JoiPlay en Android

Si quieres probar una carpeta del juego en tu móvil o tablet sin instalar un APK dedicado cada vez:

1. **Qué carpeta copiar al dispositivo Android**:
   - **Opción limpia (recomendada)**: Descomprime `LA BASE DE SKY/_RELEASES/<Titulo>_Windows_Linux.zip` en una carpeta de la memoria interna de tu Android (p. ej. `/storage/emulated/0/Games/ProtocoloCero/`). Así ya lleva `Scripts.rxdata` y `PluginScripts.rxdata` empaquetados y pesa mucho menos.
   - **Opción directa de desarrollo**: También puedes copiar `LA BASE DE SKY/` tras haber compilado en PC (`Data/*.dat` + `Data/PluginScripts.rxdata`), excluyendo archivos pesados innecesarios (`mkxpz-android.apk`, `Z-universal*.zip`, `Game_Linux`, `lib64/`, `*.dll`). Nota: `LA BASE DE SKY/.nomedia` ya viene incluido para evitar que la Galería de Android indexe miles de sprites de Pokémon como fotos.
2. **Ejecutar con NaviaXP (Recomendado sobre JoiPlay)**:
   - **NaviaXP** utiliza internamente el motor **MKXP-Z** en Android, por lo que respeta `mkxp.json`, Ruby 3.1, fuentes pixel-perfect (`fontPixelSnap: true`) y audio `.opus` con una fidelidad prácticamente idéntica al APK nativo de la Ruta A.
   - Abre NaviaXP -> **Añadir juego** -> selecciona `Game.exe` o la carpeta donde está `Game.ini` / `mkxp.json`.
3. **Ejecutar con JoiPlay + RPG Maker Plugin**:
   - Añade el juego apuntando a `Game.exe` / `Game.ini`.
   - **Soporte integrado en La Base de Sky**: El motor detecta automáticamente la variable global `$joiplay` y activa workarounds específicos ya programados en `Data/Scripts/`:
     - Normalización de tildes y ordenamiento natural seguro en buscadores de Pokédex, Mochila y PC (`058_Utilities/007_Search_Sort.rb` -> `remove_accents_joiplay`).
     - Ocultación automática de opciones de tamaño de ventana y VSync de escritorio que no aplican en JoiPlay (`019_UI_Options.rb` y `020_UI_Options_v22.rb`).
     - Desactivación preventiva de `008_Debug Terminal.rb` (`F3`).

---

## 8. Consejos de Interfaz Táctil, Controles y Resolución para Móvil y Tablet

La resolución lógica nativa de *Pokémon: Protocolo Cero* (definida en `mkxp.json` y `002_Settings.rb`) es **`512 × 384` píxeles (relación de aspecto `4:3`)**. Esto resulta **ideal** tanto para tablets como para teléfonos panorámicos si sigues estas pautas:

### 1. Comportamiento de Pantalla en Móvil (`20:9` / `16:9`) vs. Tablet (`16:10` / `4:3`)
- En **`mkxp.json`**, mantén `"fixedAspectRatio": true` (activo por defecto), `"fontPixelSnap": true`, `"fontHeightReporting": 1` y `"subImageFix": true` (evita tilesets negros o texto invisible en GPUs móviles Mali/Adreno).
- **En Teléfonos (`20:9` en horizontal)**: El lienzo `4:3` queda centrado a máxima altura con dos franjas negras laterales limpias. **¡Aprovecha esas franjas negras!** En el editor de pad táctil del APK MKXP-Z (o NaviaXP), coloca la cruceta (D-Pad) en la franja izquierda y los botones `C / B / A / D` en la franja derecha: **tus pulgares no taparán ni un solo píxel del combate ni de la telemetría de ORÁCULO**.
- **En Tablets (`4:3` iPad / `16:10` Android Tablet)**: El lienzo ocupa casi toda la pantalla con nitidez pixel-art espectacular. Reduce la opacidad del pad virtual en pantalla al **35 %–45 %** o conecta un mando Bluetooth (Xbox / DualSense / 8BitDo): La Base de Sky v1.3.2 soporta mandos nativamente con vibración y combinaciones de botones.

### 2. Mapeo Táctil Recomendado para *Protocolo Cero*
En la APK nativa (`System.platform == "Android"`), La Base de Sky oculta automáticamente la opción de remapeo de teclado F1 del menú de pausa (`002_UI_PauseMenu.rb`) porque el motor incluye su **propio editor flotante del pad táctil**. Configura estos 6 botones esenciales en pantalla:

| Botón en el Pad Virtual | Tecla Motor (`mkxp.json`) | Función en *Pokémon: Protocolo Cero* |
| :---: | :---: | :--- |
| **Botón Principal (A / Confirmar)** | `C` (`Enter` / `Espacio`) | Aceptar, hablar, confirmar ataque en combate. |
| **Botón Secundario (B / Atrás)** | `B` (`X` / `Esc`) | Cancelar, cerrar menús, mantener para correr (si no está en auto-run). |
| **Botón Acción / Menú** | `A` (`Z`) / `Esc` | Abrir menú de pausa, ver estadísticas rápidas al aprender movimientos. |
| **Botón Especial (`SPECIAL`)** | `Z` (`D` en teclado) | Toggle de objetos registrados (Visor Analógico / Bicicleta) y buscador rápido en Pokédex. |
| **Botón Turbo** | `LALT` (`TURBO`) | Alternar entre velocidad normal y las 3 velocidades de Turbo. |
| **Auxiliares `L` / `R`** | `Q` / `W` | Cambiar páginas en Pokédex/Resumen y buscar Pokémon en las cajas del PC (`W`). |

### 3. Reglas de Diseño UX Cyberpunk para Pantallas de 6 Pulgadas
- **No sobrecargues de texto microscópico**: Limita cada cuadro de diálogo de eventos a **2–3 líneas máximo** por página para que se lea sin fatiga en móvil.
- **Contraste alto en telemetría ORÁCULO**: Los mensajes `[ORÁCULO]` y `[VISOR ANALÓGICO]` están diseñados para usar el cuadro de mensajes estándar y HUDs limpios dentro del marco `512×384`, garantizando compatibilidad al 100 % en PC, APK nativa, NaviaXP y modo headless.

---

## 9. Solución Rápida de Problemas Comunes

| Síntoma | Causa exacta | Solución en 10 segundos |
| :--- | :--- | :--- |
| `crear_release.rb` aborta con `PluginScripts.rxdata está más viejo que estos archivos de Plugins` | Editaste `.rb` o `meta.txt` en `Plugins/ProtocoloCero/` sin arrancar el juego en debug después. | Abre `Game.exe debug` (o `./Game_Linux debug`) manteniendo `Ctrl` hasta la pantalla de título, ciérralo y relanza `ruby tools/crear_release.rb`. |
| Añadí un entrenador/objeto en `PBS/*_protocolo_cero.txt` pero no aparece en partida o en tests | Los `.dat` compilados en `LA BASE DE SKY/Data/` son anteriores a tu edición. | Si el juego está abierto en debug, pulsa **`F6`**. Desde terminal: borra `LA BASE DE SKY/Data/*.dat` y lanza `ruby tests/run.rb -v`. |
| Android dice *«La aplicación no se ha instalado porque el paquete entra en conflicto con otro existente»* | Intentaste actualizar una APK instalada pero cambiaste o borraste `tools/keys/android.pem`. | Restaura tu backup de `tools/keys/android.pem` o desinstala primero la versión vieja en el teléfono. |
| Al fallo en móvil quiero ver la traza del error | Excepción en tiempo de ejecución en Android. | Revisa `errorlog.txt` y `mkxp.log` en la carpeta de datos de la app en Android (o `adb logcat`). |
