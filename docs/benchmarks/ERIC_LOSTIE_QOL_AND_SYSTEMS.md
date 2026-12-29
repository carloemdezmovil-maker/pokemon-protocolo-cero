# Auditoría QOL y Dificultad (Escuela Eric Lostie) — Pokémon: Protocolo Cero

> **Documento de arquitectura y benchmark técnico** · Base: *La Base de Sky* (Pokémon Essentials v21.1)  
> **Referencias del género:** *Pokémon Añil*, *Pokémon Ópalo*, *Pokémon Z* (escuela Eric Lostie)  
> **Plataformas objetivo:** PC (Windows/Linux, teclado/mando) y Android/tablet (NaviaXP / JoiPlay, táctil)

---

## 1. Resumen Ejecutivo

Los fangames modernos de la escuela de **Eric Lostie** (*Añil*, *Ópalo*, *Z*) redefinieron el estándar de calidad de vida (QOL) en la comunidad hispanohablante alrededor de cuatro principios:

1. **Cero fricción de grindeo:** acelerar la exploración/combate, eliminar la dependencia de MOs esclavas, preservar consumibles competitivos y facilitar el ajuste de equipo (naturalezas, habilidades, movimientos).
2. **Dificultad elegible con reglas claras:** permitir que tanto jugadores narrativos (*Modo Historia*) como veteranos de *Nuzlocke*/*Hardcore* (*Modo Experto / Clásico Difícil*) convivan en la misma campaña sin rediseñar mapas.
3. **Control anti-overleveling (Level Cap):** tope de nivel ligado a las medallas/insignias para que los combates clave (Líderes, Rivales, Jefes) conserven su tensión táctica.
4. **Claridad de progresión y rejugabilidad:** diario de misiones/encargos (*¿qué hago ahora?*), visibilidad de tipos/stats/rutas y opciones rápidas para *lockes* y partidas repetidas.

Al auditar el código fuente de **La Base de Sky** (`LA BASE DE SKY/Data/Scripts/`), constatamos que **la base ya incluye ~75% del paquete QOL moderno**, pero carecía de los sistemas de **Dificultad ligada a ORÁCULO**, **Level Cap por insignias**, **bloqueo de curación en bolsa en combates de entrenador**, y **Diario de Misiones / Contratos** que exige *Protocolo Cero* tanto en PC como en Android.

El plugin [`007_LostieQOL.rb`](../../LA%20BASE%20DE%20SKY/Plugins/ProtocoloCero/007_LostieQOL.rb) cubre exactamente esas brechas sin duplicar ni romper ningún sistema nativo de *La Base de Sky* ni el núcleo ORÁCULO (`001`–`006`).

---

## 2. Matriz Comparativa: Cubierto por La Base de Sky vs. Faltante / Añadido

| Categoría | Feature (Escuela Eric Lostie) | Estado en La Base de Sky | Evidencia exacta en `Data/Scripts/` | Estado en *Protocolo Cero* (`007_LostieQOL.rb` / Config) |
|---|---|---|---|---|
| **Ritmo y Exploración** | Turbo / Speed-up multivelocidad | **Cubierto** | `058_Utilities/010_Turbo.rb`, `SPEED_OPTIONS = true` en `004_Settings_Extra_Base.rb` (3 etapas, opción solo-combate, remapeable) | Reutilizado sin cambios; compatible con telemetría ORÁCULO. |
| **Ritmo y Exploración** | PokéVial (curación portátil recargable) | **Cubierto** | `041_Items/010_Pokevial.rb` (`:VIAL` / `:EMPTYVIAL`, cargas ampliables o `INFINITE_POKEVIAL`) | Reutilizado sin cambios (ideal para Clínicas del Subsuelo / Puntos de Datos). |
| **Ritmo y Exploración** | Repelente Infinito (objeto clave toggle) | **Cubierto** | `041_Items/003_Item_Effects.rb` (`:INFREPEL` / `:INFREPELOFF`, `pbToggleInfiniteRepel`) | Reutilizado sin cambios. |
| **Ritmo y Exploración** | MOs olvidables y sin esclavos de MO | **Cubierto (parcial)** | `002_Settings.rb`: `CAN_FORGET_HMS = true`, `USE_HM_WITHOUT_LEARNING_THEM = false` | Recomendado activar `USE_HM_WITHOUT_LEARNING_THEM = true` o usar ítems clave de acceso vertical. |
| **Ritmo y Exploración** | Auto-correr y salto de texto | **Cubierto** | `048_UI/020_UI_Options_v22.rb` (`:movement_style`, `:jump_texts`, `:text_speed`), `ENABLE_SKIP_TEXT` | Reutilizado; clave para sesiones cortas en móvil/tablet. |
| **Equipo y Crianza** | Repartir Exp. global + toggle individual | **Cubierto** | `004_Settings_Extra_Base.rb`: `USE_NEW_EXP_SHARE = true`, `EXPSHARE_ENABLED = true`; `048_UI/038_ExpShare.rb` | Reutilizado; el jugador puede activar/desactivar por Pokémon desde el menú Equipo. |
| **Equipo y Crianza** | Restaurar objetos consumibles tras combate | **Cubierto** | `004_Settings_Extra_Base.rb`: `RESTORE_HELD_ITEMS_AFTER_BATTLE = true` | Reutilizado (protege gemas/bayas y complementa objetos tácticos de un solo uso). |
| **Equipo y Crianza** | Recordador desde Resumen + MTs + skip al subir nivel | **Cubierto** | `002_Settings.rb`: `ALLOW_CHANGING_MOVES_IN_SUMMARY_SCREEN`, `ALLOW_SKIPPING_MOVE_LEARNING`; `048_UI/028_Better_Move_Relearner.rb` | Reutilizado sin cambios. |
| **Equipo y Crianza** | Acceso rápido al PC desde el Equipo + utilidades de Caja | **Cubierto** | `048_UI/007_UI_Party.rb` (`DISABLE_BOX_LINK_SWITCH = 35`), `048_UI/003_Box Auto-Sort/`, `058_Utilities/014_Storage System Utilities.rb` | Reutilizado (multiselección, intercambio de cajas, ordenación automática, liberación masiva). |
| **Equipo y Crianza** | Visor de IVs/EVs, Mentas, Cápsula de Habilidad y caramelos en lote | **Cubierto** | `069_MUI/005_IV EV Summary Screen/`, `041_Items/003_Item_Effects.rb`, `USE_MULTIPLE_STAT_ITEMS_AT_ONCE = true` | Reutilizado; simplifica la preparación táctica frente a Líderes ORÁCULO. |
| **Equipo y Crianza** | Modo *Minimal Grinding* (ignorar IVs/EVs) | **Cubierto** | `034_Other battle code/012_MinimalGrinding.rb` (`MinimalGrinding.on/off/toggle`) | Disponible para reglas de *locke*/torneo sin editar PBS. |
| **Equipo y Crianza** | Buscasalvajes (encuentros por zona) e Incubadora en PC | **Cubierto** | `048_UI/033_UI_Encounter List.rb`, `048_UI/035_UI_Incubadora.rb` | Reutilizado sin cambios. |
| **Combate e Info** | Barra de HP con %, números de daño y sprites debilitados en gris | **Cubierto** | `003_BattleSettings.rb`: `SHOW_ENEMY_HP_PERCENTAGE = true`; `004_Settings_Extra_Base.rb`: `GREY_OUT_FAINTED = true`; `048_UI/037_Damage_Number.rb` | Reutilizado; complementado con el HUD cyberpunk de ORÁCULO (`005_BattleUI_Telemetry.rb`). |
| **Combate e Info** | Indicador de efectividad de tipos en menú de ataque | **Cubierto (configurable)** | `004_Settings_Extra_Base.rb`: `SHOW_TYPE_EFFECTIVENESS_FOR_NEW_SPECIES = false` | Recomendado pasar a `true` para paridad total con *Añil*/*Z* y accesibilidad móvil. |
| **Dificultad y Balance** | **Selector de Dificultad integrado con ORÁCULO** (`:STORY` / `:STANDARD` / `:EXPERT`) | **Faltaba** | No existe módulo de dificultad ni hooks en `Data/Scripts/` | **Añadido en `007_LostieQOL.rb`** (`ProtocoloCero::Difficulty`): ajusta Confianza inicial, multiplicador de Entropía y reglas de combate. |
| **Dificultad y Balance** | **Level Cap por Insignias (anti-overleveling)** | **Faltaba** | `028_Battle/004_Battle_ExpAndMoveLearning.rb` no limita EXP por medallas | **Añadido en `007_LostieQOL.rb`**: tope `[22, 35, 42, 48, 52, 56, 60, 65]` estricto en `:EXPERT` y suave opcional en `:STANDARD`. |
| **Dificultad y Balance** | **Bloqueo de objetos curativos en Mochila vs. Entrenadores** | **Faltaba** | `028_Battle/007_Battle_ActionUseItem.rb` solo valida Embargo/Huevo | **Añadido en `007_LostieQOL.rb`**: activo por defecto en `:EXPERT` (y conmutable vía flag en `:STANDARD`/`:STORY` para *lockes*). |
| **Narrativa y UX** | **Diario de Misiones y Contratos del Subsuelo** | **Faltaba** | No existe `QuestLog` nativo en `Data/Scripts/` | **Añadido en `007_LostieQOL.rb`** (`ProtocoloCero::QuestLog`): persistido en `$PokemonGlobal`, accesible desde menú de pausa y eventos NPC. |
| **Móvil / Android** | **Control táctil en menús de combate** | **Parcial (apagado)** | `002_Settings.rb:407`: `ENABLE_MOUSE_INPUT_IN_BATTLE = false` | Recomendado activar a `true` en el perfil de compilación Android/NaviaXP. |

---

## 3. Diseño Técnico Implementado en `007_LostieQOL.rb`

### 3.1 Persistencia en `$PokemonGlobal`
Se amplía `PokemonGlobalMetadata` de forma retrocompatible (sin romper partidas guardadas previas ni `TestGame.new_state`):
- `protocolo_cero_difficulty`: `:STORY`, `:STANDARD` (por defecto) o `:EXPERT`.
- `protocolo_cero_quests`: `Hash` indexado por ID simbólico de misión/contrato (`:active` / `:completed`, título, resumen, objetivo actual e historial).
- `protocolo_cero_soft_cap`: booleano para activar el Level Cap suave en `:STANDARD`.
- `protocolo_cero_block_bag_healing`: override opcional (`nil` = usa el valor del modo de dificultad).

### 3.2 Modos de Dificultad (`ProtocoloCero::Difficulty`)

| Parámetro | `:STORY` (*Modo Historia*) | `:STANDARD` (*Modo Estándar*) | `:EXPERT` (*Modo Experto / Analógico*) |
|---|---|---|---|
| **Público** | Jugadores enfocados en la trama cyberpunk sin grindeo | Experiencia base de *Protocolo Cero* | Veteranos de *Añil* / *Ópalo* Difícil / *Nuzlocke* |
| **Confianza inicial ORÁCULO** | `base - 15%` (mín. `0`) | `base` intacta (`001_Config.rb`) | `base + 10%` (**tope `98%`**) |
| **Ganancia de Entropía** | `×1.25` (redondeo al entero, mín. `1`) | `×1.00` intacta | `×0.85` (redondeo al entero, mín. `1`) |
| **Level Cap por Insignias** | Desactivado (`nil`) | Suave opcional (`0.10×` EXP al superar tope si se activa) | **Estricto** (detiene EXP al alcanzar el tope del próximo Líder) |
| **Curación de Mochila vs. Entrenador** | Permitida | Permitida (flag opcional para *lockes*) | **Bloqueada** (ítems con flag `Healing`; objetos tácticos como `:BATERIAESTATICA` siguen permitidos) |

#### Curva de Level Cap por Insignias (`BADGE_LEVEL_CAPS`)
Alineada con [`BALANCE_AND_PROGRESSION.md`](../design/BALANCE_AND_PROGRESSION.md):

| Insignias actuales (`$player.badge_count`) | Próximo Líder / Hito | Tope de Nivel (`level_cap_for_badges`) |
|---:|---|---:|
| `0` | **Nadia Voss** (Estadio Nodo-7 — Acto I) | **22** |
| `1` | **Mateo Cinder** (Fundición Cinder — Acto II) | **35** |
| `2` | **Ilse Havel** (Servidores Glaciares) | **42** |
| `3` | **Dante Okoro** (Tribunal del Circuito) | **48** |
| `4` | **Yui Amano** (Teatro Holográfico) | **52** |
| `5` | **Viktor Strand** (Mercado Gris) | **56** |
| `6` | **Camila Reyes-Ortega** (Invernadero Génesis) | **60** |
| `7` | **Idris Kane / Elena Moreau** (Torre Cénit / SYNAPSE) | **65** |
| `8+` | Postgame / Campeón Algorítmico | `nil` (sin tope) |

#### Helpers públicos para eventos de Maker Studio
- `ProtocoloCero::Difficulty.set(:EXPERT)` / `.set(:STORY)` / `.set(:STANDARD)`
- `ProtocoloCero::Difficulty.current` → símbolo del modo activo (`:STANDARD` por defecto)
- `ProtocoloCero::Difficulty.level_cap_for_badges` → entero del tope activo (o `nil` si desactivado)
- `ProtocoloCero::Difficulty.choose_difficulty_prompt` → menú seguro basado en `pbMessage` (sin dependencias de mouse-hover; compatible con teclado, mando y pantalla táctil en Android/NaviaXP).

### 3.3 Diario de Contratos y Misiones (`ProtocoloCero::QuestLog`)
API directa para eventos del Acto I–III y contratos del Subsuelo:
- `ProtocoloCero::QuestLog.start(id, title, summary, objective, category: :main)` — registra misión principal (`:main`) o contrato del Subsuelo (`:contract`) sin sobrescribir si ya está registrada.
- `ProtocoloCero::QuestLog.advance(id, objective)` — actualiza el objetivo activo y guarda el historial de pasos.
- `ProtocoloCero::QuestLog.complete(id)` — marca la misión/contrato como `:completed`.
- `ProtocoloCero::QuestLog.active_quests` / `.completed_quests` — consulta estructurada de listas.
- `ProtocoloCero::QuestLog.show_menu` — interfaz ligera vía `pbMessage` conectada además al menú de pausa (`Diario`).

---

## 4. Recomendaciones Adicionales para PC y Android/NaviaXP

1. **Activar `ENABLE_MOUSE_INPUT_IN_BATTLE = true`** en builds Android (`002_Settings.rb`) para selección táctil directa de ataques sobre la cuadrícula 2×2.
2. **Activar `SHOW_TYPE_EFFECTIVENESS_FOR_NEW_SPECIES = true`** y **`USE_HM_WITHOUT_LEARNING_THEM = true`** si se busca paridad total con *Pokémon Añil* en accesibilidad desde el minuto 1.
3. **Llamar a `ProtocoloCero::Difficulty.choose_difficulty_prompt`** en el evento de inicio tras `P-02` (Cubículo) y exponerlo en un Terminal de Calibración dentro del Taller de Sora para permitir ajustes entre actos o retos *locke*.
4. **No usar `sort` con `unicode_normalize` sin guardia en Android/JoiPlay:** respetar `natural_sort_key` de `007_Search_Sort.rb` y evitar llamadas nativas de Windows o texto largo (>3 líneas por cuadro).
