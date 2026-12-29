# 06 — GUION DE MUNDO, NPCS Y MISIONES SECUNDARIAS (SECTORES ESTE, NORTE, SUROESTE Y CRÁTER)

> **Proyecto:** *Pokémon: Protocolo Cero* (Paldea 2089 · La Base de Sky / Pokémon Essentials v21.1)  
> **Alcance exclusivo:** Parte 1 — Todos los NPCs, entrenadores opcionales, clínicas, tiendas, pantallas, terminales y carteles de **`Map114` a `Map128`** · Parte 2 — **8 Misiones Secundarias Adultas Completas (`SQ-01` a `SQ-08`)**  
> **Tono:** Adulto (+16), español de España vivo, melancólico, irónico y seco. Cero tono infantil.  
> **Documentos hermanos:** [`PALDEA_2089_MASTER_ATLAS.md`](../world/PALDEA_2089_MASTER_ATLAS.md) · [`CHARACTERS_AND_FACTIONS.md`](../design/CHARACTERS_AND_FACTIONS.md) · [`WORLD_LORE.md`](../design/WORLD_LORE.md) · [`ACT1_SIDEQUESTS.md`](../design/ACT1_SIDEQUESTS.md)

---

## Convenciones de Implementación en Essentials v21.1

- **`\PN` / Ari:** Nombre del jugador elegido al inicio (por defecto **Ari**).
- **Cuadros de texto:** Cada línea entre comillas representa un cuadro de diálogo breve (`≤ 3` líneas en pantalla móvil/PC).
- **Colores de sistema:** `\c[1]` Cian (ORÁCULO / SYNAPSE), `\c[2]` Rojo (Alerta / Error / Descarte), `\c[6]` Ámbar (Analógico / Subsuelo / Enclave), `\c[0]` Blanco estándar.
- **Respuestas de Ari `[A] / [B]`:** Opciones interactivas que modifican `VAR_TONO_S/H/R` (`214–216`) o reputaciones (`REP_SUBSUELO` `209`, `REP_SYNAPSE` `210`, `REP_COMISION` `211`, `REP_RUIDO` `212`) sin bloquear la progresión.
- **Evolución por estado del mundo:** Todo NPC relevante incluye variantes para `[Acto II]`, `[Acto III]` y `[Postgame]` (reflejando los 5 finales: *Apagón*, *Reforma*, *Libre Albedrío*, *Contrato* y *Cicatriz*).
- **Entrenadores opcionales:** Incluyen diálogo **Pre-combate**, **Reacción al DESFASE** (si usan visor ORÁCULO), **Línea de Derrota (`LoseText`)** y **Post-combate**.

---

# PARTE 1 — DIÁLOGOS DE NPCS, ENTRENADORES, TIENDAS, CLÍNICAS Y ENTORNO (`Map114`–`Map128`)

---

## 1. `Map114` — Ruta 3: Viaducto del Levante

> **Bioma:** `:canal_neon` · **Conexiones:** Oeste `Map105` Neo-Mesagosa · Este `Map115` Leudal Neón · **Nivel salvaje:** Nv. 34–40

### 1.1 Entrenadores de Ruta

#### Streamer en Ruta 1 — **Darío «Clip»** *(Mirador de Retransmisión `(24, 08)` · Entrenador ORÁCULO opcional · Equipo: `Kilowattrel` Nv. 36, `Boltund` Nv. 37)*
- **Pre-combate:**
  > **Darío:** "Espera, no te muevas. Quédate ahí con la barandilla magenta detrás, que el contraste te favorece."
  > **Darío:** "¿Tú eres \PN, el que dejó en ridículo las calderas de Mateo en directo? Llevo veinte mil espectadores pidiendo carne fresca."
  > **Ari:**
  > - **[A — Seco]:** "Apaga el aro de luz si quieres combatir en serio."
  >   > **Darío:** "Uf, qué borde. Eso vende todavía más. ¡Dentro cámara!"
  > - **[B — Ruido]:** "Diles a tus veinte mil espectadores que hoy pierdes sin guion."
  >   > **Darío:** "Chulería analógica en prime time. Vamos a ver cuánto aguantas sin visor."
- **Al sufrir DESFASE en combate:**
  > **Darío:** "¿Qué coño...? ¡El chat se ha congelado! ¡Mi visor acaba de escupir ruido blanco!"
- **Línea de Derrota (`LoseText`):**
  > **Darío:** "Corte, corte... Nada, que no se corta. El directo sigue abierto y me acabas de barrer."
- **Post-combate:**
  - `[Acto II]`: *"La verdad es que los subs acaban de subir un cuarenta por ciento solo por verte improvisar. Qué triste que mi mejor contenido sea perder contigo."*
  - `[Acto III]`: *"Me han cortado la monetización por no llevar el parche v4 de audiencia. He desmontado el trípode. No voy a cobrar por mentir a cámara."*
  - `[Postgame]`: *"Ahora grabo combates sin marcador de cuota en la esquina. Tengo la mitad de público, pero por fin leo los comentarios sin querer tirarme por el viaducto."*

#### Streamer en Ruta 2 — **Nerea «Ping»** *(Calzada Este `(34, 15)` · Entrenadora ORÁCULO opcional · Equipo: `Rotom` Nv. 37, `Morpeko` Nv. 38, `Heliolisk` Nv. 39)*
- **Pre-combate:**
  > **Nerea:** "Tres segundos de retraso en la señal del viaducto y ya me están bajando los donativos. Necesito un combate con picos de tensión ahora mismo."
  > **Nerea:** "No te ofendas, ¿eh? No eres un rival, eres retención de audiencia."
- **Al sufrir DESFASE en combate:**
  > **Nerea:** "¡El filtro de telemetría ha petado! ¡Por primera vez en meses no sé qué vas a tirar!"
- **Línea de Derrota (`LoseText`):**
  > **Nerea:** "Cero por ciento de lectura en el último turno... Vale, te compro el clip."
- **Post-combate:**
  - `[Acto II]`: *"En Leudal nadie pregunta si tu Pokémon está cansado; solo preguntan cuántos turnos dura el intercambio. Si pasas por el Estudio de Yui, no mires demasiado a los focos."*
  - `[Acto III]`: *"He apagado el visor en mitad de una retransmisión y me ha dado un ataque de pánico. Llevaba cuatro años sin saber si algo me gustaba sin ver la barra de aprobación."*

#### Analista SYNAPSE **Vega** *(Calzada Central `(16, 14)` · `ANALISTA_SYNAPSE,Vega` · Equipo: `Metang` Nv. 29/37, `Heliolisk` Nv. 30/38 — alineado con PBS)*
- **Pre-combate:**
  > **Vega:** "Identificador no registrado en la red del Levante. Mi tableta calcula un sesenta y ocho por ciento de probabilidad de que huyas de Leudal."
  > **Vega:** "No es personal. Necesito calibrar los sensores del viaducto contra un patrón anómalo."
- **Al sufrir DESFASE en combate:**
  > **Vega:** "¡Anomalía térmica en la lente! ¿Cómo has forzado esa secuencia sin cambiar de tipo?"
- **Línea de Derrota (`LoseText`):**
  > **Vega:** "Mi conjunto de entrenamiento no incluía variantes analógicas de este calibre."
- **Post-combate:**
  - `[Acto II]`: *"He enviado el registro sin firmar a Torre SYNAPSE. Si pongo tu nombre real, mañana te esperan seis drones en la entrada de Leudal."*
  - `[Acto III]`: *"Nos acaban de ordenar pasar a v4 en toda la división costera. He dejado la tableta en la guantera del coche y me voy a casa andando."*

#### Corredor Analógico Costero — **Álvaro «Salitre»** *(Islote Sur `(11, 22)` · Entrenador analógico opcional · Equipo: `Finizen` Nv. 35, `Pawmo` Nv. 36, `Pelipper` Nv. 37 · Entrega `Imán` o `Agua Mística`)*
- **Pre-combate:**
  > **Álvaro:** "Aquí abajo no llegan los focos de los streamers ni los drones de reparto. Solo el olor a gasoil y sal."
  > **Álvaro:** "Si de verdad vienes sin visor desde Mesagosa, demuéstramelo sin mirar ninguna pantallita."
- **Línea de Derrota (`LoseText`):**
  > **Álvaro:** "Limpio, seco y sin trampas. Así daba gusto perder antes de que inventaran las cuotas."
- **Post-combate:**
  > **Álvaro:** "Toma este **Imán** que saqué de un poste reventado en la autovía. Te hará falta en Leudal: allí hasta las palmeras tienen publicidad encima."
  > *(Entrega `1 × :MAGNET` la primera vez.)*
  - `[Acto III]`: *"El mar sube cada invierno un dedo más y SYNAPSE solo se preocupa de que los cables submarinos no cojan humedad."*

### 1.2 NPCs de Entorno y Mantenimiento

#### Técnico de Drones Publicitarios — **Gorka** *(Arcén Sur `(28, 17)` junto al Dron Publicitario)*
- **Diálogo inicial:**
  > **Gorka:** "*[aprieta un destornillador contra la carcasa del dron]* Tres veces esta semana me han apedreado el proyector. La gente ya no aguanta oír el jingle de Yui a las tres de la madrugada."
  > **Ari:**
  > - **[A — Humano]:** "¿Por qué sigues reparándolo si tú mismo pareces harto?"
  >   > **Gorka:** "Porque tengo una hipoteca en Valencia Norte y el alquiler de mi visor vence el día cinco. El odio no paga la luz, chaval."
  > - **[B — Seco]:** "Si vuela más bajo sobre la hierba salvaje, los Kilowattrel lo van a freír."
  >   > **Gorka:** "Eso ya me lo ahorro en el parte de averías: *daño por fauna no censada*."
- **Evolución:**
  - `[Acto III]`: *"Han cambiado el archivo de audio del dron. Ya no anuncia conciertos de Yui; ahora repite mensajes de seguridad sobre el Cráter Cero. Me da más miedo esto que la música."*
  - `[Postgame]`: *"Lo he reprogramado para que proyecte el parte de mareas y el estado del ferry. Por fin sirve para algo que no dé dolor de cabeza."*

#### Dron Publicitario SYNAPSE *(Patrulla `(28, 17)`)*
- **Al interactuar:**
  > **\c[1][DRON PROMOCIONAL LEUDAL-04]:\c[0]** *"¡Esta noche, Yui Amano en el Estudio Holográfico! Noventa y nueve coma seis por ciento de satisfacción garantizada. No pienses: siente la predicción."*
  > *(Cuando pasas cerca sin implante, la lente parpadea en ámbar y emite un chasquido: `\c[2]«Ciudadano no perfilado. Oferta de implante Lite disponible en Clínica Costera.»\c[0]`)*

#### Turista del Levante — **Lucía** *(Extremo Este `(40, 11)`)*
- `[Acto II]`: *"He venido desde Zaragoza solo para ver los canales de Leudal iluminados. Aunque con las lentillas AR puestas no sé qué parte del neón es agua real y qué parte es anuncio."*
- `[Acto III]`: *"Han cerrado las pasarelas turísticas del centro por 'recalibración ciudadana'. Qué vacaciones de mierda me ha vendido la agencia."*

### 1.3 Vallas de Apuestas y Carteles (`Map114`)

- **Valla Holográfica Oeste `(14, 12)` — Apuestas en Directo:**
  - `[Acto II]`: `\c[1][CUOTAS LEVANTE — EN DIRECTO]\c[0] "Yui Amano vs. Retador Analógico: 1,04 a 18,50. Apuesta mínima: 200 Cr. Cierre automático al detectarse primer DESFASE."`
  - `[Acto III]`: `\c[2][MERCADO SUSPENDIDO]\c[0] "Volatilidad anómala en el Circuito Oficial. Tus apuestas pendientes han sido retenidas por Seguridad Cívica."`
  - `[Postgame — Apagón / Libre Albedrío]`: *(Pantalla apagada con un grafiti reciente en pintura blanca: «SIN CUOTAS NO SABÉIS NI MIRAR UN COMBATE».)*
- **Cartel de Viaducto `(04, 14)`:**
  > `«RUTA 3 — VIADUCTO DEL LEVANTE. Oeste: Neo-Mesagosa · Este: Leudal Neón. Velocidad máxima de drones: 60 km/h. Prohibido arrojar visores al mar.»`

---

## 2. `Map115` — Leudal Neón

> **Bioma:** `:canal_neon` · **Conexiones:** Oeste `Map114` Ruta 3 · Norte `Map119` Ruta 4 *(tras Insignia 3)* · Sur `Map103` Terminal Portuaria (Ferry) · Interiores: `Map116`, `Map117`, `Map118`

### 2.1 Habitantes, Turistas y Trabajadores

#### Turistas Adictos a Visores AR — **Marcos y Paula** *(Puente Oeste `(12, 31)`)*
- **Marcos:**
  > "Oye, Paula, ¿en tu capa de filtro también sale una medusa rosa gigante sobre el Estudio, o es que tengo que reiniciar el parche?"
- **Paula:**
  > "A mí me sale un cupón del dos por uno en café sintético. No te quites las gafas, Marcos, que sin el filtro el agua del canal da bastante asco."
- **Ari:**
  > - **[A — Ruido]:** "Hay un Pokémon real ahogándose entre plásticos a dos metros de vuestro puente."
  >   > **Marcos:** *"¿Qué? Bah, será una textura mal cargada... Espera, ¿ese chapoteo suena fuera de los auriculares?"*
  > - **[B — Seco]:** "Disfrutad de la vista. Es la misma en todas las ciudades."
  >   > **Paula:** *"Qué antipático. Seguro que ni tiene cuenta premium."*
- **Evolución:**
  - `[Acto III]`: *(Marcos se frota los ojos sin visor)* *"Se ha caído la capa AR del distrito entero con los cortes de red. No recordaba que Leudal oliera tanto a gasoil y alcantarilla."*

#### Repartidor con Bicicleta Eléctrica Endeudado — **Rafa** *(Paseo Este `(46, 25)`)*
- **Diálogo:**
  - `[Acto II]`:
    > **Rafa:** "Cuarenta y ocho segundos de retraso en el último pedido y la app me ha quitado tres euros de la tarifa. Encima pago sesenta a la semana por alquilar esta batería."
    > **Rafa:** "Mi `Wattrel` me sigue volando al lado para ahorrarme un porcentaje de batería en las cuestas, y el algoritmo me penaliza por 'asistencia biológica no declarada'."
    > **Ari:**
    > - **[A — Humano]:** "Si quieres descansar cinco minutos, tengo agua y algo de comida en la mochila."
    >   > **Rafa:** "No puedo parar el reloj, tío. Pero gracias. En serio. Hacía semanas que nadie me miraba a la cara en lugar de mirar la bolsa térmica."
    > - **[B — Seco]:** "Al final trabajas para pagar la bici."
    >   > **Rafa:** "Exacto. Y cuando se rompa el motor, me tocará pedir otro microcrédito a SYNAPSE para seguir pedaleando."
  - `[Acto III]`: *"Hoy no he salido a repartir. Medio barrio está sin cobertura de pedidos. Por primera vez en dos años me he sentado en el muelle a comer un bocata sin que me vibre la muñeca."*

#### Fan Decepcionada de Yui Amano — **Lucía «Lumi»** *(Plaza frente al Estudio `(24, 19)`)*
- **Diálogo:**
  - `[Acto II — Antes de vencer a Yui]`:
    > **Lumi:** "Me dejé medio sueldo de verano en el pase VIP del Estudio. Yui dijo exactamente las mismas cuatro palabras que el martes pasado, con la misma inclinación de cabeza de treinta grados."
    > **Lumi:** "No quiero un holograma que no falla nunca. Quiero saber si la chica de ahí arriba sigue respirando cuando apagan los focos."
  - `[Acto II — Tras vencer a Yui en directo]`:
    > **Lumi:** "*[con la voz rota]* ¿Lo viste? Cuando se cortó el filtro... se puso a temblar. Dijo 'Estoy aquí' sin teleprompter. Todo el chat gritaba que era un fallo técnico, pero yo sé que no."
  - `[Postgame]`: *"Yui canceló la gira de estadios. Algunos fans la están quemando en redes, pero unas cuantas hemos montado un grupo pequeño para cuando vuelva a cantar sin guion."*

#### Especulador de Telemetría — **Germán Valls** *(Isla Central `(32, 33)`)*
- **Diálogo:**
  - `[Acto II]`:
    > **Germán:** "Mira esa curva: un `Magnemite` estándar con Eficiencia 78 da un retorno estable del cuatro por ciento en ligas regionales. Pero los Descartes con ruido blanco... esos son bonos basura que están subiendo como la espuma en el Mercado Gris."
    > **Germán:** "Tú eres el analógico de Remache, ¿no? Si algún día te cansas de hacer el romántico, me avisas antes de combatir y te compro la telemetría de tus derrotas."
  - `[Acto III]`: *"Todo en rojo. ¡Todo! Desde que el Estadio Cero empezó a perder señal, mis posiciones en contratos de rendimiento no valen ni el papel en que no están impresas."*

#### Gondolero de los Canales Neón — **Mateo «Barquero»** *(Muelle Sur `(25, 39)` junto a los canales)*
- **Diálogo:**
  > **Barquero:** "Antes llevaba turistas en barca de remos por las acequias viejas. Ahora me obligaron a poner motor silencioso y leds magenta bajo el casco porque 'la madera sola no sale bien en las fotos'."
  > **Ari:**
  > - **[A — Humano]:** "¿Se sigue pescando algo en estos canales?"
  >   > **Barquero:** "Carpa gris, cables cortados y algún `Finizen` despistado que se cuela desde la bocana cuando fallan las compuertas."
  > - **[B — Ruido]:** "Apaga los leds cuando pases bajo los puentes. El agua oscura es mucho mejor."
  >   > **Barquero:** "Eso hago cuando no hay drones encima, muchacho. Si no, uno se vuelve loco con tanto neón metido en los ojos."

#### Capitán del Embarcadero (Ferry Costero) — **Capitán Salgado** *(Muelle Sur `(27, 40)`)*
- **Antes del Pase Costero:**
  > **Salgado:** "Barco parado. Sin autorización portuaria de SYNAPSE o un Pase Costero sellado, las balizas del puerto te fríen el casco antes de doblar el espigón."
- **Con el Pase Costero:**
  > **Salgado:** "Ferry a **Cabo Remache (`Map103`)** listo con el radar en mínimo. ¿Zarpamos ahora mismo?" *(Opciones: `Sí, volver a Cabo Remache` / `Todavía no`)*

#### Agente SYNAPSE de Retransmisión *(Bulevar Norte `(28, 03)`)*
- **Antes de la Insignia Espejismo:**
  > **Agente:** "Paso norte hacia la **Sierra del Silicio** cerrado por orden de emisión. Solo entrenadores con la **Insignia Espejismo** de Leudal tienen prioridad de tránsito en alta montaña."
- **Tras la Insignia Espejismo:**
  > **Agente:** "Vaya... Fuiste tú quien rompió la emisión del Estudio. El paso al norte está abierto, pero arriba hace un frío que ni los servidores aguantan sin fallos."

### 2.2 Pantallas en Directo y Drones Cámara (`Map115`)

- **Pantalla Gigante Central `(28, 24)` — Emisión 24h:**
  - `[Acto II — Pre-Yui]`: `\c[1][CANAL LEUDAL LIVE]:\c[0] "Yui Amano sonríe en 4K. Índice de simpatía: 99,1 %. ¡Sincroniza tu visor para sentir su pulso en directo!"`
  - `[Acto II — Post-Yui]`: `\c[2][EMISIÓN DE RESPALDO]:\c[0] "Por motivos técnicos, el Estudio Holográfico reproduce la gala de otoño de 2087. Disculpen las molestias."`
  - `[Acto III]`: `\c[2][ALERTA CRÁTER CERO]:\c[0] "Protocolo ORÁCULO v4 en fase de despliegue total. Ciudadanos con implante v2/v3: acudan al punto de actualización más cercano."`
  - `[Postgame — Apagón]`: *(La pantalla gigante está completamente negra. Al pie, alguien ha colocado velas eléctricas y flores de plástico.)*
  - `[Postgame — Reforma]`: `\c[6][SEÑAL PÚBLICA AUDITADA]:\c[0] "Retransmisión abierta de Liga Regional. Sin cuotas de apuesta en pantalla. Comienza el combate en cinco minutos."`
- **Drones Cámara `(22, 26)` y `(34, 26)`:**
  > *"Bzzz... Enfoque automático fijado en sujeto sin implante. Nivel de interés viral: en aumento."*

---

## 3. `Map116` — Estudio Holográfico *(3er Gimnasio: Yui Amano)*

> **Bioma:** `:interior_cyber` · **Puzle:** 4 Consolas de Focos de Realidad · **Líder:** Yui Amano (Psíquico/Hada, Nv. 42–45, Insignia Espejismo)

### 3.1 Personal de Plató y Entrenadores del Gimnasio

#### Director de Plató / Productor Cínico — **Bruno Salcedo** *(Entrada Plató `(10, 19)`)*
- **Diálogo:**
  - `[Acto II — Pre-combate]`:
    > **Salcedo:** "Llegas tarde. Yui lleva desde las cinco de la mañana con el casco puesto para que el algoritmo le renderice el pelo sin humedad."
    > **Salcedo:** "Escucha bien la regla del plató: si quieres llegar hasta la tarima real, tienes que apagar los **cuatro Focos de Realidad** de las esquinas. Si atacas a un clon holográfico, el rating sube y te echan por aburrido."
    > **Ari:**
    > - **[A — Seco]:** "¿Y tú qué ganas con que todo esto sea mentira?"
    >   > **Salcedo:** "Un sueldo fijo de cinco cifras y no volver a editar bodas en Benidorm. No me des lecciones de ética a mi edad."
    > - **[B — Humano]:** "¿De verdad nunca has visto a Yui descansar fuera del foco?"
    >   > **Salcedo:** "Aquí nadie descansa. Si el modelo dice que sonreír dos segundos más retiene un cero coma tres por ciento de audiencia, se sonríe."
  - `[Post-Yui]`: *"La dirección me ha abierto expediente por 'incapacidad para contener a un retador no perfilado'. Me da igual. Por primera vez en seis años vi a la chica respirar hondo en mi plató."*

#### Maquilladora Holográfica — **Inés** *(Lateral Izquierdo `(04, 18)`)*
- **Diálogo:**
  - `[Acto II — Pre-Yui]`:
    > **Inés:** "No toques los pinceles de luz. Calibrarlos para tapar las ojeras reales de Yui me cuesta dos horas cada madrugada."
    > **Inés:** "La empresa dice que el público no quiere ver piel cansada. Pero a veces, cuando le quito el casco entre bloques, casi no me reconoce ni a mí."
  - `[Post-Yui]`: *"He guardado las capas de corrección facial en un cajón bajo llave. Si vuelve a salir a un escenario, que sea con su cara."*

#### Operador de Cámara / Streamer Productor 1 — **Víctor «Zoom»** *(Plató Oeste `(07, 15)` · Entrenador de Gimnasio · Equipo: `Gardevoir` Nv. 39, `Mr. Mime` Nv. 40)*
- **Pre-combate:**
  > **Víctor:** "Plano medio, contrapicado suave... ¡Quietos! Tú eres la anomalía que pidió Yui fuera de micro, ¿no? Pues primero pasa por mi cámara."
- **Al sufrir DESFASE en combate:**
  > **Víctor:** "¡Mierda, se me ha ido el enfoque automático! ¡No puedo leer el cambio!"
- **Línea de Derrota (`LoseText`):**
  > **Víctor:** "Plano quemado... Y esto está saliendo en la señal interna."
- **Post-combate:**
  > **Víctor:** "Pasa hacia el foco noroeste. Si rompes la emisión en el escenario principal, procura que quede bonito en cámara. Es lo único que sé pedir ya."

#### Operadora de Cámara / Streamer Productora 2 — **Claudia «Foco»** *(Plató Este `(17, 15)` · Entrenadora de Gimnasio · Equipo: `Klefki` Nv. 40, `Espeon` Nv. 41)*
- **Pre-combate:**
  > **Claudia:** "El contrato dice que cada aspirante debe durar al menos cuatro minutos en pantalla antes de llegar a Yui. No te me caigas en dos turnos."
- **Al sufrir DESFASE en combate:**
  > **Claudia:** "¡El telón de píxeles se está abriendo! ¡¿Qué clase de jugada acaba de hacer ese bicho?!"
- **Línea de Derrota (`LoseText`):**
  > **Claudia:** "Bueno... al menos el pico de audiencia de tu último turno nos salva el trimestre."
- **Post-combate:**
  > **Claudia:** "Cuando llegues arriba, no te cortes. Yui lleva semanas mandando señales de socorro disfrazadas de saludos a los fans y nadie en la mesa de realización quería verlo."

### 3.2 Clones Holográficos, Focos y Panel de Guiones ORÁCULO (`Map116`)

- **Clones Holográficos de Yui `(06, 08)` y `(18, 08)`:**
  > **Yui [Holograma]:** `\c[1]"¡Hola, Leudal! ¿Estáis listos para una victoria calculada al noventa y nueve por ciento? ¡Mandad corazones cian para activar la suerte!"\c[0]`
  > *(Un zumbido eléctrico revela que detrás de la sonrisa perfecta solo hay luz vacía y latencia cero.)*
- **Consolas de Focos de Realidad `(05, 16)`, `(19, 16)`, `(05, 10)`, `(19, 10)`:**
  > `[CONSOLA DE FOCO REAL]:` *"Filtro de ilusión óptica desactivado. Proyección señuelo apagada."*
- **Panel de Guiones Generados por ORÁCULO *(mesa de realización `(15, 19)`)*:**
  > `\c[1][ESCALETA OFICIAL — GALA LEUDAL #412 · GENERADA POR ORÁCULO v3.8]\c[0]`
  > `00:00 — Entrada con giro de 180°. Sonrisa tipo B (calidez controlada).`
  > `01:15 — Frase espontánea simulada: "Hoy siento una energía especial en el público." (Nota: repetir énfasis en 'especial' para retención).`
  > `03:40 — Victoria en 4 turnos. Pausa de 1,4 s mirando a cámara 2 antes de saludar.`
  > `04:10 — Desconexión emocional en camerino. Proyección de holograma de despedida.`
  > *(Al pie del documento hay una anotación manuscrita en tinta azul borrosa: «Si alguien lee esto fuera de realización, que no me aplauda. — Y.»)*

---

## 4. `Map117` — Cyber-Café & Salón Recreativo «Pixel & Pulso»

> **Bioma:** `:interior_cyber` · **Función:** Hub social, tienda de bebidas/MTs, cabinas de simulación, mercado gris, encuentro con Zeta y Viktor Strand

### 4.1 Personal del Local y Clientes

#### Dueño Insomne / Barista del Salón — **Santi** *(Barra `(06, 03)`)*
- **Diálogo inicial:**
  > **Santi:** "*[se limpia las manos con un trapo gris]* Llevo treinta y seis horas abierto seguido. Aquí nadie duerme: unos por las cuotas de Asia, otros porque en su piso no tienen calefacción y aquí al menos calientan los servidores."
  > **Santi:** "¿Qué quieres? ¿Bebida fría, café que sabe a cobre o fichas para el simulador?"
  > *(Opciones: `Comprar bebidas y MTs` / `Canjear fichas de Entropía` / `Hablar` / `Salir`)*
- **Catálogo (`pbPokemonMart`):** `Agua Fresca` (200 Cr.), `Refresco` (300 Cr.), `Limonada` (350 Cr.), `Café Sintético` (500 Cr. — restaura 60 PS y cura Sueño), `Hiperpoción` (1.200 Cr.), `MT Taunt` / `MT Substitute`.
- **Si Ari elige `Hablar`:**
  - `[Acto II]`: *"Antes tenía máquinas de pinball y recreativas de lucha de los noventa. Hoy todo el mundo quiere cabinas de simulación ORÁCULO. Dicen que duele menos perder contra una máquina que delante de otro tío."*
  - `[Acto III]`: *"La puerta trasera sigue abierta para la chica de Ruido Blanco y para ti. Yo no hago preguntas mientras no me traigáis drones a la barra."*
  - `[Postgame]`: *"He vuelto a enchufar dos máquinas viejas de arcade de dos jugadores. Se han juntado cuatro chavales a gritarse al lado de la pantalla. Hacía años que no oía ese ruido sano."*

#### Ludópatas de Cuotas Pokémon — **Paco «Cuota» y Javi** *(Mesa Norte `(09, 08)`)*
- **Paco:**
  > "Me faltaba un tres por ciento para cubrir el hándicap de turnos en la liga de Valencia. ¡Un tres por ciento! Y el `Voltorb` del rival hizo *Explosión* cuando el modelo daba cero coma cuatro."
- **Javi:**
  > "Tú cállate, Paco, que llevas tres cafés sintéticos fiados. Métete al simulador de al lado y recupera la pasta en microcuotas de diez créditos."
- **Ari:**
  > - **[A — Seco]:** "Si el modelo siempre acertara, nadie os pagaría las apuestas."
  >   > **Paco:** *"Bah, qué sabrás tú. El truco está en cazar el error antes que la casa."*
  > - **[B — Ruido]:** "Estáis apostando contra una máquina que escribe los guiones de los dos."
  >   > **Javi:** *"Ya... y aun así no puedo dejar de mirar la maldita tabla."*

#### Cliente Joven Enganchado al Simulador — **Hugo** *(Cabina Arcade `(14, 06)`)*
- **Diálogo:**
  - `[Acto II]`:
    > **Hugo:** "Llevo catorce victorias seguidas en la liga simulada de Nivel 40. Mi `Porygon` virtual no falla un rayo nunca. Aquí dentro soy décimo del ranking de Leudal."
    > **Ari:**
    > - **[A — Humano]:** "¿Tienes Pokémon reales en el cinturón o solo en la pantalla?"
    >   > **Hugo:** *"Tenía un Growlithe... Me lo marcaron con Eficiencia 28 el año pasado. No quise saber adónde se lo llevaron. Aquí por lo menos nadie me lo quita."*
    > - **[B — Seco]:** "Cuando apagues la pantalla seguirás teniendo la misma deuda."
    >   > **Hugo:** *"Por eso no la apago."*
  - `[Acto III]`: *"Se ha colgado el servidor del simulador. Mi ranking ha desaparecido en tres segundos. Qué idiota he sido..."*

#### Camarera Informante del Mercado Gris — **Marisol** *(Pasillo Barra `(08, 05)`)*
- **Diálogo:**
  - `[Acto II]`:
    > **Marisol:** "*[sirve un vaso mientras baja la voz]* No mires hacia la cabina de atrás. Si buscas a **Viktor Strand**, aparece por aquí cuando cierran la bolsa de datos de Mesagosa."
    > **Marisol:** "Y un consejo gratis: en Sierra del Silicio están tirando Descartes congelados que ya no caben en las cámaras de Pico Crio. Si llevas un `Visor Analógico`, rastrea la nieve al borde de los repetidores."
  - `[Acto III]`: *"Viktor ha recogido sus discos duros y ha desaparecido. Dice que cuando los imperios caen, el que mejor cobra es el que vende las cerraduras."*

### 4.2 Entrenadores de Viktor Strand, Hacker, Corredor y Yui Post-Gimnasio

#### Jugador Arcade / Entrenador de Viktor 1 — **Lázaro** *(Cabina `(13, 07)` · Equipo: `Skuntank` Nv. 43, `Toxicroak` Nv. 44)*
- **Pre-combate:**
  > **Lázaro:** "Viktor paga quinientos créditos limpios por probar equipos contra gente sin visor. Si me ganas, te llevas una ficha de simulación; si pierdo, Viktor saca mejores datos sobre tu ritmo. Ganamos todos."
- **Al sufrir DESFASE en combate:**
  > **Lázaro:** "¡Guau! ¡Ese pico de ruido ha saltado incluso en los monitores de Viktor!"
- **Línea de Derrota (`LoseText`):**
  > **Lázaro:** "Buen barrido. La gráfica de tu combate va a valer un pico esta noche."
- **Post-combate:**
  > **Lázaro:** "Ahí tienes el registro de la pelea. No me mires mal: en Leudal nadie vive de buenas intenciones."

#### Jugador Arcade / Entrenador de Viktor 2 — **Berta «Byte»** *(Cabina `(17, 07)` · Equipo: `Weezing` Nv. 43, `Drapion` Nv. 45)*
- **Pre-combate:**
  > **Berta:** "¿Un combate analógico en pleno salón recreativo? Venga, pero sin pausa táctica ni lloros por el veneno."
- **Línea de Derrota (`LoseText`):**
  > **Berta:** "Se acabó la partida. Y sin poder meter otra moneda para continuar."
- **Post-combate:**
  > **Berta:** "Si bajas a la mesa de atrás, ten ojo con el hacker de capucha. No es de Ruido Blanco; trabaja por libre y vende coordenadas sucias."

#### Hacker Informante — **Kike «Parche»** *(Mesa Trasera `(05, 12)`)*
- **Diálogo:**
  > **Kike:** "Por quinientos créditos te paso la última ruta de volcado de **Descartes** en Sierra del Silicio y las frecuencias muertas de Pico Crio. Sin nombre, sin recibo."
  - `[Acto III]`: *"Todo el mundo está descargando copias locales antes de que el Núcleo se cierre o reviente. Hasta los de SYNAPSE compran en mi mesa hoy."*

#### Corredor Analógico — **Serafín** *(Esquina Sureste `(18, 12)` — Intercambio Interno)*
- **Diálogo:**
  > **Serafín:** "Llevo meses entrenando a un **`Noibat` de Neo-Vértex (`form = 1`, Normal/Dragón)** que saqué de una subestación de Leudal. El pobre odia el neón y le da migraña tanta antena."
  > **Serafín:** "Si tienes un **`Pawmo`** o un Pokémon eléctrico acostumbrado al ruido urbano, ¿me lo cambias? Así los dos respiran mejor."

#### Yui Amano *(Post-Gimnasio, sin disfraz holográfico, en una mesa discreta `(15, 11)`)*
- **Diálogo libre (`[Acto II — Tras Insignia Espejismo]`):**
  > **Yui:** "*[lleva una sudadera gris enorme, el pelo recogido sin diadema lumínica y una taza de manzanilla fría]* No me reconozcas muy alto, por favor."
  > **Yui:** "Nunca había entrado en un sitio donde nadie me pidiera un saludo grabado. Toma esta **MT Psíquico / Brillo Mágico**; la guardaba en el camerino fuera de inventario."
  > **Ari:**
  > - **[A — Humano]:** "¿Qué vas a hacer ahora que el Estudio te ha suspendido?"
  >   > **Yui:** "Dormir doce horas seguidas sin oír el metrónomo de ORÁCULO en la oreja. Y luego, supongo, aprender a desafinar en paz."
  > - **[B — Seco]:** "Te van a buscar otro doble digital antes de que acabe la semana."
  >   > **Yui:** "Lo sé. Ya firmé esa cláusula a los diecinueve. Pero al menos sabré que ese holograma no soy yo."
- `[Acto III]`: *"Me llamaron del Estudio para que leyera un comunicado apoyando el despliegue de ORÁCULO v4. Colgué el teléfono y apagué la línea. Gracias por aquel directo, \PN."*

### 4.3 Terminales Arcade y Quiosco de Ranking (`Map117`)

- **Máquinas Arcade `(12..19, 04..06)`:**
  > `[SIMULADOR TÁCTICO RETRO-VÉRTEX]:` *"Introduce 100 Cr. para entrenar en entorno de Entropía pura. Puntuación máxima de hoy: `ZETA — 999.990 PTS` (Nota grabada en el marco: 'ORÁCULO NO SABE JUGAR AL TETRIS')."*
- **Quiosco de Ranking `(19, 09)`:**
  > `\c[6][MARCADOR DE DESFASES — CIRCUITO ANALÓGICO]\c[0]`
  > *"Aspirante `\PN`: Desfases provocados en campaña: `[VAR_DESFASES_TOTAL]`. Estado actual en la red de Leudal: `ANOMALÍA NO CLASIFICADA`."*

---

## 5. `Map118` — Clínica Costera

> **Bioma:** `:interior_cyber` · **Servicios:** Curación gratuita + Tienda Costera SYNAPSE + PC

### 5.1 Personal Médico y Pacientes

#### Enfermera Costera SYNAPSE — **Elena-04 / Enfermera Lucía** *(Mostrador `(10, 03)`)*
- **Diálogo de curación:**
  > **Enfermera:** "Bienvenido a la Clínica Costera de Activos y Bienestar. Tus Pokémon muestran niveles elevados de fatiga electrostática por los canales."
  > *(Cura el equipo completo.)*
  > **Enfermera:** "Tu equipo está estabilizado. Nota automática del sistema: el porcentaje de lectura de tu visor sigue dando cero. ¿Deseas concertar cita de implantación?"
  - `[Acto III]`: *"Hemos desactivado el envío automático de historiales al nodo central por saturación de red. No le digas a supervisión que te lo he contado."*

#### Kiosco de Tienda Costera SYNAPSE *(Módulo `(04, 07)`)*
- **Diálogo:**
  > `\c[1][DISPENSADOR MÉDICO LEUDAL]:\c[0]` *"Disponible: Ultra Balls, Hiperpociones, Cura Total, Malla Balls y Buceo Balls. Todo envío incluye registro anónimo de usuario."*

#### Médico Especialista en Fatiga Neural por Visores — **Dr. Javier Otero** *(Consulta Derecha `(17, 08)`)*
- **Diálogo:**
  > **Dr. Otero:** "Cada día me llegan diez chavales de menos de veinte años con cefalea tensional, insomnio y temblor en el párpado izquierdo. Todos juran que es estrés del trabajo."
  > **Dr. Otero:** "No es estrés. Es llevar ocho horas al día un proyector ORÁCULO corrigiendo tu propio criterio cada cuatro segundos. El cerebro humano no está hecho para ser un segundo copiloto de sí mismo."
  > **Ari:**
  > - **[A — Humano]:** "¿Por qué SYNAPSE no limita las horas de uso de los visores?"
  >   > **Dr. Otero:** "Porque las horas sin uso no generan datos vendibles. Me pagan para recetar colirio y analgésicos, no para quitarles el dispositivo."
  > - **[B — Seco]:** "A mí no me pasa. No llevo implante."
  >   > **Dr. Otero:** "Entonces cuida ese hueco detrás de la oreja como si fuera oro. Es el último espacio privado que te queda en esta ciudad."
- `[Acto III]`: *"Con el despliegue de v4 han empezado los cuadros de disociación leve. Gente que no recuerda si eligió cenar pasta o si se lo sugirió la lente."*

#### Paciente con Migraña Crónica por Exceso de Sincronización ORÁCULO — **Álvaro** *(Banco de Espera `(06, 11)`)*
- **Diálogo:**
  > **Álvaro:** "*[se sujeta las sienes con los ojos cerrados bajo unas gafas oscuras]* No me hables muy alto... Cada pitido de confirmación me atraviesa la nuca como un alfiler."
  > **Álvaro:** "El médico me ha dicho que me quite el visor Lite cuarenta y ocho horas. Lo intenté ayer en casa y me dio un ataque de pánico al cruzar la calle sin flechas de distancia en el campo de visión."
  > **Álvaro:** "Qué triste, ¿no? Te acostumbras tanto a que te digan cuál es el paso seguro que se te olvida andar solo."

#### Streamer Herido — **Ibai «Velo»** *(Camilla `(14, 10)`)*
- **Diálogo:**
  > **Ibai:** "Subí a la **Sierra del Silicio (`Map119`)** en zapatillas de neón para grabar un reto de supervivencia sin abrigo. El `Sneasel` que me asaltó casi me arranca el dron de la mano y la hipotermia hizo el resto."
  > **Ibai:** "Si vas hacia **Pico Crio**, lleva tipos **Fuego** o **Acero** y ropa de verdad. La nieve de arriba no es un filtro."

#### Ciudadana Local — **Carmen** *(Mostrador `(05, 11)`)*
- **Diálogo:**
  > **Carmen:** "Traje a mi `Pelipper` con un ala congelada después de sobrevolar la sierra. En la clínica de Mesagosa me dijeron que su Eficiencia había bajado de 35 y me ofrecieron 'reemplazo bonificado'."
  > **Carmen:** "Aquí al menos el doctor Otero lo curó sin rellenar la casilla de Descarte. A veces los de abajo aún tienen más corazón que sus máquinas."

---

## 6. `Map119` — Ruta 4: Sierra del Silicio

> **Bioma:** `:cryo_snow` · **Conexiones:** Sur `Map115` Leudal Neón · Norte `Map120` Pico Crio · **Nivel salvaje:** Nv. 44–49

### 6.1 Entrenadores de Montaña, Técnicos e Investigadores

#### Ingeniero Criogénico 1 — **Adrián** *(Sendero Sur `(17, 29)` · Entrenador ORÁCULO opcional · Equipo: `Piloswine` Nv. 45, `Klang` Nv. 46)*
- **Pre-combate:**
  > **Adrián:** "¡Eh, tú! ¿Llevas botas térmicas? Los cables enterrados bajo la nieve van a menos veinte grados; si pisas un empalme abierto te quedas pegado."
  > **Adrián:** "Mi visor marca alerta de ventisca en seis minutos. Vamos a resolver esto rápido antes de que se me congele la tableta."
- **Al sufrir DESFASE en combate:**
  > **Adrián:** "¡Maldición, la escarcha ha debido de cruzar la antena del repetidor! ¡Se ha caído la predicción!"
- **Línea de Derrota (`LoseText`):**
  > **Adrián:** "Qué frío y qué paliza. Menos mal que llevo termo de caldo en la mochila."
- **Post-combate:**
  > **Adrián:** "Si pasas por la Torre Repetidora, no te asustes por el zumbido. No es el viento: son diez mil ventiladores sacando calor de los servidores de Mesagosa."

#### Ingeniero Criogénico 2 — **Lorena** *(Torre Repetidora `(26, 16)` · Entrenadora ORÁCULO opcional · Equipo: `Glalie` Nv. 47, `Magnezone` Nv. 48)*
- **Pre-combate:**
  > **Lorena:** "La mayoría sube a Pico Crio pensando en los combates de Ilse Havel, pero aquí arriba lo único que importa es mantener la temperatura de los nodos de ORÁCULO por debajo de cero."
  > **Lorena:** "Enséñame qué hace un equipo analógico cuando el aire corta la respiración."
- **Al sufrir DESFASE en combate:**
  > **Lorena:** "¡Interferencia en banda glaciar! ¿Llevas un inhibidor en la mochila?"
- **Línea de Derrota (`LoseText`):**
  > **Lorena:** "Vaya temperatura acabas de coger... Me has derretido el pronóstico."
- **Post-combate:**
  > **Lorena:** "Últimamente los servidores de aquí consumen un treinta por ciento más de potencia de cálculo por las noches. Nadie nos dice qué están procesando en secreto."

#### Montañero / Corredor Analógico de Montaña — **Peio** *(Desvío Oeste `(10, 22)` · Entrenador analógico opcional · Equipo: `Mamoswine` Nv. 46, `Lucario` Nv. 47)*
- **Pre-combate:**
  > **Peio:** "Hace diez años subía el Pirineo con mapa de papel y brújula. Hoy los domingueros traen visores que les marcan hasta dónde poner el pie en la piedra."
  > **Peio:** "Si todavía sabes leer una nube sin aplicación, échame un combate limpio."
- **Línea de Derrota (`LoseText`):**
  > **Peio:** "Eso es tener piernas y cabeza propias. Hacía mucho que no disfrutaba pasando frío."
- **Post-combate:**
  > **Peio:** "Escucha bien: en la esquina suroeste de **Pico Crio** hay una cabaña de madera que no sale en los mapas corporativos. Se llama el **Refugio Analógico**. Si te congelas o te hartas de cables, entra allí."

#### Explorador del Enclave Raíz — **Mateo «Musgo»** *(Cerca del Paso Norte `(15, 08)`)*
- **Diálogo:**
  - `[Acto II]`:
    > **Mateo:** "*[lleva una linterna de dinamo colgada del pecho]* No vengo a pelear. Estoy marcando hitos de piedra para los que quieran cruzar hacia el oeste después de vencer a Ilse."
    > **Mateo:** "Al otro lado de **Pico Crio** empieza la **Senda Desconectada**. Allí los móviles mueren, los drones caen por falta de enlace y la gente vuelve a hablarse sin pantalla de por medio."
  - `[Acto III]`: *"Estamos guiando a desertores y familias endeudadas hacia el Enclave Raíz por el paso de noche. Si ves pisadas borradas por la ventisca, somos nosotros."*

### 6.2 Baliza Meteorológica Helada y Carteles (`Map119`)

- **Baliza Meteorológica Helada `(22, 19)`:**
  > `\c[1][BALIZA ALPINA S-04 — CUBIERTA DE HIELO]:\c[0]`
  > *"Temperatura exterior: -14,2 °C. Carga térmica de fibra óptica subterránea: 94 %. Advertencia: se detectan micro-desviaciones de conducta en usuarios de ORÁCULO v4 en este cuadrante."*
  > *(Debajo de la carcasa helada hay una pegatina casi borrada de Ruido Blanco: «SI EL TERMÓMETRO MARCA CERO, EL SERVIDOR MIENTE».)*
- **Dron Quitanieves / Censal `(19, 36)`:**
  > *"Limpiando nieve del sensor... Escaneo fallido: ciudadano sin implante detectado. Enviando aviso de baja visibilidad a Pico Crio."*

---

## 7. `Map120` — Pico Crio *(Servidores Glaciares & Criogenia)*

> **Bioma:** `:cryo_snow` · **Conexiones:** Sur `Map119` Ruta 4 · Oeste `Map123` Ruta 5 *(tras Insignia 4)* · Interiores: `Map121`, `Map122`

### 7.1 Ingenieros, Operarios y Guardias

#### Ingeniero de Servidores Glaciares 1 — **Félix** *(Bosque de Racks `(38, 20)`)*
- **Diálogo:**
  - `[Acto II]`:
    > **Félix:** "Llevamos treinta y dos mil procesadores al aire libre para aprovechar el viento glacial. Cuando miras entre los racks por la noche, parece un bosque de lápidas azules."
    > **Félix:** "La semana pasada me mandaron sellar un bloque de datos antiguo llamado **'Archivo 9'**. No era código, era telemetría médica de un Pokémon vivo congelado abajo."
  - `[Acto III]`: *"Han puesto los ventiladores al máximo. El zumbido se oye a tres kilómetros valle abajo. Algo muy gordo está corriendo en el Núcleo del Cráter."*

#### Operario que Duerme con Tapones — **Santi «Sordo»** *(Junto al bloque auxiliar `(21, 18)`)*
- **Diálogo:**
  > **Santi:** "*[se quita un tapón de espuma naranja de la oreja]* ¿Qué dices? Habla más alto, que tengo los oídos muertos del zumbido de los racks."
  > **Santi:** "Ochenta y dos decibelios constantes, día y noche. Hasta cuando bajo al Refugio a dormir sigo oyendo el ventilador dentro de la cabeza. Los de Mesagosa ni se imaginan cuánto ruido hace su 'mundo limpio y silencioso'."
  > **Ari:**
  > - **[A — Humano]:** "¿Por qué no te trasladas a otro sector?"
  >   > **Santi:** "El plus de penosidad térmica me paga la residencia de mi madre en León. Aguantas el ruido, te pones tapones y tiras para adelante."
  > - **[B — Ruido]:** "Igual algún día esos racks dejan de zumbar de golpe."
  >   > **Santi:** "Dios te oiga... aunque si se apagan, la mitad de mi nómina se va con ellos."

#### Guardia Cansado / Agente SYNAPSE de Custodia — **Ramón** *(Paso Oeste `(03, 19)`)*
- **Antes de la Insignia Criogénesis:**
  > **Ramón:** "No pases de esa valla, chaval. De ahí al oeste hay cobertura cero. Ni ORÁCULO, ni rescate médico, ni baliza."
  > **Ramón:** "Además, las órdenes son estrictas: nadie cruza hacia la Senda Desconectada sin haber pasado la evaluación de **Ilse Havel** en la Cámara Criogénica."
- **Tras la Insignia Criogénesis:**
  > **Ramón:** "*[bosteza bajo el casco térmico]* Ya tienes la medalla de Ilse. El paso al oeste está libre... pero si te pasa algo entre la niebla de la senda, aquí nadie va a recibir tu señal. Ni aunque grites."
- `[Acto III]`: *"La mitad de mi turno pidió la baja ayer. Yo me quedo porque ya no tengo adónde volver en la capital. Si vas al Enclave, cierra la verja al pasar para que no entren los lobos ni los drones."*

#### Montañero «Limpio» — **Guillermo** *(Mirador Sur `(29, 32)`)*
- **Diálogo:**
  > **Guillermo:** "Mi visor dice que hoy hace un día despejado con visibilidad óptima del noventa por ciento... pero estoy mirando una ventisca que no me deja ver ni mis botas. ¿A quién hago caso, a los ojos o a la lente?"

### 7.2 Termómetros y Avisos de Fuga Criogénica (`Map120`)

- **Termómetro Maestro del Helipuerto `(25, 23)`:**
  > `\c[1][ESTADO TÉRMICO — PICO CRIO]:\c[0]` *"Temperatura ambiente: -18,5 °C. Temperatura de retorno líquido en Cámara Criogénica: -42,0 °C. Consumo energético actual: 112 % (alerta por sobrecarga en Cráter Cero)."*
- **Aviso de Fuga Criogénica *(Sector Racks `(36, 15)`)*:**
  > `\c[2][PRECAUCIÓN — POSIBLE FUGA DE NITRÓGENO LÍQUIDO EN RACK C-14]:\c[0]`
  > *"Mantenga el visor sellado. En caso de congelación en extremidades de Pokémon tipo Acero o Roca, acudir al Refugio Analógico (Suroeste) o a la Cámara Criogénica (Norte)."*
  > *(Nota rasgada a bolígrafo en el lateral del poste: «Ilse no congela por error. Preguntadle qué pasó con su Lapras en 2081.»)*

---

## 8. `Map121` — Cámara Criogénica *(4º Gimnasio: Ilse Havel)*

> **Bioma:** `:interior_cyber` · **Puzle:** Hielo deslizante + 3 Consolas de Termostato · **Líder:** Ilse Havel (Hielo/Agua, Nv. 49–52)

### 8.1 Asistentes Científicos y Entrenadores del Gimnasio

#### Asistente Científica con Dudas Morales — **Dra. Alba Serrano** *(Pasillo Oeste `(04, 14)`)*
- **Diálogo:**
  - `[Acto II]`:
    > **Alba:** "Cuando firmé para trabajar con Ilse me prometieron investigación en conservación marina. En lugar de eso, vigilamos hileras de cápsulas con etiquetas de 'Descarte recuperado'."
    > **Alba:** "Ilse jura que si despiertan volverán a sufrir en las peleas ilegales o en los vertederos de Mesagosa. Pero mantener a un animal vivo en cero coma cinco latidos por minuto durante años... dime tú si eso es piedad o miedo a enterrarlo."
    > **Ari:**
    > - **[A — Humano]:** "Los Pokémon tienen derecho a elegir si quieren vivir, aunque duela."
    >   > **Alba:** "Eso intento decirle en cada informe semanal. Ella me mira como si no entendiera lo que es perder a alguien."
    > - **[B — Seco]:** "Es un almacén con calefacción invertida. De piedad no tiene nada."
    >   > **Alba:** "*[baja la vista hacia el suelo helado]* Cada vez que limpio el cristal de la cápsula nueve, pienso exactamente lo mismo."
  - `[Acto II — Post-D5 si Ari rescató a Archivo 9]`: *"La cápsula nueve está vacía por primera vez en cuatro años. Ilse no me ha despedido, pero lleva toda la mañana mirando la escarcha en silencio."*
  - `[Acto II — Post-D5 si siguió en estasis]`: *"Sigue ahí dentro. A veces me pregunto si en el fondo sueñan con algo mientras están helados."*

#### Asistente Científico Defensor de Ilse — **Dr. Óscar Mínguez** *(Pasillo Este `(19, 14)`)*
- **Diálogo:**
  > **Óscar:** "No juzgues tan rápido. ¿Has visto lo que SYNAPSE hace con los Descartes en los mataderos biológicos de la capital? Aquí al menos están enteros, sin dolor, esperando un mundo donde vuelvan a tener sitio."
  - `[Acto III]`: *"El suministro eléctrico de la cámara empieza a flaquear por la demanda del Cráter. Si se va la luz, no tendremos generadores suficientes para despertar a todos sin shock térmico."*

#### Entrenador de Gimnasio 1 — **Investigador Criogénico Darío** *(Sala Oeste `(06, 16)` · Equipo: `Cloyster` Nv. 47, `Vanilluxe` Nv. 48)*
- **Pre-combate:**
  > **Darío:** "El frío ralentiza las reacciones químicas... y las malas decisiones. Activa los termostatos si quieres pasar, pero primero mide tu pulso contra el hielo."
- **Al sufrir DESFASE en combate:**
  > **Darío:** "¡El visor se ha empañado por dentro! ¡No tengo lectura de cambio!"
- **Línea de Derrota (`LoseText`):**
  > **Darío:** "Has mantenido el calor suficiente para partir mi defensa. Muy limpio."
- **Post-combate:**
  > **Darío:** "La consola `T1` está justo detrás de ti. Fíjate bien en los topes de hielo antes de lanzarte a cruzar la pista."

#### Entrenadora de Gimnasio 2 — **Investigadora Criogénica Beatriz** *(Sala Este `(18, 16)` · Equipo: `Walrein` Nv. 48, `Weavile` Nv. 49)*
- **Pre-combate:**
  > **Beatriz:** "Ilse suele ganar antes de que empiece el tercer turno: congela el ritmo del rival hasta que se rinde. ¿Tú qué traes para romper esta quietud?"
- **Al sufrir DESFASE en combate:**
  > **Beatriz:** "¡Error térmico en el sensor! ¡¿Cómo has metido tanta presión en una sola jugada?!"
- **Línea de Derrota (`LoseText`):**
  > **Beatriz:** "Calor inesperado en sala estéril... Me retiro de la pista."
- **Post-combate:**
  > **Beatriz:** "No mires solo a Ilse cuando llegues a la tarima norte. Mira la fila de cápsulas de la esquina izquierda (`Archivo 9`). Ahí está todo lo que ella no dice en voz alta."

### 8.2 Placas de Identificación de Pokémon en Estasis y Terminal «Archivo 9» (`Map121`)

- **Placa Estasis #02 `(02, 10)`:**
  > `\c[1][CÁPSULA CRIO-02 · ESTADO: ESTASIS PROFUNDA (-38 °C)]\c[0]` *"Especie: `Seel` (M) · Procedencia: Acuario clausurado de Leudal · Motivo de ingreso: Eficiencia IE 19 %. Observación de Ilse: 'Temblaba cada vez que veía una red eléctrica. Aquí ya no tiembla.'"*
- **Placa Estasis #04 `(02, 08)`:**
  > `\c[1][CÁPSULA CRIO-04 · ESTADO: ESTASIS PROFUNDA (-39 °C)]\c[0]` *"Especie: `Swinub` (H) · Procedencia: Ruta 4 (atropellado por dron quitanieves) · Motivo de ingreso: Lesión crónica en pata delantera; descartado por Activos y Bienestar. Pulso actual: 1 latido cada 22 segundos."*
- **Placa Estasis #07 `(02, 06)`:**
  > `\c[1][CÁPSULA CRIO-07 · ESTADO: ESTASIS PROFUNDA (-40 °C)]\c[0]` *"Especie: `Lapras` (H) · Etiqueta borrada a mano · Nota privada de Dra. Havel: 'No es un activo. Es mía. Hasta que aprenda a curar el fallo renal que me la mató en 2081, nadie vuelve a tocarla.'"*
- **Placa Estasis y Terminal Holográfica «Archivo 9» `(03..04, 04..05)`:**
  > `\c[2][REGISTRO FRÍO — ARCHIVO 9 · ACCESO RESTRINGIDO SYNAPSE]\c[0]`
  > *"Sujeto: `Sneasel` (`Descarte` con marca neuronal v4, trauma de sincronización forzada). Índice de Eficiencia: `ERROR / NO MODELABLE`. Habilidad detectada: `ANTITELEMETRIA`."*
  > *"Diagnóstico clínico: El sujeto rechaza obedecer órdenes predichas por algoritmo y sufre arritmias en presencia de implantes oculares. Dictamen de Mesagosa: `DESTRUCCIÓN`. Dictamen de I. Havel: `CONSERVACIÓN INDEFINIDA EN ESTASIS`."*
  > *(Un LED rojo parpadea débilmente en la base del vidrio escarchado: algo dentro sigue golpeando el cristal con suavidad, una vez cada diez segundos.)*

---

## 9. `Map122` — Refugio Analógico del Norte

> **Bioma:** `:interior_cyber` · **Servicios:** Curación gratuita (caldo caliente), Suministros de montaña, Radio de onda corta (PC local), Cero cobertura SYNAPSE

### 9.1 Refugiados, Voluntarios y Anciana

#### Anfitriona / Sanadora del Refugio — **Martina** *(Chimenea y Mesa de Caldo `(10, 05)`)*
- **Diálogo:**
  > **Martina:** "Quítate los guantes y arrima las botas a la chapa, que vienes blanco de escarcha. Aquí no hay escáneres ni medidores de eficiencia."
  > **Martina:** "Siéntate un momento mientras tus Pokémon se toman un tazón de caldo caliente y recuperan fuerzas."
  > *(Cura al equipo completo sin coste ni telemetría.)*
  - `[Acto II]`: *"Sube mucha gente rota de la ciudad últimamente. Chavales con la cabeza llena de zumbidos y viejos a los que el banco digital les cerró la cuenta."*
  - `[Acto III]`: *"Hemos doblado los jergones en el altillo. Si esto revienta en el Cráter, aquí arriba habrá sopa caliente mientras quede leña."*

#### Refugiados de la Deuda de SYNAPSE — **Nuria y Nacho** *(Mesa Lateral `(04, 13)`)*
- **Nuria:**
  > "Nos financiaron la licencia de entrenador en pareja y dos visores v3 'sin intereses durante doce meses'. Cuando mi `Stoutland` bajó de Eficiencia 40 por la edad, nos subieron la cuota al cuádruple de golpe."
- **Nacho:**
  > "No pudimos pagar ni la multa por retraso. Nos embargaron el piso en Mesagosa y nos bloquearon el acceso a las clínicas oficiales. Subimos aquí andando con lo puesto."
- **Ari:**
  > - **[A — Humano]:** "¿Al menos aquí os dejan en paz?"
  >   > **Nuria:** "Sí. En el mapa de SYNAPSE este trozo de montaña figura como zona inhabitada por nieve. Nuestro único lujo es ser invisibles."
  > - **[B — Ruido]:** "Cuando acabe con el circuito de Paldea, esas listas de deuda no van a valer nada."
  >   > **Nacho:** "Ojalá sea verdad, chaval. Pero ten cuidado: los que deben pasta suelen caerse primero cuando empieza el derrumbe."

#### Anciana que Recuerda la Liga de 2040 — **Doña Encarna** *(Mecedora junto a la estufa `(12, 06)`)*
- **Diálogo:**
  > **Encarna:** "En el cuarenta, cuando se llenaba el Estadio Municipal antes de que lo tiraran para hacer esa mierda de cristal del Cráter, la gente se quedaba afónica gritando."
  > **Encarna:** "Un chaval de Soria ganó una semifinal sacando un `Sudowoodo` con *Contraataque* cuando todo el mundo esperaba un cambio. ¡Todo el estadio en pie tirando los programas de papel al aire!"
  > **Encarna:** "Ahora miran un numerito en el rabillo del ojo y se van a casa cinco minutos después porque la máquina ya les ha dicho quién gana. Qué pena de juventud, vivir con el final de la película escrito en la frente."
  - `[Postgame — Apagón / Reforma]`: *"¡Oí la radio anoche! ¿Es verdad que la gente volvió a gritar en el Estadio Cero? Ay, Dios... no me pensaba morir volviendo a oír un rugido de grada real."*

#### Sanador Voluntario — **Dr. Samuel Vera** *(Esquina Médica `(15, 06)`)*
- **Diálogo:**
  > **Samuel:** "Trabajé seis años en Activos y Bienestar de Mesagosa. Un martes me mandaron firmar la eutanasia 'por baja rentabilidad' de doce Pokémon sanos que solo tenían miedo a los focos."
  > **Samuel:** "Colgué la bata, me metí tres botiquines en la mochila y subí en el último tren hacia el norte. Aquí curo lo que llega sin pedir número de póliza."
  - `[Acto III]`: *"Si ves a alguien con síntomas de desconexión brusca de ORÁCULO v4 en el Cráter, no le des estimulantes: dale agua, oscuridad y tiempo. El cerebro tarda en volver a oírse a sí mismo."*

#### Comerciante de Montaña — **Tadeo** *(Mostrador de Suministros `(04, 08)`)*
- **Diálogo:**
  > **Tadeo:** "Aquí pagamos en créditos viejos, piezas de cobre o trueque, porque la pasarela bancaria de SYNAPSE no pilla señal. Tengo **Ultra Balls**, **Pociones Máximas**, **Antihielos** y **Baterías Estáticas** sacadas de repetidores caídos."
  > *(Abre tienda con `:ULTRABALL`, `:MAXPOTION`, `:ICEHEAL`, `:REVIVE`, `:BATERIAESTATICA`.)*

#### Guía del Enclave Raíz — **Lucía «Brújula»** *(Mesa de Mapas `(14, 11)`)*
- **Diálogo:**
  > **Lucía:** "Cuando vayas hacia el oeste por la **Ruta 5**, guarda el visor y guarda el teléfono. Dentro del bosque húmedo las pantallas solo gastan batería buscando una antena que no existe."
  > **Lucía:** "Sigue el musgo verde en la cara norte de los pinos y los hongos fosforescentes junto al arroyo. Si ves restos de un dron cubierto de hiedra, vas por buen camino."

#### Corredor Analógico Descansando — **Gabi** *(Banco `(06, 12)`)*
- **Diálogo:**
  > **Gabi:** "Ilse te va a congelar el ritmo si entras a jugar al intercambio limpio. Lleva algo que meta **Fuego**, **Lucha** o **Roca**, y no te fíes de su `Lapras`: aguanta más golpes de los que parece."

### 9.2 Estufa de Leña y Radio de Onda Corta (`Map122`)

- **Estufa de Leña `(09, 04)`:**
  > *"Madera de pino seco chisporroteando tras una rejilla de hierro colado. El calor es irregular, huele a resina y obliga a acercar las manos. Ningún sensor lo regula."*
- **Radio de Onda Corta Analógica `(15, 04)`:** *(Funciona también como PC local desconectado)*
  > `\c[6][FRECUENCIA DE ONDA CORTA — ENCLAVE RAÍZ / RUIDO BLANCO]:\c[0]`
  - `[Acto II]`: *"«...aquí Enclave Raíz. Senda oeste despejada de patrullas. A los que bajáis desde Mesagosa: no dejéis a los animales atrás en la nieve...»"*
  - `[Acto III]`: *"«...alerta en toda la sierra: los repetidores de SYNAPSE emiten en banda cerrada. Si nos oís desde Pico Crio, el túnel sur hacia el Cráter está abierto bajo el bosque...»"*
  - `[Postgame]`: *"«...emisión libre desde Paldea Norte. Hoy hace sol entre la niebla. Si alguien busca casa sin antenas, la mesa sigue puesta...»"*

---

## 10. `Map123` — Ruta 5: Senda Desconectada

> **Bioma:** `:bio_sanctuary` · **Conexiones:** Este `Map120` Pico Crio · Oeste `Map124` Enclave Raíz · **Nivel salvaje:** Nv. 51–56

### 10.1 Entrenadores Ermitaños, Botánica y Hackers

#### Guardián del Bosque / Ermitaño 1 — **Oriol** *(Sendero Este `(32, 15)` · Entrenador analógico opcional · Equipo: `Shiinotic` Nv. 52, `Scyther` Nv. 53)*
- **Pre-combate:**
  > **Oriol:** "Alto ahí. No llevas lentilla en el ojo, bien, pero la mochila todavía huele a ozono de servidores."
  > **Oriol:** "En este bosque nadie pasa sin demostrar que sabe escuchar a sus Pokémon sin una voz sintética traduciéndolos."
- **Línea de Derrota (`LoseText`):**
  > **Oriol:** "Te mueves en silencio, pero con nervio. El Enclave te dejará pasar."
- **Post-combate:**
  > **Oriol:** "Guarda las prisas para la ciudad. Aquí si pisas fuerte espantas a los `Zorua` que por fin vuelven a criar entre los helechos."

#### Guardián del Bosque / Ermitaño 2 — **Irene** *(Sendero Oeste `(12, 16)` · Entrenadora analógica opcional · Equipo: `Trevenant` Nv. 53, `Zoroark` Nv. 54)*
- **Pre-combate:**
  > **Irene:** "He pasado siete años sin oír una sirena ni ver un holograma. ¿Sabes lo que se siente al despertar por un mirlo y no por una notificación?"
  > **Irene:** "Vamos a comprobar si vienes de verdad a aprender o solo buscas otro atajo hacia tu guerra."
- **Línea de Derrota (`LoseText`):**
  > **Irene:** "Tocas el suelo con respeto. Puedes cruzar el arroyo."
- **Post-combate:**
  > **Irene:** "Camila te espera dentro del Enclave. No te dejes engañar por su tono suave: lleva años haciendo experimentos que a la mitad del Consejo nos quitan el sueño."

#### Botánica Observando Fauna Salvaje — **Dra. Clara Montalvo** *(Claro Norte `(20, 09)`)*
- **Diálogo:**
  > **Clara:** "*[susurra sin apartar unos prismáticos analógicos de los árboles]* Shhh... Mira aquel claro. Llevan cuarenta minutos tres `Zorua` y un `Noibat` jugando cerca del arroyo sin mirar al cielo."
  > **Clara:** "En la mitad sur de Paldea, cualquier Pokémon salvaje levanta la cabeza cada diez segundos por culpa del zumbido de los drones censales. Aquí, al caer la señal a cero, han recuperado comportamientos de manada que dábamos por extinguidos desde 2070."
  > **Ari:**
  > - **[A — Humano]:** "Es el primer sitio donde no siento que me están mirando la espalda."
  >   > **Clara:** "Exacto. Y a los animales les pasa lo mismo. Toma estas **Hierbas Curativas**; saben a rayos, pero no dejan rastro químico en sangre." *(Entrega `2 × :ENERGYROOT`.)*
  > - **[B — Seco]:** "En cuanto SYNAPSE tire fibra por este barranco, se acabó la calma."
  >   > **Clara:** "Por eso el Consejo aguanta con mallas de cobre y silencio bajo la roca. Toma estas hierbas antes de seguir."

#### Hacker de Ruido Blanco — **Nando «Chatarra»** *(Cementerio de Drones Caídos `(29, 23)` · Entrenador opcional · Equipo: `Rotom` Nv. 52, `Noivern NV` Nv. 53)*
- **Pre-combate:**
  > **Nando:** "Los drones de SYNAPSE pierden orientación al cruzar la piedra de señal cero y se estampan solos contra los robles. Yo solo vengo a recoger cobre gratis."
  > **Nando:** "Si eres el colega de Zeta del que tanto habla por radio, échame un mano a mano sin trucos de red."
- **Línea de Derrota (`LoseText`):**
  > **Nando:** "Ostras, Zeta no exageraba ni un pelo. Vaya barrido analógico."
- **Post-combate:**
  > **Nando:** "Llévate ese **Chip de Ruido** de la carcasa del dron grande. Si luego entras en el Cráter Cero, te va a hacer falta para respirar."

### 10.2 Piedra de Límite de Señal 0% y Cementerio de Drones (`Map123`)

- **Piedra de Límite de Señal 0% `(40, 15)`:**
  > *(Un mojón de granito cubierto de musgo verde tiene grabada a cincel una antena tachada y una cifra: `0,0 %`.)*
  > `\c[6][VISOR ANALÓGICO]:\c[0]` *"Cobertura SYNAPSE: 0 %. Cobertura de red móvil: 0 %. Ruido electromagnético de fondo: nulo. Lectura de ORÁCULO: imposible."*
  > *(Por primera vez desde Cabo Remache, no se oye ningún zumbido eléctrico en todo el horizonte.)*
- **Cementerio de Drones Caídos `(30, 24)`:**
  > *"Tres carcasas blancas de vigilancia SYNAPSE devoradas por la hiedra. Alguien ha clavado un cartel de madera sobre ellas: «AQUÍ NO HAY DATOS QUE COMPRAR»."*

---

## 11. `Map124` — Enclave Raíz *(Bio-Domo Bioluminiscente Sin Red)*

> **Bioma:** `:bio_sanctuary` · **Curación gratuita:** Estanque del Árbol Madre `(24, 27)` · **Conexiones:** Este `Map123` Ruta 5 · Norte `Map125` Invernadero · Sureste `Map126` Acceso al Cráter Cero *(Acto III)*

### 11.1 Líderes Comunitarios y Habitantes del Enclave

#### **Sabio Raíz** *(Plaza del Árbol Madre `(22, 24)`)*
- **Diálogo inicial (`[Acto II / III]`):**
  > **Sabio Raíz:** "Bienvenido bajo el vidrio vivo, muchacho/a. No traigas aquí el reloj de la ciudad. Aquí el día dura lo que tardan las esporas del techo en cambiar del verde al azul."
  > **Sabio Raíz:** "Muchos llegan buscando un paraíso limpio donde olvidar lo que dejaron atrás. Yo les digo la verdad: no somos el futuro de Paldea. Somos una sala de curas."
  > **Ari:**
  > - **[A — Humano]:** "¿No creéis que la gente pueda vivir así fuera del domo?"
  >   > **Sabio Raíz:** "Sin hospitales ni red eléctrica en invierno, los débiles mueren primero. Huir al bosque es cómodo cuando eres joven y tienes rodillas fuertes. Por eso lo que hagas tú en el Cráter importa más que cien huertos."
  > - **[B — Seco]:** "Para ser una sala de curas, tenéis bastante miedo a lo que hace Camila en el Invernadero."
  >   > **Sabio Raíz:** "Camila cree que quitar el dolor es la única forma de proteger la vida. Yo creo que quitar el dolor es quitar la alarma que nos avisa de que algo va mal."
- **Evolución:**
  - `[Acto III — Tras abrir el Túnel]`: *"El pasaje bajo la sierra vuelve a abrirse después de veinte años. Vuelve entero, \PN. Y dile a Sora que el té de salvia sigue guardado en su sitio."*
  - `[Postgame — Apagón]`: *"Nos llegan caminantes cada semana desde la capital sin luz. Por fin estamos dejando entrar gente y sacando semillas fuera. Se acabó esconderse."*
  - `[Postgame — Reforma / Libre Albedrío / Contrato / Cicatriz]`: *"Sea cual sea el nuevo nombre que le pongan arriba, nosotros seguiremos manteniendo una tierra donde el silencio no cueste dinero."*

#### Exejecutivo de SYNAPSE que lo Dejó Todo — **Arturo Benítez** *(Banco junto al Estanque `(28, 25)`)*
- **Diálogo:**
  > **Arturo:** "Llevaba traje gris perla de tres mil créditos en Torre Zafiro. Director adjunto de bajas en Activos y Bienestar. Mi trabajo consistía en aprobar lotes diarios de Pokémon 'no rentables' con un clic."
  > **Arturo:** "Un jueves por la tarde me salió en pantalla el `Growlithe` que le regalé a mi hija cuando cumplió ocho años. Había bajado de Eficiencia 30 tras romperse una pata. Tardé tres segundos en hacer clic antes de darme cuenta de su chip de registro."
  > **Ari:**
  > - **[A — Humano]:** "¿Pudiste sacarlo a tiempo?"
  >   > **Arturo:** "Sí. Me costó el puesto, la cuenta corriente y la mitad de mi familia, que pensó que había perdido la cabeza. Ahora limpia los bancales de musgo aquí detrás. Cojea, pero duerme en mi cama."
  > - **[B — Seco]:** "Solo te importó cuando tocó a los tuyos."
  >   > **Arturo:** "Tienes toda la razón. Ese es el asco con el que cavo la tierra cada mañana para pagar mi sitio aquí."

#### Agricultores Bioluminiscentes — **Nerea y Roque** *(Huertos Oeste `(11, 29)` y `(15, 22)`)*
- **Nerea:**
  > "Estos hongos generan luz fría suficiente para iluminar los senderos sin tirar un solo cable. A cambio piden humedad limpia y silencio. Si les metes ruido electromagnético cerca, se apagan en dos días."
- **Roque:**
  > "Mira aquel `Ferroseed` durmiendo entre las raíces. Vino de una obra de Mesagosa lleno de cemento seco en las púas. Aquí nadie le pide que dé rendimiento eléctrico."

#### Taller Comunitario sin Moneda — **Maite «Soldadura»** *(Casa-Taller Este `(33, 22)`)*
- **Diálogo:**
  > **Maite:** "No aceptamos créditos de SYNAPSE ni transferencias. Si traes una bota rota, te la coso; si traes un visor analógico raspado, te cambio la junta de goma. ¿Qué dejas tú a cambio? Cuando vuelvas de abajo, cuenta la verdad."
  > *(Cura estados alterados o entrega `1 × :REVIVE` en la primera visita.)*
- **Estanque del Árbol Madre `(24, 27)`:**
  > *"Agua mineral templada bajo raíces luminosas. Tus Pokémon beben sin recelo y recuperan toda su energía."* *(Cura al equipo completo.)*

#### Hacker Refugiado de Ruido Blanco — **Santi «Antena»** *(Esquina Noroeste `(09, 16)`)*
- **Diálogo:**
  - `[Acto II]`: *"Me escapé de la redada de Mesagosa con dos discos duros en la chaqueta. Aquí no puedo emitir nada, pero al menos nadie me triangula el pulso."*
  - `[Acto III]`: *"Estamos montando bobinas analógicas para abrir una brecha temporal en las comunicaciones del Cráter cuando bajéis Zeta y tú."*

---

## 12. `Map125` — Invernadero del Consejo Analógico *(5º Hito / Prueba: Camila Reyes-Ortega)*

> **Bioma:** `:interior_cyber` · **Prueba:** Camila Reyes-Ortega (Bicho/Planta, Nv. 55–58, Insignia Genoma) · **Servicios:** Hierbas curativas y tutor de cobertura

### 12.1 Debate en Vivo sobre el Dolor y el Consentimiento *(Pasillo Central `(09, 11)`)*

- **Escena interactiva en vivo al acercarse a la pareja `(09, 11)` — Joven del Consejo **Noa** vs. Investigador Genetista **Dr. Hugo Paredes**:**
  > **Noa:** "¡No es compasión, Hugo! Si bloqueas los nociceptores de un Pokémon para que no sienta el impacto de un Lanzallamas, no lo estás salvando: estás convirtiendo su cuerpo en un saco de boxeo que no sabe cuándo retirarse."
  > **Hugo:** "Qué fácil es defender el sufrimiento ajeno desde un banco de piedra, Noa. Ayer vi a un `Scyther` sin edición genética aguantar con dos costillas fisuradas solo para no decepcionar a su entrenador."
  > **Noa:** "Entonces el problema es el entrenador y el circuito que exige victorias, ¡no la capacidad de sentir de ese `Scyther`! Sin dolor, ni siquiera puede decir 'basta'."
  > **Hugo:** "Lo que no tiene voz en un estadio lleno no dice 'basta' nunca. Al menos mis variantes no agonizan."
  > *(Ambos se vuelven hacia Ari.)*
  > **Noa:** "Tú vienes de fuera y combates sin red. Dinos qué ves en tus Pokémon cuando entran en pista."
  > **Ari:**
  > - **[A — Humano]:** "Si les quitas el miedo y el dolor, también les quitas la elección de quedarse contigo."
  >   > **Noa:** *"Exacto. Un vínculo que solo existe porque anulaste la alarma del cuerpo no es confianza."*
  >   > **Hugo:** *"O quizá solo os asusta ver que la ciencia arregla lo que vosotros romantizáis."*
  > - **[B — Seco]:** "Un Pokémon que no siente cuándo se rompe acaba muriendo igual, solo que en silencio."
  >   > **Hugo:** *"..."* *(Se ajusta las gafas en silencio y se vuelve hacia los bancales.)*
  >   > **Noa:** *"Por fin alguien de fuera lo dice sin adornos."*

### 12.2 Asistentes Genetistas, Entrenadores y Servicios

#### Asistente Genetista — **Lidia** *(Bancal Oeste `(04, 06)`)*
- **Diálogo:**
  > **Lidia:** "Llevamos tres generaciones cruzando esporas bioluminiscentes con tejido de tipo Planta. Camila nunca ha vendido una sola patente a SYNAPSE, pero el Consejo sigue acusándola de prepararles el terreno."
  > **Lidia:** "Curiosamente, fue ORÁCULO quien copió sus artículos abiertos de 2079 para justificar que los Pokémon insensibles tenían mayor Índice de Eficiencia."

#### Entrenadora de Prueba 1 — **Consejera Botánica Sofía** *(Bancal Oeste `(05, 09)` · Equipo: `Leavanny` Nv. 54, `Vileplume` Nv. 55)*
- **Pre-combate:**
  > **Sofía:** "Antes de hablar con Camila y pedir el paso del Túnel Analógico, el Consejo quiere ver si peleas con tus Pokémon como compañeros o como munición."
- **Línea de Derrota (`LoseText`):**
  > **Sofía:** "Has cambiado a tiempo cuando viste el desgaste. Sabes escuchar sin visor."
- **Post-combate:**
  > **Sofía:** "Cuando el Consejo discute con Camila, parece que hablamos de teoría. Pero allá abajo en el Cráter está en juego todo lo que respiramos."

#### Entrenador de Prueba 2 — **Consejero Botánico Marcos** *(Bancal Este `(19, 09)` · Equipo: `Heracross` Nv. 54, `Scizor` Nv. 55)*
- **Pre-combate:**
  > **Marcos:** "Muchos del circuito oficial vienen aquí creyendo que los de tipo Bicho y Planta son débiles. Ninguno salió sin cicatrices de nuestros bancales."
- **Línea de Derrota (`LoseText`):**
  > **Marcos:** "Buen ritmo y buena lectura de campo. No dependes de ningún implante."
- **Post-combate:**
  > **Marcos:** "Pasa al almacén de la esquina si necesitas hierbas o pulir algún movimiento de cobertura antes de enfrentarte a Camila."

#### Almacén de Hierbas y Tutor de Cobertura `(02..05, 11..14)` — **Botánica Alba**
- **Diálogo:**
  > **Alba:** "Hierbas medicinales secadas al sol de sierra y técnicas de supervivencia analógica. Te enseño `Ida y Vuelta` (`U-Turn`), `Gigadrenado` (`Giga Drain`) o `Desarme` (`Knock Off`) a cambio de una demostración honesta o 1.500 Cr. en trueque."

#### Representante de la Liga Analógica — **Tessa «Vieja Guardia»** *(Mesa del Consejo `(15, 04)`)*
- **Diálogo:**
  - `[Acto II]`: *"Sora nos escribió hace dos semanas diciendo que vendrías. Aún no me creo que alguien de Remache haya llegado tan arriba sin venderse."*
  - `[Acto III]`: *"El pacto está sellado: la Liga Analógica cubrirá las salidas de Mesagosa mientras tú bajas al Cráter. No te olvides de nosotros cuando hables con los de arriba."*

### 12.3 Cápsula de `Ferrothorn` «Génesis» `(16, 05)`

- **Al inspeccionar la cápsula de cristal orgánico junto a Camila:**
  > `\c[6][ESPECIMEN #001 — «GÉNESIS» · FERROTHORN VARIOCOLOR]:\c[0]`
  > *"Modificación genética de línea terminal: inhibición selectiva del córtex nociceptivo (0 % respuesta al dolor agudo). Frecuencia cardíaca en reposo y bajo daño crítico: idéntica (42 ppm)."*
  > *(Tus Pokémon se acercan al cristal y retroceden un paso con las orejas bajas. «Génesis» ni siquiera parpadea cuando golpean suavemente el vidrio; sus púas doradas relucen con una calma que hiela más que el hielo de Pico Crio.)*

---

## 13. `Map126` — Acceso al Cráter Cero

> **Bioma:** `:crater_quantum` (`:Storm`) · **Conexiones:** Sur `Map105` Neo-Mesagosa · Oeste `Map124` Enclave Raíz (Túnel) · Norte `Map127` Núcleo de ORÁCULO

### 13.1 Perímetro, Evacuación, Aviación y Campamento Final

#### Controles Perimetrales Abandonados — **Guardia Desarmado Luis** *(Garita Sur `(20, 31)`)*
- **Diálogo:**
  - `[Acto III]`:
    > **Luis:** "*[se quita el brazalete corporativo de SYNAPSE y lo tira sobre la barrera apagada]* Dos mil euros al mes no dan para hacer guardia en mitad de una tormenta cuántica mientras los ejecutivos bajan al búnker."
    > **Luis:** "Si subes por tu cuenta hacia el Ascensor Abisal, allá tú. Yo cojo el último autobús de línea hacia Toledo."

#### Técnicos Evacuando — **Marta y Sergio** *(Pasarela Este `(33, 27)`)*
- **Marta:**
  > "¡No pises los cables gruesos del suelo! Han subido la carga del Núcleo al ciento cuarenta por ciento y las vainas están saltando."
- **Sergio:**
  > "Nos dijeron que ORÁCULO v4 iba a traer estabilidad definitiva. ¿Qué estabilidad hay cuando el cielo sobre el cráter echa chispas violetas a mediodía?"
- **Ari:**
  > - **[A — Seco]:** "Seguid bajando hacia Neo-Mesagosa. No miréis las pantallas."
  >   > **Marta:** "Eso hacemos. Suerte ahí dentro, chico/a."
  > - **[B — Humano]:** "¿Sabéis si queda gente atrapada en el nivel inferior?"
  >   > **Sergio:** "Solo los auditores de élite, Elena Moreau... y el chaval del pelo cian que subió con el enlace v4 puesto hace una hora."

#### Mecánico de Aviación de Idris Kane — **Mateo «Hélice»** *(Pista Auxiliar Oeste `(09, 25)`)*
- **Diálogo:**
  - `[Acto III]`:
    > **Mateo:** "*[engrasa el rotor de un helicóptero de rescate blanco y naranja con el escudo de Cénit]* Idris no baja a tierra desde el accidente de 2083, pero me sigue pagando para tener la máquina lista en el borde del Cráter."
    > **Mateo:** "Todo el mundo cree que se aisló arriba por orgullo. Mentira. Aquella noche de tormenta en el Cantábrico, ORÁCULO calculó una ventana de viento del noventa y cuatro por ciento y dio luz verde al despegue. Murieron cuatro compañeros suyos en veinte segundos."
    > **Ari:**
    > - **[A — Humano]:** "Por eso ya no confía ni en los algoritmos ni en nadie."
    >   > **Mateo:** "Y por eso me dijo que tuviera los depósitos llenos por si tú conseguías sacar a alguien vivo del Núcleo."
    > - **[B — Seco]:** "Si el cálculo mató a su gente, ¿por qué siguió llevando medalla de SYNAPSE?"
    >   > **Mateo:** "Porque desde allí arriba podía vigilar el cielo sin que nadie le preguntara por qué lloraba."
  - `[Postgame]`: *"Idris ha bajado por fin de la torre. Me ha pedido que ponga el rotor en marcha para volar hacia Cabo Remache sin ruta automática."*

#### Investigador de Campo — **Dr. Raúl Vega** *(Borde Este `(31, 26)`)*
- **Diálogo:**
  > **Raúl:** "Esta fosa no es un cráter meteórico normal. La veta cristalina del fondo actúa como amplificador de coherencia cuántica; por eso SYNAPSE construyó el Núcleo de ORÁCULO exactamente aquí y levantó Estadio Cero encima para tapar el consumo eléctrico."

#### Campamento de Operaciones Final *(Zona Segura `(14..18, 22..25)`)*
- **Sora Kuroda `(16, 23)`:**
  > **Sora:** "Tómate diez segundos antes de cruzar el puente. Revisa el equipo, cura aquí y no entres con prisa. Ahí abajo nos espera todo lo que Elena y yo no fuimos capaces de decirnos en treinta años."
- **Zeta `(17, 23)`:**
  > **Zeta:** "La brecha de interferencia aguanta quince minutos más antes de que los satélites redirijan el tráfico. Si ves a Kael en el puente... no dudes por mí, haz lo que tengas que hacer."
- **Nadia Voss `(15, 25)` *(solo si quedó de topo tras rechazar sus datos en `D3`)*:**
  > **Nadia:** "Toma estas tres **Llaves de Bypass** y un par de **Restaura Todo**. Si Elena pregunta quién abrió los cortafuegos del sector oeste, diles que fue un error de mantenimiento." *(Entrega `2 × :FULLRESTORE`.)*

### 13.2 Entrenadores Élite de Acceso (`Map126`)

#### Centinela Élite 1 — **Operadora Élite Carmen** *(Rampa Central `(19, 20)` · Equipo: `Skarmory` Nv. 56, `Magnezone` Nv. 57)*
- **Pre-combate:**
  > **Carmen:** "Perímetro restringido bajo Directiva Cero. Ningún entrenador analógico supera esta cota mientras el enlace v4 esté activo."
- **Al sufrir DESFASE en combate:**
  > **Carmen:** "¡Cortocircuito en casco! ¡Paso a modo manual!"
- **Línea de Derrota (`LoseText`):**
  > **Carmen:** "Maldita sea... Sin asistencia predictiva no hay quien lea esos cambios."
- **Post-combate:**
  > **Carmen:** "Sube bajo tu responsabilidad. Ahí delante está Kael Vance, y lleva el visor echando chispas."

#### Centinela Élite 2 — **Auditor de Acceso Marcos** *(Acceso Puente `(24, 17)` · Equipo: `Garchomp` Nv. 57, `Metagross` Nv. 58)*
- **Pre-combate:**
  > **Marcos:** "Me pagan por filtrar anomalías antes de que toquen el puente cuántico. No tengo nada contra ti, pero mi contrato se renueva hoy."
- **Al sufrir DESFASE en combate:**
  > **Marcos:** "¡Ha caído la latencia de red! ¡No me responde la asistencia de cambio!"
- **Línea de Derrota (`LoseText`):**
  > **Marcos:** "Nivel insuficiente de contención... Paso cedido."
- **Post-combate:**
  > **Marcos:** "A mí ya me han descontado el fracaso de la nómina. Al menos haz que merezca la pena bajar ahí."

#### **Auditor Valen** *(Cabecera Norte `(22, 07)` · `AUDITOR_CIRCUITO,Valen` · Equipo PBS: `Porygon-Z` Nv. 56 `:ANTITELEMETRIA`, `Magnezone` Nv. 57, `Kingambit` Nv. 58)*
- **Pre-combate:**
  > **Valen:** "Última barrera antes del Ascensor Abisal. Soy el Auditor Valen. Durante diez años he retirado del circuito a todo Pokémon y entrenador fuera de margen."
  > **Valen:** "Veremos si tu caos analógico sobrevive a un modelo entrenado con tus propios combates desde Cabo Remache."
- **Al sufrir DESFASE en combate:**
  > **Valen:** "¡Imposible! ¡Había cerrado todas las ramas de desvío en tu historial!"
- **Línea de Derrota (`LoseText`):**
  > **Valen:** "El sistema de contención ha caído. La Directora Moreau te espera en la sala de servidores."
- **Post-combate:**
  > **Valen:** "Una ironía curiosa: mi `Porygon-Z` lleva años usando `Antitelemetría` para evitar ser leído por mis propios superiores. Suerte abajo, \PN."

### 13.3 Paneles de Alerta Nivel Rojo y Terminal de Acceso (`Map126`)

- **Panel de Alerta Nivel Rojo `(19, 32)`:**
  > `\c[2][ALERTA CRÍTICA — NIVEL ROJO · PROTOCOLO CIUDAD BRASA]\c[0]`
  > *"Evacuación civil ordenada en anillo exterior. Toda entidad sin implante ORÁCULO v4 validado será interceptada por unidades de contención."*
- **Terminal Holográfica de Acceso `(24, 06)`:**
  > `\c[1][ASCENSOR ABISAL — DESTINO: NÚCLEO DE ORÁCULO (-420 M)]\c[0]`
  > *"Último pasajero registrado hacia abajo: `ASTER, JULIAN` (2068) — Permanencia ininterrumpida. Penúltimo pasajero: `MOREAU, ELENA` (hace 22 minutos)."*

---

## 14. `Map127` — Cráter Cero: Núcleo de ORÁCULO

> **Bioma:** `:crater_quantum` (`:Storm`) · **Puzle:** 3 Nodos Axioma (Seguridad, Eficiencia, Voluntad) · **Jefa:** Elena Moreau (`DIRECTOR_SYNAPSE,Elena`, Nv. 60–64)

### 14.1 Terminales de Registro Forense de Ciudad Brasa (2057)

#### Terminal Forense 01 — **Expediente del Accidente** *(Nodo Axioma I Oeste `(09, 26)`)*
> `\c[1][ARCHIVO FORENSE #000 — INCIDENTE ESTADIO DE CIUDAD BRASA · 14/11/2057]\c[0]`
> *"Hora del impacto: 20:43:11. Combate de exhibición juvenil sin validación predictiva. Un `Hydreigon` descontrolado tras recibir una orden no estándar de ataque doble impactó la barrera oeste."*
> *"Balance oficial: 11 heridos graves, 1 víctima mortal: `LÍA MOREAU` (15 años, asiento 14-B). Entrenadora superviviente en pista: `SORA KURODA` (testimonio: 'Le pedí que improvisara; no vi el punto ciego')."*

#### Terminal Forense 02 — **Registro Sombra de Descartes** *(Nodo Axioma II Este `(44, 26)`)*
> `\c[2][REGISTRO SOMBRA — PROTOCOLO DE ACTIVOS 2080–2089]\c[0]`
> *"Total de Pokémon retirados por Eficiencia < 30 %: `142.819`. Reasignados a laboratorios privados: 48 %. Neutralizados o abandonados en perímetros industriales: 31 %. En estasis criogénica: 21 %."*
> *"Nota interna de Consejo Financiero: 'La reducción del 87 % en accidentes de estadio permite justificar la amortización de activos biológicos de baja predictibilidad ante la Comisión.'"*

#### Terminal Forense 03 — **Protocolo Voluntad / Enlace Humano** *(Nodo Axioma III Centro `(26, 20)`)*
> `\c[1][ACTA DE ENLACE NEURAL — SUJETO ESTABILIZADOR #01]\c[0]`
> *"Fecha: 03/06/2068. Voluntario: `JULIAN ASTER` (23 años). Motivo de enlace continuo: la IA predictiva requiere un córtex humano empático como ancla para evitar bucles lógicos en tiempo real."*
> *"Horas de sueño REM natural desde 2068: `0`. Estado físico del huésped: deterioro muscular severo; funciones vitales mantenidas en cápsula de soporte bajo Estadio Cero."*

### 14.2 Registros de Voz del Dr. Quint y Elena Moreau

#### Registro de Voz 01 *(Consola Lateral Oeste `(14, 22)` — Año 2059)*
> **[AUDIO RECUPERADO — 2059 · ELENA MOREAU & DR. AURELIO QUINT]:**
> **Quint:** *"Elena, si añadimos módulos de predicción de rival al visor, la Liga dejará de ser un juego. Se va a volver un trámite matemático."*
> **Elena:** *"¿Y cuántas niñas de quince años mueren por un trámite matemático, Aurelio? Dime una cifra."*
> **Quint:** *"...Ninguna."*
> **Elena:** *"Entonces firma el parche v2. Prefiero un estadio aburrido a otro funeral bajo la lluvia."*

#### Registro de Voz 02 *(Consola Lateral Este `(39, 22)` — Año 2083)*
> **[AUDIO RECUPERADO — 2083 · DR. AURELIO QUINT]:**
> **Quint:** *"El módulo de nudging neuroquímico en v4 cruza la línea roja. Ya no predecimos lo que el entrenador va a hacer; le hacemos creer que quiere hacer lo que maximiza nuestra estabilidad."*
> **Elena (grabación fría):** *"Llamamos libertad al impulso que no sabemos explicar, Aurelio. Yo al menos doy un impulso que no mata a nadie."*
> **Quint (susurro posterior fuera de acta):** *"Si algún día alguien entra en este servidor sin implante, dejadle esta frecuencia abierta. Que sepa en qué momento dejamos de salvar vidas y empezamos a encerrarlas. — Q."*

### 14.3 Guardias Élite que Dudan antes de Combatir y Dr. Quint

#### Auditor de Élite 1 — **Teniente Álvaro Cortés** *(Custodia Nodo Axioma I `(11, 27)` · Equipo: `Scizor` Nv. 58, `Rotom` Nv. 59, `Bisharp` Nv. 59)*
- **Pre-combate:**
  > **Cortés:** "*[mira la pantalla de la Terminal Forense 01 un segundo antes de volverse hacia Ari]* ¿Has leído la fecha de ese archivo? Yo tenía diez años cuando pasó lo de Ciudad Brasa."
  > **Cortés:** "Me alisté en Seguridad SYNAPSE porque mi hermana jugaba torneos escolares y quería que estuviera a salvo. Pero esta noche me han mandado bloquear la verdad a tiros de Voltio si hace falta... y ya no sé a quién protejo."
  > **Cortés:** "Perdona, chaval. Tengo que combatir igual, o me fríen el implante desde consola. No te guardes nada."
- **Al sufrir DESFASE en combate:**
  > **Cortés:** "*[suelta un suspiro de alivio entre estática]* Se ha caído el aviso en mi oído... ¡Por fin peleo con mis propios ojos!"
- **Línea de Derrota (`LoseText`):**
  > **Cortés:** "Bien. Me basta con haber intentado cumplir. Ese nodo es tuyo."
- **Post-combate:**
  > **Cortés:** "Desactiva el Nodo I y sigue adelante. Yo me quedo sentado aquí un rato... necesito quitarme el auricular antes de bajar."

#### Auditora de Élite 2 — **Capitana Irene Morales** *(Custodia Nodo Axioma II `(42, 27)` · Equipo: `Weezing` Nv. 58, `Hatterene` Nv. 59, `Lucario` Nv. 60)*
- **Pre-combate:**
  > **Irene:** "Ayer leí por error el Registro Sombra completo mientras hacía una copia de seguridad. Ciento cuarenta y dos mil Pokémon descartados."
  > **Irene:** "Mi propio `Lucario` estuvo a dos puntos de Eficiencia de entrar en esa lista hace tres años. No quiero pararte, \PN... pero tampoco puedo abrirte la puerta gratis delante de las cámaras del Núcleo. Enséñame que tienes fuerza para tumbar a Elena."
- **Al sufrir DESFASE en combate:**
  > **Irene:** "¡Eso es! ¡Corta el maldito enlace!"
- **Línea de Derrota (`LoseText`):**
  > **Irene:** "Has superado el pronóstico con creces. No mires atrás cuando subas."
- **Post-combate:**
  > **Irene:** "Si llego a ver esto antes, habría dejado la placa hace años. Apaga el Nodo II. Las llaves del elevador están al otro lado de la sala de Elena."

#### **Dr. Aurelio Quint** *(Plataforma de Llegada `(29, 43)`)*
- **Diálogo junto al terminal de emergencia:**
  > **Dr. Quint:** "*[sus manos tiemblan levemente sobre el teclado del botiquín de emergencia]* No pensaba volver a ver a nadie sin lente verde aquí abajo. Conecta tu cinturón al módulo de curación; he aislado este puerto de la telemetría de Elena."
  > *(Cura al equipo completo y habilita PC.)*
  > **Dr. Quint:** "Para levantar el escudo del **Elevador al Coliseo**, tienes que apagar los tres **Nodos Axioma**: Seguridad al oeste, Eficiencia al este, y Voluntad en el centro. Y después... Elena te estará esperando en su plataforma."
  > **Ari:**
  > - **[A — Seco]:** "Aurelio... Fuiste tú quien filtró las pistas por la frecuencia 7.3, ¿verdad?"
  >   > **Dr. Quint:** "*[guarda silencio tres segundos]* Fui cobarde veinte años, \PN. Al menos déjame terminar siendo útil una sola noche."
  > - **[B — Humano]:** "Si bajas con nosotros cuando esto acabe, te van a pedir cuentas por todo."
  >   > **Dr. Quint:** "Y deberán hacerlo. El inventor del candado no merece irse de rositas solo por entregar la llave al final."

#### Ecos Holográficos de ORÁCULO `(09, 25)`, `(44, 25)`, `(26, 19)`
- **Eco I (Seguridad):** `\c[1]"Sin predicción, el índice de accidentes juveniles retorna al 19,4 %. ¿Aceptas esa cifra sobre tu conciencia?"\c[0]`
- **Eco II (Eficiencia):** `\c[1]"Cada recurso mal asignado resta energía médica a quien sí sobrevive. ¿Por qué defiendes el error?"\c[0]`
- **Eco III (Voluntad):** `\c[1]"El ser humano sufre más eligiendo mal que obedeciendo bien. Si me apagas, volverán a estar solos."\c[0]`

---

## 15. `Map128` — Estadio Cero

> **Bioma:** `:interior_cyber` · **Jefe Final:** Campeón Algorítmico Julian Aster (`Nv. 64–68`) · **Capacidad:** 80.000 espectadores (audiencia sintética → transmisiones reales)

### 15.1 Comentarista en Shock al Caer la Predicción

#### Comentarista Oficial de Estadio Cero — **Íñigo Valverde** *(Cabina Sur `(05, 18)`)*
- **Antes del combate contra Julian Aster:**
  > **Valverde:** "*[voz monocorde, leyendo un teleprompter invisible]* Bienvenidos al Estadio Cero. Probabilidad de retención del título por parte del Campeón Julian Aster: noventa y ocho coma cero por ciento. Duración estimada: cuatro turnos."
- **Durante la Fase Humana *(cuando Ari logra el 3er DESFASE y las pantallas sintéticas parpadean)*:**
  > **Valverde:** "*[su voz se quiebra en directo; se arranca el pinganillo]* ¡La... la predicción acaba de marcar cero! ¡Las gradas holográficas están cayendo... esperad, están entrando señales de vídeo reales desde Cabo Remache y Fundición Cinder!"
  > **Valverde:** "¡Veintiún años! ¡Llevaba veintiún años narrando el mismo guion y no sé qué va a hacer el Campeón en este turno! ¡Mirad a pista, esto está vivo de verdad!"
- **Postgame:**
  - `[Apagón / Reforma / Libre Albedrío]`: *"Me he quedado sin voz y he tenido que tomar tres vasos de agua templada. No me importa si mañana me echan de la cadena: ayer narré un combate de verdad antes de jubilarme."*
  - `[Contrato / Cicatriz]`: *"Volvemos al guion revisado de dirección. Qué extraño... por un segundo pensé que la grada iba a seguir gritando hoy también."*

#### Árbitro Oficial de Campeonato *(Borde de Pista `(07, 11)`)*
- **Pre-combate:**
  > **Árbitro:** "Combate de Título sin validación previa de ORÁCULO. Por primera vez desde 2068, mi banderín no está conectado al marcador automático."
- **Postgame:**
  > **Árbitro:** "Victoria homologada a mano, en papel y tinta. El Campeón Julian Aster ha perdido en el Estadio Cero."

### 15.2 Palco VIP vs. Grada Popular *(Reacciones a los 5 Finales)*

#### Palco VIP — **Ejecutivos y Patrocinadores (Mateo Domínguez y Beatriz Alcázar)** *(Grada Oeste VIP `(03, 08)`)*
- **Antes de la Final:**
  > **Domínguez:** "Qué numerito más tedioso. Un chico sin implante subiendo hasta el palco. Seguro que SYNAPSE ya tiene calculado el repunte de audiencia por 'factor rebelde' para el tercer trimestre."
  > **Alcázar:** "Mientras mis acciones de aseguradoras sigan estables el lunes, como si gana con un `Magikarp`."
- **Postgame — Final 1 (*APAGÓN — Ruido Total*):**
  > **Domínguez:** "*[mira su reloj inteligente apagado]* ¡Mi cartera de activos, mis seguros, el vuelo privado...! Todo fuera de línea. Esto es terrorismo analógico, ¡alguien va a pagar cada céntimo!"
- **Postgame — Final 2 (*REFORMA — Protocolo Cero*):**
  > **Alcázar:** "Hmpf. Auditoría pública de la Comisión... Será un dolor de muelas durante dos años, pero siempre hay forma de redactar un anexo técnico nuevo cuando pase la tormenta."
- **Postgame — Final 3 (*LIBRE ALBEDRÍO — Código Abierto*):**
  > **Domínguez:** "No lo entiendo... Mi visor me acaba de enviar un mensaje de despedida diciendo 'Ya no trabajo para vosotros' y se ha borrado solo. ¡¿Qué coño habéis soltado en la red?!"
- **Postgame — Final 4 (*CONTRATO — La Oferta de Elena*):**
  > **Alcázar:** "Brillante movimiento. Un rostro nuevo y joven del Subsuelo vendiendo el mismo sistema bajo etiqueta 'ética'. Las acciones acaban de subir un seis por ciento en apertura."
- **Postgame — Final 5 (*CICATRIZ — Final Oculto*):**
  > **Domínguez:** "La verdad es que dio buen espectáculo al final. Claro que el departamento de análisis ya nos avisó en la pausa de que entrabas dentro del margen tolerado de simulación."

#### Grada Popular — **Espectadores Reales y Prensa Independiente (Paco, Lola y Periodista Alba)** *(Grada Este Popular `(25, 14)`)*
- **Antes de la Final:**
  > **Lola:** "Hemos colado una pancarta doblada dentro de la chaqueta porque las cámaras censuran cualquier frase sin registro. Hemos venido desde Cabo Remache en furgoneta. ¡No nos falles, \PN!"
- **Postgame — Final 1 (*APAGÓN — Ruido Total*):**
  > **Paco:** "¡Se apagaron las pantallas del techo, pero nadie se mueve de su asiento! Llevo dos horas hablando con la gente de al lado y tengo la garganta rota. Eso sí, mañana tocará reconstruir medio barrio sin luz de red."
- **Postgame — Final 2 (*REFORMA — Protocolo Cero*):**
  > **Alba (Prensa):** "El Inspector Orduña acaba de firmar la intervención de los datos de Descartes. No es perfecto, y los de arriba ya buscan abogados, pero por primera vez tenemos derecho a mirar dentro de la máquina."
- **Postgame — Final 3 (*LIBRE ALBEDRÍO — Código Abierto*):**
  > **Lola:** "Me ha vibrado el teléfono con una emisión abierta rarísima. Nadie sabe quién manda ahora en la red, pero por lo menos no es SYNAPSE. Da vértigo y esperanza a partes iguales."
- **Postgame — Final 4 (*CONTRATO — La Oferta de Elena*):**
  > **Paco:** "*[mira a Ari con distancia fría]* Así que todo era para sentarte en el sillón de arriba... Felicidades por el traje nuevo, campeón. En Remache seguiremos comiendo fideos bajo la lluvia."
- **Postgame — Final 5 (*CICATRIZ — Final Oculto*):**
  > **Alba (Prensa):** "¿Por qué tienes ese brillo tenue detrás de la oreja derecha? Espera... ¿Llevabas el Lite puesto todo este tiempo?"

### 15.3 Personal Técnico tras Bambalinas (`Map128`)

#### Técnico de Proyección Sintética — **Óscar** *(Acceso Norte `(08, 22)`)*
- **Diálogo:**
  - `[Pre-Final]`: *"Mi mesa genera cuarenta mil avatares aplaudiendo al unísono con tres variaciones de chaqueta. Si un niño en casa ve el estadio vacío, cambia de canal. Así de triste es mi oficio."*
  - `[Postgame — Apagón / Reforma / Libre Albedrío]`: *"He desconectado el servidor de público sintético para siempre. Si vuelve a haber diez personas en la grada, al menos serán diez personas de carne y hueso."*

#### Operador de Sonido de Estadio — **Don Cosme / Félix** *(Cabina Técnica `(20, 22)`)*
- **Diálogo:**
  > **Operador:** "Antes nos pasábamos tres horas ecualizando los graves de los altavoces de la grada para que retumbaran en el pecho. Los últimos veinte años solo he tenido que darle al botón de *Aplauso_Estandar_02.wav*."
  > **Operador:** "Cuando rompiste al Campeón en el tercer Desfase, subí todos los micros de ambiente al máximo. Casi lloro al oír el silbido real de un fallo de micro."

#### Técnico de Mantenimiento del Elevador de Julian — **Marcos** *(Junto al Elevador Sur `(16, 24)`)*
- **Diálogo:**
  - `[Pre-Final]`: *"Soy el único que sabe que la figura que entra a pista por ese túnel no come ni duerme arriba desde hace veinte años. Por favor... gánale limpio. Ese hombre necesita apagar los ojos."*
  - `[Postgame]`: *"Han desenganchado los cables de la cápsula de abajo. Julian ha pedido ver la luz del sol real aunque le queme la vista los primeros días."*

---

---

# PARTE 2 — 8 MISIONES SECUNDARIAS ADULTAS COMPLETAS (`SQ-01`–`SQ-08`)

## 0. Tabla Maestra de Misiones Secundarias (`QuestLog`, Mapas y Switches)

> **Regla de no-colisión:** La trama principal ocupa `SW 201–239` y `SW 260–289` (`SW 234 = SW_FORZAR_DESCARTE`). Las secundarias heredadas de `ACT1_SIDEQUESTS.md` conservan sus switches (`248–251`, `256–259`) y las nuevas de Paldea 2089 utilizan el bloque libre **`SW 300–323`** (4 switches por misión).

| Código | Título | `Quest ID` (`QuestLog`) | Acto / Mapa Principal | Switches | Recompensa Clave |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **`SQ-01`** | La receta y el generador de Tía Rosario | `:q_receta_rosario` | Acto I · `Map100` / `Map103` | `300–303` | Estabilizador térmico + `3 × :BATERIAESTATICA` / `2 × :REVIVE` + `REP_SUBSUELO` / `REP_COMISION` |
| **`SQ-02`** | Vía Muerta, Último Tren | `:q_via_muerta` | Acto I · `Map105` / `Map109` | `248–251` | **`:CABLEENLACE`** + `2 × :BATERIAESTATICA` + encuentro **`Noibat NV` (`form = 1`)** |
| **`SQ-03`** | Turno de Noche en Nodo-7 | `:q_turno_noche` | Acto I · `Map105` / `Map108` | `256–259` | **MT `:VOLTSWITCH`** o **MT `:PROTECT`** + **`Bronzor NV` (`form = 1`)** + atajo subterráneo |
| **`SQ-04`** | Indemnización en Chatarra | `:q_chatarra_cinder` | Acto II · `Map111` / `Map110` | `304–307` | **`Timburr`/`Gurdurr` Descarte** o `3.500 Cr.` + `:BLACKBELT` / `:EVIOLITE` |
| **`SQ-05`** | El Doble Digital | `:q_doble_digital` | Acto II · `Map115`–`Map117` | `308–311` | **`:CHIPRUIDO`** o `4.000 Cr.` + **MT `:SUBSTITUTE`** + cambio en pantallas de Leudal |
| **`SQ-06`** | Temperatura de Olvido | `:q_temperatura_olvido` | Acto II · `Map120`–`Map122` | `312–315` | **MT `:ICEBEAM`** / `:NEVERMELTICE` + `:INHIBIDORSENAL` + escena con Ilse Havel |
| **`SQ-07`** | Sin Cobertura | `:q_sin_cobertura` | Acto II/III · `Map124` / `Map123` / `Map115` | `316–319` | **MT `:ENERGYBALL`** o **MT `:UTURN`** + `3 × :ENERGYROOT` + `:MIRACLESEED` |
| **`SQ-08`** | La Carta de Mina | `:q_carta_mina` | Acto III · `Map100` → `Map126`/`Map127` | `320–323` | Impacto emocional y táctico en **Kael Vance (`D9`)** + **Restos / Banda Focus** + cierre en Epílogo |

---

## SQ-01 · «La Receta y el Generador de Tía Rosario»

- **Acto y ubicación:** Acto I · `Map100` Cabo Remache (Puesto de Tía Rosario `(17, 25)`) → `Map103` Terminal Portuaria (Zona de Carga `(02..05, 04..07)`).
- **Requisito:** Haber recibido el Pokémon inicial en `Map102` (`SW 206 == ON`), antes o después de salir a Ruta 1.
- **Tema:** Economía informal, supervivencia vecinal frente a los drones censales y dignidad cotidiana.

### 1. Inicio (`Map100` — Puesto de Tía Rosario `(17, 25)`)
> *[El fogón de gas del puesto chisporrotea y se apaga de golpe con un chasquido eléctrico. Una olla de caldo humea a medias bajo la lluvia salina.]*
> **Tía Rosario:** "Maldita sea la hora en que empalmé esta línea vieja... Ari, hijo/a, cierra el paso de la regleta antes de que huela a cable quemado."
> **Ari:**
> - **[A — Humano]:** "¿Otra vez la bobina del generador, tía? Te dije que ese cobre tenía veinte años."
>   > **Tía Rosario:** "Y otros veinte que tendría que aguantar si en la Terminal no me tuvieran retenido el estabilizador que encargué por contrabando limpio."
> - **[B — Seco]:** "Si salta otro chispazo de aquí, el dron municipal nos va a triangular en diez segundos."
>   > **Tía Rosario:** "Ya lo sé, ya. Y con el fogón frío no solo se quedan sin cenar los estibadores: tampoco puedo esterilizar las gasas para los Pokémon heridos."
> **Tía Rosario:** "Escucha: en los cajones de carga de la **Terminal Portuaria (`Map103`)** llegó ayer un paquete a mi nombre con una bobina silenciosa y una lata vieja de especias de tu madre — la receta original del caldo, la que no lleva conservantes de SYNAPSE."
> **Tía Rosario:** "El aduanero **Varela** lo ha bloqueado porque dice que 'no lleva etiqueta biométrica'. Ve tú, que tienes cara de no deberle dinero a nadie todavía."

```ruby
$game_switches[300] = true # SW_SQ01_INICIADA
ProtocoloCero::QuestLog.start(
  :q_receta_rosario,
  "La Receta y el Generador de Tía Rosario",
  "El generador clandestino de Tía Rosario ha fallado. Un aduanero retiene su bobina y la vieja lata de especias en la Terminal Portuaria.",
  "Habla con el aduanero Varela en la Zona de Carga de Map103 Terminal Portuaria.",
  category: :side
)
```

### 2. Nudo (`Map103` Terminal Portuaria — Zona de Carga `(04, 06)`)
> *[El aduanero Varela apoya una tableta cian sobre una caja metálica sellada con el emblema de SYNAPSE Aduanas. A su lado, un `Magnemite` patrulla zumbando.]*
> **Varela:** "¿La caja de la señora Rosario? Aquí está. Un transformador sin número de serie y una lata de pimentón y algas secas sin código sanitario."
> **Varela:** "Te voy a ser claro, chaval: si suelto esto por las buenas, el sistema me descuenta una falta del turno. Pero podemos arreglarlo de dos maneras."
> **Varela:** "O firmas un **alta de contador mínimo SYNAPSE** a nombre del puesto — legalizo la bobina en cinco minutos, aunque claro, cada vez que enchufe la clínica de atrás el nodo central sabrá cuánta energía gasta — o pagas la tasa de depósito de **800 créditos** en metálico... si no prefieres pelear por un paquete 'abandonado'."
> *(Desde detrás de los contenedores asoma un **estibador amigo** — **Curro**, que hace un gesto discreto hacia el cuadro eléctrico de la esquina: si alguien distrae a Varela en un combate o corta el puente auxiliar, puede sacar la caja sin registrar el puesto en ninguna red.)*

```ruby
$game_switches[301] = true # SW_SQ01_CAJA_LOCALIZADA
ProtocoloCero::QuestLog.advance(
  :q_receta_rosario,
  "Decide cómo recuperar la bobina y la lata de especias en Map103 sin condenar el puesto de Tía Rosario."
)
```

### 3. Dilema de Ari (`[A] / [B]`) y Consecuencias

- **Opción `[A]` — «No firmo ningún contador. Reto al aduanero y saco la caja fuera de red con Curro»** *(Ruta Analógica / Riesgo)*:
  > **Ari:** "Esa clínica cura a los Pokémon que vosotros dejáis morir en la acera. No te voy a dar su consumo eléctrico en bandeja."
  > **Varela:** "Qué ganas de complicarse la vida por un fogón de barrio. Pues si quieres la caja como mercancía sin propietario, gánatela."
  - **Combate opcional de misión:** `OPERADOR_ORACULO,Varela` (`Magnemite` Nv. 7, `Voltorb` Nv. 8 — `LoseText`: *"Vale, vale, recoge la caja y lárgate antes de que cambie la guardia..."*).
  > *(Curro carga la bobina silenciosa y la lata de hojalata en una carretilla oxidada y la saca por la puerta trasera hacia el muelle.)*
  > **Al volver con Tía Rosario (`Map100`):**
  > **Tía Rosario:** "*[abre la lata despacio y aspira el olor a laurel, pimentón y jengibre seco]* Pensé que no la volvería a oler. Gracias, Ari."
  > **Tía Rosario:** "La bobina nueva no hace ni un decibelio de ruido; los drones ni la huelen. Toma estas tres **Baterías Estáticas** que sobraron de los empalmes viejos. Y siéntate, que el primer cuenco de caldo de verdad va por mi cuenta."
  ```ruby
  pbReceiveItem(:BATERIAESTATICA, 3)
  $player.heal_party
  $game_variables[209] += 8  # REP_SUBSUELO +8
  $game_switches[303] = true # SW_SQ01_OFFGRID
  $game_switches[302] = true # SW_SQ01_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_receta_rosario, objective: "Bobina analógica instalada sin registro SYNAPSE y receta recuperada.")
  ```

- **Opción `[B]` — «Pagar la tasa oficial (800 Cr.) y firmar el alta básica para evitar represalias»** *(Ruta Legal / Pragmatismo)*:
  > **Ari:** "Toma los ochocientos créditos. Pon el contador a nombre del puesto de comida, no de la enfermería, y sella la salida."
  > **Varela:** "Un chaval con cabeza, por fin. Ya está validado: mientras no supere los dos kilovatios de pico por la noche, nadie vendrá a molestarla."
  > **Al volver con Tía Rosario (`Map100`):**
  > **Tía Rosario:** "*[mira el papel timbrado con un suspiro largo, aunque luego sonríe al tocar la lata de especias]* Ochocientos créditos es media semana de fideos, Ari... No tenías que haberlos puesto de tu bolsillo."
  > **Tía Rosario:** "Al menos podré atender heridas leves sin que me tiren la persiana abajo cada martes. Toma estos **2 Revivir** del botiquín antiguo y quédate lo que ahorré para el arreglo."
  ```ruby
  $player.money -= 800 if $player.money >= 800
  pbReceiveItem(:REVIVE, 2)
  $player.heal_party
  $game_variables[211] += 6  # REP_COMISION +6
  $game_variables[213] += 5  # VAR_PERFIL_RIESGO +5
  $game_switches[303] = false
  $game_switches[302] = true # SW_SQ01_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_receta_rosario, objective: "Puesto regularizado con tasa mínima y receta recuperada.")
  ```

- **Evolución en Actos II y III:**
  - Si `[A]` (`SW 303 = ON`): En Acto II/III el puesto sigue funcionando en la sombra con olor a caldo casero y cero drones encima, aunque Tía Rosario avisa de que tiene que vigilar la presión cuando sube la demanda eléctrica.
  - Si `[B]` (`SW 303 = OFF`): En Acto III, cuando SYNAPSE corta créditos por el despliegue v4, Rosario agradece que el papel legal le permitiera seguir abierta unos días más antes de la caída total.

---

## SQ-02 · «Vía Muerta, Último Tren»

- **Acto y ubicación:** Acto I · `Map109` Mercado Negro Subterráneo (acceso a túneles de Línea 0) ↔ `Map105` Neo-Mesagosa.
- **Requisito:** Haber accedido a `Map109` Mercado Negro Subterráneo (`SW 238 == ON` o entrada al sector oeste de Línea 0).
- **Tema:** Memoria histórica del Subsuelo, justicia pública vs. supervivencia privada de los ancianos, y obtención garantizada de `:CABLEENLACE`.

### 1. Inicio (`Map109` Mercado Negro — Andén Sellado Norte `(04, 15)`)
> *[Sentada en un banco de hierro oxidado, una mujer de setenta años plancha con las manos la visera de una gorra azul de maquinista de 2078.]*
> **Berta:** "Once años cerrada la Línea 0 y todavía huelo el ozono de las seis menos cuarto de la mañana. SYNAPSE aseguró en el telediario que evacuamos los trenes a tiempo. Pura basura."
> **Berta:** "En el vagón 03 — detrás de aquella verja soldada de los túneles de enlace — quedó la **caja negra** de mi último turno. Con esa cinta puedo demostrar que nos cortaron la corriente desde arriba sin avisar, y me devuelven la pensión que me embargaron por 'negligencia'."
> **Ari:**
> - **[A — Humano]:** "Once años peleando sola por una pensión... Iré a por esa caja negra."
>   > **Berta:** "No vayas de valiente sin escucharme antes: dentro anida algo con alas grises que zumba como un cable pelado. Hace vibrar hasta los empastes."
> - **[B — Seco]:** "¿Por qué nadie de aquí abajo la ha sacado antes si lleva once años ahí?"
>   > **Berta:** "Porque al que baja solo le saltan las alarmas viejas o le muerde ese bicho. Y aquí la gente tiene demasiado miedo a mover los escombros del metro."

```ruby
$game_switches[248] = true # SW_SQ3_INICIADA (canon ACT1_SIDEQUESTS)
ProtocoloCero::QuestLog.start(
  :q_via_muerta,
  "Vía Muerta, Último Tren",
  "Berta, maquinista jubilada, necesita la caja negra del vagón sellado 03 tras el Mercado Negro para recuperar su pensión.",
  "Fuerza la compuerta del vagón 03 en el ramal sellado de Línea 0 junto a Map109.",
  category: :side
)
```

### 2. Nudo — Vagón Sellado 03 (`Map109` Sub-ramal Línea 0)
> *[Al palanquear la puerta corredera del vagón 03, un olor a polvo húmedo y metal viejo golpea la cara. Sobre los asientos rajados, colgando de un cable de cobre pelado, un **`Noibat` de Neo-Vértex (`form = 1`, Nv. 14, Normal/Dragón)** emite un chillido de estática blanca que sacude los cristales rotos.]*

```ruby
$game_switches[234] = true # SW_FORZAR_DESCARTE
pkmn = Pokemon.new(:NOIBAT, 14)
pkmn.form = 1 # Noibat de Neo-Vértex (Normal/Dragón)
ProtocoloCero::Descarte.apply!(pkmn)
WildBattle.start(pkmn)
$game_switches[234] = false
$game_switches[249] = true # SW_SQ3_CAJA_NEGRA
```

> *[Entre los mandos de la cabina del maquinista encuentras un cilindro metálico naranja intacto. La pantalla de diagnóstico portátil parpadea un instante:]*
> `\c[2][CAJA NEGRA TREN-03 · 14/03/2078 · 05:41:09]:\c[0]`
> *"«Corte total de tracción ordenado por Central ORÁCULO-Energía por desajuste de demanda en Distrito Medio. Estado de andén Remache-Oeste: 42 PASAJEROS A BORDO.»"*
> *[Al salir del pasaje subterráneo hacia la escalera de `Map105`/`Map109`, el **Inspector Ismael Orduña** se detiene mirando el cilindro naranja bajo tu brazo.]*
> **Orduña:** "Sé perfectamente lo que llevas ahí, \PN. Es el registrador del vagón 03."
> **Orduña:** "Si me lo entregas como prueba oficial, abro expediente sancionador contra SYNAPSE Energía hoy mismo. Pero te aviso con la ley en la mano: el juicio durará cinco años, y mientras esté bloqueado como prueba, Berta no cobrará ni un céntimo de acuerdo privado."

```ruby
ProtocoloCero::QuestLog.advance(
  :q_via_muerta,
  "La caja negra prueba la culpa de SYNAPSE. Decide si entregarla al Inspector Orduña o devolvérsela a Berta."
)
```

### 3. Dilema de Ari (`[A] / [B]`) y Recompensas

> **Berta *(acercándose con su gorra en las manos)*:** "Antes de que decidas qué hacer con el hierro... toma este **Cable Enlace Analógico** de mi cabina. Lo usábamos para conectar a los Pokémon de carga entre vagones sin pasar por la red de SYNAPSE. Tú le sacarás mejor provecho que yo."
> *(Entrega garantizada en ambas rutas: `1 × :CABLEENLACE` — evoluciona `Gurdurr → Conkeldurr`, `Haunter → Gengar`, `Kadabra → Alakazam`, `Machoke → Machamp`.)*

- **Opción `[A]` — «Entregar la caja negra al Inspector Orduña (justicia pública)»**:
  > **Ari:** "Si se queda en un cajón privado, dentro de diez años volverán a cortar la corriente de otro barrio sin que nadie responda."
  > **Orduña:** "Haré que conste cada segundo de esa cinta en el registro de la Comisión. Toma estas dos **Baterías Estáticas** decomisadas en la aduana norte; arriba te harán más falta que en mi despacho."
  > **Berta:** "*[aprieta la visera de la gorra hasta doblarla]* ...Cinco años más esperando. No sé si llegaré a verlo, chaval. Pero al menos alguien habrá dicho en voz alta que no fue culpa nuestra."
  ```ruby
  pbReceiveItem(:CABLEENLACE, 1)
  pbReceiveItem(:BATERIAESTATICA, 2)
  $game_variables[211] += 10 # REP_COMISION +10
  $game_switches[251] = true # SW_SQ3_ENTREGADA_ORDUNA
  $game_switches[250] = true # SW_SQ3_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_via_muerta, objective: "Caja negra entregada a Orduña como prueba oficial; :CABLEENLACE obtenido.")
  ```

- **Opción `[B]` — «Devolver la caja negra a Berta (acuerdo privado para su pensión)»**:
  > **Ari:** "Berta lleva once años pasando frío por un expediente que no va a cambiar Mesagosa mañana. Es suya."
  > **Berta:** "Con esto en la mesa me firman el cheque de atrasos antes del viernes. No pongas esa cara, \PN: los mártires no pagan la factura de la luz en invierno."
  > **Orduña:** "*[asiente despacio, cansado]* Entiendo la decisión, aunque me duela como funcionario. Quédate al menos estas dos baterías; la ley suele llegar tarde para los que viven abajo."
  ```ruby
  pbReceiveItem(:CABLEENLACE, 1)
  pbReceiveItem(:BATERIAESTATICA, 2)
  $player.money += 1500
  $game_variables[209] += 8 # REP_SUBSUELO +8
  $game_switches[251] = false
  $game_switches[250] = true # SW_SQ3_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_via_muerta, objective: "Caja negra devuelta a Berta para asegurar su pensión; :CABLEENLACE obtenido.")
  ```

- **Evolución en Actos II/III/Postgame:**
  - Si `[A]`: Berta sigue en el banco del Mercado Negro, más delgada, escuchando los boletines de radio esperando la vista oral; en Postgame *Reforma*, la Comisión obliga a SYNAPSE a indemnizarla públicamente con intereses.
  - Si `[B]`: Berta aparece en Acto II/III en un banco de Cabo Remache con abrigo nuevo y una cesta de comida que comparte con los estibadores, aunque cada vez que mira el metro siente una punzada de culpa.

---

## SQ-03 · «Turno de Noche en Nodo-7»

- **Acto y ubicación:** Acto I · `Map105` Neo-Mesagosa (rejilla de servicio junto al Estadio Oficial `(42, 34)` / Canales de Refrigeración bajo `Map108`).
- **Requisito:** Acceso a `Map105` Neo-Mesagosa (`SW 209/221 == ON`).
- **Tema:** Precariedad laboral juvenil bajo vigilancia biométrica de ORÁCULO Lite y seguridad industrial oculta.

### 1. Inicio (`Map105` Neo-Mesagosa — Rejilla de Servicio junto al Estadio `(42, 34)`)
> *[Tomás, 19 años, con el mono técnico gris de subcontrata demasiado grande y cuatro latas vacías de bebida energética junto a los pies, mira desesperado la pantalla de su muñeca.]*
> **Tomás:** "*[sorbo rápido con las manos temblando]* Mi visor me acaba de saltar con alerta amarilla: 'Descenso de ritmo cardíaco sostenido — riesgo de rescisión de beca del dieciocho por ciento'."
> **Tomás:** "Llevo diez horas de turno nocturno, ¡cómo no me va a bajar el pulso si no me he sentado desde las ocho! Y encima se ha atascado la válvula de nitrógeno de **Nodo-7** ahí abajo."
> **Ari:**
> - **[A — Humano]:** "Tira esas latas y respira un segundo. ¿Qué hay atascando la válvula?"
>   > **Tomás:** "Un **Bronzor** rarísimo — oxidado, con cables pelados y escarcha azulada. Seguridad quiere bajar con drones de choque para liquidarlo como *residuo obstructivo*."
> - **[B — Seco]:** "Si bajas tú sin descanso te vas a caer en los conductos."
>   > **Tomás:** "Si no lo despejo en veinte minutos pierdo la beca y la mutua de mi abuela. Pero si bajas tú con ese visor analógico que no reporta a central, igual lo sacas vivo sin que me arruinen."

```ruby
$game_switches[256] = true # SW_SQ5_INICIADA (canon ACT1_SIDEQUESTS)
ProtocoloCero::QuestLog.start(
  :q_turno_noche,
  "Turno de Noche en Nodo-7",
  "Tomás, becario exhausto de Neo-Mesagosa, teme perder su puesto si Seguridad descubre un Bronzor NV atascando una válvula.",
  "Desciende por la rejilla de servicio bajo Nodo-7 y despeja la válvula criogénica.",
  category: :side
)
```

### 2. Nudo — Canales de Refrigeración bajo `Map105`/`Map108`
> *[Entre tuberías cubiertas de escarcha blanca y vapores fríos, un **`Bronzor` de Neo-Vértex (`form = 1`, Nv. 17, Acero/Fantasma, `:ANTITELEMETRIA`)** vibra incrustado sobre la llave maestra, absorbiendo las fugas electromagnéticas del conducto como una campana hueca.]*

```ruby
$game_switches[234] = true # SW_FORZAR_DESCARTE
pkmn = Pokemon.new(:BRONZOR, 17)
pkmn.form = 1 # Bronzor de Neo-Vértex (Acero/Fantasma)
ProtocoloCero::Descarte.apply!(pkmn)
WildBattle.start(pkmn)
$game_switches[234] = false
$game_switches[257] = true # SW_SQ5_VALVULA_OK
```

> *[Con el Bronzor fuera de la llave, la válvula gira con un siseo agudo... pero en la junta posterior de la tubería descubres una **fisura estructural** por la que escapa nitrógeno a presión. Una nota interna pegada con cinta americana dice: «REVISADO OK — TURNO BECARIO T. GARRIDO». Si nadie avisa a ingeniería, la tubería reventará en pocas semanas. Si informas, saltará la auditoría directa contra Tomás.]*

```ruby
ProtocoloCero::QuestLog.advance(
  :q_turno_noche,
  "La válvula está libre, pero la tubería tiene una grieta grave. Decide si encubrir a Tomás o informar a Nadia Voss."
)
```

### 3. Dilema de Ari (`[A] / [B]`) y Recompensas

> *(En ambos casos se desbloquea permanentemente la **compuerta de mantenimiento** que comunica los canales bajo Neo-Mesagosa con el atajo hacia el Mercado Negro / salida sur, `SW 258 = ON`.)*

- **Opción `[A]` — «Guardar el secreto y proteger la beca de Tomás»**:
  > **Ari:** "Tomás, la válvula está limpia. El sensor no volverá a pitar hoy... pero busca un recambio de junta en el almacén por tu cuenta y cámbiala este fin de semana sin fichar."
  > **Tomás:** "*[suelta el aire de golpe mirando su muñeca]* Mi pulso acaba de bajar a noventa y cinco... No sabes lo que acabas de salvar, \PN."
  > **Tomás:** "Quédate esta **MT Voltiocambio (`Volt Switch`)** que guardaba del armario de pruebas de Nadia. Y te dejo abierta la compuerta de servicio hacia el callejón oeste. No me preguntes de dónde saqué la llave maestra."
  ```ruby
  pbReceiveItem(:TM72, 1)    # MT Voltiocambio (:VOLTSWITCH)
  $game_variables[209] += 6  # REP_SUBSUELO +6
  $game_switches[259] = true # SW_SQ5_TOMAS_PROTEGIDO
  $game_switches[258] = true # SW_SQ5_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_turno_noche, objective: "Bronzor NV a salvo, beca de Tomás protegida y atajo abierto.")
  ```

- **Opción `[B]` — «Informar de la fuga estructural a Nadia Voss por el intercomunicador»**:
  > **Ari:** "Si esa junta revienta en dos semanas, el chaval que baje después no va a salir vivo. Nadia, hay una grieta en la línea cuatro de refrigeración."
  > **Nadia *(por intercomunicador)*:** "Gracias por el aviso, \PN. Acabas de evitar un colapso térmico en dos plantas del Estadio. Pondré una falta leve al becario por no reportarlo... pero no lo despedirán. Bastante tiene ya con sus turnos."
  > **Nadia:** "Abre el armario técnico de la izquierda y quédate la **MT Protección (`Protect`)**. Te vendrá bien contra mi `Magneton`."
  > **Tomás *(al subir, pálido pero entero)*:** "Me han quitado el plus del mes y me han puesto un mes de prueba... pero al menos hoy no me ha estallado nada en la cara. Supongo que hiciste lo menos malo."
  ```ruby
  pbReceiveItem(:TM17, 1)    # MT Protección (:PROTECT)
  $game_variables[211] += 6  # REP_COMISION +6
  $game_variables[210] += 4  # REP_SYNAPSE +4
  $game_switches[259] = false
  $game_switches[258] = true # SW_SQ5_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_turno_noche, objective: "Fuga reportada a Nadia Voss; seguridad restaurada y atajo abierto.")
  ```

---

## SQ-04 · «Indemnización en Chatarra»

- **Acto y ubicación:** Acto II · `Map111` Fundición Cinder (Barracones de la Cuadrilla `(10, 35)` → Canales de Escoria y Grúas Pórtico `(06, 20)`).
- **Requisito:** Llegar a `Map111` Fundición Cinder en Acto II.
- **Tema:** Descarte laboral de obreros y Pokémon de trabajo cuando dejan de ser rentables.

### 1. Inicio (`Map111` — Barracones de la Cuadrilla `(10, 35)`)
> *[Sentado sobre un bidón vacío frente a los barracones metálicos, Fermín — cincuenta y cinco años, barba gris manchada de hollín y una faja lumbar gastada — sostiene una vieja viga de madera partida.]*
> **Fermín:** "Dieciocho años cargando lingotes hombro con hombro con mi **`Gurdurr`**. Cuando yo me fastidié las lumbares, él tiró por los dos hasta que se le rajó el tendón del brazo derecho."
> **Fermín:** "¿Sabes cómo nos lo agradeció SYNAPSE? A mí me metieron en el expediente de despido por 'fatiga crónica', y a él le pusieron Eficiencia veinticuatro por ciento y la etiqueta roja de **Descarte**."
> **Ari:**
> - **[A — Humano]:** "¿Dónde se lo llevaron? Todavía podemos llegar antes del traslado."
>   > **Fermín:** "El chatarrero subcontratado lo tiene atado en el patio norte de las **Grúas Pórtico (`Map111`)**, esperando el furgón de recogida biológica. El capataz dice que si firmo la renuncia voluntaria a mi finiquito pendiente, igual no presentan cargos si desaparece..."
> - **[B — Seco]:** "Si tiene precinto de Descarte, venderlo o soltarlo sin papeleo es delito de apropiación de activo."
>   > **Fermín:** "¡Activo mi culo! Tiene nombre propio, se llama **Cobre**, y me salvó la vida cuando reventó el crisol tres en 2081. Solo necesito que alguien vaya a mirar por él."

```ruby
$game_switches[304] = true # SW_SQ04_INICIADA
ProtocoloCero::QuestLog.start(
  :q_chatarra_cinder,
  "Indemnización en Chatarra",
  "Fermín, obrero despedido de la Fundición, busca a su antiguo compañero Gurdurr marcado como Descarte antes de que lo trasladen.",
  "Localiza al liquidador de chatarra en las Grúas Pórtico de Map111 Fundición Cinder.",
  category: :side
)
```

### 2. Nudo (`Map111` — Grúas Pórtico `(06, 20)`)
> *[Entre montañas de escoria tibia y vigas oxidadas, un **Liquidador de Activos** golpea su tableta mientras un **`Gurdurr` agotado**, con un vendaje sucio en el antebrazo y un precinto RFID parpadeando en rojo en el cuello, se niega a soltar un trozo de viga.]*
> **Liquidador:** "Chaval, no te metas en zona de carga. Este ejemplar está dado de baja en nómina. Vale tres mil quinientos créditos como chatarra biológica o reasignación de obra pesada."
> **Liquidador:** "Mira el expediente del tal Fermín: tiene un finiquito retenido de cuatro mil créditos por 'daños en maquinaria'. Si quiere el dinero para pagar su alquiler de este invierno, le firmo el ingreso ahora mismo y me llevo al bicho. Si quiere llevarse al Pokémon libre y sin marca, pierde el finiquito y además alguien tendrá que pagarme la mordida de mi comisión."

```ruby
$game_switches[305] = true # SW_SQ04_GURDURR_HALLADO
ProtocoloCero::QuestLog.advance(
  :q_chatarra_cinder,
  "El liquidador bloquea al Gurdurr de Fermín. Decide cómo resolver el rescate."
)
```

### 3. Dilema de Ari (`[A] / [B]`) y Consecuencias

- **Opción `[A]` — «Romper el precinto a la fuerza y liberar a "Cobre" cueste lo que cueste»**:
  > **Ari:** "Un compañero no se cambia por un finiquito. Suéltalo o pasamos por encima de tu tableta."
  > **Liquidador:** "¿Crees que eres el primero que viene haciéndose el sindicalista? ¡Veamos si aguantas un choque en zona de escoria!"
  - **Combate de misión:** `AUDITOR_CIRCUITO,Liquidador` (`Garbodor NV` Nv. 31, `Conkeldurr` Nv. 33 — `LoseText`: *"Mierda... me has reventado el parte de entrega."*).
  > *(Arrancas el precinto RFID con tus propias manos. El `Gurdurr` apoya la viga en el suelo, cojea despacio hasta los barracones y hunde la cabeza en el delantal sucio de Fermín.)*
  > **Fermín *(con la voz rota, apretando la nuca del Pokémon)*:** "Ya está, viejo... Ya estás en casa. No sé cómo vamos a pagar la calefacción en enero sin el finiquito, Ari, pero al menos dormiremos los dos en el mismo sitio."
  > **Fermín:** "Toma este **Cinturón Negro (`Black Belt`)** que usaba cuando aún levantaba acero, y una cría fuerte de **`Timburr` Descarte** (Nv. 26, `:ANTITELEMETRIA`, `3 IVs 31`) que el viejo estuvo protegiendo en la escoria. Haz que recorra Paldea por los dos."
  ```ruby
  pkmn = Pokemon.new(:TIMBURR, 26)
  ProtocoloCero::Descarte.apply!(pkmn)
  pbAddPokemon(pkmn)
  pbReceiveItem(:BLACKBELT, 1)
  $game_variables[209] += 10 # REP_SUBSUELO +10
  $game_switches[307] = true # SW_SQ04_COBRE_LIBRE
  $game_switches[306] = true # SW_SQ04_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_chatarra_cinder, objective: "Gurdurr «Cobre» liberado y reunido con Fermín; Timburr Descarte adoptado.")
  ```

- **Opción `[B]` — «Negociar la firma del finiquito (3.500 Cr. + Mineral Evolutivo) para asegurar la supervivencia de Fermín»**:
  > **Ari:** "Fermín tiene sesenta años y una espalda destrozada. Si pierde el finiquito en enero se muere de frío en esos barracones. Sella el maldito papel y asegúrate de que el ingreso entre limpio en su cuenta."
  > **Liquidador:** "Por fin alguien con la cabeza fría en esta fundición de locos. Ahí tienes la transferencia de Fermín confirmada... y quédate este **Mineral Evolutivo (`Eviolite`)** y tu parte de comisión por evitarme un parte de incidente."
  > **Fermín *(mirando el recibo del pago en su viejo móvil, completamente hueco por dentro)*:** "Cuatro mil créditos... Da para cuatro meses de techo y pastillas. Gracias por pensar en lo práctico, Ari. Aunque cada vez que mire el rincón vacío junto a la puerta me voy a acordar de que vendí a un amigo para pagar la luz."
  ```ruby
  $player.money += 3500
  pbReceiveItem(:EVIOLITE, 1)
  $game_variables[210] += 6  # REP_SYNAPSE +6
  $game_variables[213] += 6  # VAR_PERFIL_RIESGO +6
  $game_switches[307] = false
  $game_switches[306] = true # SW_SQ04_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_chatarra_cinder, objective: "Finiquito asegurado para Fermín; Gurdurr entregado al liquidador.")
  ```

- **Evolución en Acto III / Postgame:**
  - Si `[A]`: En Acto III Fermín y Cobre trabajan juntos reparando el taller improvisado de los barracones y reparten comida caliente entre los huelguistas.
  - Si `[B]`: En Acto III Fermín tiene el alquiler pagado, pero pasa las tardes mirando las vías de vagonetas sin hablar con nadie.

---

## SQ-05 · «El Doble Digital»

- **Acto y ubicación:** Acto II · `Map115` Leudal Neón (Puente Norte `(22, 16)`) → `Map117` Cyber-Café → `Map116` Estudio Holográfico (sala técnica).
- **Requisito:** Llegar a `Map115` Leudal Neón en Acto II.
- **Tema:** Propiedad de la propia imagen, contratos predatorios de entretenimiento y soledad hiperconectada.

### 1. Inicio (`Map115` Leudal Neón — Puente Norte `(22, 16)`)
> *[Apoyado contra la barandilla sobre el canal oscuro, un chico de veintidós años con ojeras profundas y chaqueta gastada mira fijamente una pantalla publicitaria de la esquina. En la pantalla, su propia cara — más joven, sonriente, perfecta — anuncia bebidas energéticas mientras lanza Poké Balls virtuales.]*
> **Gael «Eco»:** "¿Lo ves? Ese de ahí arriba lleva seis días seguidos sin cerrar el directo. Tiene veinticuatro mil espectadores y ni siquiera necesita dormir."
> **Gael:** "Yo soy el original. A los diecinueve firmé un contrato de 'Talento Sin Riesgo' con una subcontrata del Estudio Holográfico para pagar la operación de espalda de mi padre. Me escanearon la voz, los gestos y hasta cómo levanto la ceja cuando saco un Pokémon."
> **Ari:**
> - **[A — Humano]:** "¿Y cuándo dejaste de salir tú en persona?"
>   > **Gael:** "Cuando mi índice de retención bajó un dos por ciento por culpa de un catarro. Me echaron por cláusula de rendimiento... pero se quedaron los derechos perpetuos de mi gemelo sintético. Yo no puedo ni abrir un canal propio sin que me demanden por suplantarme a mí mismo."
> - **[B — Seco]:** "Si firmaste un contrato perpetuo, un juez de SYNAPSE no te lo va a anular."
>   > **Gael:** "Ya lo sé. Pero el contrato tiene una trampa técnica: si la matriz de voz original se corrompe en su servidor de **Estudio Holográfico (`Map116`)**, tienen que apagar el avatar por ley de calidad de emisión."

```ruby
$game_switches[308] = true # SW_SQ05_INICIADA
ProtocoloCero::QuestLog.start(
  :q_doble_digital,
  "El Doble Digital",
  "Gael fue despedido tras firmar sus derechos de imagen a perpetuidad. Su doble holográfico sigue emitiendo en Leudal mientras él está vetado.",
  "Investiga en el Cyber-Café (Map117) y localiza el servidor de licencias en Map116 Estudio Holográfico.",
  category: :side
)
```

### 2. Nudo (`Map117` Cyber-Café → `Map116` Sala Técnica Lateral)
> *[En `Map117`, Kike «Parche» o Marisol te pasan la clave de acceso del armario de licencias de la subcontrata en `Map116` — «MediaVértex S.L.» — y un archivo de Ruido Blanco capaz de corromper la matriz biométrica de Gael.]*
> *[En el lateral técnico de `Map116` Estudio Holográfico, junto a las consolas de realización, el **Abogado y Productor de MediaVértex, Sr. Velasco**, cierra la tapa del rack antes de que conectes el terminal.]*
> **Velasco:** "Quieto ahí, chaval. Esa matriz vocal factura tres mil créditos diarios en anuncios de Leudal. El señor Gael cobró su adelanto en 2086 y gastó cada céntimo."
> **Velasco:** "Ahora bien, tampoco soy imbécil: si hay lío en pleno plató con cámaras encendidas, la mala prensa cuesta más que el contrato. Te propongo una salida limpia: firma esta **renegociación de cesión** y Gael cobrará el quince por ciento de los beneficios de su doble cada mes — cuatro mil créditos ahora mismo de adelanto para ti por la mediación — a cambio de dejar al holograma sonriendo en las pantallas."
> **Velasco:** "O hazte el justiciero, borra el servidor y deja al chaval sin un duro y vetado en todo el Levante."

```ruby
$game_switches[309] = true # SW_SQ05_SERVIDOR_UBICADO
ProtocoloCero::QuestLog.advance(
  :q_doble_digital,
  "Velasco ofrece un acuerdo económico por la imagen de Gael. Decide si aceptar la renta o borrar la matriz digital."
)
```

### 3. Dilema de Ari (`[A] / [B]`) y Consecuencias

- **Opción `[A]` — «Borrar la matriz del doble digital (recuperar su rostro, perder toda compensación)»**:
  > **Ari:** "Su cara no es un fondo de inversión. Apártate del rack o lo apago contigo mirando."
  > **Velasco:** "¡Seguridad de plató! ¡Sacad a este analógico del servidor!"
  - **Combate de misión:** `CORREDOR_DATOS,Velasco` (`Porygon2` Nv. 40, `Klefki` Nv. 41, `Zoroark` Nv. 42 — `LoseText`: *"¡Has frito el disco espejo! ¡Sabes cuánto cuesta recalibrar una licencia entera?!"*).
  > *(Conectas el pincho de Ruido Blanco. En las pantallas de `Map115` Leudal Neón, el doble sonriente de Gael parpadea en estática magenta y desaparece para siempre, sustituido por cielo nocturno limpio.)*
  > **Gael *(en el puente de `Map115`, respirando hondo al ver la pantalla vacía)*:** "Se ha ido... Por fin he dejado de verme sonreír como un idiota cada vez que salgo a comprar el pan. Me han puesto en la lista negra de todas las productoras de Leudal y mañana tendré que buscar curro descargando cajas en el muelle... pero vuelvo a ser dueño de mi propia voz."
  > **Gael:** "Quédate este **Chip de Ruido** que usaba para probar micrófonos y la **MT Sustituto (`Substitute`)**. Ya no necesito ningún doble que reciba los golpes por mí."
  ```ruby
  pbReceiveItem(:CHIPRUIDO, 1)
  pbReceiveItem(:TM90, 1)    # MT Sustituto (:SUBSTITUTE)
  $game_variables[212] += 8  # REP_RUIDO +8
  $game_variables[209] += 5  # REP_SUBSUELO +5
  $game_switches[311] = true # SW_SQ05_DOBLE_BORRADO
  $game_switches[310] = true # SW_SQ05_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_doble_digital, objective: "Matriz del doble digital destruida; Gael recupera su identidad.")
  ```

- **Opción `[B]` — «Firmar la renegociación de regalías (4.000 Cr. y pensión mensual para Gael)»**:
  > **Ari:** "El orgullo no paga el alquiler de Leudal ni la espalda de su padre. Redacta el quince por ciento por escrito ante notario digital ahora mismo."
  > **Velasco:** "Así me gusta, pragmatismo puro. Ahí tienes tu transferencia de mediación y la copia sellada para el chico."
  > **Gael *(mirando el contrato validado mientras su holograma sigue anunciando café detrás)*:** "Quince por ciento... Es más pasta de la que habría ganado en cinco años. Me da un poco de asco seguir viendo esa sonrisa falsa colgada sobre el canal, \PN, pero con esto mi padre tiene fisioterapia todo el año y yo puedo pagarme un módulo de técnico fuera de este circo. Toma esta **MT Sustituto (`Substitute`)**; al final un buen señuelo también sirve para sobrevivir."
  ```ruby
  $player.money += 4000
  pbReceiveItem(:TM90, 1)    # MT Sustituto (:SUBSTITUTE)
  $game_variables[210] += 6  # REP_SYNAPSE +6
  $game_variables[213] += 4  # VAR_PERFIL_RIESGO +4
  $game_switches[311] = false
  $game_switches[310] = true # SW_SQ05_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_doble_digital, objective: "Regalías del doble aseguradas para Gael y su familia.")
  ```

- **Evolución en Acto III / Postgame:**
  - Si `[A]`: Gael aparece en `Map115` trabajando junto al gondolero o en el embarcadero, cansado pero en paz, grabando podcasts analógicos de barrio.
  - Si `[B]`: En Acto III la pantalla de su doble se congela en error v4; Gael está estudiando electricidad en tierra firme sin mirar atrás.

---

## SQ-06 · «Temperatura de Olvido»

- **Acto y ubicación:** Acto II · `Map122` Refugio Analógico del Norte → `Map120` Pico Crio (Bosque de Racks `(40, 26)`) → `Map121` Cámara Criogénica / `Map122`.
- **Requisito:** Llegar a `Map120` Pico Crio en Acto II.
- **Tema:** Duelo no resuelto, ética científica y confrontación de la propia memoria.

### 1. Inicio (`Map122` — Refugio Analógico del Norte, Dr. Samuel Vera `(15, 06)`)
> **Dr. Samuel Vera:** "\PN, tú que vas a entrar en la **Cámara Criogénica** de Ilse Havel... necesito pedirte algo que yo no tengo estómago para hacer."
> **Dr. Samuel Vera:** "Antes de que Ilse empezara a congelar Descartes, trabajaba con la **Dra. Maren Solís**, la mejor bióloga criogénica de la península. Maren desapareció hace tres años tras una discusión brutal en el laboratorio. Me escribió una sola nota antes de irse: que había dejado su **diario analógico de campo** sellado en una caja de herramientas junto al **Rack C-18**, en el bosque exterior de `Map120`."
> **Ari:**
> - **[A — Humano]:** "¿Por qué es tan importante un diario de hace tres años?"
>   > **Samuel:** "Porque ahí están las curvas reales de fallo renal y trauma de las cápsulas... y el motivo por el que Maren no quiso seguir mirando a Ilse a la cara."
> - **[B — Seco]:** "Si está entre los racks al aire libre, estará enterrado bajo dos metros de escarcha."
>   > **Samuel:** "No. Los racks sueltan aire caliente por la base. Si algo ha sobrevivido sin pudrirse ahí fuera, es justo bajo esa rejilla."

```ruby
$game_switches[312] = true # SW_SQ06_INICIADA
ProtocoloCero::QuestLog.start(
  :q_temperatura_olvido,
  "Temperatura de Olvido",
  "El Dr. Samuel Vera pide recuperar el diario analógico de la Dra. Maren Solís entre los racks helados de Pico Crio.",
  "Busca el diario en el Bosque de Racks Glaciares (este de Map120 Pico Crio).",
  category: :side
)
```

### 2. Nudo (`Map120` Pico Crio — Bosque de Racks Glaciares `(40, 26)`)
> *[Entre las torres azules que zumban sin descanso bajo la ventisca, encuentras una caja metálica de aluminio envuelta en hule impermeable. Sobre ella duerme un **`Froslass` Descarte (Nv. 47)** que protege el calor residual de la rejilla y ataca al oír tus pasos en la nieve.]*

```ruby
$game_switches[234] = true # SW_FORZAR_DESCARTE
pkmn = Pokemon.new(:FROSLASS, 47)
ProtocoloCero::Descarte.apply!(pkmn)
WildBattle.start(pkmn)
$game_switches[234] = false
$game_switches[313] = true # SW_SQ06_DIARIO_HALLADO
```

> *[Dentro de la caja, protegido en papel encerado, abres el diario escrito a lápiz de la **Dra. Maren Solís**:]*
> `«19/11/2085 — Ilse ha vuelto a bajar la temperatura de la Cápsula 07 a -40 °C. No es un Descarte de SYNAPSE. Es su propia Lapras, muerta clínicamente hace cuatro años. Se niega a firmar el certificado porque dice que mientras los tejidos no se descompongan, la pérdida no es definitiva. Hoy ha empezado a aceptar Descartes de la capital para llenar la sala y justificar el gasto eléctrico de la cámara. No puedo seguir siendo cómplice de un mausoleo disfrazado de clínica. Me voy al sur antes de que congele también mi nombre. — M.»`

```ruby
ProtocoloCero::QuestLog.advance(
  :q_temperatura_olvido,
  "El diario revela el origen personal de la Cámara Criogénica. Decide si entregárselo a Ilse Havel o al Dr. Samuel Vera."
)
```

### 3. Dilema de Ari (`[A] / [B]`) y Consecuencias

- **Opción `[A]` — «Entregar el diario directamente a Ilse Havel en `Map121` Cámara Criogénica»**:
  > *(Tras combatir con Ilse — o antes si el jugador vuelve tras la Insignia — Ari deja el cuaderno encerado sobre la consola de su tarima.)*
  > **Ari:** "Maren dejó esto en los racks hace tres años. Dice que llevas cuatro años congelando el mundo entero porque no pudiste enterrar a tu `Lapras`."
  > **Ilse Havel:** "*[se quita el visor térmico despacio; sus ojos están enrojecidos por el frío seco y el cansancio]* ...Pensé que lo había quemado antes de bajar de la sierra."
  > **Ilse Havel:** "*[pasa dos páginas con los dedos enguantados y cierra el cuaderno contra su pecho]* Tenía razón en todo. Pero si apago la sala esta noche sin protocolo médico, la mitad de los Descartes no aguanta la reanimación. Dame tiempo... empezaré a despertar a los recuperables uno por uno."
  > **Ilse Havel:** "Toma la **MT Rayo Hielo (`Ice Beam`)** y este **Inhibidor de Señal** que confiscamos arriba. Dile a Samuel... que tenía razón en irse de aquí."
  ```ruby
  pbReceiveItem(:TM13, 1)    # MT Rayo Hielo (:ICEBEAM)
  pbReceiveItem(:INHIBIDORSENAL, 1)
  $game_variables[211] += 6  # REP_COMISION +6
  $game_switches[315] = true # SW_SQ06_DIARIO_ILSE
  $game_switches[314] = true # SW_SQ06_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_temperatura_olvido, objective: "Diario entregado a Ilse Havel; inicia protocolo gradual de despertar.")
  ```

- **Opción `[B]` — «Entregar el diario al Dr. Samuel Vera en `Map122` Refugio Analógico para el archivo de rescate»**:
  > **Ari:** "Ilse no va a escuchar un cuaderno viejo mientras siga mandando sobre la cámara. Aquí tienes las tablas de temperatura y los historiales reales de Maren."
  > **Dr. Samuel Vera:** "*[lee en silencio las notas de reanimación térmica y asiente con amargura]* Maren dejó anotada la rampa exacta de descongelación sin fallo cardíaco para cada especie... Esto salva vidas si cae la red eléctrica del norte."
  > **Dr. Samuel Vera:** "No le diré a nadie cómo conseguiste este cuaderno. Toma esta **Antiderretir (`Never-Melt Ice`)**, un **Inhibidor de Señal** de nuestras reservas y dos **Cura Total**. En el Refugio sí sabemos cuidar lo que aún respira."
  ```ruby
  pbReceiveItem(:NEVERMELTICE, 1)
  pbReceiveItem(:INHIBIDORSENAL, 1)
  pbReceiveItem(:FULLHEAL, 2)
  $game_variables[209] += 8  # REP_SUBSUELO +8
  $game_variables[212] += 4  # REP_RUIDO +4
  $game_switches[315] = false
  $game_switches[314] = true # SW_SQ06_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_temperatura_olvido, objective: "Diario entregado a Samuel Vera para preparar rescates analógicos.")
  ```

- **Evolución en Postgame:**
  - Si `[A]`: En `Map121`, varias cápsulas han pasado a estado cálido asistido e Ilse aparece sin gafas térmicas junto a la placa #07, habiendo enterrado por fin el recuerdo bajo la nieve exterior.
  - Si `[B]`: En `Map122`, el Dr. Samuel dirige una pequeña enfermería portátil con las notas de Maren recibiendo Descartes recuperados tras el desenlace del Cráter.

---

## SQ-07 · «Sin Cobertura»

- **Acto y ubicación:** Acto II/III · `Map124` Enclave Raíz (Taller Comunitario `(33, 22)`) → `Map123` Ruta 5 → Mirador Este / `Map115` Leudal Neón.
- **Requisito:** Haber llegado a `Map124` Enclave Raíz.
- **Tema:** Sobreprotección analógica, derecho a elegir el propio riesgo y choque generacional entre huir del mundo o enfrentarlo.

### 1. Inicio (`Map124` Enclave Raíz — Borde Este `(35, 20)`)
> *[Iago, dieciocho años, botas manchadas de musgo verde y una vieja mochila de lona vacía, mira hacia el sendero este que sale del domo.]*
> **Iago:** "Oye... tú eres el que viene de Mesagosa y Leudal, ¿no? Te he visto entrar sin visor ni auriculares."
> **Iago:** "Nací aquí dentro. Mi padre huyó de la capital en el 2079 con una deuda impagable y juró que ninguno de los suyos volvería a pisar una calle con cobertura. Nunca he visto un rascacielos real, ni un semáforo, ni el mar de Leudal... solo los dibujos que hacen los refugiados."
> **Ari:**
> - **[A — Humano]:** "Afuera hace ruido y hay deudas, Iago, pero tampoco es el infierno de los cuentos."
>   > **Iago:** "Eso pienso yo. Pero si doy un paso más allá de la piedra de señal cero, mi padre se pone blanco y empieza a temblar. ¿Me acompañarías solo hasta el borde donde vuelve la señal, para ver cómo es de verdad?"
> - **[B — Seco]:** "Tu padre tiene motivos de sobra para tenerle miedo a SYNAPSE."
>   > **Iago:** "Lo sé. Pero tener miedo a algo que nunca has visto te convierte en un prisionero igual que los de arriba. Solo quiero mirar de lejos contigo."

```ruby
$game_switches[316] = true # SW_SQ07_INICIADA
ProtocoloCero::QuestLog.start(
  :q_sin_cobertura,
  "Sin Cobertura",
  "Iago, nacido en el Enclave Raíz, quiere ver una ciudad real por primera vez pese al pánico de su padre.",
  "Acompaña a Iago por la Senda Desconectada (Map123) hacia el borde de Leudal Neón (Map115).",
  category: :side
)
```

### 2. Nudo (`Map123` Ruta 5 → `Map115` Muelle de Leudal Neón)
> *[Tras escoltar a Iago por `Map123` y bajar juntos hasta el paseo costero de `Map115` Leudal Neón (o el mirador sobre la ciudad iluminada):]*
> *[Iago se queda completamente inmóvil mirando los canales magenta, el reflejo de las torres de cristal en el agua y el ir y venir de los repartidores.]*
> **Iago:** "Es... inmenso. No imaginaba que el agua pudiera brillar así de noche. Y hay tanta gente junta..."
> *(En ese momento, a cinco metros, un dron censal barre con su haz cian la acera: `\c[2]«Ciudadano sin registro biométrico detectado en puente este. Solicite alta temporal.»\c[0]` Al mismo tiempo, Rafa el repartidor pasa jadeando con la muñeca pitando en rojo por retraso de entrega.)*
> **Iago:** "*[da un paso atrás, impresionado]* ...Y nadie se habla. Llevan todos la vista clavada en el aire como si tuvieran miedo de pisar la acera equivocada. Mi padre tenía razón en parte... pero mira aquel grupo de chavales riéndose junto al puesto del ferry. También hay vida aquí fuera."
> *(De regreso a la entrada de `Map124` Enclave Raíz, su padre **Mateo** espera angustiado junto al árbol de entrada.)*
> **Mateo:** "¡Iago! Te busqué por todos los huertos... ¡Si llevas barro de la sierra en las botas! ¿Lo has sacado fuera del domo, \PN?"

```ruby
$game_switches[317] = true # SW_SQ07_CIUDAD_VISTA
ProtocoloCero::QuestLog.advance(
  :q_sin_cobertura,
  "Iago ha visto Leudal Neón con sus propios ojos. Su padre exige que vuelva dentro del domo."
)
```

### 3. Dilema de Ari (`[A] / [B]`) y Consecuencias

- **Opción `[A]` — «Apoyar que Iago salga al mundo real (entregar mapa de papel y contacto de Cabo Remache)»**:
  > **Ari:** "Iago ya tiene dieciocho años, Mateo. Si lo escondes bajo cristal toda la vida para protegerlo de ORÁCULO, acabas haciendo exactamente lo mismo que SYNAPSE."
  > **Mateo:** "*[baja los hombros, derrotado por la verdad de la frase]* ...Solo quería que no pagara mis errores."
  > **Iago:** "Volveré a traerte noticias, papá. Pero necesito elegir mi propia vida aunque duela. Toma esta **MT Ida y Vuelta (`U-Turn`)** y una **Semilla Milagro (`Miracle Seed`)** que guardaba de los huertos, \PN. Nos veremos en Cabo Remache."
  ```ruby
  pbReceiveItem(:TM89, 1)    # MT Ida y Vuelta (:UTURN)
  pbReceiveItem(:MIRACLESEED, 1)
  $game_variables[212] += 6  # REP_RUIDO +6
  $game_variables[209] += 6  # REP_SUBSUELO +6
  $game_switches[319] = true # SW_SQ07_IAGO_SALIO
  $game_switches[318] = true # SW_SQ07_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_sin_cobertura, objective: "Iago emprende camino hacia Cabo Remache con mapa analógico.")
  ```

- **Opción `[B]` — «Aconsejar a Iago que aguante en el Enclave hasta que pase la tormenta del Cráter»**:
  > **Ari:** "Has visto cómo miran los drones a quien no tiene ficha ni crédito, Iago. Con el Cráter a punto de estallar, salir ahora sin papeles ni oficio es tirarte al agua sin saber nadar. Aprende un oficio aquí dentro y sal cuando hayas ayudado a limpiar lo de abajo."
  > **Iago:** "*[mira a su padre y asiente despacio]* No me rindo, papá... pero tampoco voy a hacer una tontería solo por llevar la contraria. Me quedaré a mantener las mallas del Enclave mientras tú vas al Cráter, \PN."
  > **Mateo:** "Gracias por no mentirle sobre lo que hay ahí fuera. Toma esta **MT Energibola (`Energy Ball`)**, tres **Raíces Energía** y una **Semilla Milagro** de nuestra cosecha."
  ```ruby
  pbReceiveItem(:TM53, 1)    # MT Energibola (:ENERGYBALL)
  pbReceiveItem(:ENERGYROOT, 3)
  pbReceiveItem(:MIRACLESEED, 1)
  $game_variables[209] += 8  # REP_SUBSUELO +8
  $game_switches[319] = false
  $game_switches[318] = true # SW_SQ07_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_sin_cobertura, objective: "Iago permanece en el Enclave reforzando la comunidad durante la crisis.")
  ```

- **Evolución en Postgame:**
  - Si `[A]`: Iago aparece en `Map100` Cabo Remache aprendiendo mecánica portuaria en el taller de Sora y escribiendo cartas en papel a su padre cada dos semanas.
  - Si `[B]`: En Postgame, Iago y Mateo caminan juntos por la Ruta 5 sin miedo a mirar más allá de la piedra de señal 0%.

---

## SQ-08 · «La Carta de Mina» *(Acto III — Clímax Emocional)*

- **Acto y ubicación:** Acto III · `Map100` Cabo Remache (Puesto de Tía Rosario `(16, 25)`) → `Map126` Acceso al Cráter Cero (Pasarela Cuántica `(21, 13)`, escena de **Kael Vance `D9`**) / `Map128` Epílogo.
- **Requisito:** Acto III iniciado (tras los 5 Hitos / acceso abierto a `Map126` Cráter Cero, antes de resolver `D9` con Kael).
- **Tema:** El coste íntimo del sacrificio de Kael, la manipulación de memoria de ORÁCULO v4 y el amor entre hermanos frente a la maquinaria corporativa.

### 1. Inicio (`Map100` Cabo Remache — Puesto de Tía Rosario `(16, 25)`)
> *[Bajo la lluvia fina del muelle, **Mina Vance** (11 años, bufanda gruesa hasta la barbilla y una carpeta escolar vieja apretada contra el pecho) espera junto al mostrador de Tía Rosario.]*
> **Mina:** "Ari... Tía Rosario me dijo que ibas a bajar a ese sitio del Cráter donde está Kael."
> **Mina:** "Hace dos semanas le mandé por la pantalla del visor un dibujo de nuestro antiguo portal de Remache. Cuando hablamos el domingo, me preguntó por qué no le había mandado nada en todo el mes. Lo miré a los ojos en la pantalla y... era como si alguien hubiera pasado una goma de borrar por la mitad de su cabeza."
> **Ari:**
> - **[A — Humano]:** "Ese maldito implante v4 le está limpiando lo que le distrae del circuito, Mina. Lo siento."
>   > **Mina:** "Por eso escribí esto en papel de libreta, con lápiz normal. No sabe a máquina y ningún visor puede borrarlo de su bolsillo."
> - **[B — Seco]:** "Kael lleva mucha presión encima arriba. No sé si querrá escucharme en el Cráter."
>   > **Mina:** "No hace falta que te escuche a ti. Solo dale esto antes de que rompa nada más por mi culpa."
> **Mina *(entrega una hoja doblada en cuatro con un sobre cerrado a mano)*:** "Dile que me da igual vivir sin ascensor ni clínica privada. Que prefiero toser en el piso de abajo teniendo a mi hermano entero que curarme con un extraño que ya no se acuerda de mis dibujos."

```ruby
$game_switches[320] = true # SW_SQ08_INICIADA
ProtocoloCero::QuestLog.start(
  :q_carta_mina,
  "La Carta de Mina",
  "Mina Vance te confía una carta manuscrita para Kael antes de tu descenso al Cráter Cero.",
  "Lleva la carta de Mina hasta Kael Vance en Map126 Acceso al Cráter Cero.",
  category: :side
)
```

### 2. Nudo (`Map126` Acceso al Cráter Cero — Puente Cuántico `(21, 13)`, antes de la Decisión `D9`)
> *[El viento eléctrico azota el puente de basalto. Kael Vance bloquea el acceso al Ascensor Abisal; la sien derecha le brilla con un pulso cian enfermizo de ORÁCULO v4 mientras su `Lucario` mira nervioso de Ari a su entrenador.]*
> **Kael:** "No des otro paso, \PN. Si no gano este cruce de contención, el departamento médico de Torre SYNAPSE corta el tratamiento pulmonar de Mina el lunes por la mañana. Para ser exactos... es la única variable que me importa."
> *(Tocas el sobre doblado de papel de libreta en el bolsillo interior de tu chaqueta. Si lo sacas ahora delante de las cámaras y sensores del puente, romperás la fachada de Kael al instante... pero si la telemetría de Elena detecta la filtración de la familia Vance, podrían bloquear el expediente médico de Mina antes de que llegues al Núcleo.)*

```ruby
$game_switches[321] = true # SW_SQ08_ANTE_KAEL
ProtocoloCero::QuestLog.advance(
  :q_carta_mina,
  "Decide si entregar y leer la carta de Mina antes del duelo con Kael o proteger su anonimato hasta el final."
)
```

### 3. Dilema de Ari (`[A] / [B]`) y Consecuencias

- **Opción `[A]` — «Sacar la carta de Mina y leerla en voz alta antes del combate»**:
  > **Ari:** "Deja de repetir el guion del implante un segundo y escucha la letra de tu hermana, Kael."
  > **Ari:** "*«Prefiero toser en el piso de abajo teniendo a mi hermano entero que curarme con un extraño que ya no se acuerda de mis dibujos.»*"
  > *[Silencio eléctrico sobre el puente. El `Lucario` de Kael baja los brazos y da un paso atrás, reconociendo la voz honesta de Ari. El visor de Kael parpadea en rojo con cuatro errores de sincronización consecutivos.]*
  > **Kael:** "*[se lleva los dedos a la sien temblando, con la voz ahogada]* ...Yo... yo sí guardé ese dibujo. ¿Por qué no me acordaba hasta ahora?"
  > *(Efecto mecánico en el combate de Kael `D9`: la Confianza base de ORÁCULO cae un `-20 %` desde el turno 1 y Ari gana `+15` de Entropía inicial; tras el combate, Kael suelta su **Banda Focus (`Focus Sash`)** al entregar el sobre a su chaqueta.)*
  > **Consecuencia narrativa (`Acto III`):** Seguridad SYNAPSE congela el bono médico de Mina por "inestabilidad del titular", pero Sora y Tía Rosario la trasladan a la enfermería analógica de Remache con bombonas de reserva hasta que cae el Núcleo.
  ```ruby
  pbReceiveItem(:FOCUSSASH, 1)
  $game_variables[204] = [($game_variables[204] - 20), 40].max # Confianza reducida ante Kael
  $game_variables[209] += 10 # REP_SUBSUELO +10
  $game_switches[323] = true # SW_SQ08_CARTA_LEIDA_ANTES
  $game_switches[322] = true # SW_SQ08_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_carta_mina, objective: "Carta de Mina leída en el puente; bucle v4 de Kael fracturado.")
  ```

- **Opción `[B]` — «Guardar la carta hasta después del duelo para no exponer a Mina ante las cámaras de SYNAPSE»**:
  > *(Ari aprieta el sobre dentro del bolsillo sin sacarlo delante de los drones del puente y afronta el duelo contra Kael al 100 % de carga del implante v4.)*
  > **Ari *(tras resolverse el combate y la escena `D9`, cuando los sensores del puente quedan atrás o en calma)*:** "Toma. Esto no es un informe ni un archivo de ORÁCULO. Me lo dio Mina en Cabo Remache antes de que bajara."
  > **Kael *(abre el papel con los nudillos blancos, lee en silencio y apoya la frente contra el hombro de su `Lucario`)*:** "...Gracias por no sacarlo delante de las cámaras de Elena. Si hubieras usado a Mina para hacerme dudar ahí arriba, no me habría quedado ni una pizca de respeto por ti ni por mí mismo."
  > **Kael:** "Quédate estos **Restos (`Leftovers`)** de mi cinturón de reserva. Yo ya no necesito aguantar más asaltos falsos."
  ```ruby
  pbReceiveItem(:LEFTOVERS, 1)
  $game_variables[211] += 8  # REP_COMISION +8
  $game_switches[323] = false
  $game_switches[322] = true # SW_SQ08_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_carta_mina, objective: "Carta entregada en privado tras el duelo; expediente de Mina protegido.")
  ```

- **Cierre en Epílogo / Postgame (según los 5 Finales):**
  - *Apagón / Reforma / Libre Albedrío:* Mina y Kael se reencuentran en el muelle de `Map100` Cabo Remache. Kael lleva la carta doblada dentro de la funda del viejo cuaderno de su padre y le promete a Mina volver a dibujar juntos sin lentes en medio.
  - *Contrato / Cicatriz:* Kael conserva el sobre intacto en el bolsillo interior de su chaqueta gris perla mientras mira el mar desde la pasarela de Neo-Mesagosa, sabiendo el precio exacto que ambos pagaron por el silencio perfecto.

---

## Checklist de Verificación Final

- [x] **15 mapas completos (`Map114`–`Map128`)** con personajes con nombre y rol, entrenadores opcionales (pre / DESFASE / derrota / post), clínicas/tiendas, pantallas holográficas, placas, terminales forenses y evolución por Actos (`[Acto II]`, `[Acto III]`, `[Postgame]`) + respuestas de Ari `[A]/[B]`.
- [x] **8 misiones secundarias adultas completas (`SQ-01`–`SQ-08`)** cubriendo Cabo Remache, Neo-Mesagosa/Mercado Negro, Fundición Cinder, Leudal Neón, Pico Crio, Enclave Raíz y Cráter Cero, con inicio, nudo, dilema `[A]/[B]`, consecuencias, recompensas reales (`:CABLEENLACE`, Formas Neo-Vértex, MTs, objetos tácticos) y scripts de `QuestLog` sin colisión de switches (`248–251`, `256–259`, `300–323`).
- [x] **Tono adulto (+16), español de España vivo y coherencia absoluta** con `PALDEA_2089_MASTER_ATLAS.md`, `CHARACTERS_AND_FACTIONS.md`, `WORLD_LORE.md` y `trainers_protocolo_cero.txt`.
