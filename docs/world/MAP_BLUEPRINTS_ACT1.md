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
                                      │ (Requiere Switch 107: Pase Tránsito)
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
                            │ • Torneo Subsuelo            │
                            │ • Rival: Kael Vance (v0)     │
                            └──────────────────────────────┘
```

---

## 2. Registro Maestro de Interruptores (`Switches`) y Variables del Acto 1

> **Verificado contra el motor y plugins**:
> - **Motor La Base de Sky**: reserva `1..60` (`1 = STARTING_OVER_SWITCH`, `31 = SHINY_WILD_POKEMON_SWITCH`, `35 = DISABLE_BOX_LINK_SWITCH`, `38 = SUPER_SHINY`, `59 = CAMERA_FANCY`).
> - **Mapas y Progreso Físico (este plano)**: `Switches 101..119` y `Variables 101..106`.
> - **Plugin `Plugins/ProtocoloCero/001_Config.rb`**: **`Switch 120` (`FORCE_ORACLE_SWITCH`)** fuerza modo ORÁCULO en cualquier combate (útil para el sparring simulado de Sora o rivales con chip pirata) y **`Switch 121` (`TELEMETRY_SWITCH`)** fuerza el HUD/telemetría.
> - **Ramificaciones Narrativas (`docs/design/ACT1_SCRIPT.md` §0)**: `Switches 201..233` y `Variables 201..220` registran decisiones morales (`D1` ORÁCULO Lite, `D2` Copa, `D3` Registro Descarte de Nadia) y contadores de reputación (`REP_SUBSUELO`, `REP_SYNAPSE`, `REP_COMISION`, `REP_RUIDO`).

### Interruptores del Motor y del Plugin `ProtocoloCero` útiles en mapas
- **`Switch 35` (`DISABLE_BOX_LINK_SWITCH`)**: Bloquea acceso remoto al PC durante rondas consecutivas (complementa `Flags = DisableBoxLink` en `map_metadata`).
- **`Switch 59` (`CAMERA_FANCY`)**: Activa paneos cinemáticos suaves de cámara en `[084]` Plaza SYNAPSE y `[085]` Estadio de Nadia Voss.
- **`Switch 120` (`FORCE_ORACLE_SWITCH`)**: Actívalo justo antes de un combate contra un entrenador no-SYNAPSE si quieres simular telemetría ORÁCULO (p. ej. el sparring de graduación contra Sora con visor emulado) y apágalo justo después.
- **`Switch 121` (`TELEMETRY_SWITCH`)**: Fuerza telemetría detallada en pantalla incluso antes de obtener `:VISORANALOGICO` si se desea en una escena guiada.
- **Comentarios mágicos de evento en La Base de Sky**:
  - `s:Bridge_up` / `s:Bridge_down`: Colocar como comentario en la primera línea de NPCs que caminen sobre o bajo las pasarelas elevadas (`TerrainTag 15`) en `[080]` y `[084]`.

### Interruptores de Progreso de Mapa — Acto 1 (`101`–`113`)

| ID | Nombre en Maker Studio | Cuándo se activa (`ON`) | Efecto en el mundo |
| :---: | :--- | :--- | :--- |
| `101` | `A1_Prologo_Completado` | Al terminar la secuencia de apertura en `[081]`. | Desbloquea movimiento libre en el Taller de Sora (`SW 201` en guion). |
| `102` | `A1_Inicial_Elegido` | Tras elegir `:HOUNDOUR`, `:TIMBURR` o `:ZORUA` (Nv. 5) en `[081]`. | Oculta la elección restante y habilita entrega del visor (`SW 206`). |
| `103` | `A1_Visor_Analogico_Recibido` | Sora entrega `:VISORANALOGICO` en `[081]`. | Habilita telemetría de Entropía/Confianza y abre salida a `[080]` (`SW 207`). |
| `104` | `A1_Kael_Callejon_Completado` | Tras el 1er choque contra `RIVAL_ORACULO,Kael` (v0, Nv. 8–9) en `[080]`. | Abre el Pasaje Este hacia `[082]` Mercado Negro de Hardware (`SW 210`). |
| `105` | `A1_Mercado_Inhibidor_Obtenido` | Al obtener `:INHIBIDORSENAL` y `:CHIPRUIDO` en `[082]`. | Abre la inscripción al torneo clandestino en `[083]` Arena «El Relé». |
| `106` | `A1_Rele_Torneo_Ganado` | Tras superar las rondas clandestinas en `[083]` (`Dante`, `Vera`, `Kira`). | Habilita el combate de graduación analógica contra `VETERANO_LIGA,Sora` (Nv. 15–16). |
| `107` | `A1_Sora_Graduacion_Superada` | Tras vencer a `VETERANO_LIGA,Sora` en `[081]` / `[083]`. | Entrega Pase/Licencia Provisional para subir en Monorraíl a `[084]` (`SW 220`). |
| `108` | `A1_Monorrail_Desbloqueado` | Al cruzar por primera vez el control hacia `[084]`. | Habilita tránsito libre bidireccional en monorraíl `[080]` <-> `[084]`. |
| `109` | `A1_Kael_Synapse_Derrotado` | Tras vencer a `RIVAL_ORACULO,Kael,1` (v1, Nv. 18–20) en `[084]`. | Despeja el acceso norte hacia `[085]` Estadio del 1er Circuito. |
| `110` | `A1_Gym1_Nodo_Alfa_Off` | Al puentear la consola Oeste (`SW_A`) en `[085]`. | Desactiva la barrera láser `L1` del Estadio de Nadia Voss. |
| `111` | `A1_Gym1_Nodo_Beta_Off` | Al puentear la consola Este (`SW_B`) en `[085]`. | Desactiva la barrera láser `L2` del Estadio de Nadia Voss. |
| `112` | `A1_Gym1_Nodo_Gamma_Off` | Al sobrecargar el nodo central (`SW_C`) en `[085]`. | Desactiva la barrera láser `L3` hacia la plataforma de Nadia Voss. |
| `113` | `A1_Medalla_Nodo_Obtenida` | Tras vencer a `LIDER_ORACULO,Nadia` (Nv. 20–22) en `[085]`. | `$player.badges[0] = true` (Insignia Nodo), decisión `D3` y holograma de Elena Moreau (`SW 223..227`). |

### Variables de Mapa del Acto 1 (`101`–`104`)

| ID | Nombre en Maker Studio | Valores y uso |
| :---: | :--- | :--- |
| `101` | `V_Progreso_Acto1` | `0`=Inicio, `1`=Inicial+Visor, `2`=Kael v0 superado, `3`=Mercado completado, `4`=Torneo El Relé, `5`=Graduación Sora, `6`=Plaza SYNAPSE + Kael v1, `7`=Estadio Nadia completado. |
| `102` | `V_Inicial_Jugador` | `1 = :HOUNDOUR` · `2 = :TIMBURR` · `3 = :ZORUA` (sincronizable con `VAR 207` de `ACT1_SCRIPT.md`). |
| `103` | `V_Ronda_Torneo_Rele` | `0`=Sin inscribir, `1`=Ronda 1 (`CORREDOR_ANALOGICO,Dante`), `2`=Ronda 2 (`HACKER_SUBSUELO,Vera`), `3`=Final (`CORREDOR_ANALOGICO,Kira`), `4`=Campeón del Relé. |
| `104` | `V_Afinidad_Etica_Disrupcion` | Contador ético (`-10..+10`) o mapeado a `VAR 209..216` (`REP_SUBSUELO`, `REP_SYNAPSE`, `VAR_TONO_S/H/R`). |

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
| **`D1`** | `(21, 03)` | `[084]` Plaza Financiera SYNAPSE `(08, 25)` | Bloqueado por drones/guardias (`T1` en `Y=04`) hasta activar `Switch 107` (`A1_Sora_Graduacion_Superada`). |
| **`D2`** | `(14, 18)` | `[081]` Taller de Sora `(11, 16)` | Siempre abierto (refugio principal del jugador). |
| **`D3`** | `(39, 16)` | `[082]` Mercado Negro `(02, 11)` | Se abre tras el primer encuentro contra Kael (`Switch 104`). |
| **`D4`** | `(22, 30)` | `[083]` Arena «El Relé» `(14, 03)` | Portero pide pieza/equipo ≥ 2 Pokémon; se abre con `Switch 105` (`A1_Mercado_Inhibidor_Obtenido`). |

#### NPCs, Entrenadores y Objetos de `[080]`
| ID | Posición `(X,Y)` | Sprite sugerido (`Graphics/Characters`) | Rol / Diálogo / Combate (`PBS/trainers_protocolo_cero.txt`) |
| :---: | :---: | :--- | :--- |
| **`T1`** | `(20..22, 04)` | `NPC 05` (Guardia SYNAPSE) | **Trigger bloqueo**: *"Control biométrico de SYNAPSE. Sin chip ORÁCULO registrado ni licencia provisional de tránsito, quédate bajo la losa."* Se retira con `Switch 107`. |
| **`N1`** | `(20, 18)` | `NPC 12` (Ex-entrenador mayor) | Lore ambiental: explica cómo hace 10 años las calles hervían viendo combates improvisados antes de que ORÁCULO convirtiera cada turno en una tabla actuarial. |
| **`N2`** | `(21, 22)` | `NPC 02` (`s:Bridge_down`) | Joven mensajera que pasa bajo la pasarela metálica (`TerrainTag 15` en fila `Y=14`): pista sobre cómo los movimientos de estado rompen la confianza del visor corporativo. |
| **`N3`** | `(34, 22)` | `NPC 16` (Cocinero puesto) | Vende `Fresh Water` / `Soda Pop` recontextualizados en diálogo como electrolitos caseros baratos al inicio del Acto 1. |
| **`E1`** | `(15, 22)` | `trainer_POKEMONTRAINER_Brendan` | **1er Choque Rival (`Switch 104 == OFF`)**: **Kael Vance** te intercepta al salir del Taller con su nuevo implante ORÁCULO: `TrainerBattle.start(:RIVAL_ORACULO, "Kael")` *(versión 0 en PBS: Porygon Nv. 8, Magnemite Nv. 9; permite avanzar aunque se pierda configurando `canLose`)*. |
| **`E2`** | `(10, 26)` | `trainer_CAMPER` / urbano | Zona de rejillas `▓` con encuentros salvajes urbanos Nv. 5–9 (Magnemite, Voltorb, Shinx, Joltik, Grimer, Poochyena) para capturar el 2º/3er miembro del equipo. |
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
1. **`EV01` — Secuencia de Inicio (`Autorun`, Página 1: `Switch 101 == OFF`)**:
   - Sora Kuroda (`S` en `11,7`) termina de calibrar un visor de carcasa metálica sin antena de nube.
   - Diálogo del guion (`docs/design/ACT1_SCRIPT.md`): explica que Kael Vance firmó con SYNAPSE Corp., pero que ella rescató tres Pokémon descartados por los filtros de «varianza estadística no rentable» de ORÁCULO.
   - Activa `Switch 101 = ON` y `Variable 101 = 0`.
2. **`EV02..EV04` — Las 3 Cápsulas Iniciales (`Action Button`, `Switch 102 == OFF`, alineadas con `BALANCE_AND_PROGRESSION.md` y `ACT1_SCRIPT.md`)**:
   - **`B1 (09, 05)`**: **`pbAddPokemon(:HOUNDOUR, 5)`** -> `Variable 102 = 1` *(Siniestro/Fuego: ofensiva disruptiva e inmunidad psíquica frente a Porygon/Bronzor de SYNAPSE)*.
   - **`B2 (11, 05)`**: **`pbAddPokemon(:TIMBURR, 5)`** -> `Variable 102 = 2` *(Lucha: rompe directamente los núcleos Acero/Normal de Kael y Nadia Voss)*.
   - **`B3 (13, 05)`**: **`pbAddPokemon(:ZORUA, 5)`** -> `Variable 102 = 3` *(Siniestro con `ILLUSION`: máxima fantasía de engaño y `:JUGADACIEGA` contra ORÁCULO)*.
   - Fija `Switch 102 = ON`, `Variable 101 = 1`.
3. **`EV05` — Entrega del `:VISORANALOGICO` (Inicio) y Combate de Graduación (`Switch 106 == ON`)**:
   - **Página 1 (Recién elegido inicial)**: Sora entrega `pbReceiveItem(:VISORANALOGICO)` + `pbReceiveItem(:CHIPRUIDO)`:
     > *"No predice el futuro como ORÁCULO. Hace algo mejor: lee cuándo su algoritmo se vuelve arrogante. Cada vez que rompas su patrón esperado, verás subir su Entropía hasta provocarles un DESFASE."*
     Activa `Switch 103 = ON` y te pide salir a entrenar al Distrito Bajo y conseguir piezas en el Callejón del Silicio `[082]`.
   - **Página 2 (Tras ganar el torneo de «El Relé», `Switch 106 == ON` y `Switch 107 == OFF`)**:
     Sora activa su emulador táctico (`$game_switches[120] = true` — `FORCE_ORACLE_SWITCH` para entrenar contra un visor simulado), cura a tu equipo (`pbHealAll`) y lanza el **Examen de Graduación del Subsuelo** en el tatami `(8,11)` vs `(14,11)`:
     `TrainerBattle.start(:VETERANO_LIGA, "Sora")` *(PBS exacto: Riolu Nv. 15, Rotom Nv. 15 con `:INTERFERENCIA` e `:INHIBIDORSENAL`, Absol Nv. 16 con `:IMPREDECIBLE` y `:JUGADACIEGA`)*.
     Al terminar, apaga `$game_switches[120] = false`, activa `Switch 107 = ON` (`Variable 101 = 5`) y te entrega la credencial/licencia provisional para tomar el Monorraíl hacia `[084]`.
4. **`H (5,2)` — Estación Médica Analógica**:
   - Ejecuta `pbPlayME("Pkmn healing")` + `pbHealAll` + mensaje breve: *"Bio-regenerador local completado. Cero paquetes de telemetría enviados a SYNAPSE."*
5. **`P (3,2)` — Terminal PC Local**: Llama a `pbPokeCenterPC`.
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
- **`M2 (21, 02)` — Mercader de Suministros Básicos**: Vende `:GREATBALL` (tras `Switch 107`), `:SUPERPOTION`, `:ANTIDOTE`, `:AWAKENING`.
- **`E1 (07, 17)` — Prueba de Acceso en los Conductos**:
  - `TrainerBattle.start(:CORREDOR_ANALOGICO, "Dante")` *(PBS exacto: Scraggy Nv. 10, Blitzle Nv. 11)* o práctica libre antes del torneo.
- **`R1 (22, 07)` — Contacto del Colectivo Ruido Blanco («Zeta», `Switch 105 == OFF`)**:
  - Comprueba que llevas al menos 2 Pokémon en el equipo (`$player.party.length >= 2`) y el `:VISORANALOGICO`, te entrega gratuitamente `pbReceiveItem(:INHIBIDORSENAL)` y `pbReceiveItem(:BATERIAESTATICA)`, explica cómo romper la confianza de ORÁCULO y desbloquea la entrada a **«El Relé» `[083]`** (`Switch 105 = ON`, `Variable 101 = 3`).
- **Zona Sur `▓` (`X:05..10, Y:15..19` y `X:18..26, Y:17..19`) — Conductos de Disipación Térmica**:
  - Encuentros salvajes de nivel `7–11` (Magnemite, Voltorb, Koffing, Joltik, Blitzle, Shinx, Murkrow, Rotom 5%) para ampliar el equipo a 3–4 Pokémon con movimientos de estado/disrupción antes del torneo.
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

#### Guion de Eventos del Torneo Clandestino en `[083]` (IDs 100 % existentes en `PBS/trainers_protocolo_cero.txt`)
- **`D1 (14, 02)`**: Sube de vuelta a `[080]` Distrito Bajo `(22, 31)`.
- **`H (04, 04)`**: Banco de baterías médicas (`pbHealAll`) disponible antes y entre rondas.
- **`J1 (14, 05)` — Árbitro del Subsuelo («El Conmutador»)** controlado por `Variable 103`:
  - **Ronda 1 (`V_103 == 0`)**: Teletransporta al jugador a `(09, 14)` mirando a la derecha, entra rival hasta `(18, 14)`:
    `TrainerBattle.start(:CORREDOR_ANALOGICO, "Dante")` *(Scraggy Nv. 10, Blitzle Nv. 11 — si ya se combatió en `[082]`, sirve como revancha oficial en jaula)* -> Si gana, `V_103 = 1`, `pbHealAll`.
  - **Semifinal (`V_103 == 1`)**: Entra hacker especialista en redes y `:JUGADACIEGA`:
    `TrainerBattle.start(:HACKER_SUBSUELO, "Vera")` *(PBS exacto: Joltik Nv. 11, Zorua Nv. 12 con `:JUGADACIEGA`)* -> Si gana, `V_103 = 2`, `pbHealAll`.
  - **Final de la Copa del Relé (`V_103 == 2`)**: Entra la favorita del Subsuelo con habilidad `:IMPREDECIBLE` (opcionalmente activando `$game_switches[120] = true` si en tu variante de escena usa un chip pirata robado para probar DESFASE, apagándolo al terminar):
    `TrainerBattle.start(:CORREDOR_ANALOGICO, "Kira")` *(PBS exacto: Murkrow Nv. 12 con `:IMPREDECIBLE`, Shinx Nv. 13)* -> Si gana, `V_103 = 4`, `Switch 106 = ON`, `Variable 101 = 4`.
  - **Cierre en el Ring**: Sora Kuroda te cita de vuelta en su Taller `[081]` para el **combate de graduación (`VETERANO_LIGA,Sora`, Nv. 15–16)** antes de entregarte el pase hacia la superficie corporativa.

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
- **`D1 (08, 25)`**: Monorraíl de regreso a `[080]` Distrito Bajo `(21, 04)`.
- **`D3 (08, 09)` — Clínica Oficial SYNAPSE** (`HealingSpot = 84,8,10`):
  - La terminal médica escanea tu ID: *"ADVERTENCIA: Usuario sin implante ORÁCULO activo. Probabilidad estimada de victoria en Circuito 01: 3.1%."* Luego cura al equipo normalmente.
- **`E1 (24, 18)` — Bajo la Pasarela de Cristal (`s:Bridge_down`)**:
  - `TrainerBattle.start(:CORREDOR_DATOS, "Iker")` *(PBS exacto: Wattrel Nv. 16, Voltorb Nv. 17)*.
- **`E2 (21, 11)` — Escalinata del Obelisco**:
  - `TrainerBattle.start(:ANALISTA_SYNAPSE, "Lia")` *(PBS exacto: Bronzor Nv. 17, Porygon Nv. 18 con `EVIOLITE`)*.
- **`[HOLO_EM] (24, 08)` + Encuentro `K1 (24, 04)` — 2º Duelo contra Kael Vance (`Switch 109 == OFF`)**:
  - Activa temporalmente **`Switch 59` (`CAMERA_FANCY = ON`)** para mostrar la transmisión pública de **Elena Moreau** en el obelisco holográfico.
  - Frente a las puertas del Estadio te espera **Kael Vance**, ya sincronizado al 100 % con **ORÁCULO v4**, decidido a impedir que te estrelles contra Nadia Voss:
    `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 1)` *(PBS exacto versión 1: Porygon2 Nv. 18 con `EVIOLITE`, Luxio Nv. 19, Magneton Nv. 20 con `:CORTACIRCUITO` y `:CHIPRUIDO`)*.
  - Al derrotarlo y provocar un DESFASE frente a las cámaras exteriores del estadio, **Nadia Voss** autoriza personalmente tu ingreso al Nodo Vectorial: `Switch 109 = ON`, `Variable 101 = 6`.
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
  09 ##══════════[L3: Switch 112]═══##  <- Barrera Láser 3
  11 ##      ┌────────┴────────┐    ##
  12 ##      │  [SW_C] (13,12) │    ##  <- Nodo Central de Telemetría
  13 ##      │    E2 (13,14)   │    ##
  15 ##══════╪═══[L2: Switch 111]═══##  <- Barrera Láser 2
  17 ##  ┌───┴───┐         ┌───┴──┐ ##
  19 ##  │[SW_A] │         │[SW_B]│ ##  <- SW_A (6,19) / SW_B (19,19)
  20 ##  │ CAM_1 │         │  E1  │ ##
  22 ##  └───┬───┘         └───┬──┘ ##
  24 ##══════╪═══[L1: Switch 110]═══##  <- Barrera Láser 1 (abre paso lateral tras SW_A)
  26 ##      └────────┬────────┘    ##
  28 ##  [GRADA       │     [GRADA  ##
  30 ##   VACÍA]   G1(11,30) VACÍA] ##  <- G1: Comisario de Circuito
  32 ##               │             ##
  34 #############[D1: 13,34]########
                      │
              Sale a [084] (24,03)
```
*(Trazado en Maker Studio: la rama Oeste hacia `SW_A (06,19)` nace justo ANTES de la barrera `L1` en `Y=26 -> X=06 -> Y=19` con un dron/cámara de sigilo `CAM_1`; al pulsar `SW_A` (`Switch 110 = ON`), cae `L1` dando acceso al ala Este `E1 + SW_B (19,19)`; al pulsar `SW_B` (`Switch 111 = ON`), cae `L2` hacia el nodo central `E2 + SW_C (13,12)`; al pulsar `SW_C` (`Switch 112 = ON`), cae `L3` hacia Nadia Voss).*

#### Tabla de Entrenadores y Eventos de `[085]` (IDs exactos de `PBS/trainers_protocolo_cero.txt`)
| Evento | Posición `(X,Y)` | Configuración en Maker Studio |
| :---: | :---: | :--- |
| **`D1`** | `(13, 34)` | Salida a `[084]` Plaza Financiera SYNAPSE `(24, 03)`. |
| **`G1`** | `(11, 30)` | **Comisario de Pista**: Explica las reglas del Circuito 01 (tipos Eléctrico/Acero de Nadia Voss, Trampa Rocas y relevos con Voltiocambio) y regala `1 × :BATERIAESTATICA` si `Switch 113 == OFF`. |
| **`CAM_1`** | `(06, 20)` | Dron óptico rotatorio de sigilo: si te enfoca, suena alarma y retrocedes 4 tiles (suma +1 a alertas); si pasas por su espalda alcanzas `SW_A`. |
| **`SW_A`** | `(06, 19)` | Consola Nodo Alfa: SE electrónico, mensaje `"[VISOR ANALÓGICO] Paquetes corruptos inyectados en Nodo Alfa. Barrera L1 desactivada."`, `Switch 110 = ON`. |
| **`E1`** | `(19, 20)` | *(Si no se combatió aún en `[084]` o como refuerzo)* `TrainerBattle.start(:ANALISTA_SYNAPSE, "Lia")` o segundo dron óptico custodiando `SW_B`. |
| **`SW_B`** | `(19, 19)` | Consola Nodo Beta: `Switch 111 = ON`, desactiva barrera `L2`. |
| **`E2`** | `(13, 14)` | **Guardián del Núcleo**: `TrainerBattle.start(:OPERADOR_ORACULO, "Marco")` *(PBS exacto: Helioptile Nv. 19, Klink Nv. 20)*. |
| **`SW_C`** | `(13, 12)` | Consola Nodo Gamma: `Switch 112 = ON`, desactiva barrera `L3` y atenúa las luces del estadio (`Tone.new(-20, -10, 20, 15)`). |
| **`NV`** | `(13, 04)` | **JEFA DEL ACTO 1 — LÍDER NADIA VOSS** (`LIDER_ORACULO,Nadia`):<br>1. Diálogo previo serio (`ACT1_SCRIPT.md`): Nadia admite que el estadio vacío tampoco le agrada, pero explica por qué confió en la promesa de seguridad absoluta de ORÁCULO.<br>2. **Combate Jefe**: `TrainerBattle.start(:LIDER_ORACULO, "Nadia")` *(PBS exacto: Voltorb Nv. 20 con `:INTERFERENCIA` y `LIGHTCLAY`, Ferroseed Nv. 21 con `STEALTHROCK` y `ROCKYHELMET`, Magneton Nv. 22 con `:CORTACIRCUITO` y `ANALYTIC`)*.<br>3. **Post-Combate y Cierre del Acto 1**:<br>   • Activa `Switch 113 = ON` (`A1_Medalla_Nodo_Obtenida`) y `Variable 101 = 7`.<br>   • Otorga la **1ª Insignia de Circuito (Insignia Nodo)**: `$player.badges[0] = true` + `pbPlayME("Badge get")`.<br>   • Decisión moral **`D3` (Registro Descarte)** de Nadia Voss (`SW 225` en `ACT1_SCRIPT.md` §N-07).<br>   • Al salir al mirador/plaza, se dispara el contacto holográfico de **Elena Moreau** (`ACT1_SCRIPT.md` §N-08), abriendo la ruta hacia la **Fundición de Mateo Cinder (Acto 2)**. |

---

## 5. Orden Óptimo de Construcción en Maker Studio (Checklist para Madrid)

1. **Crear los 6 mapas vacíos `[080]`–`[085]`** en Maker Studio con las dimensiones y tilesets exactos de la Tabla 1.
2. **Pintar primero solo Capa 1 (suelo) y Capa 2 (muros/colisiones)** + colocar los warps (`D1..D4`) para poder caminar de `[081]` a `[085]` en menos de 30 minutos.
3. **Activar el visualizador de pasabilidad (`Debug Passability`)** incluido en La Base de Sky para verificar que ningún mostrador, rampa o puente (`TerrainTag 15` en `[080]` y `[084]`) tenga tiles mal bloqueados.
4. **Guardar `PBS/map_metadata_protocolo_cero.txt`** con el bloque de la Sección 3 y pulsar **`F6`** dentro del juego en modo debug para compilarlo al instante sin reiniciar.
5. **Colocar los eventos de entrenadores e historia** usando exactamente los nombres verificados de `PBS/trainers_protocolo_cero.txt`:
   - `TrainerBattle.start(:RIVAL_ORACULO, "Kael")` *(v0, Nv. 8–9)*
   - `TrainerBattle.start(:CORREDOR_ANALOGICO, "Dante")` *(Nv. 10–11)*
   - `TrainerBattle.start(:HACKER_SUBSUELO, "Vera")` *(Nv. 11–12)*
   - `TrainerBattle.start(:CORREDOR_ANALOGICO, "Kira")` *(Nv. 12–13)*
   - `TrainerBattle.start(:VETERANO_LIGA, "Sora")` *(Nv. 15–16)*
   - `TrainerBattle.start(:CORREDOR_DATOS, "Iker")` *(Nv. 16–17)*
   - `TrainerBattle.start(:ANALISTA_SYNAPSE, "Lia")` *(Nv. 17–18)*
   - `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 1)` *(v1, Nv. 18–20)*
   - `TrainerBattle.start(:OPERADOR_ORACULO, "Marco")` *(Nv. 19–20)*
   - `TrainerBattle.start(:LIDER_ORACULO, "Nadia")` *(Nv. 20–22)*
6. **Vestir las Capas 4+ de Maker Studio** con neones, cableado, sombras y tonos de pantalla (`Screen Tone`).
