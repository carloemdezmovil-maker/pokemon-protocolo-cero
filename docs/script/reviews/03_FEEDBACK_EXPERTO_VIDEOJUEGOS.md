# Auditoría de Diseño Jugable y Narrativo de RPG: *Pokémon: Protocolo Cero*

> **Revisor:** Experto en Videojuegos y Diseño Narrativo de RPGs (JRPGs / CRPGs narrativos / Fangames Pokémon Essentials v21.1)  
> **Alcance auditado:** Guion completo [`00_BIBLIA_NARRATIVA_Y_DECISIONES.md`](../00_BIBLIA_NARRATIVA_Y_DECISIONES.md) a [`07_SISTEMA_COMBATE_RADIO_Y_TEXTOS_MUNDO.md`](../07_SISTEMA_COMBATE_RADIO_Y_TEXTOS_MUNDO.md) (~151.100 palabras, 29 mapas `Map100`–`Map128`) + contraste técnico real con `LA BASE DE SKY/Plugins/ProtocoloCero/` (`001`–`011`).  
> **Criterio central:** Cómo se **juega, pulsa, lee y siente** esta obra dentro de una ventana de **Pokémon Essentials v21.1 (`512×384`, cajas de texto de 2–3 líneas)**, no sobre el papel.

---

## 1. Veredicto de Diseño Jugable-Narrativo Global

### Nota Global: **7,8 / 10** *(Potencial de 9+ / 10 tras cirugía jugable)*

*Pokémon: Protocolo Cero* tiene el esqueleto temático y mecánico más ambicioso que se puede plantear sobre RPG Maker XP: no se limita a pegar una trama oscura encima de la fórmula de los 8 gimnasios, sino que **traduce su tesis filosófica a código de combate real** (`Confianza` vs. `Entropía → DESFASE` en [`002_OracleState.rb`](../../../LA%20BASE%20DE%20SKY/Plugins/ProtocoloCero/002_OracleState.rb) y [`003_OracleAI.rb`](../../../LA%20BASE%20DE%20SKY/Plugins/ProtocoloCero/003_OracleAI.rb)) y construye un reparto adulto donde nadie es un villano de caricatura.

Sin embargo, evaluado **con el mando o el teclado en la mano**, el guion sufre el síndrome clásico de los proyectos narrativos gigantes: **ha sido escrito como novela/serie de 151.000 palabras antes que como juego de cajas de 2–3 líneas**, y los distintos volúmenes presentan **colisiones técnicas críticas de switches, variables y niveles** que romperían la campaña si se importaran tal cual al editor de eventos.

### Viabilidad real en RPG Maker XP / Pokémon Essentials v21.1 (`mkxp-z`)

| Capa del proyecto | Estado real detectado | Veredicto de viabilidad |
| :--- | :--- | :--- |
| **Motor táctico ORÁCULO (`001`–`005`)** | Implementado en Ruby (`OracleTracker`, HUD 210×44 px, ruido de IA `[-35, +35]`, multiplicadores `+10%` / `+15%`). | **Muy viable y sólido.** Es el gran pilar diferencial frente a cualquier fangame español actual. |
| **QOL y Diario (`007_LostieQOL.rb`)** | Implementado (`:STORY`, `:STANDARD`, `:EXPERT`, Level Cap y `QuestLog`). | **Viable, pero desincronizado** en los topes de nivel respecto a `03_ACTO2` y `06_DIALOGOS`. |
| **Cinemáticas de Jefes (`008_BossCinematics.rb`)** | Solo tiene **5 de los 15 encuentros** (`Kael v0`, `Bruno`, `Nadia`, `Mateo`, `Elena`). Faltan `Kael` 1/2/3, `Ilse`, `Dante`, `Yui`, `Viktor`, `Camila`, `Idris`, `Julian` (3 fases), `ORACULO_V4` y `:player_defeat`. | **Parcial.** Requiere ampliar `BOSS_SCRIPTS` y evitar que al perder un combate se repita la cinemática previa entera. |
| **Audio dinámico 4/4 → ruptura (`01`–`04`, `07`)** | El guion promete en casi todos los jefes música que se desacompasa cada `+25` de Entropía (`Boss_Julian_Axioma_P1..P3`, etc.). No existe ningún plugin de mezcla multipista en `Plugins/ProtocoloCero/`. | **Riesgo alto en Essentials.** RPG Maker XP / `mkxp-z` reproduce un `.opus`/`.ogg` único por `pbBGMPlay`; cambiar pistas en mitad de un turno reinicia o corta el compás si no se programa transición limpia por fases. |
| **Switches y Variables (`00`–`06`)** | **Colisión grave en `SW 260–283` y `VAR 221–227`** entre `00_BIBLIA`, `02_ACTO2`, `03_ACTO2` y `04_ACTO3`. `DESCARTE_MAPS = [80, 82, 86, 87]` en `009` no coincide con `Map100`–`Map128`. | **Bloqueante (P0).** Imposible compilar la campaña sin una tabla única de IDs antes de montar eventos. |
| **Cajas de texto en `512×384`** | Centenares de bloques de 250–500 caracteres (4–5 cajas seguidas por turno) y escenas de 50–90 cajas sin mover al personaje. | **Fatiga severa** si no se edita al estándar de 2–3 líneas por caja (~125 caracteres). |

---

## 2. Fatiga de Texto y Ritmo en Cajas de Diálogo

Seamos brutales y realistas: **151.096 palabras** en un juego sin *voice acting* y con la interfaz clásica de RPG Maker XP (`Show Text`, ~42–48 caracteres por línea, máximo 3 líneas cómodas = **120–140 caracteres por caja**) equivale a pulsar `Z / Enter` unas **6.500–8.000 veces** solo para leer diálogos.

### 2.1 El problema del bloque largo dentro de la ventana de Essentials

Una auditoría directa sobre los 8 archivos revela cifras preocupantes para la lectura en pantalla (`512×384`, y aún peor en Android con `mkxp-z`):

- **`01_PROLOGO_Y_ACTO1.md`:** 430 bloques dialogados, **175 superan los 130 caracteres** (2+ cajas seguidas) y **91 superan los 220 caracteres** (3–5 cajas seguidas de un solo hablante).
- **`02_ACTO2_CINDER_Y_LEUDAL.md`:** 308 bloques, **128 > 130 chars**, **52 > 220 chars**.
- **`03_ACTO2_CRIO_RAIZ_Y_TRIBUNAL.md`:** 256 bloques, **122 > 130 chars**, **42 > 220 chars**.
- **`04_ACTO3_CRATER_CERO_Y_FINALES.md`:** 322 bloques, **172 > 130 chars**, **83 > 220 chars**.
- **`05` y `06` (NPCs):** ¡Más de **614 intervenciones de NPCs secundarios** superan los 130 caracteres! Hablar con un estibador o una oficinista en `Map105` no debería exigir 4–6 cajas seguidas de exposición sociopolítica.

**Ejemplos reales que ahogan la pantalla:**
1. **`03_ACTO2` (Escena 3.1.3, línea 159 — Zeta por comunicador):** **504 caracteres** de una sola tirada (*«...--ri, ¿me copias? ¡Vale, vale, vale, apenas entra señal en esa sierra!...»*). En Essentials son **4–5 cajas seguidas** con el mismo sprite/color sin pausa ni respuesta.
2. **`01_PROLOGO` (Escena 1.6C, línea 1467 — Elena Moreau):** **502 caracteres** (*«Le hago una oferta formal, sin letra pequeña...»*), precedidos de otro bloque de **423 caracteres** (línea 1464) y otro de **407 caracteres** (línea 1459). En pantalla, Elena suelta **~12 cajas casi seguidas** antes de que Ari pueda contestar `D` / `A` / `B` / `C`.
3. **`01_PROLOGO` (Escena 0.3E, línea 436 — Sora explicando Entropía):** **454 caracteres** de exposición mecánica densa en un único turno, justo cuando el jugador solo quiere probar su primer Pokémon.
4. **`02_ACTO2` (Escena 2.8A, línea 1241 — Orduña por radio):** **449 caracteres** explicando hipotecas clínicas y el seguro de Mina encima de la azotea.
5. **Acotaciones largas convertidas en texto:** En `04_ACTO3` (Escena 4.4.3, Pasillo de Espejos), hay párrafos descriptivos de `T − 00:05.2` y `T − 00:02.1` de más de 300 caracteres. Si el event-maker los mete como cuadros de narrador (`*...*`) en lugar de coreografiarlos con eventos/sprites/gráficos, el clímax emocional de Ciudad Brasa se convierte en una diapositiva de texto.

### 2.2 Dónde se rompe el ritmo Gameplay ↔ Historia ("Cutscene Tunnels")

El patrón de referencia en JRPGs narrativos y fangames top (como *Pokémon Añil* o *Persona 5* en su ritmo de mazmorra) busca alternar **bloques narrativos de 10–20 cajas** con **exploración, puzle o combate**. En *Protocolo Cero*, hay tramos donde el jugador pierde el control durante demasiados minutos seguidos:

1. **Prólogo (`01_PROLOGO`, `0.0` → `0.4`):**
   - Aunque el Prólogo intercala elecciones `[A]/[B]/[C]` y dos decisiones (`D1a`, `D1b`), la suma entre cinemática de apertura (`0.0`), llamada de Kael (`0.1`), aduana + redada (`0.2` — ~55 cajas), taller de Sora (`0.3` — **~103 cajas** entre historia, inicial, visor y tutorial) y Kael #1 (`0.4` — ~51 cajas) implica que **un jugador tarda 25–35 minutos leyendo y caminando por 4 mapas antes de pisar la primera hierba alta real en `Map104` Ruta 1** y empezar a jugar Pokémon libremente.
2. **Clímax del Acto I (`01_PROLOGO`, Escena `1.6`):**
   - Tras derrotar a Nadia Voss, viene `D3` (~29 cajas) → salida a Plaza SYNAPSE (4 mensajes de móvil + Dron, sin combate) → entrada en `Map107` para el holograma de Elena (~41 cajas) → llamada de Nadia (~4 cajas). Son **~75–84 cajas seguidas sin ningún gameplay** entre medias.
3. **Leudal Neón (`02_ACTO2`, Escenas `2.6`–`2.8`):**
   - `2.6` (camerino + discurso de Yui, ~71 cajas contando la secuencia previa) y sobre todo `2.8` (**Azotea `Map118`, ~85 cajas** de discusión a 4 bandas entre Zeta, Orduña, Viktor, Ari + llamada de Sora, **con 0 combates ni puzles**). Es una escena literariamente potentísima, pero en Essentials exige casi 100 pulsaciones de botón seguidas en un mapa donde ni te mueves.
4. **Recta final de Acto III (`04_ACTO3`, Escenas `4.4`–`4.7`):**
   - Pasillo de Espejos (`4.4`, ~39 cajas) → Careo Sora/Elena (`4.5`, ~91 cajas alrededor de un único combate) → Julian (`4.6`, ~53 cajas + `D12`) → Confrontación ORÁCULO v4 (`4.7`, ~32 cajas + `D11`) → Final + Epílogo (~65 cajas).
   - Aquí la fatiga es doble porque **entre Elena (`Map127`) y Julian (`Map128`) no hay exploración ni descanso**: pasas de un diálogo largo + combate jefe + `D10` directamente por ascensor a otro diálogo largo + combate jefe + `D12` + confrontación v4 + `D11` + final.

> **Regla práctica de edición para RPG Maker:** Ningún diálogo entre dos elecciones `[A]/[B]/[C]` o entre dos movimientos de mapa debería superar **12–15 cajas seguidas**. Y cuando haya que contar 3 minutos de lore (ej. Sora en `102` o Ciudad Brasa en `123`/`127`), hay que **hacer caminar al jugador** mientras el acompañante habla en burbujas o micro-eventos por pasos, como hace *03_ACTO2* brevemente en Ruta 5 (`3.7.1`).

---

## 3. Armonía Ludonarrativa

La ambición de *Protocolo Cero* reside en que sus sistemas dialoguen con la historia. Aquí es donde el diseño brilla más... y donde aparecen sus grietas más interesantes:

### 3.1 Entropía → DESFASE (`002_OracleState.rb` y `003_OracleAI.rb`): Un acierto soberbio con dos flecos

- **Por qué funciona ludonarrativamente:** En *Protocolo Cero* no basta con pulsar *Lanzallamas* cuatro veces. `002_OracleState.rb` castiga repetir ataques directos (`+6` Confianza rival, `0` Entropía) y premia estados (`+18` Entropía), prioridad (`+14`), ataques indirectos (`+12`) y cambios tácticos (`+20`). En DESFASE, la IA rival mete ruido real `[-35, +35]` en sus puntuaciones (`003_OracleAI.rb`) y el jugador gana `+15%` de daño ("Factor Humano"). Además, el DESFASE altera físicamente la arena del líder (`:nadia_blackout`, `:mateo_sprinklers`). **El tema del juego ("romper el guion") se siente en los dedos.**
- **Fricciones detectadas:**
  1. **El *exploit* del cambio / estado gratuito:** Como cambiar voluntariamente da `+20` Entropía / `-10` Confianza y usar un movimiento de estado da `+18` / `-8`, un jugador que entienda la fórmula puede pasarse los 4 primeros turnos alternando `Cambio → Protección → Cambio → Tóxico` para forzar un DESFASE artificial aunque no esté jugando creativamente, convirtiendo el sistema en un trámite mecánico.
  2. **Contradicción entre el tutorial de `01_PROLOGO` (0.3F) y `001_Config.rb`:** En `01_PROLOGO` líneas 472–477, el Visor dice en combate: *«+8 Entropía»* por estado, *«+6 Entropía»* por novedad y *«−10 Entropía»* por repetir ataque. En `001_Config.rb` líneas 47–62, el código real aplica **`+18`** por estado, **`+4`** por ataque variado, y repetir ataque suma **`+6` Confianza** (con `0` delta de Entropía). Si no se unifican, el tutorial enseña reglas falsas al jugador.
  3. **Mensajes en combate (`battle.pbDisplay`):** `07_SISTEMA` §2 propone que cada turno salten mensajes de `ORÁCULO` y `[VISOR]`. En Essentials, cada `pbDisplay` detiene el flujo del turno ~1,5–2 segundos (o requiere pulsar tecla). Si en un combate de 10 turnos saltan 20 mensajes de telemetría + cinemática de jefe, el combate se vuelve lento. Lo ideal es mostrar las reacciones de banda solo en cambios de estado o en un *log* no bloqueante, reservando `pbDisplay` para los 4 hitos de `008_BossCinematics.rb`.

### 3.2 `VAR_PERFIL_RIESGO` (`213`): Una mecánica casi invisible

- En `00_BIBLIA` §5.1, `VAR_PERFIL_RIESGO` (`0–100`) mide cuánta telemetría posee SYNAPSE sobre Ari. ¿Qué hace mecánicamente? Suma **`+(Perfil / 10)`** (máximo **`+10 %`**) a la Confianza inicial de los rivales con ORÁCULO.
- **Problema:** En los combates finales (`Elena 94–99,5 %`, `Julian 98 %`, `ORACULO_V4 99 %`), sumar `+10 %` choca contra el techo de `100 %` (o `98 %` en Experto). Es decir, **precisamente cuando más debería importar haber vendido tus datos en `D1a`, `D6` o `D8`, el modificador deja de notarse**. Tampoco existe una UI fuera de combate ni consecuencias urbanas reales (por ejemplo, que con `PERFIL_RIESGO >= 50` los drones de `Map105`/`Map115` te bloqueen paso o suban un 20% los precios en clínicas SYNAPSE).

### 3.3 La gran paradoja Pokémon: Capturar y almacenar en un mundo contra la mercantilización

- Este es el elefante en la habitación de cualquier Pokémon adulto: **criticas que SYNAPSE etiquete a los Pokémon con un Índice de Eficiencia (`IE < 30`) y los encierre en estasis o los envíe al PC de Activos y Bienestar... mientras tú mismo lanzas bolas de plástico para capturar Pokémon salvajes, miras sus IVs/naturalezas para ver si te sirven en gimnasio, y aparcas a 30 en el PC.**
- **Qué hace bien el guion para cubrirse:**
  - En `01_PROLOGO` 0.3F, Sora te da Poké Balls analógicas *"sin chip de trazabilidad"*; en `05_DIALOGOS` 1.9, Paco «Cobre» les quita el diodo con soldador; los **Descartes** (`009_LinkCableAndDescarte.rb`) garantizan `>= 2 IVs a 31` + `:ANTITELEMETRIA`/`:IMPREDECIBLE` para que rescatar marginados sea **óptimo en gameplay**, no un castigo; y `07_SISTEMA` §3 crea diálogos de vínculo para Descartes y Pokémon del equipo.
- **Dónde sigue chirriando:**
  - El jugador compra `Super Balls` y `Ultra Balls` en dispensadores oficiales SYNAPSE (`Map106`, `Map118`) que explícitamente dicen *«Todo envío incluye registro anónimo de usuario»* (`06_DIALOGOS` 5.1) sin consecuencia alguna.
  - Si el jugador captura un `Murkrow NV` por la Pokédex y lo deja pudriéndose en la Caja 1 para siempre, no hay ningún encuadre narrativo de qué es el PC analógico (¿por qué existe una "Caja Pokémon" en una aldea desconectada como `Map122` o en el `Map102` de Sora?). Falta explicarlo diegéticamente como una **red de santuarios analógicos / acogida de barrio** (p. ej. el propio santuario de Paloma «La Jaula» en `Map109` o los pastos del Enclave Raíz `Map124`), y no como almacenamiento digital en la nube.

### 3.4 `Pokévial` Infinito y `Vuelo` Siempre Activo (`010_AlwaysPokevialAndFly.rb`) vs. Drama

Aquí hay una **fractura directa entre el código Ruby ya escrito y la tensión del guion**:
1. **Pokévial infinito vs. escasez narrativa:** En `01_PROLOGO` línea 453, Sora entrega *"un Pokévial analógico —dos cargas limpias de suero para curar a tu equipo fuera de las clínicas de SYNAPSE, recargable en cualquier mesa segura—"* (y además lo llama `:POKEVIAL`, mientras que `010_AlwaysPokevialAndFly.rb` otorga `:VIAL`). En la práctica, `010` fija `INFINITE_POKEVIAL = true`: el jugador puede curar a todo el equipo infinitas veces gratis desde el menú de pausa tras cada entrenador. Eso **destruye la tensión de supervivencia** de la Ruta 4 (`Map119` ventisca), la Ruta 5 (`Map123` sin señal) y el descenso al Cráter (`Map127`, donde Quint dice explícitamente: *"He habilitado la estación de curación aquí mismo. No habrá otra hasta arriba"* — frase que carece de sentido si llevas curación infinita en el bolsillo).
2. **`Vuelo` en interiores y zonas desconectadas:** `010_AlwaysPokevialAndFly.rb` tiene `ALLOW_FLY_INDOORS = true`. Sora explica en `01_PROLOGO` 0.3E que el Módulo Vuelo funciona *"calibrado a la red de repetidores viejos"*. Sin embargo, **en ninguno de los 8 volúmenes del guion se ordena activar `SW 239` (`LOCK_FLY_SWITCH`)** ni en `Map123`–`Map125` (donde la cobertura es **0,0 %** y no hay repetidores!) ni dentro de `Map126`–`Map128` (Cráter Cero y Estadio Cero durante el clímax). Si `SW 239` no se enciende en esos tramos, el jugador puede volar desde delante de Elena Moreau en el Núcleo directamente al puesto de fideos de Cabo Remache.

### 3.5 Combates con guion (`canLose` y `:player_defeat`)

- **Un gran acierto sobre el papel:** Dar diálogo específico de derrota del jugador (`:player_defeat` en `07_SISTEMA`) a cada uno de los 8 Líderes, a Kael, a Elena, a Julian y a ORÁCULO v4 hace que caer derrotado no rompa la atmósfera adulta. En `Kael #1` (`01_PROLOGO` 0.4), perder incluso tiene su propia escena dramática que permite seguir adelante (`canLose`).
- **Un riesgo enorme si no se diseña bien la reentrada:** En los 8 Líderes y en Elena/Julian, el guion asume que si Ari pierde, vuelve a curarse e intenta de nuevo. Pero si el evento en mapa **no marca un interruptor de "escena previa ya vista"**, cada vez que pierdas contra Nadia, Mateo, Dante, Camila, Kael #4, Elena o Julian tendrás que tragarte otra vez el discurso de 30–50 cajas y la elección `[A]/[B]/[C]` antes de que empiece el combate. Eso en `:EXPERT` (sin objetos de mochila y con Level Cap estricto) puede llevar al jugador a abandonar el juego por pura exasperación.

---

## 4. Agencia Real del Jugador (`[A]/[B]/[C]/[D]` y `D1`–`D12`)

### 4.1 Las voces `[A]/[B]/[C]/[D]`: Gran sabor, escaso peso sistémico

- **Lo que funciona:** La regla de `00_BIBLIA` §3.1 se respeta casi siempre. Casi todas las opciones `[A]` (Seco), `[B]` (Humano) y `[C]` (Ruido) arrancan **1 a 3 líneas de reacción genuina** del interlocutor antes de reconducir la escena. Escenas como la conversación con Elena en `1.6C`, con Mateo sobre los obreros en `2.1B`, con Kael tras la clínica en `2.3A` o con Idris en `4.1` hacen que Ari se sienta un protagonista vivo con carácter propio, nunca un muñeco mudo.
- **Dónde falla la agencia:**
  1. **Ilusión de consecuencia en `VAR_TONO_S/H/R/O`:** Aunque `00_BIBLIA` §3.3 promete que, al superar una variable a las demás en `≥ 5` puntos, Sora, Kael, Elena y Zeta cambian su trato hacia Ari, **en `01`–`04` esas comprobaciones apenas existen** (solo aparecen en `D9` con `VAR_TONO_H >= VAR_TONO_S` y en `00_BIBLIA` para el Final 3). Además, el cuarto registro **`[D]` (Silencio)** apenas aparece en dos escenas del Acto III (`Idris` y `Elena`), cuando tendría que haber sido una herramienta recurrente desde el Acto I (`Map107`, `Map108`) y su variable `221` colisiona en `03`/`04`.
  2. **Demasiadas opciones que no cambian la relación:** Hay elecciones como las de `Map104` (Zeta), `Map116` (Yui camerino) o `Map125` (Camila) donde elegir `[C]` Ruido suena agresivo pero el personaje responde amablemente y la escena sigue idéntica. En dosis moderadas es aceptable (sabor de rol), pero tras 150 elecciones, el jugador percibe que el tono `[A]/[B]/[C]` casi nunca altera hechos.

### 4.2 Análisis de `D1a` (`ORÁCULO Lite` → Final Oculto 5 *Cicatriz*)

¿Es una genialidad tipo *NieR:Automata* / *BioShock* o una trampa frustrante? **En su estado actual, es ambas cosas: brillante en la idea, injusta en la ejecución.**

- **Por qué es brillante:** Que aceptar la lentilla gratuita del prólogo (`D1a`) para ahorrar dinero, y rechazar quitársela en el taller de Sora (`0.3B`) —manteniéndola toda la partida a costa de `-50 %` de Entropía—, culmine en el Final 5 (*Cicatriz*) revelando que fuiste la *Rama #04-B: "Válvula de Escape Analógica"* que entrenó a ORÁCULO v5 con tus propios datos oculares, es **narrativa de primer nivel**. Subvierte exactamente el pacto cotidiano de aceptar "términos y condiciones gratis" por comodidad.
- **Por qué puede frustrar muchísimo al jugador real:**
  1. **Coste mecánico oculto demasiado punitivo:** Conservar `ORÁCULO Lite` reduce la ganancia de Entropía al `50 %` durante ~30 horas de juego. Un jugador que en el minuto 10 eligió *"Voy a conservarla, al menos por ahora"* pensando que luego vería para qué sirve, juega toda la campaña con su mecánica principal capada a la mitad (muchos combates se le harán cuesta arriba sin entender por qué le cuesta tanto provocar DESFASE).
  2. **Cero recordatorios en 25 horas:** Entre `Map102` (hora 1) y `Map128` (hora 30), el guion no recuerda casi nunca al jugador que sigue llevando la lentilla ni le da un punto dramático explícito de "última oportunidad antes del punto de no retorno" en el Acto III.
  3. **Secuestro absoluto de `D11`:** Llegar al final tras haber tomado 10 decisiones durísimas (`D1b`–`D10`, `D12`) y que la consola final **anule por completo tu elección** sin aviso previo en la recta final puede sentirse como un castigo arbitrario en una primera partida de 30 horas (especialmente si no hay guardado fácil antes de quitarse la lentilla).

### 4.3 Análisis de `D1b`–`D12`, las 4 Reputaciones y los 5 Finales

- **`D1b`–`D10` y `D12`:** Excelente diseño de dilemas sin barra maniquea. Destacan:
  - `D3` (Nadia: pruebas ahora y despido vs. topo silenciosa hasta `Map126`), que paga espectacularmente en `4.2`.
  - `D7` (Dante: filtración con su nombre arruinando su pensión vs. informe anónimo vs. Orduña).
  - `D8` (Registro Sombra en la azotea de `Map118`): quizá el mejor dilema del juego porque las tres posturas (Zeta incendiando el sistema aunque caigan clínicas, Orduña con la lentitud judicial, Viktor usando la llave como chantaje) tienen lógica aplastante.
  - `D9` (Kael en `Map126`): arrancar el bucle salvando su mente a costa de suspender el quirófano de Mina vs. respetar su autonomía.
  - **Punto débil en `D6` (Café con Elena):** La Opción 3 (*«Exigir condiciones»*) no abre una vía de negociación real; Elena te cierra la carpeta en la cara igual que si rechazas (`Opción 2`), lo que la convierte en una falsa tercera vía.
- **El problema crítico de las 4 Reputaciones (`209–212`) y `D11`:**
  - En [`00_BIBLIA_NARRATIVA_Y_DECISIONES.md`](../00_BIBLIA_NARRATIVA_Y_DECISIONES.md) §6.1, el diseño es **coherente y exigente**: *Reforma* exige `REP_COMISION >= 45` + 2 pruebas formales; *Libre Albedrío* exige `REP_SUBSUELO >= 40` + Kael/Archivo 9 + tonos; *Contrato* exige `REP_SYNAPSE >= 40` + `D6`/`D10`; y *Apagón* queda como salida garantizada.
  - ¡Pero en [`04_ACTO3_CRATER_CERO_Y_FINALES.md`](../04_ACTO3_CRATER_CERO_Y_FINALES.md) líneas 1152–1163, las opciones 1, 2 y 3 aparecen marcadas como **`Disponible siempre`**! Eso rompe la economía de reputaciones del juego entero: da igual que hayas traicionado a Orduña en `D2`, `D3`, `D4`, `D5`, `D7` y `D8`; en `Map128` puedes pulsar el botón de *Reforma* igualmente. Hay que restaurar sin excusa la lógica bloqueante de `00_BIBLIA`.
- **Rejugabilidad de los 5 Finales:** Temáticamente los 5 epílogos son riquísimos y se ramifican muy bien con `D3`, `D7`, `D9`, `D10` y `D12`. Jugablemente, sin un sistema post-créditos de **"Volver antes del Ascensor Abisal / Consola Norte"** (o aviso claro antes de `Map127`), la mayoría de jugadores verá un único final y buscará los otros cuatro en YouTube en vez de rejugar 30 horas.

---

## 5. Exploración, NPCs y Misiones Secundarias (`05`–`07`)

### 5.1 Densidad desigual de NPCs por mapa (`Map100`–`Map128`)

Comparando la densidad real de contenido entre [`05_DIALOGOS_NPCS_SUR_CAPITAL_OESTE.md`](../05_DIALOGOS_NPCS_SUR_CAPITAL_OESTE.md) y [`06_DIALOGOS_NPCS_ESTE_NORTE_RAIZ_CRATER.md`](../06_DIALOGOS_NPCS_ESTE_NORTE_RAIZ_CRATER.md) se aprecia una caída marcada de población a partir de la mitad del juego:

| Tramo / Mapa | Tamaño aprox. | Secciones / NPCs principales | Palabras de NPCs | Sensación jugable al explorar |
| :--- | :---: | :--- | :---: | :--- |
| `Map100` Cabo Remache | `48×38` | 12 bloques (Rosario, 2 estibadores, Anselmo, Nando, Marisol, Curro, Álvaro, Brais, Paco, Lúa, drones) | ~3.452 | **Excelente.** Barrio vivo, denso, lleno de textura obrera. |
| `Map105` Neo-Mesagosa | `64×54` | 7 bloques (2 ejecutivos, Ernesto, Guille, Leo, Lucía, tráfico, streamer, drones) | ~2.202 | **Muy buena.** Metrópoli con contraste claro. |
| `Map111` Fundición Cinder | `52×42` | 7 bloques (4 obreros, Maite, Agustín, Izan, Kike, Ferrán, Bernardo, drones) | ~1.867 | **Buena.** Se siente la tensión sindical. |
| **`Map115` Leudal Neón** | `56×44` | **Solo 2 bloques / 7 NPCs breves** (pareja AR, Rafa, Lumi, Germán, barquero, Salgado, agente) | **~1.143** | **Desaprovechada.** Para ser la segunda gran ciudad (`56×44`), resulta bastante vacía comparada con Remache o Neo-Mesagosa. |
| **`Map120` Pico Crio** | `50×40` | **Solo 4 NPCs** (Félix, Santi, Ramón, Guillermo) + 2 carteles | **~625** | **Fría/vacía** incluso para un glaciar de servidores. |
| **`Map124` Enclave Raíz** | `48×38` | **Solo 5 NPCs** (Sabio, Arturo, Nerea/Roque, Maite, Santi Antena) | **~777** | **Escasa.** Siendo una comuna santuario de `48×38`, necesita más vida cotidiana y Descartes interactivos. |

### 5.2 El valor de volver a pueblos antiguos (4 fases por Acto)

La evolución de casi todo el mundo en 4 fases (`Acto I` → `Acto II` → `Acto III` → `Postgame`), sumada a la TV CRT de `Map101`, los 12 boletines de **Canal SYNAPSE 24h**, las 12 emisiones de **Radio Ruido Blanco** y las 20 **vallas holográficas mutantes** (`07_SISTEMA`), crea una sensación de **mundo reactivo excepcional**.

Sin embargo, en un RPG de Pokémon donde el jugador avanza hacia delante con el `Módulo Vuelo`, casi nadie vuelve voluntariamente a hablar con *Manolo «El Gancho»* en Cabo Remache o *Ernesto* en Neo-Mesagosa en el Acto III si no hay un incentivo jugable. De hecho, **`SQ-08` (*La Carta de Mina*) es un hallazgo magistral** precisamente porque te hace volver a `Map100` en el Acto III, ver cómo ha cambiado el puerto y recoger una misión con peso mecánico y emocional directo en `D9`. Faltan un par de ganchos similares en Acto II–III para premiar ese *backtracking*.

### 5.3 Calidad jugable de `SQ-01`–`SQ-08` y bugs lógicos

Todas las misiones (`SQ-01`–`SQ-08` en `06_DIALOGOS`) tienen un diseño adulto notable, dilemas binarios reales y recompensas útiles (`:CABLEENLACE` en `SQ-02`, atajo en `SQ-03`, `Noibat NV`, `Bronzor NV`, `Focus Sash`/`Leftovers` en `SQ-08`). Aun así, presentan **cuatro fricciones concretas**:

1. **Bug narrativo en `SQ-03` («Turno de Noche en Nodo-7»):** La Opción `[B]` permite llamar a **Nadia Voss** por el intercomunicador del estadio (`Map108`). Pero `SQ-03` es una secundaria abierta del Acto I: si el jugador la completa **después** de vencer a Nadia y aceptar sus datos en `D3-A` (`SW_NADIA_DATOS = ON`), Nadia ha sido despedida de inmediato y está huyendo! No puede responder desde la oficina del estadio ni perdonar al becario Tomás.
2. **Riesgo de soft-fricción en `SQ-07` («Sin Cobertura»):** Pide escoltar a Iago desde `Map124` Enclave Raíz por `Map123` Ruta 5 hasta `Map115` Leudal Neón. Si se usa `pbRegisterPartner` durante el camino, `010_AlwaysPokevialAndFly.rb` bloquea `Vuelo` mientras haya seguidor —obligando a cruzar a pie `Map123 → Map120 → Map119 → Map115`— o requiere un salto de escena al llegar al borde de Ruta 5. Hay que definirlo explícitamente para no desesperar al jugador con escoltas largas.
3. **Bug de orden en `SQ-08` («La Carta de Mina»):** En `06_DIALOGOS` línea 1695, elegir `[A]` ejecuta `$game_variables[204] = [($game_variables[204] - 20), 40].max` **antes** del combate contra Kael en `Map126`. El problema es que `001_Config.rb` (`CLEAR_BASE_CONFIDENCE_AFTER_BATTLE = true`) limpia `VAR 204` a `0` tras cada combate, y en `04_ACTO3` (Escena 4.3.3) el evento de Kael fija `VAR_CONFIANZA_BASE = 94` justo al iniciar el combate — **machacando el `-20%` de `SQ-08`**.
4. **Fricción técnica devastadora en Switches (`260–283`), Variables (`221–227`) y `009_LinkCableAndDescarte.rb`:**
   Además del bug en `009_LinkCableAndDescarte.rb` línea 121 (`DESCARTE_MAPS = [80, 82, 86, 87]` en lugar de `[104, 110, 119, 123]`), los volúmenes `00`, `02`, `03` y `04` reutilizan los mismos IDs para cosas distintas:

   | ID | `00_BIBLIA` / `02_ACTO2` | `03_ACTO2` | `04_ACTO3` |
   | :---: | :--- | :--- | :--- |
   | **`SW 260`** | `SW_ROSARIO_DELATADA` (`00`) | `SW_RUTA4_NUDGING_VISTO` | `SW_INSIGNIA_CENIT` |
   | **`SW 263`** | `SW_INSIGNIA_FUNDICION` (L2 Mateo) | `SW_CRIO_TERMOSTATO_1` | `SW_VALEN_DERROTADO` |
   | **`SW 266`** | `SW_INSIGNIA_ESPEJISMO` (L5 Yui) | `SW_ILSE_DERROTADA` (L3 Ilse) | `SW_NODO_AXIOMA_1` |
   | **`SW 267`** | `SW_INSIGNIA_MERCADO` (L6 Viktor) | `SW_INSIGNIA_CRIOGENESIS` | `SW_NODO_AXIOMA_2` |
   | **`SW 270`** | `SW_SUSURRO_REVELADO` (`00`) | `SW_ELENA_CITACION_TORRE` | `SW_D10_JUICIO` |
   | **`SW 276`** | `SW_RUTA2_RADIO_SORA` (`02`) | `SW_DANTE_TESTIMONIO_FILTRADO` | `SW_D12_ELECCION_JULIAN` |
   | **`SW 278`** | `SW_FACTURA_MINA_LEIDA` (`02`) | `SW_SORA_CONFESION_BRASA` | `SW_FINAL_COMPLETADO` |
   | **`VAR 221`** | `VAR_TONO_O` (`00`) | `VAR_D5_ARCHIVO9` | `VAR_D3_NADIA` |
   | **`VAR 222`** | `VAR_D4_CINDER` (`00`/`02`) | `VAR_D6_PATROCINIO` | `VAR_D7_DANTE` |
   | **`VAR 226`** | `VAR_D8_SOMBRA` (`00`/`02`) | `VAR_CAMILA_RESULTADO` | `VAR_D11_FINAL` |

   *(Nota: curiosamente, las secundarias `SQ-01`–`SQ-08` en `06_DIALOGOS` sí respetaron el bloque `SW 300–323` sin pisarse entre ellas, pero la trama principal de Acto II y III se colisiona a sí misma en tres archivos distintos.)*

---

## 6. Plan de Optimización Jugable (10 Ajustes Concretos)

Ordenados de **máximo impacto técnico/jugable** a **pulido de experiencia**:

### Ajuste 1 — Tabla Maestra Única de Switches (`201–399`), Variables (`201–260`) y Arreglo de `009` / `010` *(Prioridad P0)*
- Asignar rangos **estrictamente disjuntos** por volumen en un único documento maestro y en `001_Config.rb`:
  - `SW 201–259`: Prólogo, Acto I y `SQ` heredadas (`248–251`, `256–259`).
  - `SW 260–299`: Acto II Oeste/Este (`02_ACTO2` — incluye `SW 263` Fundición, `266` Espejismo, `267` Mercado).
  - `SW 300–323`: Secundarias `SQ-01`–`SQ-08` (`06_DIALOGOS`).
  - `SW 330–359`: Acto II Norte/Tribunal/Raíz (`03_ACTO2`, moviendo allí sus switches actuales `260–283`).
  - `SW 360–399`: Acto III, Finales y Postgame (`04_ACTO3`, moviendo allí sus switches actuales `260–281`).
  - `VAR 221–245`: Reserva fija única (`221` `VAR_TONO_O`, `222–230` decisiones `D4`–`D12`, `231–245` resultados de jefes).
- En `009_LinkCableAndDescarte.rb` línea 121, actualizar `DESCARTE_MAPS = [104, 110, 119, 123].freeze` (y añadir mapa interior de Línea 0 si aplica).
- Unificar el ID de objeto `:VIAL` vs. `:POKEVIAL` entre `01_PROLOGO` y `010_AlwaysPokevialAndFly.rb`.

### Ajuste 2 — Regla de Troceado de Cajas (`≤ 130` caracteres) y Puntos de Control en Cutscenes Largas *(Prioridad P0)*
- Antes de importar el guion a eventos de RPG Maker XP, pasar una fase de corte a todas las líneas que superen los **130 caracteres**:
  - Cada intervención de **> 250 caracteres** debe dividirse en frases breves de 2–3 líneas reales con cambios de expresión, pausa o giro de sprite entre medias.
  - Reducir un **20–25 % la verborrea de los NPCs ambientales de `05` y `06`** (de 3–5 cajas a 1–2 cajas contundentes por pase).
  - En las 4 escenas con riesgo de túnel (`0.3` Taller de Sora, `1.6` Torre SYNAPSE, `2.8` Azotea Leudal, `4.5` Núcleo), insertar un pequeño desplazamiento obligatorio del jugador o interacción física (p. ej. en `2.8` obligar a caminar hacia la antena o mirar por el tragaluz de la clínica antes del debate; en `0.3` permitir caminar por el taller tras elegir inicial antes de activar el tutorial).

### Ajuste 3 — Unificación de Curva de Niveles, Orden de Líderes y `008_BossCinematics.rb` *(Prioridad P0)*
- Resolver inmediatamente la contradicción entre `03_ACTO2` (Ilse = L3 Nv. 30–33, Dante = L4 Nv. 35–38, Camila = L7 Nv. 50–53) y `06_DIALOGOS` / `07_SISTEMA` (Yui = L3, Ilse = L4 Nv. 49–52, Dante = L5, Camila Nv. 55–58).
- Manteniendo el orden canónico de `00_BIBLIA` (`Nadia → Mateo → Ilse → Dante → Yui → Viktor → Camila → Idris`), ajustar `06_DIALOGOS` a los niveles de `03_ACTO2`, recalibrar `BADGE_LEVEL_CAPS` en `007_LostieQOL.rb` a `[22, 35, 38, 42, 46, 50, 55, 60]` (y `68` tras 8ª medalla), y **subir a Julian Aster a Nv. 64–68** por encima de Elena Moreau (`Nv. 61–64`) para que el Campeón final no sea de menor nivel que el penúltimo jefe.
- Ampliar `008_BossCinematics.rb` con los **15 combates completos** de `07_SISTEMA`, diferenciando `["Kael", 0..3]` por `version` (ya que `boss_key_for` hoy ignora `party_id`/`version`), unificando las cifras de `Confianza Base` (`Nadia 70 vs 88`, `Elena 94 vs 99,5`, `Kael #2 72 vs 84`), e implementando el hook `:player_defeat`.

### Ajuste 4 — Checkpoints de "Escena Previa Vista" al Perder contra Jefes *(Prioridad P1)*
- Todo combate de Jefe o Rival obligatorio (`Nadia`, `Mateo`, `Ilse`, `Dante`, `Yui`, `Viktor`, `Camila`, `Idris`, `Kael #2–#4`, `Elena`, `Julian`) debe activar un switch temporal `SW_JEFE_CHARLA_VISTA` tras su monólogo inicial.
- Si el jugador pierde y vuelve a hablar con el Líder (o reinicia desde el campamento de `Map126`/`Map127`), **se dispara una línea breve de revancha** (2 cajas) y arranca directo el combate, sin obligar a repetir 35–60 cajas de texto filosófico ni las decisiones `[A]/[B]/[C]`.

### Ajuste 5 — Reequilibrio de `Pokévial` (Cargas Finitas) y Bloqueo de `Vuelo` en Zonas Sin Señal *(Prioridad P1)*
- Modificar `010_AlwaysPokevialAndFly.rb` para que el `Pokévial` refleje exactamente la narrativa de `01_PROLOGO` 0.3E:
  - En `:STORY`: cargas infinitas (comodidad narrativa pura).
  - En `:STANDARD` y `:EXPERT`: **2 cargas iniciales** (ampliables a 3–4 con mejoras en `Map102` Taller de Sora), recargables automáticamente en **Cualquier Centro / Refugio / Mesa Segura** (`Map100` Rosario si no fue delatada, `Map102` Sora, `Map104` caseta, `Map106`, `Map109` Rufino, `Map113`, `Map118`, `Map122`, `Map124`, `Map126` campamento, `Map127` puesto de Quint). Así el jugador evita caminatas absurdas de regreso, pero **las mazmorras largas (`Ruta 4`, `Ruta 5`, `Núcleo`) recuperan tensión real de desgaste**.
- Activar `SW 239` (`LOCK_FLY_SWITCH = true`) al entrar en `Map123` (Senda Desconectada), `Map124` (Enclave Raíz), `Map125`, y desde la entrada al Ascensor Abisal en `Map126` → `Map127` → `Map128` hasta derrotar a `ORÁCULO v4` (con opción de regresar solo por el ascensor al campamento de `Map126` antes de subir a `Map128`).

### Ajuste 6 — Hacer Justo el Final Oculto 5 (*Cicatriz*) sin Destruir la Sorpresa *(Prioridad P1)*
- Añadir al HUD de combate (`005_BattleUI_Telemetry.rb`) un indicador discreto ámbar/cian `[LITE -50% ENT]` cuando `SW_LITE_CONSERVADO == ON` (`SW 204`) para que el jugador recuerde que lleva el implante puesto y entienda por qué su Entropía sube a la mitad.
- Incluir **dos advertencias diegéticas claras sin spoiler** antes del punto de no retorno:
  1. Al entrar en `Map123` Senda Desconectada (`0 %` señal), la lentilla emite un pitido de error de búsqueda de red y **Sora** avisa: *«¿Todavía llevas esa cosa en el ojo? Antes de bajar al Cráter, decide si quieres entrar limpio o con sus ojos puestos.»*
  2. En el campamento de `Map126`, **Zeta** detecta la señal residual si `SW 204 == ON`.
- Tras sufrir el Final 5 (*Cicatriz*), ofrecer al jugador en la pantalla de guardado Postgame la opción explícita de regresar justo antes de `Map126` / Taller de Sora para extirpar la lentilla y desbloquear `D11` sin rejugar toda la campaña desde `Map101`.

### Ajuste 7 — Restaurar Bloqueos Reales en `D11` y Dar Peso Palpable a `VAR_PERFIL_RIESGO` y `[D] Silencio` *(Prioridad P1)*
- Corregir `04_ACTO3` (Escena `4.7.4`) para restaurar exactamente las condiciones de desbloqueo de `00_BIBLIA` §6.1: **solo *Apagón* está siempre disponible**; *Reforma* exige `REP_COMISION >= 45` + al menos 2 pruebas entregadas (`D3`, `D4`, `D5`, `D7`, `D8`); *Libre Albedrío* exige `REP_SUBSUELO >= 40` + aliado/rescate (`D9` o `D5`) + tonos; *Contrato* exige `REP_SYNAPSE >= 40` + `D6`/`D10`. Así cada reputación importa al final.
- Potenciar `VAR_PERFIL_RIESGO` (`213`): que en `50+` aumente un `20%` los precios en dispensadores SYNAPSE y añada un combate de auditoría extra en `Map114` / `Map119`; y que su impacto en la Confianza inicial de los jefes sea de `+(Perfil / 5)` (hasta `+20%`, sin capar por debajo del umbral solo al 99%).
- Introducir el registro **`[D]` (Silencio)** en al menos 8–10 momentos clave de `01`–`03` (primer holograma de Elena `1.6C`, café `3.5`, juicio `3.6`, confesión de Sora `3.7`) para que no parezca un botón olvidado hasta el Acto III.

### Ajuste 8 — Ajustar Economía de Entropía (`001_Config.rb` / `002_OracleState.rb`) y Audio de DESFASE *(Prioridad P2)*
- Para evitar el *farmeo* de DESFASE a base de hacer cambios de Pokémon en bucle (`+20` cada turno), aplicar rendimiento decreciente a acciones repetidas del mismo tipo sin atacar (p. ej. cambio táctico consecutivo: `+20` → `+10` → `+4` si el turno anterior también fue cambio o estado defensivo).
- Alinear los textos del tutorial de `01_PROLOGO` 0.3F con los valores reales de `001_Config.rb` (`+18` estado, `+4` ataque variado, `+6` Confianza rival al repetir).
- En combate de jefes (`008_BossCinematics.rb`), sustituir la promesa irreal de stems multipista en tiempo real por un efecto sonoro viable y memorable en RPG Maker XP: al entrar en **DESFASE**, ejecutar `pbSEPlay("SE_Desync_Shatter")` + bajar momentáneamente el volumen de la BGM (`bgm.volume = 35`) durante 1 segundo de silencio dramático o cambiar la BGM en hitos fijos (como las 2 fases reales de Julian Aster en `Map128`).

### Ajuste 9 — Repoblar `Map115` Leudal Neón, `Map120` Pico Crio y `Map124` Enclave Raíz + Recompensar el *Backtracking* *(Prioridad P2)*
- Añadir **4–5 NPCs con vida propia y minieventos** a `Map115` (especialmente en los canales este y embarcadero, donde hoy hay desierto para un mapa `56×44`), `Map120` (técnicos congelados, montañeros de relevo) y `Map124` (Descartes libres interactivos que cuenten su pasado y den bayas/objetos analógicos).
- Aprovechar el excelente trabajo de 4 fases de `05` y `06` vinculando **3 micro-encuentros opcionales de Acto II y Acto III** mediante `CALL-01..16` (por ejemplo: que Tía Rosario avise en Acto II para recoger un objeto de vínculo en `Map101`, o que Don Anselmo en `Map100` entregue una pieza clave de `Cabo Remache` al volver tras derrotar a Mateo).

### Ajuste 10 — Resolver la Fricción de Cajas PC, el Bug de `SQ-03` y el Hook de `SQ-08` *(Prioridad P2)*
- Renombrar narrativamente el PC en talleres y refugios analógicos como **«Red de Acogida del Subsuelo»** (con un diálogo breve de Paloma «La Jaula» en `Map109` o Sora en `Map102` explicando que los Pokémon que no llevas en el cinturón rotan descansando en las granjas de Cabo Remache / Enclave Raíz, no encerrados en discos duros).
- En `SQ-03` (`06_DIALOGOS` línea 1300): añadir rama condicional `if $game_switches[225]` (`SW_NADIA_DATOS == ON` — Nadia ya fue despedida) para que la Opción `[B]` dirija el informe al **Inspector Orduña** o al **Comisario Beltrán** en lugar de llamar a Nadia al estadio.
- En `SQ-08` (`06_DIALOGOS` línea 1695): sustituir la resta anticipada sobre `VAR 204` por la comprobación directa en `04_ACTO3` Escena 4.3.3: si `SW_SQ08_CARTA_LEIDA_ANTES` (`323`) está ON, inicializar `Kael #4` en `74%` (`94 - 20`) y sumar `+15` de Entropía inicial tras el primer turno.
