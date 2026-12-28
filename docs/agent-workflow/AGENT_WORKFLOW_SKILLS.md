# Ingeniería Multi-Agente para *Pokémon: Protocolo Cero*
## Prácticas `Agent-Skills` + Patrón `Elephant-Goldfish` sobre La Base de Sky (Essentials v21.1)

> **Propósito**: Guía práctica para continuar el desarrollo de *Pokémon: Protocolo Cero* en local a partir del **3 de enero** utilizando agentes de IA (Antigravity, Claude Code, Cursor, Codex) con **calidad de ingeniería real, cero regresiones en el motor y cero corrupción de datos PBS**.  
> **Inspiración metodológica**: Adaptación directa de las lecciones prácticas difundidas por `@robiartec` (**`agent-skills`** para especificaciones y tareas atómicas + **`elephant-goldfish-model`** para separar memoria arquitectónica persistente de la auditoría con contexto limpio) aterrizadas en la arquitectura real de **La Base de Sky v1.3.2**.

---

## 1. Por Qué Fracasa el «Vibe Coding» Monolítico en Pokémon Essentials

Cuando un desarrollador abre un único chat largo con un LLM genérico sobre un proyecto de Pokémon Essentials ocurren siempre cuatro fallos previsibles:

1. **Alucinación de versión del motor**: El modelo mezcla APIs antiguas de Essentials v17–v20 (`pbRegisterMove`, `PokeBattle_Battle`, constantes numéricas) con **Essentials v21.1 / La Base de Sky** (`Battle`, `GameData::*`, `Battle::Move` con `FunctionCode` en string, `Battle::AbilityEffects`, `EventHandlers`).
2. **Contaminación del motor base (`Data/Scripts/`)**: El agente edita directamente scripts núcleo de `Data/Scripts/`, haciendo imposible actualizar La Base de Sky o rastrear qué rompió la IA de relevos.
3. **Colisión y truncado de PBS masivos**: `PBS/pokemon.txt` o `PBS/moves.txt` superan decenas de miles de líneas; pedir a un agente que los edite enteros quema la ventana de contexto e introduce errores de formato silenciosos.
4. **Sesgo de autocomplacencia del autor**: Un agente que lleva 40 turnos programando un plugin **rara vez detecta sus propios supuestos falsos** al revisarlo; tiende a escribir tests complacientes o dar por bueno un código que ni siquiera compila con `Data/*.dat` limpio.

Para eliminar de raíz estos cuatro modos de fallo, *Pokémon: Protocolo Cero* se construye bajo dos pilares: **`Elephant-Goldfish Model`** y **`Agent Skills` atómicas**.

---

## 2. El Patrón `Elephant-Goldfish` Aplicado a *Protocolo Cero*

La regla central del modelo **Elefante-Pez Dorado** es separar radicalmente **quién recuerda la arquitectura**, **quién construye una pieza atómica** y **quién audita el resultado sin memoria previa**.

```mermaid
flowchart TD
    E["🐘 EL ELEFANTE (Memoria Persistente en Disco)<br/>docs/design/* · docs/world/* · GRAPH_REPORT.md<br/>Contrato Maestro de Símbolos (IDs PBS, FunctionCodes, Switches 101..160)"]
    S["📋 SPEC ATÓMICA (Tarea Acotada)<br/>1 Objetivo · Propiedad Exclusiva de Archivos · Criterio Headless"]
    
    subgraph Builders["⚙️ AGENTES CONSTRUCTORES (Cero Solapamiento de Archivos)"]
        B1["Narrative & Events<br/>docs/design/ · Escenas"]
        B2["Ruby Engine<br/>Plugins/ProtocoloCero/ · tests/cases/"]
        B3["PBS & Balance<br/>PBS/*_protocolo_cero.txt"]
        B4["World & DevOps<br/>docs/world/ · tools/"]
    end

    G["🐠 EL PEZ DORADO (Goldfish QA — Contexto Limpio)<br/>Sin historial de los autores · Borra Data/*.dat<br/>Ejecuta ruby tests/run.rb -v · Audita Aridad + PBS + APK"]
    C["✅ COMMIT LIMPIO EN GIT<br/>Listo para Maker Studio / PC / Android"]

    E --> S
    S --> B1 & B2 & B3 & B4
    B1 & B2 & B3 & B4 --> G
    G -- "0 Fallos / Cumple Spec" --> C
    C -- "Actualiza estado vivo" --> E
    G -- "Fallo real (traza + línea)" --> S
```

### 2.1. El Elefante (Memoria Persistente en el Repositorio, Nunca en un Chat)
Un elefante nunca olvida, pero **su memoria no debe vivir en una conversación efímera de 150.000 tokens**, sino en documentos estructurados y versionados dentro del repositorio:
- **Diseño e Invariantes Narrativas**: `docs/design/GDD.md`, `WORLD_LORE.md`, `CHARACTERS_AND_FACTIONS.md`, `ACT1_SCRIPT.md`, `BALANCE_AND_PROGRESSION.md`.
- **Topología, Switches (`101..160`) y Coordenadas**: `docs/world/MAP_BLUEPRINTS_ACT1.md`.
- **Mapa Estático del Motor**: `LA BASE DE SKY/graphify-out/GRAPH_REPORT.md` (mapa pregenerado de los 492 archivos y 12.597 nodos de La Base de Sky para localizar módulos del motor sin leer a ciegas toda la carpeta `Data/Scripts/`).
- **Contrato Compartido de Símbolos**: Ningún agente inventa un ID por su cuenta. Antes de implementar, el contrato fija los símbolos exactos (p. ej. `:VISORANALOGICO`, `:INHIBIDORSENAL`, `:INTERFERENCIA` -> `FunctionCode = OracleInterference`, `:LIDER_ORACULO`).

### 2.2. Constructores con Propiedad Exclusiva de Archivos
Si lanzas varios agentes en paralelo (o trabajas por sesiones temáticas), **ningún archivo puede tener dos dueños al mismo tiempo**:
- `Plugins/ProtocoloCero/*` + `tests/cases/test_protocolo_cero.rb` -> **Solo Agente Ruby**.
- `PBS/*_protocolo_cero.txt` -> **Solo Agente PBS**.
- `docs/world/*` + `tools/*` -> **Solo Agente Mundo/DevOps**.
- `docs/design/*` -> **Solo Agente Narrativo**.

### 2.3. El Pez Dorado (`Goldfish QA` — Amnesia Deliberada para Auditar sin Sesgo)
El pez dorado **no sabe cuánto costó escribir el código, ni qué excusas puso el autor**. Arranca en una sesión **completamente limpia** con tres únicas entradas:
1. La **Spec de aceptación** de la tarea.
2. El árbol de archivos actual en disco (`git status` / `git diff`).
3. El runner headless real de La Base de Sky.

Su trabajo es intentar **romper** la entrega:
- Borra `LA BASE DE SKY/Data/*.dat` para obligar al compilador real de Essentials (`Compiler.compile_pbs_files`) a compilar desde cero todos los `PBS/*_protocolo_cero.txt`.
- Ejecuta `ruby tests/run.rb -v` completo.
- Si un test falla o hay una referencia colgada en un entrenador, **prohibido silenciar el test**: reporta archivo, línea y causa exacta al constructor, o corrige el defecto raíz y repite la validación limpia.

---

## 3. Las 5 `Agent Skills` Oficiales de *Pokémon: Protocolo Cero*

Puedes copiar cualquiera de estas **5 Skills operativas** como instrucciones de sistema (o guardarlas en tu herramienta de agentes local en Madrid) para estandarizar cada tarea del proyecto.

---

### Skill 01 — `spec-atomic-task` (Especificación Atómica Antes de Codificar)

**Cuándo usarla**: Siempre antes de pedir un nuevo acto, líder de circuito, mecánica de combate, UI o lote de entrenadores.

**Regla**: Nunca pidas *"hazme el Acto 2 completo"*. Descompón cualquier hito en tareas atómicas de 15–30 minutos con esta ficha de 5 líneas:

```markdown
### SPEC ATÓMICA: [Nombre corto, ej. Mecánica de Sobrecarga Térmica de Mateo Cinder]
1. **Objetivo exacto**: Qué comportamiento observable añade al juego.
2. **Archivos PERMITIDOS**: Lista cerrada de rutas que el agente puede crear/editar.
3. **Archivos PROHIBIDOS**: `Data/Scripts/**`, `PBS/*.txt` originales sin sufijo `_protocolo_cero`.
4. **Contrato de IDs**: Símbolos exactos (`:LIDER_ORACULO`, `FunctionCode`, `Switches 120..125`).
5. **Definición de Terminado (Gate)**: Comando exacto de `ruby tests/run.rb` que debe pasar con 0 fallos.
```

---

### Skill 02 — `lbds-modular-plugin` (Ingeniería Ruby Limpia en `Plugins/ProtocoloCero/`)

**Cuándo usarla**: En cualquier tarea que toque código Ruby (combate, IA ORÁCULO, habilidades, movimientos, UI, escenas).

**Reglas técnicas innegociables en La Base de Sky v1.3.2**:
1. **Aislamiento total en `LA BASE DE SKY/Plugins/ProtocoloCero/`**:
   - Mantén `meta.txt` con `Essentials = 21.1`.
   - Numera los archivos por orden de carga determinista: `001_Config.rb`, `002_OracleState.rb`, `003_OracleAI.rb`, `004_CustomEffects.rb`, `005_BattleUI_Telemetry.rb`, `006_ActScenes.rb`...
   - **PROHIBIDO editar `LA BASE DE SKY/Data/Scripts/`** salvo corrección de bug documentada del motor base.
2. **Inspección previa obligatoria de firmas reales**:
   - Antes de enganchar un hook (`prepend`, `alias` o `EventHandlers.add`), lee el archivo real en `LA BASE DE SKY/Data/Scripts/` (`028_Battle/`, `029_Battler/`, `030_Move/`, `032_AI/`).
   - Recuerda que `tests/cases/test_call_arity.rb` analiza con **Prism AST** cada llamada estática de todos los `.rb` contra el motor arrancado: si llamas a un método con un argumento de más o de menos, el test de aridad tumbará el build inmediatamente.
3. **Inactividad garantizada fuera de contexto**:
   - En combates salvajes o contra entrenadores sin implante ORÁCULO, los hooks de `ProtocoloCero` deben retornar el valor original sin alterar puntuaciones ni daño, preservando intactos `TestBattleBasics` y `TestAiSwitching`.
4. **Compatibilidad Triple (Headless + PC + Android/NaviaXP)**:
   - Nunca asumas que `Graphics`, `Viewport` o ventanas OpenGL reales están presentes sin comprobar el entorno, ni escribas archivos a disco durante el combate (`WriteGuard::Violation` hará fallar los tests).
   - Respeta `$joiplay` y `System.platform == "Android"`, y mantén todo elemento visual dentro del lienzo lógico `512 × 384`.
5. **Sintaxis y `PluginScripts.rxdata`**:
   - Pasa siempre `ruby -c` sobre cada archivo `.rb` editado.
   - Recuerda que antes de ejecutar `ruby tools/crear_release.rb` (PC/Android), hay que abrir una vez el juego en modo `debug` para refrescar `Data/PluginScripts.rxdata`.

---

### Skill 03 — `lbds-pbs-delta-files` (Datos Modulares con Sufijo `_protocolo_cero.txt`)

**Cuándo usarla**: Al crear o balancear entrenadores, tipos de entrenador, Pokémon o formas regionales, movimientos, objetos, habilidades, encuentros salvajes o metadatos de mapa.

**Cómo funciona el compilador real (`065_Compiler/002_Compiler.rb`, líneas 1266–1328)**:
- La Base de Sky escanea `PBS/` ordenando los archivos alfabéticamente sin distinguir mayúsculas (`sort_by(&:downcase)`).
- Como en ASCII el carácter `.` (`0x2E`) va antes que `_` (`0x5F`), **el archivo base (ej. `moves.txt`) SIEMPRE se carga primero, y cualquier archivo con sufijo `_` (ej. `moves_protocolo_cero.txt`) se carga después**, añadiendo entradas nuevas o sobrescribiendo entradas existentes de forma limpia.
- Además, el compilador ordena las claves por longitud descendente (`trainer_types` antes que `trainers`, `map_metadata` antes que `metadata`), evitando ambigüedades de prefijo.

**Reglas estrictas para el Agente PBS**:
1. **Jamás edites los `PBS/*.txt` base de La Base de Sky** (`pokemon.txt`, `moves.txt`, `items.txt`, `trainers.txt`, `abilities.txt`). Todo contenido propio vive en:
   - `PBS/trainer_types_protocolo_cero.txt`
   - `PBS/trainers_protocolo_cero.txt`
   - `PBS/items_protocolo_cero.txt`
   - `PBS/abilities_protocolo_cero.txt`
   - `PBS/moves_protocolo_cero.txt`
   - `PBS/encounters_protocolo_cero.txt` *(cuando existan los mapas en `Data/`)*
   - `PBS/map_metadata_protocolo_cero.txt` *(cuando existan los mapas `Map080.rxdata`+ en `Data/`)*
2. **Verificación de referencias cruzadas al 100 %**:
   - Todo `Pokemon = ID,NIVEL`, `Moves = ...`, `Ability = ...`, `Item = ...` escrito en `trainers_protocolo_cero.txt` debe existir exactamente en `PBS/pokemon.txt` / `moves*.txt` / `items*.txt` / `abilities*.txt`.
   - Todo `TrainerType` debe tener su sprite correspondiente en `LA BASE DE SKY/Graphics/Trainers/<ID>.png` (o reutilizar temporalmente un sprite existente documentado).
3. **Ahorro masivo de contexto**: Como cada archivo `*_protocolo_cero.txt` ocupa apenas 50–300 líneas en lugar de 40.000, cualquier agente futuro puede leerlos y auditarlos enteros en milisegundos y con coste de tokens casi nulo.

---

### Skill 04 — `lbds-goldfish-gate` (Puerta de Calidad Pre-Commit sin Sesgo)

**Cuándo usarla**: Al terminar cualquier cambio en `Plugins/` o `PBS/` y **siempre antes de hacer `git commit`**.

**Secuencia exacta de comandos del Auditor Goldfish**:

```bash
# 1. Verificar sintaxis Ruby de todos los archivos del plugin y tests
ruby -c "LA BASE DE SKY/Plugins/ProtocoloCero/"*.rb tests/cases/test_protocolo_cero.rb

# 2. Borrar binarios .dat en caché para forzar compilación real de PBS desde cero
rm -f "LA BASE DE SKY/Data/"*.dat

# 3. Ejecutar la suite headless completa (Boot + Aridad Prism + Integridad PBS + Batallas + ProtocoloCero + APK)
ruby tests/run.rb -v

# 4. Comprobar que el árbol Git no tiene archivos basura temporales ni escrituras accidentales
git status
```

*(En PowerShell en Windows, el paso 2 es `Remove-Item "LA BASE DE SKY\Data\*.dat" -Force`).*

**Criterio de rechazo automático del Goldfish**:
- Si `TestBoot` reporta un solo script/plugin con error de carga.
- Si `TestPbsIntegrity` detecta un movimiento, especie, habilidad u objeto inexistente.
- Si `TestCallArity` detecta una llamada con número incorrecto de argumentos.
- Si `TestBattleBasics` o `TestAiSwitching` fallan (señal de que `ProtocoloCero` alteró combates no-ORÁCULO).
- Si falta un test específico en `tests/cases/test_protocolo_cero.rb` para la nueva mecánica implementada.

---

### Skill 05 — `lbds-makerstudio-bridge` (Puente Ágil entre Agentes IA y Mapas `.rxdata`)

**El reto**: Los mapas (`Data/Map080.rxdata`...) son binarios serializados con `Marshal` pensados para pintarse visualmente en **Maker Studio**, donde el ojo humano es 10 veces mejor componiendo espacios, luces y pasabilidad que un LLM, mientras que los agentes IA son 10 veces más rápidos redactando diálogos ramificados, condiciones de torneo y lógica de escena.

**Patrón recomendado para trabajar en Madrid a velocidad máxima**:
1. **Planos primero (`docs/world/MAP_BLUEPRINTS_ACTX.md`)**: Pide al agente el plano ASCII con dimensiones, coordenadas `(X, Y)`, metadatos PBS y tabla de Switches/Variables antes de abrir Maker Studio.
2. **Eventos ligeros en Maker Studio -> Escenas en Ruby (`Plugins/ProtocoloCero/`)**:
   - En lugar de meter 80 comandos de evento clicando menús dentro de `Map083.rxdata` (difícil de revisar en `git diff`), mantén el evento en Maker Studio de **3 líneas** (condición de Switch + movimiento básico + `Script: ProtocoloCero::Scenes.kael_rele_finale(self)`) y pide a tu agente Ruby que escriba los diálogos y lógica en `Plugins/ProtocoloCero/006_Act1Scenes.rb`.
   - **Ventaja brutal**: Puedes editar diálogos en VS Code con ayuda de agentes, pulsar **`F6`** con el juego abierto para recargarlos al instante sin reiniciar, revisarlos en `git diff` línea por línea y exportar traducciones limpiamente.

---

## 4. Rutina Diaria Recomendada en Madrid (Ciclo de 30 Minutos)

1. **Leer el Elefante (2 min)**: Revisa en `docs/design/` y `docs/world/` qué mapa o escena toca hoy y qué IDs de `Switches` (`101+`) / PBS están asignados.
2. **Redactar Spec Atómica (3 min)**: Define objetivo, archivos permitidos y criterio de test (Skill 01).
3. **Construir (15 min)**:
   - Si es código/datos: lanza el agente Constructor sobre `Plugins/ProtocoloCero/` (Skill 02) o `PBS/*_protocolo_cero.txt` (Skill 03).
   - Si es mapa visual: pinta el layout en **Maker Studio** siguiendo el blueprint y prueba al vuelo con **`F6`**.
4. **Auditar como Pez Dorado y Commitear (5 min)**:
   - Lanza una sesión limpia (o ejecuta tú mismo la Skill 04: borrar `Data/*.dat` + `ruby tests/run.rb -v`).
   - Cuando la consola devuelva **0 fallos y 0 errores**, haz un commit atómico y descriptivo (`feat(act1): add Nadia Voss circuit 01 puzzle and PBS team`).
