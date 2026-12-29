# PALDEA 2089 — Atlas Maestro de la Región (España Cyberpunk)

> **Proyecto:** *Pokémon: Protocolo Cero* (sobre **La Base de Sky v1.3.2** / Pokémon Essentials v21.1 + **Maker Studio** / `mkxp-z` PC & Android)  
> **Alcance:** Arquitectura integral de **29 mapas jugables (`Map100`–`Map128`)**, **8 tilesets propios (`TS 30`–`TS 37`)**, **24 sprites propios (`Graphics/Characters/pc2089_*.png`)** y contrato de clima/atmósfera (`LA BASE DE SKY/Plugins/ProtocoloCero/011_CyberpunkAtmosphere.rb`).  
> **Documentos hermanos:** [`WORLD_LORE.md`](../design/WORLD_LORE.md) · [`CHARACTERS_AND_FACTIONS.md`](../design/CHARACTERS_AND_FACTIONS.md) · [`BALANCE_AND_PROGRESSION.md`](../design/BALANCE_AND_PROGRESSION.md) · [`CYBERPUNK_ASSETS_CATALOG.md`](CYBERPUNK_ASSETS_CATALOG.md) · [`NEO_VERTEX_REGION_ATLAS.md`](NEO_VERTEX_REGION_ATLAS.md)

---

## 1. Visión Geográfica y Arquitectura de Paldea 2089

**Paldea 2089** reimagina la Península Ibérica en el año **2089**, cincuenta y ocho años después de la adopción de la Liga Unificada y bajo el dominio operativo de **SYNAPSE Corp.** y su infraestructura predictiva **ORÁCULO**. Mientras la meseta central y la costa levantina brillan bajo torres de vidrio, canales de neón y estadios gobernados por telemetría, la periferia portuaria, las cuencas mineras, las cumbres criogénicas y el bosque desconectado del noroeste resisten como focos de cultura **analógica**, huelgas obreras y refugios fuera de red.

- **Espacio de IDs reservado:** `Map100`–`Map128` (29 mapas completos, coexistiendo sin colisión con los mapas base `001`–`075` y el prototipo vertical de Neo-Vértex `080`–`087`).
- **Espacio de Tilesets reservado:** `TS 30`–`TS 37` (sin sobrescribir los tilesets base `1`–`23` de La Base de Sky).
- **Espacio de Sprites Overworld reservado:** `24` hojas exclusivas `Graphics/Characters/pc2089_*.png` (`128×192 px`, cuadrícula RMXP `4×4` de `32×48 px`).

### 1.1 Topología Macro-Regional (Grafo Conexo de Paldea 2089)

```mermaid
flowchart TB
  subgraph SUR["SUR · COSTA DEL ESTRECHO"]
    M100["Map100 · Cabo Remache (48×38)<br/>[101 Casa Ari · 102 Taller Sora · 103 Terminal]"]
  end

  subgraph R1["RUTA 1 (N-S)"]
    M104["Map104 · Ruta 1: Autovía Solar Caída (36×46)"]
  end

  subgraph CENTRO["MESETA CENTRAL · CAPITAL SYNAPSE"]
    M105["Map105 · Neo-Mesagosa (64×54)<br/>[106 Clínica · 107 Torre · 108 Estadio · 109 Mercado Negro]"]
  end

  subgraph OESTE["OESTE · CUENCA MINERA"]
    M110["Map110 · Ruta 2: Cañón de Cobre (48×30)"]
    M111["Map111 · Fundición Cinder (52×42)<br/>[112 Estadio Forja · 113 Clínica Industrial]"]
  end

  subgraph ESTE["ESTE · LEVANTE MEDITERRÁNEO"]
    M114["Map114 · Ruta 3: Viaducto del Levante (48×30)"]
    M115["Map115 · Leudal Neón (56×44)<br/>[116 Estudio Holo · 117 Cyber-Café · 118 Clínica Costera]"]
  end

  subgraph NORTE["NORTE · CORDILLERA GLACIAR"]
    M119["Map119 · Ruta 4: Sierra del Silicio (36×46)"]
    M120["Map120 · Pico Crio (50×40)<br/>[121 Cámara Criogénica · 122 Refugio Norte]"]
  end

  subgraph NOROESTE["NOROESTE · SANTUARIO SIN RED"]
    M123["Map123 · Ruta 5: Senda Desconectada (44×32)"]
    M124["Map124 · Enclave Raíz (48×38)<br/>[125 Invernadero Consejo Analógico]"]
  end

  subgraph ABISMO["FOSA CENTRAL-NORTE · CLÍMAX"]
    M126["Map126 · Acceso al Cráter Cero (44×36)"]
    M127["Map127 · Cráter Cero — Núcleo de ORÁCULO (54×48)"]
    M128["Map128 · Estadio Cero (28×26)"]
  end

  M100 <-->|Norte / Sur| M104
  M104 <-->|Norte / Sur| M105
  M105 <-->|Oeste / Este| M110
  M110 <-->|Oeste / Este| M111
  M105 <-->|Este / Oeste| M114
  M114 <-->|Este / Oeste| M115
  M100 -.->|Ferry Costero vía Map103| M115
  M115 <-->|Norte / Sur| M119
  M119 <-->|Norte / Sur| M120
  M120 <-->|Oeste / Este| M123
  M123 <-->|Oeste / Este| M124
  M105 <-->|Compuerta Norte SYNAPSE| M126
  M124 <-->|Túnel Analógico SE| M126
  M126 <-->|Ascensor Abisal| M127
  M127 <-->|Elevador Coliseo| M128
```

### 1.2 Mapa Esquemático de la Península (`Town Map` Rejilla `30×20`)

```text
X:  00  02  04  06  08  10  12  14  16  18  20  22  24  26  28
Y +------------------------------------------------------------+
02| . . . . . [124]Enclave Raíz ==== [123]R5 ==== [120]PicoCrio|
04| . . . . . .  \                                     ||      |
06| . . . . . . . \ [Túnel Analógico]             [119]Ruta 4  |
08| . . . . . . .  +--> [126]Acceso --> [127]Núcleo    ||      |
10| . . . . . . . . . . . . ||            [128]Estadio ||      |
12| [111]Cinder == [110]R2 == [105]Neo-Mesagosa == [114]R3 == [115]Leudal
14| . . . . . . . . . . . . ||                         :       |
16| . . . . . . . . . . [104]Ruta 1                    : Ferry |
18| . . . . . . . . . . [100]Cabo Remache .............:       |
  +------------------------------------------------------------+
```

### 1.3 Tabla Maestra de los 29 Mapas (`Map100`–`Map128`)

| Map ID | Nombre en Español | Sector / Macro-Distrito | Tamaño `(W×H)` | Tileset ID | Bioma (`011_CyberpunkAtmosphere.rb`) | Rol Principal / Progresión |
| :---: | :--- | :--- | :---: | :---: | :--- | :--- |
| **`Map100`** | Cabo Remache | Cabo Remache | `48×38` | `30` (`PC2089_Urban`) | `:port_rain` | Hub inicial, puerto clandestino y astillero analógico |
| **`Map101`** | Casa de Ari | Cabo Remache | `18×14` | `36` (`PC2089_Interiors`) | `:interior_cyber` | Inicio de campaña, dormitorio y piso de Ari |
| **`Map102`** | Taller Analógico de Sora | Cabo Remache | `20×16` | `36` (`PC2089_Interiors`) | `:interior_cyber` | Entrega de inicial, Visor Analógico y mentoría de Sora |
| **`Map103`** | Terminal Portuaria | Cabo Remache | `22×16` | `36` (`PC2089_Interiors`) | `:interior_cyber` | Aduana clandestina, muelle de carga y ferry costero |
| **`Map104`** | Ruta 1 — Autovía Solar Caída | Ruta 1 | `36×46` | `37` (`PC2089_Routes`) | `:port_rain` | Ruta vertical inicial hacia la Meseta (Nv. 5–11) |
| **`Map105`** | Neo-Mesagosa | Neo-Mesagosa | `64×54` | `30` (`PC2089_Urban`) | `:metro_neon` | Capital corporativa SYNAPSE y Academia ORÁCULO |
| **`Map106`** | Clínica SYNAPSE | Neo-Mesagosa | `20×15` | `36` (`PC2089_Interiors`) | `:interior_cyber` | Centro médico oficial SYNAPSE + tienda básica |
| **`Map107`** | Torre SYNAPSE — Vestíbulo | Neo-Mesagosa | `26×20` | `36` (`PC2089_Interiors`) | `:interior_cyber` | Sede corporativa, recepción holográfica y ascensor privado |
| **`Map108`** | Estadio Oficial de Neo-Mesagosa | Neo-Mesagosa | `24×24` | `36` (`PC2089_Interiors`) | `:interior_cyber` | **1er Gimnasio:** Nadia Voss *(Eléctrico/Acero, Nv. 20–22)* |
| **`Map109`** | Mercado Negro Subterráneo | Neo-Mesagosa | `26×18` | `36` (`PC2089_Interiors`) | `:interior_cyber` | Hardware analógico, Ruido Blanco, chips y tutores |
| **`Map110`** | Ruta 2 — Cañón de Cobre | Ruta 2 | `48×30` | `37` (`PC2089_Routes`) | `:forge_heat` | Ruta minera geotérmica oeste (Nv. 23–29) |
| **`Map111`** | Fundición Cinder | Fundición Cinder | `52×42` | `31` (`PC2089_Cinder`) | `:forge_heat` | Megafactoría geotérmica y núcleo obrero |
| **`Map112`** | Estadio de la Forja | Fundición Cinder | `24×22` | `36` (`PC2089_Interiors`) | `:interior_cyber` | **2º Gimnasio:** Mateo Cinder *(Fuego/Tierra, Nv. 33–35)* |
| **`Map113`** | Clínica Industrial | Fundición Cinder | `20×15` | `36` (`PC2089_Interiors`) | `:interior_cyber` | Enfermería térmica de obreros y botiquín geotérmico |
| **`Map114`** | Ruta 3 — Viaducto del Levante | Ruta 3 | `48×30` | `37` (`PC2089_Routes`) | `:canal_neon` | Autopista costera elevada sobre el Mediterráneo (Nv. 34–40) |
| **`Map115`** | Leudal Neón | Leudal Neón | `56×44` | `32` (`PC2089_Leudal`) | `:canal_neon` | Metrópoli costera de canales, neón y streamers IA |
| **`Map116`** | Estudio Holográfico | Leudal Neón | `24×22` | `36` (`PC2089_Interiors`) | `:interior_cyber` | **3er Gimnasio:** Yui Amano *(Psíquico/Hada, Nv. 42–45)* |
| **`Map117`** | Cyber-Café & Salón Recreativo | Leudal Neón | `22×16` | `36` (`PC2089_Interiors`) | `:interior_cyber` | Hub social, minijuegos de datos, apuestas y pistas de Ruido |
| **`Map118`** | Clínica Costera | Leudal Neón | `20×15` | `36` (`PC2089_Interiors`) | `:interior_cyber` | Clínica SYNAPSE costera y módulo de recuperación |
| **`Map119`** | Ruta 4 — Sierra del Silicio | Ruta 4 | `36×46` | `37` (`PC2089_Routes`) | `:cryo_snow` | Ascenso alpino nevado con repetidores y tormenta (Nv. 44–49) |
| **`Map120`** | Pico Crio | Pico Crio | `50×40` | `33` (`PC2089_Crio`) | `:cryo_snow` | Servidores glaciares al aire libre y centro criogénico |
| **`Map121`** | Cámara Criogénica | Pico Crio | `24×22` | `36` (`PC2089_Interiors`) | `:interior_cyber` | **4º Gimnasio:** Ilse Havel *(Hielo/Agua, Nv. 49–52)* y Archivo 9 |
| **`Map122`** | Refugio Analógico del Norte | Pico Crio | `20×16` | `36` (`PC2089_Interiors`) | `:interior_cyber` | Refugio cálido sin red, curación analógica y suministros |
| **`Map123`** | Ruta 5 — Senda Desconectada | Ruta 5 | `44×32` | `37` (`PC2089_Routes`) | `:bio_sanctuary` | Bosque húmedo sin señal y senderos bioluminiscentes (Nv. 51–56) |
| **`Map124`** | Enclave Raíz | Enclave Raíz | `48×38` | `34` (`PC2089_Raiz`) | `:bio_sanctuary` | Bio-Domo bioluminiscente sin red y resistencia orgánica |
| **`Map125`** | Invernadero del Consejo Analógico | Enclave Raíz | `24×18` | `36` (`PC2089_Interiors`) | `:interior_cyber` | **5º Hito / Consejo:** Camila Reyes-Ortega *(Bicho/Planta, Nv. 55–58)* |
| **`Map126`** | Acceso al Cráter Cero | Cráter Cero & Estadio Cero | `44×36` | `35` (`PC2089_Crater`) | `:crater_quantum` | Borde del abismo cuántico, filtro final y Kael/Valen (Nv. 57–61) |
| **`Map127`** | Cráter Cero — Núcleo de ORÁCULO | Cráter Cero & Estadio Cero | `54×48` | `35` (`PC2089_Crater`) | `:crater_quantum` | Descenso abisal, 3 Nodos Axioma y **Elena Moreau** *(Nv. 60–64)* |
| **`Map128`** | Estadio Cero | Cráter Cero & Estadio Cero | `28×26` | `36` (`PC2089_Interiors`) | `:interior_cyber` | Coliseo final y **Campeón Algorítmico Julian Aster** *(Nv. 64–68)* |

---

## 2. Arquitectura de los 8 Tilesets Propios (`TS 30`–`TS 37`)

Todos los tilesets nuevos residen en `LA BASE DE SKY/Graphics/Tilesets/` y se registran en `Data/Tilesets.rxdata` en los slots **`30` a `37`** para no perturbar ningún mapa existente.

### 2.1 Reglas Técnicas Comunes (Essentials v21.1 / Maker Studio / Android `mkxp-z`)
- **Ancho obligatorio:** `256 px` exactos (`8` columnas × `32×32 px`).
- **Altura máxima segura:** `≤ 2560 px` (`80` filas; muy por debajo del límite `4096 px` de GPUs móviles Mali/Adreno).
- **Escalado:** Pixel art nítido sin anti-aliasing (`Nearest Neighbor` si se parte de `16×16`).
- **TerrainTags obligatorios:**
  - `TT 0`: Suelo pasable normal.
  - `TT 2`: Hierba / vegetación / rejilla de encuentros salvajes (`Land`/`LandNight`).
  - `TT 7`: Agua profunda / canales navegables (`Surf` / pesca).
  - `TT 15`: Pasarela / puente automático de La Base de Sky (permite caminar por encima y por debajo sin conflictos de eventos).
  - `TT 11`: Hielo deslizante (en `TS 33` y banda criogénica de `TS 36`).
- **Estructura vertical estándar por hoja (`256 px` de ancho):**
  - **Autotiles (slots 1–7):** agua/canal/lava/nieve/vacío, borde de acera/carretera, hierba/esporas animadas, neón/reflejos en charco.
  - **Filas `00–09`:** Suelos, asfaltos, aceras, escaleras, zonas salvajes (`TT 2`) y pasarelas (`TT 15`).
  - **Filas `10–29`:** Fachadas modulares, tejados, muros de contención, puertas, ventanas iluminadas y acantilados.
  - **Filas `30–55`:** Props clave de bioma (farolas, carteles holográficos, racks, contenedores, vegetación, vehículos/botes, barreras láser, bancos, mostradores con *Counter flag*).
  - **Filas `56–79`:** Overlays semitransparentes (halos de farola, scanlines, vapor, reflejos de neón, dinteles) configurados con **Prioridad `1–5`**.

### 2.2 Especificación de los 8 Tilesets (`TS 30`–`TS 37`)

*(Dimensiones y claves verificadas contra `tools/paldea_pipeline/tileset_manifest.json` y `LA BASE DE SKY/Graphics/Tilesets/PC2089_*.png`; `TS 37 PC2089_Routes` reserva el slot unificado para rutas interurbanas y comparte convenciones con los biomas compilados.)*

| TS ID | Nombre Interno (`Tilesets.rxdata`) | Archivo PNG (`Graphics/Tilesets/`) | Dimensión | Mapas Asignados | Paleta Base (Hex) | Claves de Assets y Props Distintivos |
| :---: | :--- | :--- | :---: | :--- | :--- | :--- |
| **`30`** | **`PC2089_Urban`** *(Paldea 2089 Urban & Port)* | `PC2089_Urban.png` | `256×1792` *(33 assets)* | `Map100`, `Map105` | `#0B1018`, `#1E293B`, `#F59E0B`, `#00E5FF`, `#FF2A85`, `#CBD5E1` | `ground_asphalt`, `ground_turf`, `ground_sea`, `ground_slate`, `road_asphalt`, `walk_grate`, `walk_boardwalk`, `tall_grass`, `plaza_circuit`, `coastal_cliff`, `led_stairs`, `cyber_fence`, `dark_pine`, `urban_bonsai`, `ramen_kiosk`, fachadas puerto/Torre SYNAPSE y obeliscos holográficos. |
| **`31`** | **`PC2089_Cinder`** *(Paldea 2089 Fundicion Cinder)* | `PC2089_Cinder.png` | `256×1216` *(18 assets)* | `Map111` | `#1C1210`, `#431407`, `#EA580C`, `#F59E0B`, `#64748B` | `ground_cinder`, `ground_asphalt`, `ground_lava`, `walk_grate`, `cliff_cinder`, `lava_bridge`, `copper_pipe`, `steam_grate`, `robot_arm`, `lamp_amber`, `barrels`, `tall_grass`, `cyber_fence`, `moto_side`, `gimnasio_forja`. |
| **`32`** | **`PC2089_Leudal`** *(Paldea 2089 Leudal Neon)* | `PC2089_Leudal.png` | `256×1184` *(18 assets)* | `Map115` | `#0F172A`, `#1E1B4B`, `#FF2A85`, `#00E5FF`, `#A855F7` | `ground_asphalt`, `ground_slate`, `canal_water`, `road_asphalt`, `walk_boardwalk`, `canal_bridge`, `holo_jelly`, `lamp_magenta`, `cyber_palm`, `vending_pair`, `tall_grass`, `puddle`, `bench`, `moto_side`, `estudio_holo`. |
| **`33`** | **`PC2089_Crio`** *(Paldea 2089 Pico Crio)* | `PC2089_Crio.png` | `256×1152` *(13 assets)* | `Map120` | `#0C192C`, `#1E3A5F`, `#7DD3FC`, `#E0F2FE`, `#38BDF8` | `ground_snow`, `ground_slate`, `walk_grate`, `ice_bridge`, `snow_cliff`, `snow_pine`, `lamp_crio`, `crates_crio`, `tall_grass`, `gimnasio_crio`, `torre_crio`, `refugio_crio`, `planta_crio`. |
| **`34`** | **`PC2089_Raiz`** *(Paldea 2089 Enclave Raiz)* | `PC2089_Raiz.png` | `256×1088` *(14 assets)* | `Map124` | `#051B16`, `#064E3B`, `#10B981`, `#34D399`, `#A7F3D0`, `#78350F` | `ground_bio`, `ground_stream`, `moss_path`, `dead_server`, `wood_bridge`, `bio_willow`, `wood_lantern`, `mushrooms`, `tall_grass`, `dark_pine`, `invernadero`, `casa_bunker`, `botica_raiz`, `taller_molino`. |
| **`35`** | **`PC2089_Crater`** *(Paldea 2089 Crater Cero)* | `PC2089_Crater.png` | `256×1120` *(12 assets)* | `Map126`, `Map127` | `#070614`, `#1E1B4B`, `#6366F1`, `#00E5FF`, `#EC4899` | `ground_obsidian`, `ground_void`, `chasm_tile`, `glass_bridge`, `crystal_obelisk`, `glitch_pylon`, `quantum_stairs`, `tall_grass`, `plaza_circuit`, `nucleo_oraculo`, `estadio_cero`, `bunker_cuantico`. |
| **`36`** | **`PC2089_Interiors`** *(Paldea 2089 Interiors)* | `PC2089_Interiors.png` | `256×960` *(32 assets)* | `Map101`–`103`, `106`–`109`, `112`–`113`, `116`–`118`, `121`–`122`, `125`, `128` | Modular por banda (`synapse`, `workshop`, `forge`, `neon`, `cryo`, `raiz`, `wood`) | `wall_synapse`, `wall_workshop`, `wall_forge`, `wall_neon`, `wall_cryo`, `wall_raiz`, `floor_synapse`, `floor_workshop`, `floor_forge`, `floor_neon`, `floor_cryo`, `floor_wood`, `arena_pokecircuit`, `clinic_counter`, `hacker_desk` y mobiliario de los 16 interiores. |
| **`37`** | **`PC2089_Routes`** *(Paldea 2089 Interurban Routes)* | `PC2089_Routes.png` | `256×1536` *(slot reservado)* | `Map104`, `Map110`, `Map114`, `Map119`, `Map123` | 5 sub-paletas de ruta (autovía solar, cobre, levante, alpino, senda bosque) | **5 franjas de ruta unificadas:** (1) Autovía agrietada y paneles solares rotos (`104`), (2) Desfiladero rojizo, vías de vagonetas y tuberías (`110`), (3) Viaducto blanco elevado sobre mar y pilares (`114`), (4) Paso alpino nevado y postes repetidores (`119`), (5) Sendero boscoso, puentes de madera y flora bioluminiscente (`123`). |

---

## 3. Reparto Maestro de los 24 Sprites Propios (`Graphics/Characters/pc2089_*.png`)

Todos los sprites de personaje y vida urbana siguen estrictamente el formato **`128×192 px` RGBA** (`4` columnas de animación × `4` filas direccionales: Abajo, Izquierda, Derecha, Arriba; cada frame `32×48 px`), con contorno oscuro nítido de `1 px` y paleta sincronizada con `006_CyberpunkTheme.rb`.

El reparto de **24 sprites** se compone de **17 sprites núcleo ya compilados** (`tools/paldea_pipeline/compile_assets.py` → `LA BASE DE SKY/Graphics/Characters/`) más **7 sprites extendidos (Ola 2)** para completar roles de campaña, clínicas y vida urbana especializada:

| # | Archivo (`Graphics/Characters/`) | Estado | Nombre / Arquetipo | Diseño Visual y Paleta | Mapas donde Aparece |
| :-: | :--- | :---: | :--- | :--- | :--- |
| **01** | `pc2089_ari.png` | Compilado | **Ari** *(Protagonista Analógico/a)* | Chaqueta técnica carbón cuello alto, ribetes ámbar/magenta, mochila mensajero, sin implante cian. | Jugador (todos los mapas `Map100`–`Map128`) |
| **02** | `pc2089_sora.png` | Compilado | **Sora Kuroda** *(Mentora / Ex-Campeona)* | Pelo gris recogido, parche ocular, cazadora cuero con parches de estadios cerrados, taza metálica. | `Map100`, `Map102`, `Map109`, `Map125`, `Map126`, `Map127` |
| **03** | `pc2089_kael.png` | Compilado | **Kael Vance** *(Rival ORÁCULO v4)* | Pelo corto cian oscuro, chaqueta SYNAPSE gris perla, visor luminoso cian en sien derecha. | `Map100`, `Map104`, `Map105`, `Map107`, `Map110`, `Map115`, `Map126`, `Map128` |
| **04** | `pc2089_elena.png` | Compilado | **Elena Moreau** *(Directora Operaciones SYNAPSE)* | Traje sastre gris perla impecable, gafas sin cristal, colgante de lente metálica. | `Map107`, `Map126`, `Map127`, `Map128` |
| **05** | `pc2089_rosario.png` | Compilado | **Tía Rosario** *(Sanadora y Voz Comunitaria)* | Delantal cálido ámbar, pañuelo tradicional ibérico-cyberpunk, sonrisa serena. | `Map100`, `Map101`, `Map122` |
| **06** | `pc2089_nadia.png` | Compilado | **Nadia Voss** *(Líder 1 · Eléctrico/Acero)* | Traje técnico negro con costuras luminosas cian, trenzas cortas plateadas, implante v3 visible. | `Map105`, `Map108`, `Map126` |
| **07** | `pc2089_vulcano.png` | Compilado | **Mateo «Vulcano» Cinder** *(Líder 2 · Fuego/Tierra)* | Corpulento, delantal ignífugo ocre, guantes de soldador, bufanda cubriendo implante en nuca. | `Map111`, `Map112` |
| **08** | `pc2089_lyra.png` | Compilado | **Lyra / Yui Amano** *(Líder 3 · Psíquico/Hada · Streamer IA)* | Vestuario idol cyber-magenta/cian, auriculares holográficos, falda lumínica. | `Map115`, `Map116`, `Map117` |
| **09** | `pc2089_crio.png` | Compilado | **Ilse «Crio» Havel** *(Líder 4 · Hielo/Agua · Criogenista)* | Parka criogénica blanca y azul glacial, visor térmico translúcido. | `Map120`, `Map121` |
| **10** | `pc2089_raiz.png` | Compilado | **Camila «Raíz» Reyes-Ortega** *(Líder 5 / Consejo · Bicho/Planta)* | Bata botánica verde esmeralda con filamentos bioluminiscentes y farol orgánico. | `Map119`, `Map122`, `Map123`, `Map124`, `Map125` |
| **11** | `pc2089_operador.png` | Compilado | **Operador / Agente SYNAPSE** *(Seguridad y Circuito)* | Traje corporativo blanco-gris con placa cian y auricular ORÁCULO (Marco, guardias, árbitros). | `Map103`, `Map104`, `Map105`, `Map107`, `Map108`, `Map115`, `Map120`, `Map126`, `Map128` |
| **12** | `pc2089_analista.png` | Compilado | **Analista / Auditor SYNAPSE** *(Telemetría y Datos)* | Gabardina técnica blanca/cian, tablet predictiva (Clara, Soren, Vega, Valen, Dr. Quint). | `Map107`, `Map108`, `Map110`, `Map111`, `Map114`, `Map119`, `Map120`, `Map121`, `Map126`, `Map127` |
| **13** | `pc2089_hacker.png` | Compilado | **Hacker de Ruido Blanco** *(Saboteadores / Informantes)* | Capucha oscura con franja de estática monocroma y máscara LED blanca/magenta (Vera, Nox). | `Map100`, `Map104`, `Map109`, `Map110`, `Map117`, `Map123`, `Map124`, `Map126` |
| **14** | `pc2089_ingeniero.png` | Compilado | **Ingeniero / Obrero Geotérmico y Criogénico** | Casco industrial con visera ámbar/cian, mono ignífugo o térmico y cinturón de herramientas. | `Map100`, `Map103`, `Map110`, `Map111`, `Map112`, `Map113`, `Map119`, `Map120`, `Map121` |
| **15** | `pc2089_ciudadano_a.png` | Compilado | **Ciudadano Urbano A («Limpio»)** | Abrigo urbano gris-azul con brillo sutil de lentilla ORÁCULO Lite; peatones y espectadores. | `Map100`, `Map103`, `Map105`, `Map106`, `Map107`, `Map108`, `Map115`, `Map117`, `Map120`, `Map128` |
| **16** | `pc2089_ciudadano_b.png` | Compilado | **Ciudadana Urbana B («Limpia»)** | Chaqueta contemporánea cian-grafito, bolso de datos; turistas, clientes y prensa. | `Map105`, `Map114`, `Map115`, `Map116`, `Map118`, `Map128` |
| **17** | `pc2089_dron.png` | Compilado | **Dron Censal y de Vigilancia SYNAPSE** *(Patrulla)* | Esfera-hexágono flotante blanco/antracita con lente láser cian (pasivo) / rojo (alerta). | `Map100`, `Map104`, `Map105`, `Map107`, `Map108`, `Map110`, `Map111`, `Map114`, `Map115`, `Map119`, `Map120`, `Map126`, `Map127` |
| **18** | `pc2089_zeta.png` | Ola 2 | **Zeta (Zelia Torres)** *(Enlace Ruido Blanco)* | Sudadera oversize oscura, gafas holográficas magenta, mochila con antenas de radio. | `Map100`, `Map103`, `Map109`, `Map117`, `Map124`, `Map126` |
| **19** | `pc2089_julian.png` | Ola 2 | **Julian Aster** *(Campeón Algorítmico)* | Abrigo largo blanco-cian con trazas ópticas doradas, porte simétrico impecable. | `Map107`, `Map127`, `Map128` |
| **20** | `pc2089_medico.png` | Ola 2 | **Personal Clínico SYNAPSE** *(Curación y Voluntarios)* | Uniforme clínico blanco con ribete cian y cruz holográfica flotante. | `Map106`, `Map113`, `Map118`, `Map122` |
| **21** | `pc2089_corredor.png` | Ola 2 | **Corredor / Entrenador Analógico** *(Liga Analógica)* | Cazadora biker oscura, guantes sin dedos, insignia analógica (Tuerca, Lena, Bruno, Brais). | `Map100`, `Map102`, `Map103`, `Map104`, `Map109`, `Map110`, `Map114`, `Map117`, `Map119`, `Map122`, `Map123`, `Map125` |
| **22** | `pc2089_streamer.png` | Ola 2 | **Streamer / Influencer Neón** *(Espectáculo Levante)* | Streetwear fosforescente magenta/cian con anillo de luz portátil y cámara flotante. | `Map105`, `Map114`, `Map115`, `Map116`, `Map117`, `Map118` |
| **23** | `pc2089_mercader.png` | Ola 2 | **Mercader Clandestino / Capitán de Ferry** | Gabardina cargada de módulos, gafas de soldadura y bufanda ámbar (Don Rufino, Viktor Strand). | `Map100`, `Map103`, `Map109`, `Map111`, `Map115`, `Map117`, `Map122` |
| **24** | `pc2089_holograma.png` | Ola 2 | **Proyección Holográfica / Quiosco IA** | Silueta holográfica translúcida cian-violeta con scanlines (anuncios, recepcionistas, ecos ORÁCULO). | `Map105`, `Map106`, `Map107`, `Map108`, `Map115`, `Map116`, `Map117`, `Map121`, `Map126`, `Map127`, `Map128` |

---

## 4. Contrato de Atmósfera y Clima (`011_CyberpunkAtmosphere.rb`)

El plugin `LA BASE DE SKY/Plugins/ProtocoloCero/011_CyberpunkAtmosphere.rb` implementa `ProtocoloCero::Atmosphere` (API pública `biome_for(map_id)`, `config_for(map_id)`, `tone_for(map_id)`, `apply(map_id, ...)` y `reset_tone!`, enganchada a `EventHandlers.add(:on_enter_map, :protocolo_cero_atmosphere, ...)` y protegida para tests headless y `mkxp-z` Android). Cada uno de los 29 mapas pertenece exactamente a uno de estos **8 biomas** con valores exactos verificados en código:

| Bioma (`Symbol`) | Map IDs | Clima Nativo (`weather`, `power`) | Tinte Exacto `[R, G, B, Gray]` | Sensación Visual Objetivo |
| :--- | :--- | :--- | :---: | :--- |
| **`:port_rain`** | `100`, `104` | `:Rain`, `power: 3` | `[-22, -14, 14, 12]` | Lluvia salina ligera, asfalto mojado y contraste nocturno frío con farolas ámbar. |
| **`:metro_neon`** | `105` | `:Rain`, `power: 5` | `[-26, -12, 24, 10]` | Lluvia nocturna cyberpunk con reflejos azul-cian de rascacielos y hologramas. |
| **`:forge_heat`** | `110`, `111` | `:None`, `power: 0` | `[24, 6, -20, 8]` | Calor seco industrial, polvo cobrizo y resplandor ámbar de altos hornos. |
| **`:canal_neon`** | `114`, `115` | `:None`, `power: 0` | `[10, -14, 22, 6]` | Reflejo húmedo nocturno magenta-cian sobre el Mediterráneo y canales de Leudal. |
| **`:cryo_snow`** | `119`, `120` | `:Snow`, `power: 5` | `[-14, 4, 22, 4]` | Nevada alpina constante y tinte glacial azul claro sobre nieve y racks helados. |
| **`:bio_sanctuary`** | `123`, `124` | `:None`, `power: 0` | `[-18, 12, -4, 8]` | Penumbra esmeralda nocturna suave sin lluvia, iluminada por flora bioluminiscente. |
| **`:crater_quantum`** | `126`, `127` | `:Storm`, `power: 6` | `[-34, -18, 28, 18]` | Tormenta de datos eléctricos con oscuridad abisal cuántica y destellos fríos. |
| **`:interior_cyber`** | `101`–`103`, `106`–`109`, `112`–`113`, `116`–`118`, `121`–`122`, `125`, `128` | `:None`, `power: 0` *(limpieza instantánea `duration: 0`)* | Ver tabla `INTERIOR_TONES` abajo | Interior libre de partículas exteriores, con iluminación sutil específica por edificio. |

### 4.1 Tabla Exacta de `INTERIOR_TONES` (`011_CyberpunkAtmosphere.rb`)

| Map ID | Interior | Tono `[R, G, B, Gray]` | Map ID | Interior | Tono `[R, G, B, Gray]` |
| :---: | :--- | :---: | :---: | :--- | :---: |
| `101` | Casa de Ari | `[8, 2, -8, 0]` | `113` | Clínica Industrial | `[4, 2, -2, 2]` |
| `102` | Taller Analógico de Sora | `[12, 4, -10, 4]` | `116` | Estudio Holográfico | `[8, -8, 16, 4]` |
| `103` | Terminal Portuaria | `[-10, -4, 10, 6]` | `117` | Cyber-Café & Salón Recreativo | `[10, -4, 12, 2]` |
| `106` | Clínica SYNAPSE | `[-4, 4, 10, 0]` | `118` | Clínica Costera | `[-6, 6, 12, 0]` |
| `107` | Torre SYNAPSE — Vestíbulo | `[-12, -6, 12, 4]` | `121` | Cámara Criogénica | `[-12, 2, 18, 4]` |
| `108` | Estadio Oficial de Neo-Mesagosa | `[-10, -4, 16, 2]` | `122` | Refugio Analógico del Norte | `[10, 4, -8, 2]` |
| `109` | Mercado Negro Subterráneo | `[-18, -14, 12, 12]` | `125` | Invernadero del Consejo Analógico | `[-10, 10, -2, 4]` |
| `112` | Estadio de la Forja | `[16, 4, -12, 4]` | `128` | Estadio Cero | `[-22, -10, 20, 10]` |

---

## 5. Fichas Arquitectónicas de los 29 Mapas (`Map100`–`Map128`)

> **Convención de coordenadas:** Todas las coordenadas `(X, Y)` son `0`-indexadas (`0 <= X < W`, `0 <= Y < H`). Los rangos como `(22..25, 0)` indican un paso ancho de 4 tiles en el borde del mapa.

---

### SECTOR 1 — CABO REMACHE *(Puerto Clandestino & Astillero Analógico)*

#### `Map100` — Cabo Remache
- **Tamaño:** `48×38` · **Tileset:** `TS 30` (`PC2089_Urban`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:port_rain`
- **Temática visual única:** Puerto atlántico-andaluz del sur de Paldea convertido en astillero clandestino y barrio obrero analógico. Hormigón salino mojado (`#1E293B`), contenedores oxidados apilados, grúas pórtico bañadas en luz ámbar (`#F59E0B`), cables de corriente pirata tendidos entre azoteas y el mar oscuro al sur (`Y: 34..37`, `TT 7`).
- **Atmósfera / Clima:** `:port_rain` — lluvia ligera continua + tinte nocturno frío azulado. BGM: `NV_Subsuelo_Analogico.opus` (lo-fi synth + oleaje y lluvia sobre chapa).
- **Edificios y props clave:**
  - **Casa de Ari** `(08..14, 19..24)` — vivienda humilde sobre el puesto de fideos de Tía Rosario; fachada con toldo ámbar y persiana metálica.
  - **Taller Analógico de Sora** `(23..31, 15..21)` — antigua nave de reparación de barcos con jaula Faraday en el techo y rótulo de neón medio fundido «TALLER KURODA».
  - **Terminal Portuaria** `(32..40, 26..31)` — nave aduanera de chapa corrugada y cristal reforzado junto al muelle de carga.
  - **Puesto de Fideos & Clínica Callejera de Tía Rosario** `(15..19, 23..25)` — curación gratuita al aire libre al inicio de la aventura.
  - **Dique de Contenedores y Zonas Salvajes (`TT 2`)** `(03..09, 06..14)` y `(36..44, 08..16)` — maleza portuaria y chatarra electrificada (encuentros Nv. 3–6: Trubbish NV, Murkrow NV, Zigzagoon, Wattrel).
  - **Muelle Sur y Faro Analógico** `(04..44, 33..37)` — pasarela de tablones (`TT 15`), bolardos y faro parpadeante en `(44, 34)`.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Tía Rosario | `pc2089_rosario.png` | `(17, 25)` | Fija tras puesto; cura al equipo (`$player.heal_party`) y da contexto del barrio. |
  | Sora Kuroda *(intro)* | `pc2089_sora.png` | `(27, 23)` | Recibe a Ari antes de entrar al Taller; luego se traslada a `Map102`. |
  | Kael Vance *(escena salida)* | `pc2089_kael.png` | `(23, 05)` | Espera al norte antes de Ruta 1 para el primer duelo tutorial ORÁCULO v0. |
  | Zeta | `pc2089_zeta.png` | `(31, 29)` | Apoyada junto a contenedores; da pistas sobre drones y Ruido Blanco. |
  | Dron Censal SYNAPSE ×2 | `pc2089_dron.png` | `(20, 14)` · `(34, 22)` | Ruta de patrulla rectangular escaneando ciudadanos sin implante. |
  | Estibadores / Obreros ×2 | `pc2089_ingeniero.png` | `(38, 33)` · `(41, 24)` | Patrulla de carga junto a contenedores; diálogos sobre cierres de estadios. |
  | Corredor Analógico «Brais» | `pc2089_corredor.png` | `(09, 17)` | Entrenador opcional temprano o guía de la Liga Analógica. |
  | Chatarrero del Muelle | `pc2089_mercader.png` | `(12, 32)` | Tienda portátil de Poké Balls, Pociones y piezas básicas. |
  | Hacker vigía | `pc2089_hacker.png` | `(05, 29)` | Observa la frecuencia pirata desde el espigón oeste. |
  | Vecino «Limpio» | `pc2089_ciudadano_a.png` | `(22, 28)` | Paseo lento mirando su lentilla ORÁCULO Lite; contraste social. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(11, 24)` | `Map101` Casa de Ari | `(09, 12)` | Norte | Puerta exterior → interior |
  | `(27, 21)` | `Map102` Taller Analógico de Sora | `(10, 14)` | Norte | Puerta exterior → interior |
  | `(36, 31)` | `Map103` Terminal Portuaria | `(11, 14)` | Norte | Puerta exterior → interior |
  | `(22..25, 00)` | `Map104` Ruta 1 — Autovía Solar Caída | `(16..19, 44)` | Norte | Salida pueblo → ruta (requiere inicial de `Map102`) |

---

#### `Map101` — Casa de Ari
- **Tamaño:** `18×14` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Apartamento-loft humilde y cálido sobre el local de Tía Rosario. Paredes de ladrillo pintado y paneles de madera reciclada (`#292524`, `#F59E0B`), ventana con lluvia exterior, escritorio repleto de piezas de recambio y póster viejo de la Liga Clásica 2065.
- **Atmósfera / Clima:** `:interior_cyber` — sin lluvia interior, tono tungsteno doméstico suave.
- **Edificios y props clave:**
  - **Cama de Ari** `(03, 04)` — punto de inicio de nueva partida y descanso rápido.
  - **Escritorio con PC Analógico y Nota de Reparto** `(06..08, 03)` — acceso al PC de objetos/configuración y diario inicial.
  - **Televisor CRT con emisión SYNAPSE** `(12, 03)` — emite noticias sobre la «Crisis del Aburrimiento» y el invicto Julian Aster.
  - **Mesa de cocina y tetera** `(11..14, 08..09)` — espacio de conversación con Tía Rosario.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Tía Rosario *(intro)* | `pc2089_rosario.png` | `(12, 09)` | Despierta a Ari, le entrega el paquete para Sora Kuroda y recuerda las reglas del puerto. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(08..09, 13)` | `Map100` Cabo Remache | `(11, 25)` | Sur | Alfombra de salida interior → exterior |

---

#### `Map102` — Taller Analógico de Sora
- **Tamaño:** `20×16` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Santuario artesanal de ingeniería analógica protegido por malla de cobre (jaula Faraday). Osciloscopios verdes, bancos de soldadura, estanterías con visores ORÁCULO v1 desmontados y un pequeño tatami de entrenamiento al fondo (`#1C1917`, `#D97706`, `#22C55E`).
- **Atmósfera / Clima:** `:interior_cyber` — luz ámbar cálida de taller. BGM: `NV_Taller_Sora.opus`.
- **Edificios y props clave:**
  - **Mesa de 3 Cápsulas de Iniciales** `(08..12, 05)` — elección del compañero inicial (`HOUNDOUR`, `TIMBURR` o `ZORUA`, Nv. 5).
  - **Terminal Analógica** `(03, 04)` — selector de dificultad (`Difficulty`), registro de misiones (`QuestLog`) y PC Pokémon sin telemetría.
  - **Bio-Regenerador Artesanal** `(16, 05)` — máquina de curación analógica.
  - **Banco de Calibración del Visor** `(15..17, 10)` — lugar donde Sora entrega `:VISORANALOGICO` y explica Entropía vs. Confianza.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Sora Kuroda | `pc2089_sora.png` | `(10, 07)` | Entrega inicial y `:VISORANALOGICO`; ofrece combate de mentoría (`VETERANO_LIGA,Sora`). |
  | Aprendiz Analógico «Tuerca» | `pc2089_corredor.png` | `(04, 11)` | Repara chips de ruido; enseña nociones de `JUGADACIEGA` y Descarte. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(09..10, 15)` | `Map100` Cabo Remache | `(27, 22)` | Sur | Salida interior → exterior |

---

#### `Map103` — Terminal Portuaria
- **Tamaño:** `22×16` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Nave de control marítimo semi-automatizada donde conviven arcos escáner SYNAPSE fríos (`#00E5FF`) con contenedores de contrabando y mostradores desgastados de madera y acero.
- **Atmósfera / Clima:** `:interior_cyber` — iluminación fluorescente fría con zumbido de aduana.
- **Edificios y props clave:**
  - **Mostrador de Embarque y Ferry Costero** `(09..13, 04)` — conecta marítimamente Cabo Remache con Leudal Neón tras obtener el Pase Costero.
  - **Arcos Escáner SYNAPSE** `(06..07, 09)` y `(15..16, 09)` — detectan entrenadores «analógicos».
  - **Zona de Carga y Cajas Selladas** `(02..05, 04..07)` — escondite de paquetes de Ruido Blanco y objetos ocultos (`:BATERIAESTATICA`).
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Capitán de Ferry / Contrabandista | `pc2089_mercader.png` | `(11, 05)` | Gestiona el viaje rápido en barco hacia `Map115` Leudal Neón cuando se desbloquea. |
  | Auditor de Aduanas SYNAPSE | `pc2089_operador.png` | `(06, 10)` | Advierte que sin licencia ORÁCULO no se autoriza embarque oficial. |
  | Zeta *(evento secundario)* | `pc2089_zeta.png` | `(03, 08)` | Hackea el manifiesto de carga para una secundaria de contrabando de Descartes. |
  | Mecánico Portuario | `pc2089_ingeniero.png` | `(18, 07)` | Habla del tráfico de mineral entre Fundición Cinder y el puerto. |
  | Viajero de Neo-Mesagosa | `pc2089_ciudadano_a.png` | `(16, 12)` | Comenta lo aburridos que son los torneos televisados. |
  | Corredor Analógico viajero | `pc2089_corredor.png` | `(04, 13)` | Da consejos sobre cómo combatir contra entrenadores con implante. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(10..11, 15)` | `Map100` Cabo Remache | `(36, 32)` | Sur | Salida interior → exterior |
  | `(11, 03)` | `Map115` Leudal Neón | `(27, 40)` | Norte | Embarque Ferry Costero *(requiere Pase Costero tras Insignia 2)* |

---

### SECTOR 2 — RUTA 1: AUTOVÍA SOLAR CAÍDA

#### `Map104` — Ruta 1 — Autovía Solar Caída
- **Tamaño:** `36×46` · **Tileset:** `TS 37` (`PC2089_Routes`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:port_rain`
- **Temática visual única:** Antigua autopista ibérica de peaje solar (A-4/A-68 del año 2050) hoy semiderruida y tomada por la maleza eléctrica. Placas fotovoltaicas agrietadas emiten chispas azules bajo la lluvia, arcos de peaje abandonados sirven de campamento analógico y al norte ya se recorta el horizonte neón de Neo-Mesagosa.
- **Atmósfera / Clima:** `:port_rain` — lluvia ligera, cielo nocturno húmedo y destellos sutiles en los paneles solares rotos.
- **Edificios y props clave:**
  - **Calzada Principal de Hormigón Agrietado** `(14..21, 00..45)` — eje norte-sur con medianas rotas y vehículos autónomos abandonados.
  - **Parque de Paneles Solares Caídos (`TT 2` hierba salvaje)** `(03..12, 10..20)`, `(24..33, 18..28)` y `(04..13, 30..40)` — encuentros Nv. 5–11 (Shinx, Blitzle, Rattata, Trubbish NV, Murkrow NV, Mareep).
  - **Arco de Peaje Abandonado (Pasarela `TT 15`)** `(10..25, 22..24)` — punto intermedio de control donde patrullan drones SYNAPSE.
  - **Estación de Recarga Portátil (Área de Servicio)** `(26..31, 08..12)` — terminal de descanso rápido antes de llegar a Neo-Mesagosa.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Corredora Analógica «Lena» | `pc2089_corredor.png` | `(13, 35)` | Entrenadora de ruta (Nv. 7–8); combate sin ORÁCULO. |
  | Hacker de Ruta «Vera» | `pc2089_hacker.png` | `(24, 26)` | Entrenadora (Nv. 9–10); enseña a usar estados para generar Entropía. |
  | Operador SYNAPSE de Peaje | `pc2089_operador.png` | `(18, 21)` | Entrenador ORÁCULO (Nv. 10–11); primer combate táctico en ruta. |
  | Kael Vance *(escena mirador)* | `pc2089_kael.png` | `(17, 07)` | Breve diálogo contemplando las torres de Neo-Mesagosa; menciona a su hermana Mina. |
  | Dron Censal de Carretera ×2 | `pc2089_dron.png` | `(09, 25)` · `(27, 15)` | Patrulla sobre la mediana y paneles solares. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(16..19, 45)` | `Map100` Cabo Remache | `(22..25, 01)` | Sur | Ruta → pueblo (Sur) |
  | `(16..19, 00)` | `Map105` Neo-Mesagosa | `(30..33, 52)` | Norte | Ruta → capital (Norte) |

---

### SECTOR 3 — NEO-MESAGOSA *(Capital Corporativa SYNAPSE & Academia ORÁCULO)*

#### `Map105` — Neo-Mesagosa
- **Tamaño:** `64×54` · **Tileset:** `TS 30` (`PC2089_Urban`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:metro_neon`
- **Temática visual única:** La gran capital radial de Paldea 2089 (fusión de Madrid cyberpunk y la Mesagosa escalonada). Gran plaza circular central con suelo de granito oscuro pulido, ríos de LEDs cian (`#00E5FF`), escalinatas imperiales que ascienden hacia la colosal **Torre SYNAPSE / Academia ORÁCULO** al norte, viaducto elevado de monorraíl (`TT 15`) cruzando de oeste a este, y un callejón sombrío en la esquina suroeste donde el neón corporativo parpadea y cede al grafiti magenta (`#FF2A85`) del Mercado Negro.
- **Atmósfera / Clima:** `:metro_neon` — lluvia nocturna cyberpunk + tinte azulado neón. BGM: `NV_Plaza_Synapse.opus`.
- **Edificios y props clave:**
  - **Torre SYNAPSE & Escalinata de la Academia ORÁCULO** `(24..40, 04..14)` — rascacielos monolítico central con obeliscos holográficos y entrada monumental en `(32, 14)`.
  - **Clínica SYNAPSE** `(14..22, 31..36)` — edificio médico blanco-cian con cruz holográfica giratoria.
  - **Estadio Oficial de Neo-Mesagosa** `(42..54, 23..30)` — estadio acristalado de la 1ª Líder del Circuito (Nadia Voss), con marcador holográfico de probabilidades en fachada.
  - **Callejón Suroeste y Escotilla del Mercado Negro** `(06..14, 41..46)` — callejón industrial detrás de la estación, con trampilla iluminada en magenta en `(10, 44)`.
  - **Plaza del Algoritmo (Fuente Holográfica Central)** `(27..36, 25..33)` — punto de aterrizaje de `Fly` `(32, 34)` y zona de anuncios de ORÁCULO.
  - **Gran Compuerta Norte SYNAPSE** `(28..35, 00..02)` — barrera láser hacia `Map126` Acceso al Cráter Cero (sellada hasta Acto III).
  - **Puertas Este y Oeste (Avenidas del Cobre y del Levante)** — bulevares simétricos hacia `Map110` y `Map114`.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Kael Vance | `pc2089_kael.png` | `(32, 21)` | Duelo en la escalinata (`RIVAL_ORACULO,Kael,1`, Nv. 18–20) antes del Estadio. |
  | Nadia Voss *(escena previa)* | `pc2089_nadia.png` | `(48, 32)` | Observa la plaza; invita a Ari a demostrar su «ruido» dentro del Estadio Oficial. |
  | Auditores / Guardias SYNAPSE ×3 | `pc2089_operador.png` | `(30, 03)` · `(33, 03)` · `(28, 16)` | Custodian la Compuerta Norte del Cráter y la escalinata de Torre SYNAPSE. |
  | Proyecciones Holográficas IA ×3 | `pc2089_holograma.png` | `(31, 29)` · `(20, 36)` · `(46, 31)` | Anuncian resultados pronosticados al 94% y promocionan implantes ORÁCULO Lite. |
  | Drones Censales SYNAPSE ×3 | `pc2089_dron.png` | `(16, 22)` · `(48, 42)` · `(32, 46)` | Patrulla urbana continua por avenidas y plaza central. |
  | Ciudadanos «Limpios» ×4 | `pc2089_ciudadano_a.png` · `pc2089_ciudadano_b.png` | `(24, 38)` · `(39, 36)` · `(52, 20)` · `(19, 46)` | Paseantes, ejecutivos y estudiantes de la Academia ORÁCULO. |
  | Streamer de visita | `pc2089_streamer.png` | `(44, 36)` | Retransmite la llegada del primer aspirante sin implante en diez años. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(30..33, 53)` | `Map104` Ruta 1 — Autovía Solar Caída | `(16..19, 01)` | Sur | Capital → Ruta 1 |
  | `(00, 24..27)` | `Map110` Ruta 2 — Cañón de Cobre | `(46, 13..16)` | Oeste | Capital → Ruta 2 *(abierta tras Insignia 1)* |
  | `(63, 24..27)` | `Map114` Ruta 3 — Viaducto del Levante | `(01, 13..16)` | Este | Capital → Ruta 3 *(abierta tras Insignia 2)* |
  | `(30..33, 00)` | `Map126` Acceso al Cráter Cero | `(20..23, 34)` | Norte | Compuerta Norte *(requiere Clave Cénit / Acto III)* |
  | `(18, 36)` | `Map106` Clínica SYNAPSE | `(10, 13)` | Norte | Puerta exterior → interior |
  | `(32, 14)` | `Map107` Torre SYNAPSE — Vestíbulo | `(13, 18)` | Norte | Puerta exterior → interior |
  | `(48, 30)` | `Map108` Estadio Oficial de Neo-Mesagosa | `(12, 22)` | Norte | Puerta exterior → interior |
  | `(10, 44)` | `Map109` Mercado Negro Subterráneo | `(13, 16)` | Norte | Escotilla subterránea exterior → interior |
  | `(06, 30)` | `Map109` Mercado Negro Subterráneo | `(23, 09)` | Oeste | Trampilla de atajo *(bidireccional tras abrirla desde `Map109`)* |

---

#### `Map106` — Clínica SYNAPSE
- **Tamaño:** `20×15` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Centro Pokémon corporativo de *Activos y Bienestar*: suelo blanco quirúrgico reflectante, mostrador curvo con iluminación cian (`#00E5FF`), pantallas mostrando el «Índice de Eficiencia (IE)» de los Pokémon curados y módulo de tienda automatizada a la derecha.
- **Atmósfera / Clima:** `:interior_cyber` — tono blanco frío limpio, sin clima.
- **Edificios y props clave:**
  - **Mostrador Médico SYNAPSE** `(08..12, 03..04)` — curación instantánea completa.
  - **Terminal PC & Perfilado de Activos** `(15, 04)` — caja Pokémon y lore sobre etiquetas `Premium`/`Descarte`.
  - **Kiosco SYNAPSE-Mart** `(03..05, 06..08)` — Poké Balls, Superpociones, Antídotos y Repelentes.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Enfermera SYNAPSE | `pc2089_medico.png` | `(10, 03)` | Cura al equipo; advierte amablemente que Ari «carece de perfil biométrico». |
  | Dependiente Holográfico | `pc2089_holograma.png` | `(04, 07)` | Tienda oficial `pbPokemonMart`. |
  | Paciente / Entrenador | `pc2089_ciudadano_a.png` | `(15, 10)` | Comenta temeroso que su Pokémon bajó de IE 30 y podría ser marcado como Descarte. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(09..10, 14)` | `Map105` Neo-Mesagosa | `(18, 37)` | Sur | Salida interior → exterior |

---

#### `Map107` — Torre SYNAPSE — Vestíbulo
- **Tamaño:** `26×20` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Hall monumental de la corporación más poderosa de Paldea 2089. Columnas de vidrio cian, gran globo holográfico de la Península Ibérica en el centro del vestíbulo (`12..14, 09..11`) proyectando rutas de datos en tiempo real, y ascensores blindados de seguridad al fondo.
- **Atmósfera / Clima:** `:interior_cyber` — iluminación corporativa fría azulada, silencio institucional.
- **Edificios y props clave:**
  - **Recepción Circular Holográfica** `(10..16, 13)` — terminal de registro de licencias del Circuito.
  - **Escultura Holográfica del Mapa de Paldea 2089** `(11..15, 08..10)` — muestra en tiempo real la cobertura de ORÁCULO (con un «punto ciego» en el noroeste: Enclave Raíz).
  - **Sala de Archivo Histórico / Vitrina Combate 000** `(02..06, 05..10)` — cronología corporativa 2044–2089 y mención oficial a Ciudad Brasa.
  - **Ascensor Privado de Operaciones** `(13, 02)` — reservado a Elena Moreau y Consejo; se habilita en Acto III como acceso corporativo directo a la zona del Cráter.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Recepcionista Holográfica | `pc2089_holograma.png` | `(13, 12)` | Informa del ranking y valida insignias. |
  | Elena Moreau *(escenas Acto I/II)* | `pc2089_elena.png` | `(13, 05)` | Primer encuentro presencial tras la 2ª Insignia; discurso sobre seguridad y tragedia. |
  | Proyección de Julian Aster | `pc2089_julian.png` | `(21, 06)` | Holograma estático conmemorativo del Campeón invicto desde 2068. |
  | Dr. Aurelio Quint | `pc2089_analista.png` | `(04, 08)` | Investigador ambivalente; deja caer dudas sobre el *nudging* de ORÁCULO v4. |
  | Guardias SYNAPSE ×2 | `pc2089_operador.png` | `(11, 03)` · `(15, 03)` | Custodian el ascensor privado. |
  | Dron de Recepción | `pc2089_dron.png` | `(19, 14)` | Patrulla perimetral silenciosa. |
  | Kael Vance *(Acto II)* | `pc2089_kael.png` | `(07, 14)` | Recoge medicación de SYNAPSE para Mina; se incomoda si Ari lo ve. |
  | Visitante Corporativo | `pc2089_ciudadano_a.png` | `(21, 15)` | Comenta las cuotas de apuestas fantasma. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(12..13, 19)` | `Map105` Neo-Mesagosa | `(32, 15)` | Sur | Salida interior → exterior |
  | `(13, 02)` | `Map126` Acceso al Cráter Cero | `(21, 30)` | Norte | Ascensor privado SYNAPSE *(solo Acto III con Pase Corporativo/Clave)* |

---

#### `Map108` — Estadio Oficial de Neo-Mesagosa
- **Tamaño:** `24×24` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Arena tecnológica del **1er Gimnasio** (Nadia Voss, Eléctrico/Acero). Pista de vidrio conductor con circuitos LED cian que se encienden al resolver el puzle de nodos, gradas llenas de espectadores holográficos proyectados y 3 consolas de enrutamiento de señal.
- **Atmósfera / Clima:** `:interior_cyber` — tensión eléctrica cian sobre fondo oscuro. BGM de Líder: `NV_Boss_NadiaVoss.opus`.
- **Edificios y props clave:**
  - **3 Consolas de Desconexión de Barreras** `(05, 16)`, `(19, 16)` y `(12, 11)` — puzle de circuito para apagar los muros láser frente a la tarima norte.
  - **Pista de Combate de Estadio** `(07..17, 04..09)` — plataforma elevada de Nadia Voss.
  - **Gradas Sintéticas Laterales** `(01..03, 04..19)` y `(21..23, 04..19)` — público holográfico que reacciona con estática cuando ocurre un DESFASE.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | **Líder Nadia Voss** | `pc2089_nadia.png` | `(12, 05)` | **1ª Líder del Circuito** (`LIDER_ORACULO,Nadia`, Nv. 20–22). Otorga Insignia Nodo y decisión `D3`. |
  | Operador Marco | `pc2089_operador.png` | `(06, 15)` | Entrenador de gimnasio (ORÁCULO, Nv. 18–19). |
  | Analista Clara | `pc2089_analista.png` | `(18, 15)` | Entrenadora de gimnasio (ORÁCULO, Nv. 18–19). |
  | Comisario de Pista | `pc2089_ciudadano_a.png` | `(10, 21)` | Explica las reglas de telemetría y entrega agua fresca / consejo táctico. |
  | Drones Cámara ×2 | `pc2089_dron.png` | `(07, 07)` · `(17, 07)` | Retransmiten el combate en tiempo real. |
  | Espectadores Holográficos ×2 | `pc2089_holograma.png` | `(02, 10)` · `(22, 10)` | Público sintético de SYNAPSE. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(11..12, 23)` | `Map105` Neo-Mesagosa | `(48, 31)` | Sur | Salida interior → exterior |

---

#### `Map109` — Mercado Negro Subterráneo
- **Tamaño:** `26×18` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Antigua galería del metro bajo Neo-Mesagosa tomada por **Ruido Blanco** y la **Liga Analógica**. Azulejos rotos, lonas colgadas, puestos de hardware pirateado, monitores CRT con estática blanca/magenta (`#FF2A85`) y cálidas bombillas de filamento (`#F59E0B`) invisibles para los drones.
- **Atmósfera / Clima:** `:interior_cyber` — penumbra subterránea verde-magenta. BGM: `NV_Mercado_Silicio.opus`.
- **Edificios y props clave:**
  - **Puesto de Hardware Analógico** `(04..08, 05..06)` — vende `:BATERIAESTATICA`, `:CHIPRUIDO` y `:INHIBIDORSENAL`.
  - **Rincón de Ruido Blanco (Consola Frecuencia 7.3)** `(17..22, 04..06)` — centro de operaciones de Zeta y misiones secundarias.
  - **Jaula de Acogida de Descartes** `(03..06, 12..14)` — intercambio/adopción de Pokémon Descarte con `:ANTITELEMETRIA`.
  - **Trampilla Clandestina Este** `(24, 09)` — atajo desbloqueable hacia el patio oeste de Neo-Mesagosa.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Zeta | `pc2089_zeta.png` | `(19, 06)` | Enlace de Ruido Blanco; asigna misiones de interferencia y revela pistas de Registro Sombra. |
  | Don Rufino / Mercader Jefe | `pc2089_mercader.png` | `(06, 06)` | Tienda clandestina de objetos disruptivos y tutor de `:JUGADACIEGA` / `:INTERFERENCIA`. |
  | Viktor Strand *(cameo Acto II)* | `pc2089_mercader.png` | `(14, 06)` | Corredor de datos; ofrece comprar la telemetría del Visor Analógico. |
  | Sora Kuroda *(reunión Acto II)* | `pc2089_sora.png` | `(20, 12)` | Coordina el viaje hacia Fundición Cinder y el Enclave Raíz. |
  | Hackers de Ruido Blanco ×2 | `pc2089_hacker.png` | `(17, 09)` · `(11, 12)` | Analizan paquetes filtrados de SYNAPSE. |
  | Corredor Analógico «Bruno» | `pc2089_corredor.png` | `(05, 13)` | Ofrece revancha clandestina de entrenamiento sin telemetría. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(12..13, 17)` | `Map105` Neo-Mesagosa | `(10, 45)` | Sur | Escaleras principales al callejón suroeste |
  | `(24, 09)` | `Map105` Neo-Mesagosa | `(06, 30)` | Este | Trampilla de escape *(desbloquea atajo bidireccional al abrirse)* |

---

### SECTOR 4 — RUTA 2: CAÑÓN DE COBRE

#### `Map110` — Ruta 2 — Cañón de Cobre
- **Tamaño:** `48×30` · **Tileset:** `TS 37` (`PC2089_Routes`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:forge_heat`
- **Temática visual única:** Desfiladero rojizo-cobrizo inspirado en Riotinto y las minas ibéricas, surcado por oleoductos geotérmicos presurizados, vías de vagonetas automatizadas y pasarelas metálicas (`TT 15`) sobre zanjas de agua ferruginosa. El aire vibra con el calor que emana de Fundición Cinder al oeste.
- **Atmósfera / Clima:** `:forge_heat` — tinte cálido ámbar industrial + atmósfera volcánica seca.
- **Edificios y props clave:**
  - **Vía Minera de Transporte** `(00..47, 13..16)` — eje horizontal principal entre Neo-Mesagosa y Fundición Cinder.
  - **Pasarela Elevada del Cañón (`TT 15`)** `(18..30, 08..10)` — atajo superior con botín (`:CHIPRUIDO` / Piedra Fuego).
  - **Laderas de Escoria y Matorral Seco (`TT 2`)** `(06..16, 04..10)`, `(22..36, 19..26)` y `(08..16, 20..26)` — encuentros Nv. 23–29 (Koffing NV, Numel, Slugma, Drilbur, Roggenrola, Sandile).
  - **Estación de Bombeo Térmico** `(34..39, 05..09)` — refugio de obreros en huelga y punto de descanso.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Kael Vance *(Acto II)* | `pc2089_kael.png` | `(14, 15)` | Encuentro en el cañón (`RIVAL_ORACULO,Kael,2`, Nv. 31–33); sufre un lapso de memoria por v4. |
  | Auditor Soren | `pc2089_analista.png` | `(32, 14)` | Entrenador ORÁCULO (Nv. 27–28) con `PORYGON2` `:ANTITELEMETRIA`. |
  | Hacker Nox | `pc2089_hacker.png` | `(24, 09)` | Sabotea un repetidor geotérmico; entrenador opcional (Nv. 25–26). |
  | Capataz de Tuberías | `pc2089_ingeniero.png` | `(36, 10)` | Cuenta los despidos por «ineficiencia» en la Fundición. |
  | Corredor Analógico del Cañón | `pc2089_corredor.png` | `(12, 22)` | Entrenador (Nv. 25–27) entrenando tipo Tierra/Lucha. |
  | Dron Termográfico SYNAPSE | `pc2089_dron.png` | `(20, 17)` | Patrulla siguiendo los conductos de cobre. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(47, 13..16)` | `Map105` Neo-Mesagosa | `(01, 24..27)` | Este | Ruta 2 → Neo-Mesagosa |
  | `(00, 13..16)` | `Map111` Fundición Cinder | `(50, 20..23)` | Oeste | Ruta 2 → Fundición Cinder |

---

### SECTOR 5 — FUNDICIÓN CINDER *(Megafactoría Geotérmica)*

#### `Map111` — Fundición Cinder
- **Tamaño:** `52×42` · **Tileset:** `TS 31` (`PC2089_Cinder`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:forge_heat`
- **Temática visual única:** Megafactoría geotérmica monumental excavada en un cráter de basaltos oscuros. Canales abiertos de metal fundido (`#EA580C`, `#F59E0B`), chimeneas colosales que alimentan la red eléctrica de Neo-Mesagosa, barracones obreros metálicos y pasarelas colgantes (`TT 15`) entre altos hornos.
- **Atmósfera / Clima:** `:forge_heat` — resplandor naranja/ámbar intenso y calor industrial. BGM: `NV_Fundicion_Cinder.opus`.
- **Edificios y props clave:**
  - **Estadio de la Forja** `(18..30, 07..14)` — horno principal reconvertido en estadio oficial del 2º Gimnasio (Mateo Cinder).
  - **Clínica Industrial** `(34..42, 23..28)` — módulo médico reforzado para obreros y Pokémon de trabajo.
  - **Plaza de los Sindicatos y Cartel de Turnos** `(22..32, 24..30)` — punto `Fly` `(26, 26)` y escenario de la huelga encubierta (`D4`).
  - **Canales de Escoria y Grúas Pórtico** `(04..16, 14..34)` — zonas industriales con depósitos de carbón/chatarra y objetos ocultos.
  - **Barracones de la Cuadrilla** `(06..16, 33..39)` — viviendas prefabricadas donde se organizan los despedidos.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Mateo Cinder *(intro exterior)* | `pc2089_vulcano.png` | `(24, 16)` | Inspecciona las válvulas con su cuadrilla antes de retirarse al Estadio de la Forja. |
  | Obreros en Turno / Huelga ×4 | `pc2089_ingeniero.png` | `(12, 28)` · `(26, 28)` · `(30, 26)` · `(10, 35)` | Narran cómo ORÁCULO redujo accidentes un 70% pero despidió a media plantilla. |
  | Auditor SYNAPSE de Producción | `pc2089_analista.png` | `(44, 21)` | Controla las cuotas térmicas y vigila conatos de paro. |
  | Proveedor de Chatarra Industrial | `pc2089_mercader.png` | `(14, 38)` | Vende Carbón, Arena Fina y objetos de combate Tierra/Fuego. |
  | Drones de Seguridad Industrial ×2 | `pc2089_dron.png` | `(19, 20)` · `(40, 14)` | Patrullan sobre las pasarelas metálicas. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(51, 20..23)` | `Map110` Ruta 2 — Cañón de Cobre | `(01, 13..16)` | Este | Ciudad → Ruta 2 |
  | `(24, 14)` | `Map112` Estadio de la Forja | `(12, 20)` | Norte | Puerta exterior → interior |
  | `(38, 28)` | `Map113` Clínica Industrial | `(10, 13)` | Norte | Puerta exterior → interior |

---

#### `Map112` — Estadio de la Forja
- **Tamaño:** `24×22` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Interior de un alto horno industrial: plataforma de combate rodeada por fosos de escoria incandescente, cortinas de vapor a presión, tuberías rojas y **aspersores de emergencia** en el techo (que apagan el Sol de Mateo al provocar **DESFASE**).
- **Atmósfera / Clima:** `:interior_cyber` — tono ámbar cálido de fragua, sin clima exterior.
- **Edificios y props clave:**
  - **3 Válvulas Térmicas (`V1`, `V2`, `V3`)** `(05, 14)`, `(19, 14)` y `(12, 10)` — puzle secuencial para despresurizar las cortinas de vapor.
  - **Pasarelas Metálicas sobre Escoria (`TT 15`)** `(09..15, 11..16)` — acceso a la plataforma del Líder.
  - **Tarima del Alto Horno** `(09..15, 03..07)` — arena de combate de Mateo Cinder.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | **Líder Mateo Cinder** | `pc2089_vulcano.png` | `(12, 04)` | **2º Líder del Circuito** (`LIDER_ORACULO,Mateo`, Nv. 33–35). Otorga Insignia Fundición, pase a Ruta 3 y dilema `D4`. |
  | Operarios Entrenadores ×2 | `pc2089_ingeniero.png` | `(06, 15)` · `(18, 15)` | Entrenadores de gimnasio (Fuego/Tierra, Nv. 30–32). |
  | Capataz de Seguridad | `pc2089_ingeniero.png` | `(10, 19)` | Explica el puzle de las 3 válvulas y los aspersores de seguridad. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(11..12, 21)` | `Map111` Fundición Cinder | `(24, 15)` | Sur | Salida interior → exterior |

---

#### `Map113` — Clínica Industrial
- **Tamaño:** `20×15` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Enfermería funcional de acero cepillado y luz neutra-cálida, más austera que la Clínica de Neo-Mesagosa, equipada con cámaras refrigerantes contra quemaduras y dispensadores de suministros de turno.
- **Atmósfera / Clima:** `:interior_cyber` — interior limpio con contraste fresco respecto al calor de `Map111`.
- **Edificios y props clave:**
  - **Mostrador Médico Industrial** `(08..12, 03..04)` — curación gratuita.
  - **Dispensador de Suministros** `(03..05, 06..08)` — Super Balls, Hiperpociones, Antiquemaduras y Revivir.
  - **Terminal PC** `(15, 04)` — gestión de equipo.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Técnica Médica SYNAPSE | `pc2089_medico.png` | `(10, 03)` | Cura al equipo; menciona que atiende también a Pokémon sin registro fuera de horario. |
  | Obrero Recuperándose | `pc2089_ingeniero.png` | `(15, 10)` | Regala un Antiquemaduras / explica el uso de `Torkoal` con Sol. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(09..10, 14)` | `Map111` Fundición Cinder | `(38, 29)` | Sur | Salida interior → exterior |

---

### SECTOR 6 — RUTA 3: VIADUCTO DEL LEVANTE

#### `Map114` — Ruta 3 — Viaducto del Levante
- **Tamaño:** `48×30` · **Tileset:** `TS 37` (`PC2089_Routes`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:canal_neon`
- **Temática visual única:** Autopista costera futurista de arcos blancos y barandillas luminosas magenta-cian (`#FF2A85`, `#00E5FF`) suspendida sobre acantilados y aguas nocturnas del Levante mediterráneo (`TT 7`). Islas artificiales con jardines sintéticos sirven de zonas salvajes junto a paneles publicitarios de streamers de Leudal.
- **Atmósfera / Clima:** `:canal_neon` — tinte nocturno magenta-cian con brisa marina y reflejos húmedos.
- **Edificios y props clave:**
  - **Calzada Elevada del Viaducto (`TT 15`)** `(00..47, 13..16)` — autopista panorámica con tiras LED direccionales.
  - **Terrazas e Islotes Costeros (`TT 2` hierba salvaje)** `(08..18, 04..10)`, `(24..38, 19..26)` y `(06..16, 20..26)` — encuentros Nv. 34–40 (Kilowattrel, Bellibolt, Pawmo, Finizen, Pelipper, Bronzor NV).
  - **Mirador de Retransmisión** `(22..28, 05..09)` — plataforma con anillos de luz donde streamers graban combates al atardecer/noche.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Streamers en Ruta ×2 | `pc2089_streamer.png` | `(24, 08)` · `(34, 15)` | Entrenadores (Nv. 36–39); comentan la popularidad viral de Ari tras vencer a Mateo. |
  | Analista SYNAPSE Vega | `pc2089_analista.png` | `(16, 14)` | Entrenadora ORÁCULO (Nv. 37–38). |
  | Corredor Analógico Costero | `pc2089_corredor.png` | `(11, 22)` | Entrenador (Nv. 35–37) que entrega un objeto de agua/eléctrico. |
  | Turista del Levante | `pc2089_ciudadano_b.png` | `(40, 11)` | Señala las torres holográficas de Leudal Neón en el horizonte este. |
  | Dron Publicitario SYNAPSE | `pc2089_dron.png` | `(28, 17)` | Patrulla proyectando promos del show de Yui Amano. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(00, 13..16)` | `Map105` Neo-Mesagosa | `(62, 24..27)` | Oeste | Ruta 3 → Neo-Mesagosa |
  | `(47, 13..16)` | `Map115` Leudal Neón | `(01, 22..25)` | Este | Ruta 3 → Leudal Neón |

---

### SECTOR 7 — LEUDAL NEÓN *(Metrópoli Costera de Canales & Streamers IA)*

#### `Map115` — Leudal Neón
- **Tamaño:** `56×44` · **Tileset:** `TS 32` (`PC2089_Leudal`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:canal_neon`
- **Temática visual única:** Metrópoli costera mediterránea cyberpunk (Leudal + Valencia/Barcelona 2089). Cortada en islas urbanas por **canales de agua oscura (`TT 7`)** que reflejan neones magenta (`#FF2A85`), cian (`#00E5FF`) y violeta (`#A855F7`), conectadas por puentes peatonales arqueados (`TT 15`), palmeras holográficas y pantallas gigantes retransmitiendo a la idol IA Yui Amano las 24 horas.
- **Atmósfera / Clima:** `:canal_neon` — noche húmeda magenta-cian con reflejos eléctricos en los canales.
- **Edificios y props clave:**
  - **Estudio Holográfico** `(22..34, 07..14)` — rascacielos central de espectáculos y **3er Gimnasio** (Yui Amano), con fachada LED gigante.
  - **Cyber-Café & Salón Recreativo «Pixel & Pulso»** `(09..19, 23..28)` — edificio neón magenta en la isla oeste.
  - **Clínica Costera** `(38..46, 23..28)` — centro médico en la isla este.
  - **Plaza del Canal Central** `(23..33, 21..29)` — punto `Fly` `(28, 25)` rodeado de puentes iluminados.
  - **Embarcadero Sur (Ferry Costero)** `(24..31, 38..42)` — muelle con conexión directa a `Map103` Terminal Portuaria de Cabo Remache.
  - **Bulevar Norte de la Sierra** `(26..29, 00..04)` — salida hacia `Map119` Ruta 4 — Sierra del Silicio.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Yui Amano *(escena plaza)* | `pc2089_lyra.png` | `(28, 17)` | Rodeada de drones; en un susurro pide a Ari que la derrote *en directo* para romper su guion. |
  | Kael Vance *(Acto II)* | `pc2089_kael.png` | `(18, 24)` | Observa los canales desde un puente; cuestiona por primera vez a Elena Moreau. |
  | Streamers y Fans ×3 | `pc2089_streamer.png` | `(24, 19)` · `(12, 31)` · `(37, 20)` | Graban contenido, comentan ratings y retan a combates rápidos. |
  | Anuncios Holográficos IA ×3 | `pc2089_holograma.png` | `(28, 24)` · `(15, 29)` · `(40, 29)` | Publicidad interactiva y terminales de mapa urbano. |
  | Agente SYNAPSE de Retransmisión | `pc2089_operador.png` | `(28, 03)` | Controla el paso norte hacia Sierra del Silicio hasta derrotar a Yui Amano. |
  | Capitán del Embarcadero | `pc2089_mercader.png` | `(27, 40)` | Activa la ruta de ferry hacia `Map103` Cabo Remache. |
  | Ciudadanos Nocturnos ×3 | `pc2089_ciudadano_a.png` · `pc2089_ciudadano_b.png` | `(32, 33)` · `(07, 24)` · `(46, 25)` | Pasean por los paseos marítimos y puentes. |
  | Drones Cámara ×2 | `pc2089_dron.png` | `(22, 26)` · `(34, 26)` | Flotan sobre los canales captando telemetría del público. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(00, 22..25)` | `Map114` Ruta 3 — Viaducto del Levante | `(46, 13..16)` | Oeste | Metrópoli → Ruta 3 |
  | `(26..29, 00)` | `Map119` Ruta 4 — Sierra del Silicio | `(16..19, 44)` | Norte | Metrópoli → Ruta 4 *(tras Insignia 3)* |
  | `(28, 14)` | `Map116` Estudio Holográfico | `(12, 20)` | Norte | Puerta exterior → interior |
  | `(14, 28)` | `Map117` Cyber-Café & Salón Recreativo | `(11, 14)` | Norte | Puerta exterior → interior |
  | `(42, 28)` | `Map118` Clínica Costera | `(10, 13)` | Norte | Puerta exterior → interior |
  | `(27, 41)` | `Map103` Terminal Portuaria | `(11, 04)` | Sur | Ferry Costero *(habilita atajo a Cabo Remache)* |

---

#### `Map116` — Estudio Holográfico
- **Tamaño:** `24×22` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Plató de televisión holográfica de alta producción. Suelo de espejo LED negro-magenta, focos motorizados que cambian la iluminación del escenario, cámaras sobre raíles y un escenario central donde las ilusiones de Yui confunden a los aspirantes.
- **Atmósfera / Clima:** `:interior_cyber` — luces de estudio magenta/violeta con alto contraste.
- **Edificios y props clave:**
  - **4 Consolas de Focos de Realidad** `(05, 16)`, `(19, 16)`, `(05, 10)` y `(19, 10)` — puzle para revelar cuál de las proyecciones de Yui es real y apagar los espejismos.
  - **Escenario Principal de Emisión** `(08..16, 03..07)` — plataforma de combate en directo con pantalla de rating detrás.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | **Líder Yui Amano** | `pc2089_lyra.png` | `(12, 04)` | **3ª Líder del Circuito** (Psíquico/Hada, Nv. 42–45). Otorga Insignia Espejismo y resuelve dilema `D6` en directo. |
  | Clones Holográficos de Yui ×2 | `pc2089_holograma.png` | `(06, 08)` · `(18, 08)` | Ilusiones señuelo del puzle de focos. |
  | Streamers Productores ×2 | `pc2089_streamer.png` | `(07, 15)` · `(17, 15)` | Entrenadores de gimnasio (Nv. 39–41). |
  | Director de Plató | `pc2089_ciudadano_b.png` | `(10, 19)` | Explica la mecánica de audiencia en directo y entrega pista de focos. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(11..12, 21)` | `Map115` Leudal Neón | `(28, 15)` | Sur | Salida interior → exterior |

---

#### `Map117` — Cyber-Café & Salón Recreativo
- **Tamaño:** `22×16` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Local vibrante de cultura *cyber-street*: cabinas de videojuegos retro-futuristas, barra de bebidas energéticas iluminada en rosa/cian, puestos de streaming privados y una mesa trasera con inhibidores donde se reúne Ruido Blanco.
- **Atmósfera / Clima:** `:interior_cyber` — neón interior cálido-magenta muy vivo.
- **Edificios y props clave:**
  - **Barra de Cyber-Café** `(03..09, 03..04)` — venta de bebidas curativas (Agua Fresca, Refresco, Limonada, Café Sintético).
  - **Fila de Máquinas Arcade y Simuladores de Combate** `(12..19, 04..06)` — minijuego de entrenamiento de Entropía y recompensas de objetos competitivos.
  - **Cabina Privada de Hackeo** `(02..05, 10..12)` — encuentro clandestino con Zeta.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Barista / Tendero del Salón | `pc2089_mercader.png` | `(06, 03)` | Vende bebidas, MTs tácticas y canjea fichas del salón. |
  | Zeta *(encuentro Leudal)* | `pc2089_zeta.png` | `(03, 11)` | Descifra la ubicación del «Archivo 9» en Pico Crio. |
  | Yui Amano *(post-gimnasio)* | `pc2089_lyra.png` | `(15, 11)` | Aparece sin disfraz holográfico tras ser derrotada; regala MT Psíquico/Hada. |
  | Jugadores Arcade ×2 | `pc2089_streamer.png` | `(13, 07)` · `(17, 07)` | Comentan el meta rígido de ORÁCULO y proponen duelos amistosos. |
  | Hacker informante | `pc2089_hacker.png` | `(05, 12)` | Vende pistas sobre Pokémon Descarte en Sierra del Silicio. |
  | Corredor Analógico | `pc2089_corredor.png` | `(18, 12)` | Intercambio interno de Pokémon regional. |
  | Cliente local | `pc2089_ciudadano_a.png` | `(09, 08)` | Habla del frío extremo de Pico Crio. |
  | Quiosco de Ranking | `pc2089_holograma.png` | `(19, 09)` | Muestra récord de DESFASES logrados por el jugador. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(10..11, 15)` | `Map115` Leudal Neón | `(14, 29)` | Sur | Salida interior → exterior |

---

#### `Map118` — Clínica Costera
- **Tamaño:** `20×15` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Clínica SYNAPSE de diseño mediterráneo moderno: ventanales tintados en turquesa hacia el canal, mobiliario minimalista blanco-cian y módulo farmacéutico de nivel medio-alto.
- **Atmósfera / Clima:** `:interior_cyber` — luz blanca-turquesa serena.
- **Edificios y props clave:**
  - **Mostrador Médico Costero** `(08..12, 03..04)` — curación gratuita.
  - **Tienda Costera SYNAPSE** `(03..05, 06..08)` — Ultra Balls, Hiperpociones, Cura Total, Malla Ball y Buceo Ball.
  - **Terminal PC** `(15, 04)` — acceso a cajas.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Enfermera Costera SYNAPSE | `pc2089_medico.png` | `(10, 03)` | Cura al equipo Pokémon. |
  | Streamer herido | `pc2089_streamer.png` | `(14, 10)` | Advierte del frío glacial y los entrenadores Hielo en Ruta 4. |
  | Ciudadana local | `pc2089_ciudadano_b.png` | `(05, 11)` | Recomienda llevar Pokémon Fuego o Acero para subir a Pico Crio. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(09..10, 14)` | `Map115` Leudal Neón | `(42, 29)` | Sur | Salida interior → exterior |

---

### SECTOR 8 — RUTA 4: SIERRA DEL SILICIO

#### `Map119` — Ruta 4 — Sierra del Silicio
- **Tamaño:** `36×46` · **Tileset:** `TS 37` (`PC2089_Routes`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:cryo_snow`
- **Temática visual única:** Puerto de alta montaña pirenaico-ibérico cubierto de nieve donde SYNAPSE instaló **torres repetidoras de fibra óptica y disipadores térmicos** para aprovechar el frío natural. Senderos serpenteantes entre pinos helados, cables gruesos enterrados en la nieve que brillan en celeste (`#7DD3FC`) y puentes colgantes (`TT 15`) sobre barrancos blancos.
- **Atmósfera / Clima:** `:cryo_snow` — nevada alpina continua (`:Snow`) y tinte glacial azul claro.
- **Edificios y props clave:**
  - **Sendero Alpino Serpenteante** `(14..22, 00..45)` — ascenso sur→norte con zonas de nieve profunda y placas de hielo (`TT 11`).
  - **Laderas de Pinos Nevados (`TT 2`)** `(03..12, 08..18)`, `(23..32, 20..30)` y `(04..13, 30..40)` — encuentros Nv. 44–49 (Swinub, Sneasel, Cetoddle, Snorunt, Bronzor NV, Noibat NV).
  - **Torre Repetidora de Silicio (Estación Intermedia)** `(24..31, 10..15)` — punto de resguardo contra la ventisca con calefactor de emergencia.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Ingenieros Criogénicos ×2 | `pc2089_ingeniero.png` | `(17, 29)` · `(26, 16)` | Entrenadores ORÁCULO (Nv. 45–48, Hielo/Acero). |
  | Corredor Analógico de Montaña | `pc2089_corredor.png` | `(10, 22)` | Entrenador (Nv. 46–47); avisa de que arriba existe un refugio sin red. |
  | Explorador del Enclave Raíz | `pc2089_raiz.png` | `(15, 08)` | Da las primeras pistas sobre la Senda Desconectada al oeste de Pico Crio. |
  | Dron Quitanieves / Censal ×2 | `pc2089_dron.png` | `(19, 36)` · `(14, 15)` | Patrullan limpiando sensores y vigilando el paso alpino. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(16..19, 45)` | `Map115` Leudal Neón | `(26..29, 01)` | Sur | Ruta 4 → Leudal Neón |
  | `(16..19, 00)` | `Map120` Pico Crio | `(23..26, 38)` | Norte | Ruta 4 → Pico Crio |

---

### SECTOR 9 — PICO CRIO *(Servidores Glaciares & Criogenia)*

#### `Map120` — Pico Crio
- **Tamaño:** `50×40` · **Tileset:** `TS 33` (`PC2089_Crio`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:cryo_snow`
- **Temática visual única:** Cumbre nevada transformada en el mayor **centro de datos criogénico** de la península. Enormes monolitos de racks de servidores al aire libre envueltos en escarcha y luces LED celestes (`#38BDF8`), depósitos cilindros de nitrógeno líquido y, en la esquina suroeste resguardada del viento, una cálida cabaña de madera y cobre con chimenea encendida: el **Refugio Analógico del Norte**.
- **Atmósfera / Clima:** `:cryo_snow` — nevada alpina (`:Snow`) y tinte glacial azul claro. BGM: `NV_Servidores_Glaciares.opus`.
- **Edificios y props clave:**
  - **Cámara Criogénica (Complejo Norte)** `(18..32, 05..12)` — búnker acristalado de refrigeración y **4º Gimnasio** (Ilse Havel).
  - **Refugio Analógico del Norte** `(08..18, 22..27)` — cabaña robusta aislada de la red con faroles ámbar (curación + suministros).
  - **Bosque de Racks Glaciares** `(34..46, 14..32)` — laberinto exterior de servidores con objetos raros (`:INHIBIDORSENAL`, Piedra Hielo).
  - **Helipuerto / Plaza del Observatorio** `(21..29, 22..28)` — punto `Fly` `(25, 25)`.
  - **Paso Oeste hacia Senda Desconectada** `(00..02, 18..21)` — sendero donde la cobertura de ORÁCULO cae bruscamente a 0 %.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Ilse Havel *(escena exterior)* | `pc2089_crio.png` | `(25, 14)` | Revisa un sensor térmico antes de entrar a la Cámara Criogénica; defiende su filosofía de «conservar sin dolor». |
  | Técnicos de Refrigeración ×2 | `pc2089_ingeniero.png` | `(38, 20)` · `(21, 18)` | Mantienen los racks y comentan anomalías en el «Archivo 9». |
  | Agente SYNAPSE de Custodia | `pc2089_operador.png` | `(03, 19)` | Advierte que al oeste de la valla no hay señal ORÁCULO ni rescate. |
  | Montañero «Limpio» | `pc2089_ciudadano_a.png` | `(29, 32)` | Comenta la caída del tráfico hacia el noroeste. |
  | Drones Térmicos ×2 | `pc2089_dron.png` | `(36, 12)` · `(16, 15)` | Patrulla de perímetro en torno a los racks. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(23..26, 39)` | `Map119` Ruta 4 — Sierra del Silicio | `(16..19, 01)` | Sur | Pico Crio → Ruta 4 |
  | `(00, 18..21)` | `Map123` Ruta 5 — Senda Desconectada | `(42, 14..17)` | Oeste | Pico Crio → Ruta 5 *(tras Insignia 4)* |
  | `(25, 12)` | `Map121` Cámara Criogénica | `(12, 20)` | Norte | Puerta exterior → interior |
  | `(13, 27)` | `Map122` Refugio Analógico del Norte | `(10, 14)` | Norte | Puerta exterior → interior |

---

#### `Map121` — Cámara Criogénica
- **Tamaño:** `24×22` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Cámara frigorífica estéril de vidrio azulado y acero criogénico. Suelo helado deslizante (`TT 11`), tres consolas de termostato que redirigen nitrógeno líquido para congelar topes de frenado, y una hilera lateral de cápsulas de estasis con Pokémon Descarte etiquetados (incluyendo el **Archivo 9**).
- **Atmósfera / Clima:** `:interior_cyber` — tono azul glacial estéril sin nevada.
- **Edificios y props clave:**
  - **Pista de Hielo Deslizante (`TT 11`)** `(04..20, 09..16)` — puzle clásico de deslizamiento con topes activables.
  - **3 Consolas de Termostato (`T1`, `T2`, `T3`)** `(04, 17)`, `(20, 17)` y `(05, 07)` — redirigen el nitrógeno líquido para abrir acceso a Ilse.
  - **Cápsula «Archivo 9»** `(03, 04)` — evento del dilema moral `D5` (liberar/acoger un Pokémon Descarte con `:ANTITELEMETRIA` o dejarlo en estasis).
  - **Tarima Criogénica Norte** `(09..15, 03..06)` — arena de combate de Ilse Havel.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | **Líder Ilse Havel** | `pc2089_crio.png` | `(12, 04)` | **4ª Líder del Circuito** (Hielo/Agua, Nv. 49–52). Otorga Insignia Criogénesis y dilema `D5`. |
  | Investigadores Criogénicos ×2 | `pc2089_analista.png` | `(06, 16)` · `(18, 16)` | Entrenadores de gimnasio (Nv. 47–49). |
  | Terminal Holográfica «Archivo 9» | `pc2089_holograma.png` | `(04, 05)` | Muestra registros médicos de los Pokémon conservados en estasis. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(11..12, 21)` | `Map120` Pico Crio | `(25, 13)` | Sur | Salida interior → exterior |

---

#### `Map122` — Refugio Analógico del Norte
- **Tamaño:** `20×16` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Cabaña de montaña revestida de madera oscura y cobre aislante, con estufa de leña/calefactor analógico en el centro, mantas de lana, mapas de papel colgados en la pared y cero pantallas SYNAPSE.
- **Atmósfera / Clima:** `:interior_cyber` — luz ámbar muy acogedora en contraste absoluto con el exterior nevado.
- **Edificios y props clave:**
  - **Chimenea y Mesa de Caldo Caliente** `(08..12, 04..05)` — curación gratuita del equipo.
  - **Mostrador de Suministros de Alta Montaña** `(03..05, 07..09)` — Ultra Balls, Pociones Máximas, Antihielos, `:BATERIAESTATICA`.
  - **Radio de Onda Corta Analógica** `(15, 04)` — PC local y recepción de transmisiones de Enclave Raíz.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Anfitriona / Sanadora del Refugio | `pc2089_rosario.png` | `(10, 05)` | Cura al equipo con caldo caliente y da ánimo a Ari. |
  | Voluntario Médico | `pc2089_medico.png` | `(15, 06)` | Ex-enfermero de SYNAPSE que desertó para atender Descartes. |
  | Comerciante de Montaña | `pc2089_mercader.png` | `(04, 08)` | Tienda de suministros de montaña y equipo analógico. |
  | Guía del Enclave Raíz | `pc2089_raiz.png` | `(14, 11)` | Explica cómo atravesar la Ruta 5 sin brújula digital. |
  | Corredor Analógico descansando | `pc2089_corredor.png` | `(06, 12)` | Intercambia estrategias contra el tipo Hielo/Agua de Ilse. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(09..10, 15)` | `Map120` Pico Crio | `(13, 28)` | Sur | Salida interior → exterior |

---

### SECTOR 10 — RUTA 5: SENDA DESCONECTADA

#### `Map123` — Ruta 5 — Senda Desconectada
- **Tamaño:** `44×32` · **Tileset:** `TS 37` (`PC2089_Routes`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:bio_sanctuary`
- **Temática visual única:** Bosque húmedo atlántico-gallego donde la densidad mineral y las mallas vegetales bloquean por completo las señales satelitales de SYNAPSE. Senderos de tierra musgosa, arroyos cristalinos (`TT 7`), puentes rústicos de madera (`TT 15`), restos oxidados de drones caídos cubiertos de hiedra y hongos bioluminiscentes verde esmeralda (`#10B981`, `#34D399`).
- **Atmósfera / Clima:** `:bio_sanctuary` — tinte esmeralda nocturno suave, sin lluvia ni drones activos.
- **Edificios y props clave:**
  - **Sendero del Bosque Húmedo** `(00..43, 14..17)` — camino principal sinuoso este→oeste.
  - **Claros Bioluminiscentes (`TT 2` hierba salvaje)** `(08..18, 04..11)`, `(24..36, 05..11)` y `(12..30, 21..28)` — encuentros Nv. 51–56 (Zorua/Zoroark, Scyther, Phantump, Shiinotic, Ferroseed, Noibat NV).
  - **Cementerio de Drones Caídos** `(28..33, 22..26)` — narrativa ambiental; contiene un `:CHIPRUIDO` y notas de Ruido Blanco.
  - **Puentes de Madera sobre Arroyo (`TT 15`)** `(18..21, 14..17)` y `(18..21, 23..25)`.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Guardianes del Bosque ×2 | `pc2089_raiz.png` | `(32, 15)` · `(12, 16)` | Entrenadores analógicos (Planta/Bicho/Siniestro, Nv. 52–54); ponen a prueba a los forasteros. |
  | Hacker de Ruido Blanco | `pc2089_hacker.png` | `(29, 23)` | Recolecta piezas de drones estrellados; ofrece combate de prueba (Nv. 53). |
  | Corredor Analógico Peregrino | `pc2089_corredor.png` | `(20, 09)` | Comparte un objeto curativo y habla del Consejo Analógico. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(43, 14..17)` | `Map120` Pico Crio | `(01, 18..21)` | Este | Ruta 5 → Pico Crio |
  | `(00, 14..17)` | `Map124` Enclave Raíz | `(46, 17..20)` | Oeste | Ruta 5 → Enclave Raíz |

---

### SECTOR 11 — ENCLAVE RAÍZ *(Bio-Domo Bioluminiscente Sin Red)*

#### `Map124` — Enclave Raíz
- **Tamaño:** `48×38` · **Tileset:** `TS 34` (`PC2089_Raiz`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:bio_sanctuary`
- **Temática visual única:** Santuario ecológico y comunidad analógica protegida bajo una colosal **cúpula geodésica orgánica** cubierta de enredaderas luminiscentes (`#10B981`, `#34D399`). Casas integradas en troncos y piedra, estanques reflectantes (`TT 7`), huertos comunitarios, cero cámaras y cero drones: el polo opuesto absoluto de Neo-Mesagosa.
- **Atmósfera / Clima:** `:bio_sanctuary` — luz esmeralda nocturna suave, serena y sin lluvia.
- **Edificios y props clave:**
  - **Invernadero del Consejo Analógico** `(18..30, 06..13)` — cúpula central de cristal y madera donde se reúne el Consejo y Camila Reyes-Ortega.
  - **Estanque del Árbol Madre** `(20..28, 21..26)` — punto `Fly` `(24, 27)` y fuente natural de curación Pokémon al aire libre.
  - **Huertos y Jardines Salvajes (`TT 2`)** `(05..14, 10..20)` — reserva de Pokémon Descarte recuperados en libertad.
  - **Entrada al Pasaje Subterráneo Analógico (Sureste)** `(36..40, 32..35)` — túnel oculto bajo la sierra que el Consejo abre en Acto III para acceder directamente a `Map126` Acceso al Cráter Cero sin pasar por el control de SYNAPSE.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | Camila Reyes-Ortega *(exterior)* | `pc2089_raiz.png` | `(24, 15)` | Recibe a Ari y reflexiona sobre el consentimiento de los Pokémon frente a la optimización genética. |
  | Zeta *(Acto III)* | `pc2089_zeta.png` | `(37, 33)` | Custodia la entrada del Túnel Analógico SE hacia el Cráter Cero. |
  | Guardianes / Botánicos ×4 | `pc2089_raiz.png` | `(15, 22)` · `(33, 22)` · `(11, 29)` · `(28, 17)` | Vida comunitaria, cuidado de Descartes y curación junto al Estanque del Árbol Madre. |
  | Hacker Refugiado de Ruido | `pc2089_hacker.png` | `(09, 16)` | Coordina la interferencia global para el asalto final al Núcleo. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(47, 17..20)` | `Map123` Ruta 5 — Senda Desconectada | `(01, 14..17)` | Este | Enclave → Ruta 5 |
  | `(24, 13)` | `Map125` Invernadero del Consejo Analógico | `(12, 16)` | Norte | Puerta exterior → interior |
  | `(38, 34)` | `Map126` Acceso al Cráter Cero | `(02, 18)` | Este | Túnel Subterráneo Analógico *(se abre tras superar `Map125`)* |

---

#### `Map125` — Invernadero del Consejo Analógico
- **Tamaño:** `24×18` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** Invernadero abovedado lleno de helechos fosforescentes, bancales de madera, una mesa semicircular de piedra para el Consejo Analógico y un laboratorio botánico ético al fondo donde Camila Reyes-Ortega entrena junto a su `Ferrothorn`.
- **Atmósfera / Clima:** `:interior_cyber` — luz interior verde-ámbar muy equilibrada.
- **Edificios y props clave:**
  - **Bancales Bioluminiscentes y Pista Natural** `(07..17, 05..11)` — arena de prueba del Consejo Analógico.
  - **Mesa del Consejo** `(09..15, 03..04)` — escena clave del Acto III donde Sora, Camila y el Consejo entregan la **Llave del Túnel Analógico** y la **Clave Cénit** para entrar al Cráter Cero.
  - **Almacén de Hierbas y Suministros** `(02..05, 11..14)` — hierbas curativas y tutor de movimientos de cobertura.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | **Camila Reyes-Ortega** | `pc2089_raiz.png` | `(12, 05)` | **5º Hito / Prueba del Consejo** (Bicho/Planta, Nv. 55–58). Al vencerla, otorga la Insignia Genoma y abre el paso hacia el Cráter Cero. |
  | Sora Kuroda *(Consejo Acto III)* | `pc2089_sora.png` | `(09, 04)` | Participa en el consejo final y confiesa su papel en ORÁCULO v1 y el accidente de Ciudad Brasa. |
  | Consejeros Botánicos ×2 | `pc2089_raiz.png` | `(05, 09)` · `(19, 09)` | Entrenadores de prueba previos (Nv. 54–55) y tutores de apoyo. |
  | Representante de la Liga Analógica | `pc2089_corredor.png` | `(15, 04)` | Sella el pacto entre la Liga Analógica y el Enclave antes de marchar al Cráter. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(11..12, 17)` | `Map124` Enclave Raíz | `(24, 14)` | Sur | Salida interior → exterior |

---

### SECTOR 12 — CRÁTER CERO & ESTADIO CERO *(Abismo Cuántico & El Núcleo de ORÁCULO)*

#### `Map126` — Acceso al Cráter Cero
- **Tamaño:** `44×36` · **Tileset:** `TS 35` (`PC2089_Crater`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:crater_quantum`
- **Temática visual única:** El borde escarpado de la gran fosa central de Paldea 2089. Basalto negro fracturado con vetas de fibra óptica cian y cristales cuánticos violetas (`#6366F1`, `#00E5FF`, `#EC4899`). Al sur se alza la fortaleza-compuerta de SYNAPSE desde Neo-Mesagosa; al oeste desemboca la gruta oculta del Enclave Raíz; y al norte, sobre un precipicio eléctrico, espera el **Ascensor Abisal** hacia el Núcleo de ORÁCULO.
- **Atmósfera / Clima:** `:crater_quantum` — tormenta de datos (`:Storm`) y tinte abisal cuántico oscuro con relámpagos fríos.
- **Edificios y props clave:**
  - **Compuerta Oficial SYNAPSE (Sur)** `(18..25, 32..35)` — barrera láser y punto de control desde Neo-Mesagosa.
  - **Boca del Túnel Analógico (Oeste)** `(01..03, 16..20)` — salida secreta desde Enclave Raíz.
  - **Campamento de Operaciones / Punto de Curación Final** `(14..18, 22..25)` — terminal de emergencia + PC antes del tramo final.
  - **Puente Cuántico Norte (`TT 15`)** `(19..24, 08..16)` — escenario del enfrentamiento decisivo con el Auditor Valen y la decisión **`D9` con Kael Vance**.
  - **Ascensor Abisal del Cráter** `(20..23, 02..05)` — plataforma de descenso hacia `Map127`.
  - **Grietas de Cristales (`TT 2` encuentros salvajes)** `(06..14, 08..14)` y `(30..39, 10..24)` — encuentros Nv. 57–61 (Magneton, Porygon, Bronzong NV, Noivern NV, Iron Valiant silueta/eco raro en endgame).
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | **Kael Vance** *(Decisión D9)* | `pc2089_kael.png` | `(21, 13)` | Clímax del arco de Kael: puede sumarse como aliado (`D9`), enfrentarse en duelo final o desconectar su implante v4. |
  | **Auditor Valen** | `pc2089_analista.png` | `(22, 07)` | Filtro de élite de seguridad SYNAPSE (`AUDITOR_CIRCUITO,Valen`, Nv. 56–58). |
  | Sora Kuroda & Zeta *(aliadas)* | `pc2089_sora.png` · `pc2089_zeta.png` | `(16, 23)` · `(17, 23)` | Mantienen abierta la brecha de interferencia y ofrecen curación táctica. |
  | Nadia Voss *(si aliada `D3`)* | `pc2089_nadia.png` | `(15, 25)` | Proporciona claves de bypass de seguridad. |
  | Elena Moreau *(holograma aviso)* | `pc2089_elena.png` | `(21, 05)` | Breve transmisión invitando a Ari a bajar al Núcleo para ver la verdad del Combate 000. |
  | Investigador de Campo | `pc2089_analista.png` | `(31, 26)` | Explica la energía cuántica que alimenta a ORÁCULO bajo el cráter. |
  | Drones Centinela ×2 | `pc2089_dron.png` | `(12, 18)` · `(32, 18)` | Patrulla de alerta roja en el perímetro. |
  | Terminal Holográfica de Acceso | `pc2089_holograma.png` | `(24, 06)` | Registra la entrada al Núcleo. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(20..23, 35)` | `Map105` Neo-Mesagosa | `(30..33, 01)` | Sur | Salida Cráter → Neo-Mesagosa |
  | `(01, 18)` | `Map124` Enclave Raíz | `(38, 35)` | Sur | Túnel Analógico Oeste → Enclave Raíz |
  | `(21..22, 04)` | `Map127` Cráter Cero — Núcleo de ORÁCULO | `(26..27, 45)` | Norte | Ascensor Abisal hacia el Núcleo |

---

#### `Map127` — Cráter Cero — Núcleo de ORÁCULO
- **Tamaño:** `54×48` · **Tileset:** `TS 35` (`PC2089_Crater`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:crater_quantum`
- **Temática visual única:** El corazón abisal de Paldea 2089, directamente debajo del coliseo de Estadio Cero. Islas de basalto suspendidas sobre un mar de fibra óptica y datos cuánticos, conectadas por **puentes de luz sólida (`TT 15`)**, rodeando tres colosales **Nodos Axioma** y el monolito central de servidores de ORÁCULO donde el mundo real y la predicción convergen.
- **Atmósfera / Clima:** `:crater_quantum` — tormenta de datos (`:Storm`), relámpagos cian-violeta y oscuridad cuántica.
- **Edificios y props clave:**
  - **Plataforma de Llegada del Ascensor (Sur)** `(23..30, 42..46)` — punto seguro con terminal de curación de emergencia y PC.
  - **Los 3 Nodos Axioma (Puzle Final):**
    - *Nodo Axioma I (Oeste — Seguridad)* `(09, 26)` — consola que reproduce un fragmento del Combate 000.
    - *Nodo Axioma II (Este — Eficiencia)* `(44, 26)` — consola que muestra el Registro Sombra de Descartes.
    - *Nodo Axioma III (Centro — Voluntad)* `(26, 20)` — consola que desactiva el escudo del Elevador al Coliseo.
  - **Cámara del Núcleo y Trono de Elena Moreau** `(21..32, 09..15)` — plataforma octogonal rodeada de servidores colosales donde se confronta a Elena Moreau (`DIRECTOR_SYNAPSE,Elena`, Nv. 60–64) y se toma la decisión **`D10`**.
  - **Elevador al Coliseo (Norte)** `(25..28, 03..05)` — asciende directamente a la cancha de `Map128` Estadio Cero.
  - **Islas de Datos Salvajes (`TT 2`)** `(05..15, 32..39)` y `(38..48, 32..39)` — encuentros endgame Nv. 59–63.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | **Elena Moreau** *(Jefa SYNAPSE)* | `pc2089_elena.png` | `(26, 11)` | Combate jefe completo de 6 Pokémon (`DIRECTOR_SYNAPSE,Elena`, Nv. 60–64) + confrontación narrativa (`D10`). |
  | Sora Kuroda *(cinemática)* | `pc2089_sora.png` | `(24, 14)` | Escena de reconciliación o ruptura con Elena frente al recuerdo de Lía. |
  | Julian Aster *(cápsula enlace)* | `pc2089_julian.png` | `(27, 07)` | Aparece enlazado en la cámara acristalada previa al elevador; susurra: *«Derrótame arriba. Es la única jugada que ORÁCULO no puede evitar.»* |
  | Auditores de Élite ×2 | `pc2089_analista.png` | `(11, 27)` · `(42, 27)` | Custodian los Nodos Axioma I y II (Nv. 58–60). |
  | Dr. Aurelio Quint | `pc2089_analista.png` | `(29, 43)` | Cura al equipo en el punto de llegada y explica cómo desactivar los 3 Nodos. |
  | Ecos Holográficos de ORÁCULO ×3 | `pc2089_holograma.png` | `(09, 25)` · `(44, 25)` · `(26, 19)` | Narran probabilidades en tiempo real mientras Ari rompe el modelo. |
  | Drones de Defensa Axioma ×2 | `pc2089_dron.png` | `(18, 22)` · `(35, 22)` | Patrulla de seguridad sobre los puentes cuánticos. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(26..27, 46)` | `Map126` Acceso al Cráter Cero | `(21..22, 05)` | Sur | Ascensor de regreso al borde del Cráter |
  | `(26..27, 04)` | `Map128` Estadio Cero | `(13..14, 24)` | Norte | Elevador al Coliseo *(requiere 3 Nodos Axioma + vencer a Elena)* |

---

#### `Map128` — Estadio Cero
- **Tamaño:** `28×26` · **Tileset:** `TS 36` (`PC2089_Interiors`) · **Bioma (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber`
- **Temática visual única:** El coliseo supremo de Paldea 2089 (antiguo Estadio Municipal restaurado en cristal blanco, acero negro y luz cian/dorada), suspendido sobre el Cráter Cero. Gradas colosales para 80 000 personas inicialmente pobladas por audiencias sintéticas que, durante el combate final contra **Julian Aster**, comienzan a llenarse de transmisiones reales de toda Paldea (Cabo Remache, Fundición Cinder, Leudal Neón, Pico Crio y Enclave Raíz) cuando se rompe la *Fase Axioma*.
- **Atmósfera / Clima:** `:interior_cyber` — interior majestuoso limpio de clima exterior, con focos dramáticos sobre la cancha central.
- **Edificios y props clave:**
  - **Cancha Central de Campeonato** `(08..20, 06..16)` — terreno de cristal y líneas cian-doradas donde se disputa la final.
  - **Gradas Panorámicas Norte, Este y Oeste** `(01..05, 03..22)` y `(23..27, 03..22)` — proyectores de audiencia sintética que mutan a público real.
  - **Consola del Epílogo / Decisión Final (`D11`/`D12`)** `(14, 04)` — permite elegir el destino de ORÁCULO tras la victoria (*Apagón*, *Reforma*, *Libre Albedrío*, *Contrato* o *Cicatriz*).
  - **Elevador de Acceso Sur** `(13..14, 25)` — regreso al Núcleo.
- **NPCs, drones y vida urbana:**
  | Entidad / NPC | Sprite (`Graphics/Characters/`) | Posición `(X, Y)` | Comportamiento / Rol |
  | :--- | :--- | :---: | :--- |
  | **Campeón Julian Aster** | `pc2089_julian.png` | `(14, 08)` | **Jefe Final / Campeón Algorítmico** (Nv. 64–68; *Fase Axioma* 98 % Confianza → *Fase Humana* tras 3 DESFASES). |
  | Elena Moreau *(epílogo)* | `pc2089_elena.png` | `(10, 05)` | Presente en la decisión final sobre el futuro de ORÁCULO. |
  | Kael Vance *(epílogo, si aliado)* | `pc2089_kael.png` | `(18, 05)` | Acompaña a Ari tras la victoria y cierra su arco personal. |
  | Árbitro Oficial de Campeonato | `pc2089_operador.png` | `(07, 11)` | Declara el combate final fuera de pronóstico oficial. |
  | Espectadores Reales / Prensa ×2 | `pc2089_ciudadano_a.png` · `pc2089_ciudadano_b.png` | `(03, 14)` · `(25, 14)` | Reaccionan en vivo a la primera derrota de Julian en 21 años. |
  | Proyecciones de Público Sintético ×2 | `pc2089_holograma.png` | `(03, 08)` · `(25, 08)` | Parpadean y se apagan al entrar en *Fase Humana*. |
- **Conexiones, puertas y transiciones:**
  | Origen `(X, Y)` | Destino | Coordenada Destino `(X, Y)` | Dirección | Tipo / Condición |
  | :---: | :--- | :---: | :---: | :--- |
  | `(13..14, 25)` | `Map127` Cráter Cero — Núcleo de ORÁCULO | `(26..27, 05)` | Sur | Elevador de descenso al Núcleo *(habilitado antes y después de la final)* |

---

## 6. Matriz Global de Conexiones Recíprocas y Puntos de Vuelo (`Fly`)

### 6.1 Verificación de Bordes Exteriores (Pueblo ↔ Ruta ↔ Cráter)

| Enlace | Mapa A + Coordenadas | ↔ | Mapa B + Coordenadas | Orientación | Candado de Progresión |
| :--- | :--- | :-: | :--- | :---: | :--- |
| **E1** | `Map100` Cabo Remache `(22..25, 00)` | ↔ | `Map104` Ruta 1 `(16..19, 45)` | N ↔ S | Inicial recibido en `Map102` |
| **E2** | `Map104` Ruta 1 `(16..19, 00)` | ↔ | `Map105` Neo-Mesagosa `(30..33, 53)` | N ↔ S | Libre |
| **E3** | `Map105` Neo-Mesagosa `(00, 24..27)` | ↔ | `Map110` Ruta 2 `(47, 13..16)` | O ↔ E | Insignia 1 (Nadia Voss) |
| **E4** | `Map110` Ruta 2 `(00, 13..16)` | ↔ | `Map111` Fundición Cinder `(51, 20..23)` | O ↔ E | Libre |
| **E5** | `Map105` Neo-Mesagosa `(63, 24..27)` | ↔ | `Map114` Ruta 3 `(00, 13..16)` | E ↔ O | Insignia 2 (Mateo Cinder) |
| **E6** | `Map114` Ruta 3 `(47, 13..16)` | ↔ | `Map115` Leudal Neón `(00, 22..25)` | E ↔ O | Libre |
| **E7** | `Map115` Leudal Neón `(26..29, 00)` | ↔ | `Map119` Ruta 4 `(16..19, 45)` | N ↔ S | Insignia 3 (Yui Amano) |
| **E8** | `Map119` Ruta 4 `(16..19, 00)` | ↔ | `Map120` Pico Crio `(23..26, 39)` | N ↔ S | Libre |
| **E9** | `Map120` Pico Crio `(00, 18..21)` | ↔ | `Map123` Ruta 5 `(43, 14..17)` | O ↔ E | Insignia 4 (Ilse Havel) |
| **E10** | `Map123` Ruta 5 `(00, 14..17)` | ↔ | `Map124` Enclave Raíz `(47, 17..20)` | O ↔ E | Libre |
| **E11** | `Map105` Neo-Mesagosa `(30..33, 00)` | ↔ | `Map126` Acceso al Cráter Cero `(20..23, 35)` | N ↔ S | Acto III (Clave Cénit / 5 Hitos) |
| **E12** | `Map124` Enclave Raíz `(38, 34)` | ↔ | `Map126` Acceso al Cráter Cero `(01, 18)` | SE ↔ O | Túnel Analógico tras `Map125` |
| **E13** | `Map126` Acceso al Cráter Cero `(21..22, 04)` | ↔ | `Map127` Cráter Cero — Núcleo `(26..27, 46)` | N ↔ S | Superar Valen y escena Kael `D9` |
| **E14** | `Map127` Cráter Cero — Núcleo `(26..27, 04)` | ↔ | `Map128` Estadio Cero `(13..14, 25)` | N ↔ S | 3 Nodos Axioma + vencer a Elena |
| **E15** | `Map103` Terminal Portuaria `(11, 03)` | ↔ | `Map115` Leudal Neón `(27, 41)` | Ferry | Opcional (Pase Costero) |

### 6.2 Resumen de Puertas Exteriores ↔ Interiores (16 Interiores)

| Exterior | Puerta Exterior `(X, Y)` | ↔ | Interior | Salida Interior `(X, Y)` |
| :--- | :---: | :-: | :--- | :---: |
| `Map100` Cabo Remache | `(11, 24)` | ↔ | `Map101` Casa de Ari | `(08..09, 13)` |
| `Map100` Cabo Remache | `(27, 21)` | ↔ | `Map102` Taller Analógico de Sora | `(09..10, 15)` |
| `Map100` Cabo Remache | `(36, 31)` | ↔ | `Map103` Terminal Portuaria | `(10..11, 15)` |
| `Map105` Neo-Mesagosa | `(18, 36)` | ↔ | `Map106` Clínica SYNAPSE | `(09..10, 14)` |
| `Map105` Neo-Mesagosa | `(32, 14)` | ↔ | `Map107` Torre SYNAPSE — Vestíbulo | `(12..13, 19)` |
| `Map105` Neo-Mesagosa | `(48, 30)` | ↔ | `Map108` Estadio Oficial de Neo-Mesagosa | `(11..12, 23)` |
| `Map105` Neo-Mesagosa | `(10, 44)` *(y atajo `06, 30`)* | ↔ | `Map109` Mercado Negro Subterráneo | `(12..13, 17)` *(y `24, 09`)* |
| `Map111` Fundición Cinder | `(24, 14)` | ↔ | `Map112` Estadio de la Forja | `(11..12, 21)` |
| `Map111` Fundición Cinder | `(38, 28)` | ↔ | `Map113` Clínica Industrial | `(09..10, 14)` |
| `Map115` Leudal Neón | `(28, 14)` | ↔ | `Map116` Estudio Holográfico | `(11..12, 21)` |
| `Map115` Leudal Neón | `(14, 28)` | ↔ | `Map117` Cyber-Café & Salón Recreativo | `(10..11, 15)` |
| `Map115` Leudal Neón | `(42, 28)` | ↔ | `Map118` Clínica Costera | `(09..10, 14)` |
| `Map120` Pico Crio | `(25, 12)` | ↔ | `Map121` Cámara Criogénica | `(11..12, 21)` |
| `Map120` Pico Crio | `(13, 27)` | ↔ | `Map122` Refugio Analógico del Norte | `(09..10, 15)` |
| `Map124` Enclave Raíz | `(24, 13)` | ↔ | `Map125` Invernadero del Consejo Analógico | `(11..12, 17)` |
| `Map127` Cráter Cero — Núcleo | `(26..27, 04)` | ↔ | `Map128` Estadio Cero | `(13..14, 25)` |

### 6.3 Puntos de Vuelo (`Fly` / `HealingSpot`) para `PBS/map_metadata_protocolo_cero.txt`

| Map ID | Nombre | `HealingSpot` / Punto `Fly` `(MapID, X, Y)` | Coordenada sugerida en `Town Map` `(30×20)` |
| :---: | :--- | :---: | :---: |
| `Map100` | Cabo Remache | `100, 17, 26` | `(11, 18)` |
| `Map105` | Neo-Mesagosa | `105, 32, 34` | `(14, 12)` |
| `Map111` | Fundición Cinder | `111, 26, 26` | `(04, 12)` |
| `Map115` | Leudal Neón | `115, 28, 25` | `(25, 12)` |
| `Map120` | Pico Crio | `120, 25, 25` | `(23, 02)` |
| `Map124` | Enclave Raíz | `124, 24, 27` | `(08, 02)` |
| `Map126` | Acceso al Cráter Cero | `126, 16, 24` | `(14, 08)` |

---

*Fin de `PALDEA_2089_MASTER_ATLAS.md` — Documento maestro verificado para generación de tilesets (`TS 30`–`TS 37`), sprites (`pc2089_*.png`), mapas `.rxdata` (`Map100`–`Map128`) y atmósfera (`011_CyberpunkAtmosphere.rb`).*
