# Catálogo Curado de Assets Cyberpunk y Guía de Importación

> **Proyecto**: *Pokémon: Protocolo Cero* (sobre **La Base de Sky v1.3.2** / Pokémon Essentials v21.1 + **Maker Studio**)  
> **Propósito**: Referencia práctica para vestir visual y sonoramente **Neo-Vértex** sin romper resoluciones, licencias ni el rendimiento en PC y Android (`512×384`, `mkxp-z`).  
> **Documentos relacionados**: [`MAP_BLUEPRINTS_ACT1.md`](MAP_BLUEPRINTS_ACT1.md) · [`ENCOUNTERS_ACT1_SPEC.md`](ENCOUNTERS_ACT1_SPEC.md) · [`LOCAL_SETUP_MADRID.md`](../LOCAL_SETUP_MADRID.md) · [`GDD.md`](../design/GDD.md)

---

## 1. Estándares Técnicos Obligatorios del Motor

Antes de descargar o editar cualquier gráfico o pista de audio, verifica estas medidas comprobadas directamente sobre `LA BASE DE SKY/`:

| Categoría | Carpeta destino en `LA BASE DE SKY/` | Dimensiones / Formato exacto | Reglas críticas para Maker Studio y Android |
| :--- | :--- | :--- | :--- |
| **Tilesets** | `Graphics/Tilesets/` | **Ancho fijo: `256 px`** (`8 tiles × 32 px`) · Tile **`32×32 px`** | Altura múltiplo de `32 px`. En Android evita hojas gigantes (> `4096 px` o `8192 px` de alto) por `maxTextureSize` de GPU móvil; es preferible dividir en *tilesets* por distrito (Subsuelo vs. SYNAPSE). |
| **Autotiles** | `Graphics/Autotiles/` | Rejilla RMXP `96×128 px` (3×4 bloques de `32×32`) | Útil para canales de drenaje, suelo mojado animado y neón parpadeante en agua/suelo. |
| **Combate (Entrenadores)** | `Graphics/Trainers/<ID>.png` | **`128×128 px`** RGBA | Contorno oscuro nítido (`1 px`), fondo 100 % transparente, sin anti-aliasing. |
| **Combate (Espalda Prota)** | `Graphics/Trainers/<ID>_back.png` | **`800×160 px`** RGBA (**5 frames** de `160×160 px`) | Tira horizontal animada al lanzar Poké Ball (ver `POKEMONTRAINER_Red_back.png`). |
| **Overworld (Personajes)** | `Graphics/Characters/` | **`128×192 px`** RGBA (**4×4 frames** de `32×48 px`) | Filas en orden RMXP: Abajo, Izquierda, Derecha, Arriba. Para entrenadores: `trainer_<ID>.png`. |
| **Iconos de Objetos** | `Graphics/Items/<ID>.png` | **`48×48 px`** RGBA (diseñar en `24×24` y escalar ×2 `NEAREST`) | Sin blur; paleta coherente con `006_CyberpunkTheme.rb`. |
| **Fogs / Overlays** | `Graphics/Fogs/` | **`256×256 px`** o **`512×512 px`** PNG RGBA seamless | Usar opacidad baja (`20–50`) para lluvia/niebla/scanlines sin penalizar FPS en móvil. |
| **Audio BGM / SFX** | `Audio/BGM/`, `Audio/SE/` | **`.opus`** (96 kbps, 48 kHz) o **`.ogg`** (44.1 kHz) | Loops BGM < 2 MB; tags `LOOPSTART` y `LOOPLENGTH` convertidos con `tools/ogg2opus.rb`. |

> **Regla de oro al adaptar pixel art externo de `16×16` px**:  
> Muchos packs modernos de itch.io vienen en rejilla de `16×16` px (estilo GBA/GBC/16-bit). Para usarlos en La Base de Sky / Maker Studio **escala siempre exactamente ×2 (`200 %`) con interpolación `Nearest Neighbor` (Vecino más cercano / Sin suavizado)** en Aseprite, GIMP o Pillow, y reorganiza las columnas en un lienzo de **`256 px` de ancho**. Nunca uses escalado bilineal o bicúbico.

---

## 2. Tilesets Urbanos, Industriales, Cyberpunk y Sci-Fi (Gen 3/4/5)

### 2.1 Fuentes gratuitas recomendadas y compatibles

| Fuente / Autor | Estilo y contenido útil para *Protocolo Cero* | Resolución original y adaptación | Licencia y créditos obligatorios |
| :--- | :--- | :--- | :--- |
| **Base incluida (`LA BASE DE SKY/Graphics/Tilesets/`)** | `Outside.png` (`256×16064`), `Factory interior.png` (`256×896`), `Game Corner interior.png`, `Underground path.png`, `Gyms interior.png`, `Trainer Tower interior.png`. | Listos (`32×32`, `256 px` ancho). | Ya integrados en La Base de Sky (crédito a **Skyflyer**, **DPertierra**, **Zik Sánchez** y Pokémon Essentials). |
| **Esquina Creativa / PokeLiberty** | Recursos públicos en español estilo Gen 4/5: fachadas urbanas modernas, centros comerciales, laboratorios, asfalto, aceras limpias y muebles contemporáneos (ideales para **Plaza SYNAPSE `[084]`** y **Clínica**). | Generalmente `16×16` o `32×32` (revisar ancho antes de importar; remaquetar a `256 px` si viene como lámina libre). | **Uso libre no comercial con créditos explícitos** al autor de cada lámina indicada en el recopilatorio de PokeLiberty / Esquina Creativa. |
| **Eevee Expo (antes Relic Castle)** — *Resource Showcase* | Packs públicos específicos de **estaciones de metro** (para **Línea 0 `[086]`**), callejones nocturnos, laboratorios high-tech, pantallas gigantes y pasarelas metálicas (para **Nodo-7 `[085]`**). | Mayoría en formato Pokémon Essentials (`32×32` px, `256 px` ancho). | **Según ficha del autor** (normalmente Free to Use with Credit, no comercial). |
| **Magiscarf** (DeviantArt / packs públicos) | Vegetación urbana descuidada, tuberías, vallas oxidadas, farolas, muros de hormigón y texturas de suelo húmedo ideales para el **Distrito Bajo `[080]`** y **Canales `[087]`**. | Estilo Gen 4/5 (`16×16` nativo -> escalar ×2 *Nearest* a `32×32` y montar en `256 px`). | **Gratuito para fangames no comerciales con crédito obligatorio** a `Magiscarf` (verificar nota de cada set si requiere aviso). |
| **Ekat (Ekat99)** — *Public Tilesets* (DeviantArt / PokeCommunity) | Edificios modernos de cristal, carreteras, aceras, interiores tecnológicos y señales urbanas muy limpias (perfecto para contraste **Subsuelo vs. Torres SYNAPSE**). | `16×16` nativo (escalar ×2 *Nearest* a `32×32` px). | **Public / Free with Credit** a `Ekat` (no redistribuir como pack propio; no comercial). |
| **ChaoticCherryCake** (DeviantArt / Eevee Expo) | Bloques de edificios altos, ventanas iluminadas de noche, cartelería urbana, interiores de apartamentos/talleres y mobiliario moderno (**Taller de Sora `[081]`**, **Barrio Remache `[080]`**). | `16×16` o `32×32` según compilación. | **Free to Use with Credit** a `ChaoticCherryCake` (y colaboradores listados en la descripción de cada hoja). |
| **itch.io — Packs Cyberpunk / Sci-Fi Pixel Art** *(ej. **Ansimuz — Cyberpunk Street**, **LimeZu — Modern Interiors / Sci-Fi**, **Kenney — Top-down Sci-Fi**, **BDragon1727**)* | Máquinas expendedoras, carteles holográficos, cables colgantes, terminales CRT, cajas industriales, rejillas de ventilación y suelos metálicos para **Capa 4+ de Maker Studio**. | Casi todos en **`16×16` px** o **`32×32` px** en hojas de ancho variable -> **escalar ×2 *Nearest* si son `16×16` y recortar/ordenar en rejilla `256 px` de ancho**. | Revisar licencia individual: Kenney es **CC0** (sin crédito obligatorio, aunque recomendado); packs gratuitos de itch.io suelen ser **CC-BY 4.0** o **Personal/Non-Commercial with Credit** (nunca subir assets de pago al repo público). |

### 2.2 División recomendada de Tilesets para Neo-Vértex (evitar límite de altura)
En lugar de hinchar `Outside.png` (`256×16064` ya está muy cargado), crea **3 tilesets temáticos ligeros** en `Graphics/Tilesets/`:
1. **`NV_Subsuelo.png`** (`256×2048` aprox.): asfalto mojado, alcantarillas, muros de ladrillo/hormigón, contenedores, neones rotos, cables, rejillas `▓` de encuentro salvaje y puestos callejeros (`[080]`, `[082]`, `[086]`).
2. **`NV_Taller_Arena.png`** (`256×1536` aprox.): suelos de taller/tatami, bancos de soldadura, osciloscopios, jaula Faraday, gradas metálicas y puestos del mercado negro (`[081]`, `[082]` interior, `[083]`).
3. **`NV_Synapse_Torres.png`** (`256×2048` aprox.): pavimento pulido blanco/gris, cristal cian, obeliscos holográficos, pasarelas (`TerrainTag 15`), barreras láser, racks de servidores y canales criogénicos (`[084]`, `[085]`, `[087]`).

### 2.3 Registro obligatorio de créditos (`LA BASE DE SKY/credits.txt`)
La Base de Sky v1.2.1+ lee automáticamente `LA BASE DE SKY/credits.txt` en la escena de créditos. Mantén ahí un bloque actualizado desde el día 1:

```text
Pokémon: Protocolo Cero — Créditos de Assets
Motor: La Base de Sky v1.3.2 (Skyflyer, DPertierra, Zik Sánchez) / Pokémon Essentials v21.1
Tilesets adicionales: [Autor del pack] (enlace / licencia), ...
Sprites y bases: [Autor base Gen 4/5], ...
Audio Synthwave/SFX: [Autor/Pista] (CC0 / CC-BY 4.0), ...
```

---

## 3. Sprites de Protagonista y Entrenadores Cyberpunk

### 3.1 Inventario necesario para el Acto I
Los siguientes identificadores ya están conectados con `PBS/trainer_types_protocolo_cero.txt`, `PBS/trainers_protocolo_cero.txt` y `ACT1_SCRIPT.md`:

| Personaje | Tipo / Archivo en `Graphics/Trainers/` | Overworld en `Graphics/Characters/` | Rasgos de diseño cyberpunk (referencia `CHARACTERS_AND_FACTIONS.md`) |
| :--- | :--- | :--- | :--- |
| **Ari (Protagonista M/F)** | `POKEMONTRAINER_Red.png` (`128×128`) + `_back.png` (`800×160`)<br>`POKEMONTRAINER_Leaf.png` (`128×128`) + `_back.png` (`800×160`) | `trainer_POKEMONTRAINER_Red.png`, `boy_run.png`, `boy_bike.png`<br>`trainer_POKEMONTRAINER_Leaf.png`, `girl_run.png`, `girl_bike.png` *(todos `128×192`)* | Chaqueta técnica oscura con cuello alto, detalles **ámbar/magenta** (sin implante cian), mochila de mensajero, visor analógico asimétrico opcional en combate. |
| **Kael Vance** | `RIVAL_ORACULO.png` (`128×128`) | `trainer_RIVAL_ORACULO.png` (`128×192`) | Pelo corto cian oscuro, chaqueta **SYNAPSE gris perla** con ribete **cian eléctrico (`#00E5FF`)**, visor ORÁCULO v4 en la sien derecha. |
| **Sora Kuroda** | `VETERANO_LIGA.png` (`128×128`) | `trainer_VETERANO_LIGA.png` (`128×192`) | Pelo gris recogido, parche en un ojo, cazadora de cuero gastada con parches ámbar, postura serena. |
| **Nadia Voss** | `LIDER_ORACULO.png` (`128×128`) | `trainer_LIDER_ORACULO.png` (`128×192`) | Traje técnico negro ajustado con costuras luminosas cian, trenzas cortas plateadas, implante ORÁCULO v3 visible en la sien. |
| **Elena Moreau** | `DIRECTOR_SYNAPSE.png` (`128×128`) | `trainer_DIRECTOR_SYNAPSE.png` (`128×192`) | Traje sastre gris perla impecable, gafas sin cristal, colgante metálico discreto; presencia fría y elegante. |
| **Subsuelo / SYNAPSE** | `CORREDOR_ANALOGICO`, `HACKER_SUBSUELO`, `CORREDOR_DATOS`, `ANALISTA_SYNAPSE`, `OPERADOR_ORACULO`, `AUDITOR_CIRCUITO` (`128×128`) | `trainer_<TRAINER_TYPE>.png` (`128×192`) | Subsuelo en tonos **carbón/ámbar/magenta**; corporativos SYNAPSE en **blanco quirúrgico/gris perla/cian**. |

### 3.2 Herramientas y flujo recomendado para crearlos o adaptarlos
1. **Aseprite** *(recomendado; gratuito compilando desde fuente o versión de pago económica; también **LibreSprite** como fork gratuito)*:
   - Trabaja con **paleta fija de *Protocolo Cero*** (`#0B1018` sombra, `#1E293B` antracita, `#CBD5E1` gris perla SYNAPSE, `#00E5FF` cian ORÁCULO, `#FF2A85` magenta analógico, `#F59E0B` ámbar taller).
   - Para **overworld (`128×192`)**, activa la rejilla (`View -> Grid -> Grid Settings`) en **`32 × 48` px** (4 columnas × 4 filas). Los pies del personaje deben apoyarse a `2–4 px` del borde inferior de cada celda de `32×48`.
   - Para **sprites de combate (`128×128`)**, trabaja en un lienzo **`64 × 64` px** (estilo DS/Gen 4–5 puro) y al exportar selecciona **`Resize: 200 %` con método `Nearest-neighbor`** -> obtendrás exactamente `128 × 128` px con píxeles dobles nítidos idénticos a los de `LA BASE DE SKY/Graphics/Trainers/`.
   - Para **backsprites del protagonista (`800×160`)**, abre `POKEMONTRAINER_Red_back.png` o `POKEMONTRAINER_Leaf_back.png` como plantilla de 5 frames (`160×160` cada frame, dibujado a escala `80×80` ×2) para respetar la postura del brazo al lanzar la Ball.
2. **Piskel** (web/desktop 100 % gratuito):
   - Ideal para editar rápido sprites en navegador: configura `64×64` (export PNG a escala `2x` = `128×128`) o `128×192` para overworlds.
3. **Bases de la comunidad (ahorra el 80 % del tiempo)**:
   - Usa como esqueleto las **Gen 4 / Gen 5 Overworld Bases** y **Gen 4/5 Trainer Sprite Bases** públicas en *Eevee Expo* / *PokeCommunity* (muchas tienen permiso *Free to use with credit*), y añade encima gafas/visores cian, chaquetas técnicas o parches.
   - También puedes partir directamente de los sprites ya incluidos en `LA BASE DE SKY/Graphics/Trainers/` y `Graphics/Characters/` usando la tabla de equivalencias de [`BALANCE_AND_PROGRESSION.md`](../design/BALANCE_AND_PROGRESSION.md) §5.2 como punto de partida en Aseprite.

---

## 4. Música y SFX Cyberpunk / Synthwave Libre de Derechos

### 4.1 Fuentes recomendadas (licencias seguras)
1. **Kenney.nl** (*Interface Sounds*, *Sci-Fi Sounds*, *Digital Audio*) — Licencia **CC0** (dominio público). Perfecto para SFX de menú, clics del Visor Analógico, alertas de cámaras en Nodo-7 y descargas eléctricas.
2. **OpenGameArt.org** — Filtrar por licencia **CC0** o **CC-BY 3.0 / 4.0** y etiquetas `cyberpunk`, `synthwave`, `industrial`, `dark ambient`, `glitch`:
   - Colecciones recomendadas para buscar: *Cyberpunk / Synthwave Music Packs*, *Sci-Fi UI & Glitch SFX*, *Rain Ambience Loop*.
3. **itch.io** — Buscar `free cyberpunk music CC0` o `synthwave game music free`: muchos compositores publican 5–10 pistas `.ogg`/`.wav` gratuitas para jams (verificar siempre que el archivo `LICENSE.txt` permita fangames gratuitos con crédito).
4. **Freesound.org** — Filtrar estrictamente por **Creative Commons 0 (CC0)** para capas ambientales (lluvia sobre metal, zumbido de transformador eléctrico, estática de radio para **DESFASE**, puertas neumáticas del monorraíl).

### 4.2 Mapa sonoro del Acto I y conversión a `.opus` con loops
En `GDD.md` §9.2 y `MAP_BLUEPRINTS_ACT1.md` ya están definidas las pistas objetivo. Como en Android (`tools/android_apk.rb`) la carpeta `Audio/` se empaqueta sin compresión adicional (`STORED`), convertir de `.ogg` a **`.opus`** reduce el tamaño de cada BGM entre un **50 % y un 70 %** sin pérdida audible.

#### Flujo exacto con `tools/ogg2opus.rb` (ya incluido en este repositorio):
1. Prepara tu pista en **Audacity** (o `ffmpeg`) a `44100 Hz` o `48000 Hz`, volumen normalizado a `-14 LUFS` / pico `-1.5 dB` para que no sature altavoces de móvil.
2. Si la pista hace loop continuo, calcula los puntos exactos de muestra (**`LOOPSTART`** y **`LOOPLENGTH`**) en Audacity (cambia la barra inferior de tiempo a *Samples*) y guárdalos como metadatos del `.ogg` (o añádelos con `ffmpeg`):
   ```bash
   ffmpeg -i pista_base.wav -c:a libvorbis -q:a 6 \
     -metadata LOOPSTART=441000 -metadata LOOPLENGTH=2646000 \
     Audio/BGM/NV_Subsuelo_Analogico.ogg
   ```
3. Convierte el `.ogg` a `.opus` usando el script oficial del proyecto (`tools/ogg2opus.rb`), que **reescala automáticamente `LOOPSTART` y `LOOPLENGTH` de la frecuencia original a `48000 Hz`**:
   ```bash
   ruby tools/ogg2opus.rb -b 96k "LA BASE DE SKY/Audio/BGM/NV_Subsuelo_Analogico.ogg"
   ```
   *(El script requiere `ffmpeg` y `ffprobe` con `libopus` instalados en el sistema; mantiene intacto el `.ogg` original y genera el `.opus` al lado, o en otra carpeta con `-o`.)*

#### Lista de pistas prioritarias para el Acto I
| Nombre recomendado (`Audio/BGM/` o `Audio/SE/`) | Uso en Acto I | Estilo / Tempo sugerido | Provisional ya en la base |
| :--- | :--- | :--- | :--- |
| `NV_Subsuelo_Analogico.opus` | `[080]` Distrito Bajo, `[086]` Línea 0 | Dark Synth / Lo-Fi Cyberpunk (~92 BPM) + lluvia | `Game Corner.mid` (Pitch 80) |
| `NV_Taller_Sora.opus` | `[081]` Taller de Sora | Ambient Synth analógico cálido | `Lab.mid` (Pitch 92) |
| `NV_Mercado_Silicio.opus` | `[082]` Mercado Negro | Industrial Breakbeat / Bajo tenso | `Game Corner.mid` (Pitch 95) |
| `NV_Plaza_Synapse.opus` | `[084]` Plaza SYNAPSE, `[085]` Hall | Minimal Techno frío y limpio | `Cedolan City.mid` (Pitch 88) |
| `NV_Boss_NadiaVoss.opus` | Combate Líder Nadia Voss (`[085]`) | Electro/Industrial preciso (138 BPM) | `Battle Gym Leader.mid` |
| `oracle_desync_glitch.ogg` (`Audio/SE/`) | Activación de **DESFASE** en combate | Bitcrush + descarga corta (< 0.8 s) | — |
| `visor_blip.ogg` (`Audio/SE/`) | Ganancia de Entropía / lectura Visor | Pulso sintético corto y limpio | — |

---

## 5. Shaders y Efectos Visuales Compatibles con `mkxp-z` y Android

En `LA BASE DE SKY/mkxp.json` ya están activos `"subImageFix": true`, `"fixedAspectRatio": true` y `"fontPixelSnap": true` para garantizar compatibilidad en GPUs móviles **Mali y Adreno**. Por rendimiento (`GDD.md` §11.4: 30–60 FPS estables en Android 4 GB RAM), **no dependas de shaders GLSL custom pesados a pantalla completa**: usa las herramientas nativas del motor que corren a velocidad nativa en PC, Linux, macOS y Android:

### 5.1 Tintes de pantalla (`pbToneChangeAll` / evento *Change Screen Color Tone*)
Cambia por completo la lectura emocional al pasar del Subsuelo a SYNAPSE sin coste de GPU:
- **Distrito Bajo / Remache (`[080]`)**: `Tone.new(-45, -30, 15, 25)` *(noche húmeda azulada con desaturación ligera)*.
- **Taller de Sora (`[081]`)**: `Tone.new(-10, -15, -20, 10)` *(ámbar/tungsteno cálido artesanal)*.
- **Callejón del Silicio (`[082]`)**: `Tone.new(-35, -10, 5, 20)` *(neón verdoso/magenta subterráneo)*.
- **Arena «El Relé» (`[083]`)**: `Tone.new(-30, -25, -10, 35)` *(penumbra industrial con foco central)*.
- **Plaza SYNAPSE (`[084]`)**: `Tone.new(10, 15, 25, -15)` *(blanco quirúrgico frío y limpio)*.
- **Estadio Nodo-7 tras puzle (`[085]`)**: `Tone.new(-20, -10, 20, 15)` *(tensión eléctrica cian)*.

### 5.2 Clima nativo y nieblas (`Graphics/Fogs/`)
1. **Lluvia ácida ligera en `[080]`**: ya configurada en `map_metadata` (`Weather = Rain,40`), usando los sprites nativos `Graphics/Weather/rain_1..4.png`. *(El jugador también puede desactivar climas continuos desde Opciones si lo prefiere en móvil.)*
2. **Niebla / Scanlines / Vapor en `Graphics/Fogs/`**:
   - La Base de Sky incluye `smoke.png`, `particle.png` y `fog_tile.png` (en `Graphics/Weather/`), y soporta cualquier PNG en `Graphics/Fogs/` mediante evento (`Change Map Settings -> Fog Graphic`).
   - **Receta recomendada para Android**:
     - `nv_vapor_subsuelo.png` (`256×256` RGBA): humo gris-cian muy suave con alfa `25–35`, blending normal (`0`), scroll `sx = 2, sy = -1`.
     - `nv_scanlines_synapse.png` (`256×256` RGBA): líneas horizontales alternas de `1 px` en `#00E5FF` con alfa `12–18` para interiores de servidores (`[085]`), scroll `sx = 0, sy = 1`.
     - `nv_luz_neon.png` (`256×256` o `512×512`): evita usar más de **1 Fog simultáneo** por mapa en móvil.
3. **Glow puntual en Maker Studio (Capas 4+)**:
   - Para halos de farolas ámbar, carteles CRT y luces de servidores, pinta **tiles semitransparentes en Capa 4 o 5** dentro del propio tileset (PNG con alfa suave en las esquinas de `32×32`) en lugar de crear decenas de eventos paralelos con `Sprite` encima: Maker Studio los agrupa en el tilemap con coste prácticamente cero.

---

## 6. Checklist Paso a Paso: Importar el Primer Pack Visual el 3 de Enero en Madrid

Sigue este orden exacto la primera tarde frente a **Maker Studio** para evitar tilesets rotos, puentes atascados o pantallas negras en Android:

1. **Prepara las imágenes antes de abrir Maker Studio**:
   - [ ] Comprueba que todo tileset nuevo en `LA BASE DE SKY/Graphics/Tilesets/` tenga **exactamente `256 px` de ancho** y alto múltiplo de `32 px` (ideal ≤ `4096 px` de alto).
   - [ ] Verifica que los nombres de archivo estén en **minúsculas/ASCII simples sin tildes ni espacios raros** (p. ej. `nv_subsuelo.png`) para evitar errores de rutas en Linux/Android.
   - [ ] Si escalaste assets de `16×16` px, confirma visualmente a zoom `100 %` que no haya píxeles borrosos (*anti-aliasing*).
2. **Haz copia de seguridad de los datos binarios del editor**:
   - [ ] Antes de tocar la base de datos de tilesets, ejecuta `git status` para asegurarte de partir de un commit limpio (así puedes revertir `LA BASE DE SKY/Data/Tilesets.rxdata` con `git checkout` si algo sale mal).
3. **Abre el proyecto en Maker Studio**:
   - [ ] Abre `LA BASE DE SKY/La Base de Sky.makerstudio`.
   - [ ] Ve al **Gestor de Base de Datos -> Tilesets** y añade un **nuevo slot al final de la lista** (NO sobrescribas `Outside` ni `Interior general` existentes para conservar los mapas `[002]`–`[075]` de referencia!).
4. **Configura colisiones, prioridades y `TerrainTag`**:
   - [ ] **Passability (`O` / `X` / direcciones)**: marca `X` en muros/edificios/contenedores y `O` en suelos/rejillas `▓`.
   - [ ] **Priorities (`0..5`)**: asigna `1–3` a copas de farolas, cables altos y dinteles de puertas para que el jugador pase por debajo.
   - [ ] **Counter flag**: marca el flag de mostrador en las mesas del **Taller de Sora `[081]`** y los puestos de **`[082]` Mercado Negro**.
   - [ ] **TerrainTag esenciales**:
     - `2` (Hierba / Zona salvaje) en las rejillas/conductos `▓` donde deban saltar los encuentros de `encounters_protocolo_cero.txt`.
     - `15` (**Puente automático de La Base de Sky**) en las pasarelas elevadas de `[080]` y `[084]`.
5. **Crea los mapas `[080]`–`[087]` y conecta metadatos**:
   - [ ] Crea `[080]`–`[085]` siguiendo exactamente dimensiones y warps de [`MAP_BLUEPRINTS_ACT1.md`](MAP_BLUEPRINTS_ACT1.md), y opcionalmente `[086]` (Línea 0) y `[087]` (Canales de Refrigeración).
   - [ ] Copia el bloque de `PBS/map_metadata_protocolo_cero.txt` de [`MAP_BLUEPRINTS_ACT1.md`](MAP_BLUEPRINTS_ACT1.md) §3 (añadiendo `[086]` y `[087]` si los creas).
6. **Prueba en partida y valida créditos**:
   - [ ] Arranca con `./Game_Linux debug` o `.\Game.exe debug` (manteniendo `Ctrl` la primera vez) o pulsa **`F6`** para recompilar `PBS/` y probar los encuentros salvajes sobre los tiles con `TerrainTag 2`.
   - [ ] Activa el visor de pasabilidad (*Debug Passability*) para comprobar puentes (`TerrainTag 15`) y colisiones.
   - [ ] Anota autor y licencia de cada pack importado en `LA BASE DE SKY/credits.txt`.
   - [ ] Verifica la build final con `ruby tests/run.rb -v` y empaqueta una primera APK de prueba con `ruby tools/crear_release.rb` para confirmar que `subImageFix` y los tamaños de textura van fluidos en tu móvil/tablet Android.
