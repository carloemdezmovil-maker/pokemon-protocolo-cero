# Alineación de Canon P0 — Acto I, Entrenadores, `:CABLEENLACE` y Formas Regionales Neo-Vértex

> **Estado:** Ejecutado en PBS y gráficos (`LA BASE DE SKY/PBS/*_protocolo_cero.txt`, `LA BASE DE SKY/Graphics/Items/CABLEENLACE.png`).  
> **Motor:** La Base de Sky v1.3.2 (Pokémon Essentials v21.1).  
> **Referencia de auditoría:** [`docs/benchmarks/ERIC_LOSTIE_DESIGN_AUDIT.md`](../benchmarks/ERIC_LOSTIE_DESIGN_AUDIT.md) (Gaps P0 #1–#2 y P1 #5/#7).

---

## 1. Resolución de Conflictos de Canon P0 (Acto I)

| Conflicto detectado | Causa raíz | Resolución aplicada en PBS |
|---|---|---|
| **Colisión `Dante` (`CORREDOR_ANALOGICO,Dante`) vs. Líder 4 Dante Okoro** | Entrenador genérico de El Relé compartía nombre con el 4º Líder de Circuito. | Renombrado a **`[CORREDOR_ANALOGICO,Brais]`** en `PBS/trainers_protocolo_cero.txt`. |
| **Colisión `Lia` (`ANALISTA_SYNAPSE,Lia`) vs. Lía Moreau** | Analista genérica de Nodo-7 compartía nombre con la hija fallecida de Elena Moreau. | Renombrada a **`[ANALISTA_SYNAPSE,Clara]`** en `PBS/trainers_protocolo_cero.txt`. |
| **Colisión `Comisionada Orduña` vs. Inspector Ismael Orduña** | `PBS/items_protocolo_cero.txt` (`LICENCIAPROVISIONAL`) usaba género femenino incorrecto. | Corregido a **«Inspector Ismael Orduña»** en `PBS/items_protocolo_cero.txt`. |
| **Kael sin su `RIOLU` firma / Sora robándole `RIOLU`** | `Kael` v0/v1/v2 solo usaba Pokémon eléctricos/Porygon mientras `VETERANO_LIGA,Sora` tenía `RIOLU,15`. | Restaurada la línea **`RIOLU` → `LUCARIO`** en `[RIVAL_ORACULO,Kael]` (v0/v1) y `[RIVAL_ORACULO,Kael,2]` (v2). `Sora` v1 sustituye `RIOLU` por **`SCRAGGY,15`** analógico. |
| **Faltaba la versión tutorial de Sora (`SENTRET`)** | `ACT1_SCRIPT.md` §S-05 pedía tutorial con `SENTRET` Nv. 5–8, pero `VETERANO_LIGA,Sora` (v0) era directamente el combate de mentoría Nv. 15–16. | **`[VETERANO_LIGA,Sora]`** (v0) pasa a ser el tutorial con **`SENTRET` Nv. 6 ("Chispa")**, y **`[VETERANO_LIGA,Sora,1]`** (v1) pasa a ser la mentoría con `SCRAGGY`, `ROTOM` y su as **`ABSOL`**. |
| **Copa Cortocircuito incompleta en PBS** | Faltaban los tres rivales canónicos de `ACT1_SCRIPT.md` §U-04/U-05/U-07 (`Tuerca`, `Lena`, `Bruno`). | Añadidos **`[CORREDOR_ANALOGICO,Tuerca]`**, **`[CORREDOR_ANALOGICO,Lena]`** y **`[CORREDOR_ANALOGICO,Bruno]`** con escala de nivel unificada (**Nv. 10–14**). |
| **Sin objeto evolutivo de enlace analógico (`Gurdurr → Conkeldurr`)** | `ACT1_SCRIPT.md` / `BALANCE_AND_PROGRESSION.md` mencionaban un enlace en el taller sin definición en PBS. | Añadido **`[CABLEENLACE]`** en `PBS/items_protocolo_cero.txt` + icono `48×48` RGBA en `Graphics/Items/CABLEENLACE.png`. |
| **Cero Formas Regionales en PBS del Acto I** | Propuestas en `ERIC_LOSTIE_DESIGN_AUDIT.md` §2 sin archivo PBS ni apariciones salvajes. | Creado `PBS/pokemon_forms_protocolo_cero.txt` con las **4 líneas Neo-Vértex** del Acto I e integradas en `PBS/encounters_protocolo_cero.txt`. |

---

## 2. Tabla Maestra de Entrenadores Unificados (`PBS/trainers_protocolo_cero.txt`)

| Tramo / Rol | ID PBS exacto (`TrainerType,Name,Version`) | Equipo y Niveles | Notas de Canon |
|---|---|---|---|
| **Rival — Callejón (v0)** | `[RIVAL_ORACULO,Kael]` | `PORYGON` (8), `RIOLU` (9, `ORANBERRY`) | Recupera `RIOLU` firma de Kael Vance |
| **Tutorial Entropía (v0)** | `[VETERANO_LIGA,Sora]` | `SENTRET` (6, mote `"Chispa"`) | Simulación tutorial en Taller de Sora |
| **Copa — Ronda 1** | `[CORREDOR_ANALOGICO,Tuerca]` | `RATTATA` (10), `ZUBAT` (11) | Mecánico de Remache |
| **Copa — Ronda 2** | `[CORREDOR_ANALOGICO,Lena]` | `VOLTORB` (11), `GRIMER` (12, `ORANBERRY`) | Ex-corredora «Lente Roto» |
| **Copa — Final (Chip Pirata)** | `[CORREDOR_ANALOGICO,Bruno]` | `POOCHYENA` (12), `KOFFING` (13), `MIGHTYENA` (14, `ORANBERRY`) | Bruno «Mandíbula» Kessler; `LoseText` serio cyberpunk |
| **El Relé — Corredor opcional** | `[CORREDOR_ANALOGICO,Brais]` | `SCRAGGY` (10), `BLITZLE` (11) | Sustituye al antiguo `Dante` genérico |
| **El Relé — Hacker opcional** | `[HACKER_SUBSUELO,Vera]` | `JOLTIK` (11), `ZORUA` (12, `JUGADACIEGA`) | Sin cambios de ID |
| **El Relé — Corredora opcional** | `[CORREDOR_ANALOGICO,Kira]` | `MURKROW` (12, `IMPREDECIBLE`), `SHINX` (13) | Sin cambios de ID |
| **Mentoría / Graduación (v1)** | `[VETERANO_LIGA,Sora,1]` | `SCRAGGY` (15), `ROTOM` (15, `INHIBIDORSENAL`), `ABSOL` (16, `IMPREDECIBLE`, `SITRUSBERRY`) | Apoyo analógico sin robar `RIOLU` |
| **Nodo-7 — Corredor Datos** | `[CORREDOR_DATOS,Iker]` | `WATTREL` (16), `VOLTORB` (17) | Sin cambios |
| **Nodo-7 — Analista SYNAPSE** | `[ANALISTA_SYNAPSE,Clara]` | `BRONZOR` (17), `PORYGON` (18, `EVIOLITE`) | Sustituye a la antigua `Lia` genérica |
| **Rival — Plaza SYNAPSE (v1)** | `[RIVAL_ORACULO,Kael,1]` | `PORYGON2` (18), `MAGNETON` (19, `CHIPRUIDO`), `RIOLU` (20, `SITRUSBERRY`) | As firma `RIOLU` |
| **Nodo-7 — Operador** | `[OPERADOR_ORACULO,Marco]` | `HELIOPTILE` (19), `KLINK` (20) | Sin cambios |
| **Líder 1 — Estadio Nodo-7** | `[LIDER_ORACULO,Nadia]` | `VOLTORB` (20), `FERROSEED` (21), `MAGNETON` (22) | Conserva equipo y `test_protocolo_cero.rb` |
| **Rival — Fundición Cinder (v2)** | `[RIVAL_ORACULO,Kael,2]` | `PORYGON2` (31), `KILOWATTREL` (32), `MAGNEZONE` (32, `CHIPRUIDO`), `LUCARIO` (33, `SITRUSBERRY`) | Evolución de `RIOLU` → `LUCARIO` firma |

*(Los entrenadores de Acto II/III `Nox`, `Soren`, `Vega`, `Tessa`, `Mateo`, `Valen` y `Elena` permanecen íntegros.)*

---

## 3. Formas Regionales «Neo-Vértex» del Acto I (`PBS/pokemon_forms_protocolo_cero.txt`)

Todas las formas se definieron tras verificar que no existen colisiones en `PBS/pokemon_forms.txt` ni en los handlers de `044_Pokemon-related/002_FormHandlers.rb`.

| Línea Neo-Vértex | Form IDs PBS exactos | Tipos | Habilidades (`Normal` / `Oculta`) | Evolución | Justificación de Form Number |
|---|---|---|---|---|---|
| **Murkrow / Honchkrow NV** *(Cuervos de Repetidor)* | `[MURKROW,1]` (`MURKROW_1`) → `[HONCHKROW,1]` (`HONCHKROW_1`) | `DARK,ELECTRIC` | `IMPREDECIBLE`, `VOLTABSORB` / `ANTITELEMETRIA` | `Item,THUNDERSTONE` o `Item,DUSKSTONE` → `HONCHKROW_1` | Libre en `pokemon_forms.txt` y `Graphics/Pokemon/` |
| **Trubbish / Garbodor NV** *(E-Waste Faraday)* | `[TRUBBISH,2]` (`TRUBBISH_2`) → `[GARBODOR,2]` (`GARBODOR_2`) | `POISON,STEEL` | `ANTITELEMETRIA`, `AFTERMATH` / `FILTER` | `Level,32` → `GARBODOR_2` | **`GARBODOR_1.png` ya existe en `Graphics/Pokemon/` (Garbodor Gigantamax)**; usar índice **`2`** evita cargar el sprite Gigantamax por error y mantiene paridad `form 2 → form 2`. |
| **Noibat / Noivern NV** *(Resonancia de Ruido Blanco)* | `[NOIBAT,1]` (`NOIBAT_1`) → `[NOIVERN,1]` (`NOIVERN_1`) | `NORMAL,DRAGON` | `PUNKROCK`, `IMPREDECIBLE` / `INFILTRATOR` | `Level,40` → `NOIVERN_1` | Libre en `pokemon_forms.txt` y `Graphics/Pokemon/` |
| **Bronzor / Bronzong NV** *(Campana de Estadio Vacío)* | `[BRONZOR,1]` (`BRONZOR_1`) → `[BRONZONG,1]` (`BRONZONG_1`) | `STEEL,GHOST` | `ANTITELEMETRIA`, `LEVITATE` / `CURSEDBODY` | `Level,33` → `BRONZONG_1` | Libre en `pokemon_forms.txt` y `Graphics/Pokemon/` |

### Nota técnica sobre evolución de formas regionales en Essentials v21.1
- En `065_Compiler/003_Compiler_CompilePBS.rb` (`compile_pokemon_forms` + `validate_all_compiled_pokemon_forms`) y `043_Pokemon/002_Pokemon.rb` (`species=`), las formas regionales definen `Evolution = <ESPECIE_BASE>,<Método>,<Parámetro>` (como `RATTATA,1` → `RATICATE` o `VULPIX,1` → `NINETALES` en `pokemon_forms.txt`).
- Al evolucionar un Pokémon con `form > 0`, `Pokemon#species=` conserva automáticamente `@form` cuando la especie destino base tiene `default_form < 0`, transformando `MURKROW_1` → `HONCHKROW_1`, `TRUBBISH_2` → `GARBODOR_2`, `NOIBAT_1` → `NOIVERN_1` y `BRONZOR_1` → `BRONZONG_1`.

### Apariciones salvajes añadidas en `PBS/encounters_protocolo_cero.txt`

| Mapa | Tabla | Especie (`PBS ID`) | Nivel | Probabilidad |
|---|---|---|---:|---:|
| `[080]` Distrito Bajo — Callejones de Remache | `Land` | `TRUBBISH_2` | 6–9 | 10 % |
| `[080]` Distrito Bajo — Callejones de Remache | `LandNight` | `TRUBBISH_2` / `MURKROW_1` | 6–9 / 7–9 | 15 % / 10 % |
| `[082]` Callejón del Silicio — Conductos Térmicos | `Cave` | `TRUBBISH_2` / `MURKROW_1` | 8–10 / 9–11 | 5 % / 5 % |
| `[084]` Plaza SYNAPSE & Techos de Nodo-7 | `LandNight` | `MURKROW_1` | 13–16 | 20 % |
| `[086]` Línea 0 — Metro Abandonado | `CaveNight` | `NOIBAT_1` | 9–11 | 5 % |
| `[087]` Canales de Refrigeración (Bajo Nodo-7) | `Cave` | `BRONZOR_1` | 15–18 | 10 % |

---

## 4. Objeto `:CABLEENLACE` (*Cable Enlace Analógico*)

- **Archivo PBS:** `LA BASE DE SKY/PBS/items_protocolo_cero.txt`
- **Definición:**
  - `Name = Cable Enlace` · `NamePlural = Cables Enlace`
  - `Pocket = 1` · `Price = 3000`
  - `FieldUse = OnPokemon` *(idéntico a `THUNDERSTONE` y `LINKINGCORD` en `PBS/items.txt` para habilitar «Usar» sobre el equipo)*
  - `Flags = EvolutionStone,Fling_30` *(dispara los `ItemHandlers::UsableOnPokemon` / `UseOnPokemon` de piedras evolutivas)*
- **Icono:** `LA BASE DE SKY/Graphics/Items/CABLEENLACE.png` (`48×48` RGBA, rejilla `24×24` escalada ×2 `NEAREST`, fondo transparente, cable táctico oscuro/cobre con conectores cian y ámbar).
- **Nota de integración con `Plugins/ProtocoloCero`:** en `PBS/pokemon.txt` base (La Base de Sky), las evoluciones de intercambio como `GURDURR → CONKELDURR` ya aceptan `Evolution = CONKELDURR,Item,LINKINGCORD`. Para que `:CABLEENLACE` dispare esas mismas evoluciones en campo sin editar `PBS/pokemon.txt`, el plugin (`007_LostieQOL.rb` o módulo QOL dedicado) puede tratar `:CABLEENLACE` como alias funcional de `:LINKINGCORD` / evoluciones `:Trade` sin objeto.

---

## 5. Validación Técnica Ejecutada

- **Comprobación estática contra PBS base** (`pokemon.txt`, `pokemon_forms.txt`, `moves.txt`, `abilities.txt`, `items.txt`, `types.txt`, `trainer_types.txt`): **0 errores** (22 entrenadores, 8 formas Neo-Vértex, sumas de encuentro 100 % en todas las tablas).
- **Compilación completa en memoria (`Compiler.compile_pbs_files`) + evolución real de las 4 líneas + `TestPBSIntegrity`**: **8 tests, 0 fallos, 0 errores** (sin borrar ni sobreescribir `Data/*.dat` en disco durante el trabajo en paralelo).
