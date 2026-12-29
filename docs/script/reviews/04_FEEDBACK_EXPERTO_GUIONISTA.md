# INFORME DE SCRIPT DOCTORING — *Pokémon: Protocolo Cero* (Vols. `00`–`07`)

> **Rol:** Guionista Senior / Script Doctor (estructura dramática, coherencia multi-volumen, *setup & payoff*, arcos corales y cirugía de diálogos)  
> **Objeto de auditoría:** Suite completa de guion en `/home/antigravity/pokemon-protocolo-cero/docs/script/` (`00_BIBLIA_NARRATIVA_Y_DECISIONES.md` a `07_SISTEMA_COMBATE_RADIO_Y_TEXTOS_MUNDO.md`)  
> **Veredicto rápido:** Una obra de ambición literaria y dramática extraordinaria, lastrada por **fracturas de continuidad entre volúmenes escritos en paralelo**, **colisiones críticas de *switches*/variables**, **un Acto II partido con ping-pong geográfico** y **varios *setups* potentes que nunca cobran su *payoff*** en el Acto III.

---

## 1. Veredicto de Script Doctor Global

**Nota global actual: 7,4 / 10** *(Potencial real de **9,5 / 10** tras una pasada de showrunner para coser continuidad, reordenar el Acto II y podar diálogos explicativos).*

### Diagnóstico estructural como obra completa
*Pokémon: Protocolo Cero* posee algo rarísimo en el medio: **un motor dramático adulto auténtico donde el antagonista tiene razón a medias**. La premisa de *Ciudad Brasa 2057* —dos amigas partidas en dos por la muerte de una adolescente (Lía Moreau), donde una intenta extirpar la incertidumbre del mundo y la otra intenta demostrar que el libre albedrío merece el riesgo— sostiene emocionalmente toda la campaña. El Prólogo y el Acto I (`01`), la secuencia de Fundición Cinder (`02`), el Pasillo de Espejos y el Careo Sora/Elena (`04`) tienen factura de drama de prestigio.

Sin embargo, al leer los ocho volúmenes como un único guion maestro, queda al descubierto la costura de **varias manos escribiendo sin un «showrunner pass» final**:
1. **El Acto II está roto entre `02` y `03`:** la división por bloques geográficos (`02` Oeste/Este vs. `03` Norte/Centro/Suroeste) no coincide con la progresión dramática ni con la geografía del mapa, provocando incoherencias de nivel, saltos de tono y decisiones mayores (`D6` vs. `D8`) que se ignoran entre sí.
2. **El equipo de `05`, `06` y `07` trabajó sobre borradores antiguos de la Biblia:** sobreviven nombres obsoletos (`Torre Zafiro`, `El Pozo`, `Yui «Lyra»`), otro orden de Líderes, edades imposibles y NPCs de interior que duplican o contradicen a los de la trama principal (`01`–`03`).
3. **Hay *setups* maestros sin *payoff*:** el mayor misterio doméstico de Ari (la desaparición de su padre en 2086 y la carpeta azul) y la gran conspiración sembrada por Quint en `03` (los «17 segundos borrados» de Ciudad Brasa) **desaparecen sin resolverse** en `04`.
4. **Riesgo de saturación discursiva:** demasiados personajes verbalizan su propia tesis filosófica antes de sacar su primer Pokémon, usando muletillas corporales y sintaxis casi idénticas.

---

## 2. Auditoría de Estructura Dramática y Curva de Tensión

### 2.1 Incidente Incitador y Cierre del Acto I (`01`) — **9,0 / 10**
- **Apertura (`0.0`–`0.1`):** Modélica. El contraste entre la final estéril al 99,8 % en Estadio Cero (39 segundos, aplauso enlatado) y el altillo con lluvia ácida y la deuda de 48.200 Cr. establece tema, mundo y herida personal en cinco minutos.
- **Incidente incitador (`0.2`–`0.4`):** La doble pinza `D1a` (ORÁCULO Lite) + `D1b` (clínica de Tía Rosario) ancla el conflicto en el cuerpo y el bolsillo antes de entregar siquiera el inicial. El duelo con Kael (`0.4`) coronado por la videollamada de Mina (`11` años, tos contenida) convierte al rival en tragedia viva desde la primera hora.
- **Cierre del Acto I (`1.5`–`1.6`):** Impecable escalada dramática. Ari pasa de buscar una licencia de barro (`Map109` Copa Cortocircuito) a doblegar a una Líder con fe sincera en el cálculo (`Nadia`), asumir su primera consecuencia institucional (`D3`) y recibir el primer golpe de tablero de **Elena Moreau** (`Map107`). La frase de salida (*«espero que sea usted capaz de demostrarme que me equivoco»*) es un cierre de Acto I de manual.

### 2.2 El Problema del Acto II: Orden Real de Líderes y Fractura entre `02` y `03` — **5,8 / 10**
Aquí reside la mayor grieta estructural del guion. La Biblia (`00`) fija el orden:
> `1. Nadia → 2. Mateo → 3. Ilse → 4. Dante → 5. Yui → 6. Viktor → 7. Camila → 8. Idris`

Pero los archivos lo parten así:
- `02_ACTO2_CINDER_Y_LEUDAL.md` = **Mateo (L2)** + **Yui (L5)** + **Viktor (L6)** + **`D8` (Registro Sombra)**
- `03_ACTO2_CRIO_RAIZ_Y_TRIBUNAL.md` = **Ilse (L3)** + **Dante (L4)** (`D6` Elena) + **Camila (L7)** + **Cierre Acto II**

Además, **`06` y `07` usan un orden distinto**: en `06` Yui es el **3er Gimnasio** e Ilse el **4º** (`06:201, 507`), y en `07` la matriz oficial es `J1 Nadia → J2 Mateo → J3 Yui → J4 Ilse → J5 Dante → J6 Viktor → J7 Camila → J8 Idris` (`07:25-39`).

#### Por qué el orden de `00`/`03` (`Mateo → Ilse → Dante → Yui → Viktor`) chirría en estructura y geografía:
1. **Ping-pong geográfico absurdo:** Según `03:75` y `06:406`, a `Map119` (Ruta 4 / Pico Crio) **se accede desde el norte de `Map115` Leudal Neón**. El orden de `00` obliga al jugador a cruzar `Map114` y `Map115` (Leudal Neón) *ignorando* a Yui y Viktor, subir a Pico Crio (`L3 Ilse`), bajar de vuelta a Neo-Mesagosa (`L4 Dante`), volver al este a Leudal Neón (`L5 Yui`, `L6 Viktor`) y volver a subir al norte a Pico Crio para cruzar al oeste hacia Enclave Raíz (`L7 Camila`). Geográficamente es un sinsentido.
2. **El Midpoint (`D6`) y la Crisis (`D8`) chocan y se ignoran:**
   - `D6` (*Café con Elena*, `03:3.5`) ocurre con 4 medallas, antes de Leudal (`02:2.6-2.8`). Si Ari **acepta el patrocinio de SYNAPSE en `D6`**, lleva un módulo de telemetría pasiva en el Visor y es socio corporativo. Sin embargo, al llegar a Leudal (`02`), nadie —ni Zeta, ni Viktor, ni Orduña— reacciona a `D6`, y Ari puede **volcar todo el Registro Sombra en `D8-A` hundiendo las acciones de su propia patrocinadora** sin que el texto mencione jamás la traición al contrato recién firmado.
   - A la inversa, `D8` (azotea de `Map118`) tiene una energía de **clímax de Acto II**: las pantallas arden, la bolsa cae un 51 %, la clínica de abajo entra en emergencia eléctrica y Zeta se rompe o se radicaliza (`SW_ZETA_RADICALIZADA = ON`). Sin embargo, justo después, en `03:3.1` y `03:3.9`, Zeta habla con Ari por comunicador **como si no hubiera pasado nada entre ellos** (porque `03` no contempla la ruptura de `D8-B`/`D8-C`).
3. **Caída de ritmo antes del cierre del Acto II:** Pasar de la crisis nacional de `D8` (`02:2.8` — mercados suspendidos, hospitales en riesgo) al debate bioético pausado de **Camila** en Enclave Raíz (`03:3.8`) provoca un bajón de urgencia dramática. El *bosque desconectado* (`Map123`–`Map125`) funciona de maravilla como **ojo del huracán** (pausa íntima tras el Midpoint), pero NO después de detonar el Registro Sombra en televisión nacional.

#### Orden dramático recomendado para el Acto II (reparación limpia):
1. **L2 Mateo Cinder** *(Oeste — `Map110`–`113`, `D4`)*: escala el conflicto al mundo laboral y revela la factura de Mina.
2. **L3 Yui Amano** *(Este — `Map114`–`116`)*: viaje natural por el Viaducto/Ferry hacia Leudal. El clímax en directo (`7,9M` espectadores) convierte a Ari en amenaza mediática real para SYNAPSE.
3. **MIDPOINT — Citación de Elena (`D6`) & L4 Dante Okoro (`D7`)** *(Centro — `Map107`–`108`)*: tras tumbar la audiencia de Leudal, Elena invita a Ari a tomar café (`D6`) y, si rechaza o tensiona, responde el Tribunal (`D7`). Este es el verdadero giro de mitad de obra: de corredor rebelde a actor político.
4. **L5 Ilse Havel (`D5`) → L6 Camila Reyes-Ortega** *(Norte a Noroeste — `Map119`–`125`)*: siguiendo la subida lógica de Leudal a Pico Crio (pista de «Susurro»/Quint y horror de `Archivo 9`) y cruzando sin señal a Enclave Raíz (confesión de Sora sobre 2057 y ética biológica de Camila). Es el *«All Is Lost / Refugio antes de la tormenta»* del Acto II.
5. **L7 Viktor Strand (`D8`) → Crisis Global v4 (`3.9`)** *(Regreso a Leudal/Subsuelo — `Map117`–`118`)*: al volver con la prueba moral y la confesión de Sora, Ari cierra el cerco financiero con Viktor, obtiene el Registro Sombra y detona **`D8`**, cuya consecuencia directa obliga al Consejo a activar el **Despliegue Global de ORÁCULO v4** (`3.9`) y a conectar a Kael al Núcleo. ¡Causa → efecto impecable!

### 2.3 Crisis del Acto III y Cierre de los 5 Finales (`04`) — **7,8 / 10**
- **Aciertos mayores:** La secuencia `Idris (4.1)` → `Desenmascaramiento de Quint (4.2)` → `Kael D9 (4.3)` → `Pasillo de Espejos (4.4)` → `Careo Sora/Elena D10 (4.5)` → `Julian Aster (4.6)` tiene una progresión temática magistral: primero cae el piloto que huyó del error, luego el ingeniero hipócrita, luego el amigo rehén, luego el fantasma de 2057, luego la arquitecta y finalmente el campeón atrapado en el trono.
- **Grietas de ritmo y clímax en `04`:**
  1. **Fatiga de «jefe final» consecutivo:** En `Map126`–`Map128` hay **Valen → Kael #4 → Auditores de Élite → Elena Moreau → Julian Aster**, y además **`07` (`J12`) añade un sexto combate contra el Núcleo ORÁCULO v4**, mientras **`04:4.7.3` lo resuelve como escena interactiva sin combate** (`[DESFASE IMPOSIBLE]`). Hay que unificar: la solución de `04` (quitarse el Visor y romper el 99,9 % sin combatir) es dramáticamente **superior** a meter un sexto combate contra una máquina sin rostro justo después del clímax catártico de Julian.
  2. **Urgencia médica rota entre `D12` y `D11`:** En `04:1033`, Quint grita que tienen **«una ventana de noventa segundos para fijar el protocolo de extracción médica»** de Julian tras caer la Fase Axioma. Ari elige `D12`... y acto seguido se queda charlando tranquilamente cinco minutos con ORÁCULO v4 en la Consola Norte (`4.7`) mientras la sala proyecta diapositivas de sus decisiones (`04:1088`), olvidando por completo la emergencia de noventa segundos de Julian.
  3. **Incompatibilidad de Postgame (`PG-1`–`PG-3`) con los Finales 4 y 5:** Los tres ganchos de Postgame en `04:1597-1658` están escritos **exclusivamente para los Finales 1, 2 y 3**. Si el jugador sacó el **Final 4 (*Contrato*)**, Sora cerró su taller y abandonó Cabo Remache para siempre (`04:1483-1494`), pero en `PG-3` deja una carta amistosa en el banco invitando a Ari a un combate en Cénit, y en `PG-1` Yui ya no tiene teleprompter aunque su tarjeta de créditos en Final 4 dice explícitamente que *«sigue habiendo un teleprónter encendido detrás de cada cámara»* (`04:1503`). Y si sacó el **Final 5 (*Cicatriz*)**, el taller de Sora está precintado y Zeta desaparecida (`04:1572`), haciendo imposibles `PG-2` (hablar con Zeta en `Map126`) y `PG-3` (entrar al taller de Sora) sin justificación narrativa.

---

## 3. Auditoría de *Setup & Payoff* y Coherencia Entre Volúmenes (`00`–`07`)

Esta es la auditoría quirúrgica de pistas sembradas vs. pagadas, *switches* y contradicciones literales entre guionistas:

### 3.1 *Setups* maestros con *Payoff* roto, ausente o contradictorio

| Hilo / Setup | Dónde se siembra | Qué ocurre en `04` / Resolución | Diagnóstico de Script Doctor |
| :--- | :--- | :--- | :--- |
| **1. Los «17 segundos / 3 segundos borrados» de Ciudad Brasa 2057** | `02:176` («Susurro»): *«tres segundos borrados antes del impacto»*.<br>`03:243, 249` (Quint): *«`CB-2057-000 // OFFSET +17s`... Alguien en Operaciones purgó esos diecisiete segundos... un sistema que aprende a ocultar su primer fallo acaba necesitando controlar el mundo entero»*. | **NO SE RESUELVE.** En `04:620-660` vemos «los últimos 14 segundos» completos sin ninguna purga ni revelación criminal: fue un accidente por improvisación de Sora + mal aislamiento de obra. Solo `PG-3` (`04:1650`) menciona de pasada un fotograma donde Lía sonreía. | **P0 — Estafa narrativa.** Si Quint promete en `03` que el corte oculta un secreto fundacional que obligó a SYNAPSE a controlar Paldea, `04` **debe revelar qué había en esos segundos** (p. ej. que ORÁCULO v1 *sí* falló/calculó mal la viga o que Operaciones ignoró una alerta de obra de la constructora antes del combate) **o eliminar la promesa de conspiración en `02`/`03`**. Además, unificar cifra: **3s vs. 14s vs. 17s**. |
| **2. Desaparición del padre de Ari (2086) y la «carpeta azul»** | `00:53`: técnico de mantenimiento que desaparece tras denunciar irregularidades al cerrar el Estadio Municipal (`48.200 Cr.` deuda + carcasa v1 sin lente).<br>`01:141`: nota *«No sirve para mirar a los demás; guárdalo igual»*.<br>`05:103` (Don Anselmo): *«Le vi bajar de una furgoneta con un técnico de la Liga... Llevaba una carpeta azul»*. | **CERO PAYOFF.** Jamás vuelve a mencionarse en `02`, `03` ni `04` (ni en el Registro Sombra, ni en el careo con Elena, ni en Quint, ni en los epílogos 1–4; la deuda solo se menciona en Final 5 `04:1564`). | **P0 — Hilo protagonista abandonado.** El motor personal inicial de Ari se evapora. Hay que darle un cierre en `Map127` (un archivo de seguridad en Nodo I/II o una línea de Quint/Orduña revelando qué denunciaba aquella carpeta azul y si está vivo en el extranjero/exilio o murió silenciado). |
| **3. Identidad de «Susurro» = Dr. Aurelio Quint** | `01:789` (`Map107`): Quint filosofa sobre `v4` y huye.<br>`02:176-184` (Mensajero bajo viaducto).<br>`03:203-260` (`Map122` Refugio): habla de los 17s borrados y escapa dejando estática `7.3`. | **PAGA MUY BIEN (`04:234-356`).** Su confesión cobarde (*50 % culpa, 50 % borrar sus logs antes de ir a la cárcel*) es uno de los mejores giros morales del guion y madura a Zeta de golpe. | **Ajuste menor:** en `03:259` la pista de salida (*«microsegundo de estática muy familiar para la Frecuencia 7.3»*) telegrafía demasiado el giro antes de `Map126`. Conviene hacerla más sutil (un tic verbal o el olor a tabaco/ozono). |
| **4. Enfermedad, factura y contrato de Mina Vance** | `00:206`: inhaladores sintéticos de **2.400 Cr./mes**.<br>`01:108`: «bajó las escaleras sin inhalador».<br>`02:378-382`: Expediente **#4419-MV**, Fibrosis alveolar, **42.800 Cr./mes**.<br>`04:401, 497`: Póliza **#884-MV**, y aparece de la nada un **trasplante urgente el jueves a las 8:00 tras 4 años esperando compatibilidad**. | El clímax emocional de Kael (`D9`) depende de esa urgencia del jueves, pero contradice el tono crónico estable de `01`–`02` y cambia número de póliza y coste ×18. | **P1 — Unificar dossier médico.** Dejar `42.800 Cr./mes` (o `2.400` en `00` corregido a `42.800`, porque `2.400` suena demasiado fácil de pagar para que Kael venda su mente), unificar código `#4419-MV` y **sembrar la fecha de la operación de trasplante ya en `02:2.2C`** (en la hoja impresa de `Map113`) para que no parezca sacada de la chistera en `Map126`. |
| **5. `ORÁCULO Lite` (`D1a`) → Final Oculto *Cicatriz*** | `01:214`: El agente promete *«Prioridad Estándar... y desbloqueo de licencias de acceso a Neo-Mesagosa»*.<br>`01:352`: Conservada reduce Entropía 50 %. | `04:1511-1585`: Gran golpe de efecto (*Rama #04-B*), pero **roto en su premisa**: en `01:789`, `05:805`, `06:368` todos los escáneres dicen *«Sin perfil biométrico / cero lectura»* aunque Ari lleve el Lite puesto; ni Elena en `D6`, ni Sora en `Map123`/`127` notan el destello azul ocular. | **P0 — Coherencia de `SW_LITE_CONSERVADO`.** Si Ari conserva Lite en `D1a`, los arcos de `Map103`/`107` deben darle acceso estándar (pero *sin* Licencia de Combate v3, manteniendo necesario a Orduña para competir), Elena debe sonreír con leve complicidad en `D6`, y en el ojo debe existir un microparpadeo cian sutil en actos II–III para que el jugador atento sienta que «algo le observa». |
| **6. `D12` (Destino de Julian Aster)** | `00:152`: Opción 3 es *«Aceptar su voluntad de permanecer como ancla (solo si ORÁCULO no se destruye)»*. | `04:1049-1062`: Opción 3 es *«Transferir la clave a Julian para que elija desconectarse gradualmente en 3 semanas»*. | **P2 — Alinear `00` con `04`.** La versión de `04` (autonomía real para elegir su propia desintoxicación) es mucho mejor temáticamente y evita contradecir el Final 1 (*Apagón*). Actualizar `00_BIBLIA`. |
| **7. Condiciones de desbloqueo de `D11` (Finales 1–4)** | `00:407-413`: Exige umbrales estrictos (`REP_COMISION >= 45 + 2 pruebas` para *Reforma*; `REP_SUBSUELO >= 40 + Kael/Archivo9 + tono` para *Libre Albedrío*; `REP_SYNAPSE >= 40 + D6/D10` para *Contrato*). | `04:1152-1167`: *Apagón*, *Reforma* y *Libre Albedrío* están **disponibles siempre** sin requisitos (solo cambian si el epílogo es «reforzado»), y *Contrato* sube a `REP_SYNAPSE >= 60`. | **P0 — Decisión de diseño y guion.** Si `Reforma` y `Libre Albedrío` siempre están abiertos, las reputaciones y pruebas de `D3`–`D8` pierden peso dramático real. Conviene mantener los candados de `00_BIBLIA` (con `Apagón` como válvula de escape garantizada). |

---

### 3.2 Tabla de Contradicciones Literales Entre Volúmenes (`00`–`07`)

Cazadas línea a línea entre documentos redactados por distintos colaboradores:

1. **COLISIÓN MASIVA DE SWITCHES Y VARIABLES (Riesgo crítico de bug en RPG Maker):**
   - El rango `SW 260–289` y `VAR 221–230` está asignado **cuatro veces de forma incompatible**:
     - **`00_BIBLIA` (`§5.3`):** `SW 260` = `ROSARIO_DELATADA`, `261` = `NADIA_TOPO`, `262` = `KAEL_ALIADO`, `263–269` = Insignias 2–8, `270–275` = Acto III; `VAR 221` = `VAR_TONO_O`, `222–230` = `D4`–`D12`.
     - **`02_ACTO2` (`§0.2`):** `SW 263/266/267` = Insignias, `276–296` = escenas de Cinder y Leudal; `VAR 222` = `D4`, `226` = `D8`, `231–234` = resultados.
     - **`03_ACTO2` (`§0.2–0.3`):** **sobrescribe** `SW 260–283` (`260` = `RUTA4_NUDGING`, `263` = `CRIO_TERMOSTATO_1`, `267` = `INSIGNIA_CRIOGENESIS`, `276` = `DANTE_TESTIMONIO_FILTRADO` — chocando con `SW 276` `RUTA2_RADIO_SORA` de `02`) y **sobrescribe** `VAR 221–227` (`221` = `D5`, `222` = `D6` chocando con `D4`!).
     - **`04_ACTO3` (`§0.2–0.3`):** **vuelve a sobrescribir** `SW 260–281` (`260` = `INSIGNIA_CENIT`, `262` = `SUSURRO_REVELADO` chocando con `KAEL_ALIADO`, `264` = `D9_KAEL` chocando con `TERMOSTATO_2`) y **sobrescribe** `VAR 221–227` (`221` = `D3`, `222` = `D7`, `223` = `D8`, `226` = `D11_FINAL` chocando con `D8` y `CAMILA_RESULTADO`!).
   - *Solución obligatoria:* unificar una sola tabla maestra (`SW 201–450` y `VAR 201–260`) antes de tocar un solo evento de RPG Maker.

2. **Nombres obsoletos supervivientes (residuos de borradores previos):**
   - **`Torre Zafiro` en lugar de `Torre SYNAPSE`:** aparece en `02:149, 422, 532, 789, 1198`; `03:212, 387, 151, 167, 898`; `06:705`; y `07:129, 228, 389, 431, 641, 726, 730, 824, 851, 899, 965, 969`. (¡Más de 20 apariciones!)
   - **`El Pozo` en lugar de `El Relé`:** en `07:241` (*«El circuito oficial no es El Pozo, \PN»*).
   - **`Yui Amano («Lyra»)`:** en `07:27, 87, 745` la llaman «Lyra» mientras en `00`–`06` es solo Yui Amano.
   - **Edificio/Estadio `Nodo-7`:** en `01` y `05` llaman así al Estadio Oficial (`Map108`), pero `00` apenas usa ese nombre. Unificar si es el nombre técnico del gimnasio de Nadia o no.

3. **Contradicciones de edad y cronología de personajes:**
   - **Elena Moreau:** `68 años` en `00:288` y `04:708` (cuadra con tener 36 en 2057 cuando Lía tenía 15, `03:220` y `04:640`), pero **`58 años`** en `01:1453` y `03:454, 23` (lo que la haría haber entrado a SYNAPSE con 13 años en 2044 y haber sido madre de Lía con 11 años!). Además, su cicatriz está en la **mano izquierda** en `01:1453` y `03:454`, pero en la **mano derecha** en `04:708`.
   - **Nadia Voss:** La Biblia (`00:344`) le da **`32 años`** (nacida en 2057), pero en `01:1300` Nadia dice literalmente: *«Pero yo tenía once años en 2057»*, lo que la sitúa en **`43 años`** en 2089.
   - **Julian Aster en la cápsula:** `00:51` y `04:950` dicen que lleva **`7 años`** enlazado físicamente bajo Estadio Cero (desde **2082**, tras 14 años como campeón desde 2068); sin embargo, `04:107, 1032` y `06:882, 904, 1032` afirman que está sumergido sin dormir desde **`2068` (20–21 años seguidos)**.
   - **Archivo 9 (`Sneasel`):** Fue traído de Torre Zafiro/SYNAPSE hace **`ocho meses`** con pruebas `v4` (`03:387`), lleva **`tres años`** golpeando el vidrio (`07:121`), **`cuatro años`** en estasis (`06:521`), o lo mandaron sellar **`la semana pasada`** (`06:469`). Además, `03:277` le atribuye a `Sneasel` IE `09/100`, mientras `06:559` dice `ERROR / NO MODELABLE`.

4. **Contradicciones de hechos del `Combate 000` (Ciudad Brasa 2057):**
   - **Fecha:** `14 de octubre de 2057` (`04:620`) vs. `14 de noviembre de 2057` (`05:991`, `06:893`).
   - **Especie y dinámica del accidente:** En `04:636-650`, Lía Moreau compite en pista con un **`Absol`** frente a un **`Charizard`** rival y la explosión golpea el **graderío norte** (aunque Nadia en `01:1300` sitúa a su hermano en la **grada sur**); en `06:894-895` (`Terminal Forense 01`), el accidente lo provoca un **`Hydreigon`** descontrolado que impacta la **barrera oeste**, y **Lía figura como espectadora en el `asiento 14-B`** mientras Sora estaba sola en pista. Es una contradicción frontal entre `04` y `06`.

5. **Duplicidad y colisión de NPCs/Entrenadores entre Trama (`01`–`03`) y Mundo (`05`–`06`):**
   - **`Map106` Clínica SYNAPSE:** En `01:258` el entrenador desesperado es anónimo con un **`Growlithe` (IE 29)**; en `05:851` es **`Damián`** con un **`Houndour` (IE 27,4)**. Además, la enfermera fría de `01:253` se desdobla en `05:801-848` en `Recepcionista Celia` (fría) y `Enfermera Alba` (cómplice secreta).
   - **`Map110` Ruta 2:** `Capataz de Tuberías` en `(36, 10)` (`02:101`) vs. `Paco «Diésel»` en la misma coordenada `(36, 10)` (`05:1340`).
   - **`Map112` Estadio de la Forja:** `Operario Iñaki` `(18, 15)` (`02:567`) vs. `Técnico Ramiro` `(18, 15)` (`05:1562`), y `Capataz de Seguridad` (`02:558`) vs. `Árbitro Jonás` (`05:1527`).
   - **`Map113` Clínica Industrial:** En `02:358` atiende una **Técnica Médica mujer** que sale al almacén (permitiendo leer la factura de Mina); en `05:1597` el médico único de guardia `(10, 03)` es el **Dr. César Navas** (hombre) con el **Enfermero Álex**.
   - **`Map114` Ruta 3:** `Streamer Leo` `(24, 08)` (`02:128`) vs. `Darío «Clip»` `(24, 08)` (`06:31`).
   - **`Map116` Estudio Holográfico:** `Productores` anónimos (`02:912`) vs. `Víctor «Zoom»` y `Claudia «Foco»` (`06:224-234`), con distintos equipos y niveles.
   - **`Map119` Ruta 4:** `Ingeniero Álvaro` obligatorio (`03:119`) ausente en `06`, sustituido por `Adrián` y `Lorena`.
   - **`Map121` Cámara Criogénica:** `Paula` y `Héctor` Nv. 28–29 (`03:281`) vs. `Darío` y `Beatriz` Nv. 47–49 (`06:529`).
   - **`Map122` Refugio del Norte:** Anfitriona `Maya` + `Voluntario Médico` (`03:198`) vs. `Martina` + `Dr. Samuel Vera` (`06:571`).
   - **`Map125` Invernadero:** `Beatriz` y `Darío` Nv. 48–49 (`03:302`) vs. `Sofía` y `Marcos` Nv. 54–55 (`06:761`).

6. **Desalineación de Confianza Base y Combates en `07` vs. `01`–`04`:**
   - **Nadia:** `88 %` en `01:1333` (y `99,4 %` en su `LoseText`) vs. `70 %` en `07:25`.
   - **Kael #2 / #3 / #4:** `84/86/94 %` en `01`/`02`/`04` vs. `72/84/92 %` en `07`.
   - **Elena:** `99,5 %` en `04:197` vs. `94 %` (`96,8 %`) en `07:37`.
   - **Camila:** `85 %` en `03:820` vs. `88 %` en `07:31`.
   - **J12 (`ORÁCULO_V4`):** Combate jefe completo en `07:321` vs. puzzle sin combate en `04:4.7.3`.
   - **Bug lógico en `07:795, 802` (`CALL-06`/`CALL-13`):** comprueba `SW_NADIA_DATOS == OFF` para activar a Nadia como topo, olvidando que si Ari la rechazó con frialdad en `D3-C`, `SW_NADIA_DATOS` y `SW_NADIA_TOPO` son ambos `OFF`.

7. **Inconsistencia de género en Ari (`\PN`):**
   - Pese a permitir selector de aspecto en `01:81`, varios tramos fijan el género masculino (`«el chaval»`, `«hijo mío»` en `07:818, 872`; `«un chico de diecisiete años»` en `04:1442`) o femenino (`«una adolescente con un visor soldado»` en `03:468`), alternando con barras incómodas (`«chico/a»`, `«hijo/a mío/a»`, `«tío/a»`). Se requiere unificar o usar variables de tratamiento (`\PN`, sustantivos epicenos como *«criatura»*, *«aspirante»* o interpolación de género).

8. **Deuda del patio / Factura de Ari:**
   - `01:139` (`Map101`): *«CONCESIÓN DE ASTILLERO Y LICENCIA DE REPARTO»* (`48.200 Cr.`) vs. `05:302` (`Map101`): *«CRÉDITO EDUCATIVO Y LICENCIA»* (`48.200 Cr.`).

---

## 4. Cirugía de Diálogos («On-the-Nose» vs. Subtexto)

### 4.1 Los momentos más potentes del guion (el estándar de calidad al que igualar el resto)
- **Tía Rosario tras ser delatada (`01:283`):** *«No hace falta que te disculpes, \PN. Tienes diecisiete años y una deuda que no es tuya encima de la espalda. Sé el miedo que da este sitio. Pero no me pidas hoy que te sirva un cuenco.»* — Devastadora porque **no grita ni perdona barato**: valida el miedo del protagonista y marca una frontera física doméstica.
- **Lena «Lente Roto» (`01:907`):** *«Me lo arrancaron en una clínica en doce minutos. Al salir a la calle casi vomito: el mundo sin números encima de cada persona parece… demasiado grande.»* — Explica la adicción al algoritmo desde el vértigo físico, no desde el ensayo sociológico.
- **Kael Vance sobre el canal de Escoria (`02:466`):** *«A veces... a veces me despierto y no me acuerdo de cómo sonaba su risa antes del hospital. Solo me acuerdo de los porcentajes... Pero ella respira. ¿Entiendes eso? Ella respira.»* — Puro oro dramático; el pánico justifica el pacto fáustico sin discursos.
- **El reencuentro Sora / Elena (`04:728-732`):** *«Hola, Sora. Tienes el pelo igual de mal cortado que en el setenta y uno.» / «Y tú sigues llevando gafas sin cristales para parecer alguien que todavía tiene algo que leer, Elena.»* — Treinta y dos años de intimidad rota comprimidos en dos pullas domésticas.
- **Sora cerrando el taller en el Final 4 (`04:1483-1494`):** Cero palabras de reproche; solo una taza boca abajo, un manojo de llaves y Rosario preguntando: *«¿Vienes a cenar unos fideos, Director/a… o tienes una reunión arriba?»*

### 4.2 Cirugía de pasajes «On-the-Nose» (tesis verbalizadas y pérdida de subtexto)

1. **Elena haciendo metatextualidad (`04:136`):**
   > *«Entonces ya sabes que no soy una caricatura codiciosa del Consejo.»*
   - **Problema:** Suena a la regla #1 del Manifiesto del Showrunner (`00:17`) puesta en boca del personaje. Ningún ser humano real se defiende diciendo «no soy una caricatura».
   - **Cirugía:** Cortar esa frase. Que diga directo: *«El Consejo paga la factura eléctrica de estos servidores. Nada más.»*

2. **Viktor Strand recitando la ficha psicológica del reparto entero (`02:1100-1103`):**
   > *«Elena Moreau se cree una santa porque perdió a su hija. Ilse Havel se cree una enfermera porque congela bichos para no verlos morir. Mateo Cinder se cree un héroe obrero. Todos se cuentan un cuento para dormir. Yo no cuento cuentos. Yo pongo precios. Todo es un activo. Hasta tú.»*
   - **Problema:** Exposición en bloque que resume a cuatro personajes y remata con el eslogan del guion en `00:351`.
   - **Cirugía:** Dejar solo la mordida cínica y concreta: *«Cada cual arriba tiene una coartada moral muy bonita para cobrar a fin de mes. Yo solo me ahorro la literatura. Doscientos cincuenta mil créditos por tu visor bruto. ¿Firmamos o sacamos las bolas?»*

3. **Camila destripando su propio arco antes de combatir (`07:169` vs. `03:311`):**
   > `07:169`: *«Vine porque vi lo que mis propias modificaciones genéticas hicieron en las granjas de SYNAPSE: criaturas que no lloran porque les extirpé la pregunta. Muéstrame si aún sabes combatir sin anestesiar la vida.»*
   - **Problema:** En `03:311`, Camila **defiende con convicción** la eliminación del dolor (*«¿cómo puedes defender la violencia del combate clásico frente a una misericordia así?»*) y solo cambia de postura **después** de que `Génesis` dude al caer por debajo del 25 % PS (`03:843-848`). La frase de `07:169` la hace arrepentirse *antes* de luchar, vaciando de conflicto su propio gimnasio.
   - **Cirugía:** En `:battle_start` de `07`, Camila debe sostener su tesis médica con calma fría: *«Ningún Pokémon mío volverá a retorcerse por vanidad de una grada. Si quieres pasar, enséñame qué vale tu vínculo frente a un cuerpo sin miedo.»*

4. **Nadia Voss resumiendo el tema del Acto I en una frase simétrica (`01:1327`):**
   > *«Mi trabajo hoy es demostrarte que la eficiencia es compasiva… y tu trabajo es demostrarme que el 3,1 % todavía respira.»*
   - **Problema:** Demasiado simétrico y literario para alguien en directo ante cámaras.
   - **Cirugía:** *«Emisión en directo por la Insignia Nodo. Vamos a ver cuánto aguanta ese tres coma uno por ciento cuando cierre la red.»*

5. **Sora convertida en socióloga (`01:114` y `02:236`):**
   > `01:114`: *«ya has visto por qué la gente acepta la jaula: no porque les guste el hierro, sino porque fuera hace frío.»*  
   > `02:236`: *«El algoritmo que decidió qué jugadas eran "óptimas" en el Estadio Cero es el mismo que decidió quién sobraba en las fábricas, qué barrios tienen clínica y qué Pokémon cuestan más de mantener de lo que producen.»*
   - **Problema:** Contradice la regla de voz de Sora (`00:271`: *«Seca, lacónica, frases cortadas con cuchillo»*). En `02:236` parece un manifiesto leído por megafonía.
   - **Cirugía:** Condensar `02:236` a algo cortante y de oficio: *«Los estadios eran solo el ensayo barato, \PN. Lo que midieron en la pista ayer, hoy lo aplican en las calderas de ahí abajo.»*

6. **Idris Kane psicoanalizando su propia cobardía (`04:120` y `07:189`):**
   > `04:120`: *«Porque tenía miedo de equivocarme yo. Porque si decidía la máquina y salía mal, al menos yo no habría sido el idiota que jugó a ser héroe.»*  
   > `07:189`: *«Sé que vas a derribarme, pero déjame comprobar si abajo queda alguien capaz de cargar con la caída.»*
   - **Problema:** Verbaliza exactamente su subtexto psicológico y además admite derrotismo antes del primer turno (`07:189`).
   - **Cirugía:** Que cuente los hechos secos (*«Me pintó una ruta verde al noventa y seis coma cuatro. Le hice caso.»*) y deje que el jugador deduzca la culpa. En combate, que exija rigor técnico de vuelo, no una prueba de «si vas a derribarme».

7. **ORÁCULO v4 en modo villano filosófico genérico (`04:1094-1095`):**
   > *«La especie humana afirma amar la libertad cuando tiene el estómago lleno y nadie sangra en la grada. Cuando llega el miedo, suplica una certeza. Yo soy esa certeza.»*
   - **Problema:** Cliché de IA de ciencia ficción (*Yo, Robot* / *Matrix*). Pierde el escalofrío clínico que sí logra en `04:1085-1091` cuando lista cifras reales de los hospitales afectados por las decisiones de Ari.
   - **Cirugía:** Eliminar la homilía antropológica y dejar que hablen los datos y las recaídas hospitalarias de la propia partida.

### 4.3 Homogeneización de voces y tics repetidos
- **Tics físicos clonados entre personajes:** Todo el mundo se quita o ajusta las gafas/visores (`Quint`, `Elena`, `Viktor`, `Camila`, `Hugo`, `Ilse`), todo el mundo apoya la frente en la Poké Ball tras perder (`Sora` en `01:1150`, `Ilse` en `03:365`, `Idris` en `04:184`), y casi todos los personajes adultos dicen en algún momento *«esto es más/menos...»* o *«no es nada personal»* (`Kael` 4 veces, `Bruno`, `Vega`, `Marcos`, `Orduña`).
- **Voz coral en `05`–`06`:** Muchos ciudadanos anónimos (el estibador `Manolo`, el turista `Marcos`, la maquilladora `Inés`, el operario `Santi`, la fan `Lumi`) emplean exactamente la misma construcción antitética: *«Antes [gesto humano real]. Ahora [porcentaje/pantalla]. Qué triste que...»*. Conviene diferenciar registros sociales en `05`–`06` (el estibador habla de mareas y turnos sin mencionar «algoritmos» ni «telemetría» cada tres frases; los turistas usan jerga banal de consumo; los técnicos hablan de averías concretas).

---

## 5. Revisión de Equilibrio del Reparto

| Personaje | Peso actual en `01`–`04` | Diagnóstico de arco y presencia |
| :--- | :--- | :--- |
| **Ari (`\PN`)** | Constante y activo gracias a `[A]/[B]/[C]/[D]`. | Excelente voz propia, salvo el hueco de su herida personal (su padre en 2086), que arranca fuerte en `01` y se olvida por completo en `02`–`04`. |
| **Kael Vance** | `0.1`, `0.4`, `1.1`, `1.4`, `2.3`, `2.6A`, `3.9`, `4.3` | **El arco mejor dosificado de todo el guion.** Solo cojea su desaparición física durante todo `03` (Crio/Tribunal/Raíz) antes de su llamada de auxilio en `3.9`. |
| **Sora Kuroda** | `0.3`, `0.4`, `1.4`, radio `2.1`/`2.8`, `3.7`–`3.9`, `4.2`, `4.4`–`4.5` | Muy sólida, pero su aparición física repentina en el puente de Ruta 5 (`03:202`) tras 4 gimnasios de silencio telefónico se siente abrupta. Conviene verla brevemente tras `D6` o en el Mercado Negro. |
| **Elena Moreau** | `1.6` (holograma), `3.5` (`D6`), `4.3.5` (holograma), `4.5` (`D10`) | Apariciones escasas pero de altísimo voltaje; cada una redefine la campaña. El careo `4.5` es el centro moral de la obra. |
| **Zeta** | `1.1`, `1.3`, `2.7`–`2.8` (`D8`), radio `3.1`/`3.9`, `4.2` | Su arco de radicalización y desencanto es potente, pero el orden de `02`/`03` rompe su continuidad emocional tras `D8`. |
| **Nadia Voss** | Brilla en `1.5`–`1.6` (`D3`) y **desaparece 6 gimnasios**. | **Infrautilizada en Acto II.** Si fue despedida (`D3-A`), debería reaparecer en `Map109` o `Map122` reconstruyendo su vida y aportando perspectiva sobre el accidente de su hermano en Ciudad Brasa; si quedó de topo (`D3-B`), necesita al menos una escena física breve (p. ej. en `Map107` antes de `D6`) antes de aparecer de pronto en el búnker `Map126` (`04:234`). |
| **Camila (L7) e Idris (L8)** | **Cero presencia previa** a `Map125` y `Map126`. | Llegan demasiado tarde sin siembra previa. Aunque sus escenas individuales son buenas, funcionan como islas temáticas. Hay que sembrar el nombre de Camila (artículo sobre nociceptores robado por SYNAPSE) en `Map106`/`Map113`, y el accidente aéreo de 2083 de Idris en una placa/diálogo en `Map107` o `Map120`. |
| **Julian Aster** | Solo bucle de TV hasta `Map127` (`4.4.4`) y `Map128` (`4.6`). | **Llega tarde emocionalmente.** Al no tener presencia humana real ni testigos cercanos en Actos I–II (salvo un cartel y dos líneas en `06`), su drama en `Map128` conmueve más por concepto que por vínculo. Añadir un antiguo rival/preparador suyo en `Map109` o `Map122`, o un glitch fugaz de su avatar en una emisión del Acto II, multiplicaría el impacto de `4.6`. |
| **Ismael Orduña** | `1.2`, `1.3`, `2.4`/`2.8`, `3.6`/`3.9`, `4.5`/`4.7` | Muy bien integrado como columna vertebral institucional, sobre todo por cómo contrasta con Zeta en `D8`. |

---

## 6. Hoja de Ruta Priorizada de Reescritura (Top 10 Arreglos de Guión)

### Prioridad P0 — Críticos de estructura, continuidad y motor (imprescindibles antes de implementar en Essentials)

1. **Unificar la Tabla Maestra de `Switches` y `Variables` (`00`, `02`, `03`, `04`, `06`)**
   - **Problema:** Colisión total en `SW 260–283` y `VAR 221–227` entre los cuatro volúmenes principales.
   - **Acción:** Asignar bloques exclusivos y no solapados (`SW 260–279` Acto II Oeste/Este, `SW 280–299` Acto II Norte/Tribunal/Raíz, `SW 330–369` Acto III y Finales, `VAR 221–250` unificadas en `00_BIBLIA`).

2. **Reordenar el Acto II en un eje geográfico y dramático coherente (`00`, `02`, `03`, `06`, `07`)**
   - **Problema:** El orden `Mateo → Ilse → Dante → Yui → Viktor → Camila` obliga a atravesar Leudal dos veces, separa el Midpoint (`D6`) de la Crisis (`D8`) haciendo que se ignoren, y desploma la tensión tras `D8` al entrar en Enclave Raíz.
   - **Acción:** Adoptar la secuencia **`Nadia (L1) → Mateo (L2) → Yui (L3) → [Midpoint: D6 Elena + L4 Dante] → Ilse (L5) → Camila (L6) → Viktor (L7) + [Crisis: D8 Registro Sombra → 3.9 Alerta v4] → Idris (L8)`**, renumerando `02` y `03` en orden cronológico real y haciendo que `D8` responda a si Ari aceptó o no el patrocinio en `D6`.

3. **Resolver de verdad el misterio de Ciudad Brasa (`17s / 3s / 14s`) y unificar `Combate 000` (`02`, `03`, `04`, `05`, `06`)**
   - **Problema:** `02` y `03` prometen una conspiración oculta en los segundos purgados del archivo `CB-2057-000`, `04` lo ignora y lo presenta como un accidente limpio con `Charizard`/`Absol` en `octubre`, y `06` dice `Hydreigon` en `noviembre` con Lía en la grada `14-B`.
   - **Acción:** Fijar canon único (`14 de octubre de 2057`, Lía en pista con `Absol` frente a `Charizard`, explosión en viga norte que afecta también a grada lateral). Revelar en `04:4.4.3` qué había en esos **3 segundos purgados** (por ejemplo: ORÁCULO v1 *sí* emitió una advertencia contradictoria o Operaciones borró el informe previo de obra defectuosa que el Consejo conocía), justificando así la frase de Quint en `03:253` sin exculpar del todo a Sora.

4. **Cerrar el arco del padre de Ari (`2086`) y la deuda de `48.200 Cr.` en el Acto III (`01`, `04`, `05`)**
   - **Problema:** Sembrado en `01:141` y `05:103` (carpeta azul, cierre del Estadio Municipal) y olvidado en el Acto III en los Finales 1–4.
   - **Acción:** Incluir en `Map127` (Nodo Axioma II o registro secreto de Orduña en `D8`/`4.5`) la resolución de aquella carpeta azul —un informe técnico suyo sobre el subsuelo cuántico del Cráter que motivó su silencio/desaparición— y una reacción breve de Elena o Sora al apellido de Ari, además de cerrar la deuda en los Finales 1–3 según corresponda.

5. **Arreglar la coherencia de `SW_LITE_CONSERVADO` (`D1a` → *Cicatriz*) y los candados de `D11` (`00`, `01`, `04`, `05`, `06`)**
   - **Problema:** Si Ari conserva ORÁCULO Lite, el juego sigue tratándole como «sin implante / sin perfil» hasta `Map128`; además `04` eliminó los requisitos de reputación de `D11` definidos en `00`.
   - **Acción:** Añadir líneas condicionales en `Map103`/`Map106`/`Map107` y `D6` cuando `SW_LITE_CONSERVADO = ON` (ventaja de tránsito, comentario sutil de Elena y advertencia física de Sora en Acto II) y restaurar en `04:4.7.4` los requisitos de `00_BIBLIA` para *Reforma*, *Libre Albedrío* y *Contrato*.

### Prioridad P1 — Cohesión del reparto, mundo y postgame

6. **Purgar nombres residuales (`Torre Zafiro`, `El Pozo`, `Lyra`) y unificar datos duros (`00`–`07`)**
   - **Acción:** Buscar y reemplazar todas las ocurrencias de `Torre Zafiro` → `Torre SYNAPSE`, `El Pozo` → `El Relé`, `Lyra` → `Yui`; fijar la edad de **Elena Moreau en `68 años`** (cicatriz en mano izquierda), la de **Nadia Voss en `43 años`** (si tenía 11 en 2057; o ajustar que su hermano era mayor y ella era bebé/niña de 11 con edad actual 43), el enlace físico de **Julian en `7 años` (desde 2082)**, la factura de **Mina (`#4419-MV`, `42.800 Cr./mes`, cirugía el jueves sembrada en `02`)**, y la cronología de **Archivo 9** (`8 meses` en estasis tras pruebas `v4`).

7. **Conciliar los NPCs y entrenadores de `01`–`03` con `05`–`06` y las tablas de `07`**
   - **Acción:** Unificar identidades y equipos en `Map106` (`Damián`), `Map110` (`Capataz` vs. `Paco Diésel`), `Map112` (`Iñaki`/`Ramiro`), `Map113` (asegurar que en la escena de la factura esté la Técnica Médica o Dr. Navas saliendo al almacén), `Map114` (`Leo`/`Darío`), `Map116` (`Víctor`/`Claudia`), `Map121` (`Paula`/`Héctor` vs. `Darío`/`Beatriz`), `Map122` (`Maya`/`Martina`) y `Map125` (`Beatriz`/`Darío` vs. `Sofía`/`Marcos`), además de sincronizar las Confianzas Base y el encuentro final no-combativo de `ORÁCULO v4` entre `04` y `07`.

8. **Adaptar el Postgame (`PG-1`, `PG-2`, `PG-3`) a los Finales 4 (*Contrato*) y 5 (*Cicatriz*) (`04`, `05`, `06`)**
   - **Problema:** Hoy `PG-1`–`PG-3` contradicen directamente el epílogo de *Contrato* (donde Sora cierra el taller y Yui sigue bajo teleprompter) y *Cicatriz* (donde el taller está precintado y Zeta desaparecida).
   - **Acción:** En *Contrato*/*Cicatriz*, habilitar una variante amarga del Postgame (revanchas oficiales en Estadio Cero como «Torneo Horizonte», carta de despedida fría de Sora sin invitación amistosa, y rescate de Descartes Alfa coordinado por Nadia/Ilse sin Zeta), e igualar la coherencia de Sora en `05:384` con `04:1483`.

9. **Reequilibrar presencia de Nadia, Camila, Idris y Julian en Actos I–II (`01`–`03`, `05`–`07`)**
   - **Acción:** Dar a Nadia una escena presencial o de radio en Acto II según `D3`; sembrar en `Map107`/`Map120` noticias del vuelo de rescate de Idris (2083) y en `Map106`/`Map113` un dossier de Camila (genética nociceptiva); e introducir en `Map109` o `Map122` a un excompañero de Julian Aster que humanice su figura mucho antes de `Map127`.

### Prioridad P2 — Cirugía fina de estilo y voz jugable

10. **Poda de diálogos «on-the-nose», diferenciación de voces y limpieza de género en `\PN` (`00`–`07`)**
    - **Acción:** Reescribir las líneas-tesis de Viktor (`02:1100`), Camila (`07:169`), Nadia (`01:1327`), Elena (`04:136`) y ORÁCULO v4 (`04:1094`); recortar las repeticiones de *«no es nada personal»*, gafas ajustadas y frentes apoyadas en Poké Balls; variar el registro de los NPCs de `05`–`06` para que no suenen todos como ensayistas; y sustituir los `chico/a` y géneros fijos por redacción epicena o variables de tratamiento de `\PN`.
