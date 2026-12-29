# Atlas Regional de Neo-Vértex (2089) — Actos I, II y III

> **Proyecto:** *Pokémon: Protocolo Cero* (sobre **La Base de Sky v1.3.2** / Pokémon Essentials v21.1 + **Maker Studio**)  
> **Documentos hermanos:** [`WORLD_LORE.md`](../design/WORLD_LORE.md) · [`GDD.md`](../design/GDD.md) · [`CHARACTERS_AND_FACTIONS.md`](../design/CHARACTERS_AND_FACTIONS.md) · [`BALANCE_AND_PROGRESSION.md`](../design/BALANCE_AND_PROGRESSION.md) · [`MAP_BLUEPRINTS_ACT1.md`](MAP_BLUEPRINTS_ACT1.md) · [`ERIC_LOSTIE_DESIGN_AUDIT.md`](../benchmarks/ERIC_LOSTIE_DESIGN_AUDIT.md)  
> **Asset oficial de mapa regional:** `LA BASE DE SKY/Graphics/UI/Town Map/mapNeoVertex.png` (`480 × 320 px` · Rejilla **`30 × 20`** de `16 × 16 px` por celda · **Región `[2]`**)

---

## 1. Arquitectura Vertical de Neo-Vértex y Progresión por Actos

Neo-Vértex es una metrópoli costera y vertical dividida en **tres estratos físicos, sociales y visuales**. La progresión de campaña asciende literalmente desde la lluvia ácida del Subsuelo hasta la azotea acristalada de Estadio Cero y las profundidades de su Núcleo:

| Estrato / Capa | Paleta y Clima (`mapNeoVertex.png`) | Mapas (`Map ID`) | Acto | Líderes / Jefes | Candado de Acceso | Rango de Nivel |
| :--- | :--- | :---: | :---: | :--- | :--- | :---: |
| **Subsuelo y Distrito Bajo** | Ámbar industrial, lluvia ácida, neón roto, vapor | **`[080]`–`[083]`**, **`[086]`–`[089]`** | **I → II** | Kael v0, Bruno, Sora v1, **Mateo Cinder (L2)**, **Ilse Havel (L3)** | Inicio → `SW 212` (Línea 0) → `SW 227` (Fin Acto I) | **5 – 40** |
| **Distrito Medio** | Cian eléctrico, cristal, asfalto limpio, hologramas | **`[084]`–`[085]`**, **`[090]`–`[092]`** | **I → II → III** | Kael v1, **Nadia Voss (L1)**, **Dante Okoro (L4)**, **Yui Amano (L5)**, **Viktor Strand (L6)** | `LICENCIAPROVISIONAL` (`SW 220`) → `Pase de Circuito` (`SW 224`) | **12 – 51** |
| **Capa Alta y El Núcleo** | Blanco quirúrgico, vidrio cian, cúpulas verdes, espejo | **`[093]`–`[098]`** | **II (mid) → III** | **Camila Reyes-Ortega (L7)**, **Idris Kane (L8)**, **Valen**, **Elena Moreau**, **Julian Aster** | `Pase de Torre` (Acto II→III) → `Clave Cénit` (Insignias 1–8) | **51 – 68** |

```mermaid
flowchart LR
  subgraph S["SUBSUELO / DISTRITO BAJO (Ámbar)"]
    M80["[080] Barrio Remache<br/>[081] Taller de Sora"] --> M82["[082] Callejón del Silicio"]
    M82 --> M86["[086] Línea 0"]
    M82 --> M83["[083] Arena El Relé<br/>(Copa Cortocircuito)"]
    M86 --> M87["[087] Canales Refrigeración"]
    M83 -->|Licencia Provisional| M84
    M87 --> M88["[088] Fundición Cinder<br/>L2 Mateo (Acto II)"]
    M88 --> M89["[089] Servidores Glaciares<br/>L3 Ilse (Acto II)"]
  end

  subgraph M["DISTRITO MEDIO (Cian)"]
    M84["[084] Plaza SYNAPSE"] --> M85["[085] Estadio Nodo-7<br/>L1 Nadia (Fin Acto I)"]
    M85 -->|Contacto Elena| M88
    M89 -->|Ascensor Central| M90["[090] Tribunal Circuito<br/>L4 Dante (Acto II)"]
    M90 --> M91["[091] Teatro Holográfico<br/>L5 Yui (Acto II)"]
    M91 -->|Semifinal Acto II| M97
    M91 -->|Pase de Torre| M92["[092] Mercado Gris<br/>L6 Viktor (Acto III)"]
  end

  subgraph A["CAPA ALTA Y NÚCLEO (Torre / Espejo)"]
    M92 --> M93["[093] Invernadero Génesis<br/>L7 Camila (Acto III)"]
    M93 --> M94["[094] Torre Cénit<br/>L8 Idris (Acto III)"]
    M94 -->|Clave Cénit| M95["[095] Labs. Synapse<br/>Torre Zafiro"]
    M95 --> M96["[096] Sala del Espejo"]
    M96 --> M97["[097] Estadio Cero<br/>(Semifinal / Coliseo)"]
    M97 -->|Bajo la cancha| M98["[098] El Núcleo<br/>Elena & Julian Aster"]
  end
```

---

## 2. Mapa ASCII General — Rejilla `30 × 20` (`Town Map`, Región `[2]`)

El archivo `LA BASE DE SKY/Graphics/UI/Town Map/mapNeoVertex.png` mide exactamente **`480 × 320` píxeles**, lo que corresponde a una rejilla estándar de Pokémon Essentials de **`30` columnas (`X: 0..29`) × `20` filas (`Y: 0..19`)** a razón de `16 × 16 px` por celda.

La lectura visual de `mapNeoVertex.png` sigue la diagonal ascendente de poder de Neo-Vértex:
- **Suroeste (`X: 02..11, Y: 06..17`) — Distritos Ámbar (Subsuelo y Distrito Bajo):** vías férreas, muelles, fundiciones y bloques industriales cálidos.
- **Centro (`X: 11..19, Y: 07..14`) — Isla Central Cian (Distrito Medio):** retícula ordenada de oficinas, tribunal, teatro y bolsa de datos.
- **Noreste (`X: 18..27, Y: 01..09`) — Península Alta (Capa Alta):** cúpulas verdes del Invernadero (`X:18..19, Y:04..05`), rascacielos de Torre Cénit y Torre Zafiro (`X:21..24, Y:02..04`), y el coliseo circular de Estadio Cero (`X:25..26, Y:06..07`).

```text
X:  0 0 0 0 0 0 0 0 0 0 1 1 1 1 1 1 1 1 1 1 2 2 2 2 2 2 2 2 2 2
    0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9
Y  +------------------------------------------------------------+
00 | . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .|
01 | . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .|
02 | . . . . . . . . . . . . . . . . . . . . .94========95 . . .|  <- [094] Torre Cénit (21,2)
03 | . . . . . . . . . . . . . . . . . . . . . . . . . .|| . . .|     [095-096] Labs. Synapse (24,2)
04 | . . . . . . . . . . . . . . . . . . .93--[CÚPULAS]-++ . . .|  <- [093] Invernadero Génesis (19,4)
05 | . . . . . . . . . . . . . . . . . . .|| . . . . . .|| . . .|
06 | . . . . . . . . .89 . . . . . . . . .|| . . . . . .|| . . .|  <- [089] Servidores Glaciares (9,6)
07 | . . . . . . . . .|| . . . . . . . . .|| . . . . . .97====98|  <- [097] Estadio Cero (25,7) / [098] Núcleo (26,7)
08 | . . . . . . . . .|| . . . .90 . . . .|| . . [BAHÍA] . . . .|  <- [090] Tribunal del Circuito (14,8)
09 | . . . . . . . . .++--------++ . . . .|| . . . . . . . . . .|
10 | . . . .88 . . . . . . . .84==85 . . .|| . . . . . . . . . .|  <- [088] Fundición Cinder (4,10) / [084-085] SYNAPSE & Nodo-7 (12-13,10)
11 | . . . .|| . . . . . . . .|| . . . . .91 . . . . . . . . . .|  <- [091] Teatro Holográfico (16,11)
12 | . . . .|| . . . . . . . .|| . . . . .|| . . . . . . . . . .|
13 | . . . .++--80/81 . . . . ++----------++--92 . . . . . . . .|  <- [080/081] Remache/Sora (5,13) / [092] Mercado Gris (18,13)
14 | . . . . . .|| .82 . . . . . . . . . . . . . . . . . . . . .|  <- [082] Callejón del Silicio (6,14)
15 | . . . . . .|| .|| .86----87 . . . . . . . . . . . . . . . .|  <- [086] Línea 0 (8,15) / [087] Canales (10,15)
16 | . . . . . .83--++ . . . . . . . . . . . . . . . . . . . . .|  <- [083] Arena «El Relé» (5,16)
17 | . . . . . .[MUELLE INDUSTRIAL] . . . . . . . . . . . . . . |
18 | . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .|
19 | . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .|
   +------------------------------------------------------------+
```

> **Leyenda de enlaces:** `==` puente/monorraíl principal · `--` túnel o calle · `||` ascensor/arteria norte-sur · `++` nodo de conexión.

### Tabla Maestra de Coordenadas en `PBS/town_map_protocolo_cero.txt` (Región `[2]`)

| `(X, Y)` | Nombre visible (`Town Map`) | Punto de Interés / Líder | Map ID asociado | Acto |
| :---: | :--- | :--- | :---: | :---: |
| **`5, 13`** | Barrio Remache | Taller de Sora · Clínica de Rosario | `[080]`, `[081]` | I |
| **`6, 14`** | Callejón del Silicio | Mercado Negro de Hardware · Primer choque Kael | `[082]` | I |
| **`5, 16`** | Arena «El Relé» | Copa Cortocircuito · Don Rufino | `[083]` | I |
| **`8, 15`** | Línea 0 | Túneles abandonados · Vía Muerta | `[086]` | I |
| **`10, 15`** | Canales de Refrigeración | Drenajes bajo Nodo-7 | `[087]` | I |
| **`12, 10`** | Plaza Financiera SYNAPSE | Estación Monorraíl · Clínica SYNAPSE | `[084]` | I |
| **`13, 10`** | Estadio Nodo-7 | **Líder 1: Nadia Voss** *(Eléctrico/Acero)* | `[085]` | I |
| **`4, 10`** | Fundición Cinder | **Líder 2: Mateo Cinder** *(Fuego/Tierra)* | `[088]` | II |
| **`9, 6`** | Servidores Glaciares | **Líder 3: Ilse Havel** *(Hielo/Agua)* | `[089]` | II |
| **`14, 8`** | Tribunal del Circuito | **Líder 4: Dante Okoro** *(Normal/Lucha)* | `[090]` | II |
| **`16, 11`** | Teatro Holográfico | **Líder 5: Yui Amano** *(Psíquico/Hada)* | `[091]` | II |
| **`18, 13`** | Mercado Gris | **Líder 6: Viktor Strand** *(Veneno/Siniestro)* | `[092]` | III |
| **`19, 4`** | Invernadero Génesis | **Líder 7: Camila Reyes-Ortega** *(Bicho/Planta)* | `[093]` | III |
| **`21, 2`** | Torre Cénit | **Líder 8: Idris Kane** *(Dragón/Volador)* | `[094]` | III |
| **`24, 2`** | Laboratorios Synapse | Torre Zafiro · Sala del Espejo | `[095]`, `[096]` | II / III |
| **`25, 7`** | Estadio Cero | Coliseo Principal · Semifinal Kael | `[097]` | II / III |
| **`26, 7`** | El Núcleo (Estadio Cero) | **Elena Moreau** · **Campeón Julian Aster** | `[098]` | III |

*(Nota sobre `MapPosition` en `PBS/map_metadata_protocolo_cero.txt`: todas las entradas de Neo-Vértex deben apuntar a la región **`2`**, p. ej. `MapPosition = 2,5,13` para `[080]` Barrio Remache, de modo que el cursor del Town Map y `Fly` usen `mapNeoVertex.png`.)*

---

## 3. Contrato Técnico de Transición (Acto I → II → III)

### 3.1 Qué hereda el Acto II al cerrar el Acto I (`[080]`–`[087]`)
El detalle de los mapas `[080]`–`[087]` vive en [`MAP_BLUEPRINTS_ACT1.md`](MAP_BLUEPRINTS_ACT1.md). El Acto II arranca cuando:
1. **`SW 224` (`SW_INSIGNIA_NODO`) == ON** (`$player.badges[0] == true`, tras derrotar a Nadia Voss en `[085]`).
2. **`SW 226` (`SW_ELENA_CONTACTO`) == ON** y **`SW 227` (`SW_ACTO1_COMPLETO`) == ON** (`VAR 201 = 2`, `VAR 202 = 120`).
3. **Decisión `D3` (`SW 225` `SW_NADIA_DATOS`)** determina si Nadia sigue dentro de SYNAPSE como informante silenciosa (`OFF`) o fue despedida y colabora desde la clandestinidad/Comisión (`ON`).
4. **Combate puente recomendado (Acto I → II):** al regresar desde `[085]` hacia `[084]`/`[080]`, una redada de Auditores de Contención dispara el **combate doble `Ari + Sora` (`with_partner(:VETERANO_LIGA, "Sora", 1)`)** definido en `008_BossCinematics.rb`, abriendo el pasaje industrial hacia `[088]` Fundición Cinder.

### 3.2 Tilesets Reales Disponibles en `LA BASE DE SKY/Data/Tilesets.rxdata`
Verificado directamente sobre `Tilesets.rxdata` del repositorio para evitar IDs inventados:

| `tileset_id` | Nombre en `Tilesets.rxdata` | Archivo PNG (`Graphics/Tilesets/`) | Uso óptimo en Actos II y III |
| :---: | :--- | :--- | :--- |
| **`1`** | `Outside` | `Outside.png` | Exteriores urbanos, azoteas de Torre Cénit, cúpula exterior de Invernadero Génesis y coliseo abierto de Estadio Cero. |
| **`6`** | `Caves` | `Caves.png` | Túneles de escoria/horno lateral en Fundición Cinder y cámaras frías/hielo industrial de Servidores Glaciares. |
| **`10`** | `Department Store` | `Department store interior.png` | Vestíbulo y lonja financiera de Mercado Gris (`[092]`), mostradores de bolsa y tiendas competitivas. |
| **`11`** | `Factory` | `Factory interior.png` | Base principal de Fundición Cinder (`[088]`), conductos industriales y cuartos técnicos de El Núcleo. |
| **`14`** | `Gyms` | `Gyms interior.png` | Arenas de combate de Tribunal, Teatro Holográfico (`[091]`), Estadio Cero (`[097]`) y zonas con interruptores/barreras. |
| **`18`** | `Museum` | `Museum interior.png` | Arquitectura institucional, columnas, estrado y bancadas del Tribunal del Circuito (`[090]`). |
| **`20`** | `Trainer Tower` | `Trainer Tower interior.png` | Interiores corporativos blancos/cian: Torre Cénit interior (`[094]`), Laboratorios Synapse (`[095]`), Sala del Espejo (`[096]`) y El Núcleo (`[098]`). |
| **`21`** | `Underground Path` | `Underground path.png` | Pasadizo clandestino «Calle Sombra» anexo a `[092]` y túnel de servicio bajo `[097]`. |

*(Para Android/tablet, si en el futuro se reemplazan con tilesets cyberpunk propios de `256 px` de ancho descritos en [`CYBERPUNK_ASSETS_CATALOG.md`](CYBERPUNK_ASSETS_CATALOG.md), añadirlos a partir del slot **`24+`** en `Tilesets.rxdata` sin sobrescribir `1..23`.)*

### 3.3 Rango Reservado de Switches y Variables para Actos II y III (`260–299`)
*(Acto I usa `201–259`: `201–239` trama/sistema y `240–259` secundarias SQ-1..SQ-5.)*

| Rango | Tipo | Uso reservado |
| :---: | :--- | :--- |
| **`SW 260–269`** | `Switches` | Acto II — Fundición Cinder (`260–262`: válvulas/D4/Mateo), Servidores Glaciares (`263–265`: termostatos/D5 Archivo 9/Ilse), Tribunal (`266–267`: juicio/D7/Dante), Teatro (`268–269`: focos/D6/Yui). |
| **`SW 270–279`** | `Switches` | Acto II cierre + Acto III — Semifinal Estadio Cero (`270`), Mercado Gris (`271–273`: subasta/D8/Viktor), Invernadero (`274–275`: cámaras/Camila), Torre Cénit (`276–277`: deflectores/Idris/Clave Cénit), Synapse (`278`: Valen/Sala Espejo). |
| **`SW 280–289`** | `Switches` | Clímax Final — `D9` Kael aliado (`280`), Elena confrontada (`281`, `D10`), 3 Nodos Axioma (`282–284`), Julian derrotado (`285`), Finales `D11`/`D12` (`286–289`). |
| **`VAR 221–240`** | `Variables` | `221` Válvulas Cinder (`0–3`), `222` Termostatos Glaciar (`0–3`), `223` Pruebas Tribunal (`0–3`), `224` Focos Teatro (`0–4`), `225` Puja Mercado Gris, `226` Cámaras Génesis (`0–3`), `227` Deflectores Cénit (`0–3`), `228` Nodos Axioma Núcleo (`0–3`), `229` Ruta Final (`1` Apagón · `2` Reforma · `3` Libre Albedrío · `4` Contrato · `5` Cicatriz). |

---

## 4. Planos Arquitectónicos — Acto II «Ruido» (`[088]`–`[091]`)

> **Leyenda universal para los planos ASCII de esta sección:**  
> `#` muro/límite sólido · `=` mostrador/barandilla · `~` agua/refrigerante/escoria · `+` pasarela elevada (`TerrainTag 15`) · `:` escalera/rampa · `▓` zona de encuentros salvajes (`TerrainTag 2` / encuentro en cueva) · `D` puerta/ascensor/warp · `H` terminal médica · `P` terminal PC · `V`/`T`/`F`/`J` consolas de puzle · `E1..En` entrenadores · `Boss` Líder/Jefe.

---

### MAPA `[088]` — Fundición Cinder (Gimnasio 2 · Mateo Cinder)

- **Nombre visible (`ShowArea`):** `Fundición Cinder` · **Town Map:** `(4, 10)`
- **Dimensiones recomendadas:** **`38 × 32`** tiles
- **`tileset_id` base (La Base de Sky):** **`11` (`Factory` — `Factory interior.png`)** *(añadir autotiles de metal caliente/vapor o combinar zona lateral con `6 Caves`)*
- **Ambientación y Clima:** `Screen Tone` `Tone.new(20, -10, -35, 10)` (naranja fundición denso) + Fog suave `nv_vapor_subsuelo.png` (`alfa 28`).
- **Música / Tono:**
  - *Provisional:* `Audio/BGM/Game Corner.mid` (`Pitch = 75`) o `Caves.mid` (`Pitch = 82`).
  - *Definitiva (`.opus`):* `NV_Fundicion_Cinder.opus` (Industrial pesado con percusión metálica, 110 BPM; en jefe contra Mateo, ritmo sincopado que cede a sonido de lluvia/aspersor al provocar DESFASE).
- **Requisitos de entrada y avance:** Requiere **`SW 227` (`SW_ACTO1_COMPLETO`) == ON** (1 Insignia). Al vencer a Mateo otorga la **2ª Insignia (Insignia Fundición)**, **`$player.badges[1] = true`**, dispara la decisión **`D4`** (apoyar la huelga encubierta de los operarios vs. denunciar condiciones / ignorar) y abre el ascenso hacia `[089]` Servidores Glaciares (`SW 262 = ON`).

#### Mecánica y Puzle de Zona: «Válvulas Térmicas de Presión (3 Sectores)»
Las pasarelas centrales sobre los canales de escoria incandescente (`~`) están bloqueadas por cortinas de vapor a alta presión. El jugador debe accionar **3 Válvulas Térmicas (`V1`, `V2`, `V3`)** en orden lógico (purgando primero el sector Oeste para despresurizar el Este, y luego la válvula maestra Norte) para cortar los chorros de vapor y habilitar las pasarelas hacia la plataforma del Alto Horno.
- **Sinergia directa con el combate de Mateo (`008_BossCinematics.rb`):** Mateo combate con **Sol activo (`Torkoal` `Drought` + `Heat Rock`)**. Al provocar **DESFASE**, los sensores de seguridad disparan los **Aspersores de Emergencia** de la fundición, apagando el Sol (`@field.weather = :None`) y permitiendo que equipos sin tipo Agua puedan romper su hiper-ofensiva.

#### Plano ASCII (`38 × 32`)
```text
X:  00   05   10   15   19   24   29   34  37
Y:00 ########################################
  02 ##[ALTO HORNO]   Boss(19,04) [HORNO]  ##  <- Mateo Cinder (L2: Fuego/Tierra)
  04 ##  ~~~~~~     ┌───────┐     ~~~~~~   ##
  06 ##  ~~~~~~     │ ARENA │     ~~~~~~   ##
  08 ##═════════════╡  CIND ╞══════════════##  <- Barrera de Vapor Maestra (cae con V3)
  10 ##      [V3]   └───┬───┘   E3(25,10)  ##  <- V3 (11,10) · Kael v2 en pasillo (19,12)
  12 ##  ┌──────┐    K2(19,12)  ┌──────┐   ##
  14 ##  │[V1]  │═══+++++++++═══│[V2]  │   ##  <- Pasarela TerrainTag 15 sobre escoria
  16 ##  │(7,14)│   ~~~│ │~~~   │(29,14│   ##
  18 ##  └──┬───┘   ~~~│ │~~~   └──┬───┘   ##
  20 ##     │ E1       │ │     E2  │       ##  <- E1 Tessa / E2 Soren / zona ▓ Koffing NV
  22 ##  ▓▓▓▓▓▓▓▓      │ │      ▓▓▓▓▓▓▓▓   ##
  24 ##  ▓▓▓▓▓▓▓▓   ┌──┴─┴──┐   ▓▓▓▓▓▓▓▓   ##
  26 ##             │ [H][P]│              ##  <- Punto de recuperación obrera + PC
  28 ##  N1(obrero) └───────┘   D2(33,28)  ##  <- D2: Ascensor de carga -> [089] Glaciar
  30 ###############[D1: 19,30]##############
                         │
                Viene de [087] / [080]
```

#### Entrenadores, Conexiones y Eventos Clave de `[088]`
- **`D1 (19, 30)`:** Túnel de servicio desde `[087]` Canales de Refrigeración / `[080]` Barrio Remache.
- **`D2 (33, 28)`:** Montacargas Norte hacia `[089]` Servidores Glaciares *(se desbloquea con `SW 262 = ON` tras derrotar a Mateo)*.
- **Encuentros (`▓`, Nv. 24–30):** `KOFFING_2` (*Escoria de Fundición*, Veneno/Fuego), `SLUGMA`, `NUMEL`, `DRILBUR`, `ROGGENROLA`.
- **Entrenadores:**
  - `E1`: `HACKER_SUBSUELO,Nox` *(Nv. 25–26, si no apareció en el acceso subterráneo)* o capataz de turno.
  - `E2`: `AUDITOR_CIRCUITO,Soren` *(Nv. 27–28, con `PORYGON2` `:ANTITELEMETRIA`)*.
  - `E3`: `OPERADOR_ORACULO,Tessa` *(Nv. 31–32, `CAMERUPT` y `KROKOROK`)*.
  - `K2 (19, 12)`: **`RIVAL_ORACULO,Kael,2`** *(Nv. 31–33: `PORYGON2`, `KILOWATTREL`, `MAGNEZONE`, `LUCARIO`)*. Primer duelo donde Kael admite huecos de memoria por ORÁCULO v4.
  - `Boss (19, 04)`: **`LIDER_ORACULO,Mateo`** *(Nv. 33–35: `TORKOAL`, `KROOKODILE`, `EXCADRILL`, `ARCANINE`)*.

---

### MAPA `[089]` — Servidores Glaciares (Gimnasio 3 · Ilse Havel)

- **Nombre visible (`ShowArea`):** `Servidores Glaciares` · **Town Map:** `(9, 6)`
- **Dimensiones recomendadas:** **`34 × 32`** tiles
- **`tileset_id` base (La Base de Sky):** **`6` (`Caves` — `Caves.png`)** para el suelo helado deslizante y pilares, o **`14` (`Gyms` — `Gyms interior.png`)** para el ala de racks criogénicos.
- **Ambientación y Clima:** `Screen Tone` `Tone.new(-35, -5, 30, 0)` (azul glacial estéril) + `nv_scanlines_synapse.png` muy tenue en la sala de servidores.
- **Música / Tono:**
  - *Provisional:* `Audio/BGM/Ice Cave.mid` o `Lab.mid` (`Pitch = 82`).
  - *Definitiva (`.opus`):* `NV_Servidores_Glaciares.opus` (Ambient cristalino frío, zumbido de turbinas criogénicas, 96 BPM).
- **Requisitos de entrada y avance:** Requiere Insignia Fundición (`SW 262 = ON`). Vencer a **Ilse Havel** otorga la **3ª Insignia (Insignia Criogénesis)**, **`$player.badges[2] = true`**, resuelve el dilema moral **`D5` («Archivo 9» — rescatar/capturar un Pokémon Descarte congelado o dejarlo en estasis)** y habilita el ascensor presurizado hacia `[090]` Tribunal del Circuito (`SW 265 = ON`).

#### Mecánica y Puzle de Zona: «Suelo Helado y Termostatos de Servidores»
El complejo combina pasillos de racks de servidores refrigerados con una **cámara frigorífica de suelo helado deslizante** (`TerrainTag` hielo). Para alcanzar la plataforma de Ilse sin quedar bloqueado:
1. Hay **3 Consolas de Termostato (`T1`, `T2`, `T3`)** distribuidas en las salas laterales; cada consola redirige el flujo de nitrógeno líquido, derritiendo un bloque de escarcha en la cámara central y congelando una placa puente para usarla como tope de frenado en el hielo.
2. En el ala Oeste se encuentran **cápsulas de criogénesis** con Pokémon *Descarte* (semilla narrativa de **`D5`: «Archivo 9»**, un `FERROSEED_1` o `BRONZOR_1` etiquetado como ineficiente).

#### Plano ASCII (`34 × 32`)
```text
X:  00   05   10   15   17   22   27   33
Y:00 ####################################
  02 ##[CÁMARA CRIO]  Boss(17,04) [RACKS]##  <- Ilse Havel (L3: Hielo/Agua)
  04 ##  [D5:Arc9]   ┌─────┐            ##
  06 ##    ┌───┐     │ARENA│     ┌───┐  ##
  08 ##    │T3 │═════╡HIELO╞═════│E3 │  ##  <- T3 (6,8) descongela acceso Norte
  10 ##    └───┘     └──┬──┘     └───┘  ##
  12 ##  ░░░░░░░░░░░░░░░│░░░░░░░░░░░░░  ##  <- ░ Pista de Suelo Helado (deslizamiento)
  14 ##  ░░░░[#]░░░░░░░░░░░░░░[#]░░░░░  ##     Topes [#] activados por T1 y T2
  16 ##  ░░░░░░░░░░░[#]░░░░░░░░░░░░░░░  ##
  18 ##  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  ##
  20 ##  ┌───┐                   ┌───┐  ##
  22 ##  │T1 │   ▓▓▓ E1 ▓▓▓      │T2 │  ##  <- T1 (6,22) · T2 (28,22) · E2
  24 ##  └───┘   ▓▓▓    ▓▓▓      └───┘  ##     ▓ Zona salvaje Swinub NV / Bronzor NV
  26 ##    │    [H]  │  [P]        │    ##
  28 ##    └─────────┴─────────────┘    ##
  30 ########[D1: 10,30]###[D2: 24,30]####
                 │              │
       Desde [088] Fundición   Ascensor a [090] Tribunal
```

#### Entrenadores, Conexiones y Eventos Clave de `[089]`
- **`D1 (10, 30)`:** Llega desde el montacargas de `[088]` Fundición Cinder.
- **`D2 (24, 30)`:** Ascensor presurizado hacia el Distrito Medio (`[090]` Tribunal del Circuito; requiere `SW 265 = ON`).
- **Encuentros (`▓`, Nv. 30–36):** `SWINUB_1` (*Disipador Criotérmico*, Hielo/Fuego), `BRONZOR_1` (*Campana de Estadio Vacío*, Acero/Fantasma), `SEEL`, `SNOVER`, `VANILLITE`, `SLOWPOKE`.
- **Jefa:** **`LIDER_ORACULO,Ilse`** *(Nv. 36–40: `DEWGONG`, `GLALIE`, `PILOSWINE_1`, `LAPRAS` ace)*. Regla de arena: *Clima Hail/Snow* al inicio; al provocar **DESFASE**, los calentadores de emergencia detienen el granizo/nieve.

---

### MAPA `[090]` — Tribunal del Circuito (Gimnasio 4 · Dante Okoro)

- **Nombre visible (`ShowArea`):** `Tribunal del Circuito` · **Town Map:** `(14, 8)`
- **Dimensiones recomendadas:** **`30 × 28`** tiles
- **`tileset_id` base (La Base de Sky):** **`18` (`Museum` — `Museum interior.png`)** *(mármol institucional, bancadas y vitrinas)*
- **Ambientación y Clima:** `Screen Tone` `Tone.new(-5, -5, -10, 15)` (sobriedad institucional, iluminación cenital fría).
- **Música / Tono:**
  - *Provisional:* `Audio/BGM/Celadon City.mid` o `Trainer Tower.mid` (`Pitch = 85`).
  - *Definitiva (`.opus`):* `NV_Tribunal_Circuito.opus` (Minimalismo tenso de cuerdas sintéticas y reloj de pared, 100 BPM).
- **Requisitos de entrada y avance:** Requiere Insignia Criogénesis (`SW 265 = ON`) y **Pase del Distrito Medio**. Al vencer a **Dante Okoro** otorga la **4ª Insignia (Insignia Veredicto)**, **`$player.badges[3] = true`**, dispara la decisión **`D7` (filtrar o no a la prensa el testimonio de Dante contra SYNAPSE)** y desbloquea la pasarela Este hacia `[091]` Teatro Holográfico (`SW 267 = ON`).

#### Mecánica y Puzle de Zona: «Interrogatorio y Juicio de Precedentes (3 Pruebas)»
El pasillo central hacia el estrado está sellado por una **Barra de Veredicto**. Para abrirla, el jugador debe revisar **3 Salas de Vista Lateral (`J1`, `J2`, `J3`)**:
1. En cada sala hay un **Archivo Probatorio** (discrepancia entre el informe público de SYNAPSE y los datos del Registro Descarte / Caja Negra de Línea 0 / Estadio Municipal) y un **Secretario Judicial** (`ANALISTA_SYNAPSE` / `AUDITOR_CIRCUITO`).
2. **Regla de Sala (Combate de Precedente):** los secretarios aplican la cláusula «No Repetición Procesal» (en el diálogo previo y mediante `008_BossCinematics.rb`, repetir el mismo ataque da máxima penalización de Confianza y bonifica cambiar de movimiento cada turno).
3. Responder correctamente las 3 preguntas con la evidencia hallada desbloquea el estrado de **Dante Okoro**.

#### Plano ASCII (`30 × 28`)
```text
X:  00   05   10   15   20   25  29
Y:00 ################################
  02 ##        [ESTRADO DE]        ##
  04 ##        Boss(15,04)         ##  <- Dante Okoro (L4: Normal/Lucha)
  06 ##═══════[BARRA VERED.]═══════##  <- Se abre al completar J1, J2, J3
  08 ##  ┌─────┐   │   ┌─────┐     ##
  10 ##  │ J3  │───┼───│ARCH.│     ##  <- J3 (6,10) · Archivo Público
  12 ##  └─────┘   │   └─────┘     ##
  14 ##  ┌─────┐   │   ┌─────┐     ##
  16 ##  │ J1  │───┼───│ J2  │     ##  <- J1 (6,16) · J2 (22,16)
  18 ##  └─────┘   │   └─────┘     ##     (Cada sala = prueba + combate)
  20 ##     [H]    │     [P]       ##
  22 ##     N1(Orduña)   D2(26,22) ##  <- N1: Inspector Orduña · D2 -> [091] Teatro
  24 ##            │               ##
  26 ########[D1: 15,26]#############
                   │
       Desde [089] / Plaza SYNAPSE [084]
```

#### Entrenadores, Conexiones y Eventos Clave de `[090]`
- **`D1 (15, 26)`:** Entrada principal desde el Distrito Medio / Ascensor Glaciar.
- **`D2 (26, 22)`:** Pasarela cian Este hacia `[091]` Teatro Holográfico *(abierta con `SW 267 = ON`)*.
- **`N1` (Inspector Ismael Orduña):** Ofrece contexto legal sobre la *Cláusula de Exención Analógica* y recoge pruebas para `REP_COMISION`.
- **Jefe:** **`LIDER_ORACULO,Dante`** *(Nv. 40–44: `HITMONLEE`, `HITMONCHAN`, `KLEFKI_1`, `URSARING` / `SNORLAX` ace)*.

---

### MAPA `[091]` — Teatro Holográfico (Gimnasio 5 · Yui Amano · Cierre del Acto II)

- **Nombre visible (`ShowArea`):** `Teatro Holográfico` · **Town Map:** `(16, 11)`
- **Dimensiones recomendadas:** **`32 × 30`** tiles
- **`tileset_id` base (La Base de Sky):** **`14` (`Gyms` — `Gyms interior.png`)** *(o `12 Game Corner` para vestíbulo con pantallas y focos)*
- **Ambientación y Clima:** `Screen Tone` `Tone.new(10, -15, 25, -10)` (magenta/cian de escenario virtual, contraste fuerte con las butacas oscuras).
- **Música / Tono:**
  - *Provisional:* `Audio/BGM/Game Corner.mid` (`Pitch = 105`).
  - *Definitiva (`.opus`):* `NV_Teatro_Holografico.opus` (Synth-pop melancólico y sintético con arpegios limpios, 124 BPM).
- **Requisitos de entrada y avance:** Requiere Insignia Veredicto (`SW 267 = ON`). Al vencer a **Yui Amano** en emisión en directo otorga la **5ª Insignia (Insignia Espejismo)**, **`$player.badges[4] = true`**, dispara la decisión **`D6` (aceptar o rechazar patrocinio SYNAPSE)**, abre la visita de mitad de campaña a **`[095]` Laboratorios Synapse (revelación del *nudging*)** y desbloquea la **Semifinal del Acto II en `[097]` Estadio Cero** contra Kael (`SW 270 = ON`, transición Acto II → Acto III + `Pase de Torre`).

#### Mecánica y Puzle de Zona: «Focos y Hologramas Sincronizados»
El escenario principal está separado del patio de butacas por un foso técnico. Para tender el puente de luz y localizar a la Yui real:
1. En los camerinos Oeste/Este y la tramoya superior hay **4 Focos Holográficos (`F1..F4`)**. Girar cada foco proyecta un haz de color sobre los prismas del escenario; al alinear los 4 haces en el centro se materializa la pasarela de luz (`+`) hasta el proscenio.
2. En el escenario aparecen **3 siluetas de Yui Amano**: dos son proyecciones generadas por ORÁCULO (si hablas con ellas disparan un combate contra productores/operadores de imagen); la tercera está fuera del ángulo de foco (el único punto ciego de las cámaras), donde espera la **Yui real**.

#### Plano ASCII (`32 × 30`)
```text
X:  00   05   10   16   22   27  31
Y:00 ################################
  02 ## [F3]    ESCENARIO    [F4]  ##  <- Tramoya Norte con Focos F3, F4
  04 ##     Y_H1   Boss   Y_H2     ##  <- Y_H1/Y_H2 hologramas · Boss (16,4) Yui real
  06 ##     ┌───────────────┐      ##
  08 ##═════╡   PROSCENIO   ╞══════##
  10 ##     └──────+++──────┘      ##  <- Puente de luz (activo con F1..F4)
  12 ##  [F1]    ~~│ │~~     [F2]  ##  <- F1 (4,12) · F2 (27,12) en camerinos
  14 ##          ~~│ │~~           ##     ~~ Foso técnico
  16 ##  ┌──────────────────────┐  ##
  18 ##  │  PATIO DE BUTACAS    │  ##  <- Público sintético + E1, E2 analistas
  20 ##  │   (audiencia falsa)  │  ##
  22 ##  └──────────┬───────────┘  ##
  24 ##      [H]    │     [P]      ##
  26 ##    D2(5,26) │   D3(26,26)  ##  <- D2 -> [095] Labs (visita Acto II) / D3 -> [092] Mercado Gris
  28 ###########[D1: 16,28]##########
                    │
             Desde [090] Tribunal
```

#### Entrenadores, Conexiones y Eventos Clave de `[091]`
- **`D1 (16, 28)`:** Pasarela desde `[090]` Tribunal del Circuito.
- **`D2 (05, 26)`:** Monorraíl de acceso invitado a `[095]` Laboratorios Synapse (para la escena intermedia del Acto II sobre *nudging* y la Semifinal en `[097]` Estadio Cero).
- **`D3 (26, 26)`:** Salida Sur-Este hacia `[092]` Mercado Gris *(se abre tras completar el cierre del Acto II y recibir el **Pase de Torre**, `SW 270 = ON`)*.
- **Jefa:** **`LIDER_ORACULO,Yui`** *(Nv. 44–47: `KLEFKI_1`, `MRMIME`, `CLEFABLE`, `ESPEON`, `GARDEVOIR` ace)*. Pide en privado al protagonista que la derrote **en directo** para romper la perfección sintética ante su audiencia.

---

## 5. Planos Arquitectónicos — Acto III «Desfase» (`[092]`–`[098]`)

---

### MAPA `[092]` — Mercado Gris & Calle Sombra (Gimnasio 6 · Viktor Strand)

- **Nombre visible (`ShowArea`):** `Mercado Gris` · **Town Map:** `(18, 13)`
- **Dimensiones recomendadas:** **`38 × 28`** tiles
- **`tileset_id` base (La Base de Sky):** **`10` (`Department Store` — `Department store interior.png`)** *(lonja de datos y tiendas)* + ala inferior con **`21` (`Underground Path`)** *(Calle Sombra)*
- **Ambientación y Clima:** `Screen Tone` `Tone.new(-20, -15, 5, 20)` (penumbra dorada/verdosa de sala de cotizaciones y callejón húmedo).
- **Música / Tono:**
  - *Provisional:* `Audio/BGM/Game Corner.mid` (`Pitch = 88`).
  - *Definitiva (`.opus`):* `NV_Mercado_Gris.opus` (Trip-hop oscuro y bajo pulsante, 98 BPM).
- **Requisitos de entrada y avance:** Requiere **`Pase de Torre` (`SW 270 = ON`)** tras la Semifinal del Acto II. Al vencer a **Viktor Strand** otorga la **6ª Insignia (Insignia Mercado)**, **`$player.badges[5] = true`**, habilita el acceso al **Registro Sombra (`D8`)** y abre el puente de enlace hacia la Capa Alta (`[093]` Invernadero Génesis, `SW 273 = ON`).

#### Mecánica y Puzle de Zona: «Subasta de Datos y Devaluación de Lotes»
El despacho blindado de Viktor exige una «calificación crediticia de telemetría» que el jugador analógico no tiene. Para forzar entrada y descubrir el **Registro Sombra**:
1. En el parquet de la Bolsa de Datos hay **3 Terminales de Subasta (`S1`, `S2`, `S3`)**. En **Calle Sombra** (zona inferior `▓` con traficantes y Zeta), consigues claves de ruido que permiten elegir en cada terminal entre:
   - *Pujar con Créditos/Telemetría* (sube `VAR_PERFIL_RIESGO`, acceso rápido), o
   - *Inyectar datos falsos de «Descarte»* para hacer colapsar la cotización del lote de Viktor y obligarle a abrir su cámara acorazada personalmente.
2. Incluye el **Mercadillo Competitivo de Alto Nivel** (estilo *Pokémon Añil*: Mentas, objetos de combate `FOCUSSASH`, `LIFEORB`, `AIRBALLOON`, `EVIOLITE`, `CHIPRUIDO`, `INHIBIDORSENAL`, `CABLEENLACE`).

#### Plano ASCII (`38 × 28`)
```text
X:  00   05   10   15   20   25   30   35  37
Y:00 ########################################
  02 ## [BÓVEDA REG. SOMBRA]    Boss(28,04)##  <- Viktor Strand (L6: Veneno/Siniestro)
  04 ##   (D8: archivo)      ┌───────────┐ ##
  06 ##══════════════════════╡  OFICINA  ╞═##  <- Puerta biométrica (abre tras S1..S3)
  08 ##  [S1]        [S2]    └───┬───┬───┘ ##  <- Terminales de Subasta S1, S2, S3
  10 ##   T1(Tienda)  T2(Tutor)  │E2 │[S3] ##     T1: Objetos competitivos · T2: Tutores
  12 ##  ======================  │   │     ##
  14 ##  LONJA DE TELEMETRÍA     │   │     ##  <- E1 Corredores de Datos
  16 ##═══════════════[::]═══════╧═══╧═════##  <- Escalera a Calle Sombra
  18 ##  [CALLE SOMBRA]  ▓▓▓▓▓▓▓▓▓         ##  <- Zona salvaje nocturna/oculta (▓)
  20 ##   Zeta(contacto) ▓▓▓▓E3▓▓▓  D2(35,20) -> Puente Elevado a Capa Alta [093]
  22 ##                  ▓▓▓▓▓▓▓▓▓         ##
  24 ##   [H]     [P]                      ##
  26 ###############[D1: 18,26]##############
                         │
              Desde [091] Distrito Medio
```

#### Entrenadores, Conexiones y Eventos Clave de `[092]`
- **`D1 (18, 26)`:** Entrada desde el Distrito Medio (`[091]`).
- **`D2 (35, 20)`:** Puente-ascensor hacia la Capa Alta (`[093]` Invernadero Génesis; requiere `SW 273 = ON`).
- **Encuentros (`▓`, Nv. 40–47):** `TRUBBISH_2` / `GARBODOR_2`, `MURKROW_1`, `KLEFKI_1`, `SKORUPI`, `CROAGUNK`, `STUNKY`.
- **Jefe:** **`LIDER_ORACULO,Viktor`** *(Nv. 48–51: `TOXICROAK`, `WEEZING_2`, `SKUNTANK`, `DRAPION`, `GENGAR` ace con `:ANTITELEMETRIA`)*.

---

### MAPA `[093]` — Invernadero Génesis (Gimnasio 7 · Camila Reyes-Ortega)

- **Nombre visible (`ShowArea`):** `Invernadero Génesis` · **Town Map:** `(19, 4)`
- **Dimensiones recomendadas:** **`36 × 34`** tiles
- **`tileset_id` base (La Base de Sky):** **`1` (`Outside` — `Outside.png`)** combinado con interior de cristal o **`23` (`Dungeon forest`)** para las cúpulas botánicas hidropónicas.
- **Ambientación y Clima:** `Screen Tone` `Tone.new(-10, 15, -5, -10)` (verde biológico luminoso bajo cúpula de cristal limpia).
- **Música / Tono:**
  - *Provisional:* `Audio/BGM/Forest.mid` (`Pitch = 92`) o `Lab.mid`.
  - *Definitiva (`.opus`):* `NV_Invernadero_Genesis.opus` (Ambient etéreo con arpa sintética y pulso clínico inquietante, 90 BPM).
- **Requisitos de entrada y avance:** Requiere Insignia Mercado (`SW 273 = ON`). Al vencer a **Camila Reyes-Ortega** otorga la **7ª Insignia (Insignia Genoma)**, **`$player.badges[6] = true`**, cierra la verdad detrás de «Archivo 9» (la **Cepa Génesis** sin receptores de dolor) y abre la pasarela aérea Norte hacia `[094]` Torre Cénit (`SW 275 = ON`).

#### Mecánica y Puzle de Zona: «Cámaras de Contención Biológica (3 Cúpulas)»
El Invernadero consta de tres cúpulas de ensayo selladas por presión positiva (`C1`, `C2`, `C3`). Cada cúpula libera esporas paralizantes/adormecedoras en los pasillos principales hasta que el jugador:
1. Accede al cuarto de descontaminación lateral, activa la purga de esporas y elige **desconectar el supresor nervioso** o **mantener la contención** de los especímenes `Cepa Génesis`.
2. Solo cuando las 3 cámaras pasan a estado `ESTABLE` (`VAR 226 == 3`) desciende la mampara de cristal de la plataforma botánica central de Camila.

#### Plano ASCII (`36 × 34`)
```text
X:  00   05   10   15   18   23   28   33  35
Y:00 ########################################
  02 ##              [D2: 18,02]           ##  -> Pasarela aérea hacia [094] Torre Cénit
  04 ##  ┌────────┐   Boss(18,05) ┌──────┐ ##  <- Camila Reyes-Ortega (L7: Bicho/Planta)
  06 ##  │ CÚPULA │  ┌─────────┐  │CÚPULA│ ##
  08 ##  │   C3   │──┤ PLATAF. ├──│  LAB │ ##  <- Mampara cae con C1+C2+C3 estables
  10 ##  └────────┘  │ GENOMA  │  └──────┘ ##
  12 ##              └────┬────┘           ##
  14 ##  ┌────────┐       │       ┌──────┐ ##
  16 ##  │ CÚPULA │  ▓▓▓▓▓│▓▓▓▓▓  │CÚPULA│ ##  <- C1 (Oeste) y C2 (Este)
  18 ##  │   C1   │──▓▓▓ E2 ▓▓▓───│  C2  │ ##     ▓ Jardín experimental (salvajes)
  20 ##  └────────┘  ▓▓▓▓▓│▓▓▓▓▓  └──────┘ ##
  22 ##      │            │          │     ##
  24 ##      └──────┬─────┴──────────┘     ##
  26 ##        E1   │     [H]   [P]        ##
  28 ##             │  [ARCHIVO 9: lore]   ##
  30 ##############[D1: 18,30]###############
                        │
             Desde [092] Mercado Gris
```

#### Entrenadores, Conexiones y Eventos Clave de `[093]`
- **`D1 (18, 30)`:** Ascensor-puente desde `[092]` Mercado Gris.
- **`D2 (18, 02)`:** Puente acristalado de altura hacia `[094]` Torre Cénit *(abre con `SW 275 = ON`)*.
- **Encuentros (`▓`, Nv. 45–51):** `FERROSEED_1` (*Cepa Génesis*, Planta/Fantasma), `SCYTHER`, `SEWADDLE`/`SWADLOON`, `HERACROSS`, `GLOOM`, `JOLTIK`/`GALVANTULA`.
- **Jefa:** **`LIDER_ORACULO,Camila`** *(Nv. 51–54: `SCIZOR`, `VILEPLUME`, `LEAVANNY`, `HERACROSS`, `FERROTHORN_1` ace variocolor «Cepa Génesis» con `:ANTITELEMETRIA`)*.

---

### MAPA `[094]` — Torre Cénit (Gimnasio 8 · Idris Kane)

- **Nombre visible (`ShowArea`):** `Torre Cénit` · **Town Map:** `(21, 2)`
- **Dimensiones recomendadas:** **`30 × 38`** tiles
- **`tileset_id` base (La Base de Sky):** **`20` (`Trainer Tower` — `Trainer Tower interior.png`)** en vestíbulo inferior + **`1` (`Outside` — `Outside.png`)** en la azotea del helipuerto abierto.
- **Ambientación y Clima:** `Screen Tone` `Tone.new(15, 20, 30, -20)` (luz nítida de gran altitud, viento fuerte y cielo abierto sobre las nubes de polución).
- **Música / Tono:**
  - *Provisional:* `Audio/BGM/Trainer Tower.mid` (`Pitch = 95`).
  - *Definitiva (`.opus`):* `NV_Torre_Cenit.opus` (Post-rock electrónico limpio con viento ambiental y bajos profundos, 118 BPM).
- **Requisitos de entrada y avance:** Requiere Insignia Genoma (`SW 275 = ON`). Al vencer a **Idris Kane** otorga la **8ª Insignia (Insignia Cénit)**, **`$player.badges[7] = true`**, entrega la **`Clave Cénit`** (`SW 277 = ON`) para acceder a la Torre Zafiro (`[095]`–`[096]`) y al cierre de campaña en `[097]`–`[098]`.

#### Mecánica y Puzle de Zona: «Helipuerto de Viento de Altura y Deflectores»
En la mitad superior abierta de Torre Cénit, ráfagas de viento lateral empujan automáticamente al jugador 2–3 casillas hacia el borde si intenta cruzar el helipuerto sin protección (con barandillas de seguridad, nunca caída mortal).
1. Existen **3 Deflectores Aerodinámicos (`W1`, `W2`, `W3`)** en las torretas laterales del techo.
2. Activar cada deflector corta la ráfaga de un carril y abre la plataforma central de aterrizaje donde espera **Idris Kane** junto a su antiguo helicóptero de rescate (inmóvil desde 2083).

#### Plano ASCII (`30 × 38`)
```text
X:  00   05   10   15   20   25  29
Y:00 ################################
  02 ##     [HELIPUERTO ABIERTO]   ##
  04 ##         Boss(15,04)        ##  <- Idris Kane (L8: Dragón/Volador)
  06 ##     ┌─────────────────┐    ##
  08 ##     │   PISTA  [H]    │    ##
  10 ##     └────────┬────────┘    ##
  12 ##  [W3]  <<<<<<│<<<<<<       ##  <- Ráfagas de viento (anuladas por W1..W3)
  14 ##        >>>>>>│>>>>>> [W2]  ##
  16 ##  [W1]  <<<<<<│<<<<<<       ##
  18 ##              │             ##
  20 ##══════[COMPUERTA AZOTEA]════##  <- Transición Interior -> Azotea
  22 ##   E2         │        E3   ##
  24 ##       ▓▓▓▓▓▓▓│▓▓▓▓▓▓▓      ##  <- Corrientes térmicas / nidos de altura (▓)
  26 ##       ▓▓▓▓ Noibat NV ▓▓    ##
  28 ##  [H]         │        [P]  ##
  30 ##   E1    (Recepción)   N1   ##  <- N1: Piloto retirado · D2 -> [095] Torre Zafiro
  32 ##              │             ##
  34 ###########[D1: 15,34]##########
                     │
          Desde [093] Invernadero Génesis
```

#### Entrenadores, Conexiones y Eventos Clave de `[094]`
- **`D1 (15, 34)`:** Vestíbulo de acceso desde `[093]` Invernadero Génesis.
- **`D2` (en recepción/ascensor expreso `(26, 30)`):** Enlace aéreo/pasarela directa a `[095]` Laboratorios Synapse (`SW 277 = ON`).
- **Encuentros (`▓`, Nv. 48–54):** `NOIBAT_1` (*Resonancia de Ruido Blanco*, Normal/Dragón) y `NOIVERN_1`, `SWABLU`/`ALTARIA`, `SKARMORY`, `DRATINI`/`DRAGONAIR` (raro).
- **Jefe:** **`LIDER_ORACULO,Idris`** *(Nv. 54–57: `DRAGONITE`, `ALTARIA`, `CHARIZARD`, `SKARMORY`, `GARCHOMP`/`SALAMENCE` ace)*. Regla de arena: viento de altura (*Tailwind* / ventaja de velocidad hasta provocar DESFASE, momento en que los deflectores nivelan el campo).

---

### MAPA `[095]` — Laboratorios Synapse (Torre Zafiro — Operaciones)

- **Nombre visible (`ShowArea`):** `Torre Zafiro — Synapse Labs` · **Town Map:** `(24, 2)`
- **Dimensiones recomendadas:** **`34 × 30`** tiles
- **`tileset_id` base (La Base de Sky):** **`20` (`Trainer Tower` — `Trainer Tower interior.png`)**
- **Ambientación y Clima:** `Screen Tone` `Tone.new(20, 20, 25, -25)` (blanco quirúrgico frío, reflejos limpios, cero lluvia ni polvo).
- **Música / Tono:**
  - *Provisional:* `Audio/BGM/Silph Co.mid` o `Lab.mid` (`Pitch = 98`).
  - *Definitiva (`.opus`):* `NV_Torre_Zafiro.opus` (Ambient clínico minimalista, pulsos sinusoidales puros, 108 BPM).
- **Requisitos de entrada y avance:**
  - *Visita intermedia (Acto II):* tras Insignia 5 (`[091]`), acceso guiado donde Elena Moreau muestra el **Combate 000** (Ciudad Brasa 2057) y revela el funcionamiento neuro-sináptico de ORÁCULO v4 (*nudging*).
  - *Infiltración final (Acto III):* requiere **Clave Cénit (`SW 277 = ON`)**. Derrotar al Jefe de Seguridad **`AUDITOR_CIRCUITO,Valen`** abre el ascensor a **`[096]` Sala del Espejo** (`SW 278 = ON`).

#### Mecánica y Puzle de Zona: «Cámaras Predictoras de Ruta Lineal»
Los pasillos blancos de Oráculo Labs están vigilados por **4 Cámaras Predictoras** con conos de detección dinámicos que calculan tu vector de movimiento si caminas más de 4 tiles seguidos en línea recta:
- Moverse en zig-zag irregular / pasos asimétricos (entropía espacial) evita disparar la alarma; o si `REP_RUIDO >= 40` / `REP_SYNAPSE >= 40`, Zeta o una credencial corporativa desactivan los sectores laterales.
- En el Ala Este, el **Dr. Aurelio Quint** aporta pistas definitivas sobre **«Susurro»** (el fragmento divergente de ORÁCULO v1 que Sora no borró).

#### Plano ASCII (`34 × 30`)
```text
X:  00   05   10   17   23   28  33
Y:00 ##################################
  02 ##      [ASCENSOR: D2 (17,02)]  ##  -> Sube a [096] Sala del Espejo
  04 ##         Valen(17,05)         ##  <- AUDITOR_CIRCUITO,Valen (Nv. 56-58)
  06 ##     ┌──────────────────┐     ##
  08 ##     │  NÚCLEO DE LABS  │     ##
  10 ##  ┌──┴──────────────────┴──┐  ##
  12 ##  │ [ARCHIVO]    [DR.QUINT]│  ##  <- Sala del Combate 000 (Lía Moreau)
  14 ##  │  CAM_1  ====  CAM_2    │  ##  <- Pasillo con Cámaras Predictoras
  16 ##  │         ====           │  ##
  18 ##  │  CAM_3        CAM_4    │  ##
  20 ##  └──────────┬─────────────┘  ##
  22 ##     [H]     │       [P]      ##
  24 ##   E1        │     E2         ##  <- Analistas y Auditores SYNAPSE
  26 ##             │                ##
  28 ###########[D1: 17,28]############
                    │
         Desde [094] Torre Cénit / [091]
```

#### Entrenadores, Conexiones y Eventos Clave de `[095]`
- **`D1 (17, 28)`:** Vestíbulo de Torre Zafiro.
- **`D2 (17, 02)`:** Ascensor biométrico hacia `[096]` Sala del Espejo *(desbloqueado tras vencer a Valen)*.
- **Jefe de Planta:** **`AUDITOR_CIRCUITO,Valen`** *(Nv. 56–58: `PORYGONZ` `:ANTITELEMETRIA`, `MAGNEZONE`, `KINGAMBIT`)*.

---

### MAPA `[096]` — Sala del Espejo (Nivel Restringido de Torre Zafiro)

- **Nombre visible (`ShowArea`):** `Sala del Espejo` · **Town Map:** `(24, 2)`
- **Dimensiones recomendadas:** **`26 × 26`** tiles
- **`tileset_id` base (La Base de Sky):** **`20` (`Trainer Tower` — `Trainer Tower interior.png`)** *(suelo reflectante blanco/gris, espejos laterales y consola central)*
- **Ambientación y Clima:** `Screen Tone` `Tone.new(30, 30, 35, -35)` (blanco espejo absoluto, sin sombras suaves).
- **Música / Tono:**
  - *Provisional:* `Audio/BGM/Intro.mid` o `Hall of Fame.mid` (`Pitch = 82`).
  - *Definitiva (`.opus`):* `NV_Sala_Del_Espejo.opus` (Dron armónico minimalista + latido cardíaco bajo, 72 BPM).
- **Requisitos de entrada y avance:** Requiere derrotar a Valen en `[095]` (`SW 278 = ON`). Aquí se desbloquea la verdad completa del proyecto ORÁCULO, se accede a las escenas de calibración si `REP_SYNAPSE` es alta, y se abre la pasarela directa hacia el clímax en **`[097]` Estadio Cero**.

#### Mecánica y Puzle de Zona: «El Espejo Predictivo»
Sala circular dividida por espejos unidireccionales. Un **Eco Holográfico del Jugador** aparece al otro lado del cristal copiando exactamente tus movimientos en simetría:
- Si caminas por las baldosas estándar, el Eco llega antes a la consola central y bloquea la puerta («Comportamiento 100 % modelado»).
- Para resolver la sala, debes pisar las **3 baldosas de «Ruido»** (asincronía fuera del patrón espejo) siguiendo el reflejo invertido del suelo; al desfasar al Eco, los espejos se vuelven translúcidos y revelan la consola central de calibración de **Elena Moreau** y **Sora (1959/2059)**.

#### Plano ASCII (`26 × 26`)
```text
X:  00   04   08   13   18   22  25
Y:00 ################################
  02 ##        [D2: 13,02]         ##  -> Puente directo a [097] Estadio Cero
  04 ##       ┌───────────┐        ##
  06 ##       │  CONSOLA  │        ##  <- Terminal de Calibración & Combate 000
  08 ##       │  ORÁCULO  │        ##
  10 ##  ═════╡   (v4)    ╞═════   ##  <- Espejo central (cae al desfasar al Eco)
  12 ##  [R1] │           │  [R2]  ##  <- Baldosas de Ruido asimétricas R1, R2, R3
  14 ##       │   [ECO]   │        ##
  16 ##   ────┴───────────┴────    ##
  18 ##       │  [JUG.]   │        ##
  20 ##  [H]  │    [R3]   │  [P]   ##
  22 ##       └─────┬─────┘        ##
  24 ###########[D1: 13,24]##########
                    │
           Desde [095] Labs. Synapse
```

---

### MAPA `[097]` — Estadio Cero (Coliseo Principal)

- **Nombre visible (`ShowArea`):** `Estadio Cero` · **Town Map:** `(25, 7)`
- **Dimensiones recomendadas:** **`40 × 36`** tiles
- **`tileset_id` base (La Base de Sky):** **`14` (`Gyms` — `Gyms interior.png`)** + **`1` (`Outside` — `Outside.png`)** para las gradas monumentales de 80 000 plazas y el anillo exterior.
- **Ambientación y Clima:** `Screen Tone` `Tone.new(-15, -10, 15, 10)` (coliseo gigantesco casi vacío, gradas en penumbra con miles de siluetas holográficas estáticas y un único foco blanco sobre la cancha central).
- **Música / Tono:**
  - *Provisional:* `Audio/BGM/Victory Road.mid` / `Pokemon League.mid` (`Pitch = 90`).
  - *Definitiva (`.opus`):* `NV_Estadio_Cero.opus` (Orquestal electrónico contenido y monumental, 112 BPM).
- **Requisitos de entrada y avance:**
  - **En Acto II (Semifinal):** acceso desde `[091]` Teatro Holográfico. Combate contra **Kael Vance** interrumpido al 2º DESFASE por suspensión remota de ORÁCULO (`[ORÁCULO] ANOMALÍA CRÍTICA DETECTADA`).
  - **En Acto III (Clímax):** acceso definitivo desde `[096]` Sala del Espejo con 8 Insignias. En el túnel de servicio bajo la grada Oeste se resuelve la decisión **`D9` (salvar a Kael del bucle de ORÁCULO v4 o enfrentarlo como rival permanente)** antes de bajar por la trampilla **`D2`** hacia **`[098]` El Núcleo**.

#### Mecánica y Puzle de Zona: «Doble Estado (Arena Pública vs. Túnel de Servicio)»
- En la superficie de la cancha se dispara la cinemática de la **audiencia sintética** (80 000 hologramas aplaudiendo al unísono con retardo cero).
- Al abrir la escotilla de mantenimiento (con la **Clave Cénit** o la ayuda de **Zeta** / **Sora**), se accede al **anillo técnico perimetral**: si en `D9` liberas a Kael, se habilita el **combate doble `Ari + Kael` (`with_partner(:RIVAL_ORACULO, "Kael", 2)`)** contra la Unidad Autónoma de Seguridad del Núcleo que custodia el ascensor a `[098]`.

#### Plano ASCII (`40 × 36`)
```text
X:  00   05   10   15   20   25   30   35  39
Y:00 ##########################################
  02 ##[GRADA SINTÉTICA — 80.000 SILUETAS]   ##
  04 ##  ┌────────────────────────────────┐  ##
  06 ##  │  [PALCO VIP: ELENA / CONSEJO]  │  ##
  08 ##  └───────────────┬────────────────┘  ##
  10 ##  ┌───────────────┴────────────────┐  ##
  12 ##  │      CANCHA ESTADIO CERO       │  ##
  14 ##  │    [P_JUG]         [KAEL]      │  ##  <- Semifinal Acto II / Evento Acto III
  16 ##  │    (14,15)         (25,15)     │  ##
  18 ##  └───────────────┬────────────────┘  ##
  20 ##         ═════════╧═════════          ##
  22 ##  [TÚNEL OESTE]       [TÚNEL ESTE]    ##
  24 ##  Kael(D9) [H]        [TRAMPILLA D2]  ##  <- D2 (31,24): Baja a [098] El Núcleo
  26 ##    │                 (Unidad Seg.)   ##     (Combate doble Ari + Kael si D9 OK)
  28 ##    └───────────┬─────────────────────##
  30 ##     [VESTÍBULO]│   [P]   [Sora/Zeta] ##
  32 #################[D1: 20,34]##############
                           │
               Desde [096] Sala del Espejo
```

---

### MAPA `[098]` — El Núcleo (Bajo Estadio Cero · Elena Moreau y Julian Aster)

- **Nombre visible (`ShowArea`):** `El Núcleo — Subsuelo Estadio Cero` · **Town Map:** `(26, 7)`
- **Dimensiones recomendadas:** **`28 × 34`** tiles
- **`tileset_id` base (La Base de Sky):** **`20` (`Trainer Tower` — `Trainer Tower interior.png`)** *(servidores monolíticos cian/negro y cámara central del Campeón)*
- **Ambientación y Clima:** `Screen Tone` `Tone.new(-25, -15, 25, 20)` (penumbra azul profundo iluminada por columnas de servidores verticales y cableado umbilical blanco hacia el centro).
- **Música / Tono:**
  - *Elena Moreau:* `Audio/BGM/Battle Elite.mid` o `NV_Boss_Elena.opus` (electrónica dramática quirúrgica, 134 BPM).
  - *Julian Aster — Fase I (Axioma):* ritmo 4/4 estricto e inflexible (`NV_Champion_Axioma.opus` / `Battle Champion.mid` `Pitch = 92`).
  - *Julian Aster — Fase II (Factor Humano):* tras el 3er DESFASE, la pista cambia a guitarra/piano sin cuantizar (`NV_Champion_Humano.opus`).
- **Requisitos de entrada y avance:** Requiere cruzar el anillo técnico de `[097]` Estadio Cero (`SW 280` resuelto). Cierra toda la campaña principal y dispara el epílogo correspondiente (`D10`, `D11`, `D12`).

#### Mecánica y Puzle de Zona: «Los 3 Enlaces Corticales y la Batalla en 2 Fases»
El pasillo hacia la cámara central tiene **3 Puentes de Servidores (`N1`, `N2`, `N3`)** que reflejan el estado de las tres facciones según las decisiones previas de la campaña (`REP_SUBSUELO`, `REP_COMISION`, `REP_RUIDO`, `REP_SYNAPSE`):
1. En la antecámara espera **Elena Moreau** (`DIRECTOR_SYNAPSE,Elena`, Nv. 60–64). Dependiendo de `D10` (y la intervención de Sora Kuroda si siguió la ruta de reconciliación), se produce el combate jefe contra Elena o el pacto previo al núcleo.
2. En la cámara final, **Julian Aster** aparece conectado físicamente al servidor central mediante el enlace cortical de ORÁCULO v3 (`Nivel 64–68`). Su combate exige provocar **3 DESFASES** para romper la **Fase Axioma** (98 % de Confianza) y desatar la **Fase Humana** (0 % de Confianza, intuición pura).
3. Tras la victoria, el jugador interactúa con la **Consola Madre de ORÁCULO** para ejecutar la **Decisión Final (`D11` + `D12`)**:
   - `1` **Apagón (Ruido total)** (`REP_RUIDO` alto)
   - `2` **Reforma (Protocolo Cero)** (`REP_COMISION` / `REP_SUBSUELO` alto)
   - `3` **Libre albedrío (Distribución abierta)**
   - `4` **Contrato (Oferta de Elena)** (`REP_SYNAPSE` alto)
   - `5` **Cicatriz (Final oculto)** *(si conservaste ORÁCULO Lite desde `D1`)*

#### Plano ASCII (`28 × 34`)
```text
X:  00   05   10   14   18   23  27
Y:00 ################################
  02 ##     [CÁMARA DEL NÚCLEO]    ##
  04 ##  ┌──────────────────────┐  ##
  06 ##  │  [CONSOLA MADRE D11] │  ##  <- Consola de Decisión Final + D12
  08 ##  │     Boss2(14,08)     │  ##  <- Julian Aster (Campeón Algorítmico)
  10 ##  │   [CÁPSULA ENLACE]   │  ##
  12 ##  └──────────┬───────────┘  ##
  14 ##             │ [N3]         ##  <- Servidores centrales (N1..N3)
  16 ##     ┌───────┴───────┐      ##
  18 ##     │  Boss1(14,18) │      ##  <- Elena Moreau (DIRECTOR_SYNAPSE,Elena)
  20 ##     │   (Sora evt)  │      ##
  22 ##     └───────┬───────┘      ##
  24 ##  [SERVID.]  │ [N2]  [SERV.]##
  26 ##             │              ##
  28 ##     [H]     │ [N1]   [P]   ##  <- Última terminal de curación antes del Clímax
  30 ##             │              ##
  32 ###########[D1: 14,32]##########
                    │
         Sube a [097] Estadio Cero
```

---

## 6. Resumen de Continuidad de Formas Neo-Vértex (Actos I → III)

| Forma Neo-Vértex (`PBS ID`) | Tipos | Habilidad clave | Aparición en Acto I | Consolidación en Actos II y III |
| :--- | :--- | :--- | :--- | :--- |
| `MURKROW_1` → `HONCHKROW_1` | Siniestro / Eléctrico | `:IMPREDECIBLE` / `:ANTITELEMETRIA` | `[080]`, `[082]`, `[084]`, SQ-2 | Repetidores de Distrito Medio y Calle Sombra (`[092]`). |
| `TRUBBISH_2` → `GARBODOR_2` | Veneno / Acero | `:ANTITELEMETRIA` | `[080]`, `[082]`, SQ-1 | Mercado Gris (`[092]`) y equipo de Viktor Strand. |
| `NOIBAT_1` → `NOIVERN_1` | Normal / Dragón | `PUNKROCK` / `:IMPREDECIBLE` | `[086]` (5 % noche), SQ-3 | Torre Cénit (`[094]`) en azotea abierta. |
| `BRONZOR_1` → `BRONZONG_1` | Acero / Fantasma | `:ANTITELEMETRIA` / `LEVITATE` | `[087]`, SQ-5 | Servidores Glaciares (`[089]`) y Estadio Cero. |
| `KOFFING_2` → `WEEZING_2` | Veneno / Fuego | `NEUTRALIZINGGAS` / `:ANTITELEMETRIA` | *(Mención)* | **Acto II** en Fundición Cinder (`[088]`) y Viktor (`[092]`). |
| `SWINUB_1` → `MAMOSWINE_1` | Hielo / Fuego | `THERMALEXCHANGE` | *(Mención)* | **Acto II** en Servidores Glaciares (`[089]`, Ilse Havel). |
| `KLEFKI_1` | Eléctrico / Hada | `PRANKSTER` / `:IMPREDECIBLE` | *(Mención)* | **Acto II** en Tribunal (`[090]`), Teatro (`[091]`) y Calle Sombra (`[092]`). |
| `FERROSEED_1` → `FERROTHORN_1` | Planta / Fantasma | `IRONBARBS` / `:ANTITELEMETRIA` | *(Mención)* | Semilla «Archivo 9» (`[089]`) y as de Camila en Invernadero (`[093]`). |
