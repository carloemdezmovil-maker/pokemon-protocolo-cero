# POKÉMON: PROTOCOLO CERO

> **Neo-Vértex, 2089.**  
> *Cuando un algoritmo corporativo ya ha calculado tu derrota con un 99.4 % de confianza antes del turno uno, el único contrajuego que queda es el factor humano.*

**Pokémon: Protocolo Cero** es un fangame **cyberpunk adulto, táctico y narrativo** en español, construido sobre **[La Base de Sky v1.3.2](README.md)** (**Pokémon Essentials v21.1** / **MKXP-Z**), diseñado desde el día uno para jugarse tanto en **PC (Windows, Linux y macOS)** como en **móvil y tablet Android**.

---

## 1. Sinopsis

En el año **2089**, la megacorporación **SYNAPSE Corp.** ha privatizado y «optimizado» el circuito oficial de la Liga Pokémon de la región de **Neo-Vértex** mediante **ORÁCULO**: un implante neuro-óptico de IA predictiva en tiempo real que calcula en milisegundos la línea matemáticamente óptima de cada turno.

El resultado fue el fin del deporte vivo. Los combates oficiales se convirtieron en simulaciones deterministas decididas por hojas de cálculo; los estadios quedaron vacíos, transformados en granjas silenciosas de servidores y cámaras de telemetría; y los Pokémon con «varianza estadística no óptima» pasaron a descartarse como activos defectuosos.

Tú eres un/a entrenador/a **sin implante ORÁCULO** —un/a *analógico/a*— que desciende al circuito clandestino del **Subsuelo Analógico** bajo la tutela de la ex-campeona retirada **Sora Kuroda**. Mientras tu antiguo amigo **Kael Vance** asciende en las filas de SYNAPSE equipado con un prototipo **ORÁCULO v4**, tú utilizarás un **Visor Analógico** artesanal para inyectar **Entropía** en la red corporativa, provocar fallos críticos de predicción (**DESFASE**) y desafiar a los Líderes de Circuito —empezando por **Nadia Voss** y **Mateo Cinder**— hasta enfrentarte a la arquitecta del sistema, **Elena Moreau**.

---

## 2. Mecánica Central: ORÁCULO vs. Entropía y DESFASE

A diferencia de los combates tradicionales, enfrentarse a operativos y líderes de **SYNAPSE Corp.** activa en tiempo real el subsistema modular `Plugins/ProtocoloCero/`:

| Variable Táctica | Rango | Comportamiento en Combate |
| :--- | :---: | :--- |
| **Confianza ORÁCULO** | `0 – 100 %` | Con confianza alta (`≥ 60 %`), la IA rival calcula con precisión letal y recibe bonificación táctica de sincronización. Repetir ataques directos predecibles alimenta su modelo. |
| **Entropía Analógica** | `0 – 100` | Aumenta al romper el guion esperado por la IA: cambios tácticos de Pokémon, problemas de estado, prioridad, movimientos disruptivos y hardware clandestino. |
| **Estado DESFASE** | `2 turnos` | Al llevar la **Entropía a `100`** (o hundir la **Confianza a `≤ 25 %`**), el implante rival colapsa (`[ORÁCULO] ERROR DE PREDICCIÓN — RECALIBRANDO...`), degradando las decisiones de su IA y activando el bono **Factor Humano** para tu equipo. |

### Arsenal Analógico Integrado (PBS + Ruby)
- **Objetos temáticos** (`PBS/items_protocolo_cero.txt`):
  - **Visor Analógico** (`:VISORANALOGICO`) — Objeto clave que expone la telemetría de Confianza y Entropía del rival en pleno combate.
  - **Inhibidor de Señal** (`:INHIBIDORSENAL`) — Objeto equipado que inyecta un pico inmediato de Entropía al saltar al campo.
  - **Chip de Ruido** (`:CHIPRUIDO`) — Amplifica la Entropía generada por movimientos de estado y sabotaje táctico.
  - **Batería Estática** (`:BATERIAESTATICA`) — Consumible táctico de combate para desestabilizar la telemetría rival en turnos críticos.
- **Movimientos exclusivos** (`PBS/moves_protocolo_cero.txt`): **Interferencia** (`:INTERFERENCIA`), **Jugada Ciega** (`:JUGADACIEGA`) y **Cortacircuito** (`:CORTACIRCUITO`).
- **Habilidades exclusivas** (`PBS/abilities_protocolo_cero.txt`): **Impredecible** (`:IMPREDECIBLE`) y **Antitelemetría** (`:ANTITELEMETRIA`).

---

## 3. Estado Actual del Proyecto

| Módulo | Estado | Ubicación en el Repositorio |
| :--- | :---: | :--- |
| **Biblia de Diseño, Lore, Facciones y Guion del Acto 1** | ✅ Listo | [`docs/design/`](docs/design/) (`GDD.md`, `WORLD_LORE.md`, `CHARACTERS_AND_FACTIONS.md`, `ACT1_SCRIPT.md`) |
| **Curva de Balanceo y Datos PBS Modulares** | ✅ Listo | [`docs/design/BALANCE_AND_PROGRESSION.md`](docs/design/BALANCE_AND_PROGRESSION.md) y `LA BASE DE SKY/PBS/*_protocolo_cero.txt` |
| **Plugin de Combate e IA `ProtocoloCero` (Ruby v21.1)** | ✅ Listo | [`LA BASE DE SKY/Plugins/ProtocoloCero/`](LA%20BASE%20DE%20SKY/Plugins/) |
| **Suite de Tests Automatizados Headless** | ✅ Listo | [`tests/run.rb`](tests/run.rb) y `tests/cases/test_protocolo_cero.rb` |
| **Planos de Construcción de Mapas — Acto 1 (6 Mapas)** | ✅ Listo | [`docs/world/MAP_BLUEPRINTS_ACT1.md`](docs/world/MAP_BLUEPRINTS_ACT1.md) |
| **Guía Local PC + APK Android / Tablet (Madrid, 3 Ene)** | ✅ Listo | [`docs/LOCAL_SETUP_MADRID.md`](docs/LOCAL_SETUP_MADRID.md) |
| **Workflow de Ingeniería Multi-Agente (`Elephant-Goldfish`)** | ✅ Listo | [`docs/agent-workflow/AGENT_WORKFLOW_SKILLS.md`](docs/agent-workflow/AGENT_WORKFLOW_SKILLS.md) |
| **Mapeado Visual en Maker Studio (Acto 1: `[080]`–`[085]`)** | 🚧 Siguiente hito (3 Ene) | Abrir `LA BASE DE SKY/La Base de Sky.makerstudio` siguiendo `MAP_BLUEPRINTS_ACT1.md` |

---

## 4. Arquitectura del Repositorio

```text
pokemon-protocolo-cero/
├── README_PROTOCOLO_CERO.md          # Portada y guía general de Pokémon: Protocolo Cero
├── README.md                         # Documentación, historial y créditos originales de La Base de Sky
├── Scripts.code-workspace            # Workspace de VS Code con depurador Ruby rdbg preconfigurado
│
├── docs/                             # Memoria arquitectónica del proyecto («El Elefante»)
│   ├── LOCAL_SETUP_MADRID.md         # Paso a paso para clonar, abrir en Maker Studio, PC y Android
│   ├── design/                       # GDD, Lore Neo-Vértex 2089, Personajes, Guion Acto 1 y Balanceo
│   ├── world/
│   │   └── MAP_BLUEPRINTS_ACT1.md    # Planos ASCII, dimensiones, warps, switches 101+ y eventos de Maker Studio
│   └── agent-workflow/
│       └── AGENT_WORKFLOW_SKILLS.md  # Metodología multi-agente (agent-skills + elephant-goldfish-model)
│
├── LA BASE DE SKY/                   # Motor ejecutable del juego (Pokémon Essentials v21.1 + MKXP-Z)
│   ├── La Base de Sky.makerstudio    # Archivo de proyecto para abrir directamente en Maker Studio
│   ├── Game.exe / Game_Linux         # Ejecutables nativos de Windows y Linux (x86_64)
│   ├── mkxp.json / Game.ini          # Configuración de pantalla (512×384), controles, fuentes y título
│   ├── mkxpz-android.apk             # Plantilla base ARM64 para compilar la APK nativa de Android
│   ├── Z-universal*.zip              # Plantillas universales para empaquetar versión macOS (.app)
│   ├── Plugins/
│   │   └── ProtocoloCero/            # Código Ruby modular del sistema ORÁCULO / Entropía / Desfase
│   ├── PBS/
│   │   └── *_protocolo_cero.txt      # Entrenadores, tipos, objetos, movimientos y habilidades propios
│   ├── Data/                         # Mapas .rxdata, Scripts/ descompilados y binarios .dat (gitignored)
│   ├── Graphics/                     # Tilesets, sprites, UI, iconos y fondos de batalla
│   └── Audio/                        # BGM, ME y SE (soporta .ogg, .mid y compresión móvil .opus)
│
├── tests/                            # Runner headless en Ruby puro (0 dependencias, sin abrir OpenGL)
│   ├── run.rb                        # Ejecuta tests de arranque, batallas, aridad Prism, PBS y APK
│   └── cases/                        # Incluye test_protocolo_cero.rb, test_pbs_integrity.rb, etc.
│
├── tools/                            # Cadena de herramientas multiplataforma
│   ├── crear_release.rb              # Empaqueta releases limpias para Windows/Linux, macOS y Android APK
│   ├── android_apk.rb / ANDROID.md   # Compilador y firmador APK v2 en Ruby puro (sin Android SDK/Java)
│   ├── make_macos.rb                 # Generador de bundle .app para macOS
│   ├── ogg2opus.rb                   # Conversor de audio a .opus para aligerar descargas en móvil
│   └── debug_keys.rb                 # Gestión de licencias Ed25519 para modo debug protegido
│
└── wiki/                             # Generador visual de wiki web estática del juego (ruby wiki/generate.rb)
```

---

## 5. Inicio Rápido (PC y Android)

> Para la guía detallada paso a paso pensada para el regreso a Madrid el **3 de enero**, abre **[`docs/LOCAL_SETUP_MADRID.md`](docs/LOCAL_SETUP_MADRID.md)**.

### 1. Clonar y pasar los tests automatizados (5 segundos)
```bash
git clone https://github.com/carloemdezmovil-maker/pokemon-protocolo-cero.git
cd pokemon-protocolo-cero

# Ejecuta el motor en modo headless y valida PBS, scripts, aridad y combates ORÁCULO
ruby tests/run.rb -v
```

### 2. Editar mapas en Maker Studio y probar en PC
1. Abre `LA BASE DE SKY/La Base de Sky.makerstudio` desde **Maker Studio**.
2. Para lanzar el juego en modo desarrollador:
   - **Windows**: `cd "LA BASE DE SKY"` y ejecuta `.\Game.exe debug`
   - **Linux**: `cd "LA BASE DE SKY"` y ejecuta `./Game_Linux debug`
   - **macOS**: `ruby tools/make_macos.rb "LA BASE DE SKY"`
3. Dentro del juego en modo debug, pulsa **`F6`** para recargar scripts Ruby y recompilar PBS en vivo sin reiniciar la ventana, o **`F3`** para abrir la terminal interactiva.

### 3. Generar versión Móvil / Tablet Android
La Base de Sky incluye **dos rutas reales** documentadas al detalle en [`docs/LOCAL_SETUP_MADRID.md`](docs/LOCAL_SETUP_MADRID.md):
- **APK Nativa ARM64 (Android 8.0+, sin instalar Android Studio ni Java)**:
  1. Abre una vez el juego en modo `debug` para actualizar `Data/PluginScripts.rxdata`.
  2. Ejecuta `ruby tools/crear_release.rb` y responde **`s`** a `¿Generar también el APK de Android? (s/N)`.
  3. Recoge tu instalador firmado en `LA BASE DE SKY/_RELEASES/*_Android.apk` (y guarda una copia privada de `tools/keys/android.pem` para futuras actualizaciones).
- **NaviaXP / JoiPlay**: Carga la carpeta limpia de release en **NaviaXP** (motor MKXP-Z nativo) o en **JoiPlay** (soportado automáticamente por los hooks `$joiplay` del motor).

---

## 6. Créditos y Agradecimientos

**Pokémon: Protocolo Cero** no existiría sin el extraordinario trabajo técnico y comunitario sobre el que se apoya. Todo reconocimiento y gratitud a sus autores:

### Base del Motor en Español — *La Base de Sky* (v1.3.2)
- **Creadores principales**: **[Skyflyer](https://twitter.com/Sky_fangames)** y **[DPertierra](https://github.com/dpertierra)**
- **En colaboración con**: **[Zik Sánchez](https://x.com/Zik_pkm)**
- Incluye el runtime **MKXP-Z** adaptado para Windows, Linux, macOS y empaquetador nativo **Android APK en Ruby**, depurador `rdbg`, suite de pruebas headless, generador visual de wiki, integración con **Maker Studio**, traducciones completas al español y decenas de mejoras y plugins integrados (Deluxe Battle Kit, Enhanced Battle UI, Enhanced Pokémon UI, Pokédex Avanzada, PokéVial, Fancy Camera, Recarga F6, etc.).
- Consulta la lista íntegra de recursos, plugins y autores originales en el **[`README.md` oficial de La Base de Sky](README.md)** y en la **[Wiki oficial de La Base de Sky](https://la-base-de-sky-wiki-1070f3.gitlab.io/)**.

### Framework Base — *Pokémon Essentials v21.1*
- Desarrollado originalmente por **Flameguru**, **Poccil (Peter O.)** y **Maruno**, junto a los colaboradores de la comunidad de Pokémon Essentials.

### Runtime y Herramientas de Edición
- **MKXP-Z** — Equipo de desarrollo y contribuidores de MKXP / MKXP-Z.
- **Maker Studio** — Editor moderno de mapas y proyectos compatible con La Base de Sky.

### Diseño, Narrativa, Sistema `ProtocoloCero` y Arquitectura Neo-Vértex
- **Equipo de *Pokémon: Protocolo Cero*** (`carloemdezmovil-maker`).

---

## 7. Aviso Legal

*Pokémon: Protocolo Cero* es un proyecto de fans **gratuito y estrictamente sin ánimo de lucro**.  
*Pokémon* y todos los nombres oficiales de criaturas, marcas y personajes asociados son marcas registradas y propiedad intelectual de **Nintendo**, **Creatures Inc.** y **GAME FREAK inc.** Este proyecto no está afiliado ni respaldado por dichas compañías. Por favor, apoya siempre los lanzamientos oficiales.
