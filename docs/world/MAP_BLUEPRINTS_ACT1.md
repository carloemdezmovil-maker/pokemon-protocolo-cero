# Planos de Arquitectura de Mapas — Acto 1 (Neo-Vértex, 2089)

> **Proyecto**: *Pokémon: Protocolo Cero* (sobre **La Base de Sky v1.3.2** / Pokémon Essentials v21.1)  
> **Propósito**: Guía de construcción rápida y exacta para abrir `LA BASE DE SKY/La Base de Sky.makerstudio` en **Maker Studio** el 3 de enero en Madrid y levantar todo el Acto 1 jugable sin improvisar dimensiones, conexiones, tilesets ni eventos.

---

## 1. Estrategia de IDs de Mapa y Estructura en La Base de Sky

La Base de Sky incluye mapas de referencia y pruebas entre `[001]` (`Intro`) y `[075]` (`Región Tiall`).  
**Regla recomendada para la producción en Madrid**:
1. **Conserva temporalmente `[002]`–`[075]`** durante las primeras semanas: sirven como biblioteca viva para copiar eventos complejos ya configurados en español (puertas con flecha, `NameBox`, puentes automáticos `TerrainTag 15`, centros de curación, cámaras).
2. **Crea la carpeta raíz de región Neo-Vértex a partir del ID `[080]`**:

| Map ID | Nombre interno en Maker Studio | Nombre visible (`ShowArea`) | Tipo | Dimensiones (Tiles 32×32) | Rol en el Acto 1 |
| :---: | :--- | :--- | :---: | :---: | :--- |
| **`080`** | `NV_01_DistritoBajo` | Distrito Bajo — Sector 09 | Exterior techado | **42 × 34** | Hub principal del Subsuelo Analógico; conecta Taller, Mercado, Arena y Monorraíl. |
| **`081`** | `NV_02_TallerSora` | Taller Analógico de Sora | Interior | **22 × 18** | Inicio jugable tras prólogo, curación base, elección de inicial, entrega de `:VISORANALOGICO` y duelo de mentoría (`VETERANO_LIGA,Sora`). |
| **`082`** | `NV_03_MercadoNegro` | Callejón del Silicio | Interior / Pasaje | **30 × 22** | Mercado negro de hardware sin telemetría (`:INHIBIDORSENAL`, `:CHIPRUIDO`, `:BATERIAESTATICA`), hackers y conductos con salvajes. |
| **`083`** | `NV_04_ArenaElRele` | Arena Clandestina «El Relé» | Interior subterráneo | **28 × 26** | Jaula Faraday bajo subestación; clasificatorio analógico y **1er combate contra Kael Vance** (`RIVAL_ORACULO,Kael,0` con tutorial ORÁCULO/DESFASE). |
| **`084`** | `NV_05_Monorrail_DistritoSynapse` | Plaza Financiera SYNAPSE | Exterior 2 cotas | **48 × 30** | Estación de Monorraíl, control biométrico SYNAPSE, pasarela elevada (`TerrainTag 15`), clínica corporativa y acceso al Estadio. |
| **`085`** | `NV_06_EstadioCircuito1` | Estadio Circuito 01 — Nodo Vectorial | Gimnasio / Arena | **26 × 36** | Puzle de Nodos de Predicción (3 interruptores de interferencia), entrenadores de telemetría y jefe final del Acto 1: **Nadia Voss** (`LIDER_ORACULO,Nadia`). |

### Topología y Flujo de Navegación del Acto 1

```
                 ┌──────────────────────────────────────────┐
                 │  [085] ESTADIO 1er CIRCUITO (26×36)      │
                 │  Líder: Nadia Voss (Eléctrico / Acero)   │
                 └────────────────────▲─────────────────────┘
                                      │ Puerta Blindada Norte (24,6)
                 ┌────────────────────┴─────────────────────┐
                 │  [084] ESTACIÓN MONORRAÍL &              │
                 │        DISTRITO FINANCIERO SYNAPSE       │
                 │        (48×30 — Puente TerrainTag 15)    │
                 └────────────────────▲─────────────────────┘
                                      │ Viaje en Monorraíl / Torniquete
                                      │ (Requiere SW 220: SW_LICENCIA_PROVISIONAL)
                 ┌────────────────────┴─────────────────────┐
  ┌──────────────┤  [080] DISTRITO BAJO — SECTOR 09 (42×34) ├──────────────┐
  │              │        (Hub del Subsuelo Analógico)      │              │
  │ Puerta Oeste │                                          │ Pasaje Este  │
  ▼ (14,18)      └────────────────────┬─────────────────────┘ (38,16)      ▼
┌─────────────────────────┐           │ Escotilla Sur        ┌──────────────────────────┐
│ [081] TALLER DE SORA    │           │ (22,30)              │ [082] MERCADO NEGRO      │
│       KURODA (22×18)    │           ▼                      │       DE HARDWARE (30×22)│
│ • Inicial + Visor       │ ┌──────────────────────────────┐ │ • Tienda Antitelemetría  │
│ • Terminal de Curación  │ │ [083] ARENA CLANDESTINA      │ │ • Conductos Salvajes     │
└─────────────────────────┘ │       «EL RELÉ» (28×26)      │ └──────────────────────────┘
                            │ • Copa Cortocircuito         │
                            │ • Tuerca · Lena · Bruno      │
                            └──────────────────────────────┘
```

---

## 2. Registro Maestro de Interruptores (`Switches`) y Variables del Acto 1 (Canon Unificado `201–259`)

> **Única fuente de verdad para Maker Studio (verificado contra motor, plugins y guion):**
> - **Motor La Base de Sky**: reserva `1..60` (`1 = STARTING_OVER_SWITCH`, `31 = SHINY_WILD_POKEMON_SWITCH`, `35 = DISABLE_BOX_LINK_SWITCH`, `38 = SUPER_SHINY`, `59 = CAMERA_FANCY`).
> - **Plugin `Plugins/ProtocoloCero/001_Config.rb`**: **`Switch 120` (`FORCE_ORACLE_SWITCH`)** fuerza modo ORÁCULO en cualquier combate y **`Switch 121` (`TELEMETRY_SWITCH`)** fuerza el HUD/telemetría.
> - **Canon Oficial Acto I (`docs/design/ACT1_SCRIPT.md` §0 + `docs/design/ACT1_SIDEQUESTS.md` §0)**:
>   - **`Switches 201..239`** y **`Variables 201..220`**: trama principal, progresión de mapas, decisiones (`D1`–`D3`), puzles de Nodo-7 y hooks de combate (`230` ORÁCULO, `231` Tutorial, `232` Chip Pirata, `234` Forzar Descarte).
>   - **`Switches 240..259`**: **5 Misiones Secundarias del Acto I** (4 switches por misión, ver `ACT1_SIDEQUESTS.md`).
> - **Numeración antigua `101..113` / `Vars 101..104` — DEPRECADA:** NO crear en Maker Studio; usar siempre el ID canónico `201..259` de la tabla de equivalencia inferior.

### Interruptores del Motor y del Plugin `ProtocoloCero` útiles en mapas
- **`Switch 35` (`DISABLE_BOX_LINK_SWITCH`)**: Bloquea acceso remoto al PC durante rondas consecutivas (complementa `Flags = DisableBoxLink` en `map_metadata`).
- **`Switch 59` (`CAMERA_FANCY`)**: Activa paneos cinemáticos suaves de cámara en `[084]` Plaza SYNAPSE y `[085]` Estadio de Nadia Voss.
- **`Switch 120` (`FORCE_ORACLE_SWITCH`)**: Actívalo justo antes de un combate contra un entrenador no-SYNAPSE si quieres simular telemetría ORÁCULO (p. ej. el sparring de graduación contra Sora o SQ-4) y apágalo justo después.
- **`Switch 121` (`TELEMETRY_SWITCH`)**: Fuerza telemetría detallada en pantalla incluso antes de obtener `:VISORANALOGICO`.
- **`Switch 232` (`SW_BATALLA_CHIP_PIRATA`)**: Activa la sobrecarga de chip pirata en `008_BossCinematics.rb` (Final de Copa contra **Bruno**).
- **`Switch 234` (`SW_FORZAR_DESCARTE`)**: Fuerza el próximo encuentro salvaje como «Descartado» en `009_LinkCableAndDescarte.rb` (usado en encuentros únicos de Formas Neo-Vértex de `ACT1_SIDEQUESTS.md`).
- **Comentarios mágicos de evento en La Base de Sky**:
  - `s:Bridge_up` / `s:Bridge_down`: Colocar como comentario en la primera línea de NPCs que caminen sobre o bajo las pasarelas elevadas (`TerrainTag 15`) en `[080]` y `[084]`.

### Tabla Unificada de Interruptores de Progreso de Mapa (`201`–`259` · Mapeo de `101–113` Deprecados)

| ID Canónico | Nombre Oficial (`ACT1_SCRIPT.md`) | ID Antiguo *(Deprecado)* | Cuándo se activa (`ON`) / Efecto en el mundo |
| :---: | :--- | :---: | :--- |
| **`201`** | `SW_PROLOGO_COMPLETO` | ~~`101`~~ | Prólogo terminado; desbloquea movimiento libre y Taller de Sora `[081]`. |
| **`206`** | `SW_INICIAL_ELEGIDO` | ~~`102`~~ | Tras elegir `:HOUNDOUR`, `:TIMBURR` o `:ZORUA` (Nv. 5) en `[081]`; oculta cápsulas restantes. |
| **`207`** | `SW_VISOR_ENTREGADO` | ~~`103`~~ | Sora entrega `:VISORANALOGICO`; habilita telemetría y abre salida a `[080]`. |
| **`210`** | `SW_KAEL1_COMPLETO` | ~~`104`~~ | Tras 1er choque contra `RIVAL_ORACULO,Kael,0` en `[080]`; abre Pasaje Este a `[082]` y activa SQ-1. |
| **`212`** / **`238`** | `SW_LINEA0_ABIERTA` / `SW_MERCADO_INHIBIDOR_OK` | ~~`105`~~ | Tras obtener hardware con Zeta en `[082]` y abrir Línea 0; habilita entrada a `[083]` Arena «El Relé». |
| **`215`–`218`** | `SW_TORNEO_R1..CAMPEON` | ~~`106`~~ | Tras ganar Copa Cortocircuito en `[083]` (`Tuerca`, `Lena`, `Bruno`); habilita graduación con `Sora,1`. |
| **`220`** | `SW_LICENCIA_PROVISIONAL` | ~~`107`~~ | Tras superar graduación con `VETERANO_LIGA,Sora,1` / Cláusula de Orduña; abre Monorraíl a `[084]`. |
| **`221`** | `SW_NODO7_ACCESO` | ~~`108`~~ | Al cruzar el control hacia `[084]` Plaza SYNAPSE; habilita tránsito libre y SQ-5. |
| **`239`** | `SW_KAEL2_SYNAPSE_OK` | ~~`109`~~ | Tras vencer a `RIVAL_ORACULO,Kael,1` (Nv. 18–20) en `[084]`; despeja entrada norte a `[085]`. |
| **`235`** | `SW_NODO7_NODO_ALFA` | ~~`110`~~ | Consola Oeste (`SW_A`) puenteada en `[085]`; desactiva barrera láser `L1`. |
| **`236`** | `SW_NODO7_NODO_BETA` | ~~`111`~~ | Consola Este (`SW_B`) puenteada en `[085]`; desactiva barrera láser `L2`. |
| **`237`** | `SW_NODO7_NODO_GAMMA` | ~~`112`~~ | Nodo Central (`SW_C`) sobrecargado en `[085]`; desactiva barrera láser `L3` hacia Nadia Voss. |
| **`223`–`224`** | `SW_NADIA_DERROTADA` / `SW_INSIGNIA_NODO` | ~~`113`~~ | Tras vencer a `LIDER_ORACULO,Nadia` (Nv. 20–22) en `[085]`; `$player.badges[0] = true`, `D3` (`SW 225`) y Elena (`SW 226–227`). |
| **`240`–`259`** | `SW_SQ1..SQ5_*` | *(Nuevo)* | Reservado para las 5 Misiones Secundarias del Acto I (`ACT1_SIDEQUESTS.md` §0). |

### Variables Canónicas de Mapa del Acto 1 (`201`–`220` · Mapeo de `101–104` Deprecados)

| ID Canónico | Nombre Oficial (`ACT1_SCRIPT.md`) | ID Antiguo *(Deprecado)* | Valores y uso |
| :---: | :--- | :---: | :--- |
| **`202`** | `VAR_ESCENA` | ~~`101`~~ | Checkpoints de progreso (`0` Inicio · `30` Taller · `40` Inicial · `60` Kael v0 · `80` Copa · `90` Licencia · `100` Plaza/Nodo-7 · `110` Nadia · `120` Fin Acto I). |
| **`207`** | `VAR_INICIAL` | ~~`102`~~ | `1 = :HOUNDOUR` · `2 = :TIMBURR` · `3 = :ZORUA`. |
| **`208`** | `VAR_TORNEO_RONDA` | ~~`103`~~ | `0`=Sin inscribir, `1`=Ronda 1 (`Tuerca`), `2`=Ronda 2 (`Lena`), `3`=Final (`Bruno` con `SW 232`). |
| **`209`–`216`** | `REP_*` / `VAR_TONO_*` | ~~`104`~~ | Reputaciones (`209` Subsuelo, `210` SYNAPSE, `211` Comisión, `212` Ruido Blanco, `213` Perfil Riesgo) y tonos (`214–216`). |

---

## 3. Metadatos PBS Listos para Copiar (`PBS/map_metadata_protocolo_cero.txt` y `PBS/town_map_protocolo_cero.txt`)

> **Nota técnica verificada en `065_Compiler/002_Compiler.rb`**: El compilador de La Base de Sky carga automáticamente cualquier archivo `PBS/map_metadata_*.txt` y `PBS/town_map_*.txt` después del archivo base. Cuando construyas los mapas `[080]`–`[085]` en Maker Studio en Madrid, pega este bloque en `LA BASE DE SKY/PBS/map_metadata_protocolo_cero.txt` (solo cuando ya existan los archivos `Data/Map080.rxdata`..`Map085.rxdata` creados desde Maker Studio, para que `validate_compiled_map_metadata` encuentre sus IDs).

```ini
#===============================================================================
# PBS/map_metadata_protocolo_cero.txt — Región Neo-Vértex (Acto 1)
# Añadir una vez creados los mapas [080]–[085] en Maker Studio
#===============================================================================
#-------------------------------
[080]   # Distrito Bajo — Sector 09
Name = Distrito Bajo — Sector 09
Outdoor = true
ShowArea = true
Bicycle = true
Weather = Rain,40
MapPosition = 1,12,15
BattleBack = city
Environment = None
#-------------------------------
[081]   # Taller Analógico de Sora
Name = Taller de Sora
HealingSpot = 80,14,19
MapPosition = 1,12,15
BattleBack = indoor2
#-------------------------------
[082]   # Mercado Negro de Hardware
Name = Callejón del Silicio
ShowArea = true
MapPosition = 1,13,15
BattleBack = cave3
Environment = Cave
#-------------------------------
[083]   # Arena Clandestina El Relé
Name = Arena «El Relé»
ShowArea = true
MapPosition = 1,12,16
BattleBack = indoor1
Flags = DisableBoxLink
#-------------------------------
[084]   # Estación Monorraíl & Distrito Financiero SYNAPSE
Name = Plaza Financiera SYNAPSE
Outdoor = true
ShowArea = true
Bicycle = true
MapPosition = 1,12,12
BattleBack = city
MapSize = 2,11
#-------------------------------
[085]   # Estadio del 1er Circuito — Nodo Vectorial
Name = Estadio Circuito 01
ShowArea = true
MapPosition = 1,12,11
BattleBack = elite1
Flags = DisableBoxLink,Magnetic
```

---

## 4. Planos Detallados de los 6 Mapas del Acto 1

### Leyenda Universal para los Planos ASCII
- `#` : Muro / Edificio / Valla infranqueable
- `=` : Barandilla / Mostrador / Mesa de trabajo (interactuable a través con `Counter` flag)
- `~` : Canal de drenaje / Fuente reflectante
- `+` : Pasarela elevada / Puente (`TerrainTag 15`, transitable por encima y por debajo)
- `:` : Escalera / Rampa de cota
- `▓` : Zona de encuentros salvajes (rejillas de ventilación / chatarra energizada / césped sintético descuidado)
- `D` : Puerta / Warp con transición
- `H` : Terminal de Curación Pokémon (`pbHealAll`)
- `P` : Terminal PC / Red Analógica
- `M` : Mercader / Tienda (`pbPokemonMart`)
- `!` : Trigger de evento al pisar (`Player Touch`)
- `S`, `K`, `N`, `E1..En`, `C1..Cn` : NPCs, Jefes, Entrenadores y Objetos (detallados en la tabla de cada mapa)

---

### MAPA 1 (`[080]`): Distrito Bajo — Sector 09 (Subsuelo Analógico)

- **Dimensiones**: `42 × 34` tiles
- **Tileset base en La Base de Sky**: `Outside.png` (combinando asfalto, fachadas industriales, escaleras y vallas metálicas; en **Maker Studio Capas 4+** añadir rótulos CRT, tuberías de vapor, cables colgantes y charcos reflectantes).
- **Ambientación visual**: Aplicar evento `Parallel Process` con `Screen Tone`: `Tone.new(-45, -30, 15, 25)` (azul cian nocturno/lluvia ácida ligera `Weather = Rain,40`). Puntos de luz cálida ámbar frente al Taller de Sora `(14,18)` y luz roja frente a «El Relé» `(22,30)`.
- **Música (BGM)**:
  - *Provisional incluida en la base*: `Audio/BGM/Game Corner.mid` a `Pitch = 80` (ritmo electrónico grave y nocturno) o `Cave.mid` a `Pitch = 90`.
  - *Definitiva recomendada (`.opus`)*: `NV_Subsuelo_Analogico.opus` (Dark Synth / Lo-Fi Cyberpunk 92 BPM con lluvia de fondo).

#### Plano ASCII (`42 × 34` — vista esquemática con coordenadas clave)

```
X:   01      08      14      21      28      35      41
Y:00 ##################################################
  02 ####[ TORNIQUETES MONORRAÍL NORTE: D1 (21,03) ]###
  04 ##############  !!(T1)  ##########################
  06 ####  ┌──────────┐      │    │  ┌────────────┐  ##
  08 ####  │ BLOQUE   │      │    │  │ SUBESTACIÓN│  ##
  10 ####  │ RESID. A │      │ C1 │  │ EN DESUSO  │  ##
  12 ####  └──────────┘      │    │  │   ▓▓▓▓▓    │  ##
  14 ####════════════++++++++┼++++┼++═════════════╡  ##
  16 ####  ┌────────────┐    │    │  Pasaje Este ─┼─►D3 (39,16) -> [082] Mercado
  18 ####  │ TALLER SORA│    │ N1 │               │  ##
  19 ####  └───[D2]─────┘    │    │  ┌────────────┘  ##
  20 ####      (14,18)       │    │  │ PUESTO RAMEN  ##
  22 ####                    │ N2 │  │  = = = (N3)   ##
  24 ####  ▓▓▓▓▓▓   ~~~~~~~~~┼~~~~┼~~┘               ##
  26 ####  ▓▓E1▓▓   ~~~~~~~~~┼~~~~┼~~  ┌──────────┐  ##
  28 ####  ▓▓▓▓▓▓            │ E2 │    │ ACCESO   │  ##
  30 ####         C2         │ !! │    │«EL RELÉ» │  ##
  31 ####                    └──[D4]───┴──────────┘  ##
  33 ###########################(22,30)################
```

#### Conexiones y Warps de `[080]`
| Código | Origen en `[080]` | Destino | Condición de paso |
| :---: | :---: | :--- | :--- |
| **`D1`** | `(21, 03)` | `[084]` Plaza Financiera SYNAPSE `(08, 25)` | Bloqueado por drones/guardias (`T1` en `Y=04`) hasta activar `SW 220` (`SW_LICENCIA_PROVISIONAL`). |
| **`D2`** | `(14, 18)` | `[081]` Taller de Sora `(11, 16)` | Siempre abierto (refugio principal del jugador). |
| **`D3`** | `(39, 16)` | `[082]` Mercado Negro `(02, 11)` | Se abre tras el primer encuentro contra Kael (`SW 210`). |
| **`D4`** | `(22, 30)` | `[083]` Arena «El Relé» `(14, 03)` | Portero pide equipo ≥ 2 Pokémon; se abre con `SW 212` / `SW 238` (`SW_MERCADO_INHIBIDOR_OK`). |

#### NPCs, Entrenadores y Objetos de `[080]`
| ID | Posición `(X,Y)` | Sprite sugerido (`Graphics/Characters`) | Rol / Diálogo / Combate (`PBS/trainers_protocolo_cero.txt`) |
| :---: | :---: | :--- | :--- |
| **`T1`** | `(20..22, 04)` | `NPC 05` (Guardia SYNAPSE) | **Trigger bloqueo**: *"Control biométrico de SYNAPSE. Sin chip ORÁCULO registrado ni licencia provisional de tránsito, quédate bajo la losa."* Se retira con `SW 220`. |
| **`N1`** | `(20, 18)` | `NPC 12` (Ex-entrenador mayor) | Lore ambiental: explica cómo hace 10 años las calles hervían viendo combates improvisados antes de que ORÁCULO convirtiera cada turno en una tabla actuarial. |
| **`N2`** | `(21, 22)` | `NPC 02` (`s:Bridge_down`) | Joven mensajera que pasa bajo la pasarela metálica (`TerrainTag 15` en fila `Y=14`): pista sobre cómo los movimientos de estado rompen la confianza del visor corporativo. |
| **`N3`** | `(34, 22)` | `NPC 16` (Puesto de Tía Rosario) | Vende `Fresh Water` / `Soda Pop` (electrolitos caseros) y activa curación gratuita (`SW 229`) tras la Copa. |
| **`SQ1`** | `(30, 22)` / `(36, 20)` | `NPC 14` («El Chispas») | **Misión Secundaria SQ-1 (`:q_lote_404`, `SW 240–243`)**: tras `SW 210`, pide rescatar un **Trubbish NV (`form = 2`)** con precinto RFID tras el puesto de Rosario (ver `ACT1_SIDEQUESTS.md`). |
| **`SQ3`** | `(36, 12)` | `NPC 18` (Berta, maquinista) | **Misión Secundaria SQ-3 (`:q_via_muerta`, `SW 248–251`)**: tras `SW 212`, encarga recuperar la caja negra del vagón 03 de Línea 0 (recompensa **`:CABLEENLACE`** + `2 × :BATERIAESTATICA`). |
| **`E1`** | `(15, 22)` | `trainer_POKEMONTRAINER_Brendan` | **1er Choque Rival (`SW 210 == OFF`)**: **Kael Vance** te intercepta al salir del Taller con su nuevo implante ORÁCULO: `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 0)` *(con su línea firma `RIOLU` + soporte SYNAPSE, Nv. 8–9; `canLose` para avanzar aunque se pierda)*. |
| **`E2`** | `(10, 26)` | `trainer_CAMPER` / urbano | Zona de rejillas `▓` con encuentros salvajes urbanos Nv. 5–9 (incluye Formas Neo-Vértex y salvajes Descartados `12 %` en mapa `[080]`) para capturar el 2º/3er miembro del equipo. |
| **`C1`** | `(23, 10)` | `Object ball` | Objeto en suelo: `:BATERIAESTATICA` × 1 (escondido tras pilar bajo la pasarela). |
| **`C2`** | `(13, 30)` | `Object ball` | Objeto en suelo: `:POTION` × 2. |

---

### MAPA 2 (`[081]`): Taller de Sora Kuroda («Analógica Cero»)

- **Dimensiones**: `22 × 18` tiles
- **Tileset base en La Base de Sky**: `Factory interior.png` o `Lab` (`Interior general.png`), usando estanterías metálicas, ordenadores antiguos, mesas de laboratorio y generador lateral.
- **Ambientación visual**: Tono cálido de tungsteno y pantallas verdes de osciloscopio `Tone.new(-10, -15, -20, 10)`. Contrasta con el frío azulado exterior: este lugar se siente humano, artesanal y vivo.
- **Música (BGM)**:
  - *Provisional incluida en la base*: `Audio/BGM/Lab.mid` a `Pitch = 92`.
  - *Definitiva recomendada (`.opus`)*: `NV_Taller_Sora.opus` (Ambient Synth cálido, sintetizador analógico estilo Vangelis/Blade Runner).

#### Plano ASCII (`22 × 18`)

```
X:   00  02  04  06  08  10  12  14  16  18  20 21
Y:00 ##############################################
  01 ## [P] [H]   [OSCILOSCOPIOS / MURAL LIGA]   ##
  02 ## (3,2)(5,2)       (11,2: Trofeo Roto)     ##
  04 ##                  ┌───────────┐           ##
  05 ##  ===BANCO===     │ B1 B2 B3  │   ===     ##
  06 ##  SOLDADURA       └─────▲─────┘   RACKS   ##
  07 ##                     S (11,7)             ##
  09 ##   ┌───────────────────────────────┐      ##
  10 ##   │                               │      ##
  11 ##   │   ZONA DE SPARRING TÁCTICO    │      ##
  12 ##   │      (Tatami / Hormigón)      │      ##
  13 ##   └───────────────────────────────┘      ##
  15 ##         C1 (6,15: Libreta Analógica)     ##
  17 ####################[D1: 11,17]###############
                             │
                     Sale a [080] (14,19)
```

#### Eventos Clave para Maker Studio en `[081]`
1. **`EV01` — Secuencia de Inicio (`Autorun`, Página 1: `SW 201 == OFF`)**:
   - Sora Kuroda (`S` en `11,7`) termina de calibrar un visor de carcasa metálica sin antena de nube.
   - Diálogo del guion (`docs/design/ACT1_SCRIPT.md`): explica que Kael Vance firmó con SYNAPSE Corp., pero que ella rescató tres Pokémon descartados por los filtros de «varianza estadística no rentable» de ORÁCULO.
   - Activa `SW 201 = ON` (`SW_PROLOGO_COMPLETO`), `SW 205 = ON` (`SW_TALLER_VISITADO`) y `VAR 202 = 30`.
2. **`EV02..EV04` — Las 3 Cápsulas Iniciales (`Action Button`, `SW 206 == OFF`, alineadas con `BALANCE_AND_PROGRESSION.md` y `ACT1_SCRIPT.md`)**:
   - **`B1 (09, 05)`**: **`pbAddPokemon(:HOUNDOUR, 5)`** -> `VAR 207 = 1` *(Siniestro/Fuego: ofensiva disruptiva e inmunidad psíquica frente a Porygon/Bronzor de SYNAPSE)*.
   - **`B2 (11, 05)`**: **`pbAddPokemon(:TIMBURR, 5)`** -> `VAR 207 = 2` *(Lucha: rompe directamente los núcleos Acero/Normal de Kael y Nadia Voss; evoluciona a Conkeldurr con `:CABLEENLACE` de SQ-3)*.
   - **`B3 (13, 05)`**: **`pbAddPokemon(:ZORUA, 5)`** -> `VAR 207 = 3` *(Siniestro con `ILLUSION`: máxima fantasía de engaño y `:JUGADACIEGA` contra ORÁCULO)*.
   - Fija `SW 206 = ON`, `VAR 202 = 40`.
3. **`EV05` — Entrega del `:VISORANALOGICO`, Tutorial (`Sora,0`) y Combate de Graduación (`Sora,1`)**:
   - **Página 1 (`SW 206 == ON`, `SW 207 == OFF`)**: Sora entrega `pbReceiveItem(:VISORANALOGICO)` + `pbReceiveItem(:CHIPRUIDO)` y lanza el combate tutorial (`SW 230 = ON`, `SW 231 = ON`, `VAR 204 = 60`, `setBattleRule("canLose")`): `TrainerBattle.start(:VETERANO_LIGA, "Sora", 0)` *(Sentret Nv. 5–8)*. Activa `SW 207 = ON`, `SW 208 = ON`, `VAR 202 = 50`.
   - **Página 2 (SQ-1 Ruta A, `SW 241 == ON`, `SW 242 == OFF`)**: Sora retira el precinto RFID al **Trubbish NV (`form = 2`)** y lo entrega como Descarte (ver `ACT1_SIDEQUESTS.md`).
   - **Página 3 (Tras ganar la Copa Cortocircuito en «El Relé», `SW 218 == ON` y `SW 220 == OFF`)**:
     Sora activa su emulador táctico (`$game_switches[120] = true` — `FORCE_ORACLE_SWITCH`), cura a tu equipo (`pbHealAll`) y lanza el **Examen de Graduación del Subsuelo** en el tatami `(8,11)` vs `(14,11)`:
     `TrainerBattle.start(:VETERANO_LIGA, "Sora", 1)` *(PBS canónico v1: `ROTOM` con `:INTERFERENCIA` + apoyo analógico + `ABSOL` firma con `:IMPREDECIBLE` y `:JUGADACIEGA`, Nv. 15–16, sin robarle `RIOLU` a Kael)*.
     Al terminar, apaga `$game_switches[120] = false`, activa `SW 220 = ON` (`SW_LICENCIA_PROVISIONAL`, `VAR 202 = 90`) y habilita el Monorraíl hacia `[084]`.
4. **`H (5,2)` — Estación Médica Analógica**:
   - Ejecuta `pbPlayME("Pkmn healing")` + `pbHealAll` + mensaje breve: *"Bio-regenerador local completado. Cero paquetes de telemetría enviados a SYNAPSE."*
5. **`P (3,2)` — Terminal PC Local + Calibrador de Dificultad**: Llama a `pbPokeCenterPC` o permite reajustar dificultad llamando a `ProtocoloCero::Difficulty.choose_difficulty_prompt` (`007_LostieQOL.rb`).
6. **`(11,2)` — Trofeo Roto de la Antigua Liga**: Lore interactivo sobre el campeonato que Sora ganó antes de la era ORÁCULO.

---

### MAPA 3 (`[082]`): Mercado Negro de Hardware («Callejón del Silicio»)

- **Dimensiones**: `30 × 22` tiles
- **Tileset base en La Base de Sky**: `Underground path.png` o `Game Corner interior.png` / `Factory interior.png` (pasillos estrechos con mostradores improvisados, cajas apiladas y rejillas traseras).
- **Ambientación visual**: `Tone.new(-35, -10, 5, 20)` (tinte verdoso/magenta de neón clandestino).
- **Música (BGM)**:
  - *Provisional incluida en la base*: `Audio/BGM/Game Corner.mid` (`Pitch = 95`).
  - *Definitiva recomendada (`.opus`)*: `NV_Mercado_Silicio.opus` (Industrial Breakbeat / Bassline tenso).

#### Plano ASCII (`30 × 22`)

```
X:   00    05    10    15    20    25   29
Y:00 ######################################
  02 ##  [PUESTO A: M1]   [PUESTO B: M2] ##
  03 ##   ============     ============  ##
  05 ##                                  ##
  07 ##      N1                 R1       ##
  09 ##  ##########   ###################│#
  11 D1◄─          ───                   │#
     (1,11) Pasillo Central              │#
  13 ##  ##########   ######             │#
  15 ##  │▓▓▓▓▓▓▓▓│   │                  │#
  17 ##  │▓▓ E1 ▓▓│   │   ▓▓▓▓▓▓▓▓▓▓▓    │#
  19 ##  │▓▓ C1 ▓▓│   │   ▓▓▓ C2 ▓▓▓▓    │#
  21 ######################################
```

#### Conexiones, NPCs y Eventos de `[082]`
- **`D1 (01, 11)`**: Regresa a `[080]` Distrito Bajo `(38, 16)`.
- **`M1 (08, 02)` — Traficante de Firmware (Tienda Especial Protocolo Cero)**:
  - Comando de evento `Script`:
    ```ruby
    pbPokemonMart([
      :INHIBIDORSENAL,
      :CHIPRUIDO,
      :BATERIAESTATICA,
      :POKEBALL,
      :POTION,
      :PARALYZEHEAL
    ])
    ```
- **`M2 (21, 02)` — Mercader de Suministros Básicos**: Vende `:GREATBALL` (tras `SW 220`), `:SUPERPOTION`, `:ANTIDOTE`, `:AWAKENING`.
- **`N1 (12, 07)` — Don Cosme (`SQ-2`: `:q_frecuencia_73`, `SW 244–247`)**: Antiguo técnico de sonido del Estadio Municipal; encarga despejar 3 repetidores ocupados por **Murkrow NV (`form = 1`)** en la zona sur `▓` / Línea 0. Recompensa: **Módulo de Escaneo Descarte** para el Visor + captura garantizada de Murkrow NV + MT `:TAUNT` (Cosme) o tutor `:JUGADACIEGA` (Zeta).
- **`E1 (07, 17)` — Prueba de Acceso en los Conductos**:
  - `TrainerBattle.start(:CORREDOR_ANALOGICO, "Brais")` *(renombrado desde `Dante` para evitar colisión con Líder 4 Dante Okoro; PBS: Scraggy Nv. 10, Blitzle Nv. 11)*.
- **`R1 (22, 07)` — Contacto del Colectivo Ruido Blanco («Zeta», `SW 238 == OFF`)**:
  - Comprueba que llevas al menos 2 Pokémon en el equipo (`$player.party.length >= 2`, `SW 213 = ON`) y el `:VISORANALOGICO`, te entrega gratuitamente `pbReceiveItem(:INHIBIDORSENAL)` y `pbReceiveItem(:BATERIAESTATICA)`, explica cómo romper la confianza de ORÁCULO y desbloquea la entrada a **«El Relé» `[083]`** (`SW 212 = ON`, `SW 238 = ON`, `SW 228 = ON`, `VAR 202 = 70`).
- **Zona Sur `▓` (`X:05..10, Y:15..19` y `X:18..26, Y:17..19`) — Conductos de Disipación Térmica**:
  - Encuentros salvajes de nivel `7–11` (incluye Formas Neo-Vértex y salvajes Descartados `12 %` en mapa `[082]`) para ampliar el equipo a 3–4 Pokémon con movimientos de estado/disrupción antes del torneo.
- **`C1 (07, 19)`**: Objeto `:CHIPRUIDO` × 1.
- **`C2 (21, 19)`**: Objeto `:PARALYZEHEAL` × 2 (clave contra equipos eléctricos del Acto 1).

---

### MAPA 4 (`[083]`): Arena Clandestina «El Relé»

- **Dimensiones**: `28 × 26` tiles
- **Tileset base en La Base de Sky**: `Gyms interior.png` o `Factory interior.png` (combinando verjas metálicas de jaula Faraday, generadores en las esquinas y plataforma de combate central).
- **Metadatos clave**: `BattleBack = indoor1`, `Flags = DisableBoxLink`.
- **Ambientación visual**: Oscuridad industrial con foco central intenso sobre el ring `Tone.new(-30, -25, -10, 35)`.
- **Música (BGM)**:
  - *Provisional incluida en la base*: `Audio/BGM/Triple Triad.mid` o `Battle Frontier.mid` (tensión competitiva subterránea).
  - *Combates del torneo*: `Audio/BGM/Battle trainer.ogg`.

#### Plano ASCII (`28 × 26`)

```
X:   00    05    10   14   18    23   27
Y:00 ####################################
  02 #############[D1: 14,02]############
  04 ##  [H]        │    │        [PC] ##
  05 ## (4,4)    ═══╡ REG╞═══    (23,4)##
  06 ##            J1(14,5)            ##
  08 ##  ┌──────────────────────────┐  ##
  10 ##  │   JAULA FARADAY — RING   │  ##
  12 ##  │                          │  ##
  14 ##  │    [P_JUG]    [P_RIV]    │  ##
  15 ##  │     (9,14)    (18,14)    │  ##
  17 ##  │                          │  ##
  19 ##  └──────────────────────────┘  ##
  21 ##   P1   P2   P3   P4   P5   P6  ##  <- Público clandestino
  23 ##         [SORA: observa final]  ##
  25 ####################################
```

#### Guion de Eventos de la Copa Cortocircuito en `[083]` (IDs 100 % sincronizados con `PBS/trainers_protocolo_cero.txt`)
- **`D1 (14, 02)`**: Sube de vuelta a `[080]` Distrito Bajo `(22, 31)`.
- **`H (04, 04)`**: Banco de baterías médicas (`pbHealAll`) disponible antes y entre rondas.
- **`P1 (06, 21)` — Nico «el Ciego» (`SQ-4`: `:q_cuota_cero`, `SW 252–255`)**: Disponible tras Ronda 1 (`SW 215 == ON`). Reto de exhibición con `SW 120` (`FORCE_ORACLE_SWITCH`) contra matón del Mercado Gris (`CORREDOR_ANALOGICO,Brais`): ganar provocando ≥ 1 DESFASE (`VAR 205 >= 1`) entrega `:CHIPRUIDO`, `:BLACKSLUDGE` y desbloquea el **Tutor Táctico** (`KNOCKOFF`, `PAINSPLIT`, `ENCORE`) en la barra (`SW 255 = ON`); perder a propósito otorga `2.000 Cr.` y `VAR 213 += 8` (ver `ACT1_SIDEQUESTS.md`).
- **`J1 (14, 05)` — Don Rufino (Organizador y Árbitro de la Copa Cortocircuito)** controlado por `VAR 208` (`VAR_TORNEO_RONDA`):
  - **Inscripción (`SW 214 == OFF`)**: 500 Cr. (o deuda si falta dinero) y equipo ≥ 2 Pokémon (`SW 213 == ON`); fija `SW 214 = ON`, `VAR 208 = 0`, `VAR 202 = 80`.
  - **Ronda 1 (`VAR 208 == 0`)**: Teletransporta al jugador a `(09, 14)` mirando a la derecha, entra rival hasta `(18, 14)`:
    `TrainerBattle.start(:CORREDOR_ANALOGICO, "Tuerca")` *(Nv. 10–11, sin ORÁCULO)* -> Si gana: `SW 215 = ON`, `VAR 208 = 1`, `pbHealAll`. *(Opcional en clasificatorio previo o revanchas: `HACKER_SUBSUELO,Vera` y `CORREDOR_ANALOGICO,Kira`.)*
  - **Ronda 2 / Semifinal (`VAR 208 == 1`)**: Entra **Lena «Lente Roto»**:
    `TrainerBattle.start(:CORREDOR_ANALOGICO, "Lena")` *(Nv. 11–12, sin ORÁCULO)* -> Si gana: `SW 216 = ON`, `VAR 208 = 2`, `pbHealAll`.
  - **Final de la Copa Cortocircuito (`VAR 208 == 2`)**: Entra **Bruno «Mandíbula» Kessler** con chip pirata ilegal. Activar `$game_switches[230] = true` (`SW_BATALLA_ORACULO`), `$game_switches[232] = true` (`SW_BATALLA_CHIP_PIRATA` — hook de sobrecarga en `008_BossCinematics.rb`) y `$game_variables[204] = 45`:
    `TrainerBattle.start(:CORREDOR_ANALOGICO, "Bruno")` *(Poochyena, Koffing, Mightyena, Nv. 12–14)*. Al terminar, apagar `SW 230` y `SW 232`. Si gana: `SW 217 = ON`, `SW 218 = ON`, `VAR 208 = 3`, decisión **`D2`** (`SW 219 = SW_BRUNO_PERDONADO`) y aparición del **Inspector Ismael Orduña** (`ACT1_SCRIPT.md` §U-08).
  - **Cierre en el Ring**: Sora Kuroda te cita de vuelta en su Taller `[081]` para el **combate de graduación (`VETERANO_LIGA,Sora,1`, Nv. 15–16)** antes de subir hacia la superficie corporativa (`SW 220 = ON`).

---

### MAPA 5 (`[084]`): Estación de Monorraíl & Distrito Financiero de SYNAPSE

- **Dimensiones**: `48 × 30` tiles
- **Tileset base en La Base de Sky**: `Outside.png` (aceras limpias, edificios acristalados estilo `Lugano CC`, fuentes simétricas y puente elevado configurado con `TerrainTag 15`).
- **Contraste estético brutal**: Al salir del monorraíl, el tono oscuro y lluvioso del Subsuelo desaparece por completo -> `Tone.new(10, 15, 25, -15)` (blanco quirúrgico, cristal frío, saturación baja y pantallas gigantes corporativas).
- **Música (BGM)**:
  - *Provisional incluida en la base*: `Audio/BGM/Cedolan City.mid` a `Pitch = 88` (solemne, frío, urbano).
  - *Definitiva recomendada (`.opus`)*: `NV_Plaza_Synapse.opus` (Minimal Techno / Ambient Corporativo cristalino y aséptico).

#### Plano ASCII (`48 × 30` — incluye Pasarela Elevada `TerrainTag 15`)

```
X:   00     08     16     24     32     40    47
Y:00 ############################################
  02 ##################[D2: 24,02]###############  -> [085] Estadio 1er Circuito
  04 ##  ┌─────────┐    !!(K1)    ┌──────────┐ ##
  06 ##  │ CLÍNICA │              │ SEDE     │ ##
  08 ##  │ SYNAPSE │   [HOLO_EM]  │ DATOS    │ ##
  09 ##  └──[D3]───┘    (24,08)   │ ORÁCULO  │ ##
  11 ##     (8,9)        E2       └──────────┘ ##
  13 ##      :                        :        ##
  14 ##══════:++++++[PUENTE TT15]+++++:════════##  <- Cota superior (pasarela cristal)
  16 ##      :           │  │         :        ##
  18 ##                  │E1│         C1(39,18)##
  20 ##  ┌──────────┐    │  │    ~~~~~~~~~~~~  ##
  22 ##  │ ESTACIÓN │    │  │    ~~ FUENTE ~~  ##
  24 ##  │MONORRAÍL │            ~~~~~~~~~~~~  ##
  25 ##  └──[D1]────┘     N1          N2       ##
  27 #######(8,25)###############################
  29 ############################################
```

#### Conexiones, Entrenadores ORÁCULO y Eventos de `[084]` (IDs exactos de `PBS/trainers_protocolo_cero.txt`)
- **`D1 (08, 25)`**: Monorraíl de regreso a `[080]` Distrito Bajo `(21, 04)`. Al entrar por primera vez activa `SW 221 = ON` (`SW_NODO7_ACCESO`, `VAR 202 = 100`).
- **`D3 (08, 09)` — Clínica Oficial SYNAPSE** (`HealingSpot = 84,8,10`):
  - La terminal médica escanea tu ID: *"ADVERTENCIA: Usuario sin implante ORÁCULO activo. Probabilidad estimada de victoria en Circuito 01: 3.1%."* Luego cura al equipo normalmente.
- **`N2 (36, 22)` — Tomás, becario de mantenimiento (`SQ-5`: `:q_turno_noche`, `SW 256–259`)**: Pide despejar un **Bronzor NV (`form = 1`)** atascado en la válvula criogénica de los Canales de Refrigeración. Recompensa: encuentro único Bronzor NV + MT `:VOLTSWITCH` (proteger a Tomás) o MT `:PROTECT` (informar a Nadia) + compuerta de atajo directo a `[080]` (`SW 258 = ON`).
- **`E1 (24, 18)` — Bajo la Pasarela de Cristal (`s:Bridge_down`)**:
  - `TrainerBattle.start(:CORREDOR_DATOS, "Iker")` *(PBS exacto: Wattrel Nv. 16, Voltorb Nv. 17)*.
- **`E2 (21, 11)` — Escalinata del Obelisco**:
  - `TrainerBattle.start(:ANALISTA_SYNAPSE, "Clara")` *(renombrada desde `Lia` para reservar Lía a la hija fallecida de Elena Moreau; PBS: Bronzor Nv. 17, Porygon Nv. 18 con `EVIOLITE`)*.
- **`[HOLO_EM] (24, 08)` + Encuentro `K1 (24, 04)` — 2º Duelo contra Kael Vance (`SW 239 == OFF`)**:
  - Activa temporalmente **`Switch 59` (`CAMERA_FANCY = ON`)** para mostrar la transmisión pública de **Elena Moreau** en el obelisco holográfico.
  - Frente a las puertas del Estadio te espera **Kael Vance**, ya sincronizado al 100 % con **ORÁCULO v4**, decidido a impedir que te estrelles contra Nadia Voss:
    `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 1)` *(PBS canónico v1 con su línea firma `RIOLU`/`LUCARIO` + `PORYGON2` + `MAGNETON`, Nv. 18–20; diálogos mid-battle activos en `008_BossCinematics.rb`)*.
  - Al derrotarlo y provocar un DESFASE frente a las cámaras exteriores del estadio, **Nadia Voss** autoriza personalmente tu ingreso al Nodo Vectorial: `SW 239 = ON` (`SW_KAEL2_SYNAPSE_OK`).
- **`D2 (24, 02)`**: Entrada principal a `[085]` Estadio del 1er Circuito `(13, 33)`.
- **`C1 (39, 18)`**: Objeto `:BATERIAESTATICA` × 2 sobre la terraza Este (accesible subiendo la rampa `:` en `(08,13)` y cruzando el puente `TerrainTag 15`).

---

### MAPA 6 (`[085]`): Estadio del 1er Circuito — Nodo Vectorial (Líder Nadia Voss)

- **Dimensiones**: `26 × 36` tiles
- **Tileset base en La Base de Sky**: `Trainer Tower interior.png` o `Gyms interior.png` (suelos tecnológicos limpios, barreras eléctricas, consolas y tarima elevada de líder).
- **Metadatos clave**: `BattleBack = elite1`, `Flags = DisableBoxLink,Magnetic`.
- **Concepto visual — «El Estadio Vacío»**: A ambos lados de la pista (`X:01..04` y `X:21..24`) hay gradas diseñadas para miles de espectadores, pero están **completamente a oscuras y vacías**, ocupadas por torres de servidores refrigerados y cámaras robóticas de telemetría.
- **Música (BGM)**:
  - *Provisional incluida en la base*: `Audio/BGM/Gym.mid` a `Pitch = 85` (pulso tenso y calculador).
  - *Combate contra Nadia Voss*: `Audio/BGM/Battle Gym Leader.mid` (o pista `.opus` propia `NV_Boss_NadiaVoss.opus` — Electro/Industrial de alta precisión a 138 BPM).

#### Mecánica del Puzle de Gimnasio: «Inyección de Ruido en los 3 Nodos de Telemetría»
Tres barreras láser (`L1`, `L2`, `L3`) bloquean el pasillo central porque los sensores del estadio exigen firma ORÁCULO. El jugador debe puentear con su `:VISORANALOGICO` **3 consolas de telemetría (`SW_A`, `SW_B`, `SW_C`)** evitando haces de cámaras de seguridad o derrotando a los custodios de SYNAPSE.

#### Plano ASCII (`26 × 36`)

```
X:   00   04   08   13   18   21  25
Y:00 ################################
  02 ##[SERVIDORES]┌──────┐[SERVID.]##
  04 ##            │  NV  │         ##  <- NV (13,04): LÍDER NADIA VOSS
  06 ##            └──┬───┘         ##
  08 ##               │             ##
  09 ##══════════[L3: SW 237]═══════##  <- Barrera Láser 3
  11 ##      ┌────────┴────────┐    ##
  12 ##      │  [SW_C] (13,12) │    ##  <- Nodo Central de Telemetría
  13 ##      │    E2 (13,14)   │    ##
  15 ##══════╪═══[L2: SW 236]═══════##  <- Barrera Láser 2
  17 ##  ┌───┴───┐         ┌───┴──┐ ##
  19 ##  │[SW_A] │         │[SW_B]│ ##  <- SW_A (6,19) / SW_B (19,19)
  20 ##  │ CAM_1 │         │  E1  │ ##
  22 ##  └───┬───┘         └───┬──┘ ##
  24 ##══════╪═══[L1: SW 235]═══════##  <- Barrera Láser 1 (abre paso lateral tras SW_A)
  26 ##      └────────┬────────┘    ##
  28 ##  [GRADA       │     [GRADA  ##
  30 ##   VACÍA]   G1(11,30) VACÍA] ##  <- G1: Comisario de Circuito
  32 ##               │             ##
  34 #############[D1: 13,34]########
                      │
              Sale a [084] (24,03)
```
*(Trazado en Maker Studio: la rama Oeste hacia `SW_A (06,19)` nace justo ANTES de la barrera `L1` en `Y=26 -> X=06 -> Y=19` con un dron/cámara de sigilo `CAM_1`; al pulsar `SW_A` (`SW 235 = ON`), cae `L1` dando acceso al ala Este `E1 + SW_B (19,19)`; al pulsar `SW_B` (`SW 236 = ON`), cae `L2` hacia el nodo central `E2 + SW_C (13,12)`; al pulsar `SW_C` (`SW 237 = ON`, `SW 222 = ON`), cae `L3` hacia Nadia Voss).*

#### Tabla de Entrenadores y Eventos de `[085]` (IDs exactos de `PBS/trainers_protocolo_cero.txt`)
| Evento | Posición `(X,Y)` | Configuración en Maker Studio |
| :---: | :---: | :--- |
| **`D1`** | `(13, 34)` | Salida a `[084]` Plaza Financiera SYNAPSE `(24, 03)`. |
| **`G1`** | `(11, 30)` | **Comisario de Pista**: Explica las reglas del Circuito 01 (tipos Eléctrico/Acero de Nadia Voss, Trampa Rocas y relevos con Voltiocambio) y regala `1 × :BATERIAESTATICA` si `SW 224 == OFF`. |
| **`CAM_1`** | `(06, 20)` | Dron óptico rotatorio de sigilo: si te enfoca, suena alarma y retrocedes 4 tiles (`VAR 219 += 1`); si pasas por su espalda alcanzas `SW_A`. |
| **`SW_A`** | `(06, 19)` | Consola Nodo Alfa: SE electrónico, mensaje `"[VISOR ANALÓGICO] Paquetes corruptos inyectados en Nodo Alfa. Barrera L1 desactivada."`, `SW 235 = ON`. |
| **`E1`** | `(19, 20)` | *(Si no se combatió aún en `[084]` o como refuerzo)* `TrainerBattle.start(:ANALISTA_SYNAPSE, "Clara")` o segundo dron óptico custodiando `SW_B`. |
| **`SW_B`** | `(19, 19)` | Consola Nodo Beta: `SW 236 = ON`, desactiva barrera `L2`. |
| **`E2`** | `(13, 14)` | **Guardián del Núcleo**: `TrainerBattle.start(:OPERADOR_ORACULO, "Marco")` *(PBS exacto: Helioptile Nv. 19, Klink Nv. 20)*. |
| **`SW_C`** | `(13, 12)` | Consola Nodo Gamma: `SW 237 = ON`, `SW 222 = ON`, desactiva barrera `L3` y atenúa las luces del estadio (`Tone.new(-20, -10, 20, 15)`). |
| **`NV`** | `(13, 04)` | **JEFA DEL ACTO 1 — LÍDER NADIA VOSS** (`LIDER_ORACULO,Nadia`):<br>1. Diálogo previo serio (`ACT1_SCRIPT.md`): Nadia admite que el estadio vacío tampoco le agrada, pero explica por qué confió en la promesa de seguridad absoluta de ORÁCULO.<br>2. **Combate Jefe**: `setBattleRule("terrain", :Electric)` + `TrainerBattle.start(:LIDER_ORACULO, "Nadia")` *(PBS exacto: Voltorb Nv. 20 con `:INTERFERENCIA` y `LIGHTCLAY`, Ferroseed Nv. 21 con `STEALTHROCK` y `ROCKYHELMET`, Magneton Nv. 22 con `:CORTACIRCUITO` y `ANALYTIC`; `008_BossCinematics.rb` gestiona sus diálogos mid-battle y apaga el Campo Eléctrico al provocar DESFASE)*.<br>3. **Post-Combate y Cierre del Acto 1**:<br>   • Activa `SW 223 = ON` (`SW_NADIA_DERROTADA`), `SW 224 = ON` (`SW_INSIGNIA_NODO`) y `VAR 202 = 110`.<br>   • Otorga la **1ª Insignia de Circuito (Insignia Nodo)**: `$player.badges[0] = true` + `pbPlayME("Badge get")`.<br>   • Decisión moral **`D3` (Registro Descarte)** de Nadia Voss (`SW 225` en `ACT1_SCRIPT.md` §N-07).<br>   • Al salir al mirador/plaza, se dispara el contacto holográfico de **Elena Moreau** (`SW 226 = ON`, `SW 227 = ON`, `VAR 201 = 2`, `VAR 202 = 120`), abriendo la ruta hacia la **Fundición de Mateo Cinder (Acto 2)**. |

---

## 5. Orden Óptimo de Construcción en Maker Studio (Checklist para Madrid)

1. **Crear los 6 mapas vacíos `[080]`–`[085]`** en Maker Studio con las dimensiones y tilesets exactos de la Tabla 1.
2. **Pintar primero solo Capa 1 (suelo) y Capa 2 (muros/colisiones)** + colocar los warps (`D1..D4`) para poder caminar de `[081]` a `[085]` en menos de 30 minutos.
3. **Activar el visualizador de pasabilidad (`Debug Passability`)** incluido en La Base de Sky para verificar que ningún mostrador, rampa o puente (`TerrainTag 15` en `[080]` y `[084]`) tenga tiles mal bloqueados.
4. **Guardar `PBS/map_metadata_protocolo_cero.txt`** con el bloque de la Sección 3 y pulsar **`F6`** dentro del juego en modo debug para compilarlo al instante sin reiniciar.
5. **Colocar los eventos de entrenadores e historia** usando exactamente los switches canónicos (`201–259`) y los nombres verificados de `PBS/trainers_protocolo_cero.txt`:
   - `TrainerBattle.start(:VETERANO_LIGA, "Sora", 0)` *(Tutorial, Nv. 5–8)*
   - `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 0)` *(Callejón, con `RIOLU`, Nv. 8–9)*
   - `TrainerBattle.start(:CORREDOR_ANALOGICO, "Brais")` *(Conductos `[082]`, Nv. 10–11)*
   - `TrainerBattle.start(:CORREDOR_ANALOGICO, "Tuerca")` *(Copa R1 `[083]`, Nv. 10–11)*
   - `TrainerBattle.start(:CORREDOR_ANALOGICO, "Lena")` *(Copa R2 `[083]`, Nv. 11–12)*
   - `TrainerBattle.start(:HACKER_SUBSUELO, "Vera")` / `(:CORREDOR_ANALOGICO, "Kira")` *(Clasificatorio/Subsuelo, Nv. 11–13)*
   - `TrainerBattle.start(:CORREDOR_ANALOGICO, "Bruno")` *(Final Copa `[083]` con `SW 232`, Nv. 12–14)*
   - `TrainerBattle.start(:VETERANO_LIGA, "Sora", 1)` *(Graduación `[081]`, con `ABSOL`, Nv. 15–16)*
   - `TrainerBattle.start(:CORREDOR_DATOS, "Iker")` *(Plaza `[084]`, Nv. 16–17)*
   - `TrainerBattle.start(:ANALISTA_SYNAPSE, "Clara")` *(Plaza `[084]` / Estadio `[085]`, Nv. 17–18)*
   - `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 1)` *(Plaza `[084]`, con `RIOLU`/`LUCARIO`, Nv. 18–20)*
   - `TrainerBattle.start(:OPERADOR_ORACULO, "Marco")` *(Estadio `[085]`, Nv. 19–20)*
   - `TrainerBattle.start(:LIDER_ORACULO, "Nadia")` *(Líder 1 `[085]`, Nv. 20–22)*
6. **Colocar los 5 NPCs de Misiones Secundarias (`SW 240–259`, `ACT1_SIDEQUESTS.md`)**: **El Chispas** (`SQ-1`, `[080]`), **Don Cosme** (`SQ-2`, `[082]`), **Berta** (`SQ-3`, `[080]`/`:CABLEENLACE`), **Nico «el Ciego»** (`SQ-4`, `[083]`) y **Tomás** (`SQ-5`, `[084]`).
7. **Vestir las Capas 4+ de Maker Studio** con neones, cableado, sombras y tonos de pantalla (`Screen Tone`).
