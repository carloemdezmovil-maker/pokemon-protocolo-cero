# 05 · Diálogos de Mundo, NPCs, Entrenadores y Entorno — Sector Sur, Capital y Oeste (`Map100`–`Map113`)

> **Proyecto:** *Pokémon: Protocolo Cero* (Paldea 2089 · Público adulto +16 · Español de España)  
> **Cobertura:** `Map100` a `Map113` (Cabo Remache, Ruta 1, Neo-Mesagosa, Ruta 2 y Fundición Cinder)  
> **Referencias canónicas:** [`PALDEA_2089_MASTER_ATLAS.md`](../world/PALDEA_2089_MASTER_ATLAS.md) · [`CHARACTERS_AND_FACTIONS.md`](../design/CHARACTERS_AND_FACTIONS.md) · [`WORLD_LORE.md`](../design/WORLD_LORE.md) · [`ACT1_CANON_ALIGNMENT.md`](../design/ACT1_CANON_ALIGNMENT.md)

---

## Convenciones del Guion

- **Protagonista (`\PN` / Ari):** Ari tiene voz propia. En los NPCs con mayor carga narrativa se incluyen opciones `[A]` / `[B]` (y ocasionalmente `[C]` cuando el registro de *Ruido* aporta un giro necesario) reflejando los tonos del personaje (*Seco/Pragmático*, *Humano/Empático*, *Ruido/Irónico*).
- **Evolución del mundo por Actos:** Todos los NPCs clave, tiendas, pantallas y objetos ambientales evolucionan en cuatro estados de campaña:
  - **`[Acto I]`**: Inicio hasta obtener la *Insignia Nodo* (`Map108`) y el primer contacto de Elena Moreau.
  - **`[Acto II — tras Insignia Nodo/Fundición]`**: Apertura del Oeste y Levante, ERE en Fundición Cinder, fractura de Kael con ORÁCULO v4 y filtraciones del Registro Descarte.
  - **`[Acto III — Crisis ORÁCULO v4]`**: Despliegue global de ORÁCULO v4, apagones de señal, tensión máxima antes de Cráter Cero (`Map126`–`Map128`).
  - **`[Postgame]`**: Tras la resolución del Núcleo en Estadio Cero (incluye variantes de diálogo según los desenlaces principales: *Apagón*, *Reforma*, *Libre Albedrío* o *Contrato*).
- **Formato de cuadros:** Guiones pensados para lectura limpia en RPG Maker XP / Essentials v21.1 (`\PN` se sustituye por el nombre del jugador; por defecto, **Ari**).

---

## 1. `Map100` — Cabo Remache
- **Sector:** Costa del Estrecho · **Bioma:** `:port_rain` (lluvia salina continua, farolas ámbar sobre hormigón mojado)  
- **Ambiente:** Astillero medio desmantelado, cableado pirata tendido entre azoteas, olor a gasóleo viejo y fideos con soja barata.

### 1.1 Tía Rosario — Puesto de Fideos & Clínica Callejera `(17, 25)`
- **Sprite:** `pc2089_rosario.png` · **Función:** Curación gratuita (`$player.heal_party`) + charla libre.

**[Acto I]**
> **Tía Rosario:** "Pasa por debajo del toldo, \PN, que esa lluvia te cala hasta las costillas. Trae esas Poké Balls, anda, mientras echo otro cazo de caldo."
> *(Efecto de curación analógica: calor de manta eléctrica y pitido breve de un comprobador de pulso casero.)*
> **Tía Rosario:** "Mira cómo ha bajado la marea hoy. Ni un carguero oficial desde el martes. Desde que SYNAPSE centralizó las rutas en Leudal, aquí solo atracan barcazas con piezas que nadie quiere firmar."

**Opciones de Ari:**
- **`[A]` (Seco):** "Mientras siga llegando harina y fideos, el barrio aguanta."
  > **Tía Rosario:** "El barrio aguanta porque nos fiamos unos de otros, hijo/a. El día que aquí también cobren por respirar sin lentilla, cerramos la persiana."
- **`[B]` (Humano):** "¿Cómo llevas la espalda con tanta humedad, tía?"
  > **Tía Rosario:** "Tirando con paracetamol caducado y un Voltorb que me presta algo de calor por las noches. Tú preocúpate de no volver con los nudillos partidos, ¿vale?"

*(Si el jugador delató a Tía Rosario en `D1b` — variante temprana Acto I/II):*
> **Tía Rosario:** *(Sin mirarte a los ojos mientras limpia la barra con un trapo húmedo.)* "Me precintaron el botiquín de atrás ayer por la mañana. Dijeron que era 'competencia desleal sanitaria'. Pero las ollas siguen siendo mías. Si tus Pokémon necesitan descansar, déjalos aquí, fuera de cámara."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Tía Rosario:** "Me ha llegado un rumor desde el Cañón de Cobre... Dicen que en Cinder están echando a cuadrillas enteras porque una máquina dice que tardan dos segundos de más en cerrar una válvula."
> **Tía Rosario:** "Pasa el equipo por el banco térmico. Aquí nadie te va a cobrar copago por tener un Pokémon cansado."

**Opciones de Ari:**
- **`[A]` (Seco):** "Cinder está al límite. En la calle no se habla de otra cosa."
  > **Tía Rosario:** "Pues ten cuidado si bajas por allí. El hambre vuelve valiente a la gente buena... y muy peligrosa a la que manda."
- **`[B]` (Humano):** "Vi el nombre de Mina en un archivo médico. Kael está atrapado hasta el cuello."
  > **Tía Rosario:** *(Deja el cucharón sobre la olla, despacio.)* "Ay, Kael... Ese crío siempre tuvo los hombros demasiado estrechos para cargar con una casa entera. No le odies si puedes evitarlo, \PN. Pero tampoco te dejes pisar."

**[Acto III — Crisis ORÁCULO v4]**
> **Tía Rosario:** "Anoche pasaron tres furgonetas sin matrícula por el dique y dos vecinos se quedaron mirando el faro sin parpadear durante diez minutos. Como si les hubieran bajado el volumen por dentro."
> **Tía Rosario:** "Come algo caliente antes de subir al norte. Si vas a meterte en esa torre de cristal o en el cráter, que no sea con el estómago vacío."

**[Postgame]**
> **Tía Rosario:** *(Si Apagón / Reforma / Libre Albedrío)* "Mira el cielo. Sigue lloviendo porquería salina, no te voy a mentir, pero hoy el puesto ha estado lleno de chavales peleando sin lentillas ni porcentajes. Se gritaban de verdad. Hacía diez años que no oía un grito sano en este muelle."
> *(Si Contrato)* "Sales en las pantallas del centro con traje nuevo, ¿eh, \PN? Aquí abajo sigue oliendo a caldo de raspas y gasóleo. Si algún día te cansas de ser el escaparate de esa señora, tu silla de plástico sigue detrás de la barra."

---

### 1.2 Estibadores del Muelle — Manolo «El Gancho» `(38, 33)` y Carmen «La Grúa» `(41, 24)`
- **Sprite:** `pc2089_ingeniero.png`

#### Manolo «El Gancho» `(38, 33)`
**[Acto I]**
> **Manolo:** "Cuarenta toneladas de acero naval movía yo en 2070 con un Machoke y dos poleas. Ahora viene un dron del tamaño de una cafetera, escanea el contenedor y me manda un SMS diciendo que mi turno ya no es 'rentable'."
> **Manolo:** "Y encima dicen que es por seguridad. Seguridad sería poder pagar la luz sin pedir un microcrédito a SYNAPSE."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Manolo:** "Me dice un primo que curra en Cinder que allí ya ni saludan al entrar: miran el panel del capataz a ver si su nombre sigue en verde. Como en la lotería, pero al revés."

**[Acto III — Crisis ORÁCULO v4]**
> **Manolo:** "Las grúas automáticas se han quedado bloqueadas mirando al norte a las cuatro de la mañana. Nadie las ha tocado. Dicen que es mantenimiento de red. Mis cojones es mantenimiento."

**[Postgame]**
> **Manolo:** "Sin la red predictiva nos ha tocado volver a engrasar los cabrestantes a mano. Tengo las lumbares hechas polvo, chaval... pero hoy he cobrado en efectivo y he mandado a dos aprendices a clase de verdad. Ya era hora."

#### Carmen «La Grúa» `(41, 24)`
**[Acto I]**
> **Carmen:** "Ojo con pisar las líneas amarillas si ves pasar un dron censal. No multan al momento, pero te abren expediente de 'obstrucción logística'. Así perdieron el estadio de barrio en 2088: primero cuatro multas de tráfico, luego cierre por 'baja afluencia'."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Carmen:** "Dicen que tú tumbaste a la de Nodo-7 sin visor. La mitad del turno de noche brindó con cerveza sin alcohol de contrabando cuando salió el clip en Ruido Blanco."

**[Acto III — Crisis ORÁCULO v4]**
> **Carmen:** "Estamos amarrando los contenedores con cadenas de hierro viejas por si se cae la red portuaria y las cerraduras magnéticas sueltan toda la carga al agua."

**[Postgame]**
> **Carmen:** "La mitad de los muelles siguen hechos un cristo, pero al menos ya no nos vigila una cámara cada vez que nos rascamos la oreja. Algo es algo."

---

### 1.3 Jubilado del Astillero — Don Anselmo `(29, 34)`
- **Sprite:** `pc2089_ciudadano_a.png` (sentado junto a un bolardo oxidado mirando el mar)

**[Acto I]**
> **Don Anselmo:** "Antes de que pusieran los paneles grises, desde aquí se oía el rugido del Estadio Municipal los domingos por la tarde. Cuando el viento venía del norte, claro. Un estadio entero aguantando la respiración en un tercer turno..."
> **Don Anselmo:** "Tu padre traía un termo de café solo y siempre discutía con el árbitro por la línea de banda. Luego cerraron el campo, se apagaron los focos y... bueno. Cada uno desapareció por su lado."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Sabes exactamente qué pasó el día que dejó de venir por el puerto?"
  > **Don Anselmo:** "Nadie te va a decir la fecha exacta, \PN. Le vi bajar de una furgoneta con un técnico de la Liga dos semanas después del cierre. Llevaba una carpeta azul bajo el brazo y cara de no haber dormido en tres días. Después... silencio."
- **`[B]` (Humano):** "A veces siento que solo intento demostrar algo a alguien que ya no mira."
  > **Don Anselmo:** "Los padres no desaparecen del todo mientras alguien siga usando sus llaves de tuercas, chaval. Pero no pelees por fantasmas. Pelea por los que aún tienen que cenar esta noche."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Don Anselmo:** "Me contaron que te enfrentaste al chico de los Vance en la plaza. Qué cosas... De pequeños os quitabais los cromos bajo este mismo porche y ahora él lleva un foco azul pegado a la sien."

**[Acto III — Crisis ORÁCULO v4]**
> **Don Anselmo:** "Llevo setenta y tres años viendo llover en el Estrecho, pero nunca había visto el agua tan quieta. Hasta los pájaros saben cuándo va a caer un rayo grande."

**[Postgame]**
> **Don Anselmo:** "Me duele la cadera, el barco que ayudé a botar en el 52 es chatarra... pero esta mañana tres críos han pintado una línea de tiza en el cemento para echar un combate de uno contra uno. Sin relojes. Sin apuestas. Me he quedado a verlo entero."

---

### 1.4 Adolescente con Visor Pirata — Nando `(25, 29)`
- **Sprite:** `pc2089_corredor.png`

**[Acto I]**
> **Nando:** "Tío, no me hables muy rápido que me parpadea el ojo izquierdo... Me pillé un ORÁCULO Lite pirata en un callejón por ciento veinte créditos. El que me lo vendió juró que tenía las mismas cuotas que el oficial."
> **Nando:** "Lleva desde ayer proyectándome anuncios de seguros dentales encima de las gaviotas y me dice que Rosario tiene un 84% de probabilidades de tirarme una zapatilla si piso su alfombra."

**Opciones de Ari:**
- **`[A]` (Seco):** "Quítate esa basura antes de que te fría el nervio óptico."
  > **Nando:** "Ya, ya, eso dice mi madre. Pero es que si no llevas nada en el ojo, en el instituto te miran como si todavía pagaras con monedas de cobre."
- **`[B]` (Ruido):** "¿Y qué porcentaje me da a mí tu cacharro?"
  > **Nando:** "Espera que enfoque... *'Error de formato. Posible deuda pendiente.'* Hostia, tío, eres un bug andante. Qué guapo."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Nando:** "Me lo quité hace tres días en el taller de Sora. Me dejó una marca roja en el párpado que pica como un demonio, pero por fin veo el mar de color oscuro en vez de con etiquetas de precio."

**[Acto III — Crisis ORÁCULO v4]**
> **Nando:** "Menos mal que me arranqué el cacharro pirata a tiempo. Un colega de clase que sí llevaba el oficial lleva desde ayer repitiendo rutas de autobús en su cabeza como si estuviera colgado de un hilo."

**[Postgame]**
> **Nando:** "He empezado a entrenar un Shinx sin mirar tablas de daño. El primer combate me barrieron en cuatro turnos, pero joder... qué subidón cuando aciertas un movimiento por puro instinto."

---

### 1.5 Madre Preocupada por su Alquiler — Marisol `(14, 21)`
- **Sprite:** `pc2089_ciudadano_b.png`

**[Acto I]**
> **Marisol:** "Mira la notificación que me ha llegado al burofax digital: *'Su bloque ha descendido a Categoría Térmica D por baja densidad de usuarios ORÁCULO activos. Revisión de renta: +18%.'*"
> **Marisol:** "Nos suben el alquiler porque no queremos meternos una lentilla suya en el ojo. ¿A ti esto te parece normal, \PN?"

**Opciones de Ari:**
- **`[A]` (Seco):** "Es extorsión legal. Nadie la firma porque lleva el sello del Ayuntamiento."
  > **Marisol:** "Exacto. Y si protestas en la ventanilla te atiende un holograma con sonrisa de anuncio que te deriva a un formulario roto."
- **`[B]` (Humano):** "Si necesitas ayuda con las bolsas o con la mudanza, avisa a Rosario y bajo."
  > **Marisol:** "Gracias, cariño. Con gente como tú y tu tía no nos echan tan fácil. Aunque el techo siga goteando."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Marisol:** "Mi marido ha vuelto de la fábrica de componentes con media jornada menos. Dice que la máquina de asignación ahora premia a los que 'sonríen en línea' durante la pausa del café. Nos hemos vuelto todos locos."

**[Acto III — Crisis ORÁCULO v4]**
> **Marisol:** "Tengo las maletas hechas en el pasillo, por si salta la luz y hay que bajar al refugio del puerto. Con el niño pequeño no me fío de las puertas electrónicas del portal."

**[Postgame]**
> **Marisol:** "Ayer vino un inspector de la Comisión —uno de carne y hueso, no un dron— y congeló la subida abusiva del bloque. No nos va a devolver los años de susto, pero al menos este mes llegamos."

---

### 1.6 Pescador Analógico — Curro «El Escamón» `(32, 36)`
- **Sprite:** `pc2089_mercader.png` (sentado en el muelle sur con caña de fibra real)

**[Acto I]**
> **Curro:** "Shhh... No hagas ruido con la suela, que hoy pican sin sonar. Llevo una caña de fibra de vidrio del año de la pera y plomo de verdad. Nada de sonares acústicos."
> **Curro:** "Los barcos de SYNAPSE meten un barrido ultrasónico cada hora y dejan a los Chinchou atontados flotando panza arriba. Luego dicen en la tele que 'la fauna marina se adapta al progreso'."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Se puede pescar algo decente todavía en este agua?"
  > **Curro:** "Si sabes dónde no cae el vertido ácido de las cuatro de la tarde, sí. Aunque más de una vez he sacado un Trubbish envuelto en cables de fibra óptica."
- **`[B]` (Humano):** "¿Llevas toda la vida echando el sedal desde este mismo bolardo?"
  > **Curro:** "Desde que tenía diez años y el agua olía a sal y no a ácido de batería. Me quedaré aquí hasta que me saque el viento, muchacho."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Curro:** "Hoy han bajado aguas rojizas por la corriente del oeste. Eso viene de los colectores de Fundición Cinder cuando purgan las calderas. Ni las gaviotas bajan."

**[Acto III — Crisis ORÁCULO v4]**
> **Curro:** "El agua está demasiado quieta, ¿sabes? Ni una ola de resaca. Cuando el mar calla así, es que algo muy gordo está vibrando tierra adentro."

**[Postgame]**
> **Curro:** "Mira ese Wingull bajando en picado. Llevaba meses sin verlos cazar cerca del espigón. Igual el viejo charco todavía tiene arreglo."

---

### 1.7 Vecino «Limpio» — Álvaro `(22, 28)`
- **Sprite:** `pc2089_ciudadano_a.png`

**[Acto I]**
> **Álvaro:** "Sinceramente, no entiendo esa manía de ir por ahí 'a pelo'. Yo me puse el ORÁCULO Lite hace seis meses y me ahorré un cuatro por ciento en el recibo del agua y prioridad en el ambulatorio."
> **Álvaro:** "¿Que leen mis hábitos de compra? Pues mejor, así me recomiendan el café que me gusta antes de que se me acabe. La privacidad es un lujo de nostálgicos, amigo."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Álvaro:** "Oye... ¿tú notas que la gente con implante está más rara últimamente? A veces me descubro entrando en tiendas a las que no pensaba ir. Será publicidad subliminal, ¿no?"

**[Acto III — Crisis ORÁCULO v4]**
> **Álvaro:** *(Se frota la sien con los ojos muy abiertos.)* "Me... me está pitando el ojo desde las siete de la mañana. Quiero apagar las notificaciones y el menú no responde. ¿Cómo se quita esto?"

**[Postgame]**
> **Álvaro:** *(Si Apagón / Reforma)* "Me pasé dos días con dolor de cabeza brutal cuando cayó la red. Ahora voy con gafas de sol por la calle para descansar la vista. Ya no me parece tan barato el cuatro por ciento del agua..."
> *(Si Contrato)* "Bueno, al menos la actualización nueva no da pinchazos en la sien. Supongo que todo vuelve a la normalidad, ¿verdad?"

---

### 1.8 Corredor Analógico «Brais» `(09, 17)`
- **Sprite:** `pc2089_corredor.png`

**[Acto I — antes de encontrarse en El Relé]**
> **Brais:** "Oye, tú eres el repartidor que va al taller de la vieja Kuroda, ¿no? No te fíes solo de la fuerza bruta si subes a la capital."
> **Brais:** "Arriba los combates duran cuatro turnos porque los dos entrenadores hacen exactamente lo que el algoritmo manda. Si quieres sobrevivir en la Liga Analógica, aprende a fallar a propósito cuando el otro espera que aciertes. Nos vemos abajo, en El Relé."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Brais:** "Me crucé con tu combate en la pantalla pirata del mercado. Qué manera de descolocar al personal. Si sigues así, los de las corbatas de Neo-Mesagosa van a tener que cambiar el reglamento."

**[Acto III — Crisis ORÁCULO v4]**
> **Brais:** "He vuelto a Remache a ayudar a montar barricadas de cobre por si los drones bajan a requisar Pokémon sin registro. Aquí no entra ni una furgoneta de Activos y Bienestar."

**[Postgame]**
> **Brais:** "Vamos a reabrir una liguilla semanal en el dique norte. Sin puntos de eficiencia, sin cámaras. Solo un árbitro con silbato y cerveza fría para el que gane. Apúntate cuando quieras."

---

### 1.9 Chatarrero del Muelle / Tienda Portátil — Paco «Cobre» `(12, 32)`
- **Sprite:** `pc2089_mercader.png` · **Función:** Tienda básica del puerto (`Poké Ball`, `Poción`, `Antídoto`, `Repelente` / en Acto II añade `Super Ball` y `Superpoción`).

**[Acto I]**
> **Paco «Cobre»:** "¿Qué buscas, chaval? Aquí tengo Poké Balls reacondicionadas —sin chip de rastreo, les quito el diodo con un soldador antes de venderlas— y pociones de lote sobrante. No es barato como la tienda de SYNAPSE, pero nadie sabrá dónde las compraste."
> *(Abre menú de tienda; al cerrar:)*
> **Paco «Cobre»:** "Si pescas algún Descarte por los contenedores, no lo dejes tirado. O lo entrenas tú o se lo acercas a Sora. Los chatarreros de la capital ya no los curan: los venden por piezas."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Paco «Cobre»:** "Me están llegando cajas enteras de piezas quemadas desde el Cañón de Cobre. Los mineros venden hasta los cascos para pagar las deudas del mes. He metido Super Balls en el carro por si subes hacia el oeste."

**[Acto III — Crisis ORÁCULO v4]**
> **Paco «Cobre»:** "Hoy no acepto tarjetas biométricas ni transferencias con validación. Solo créditos físicos en mano o trueque de cobre. Si se cae la red central, quiero poder comer mañana."

**[Postgame]**
> **Paco «Cobre»:** "Dicen que en la capital están desmontando los arcos de escaneo. A mí me da igual: mientras la gente siga rompiendo cosas y necesitando cinta aislante, Paco sigue abierto."

---

### 1.10 Hacker Vigía — Lúa «Estática» `(05, 29)`
- **Sprite:** `pc2089_hacker.png`

**[Acto I]**
> **Lúa:** "Desde este espigón cojo la frecuencia de los drones antes de que doblen el faro. Si el LED de la lente va en cian, es barrido rutinario; si cambia a rojo, alguien ha saltado una valla o ha usado un inhibidor sin permiso."
> **Lúa:** "Zeta dice que tú no tienes registro biométrico. Cuídalo. En 2089 ser invisible vale más que diez mil créditos en el banco."

**[Acto II / III / Postgame]**
> **[Acto II]:** "He interceptado paquetes de datos saliendo de la clínica hacia Neo-Mesagosa. No solo miran a los Pokémon, \PN: están midiendo quién sube la voz en el barrio."
> **[Acto III]:** "Mi receptor está saturado. Todo el espectro huele a v4. Es como escuchar una radio en mitad de una tormenta eléctrica."
> **[Postgame]:** "El ruido de fondo ha bajado por primera vez en tres años. No sé qué habéis tocado allá arriba, pero gracias por devolvernos el silencio."

---

### 1.11 Drones Censales SYNAPSE ×2 `(20, 14)` y `(34, 22)`
- **Sprite:** `pc2089_dron.png`

> **Dron Norte `[Acto I]`:** `\c[1]SECTOR REMACHE. Índice de adopción ORÁCULO Lite: 34,2 %. Anomalía de conectividad detectada. Mantenga visibles sus identificadores.`\c[0]
> **Dron Muelle `[Acto I]`:** `\c[1]Marea ácida prevista a las 17:40. Se recomienda resguardo de activos Pokémon en cápsulas homologadas SYNAPSE.`\c[0]
> **Drones `[Acto II]`:** `\c[1]Atención: cualquier combate no homologado en vía pública será catalogado como alteración del orden y falta de seguridad.`\c[0]
> **Drones `[Acto III]`:** `\c[2]PROTOCOLO DE SINCRONIZACIÓN v4 ACTIVO. Permanezca en su domicilio si experimenta desorientación sináptica.`\c[0]
> **Drones `[Postgame]`:** *(En Apagón/Reforma, yace apagado en el suelo o gira lento con la lente rota:)* `Sin enlace con servidor central. Modo de patrulla municipal básico.`

---

### 1.12 Carteles, Tablón y Monumento Oxidado (`Map100`)
- **Tablón de anuncios junto al puesto de Rosario:**
  > **Tablón `[Acto I]`:** *Carteles grapados unos encima de otros: «SE BUSCAN OPERARIOS SIN ANTECEDENTES PARA LIMPIEZA DE PLACAS EN AUTOVÍA SOLAR (pago por horas, sin seguro)» / «KAEL VANCE: EMBAJADOR OFICIAL DEL CIRCUITO EN REMACHE» (alguien le ha pintado un bigote cian con rotulador) / «AVISO: PROHIBIDO EL PASO A MENORES SIN VISOR AL MUELLE DE CARGA».*
  > **Tablón `[Acto II]`:** *Sobre los papeles viejos hay un pasquín impreso en papel reciclado gris: «¿CUÁNTO VALE TU POKÉMON PARA UNA ASEGURADORA? PREGUNTA POR EL ÍNDICE DE EFICIENCIA.»*
  > **Tablón `[Acto III]`:** *Arrancado casi por la mitad. Solo queda una nota escrita a mano con bolígrafo azul: «Si se corta la red, reunión en el Taller Kuroda al anochecer. Traed pilas.»*
  > **Tablón `[Postgame]`:** *Un cartel nuevo escrito con tiza sobre madera: «SÁBADO 19:00 — PRIMER TORNEO DE BARRIO SIN VISORES. PREMIO: 20 KILOS DE HARINA Y UN CABLE ENLACE.»*
- **Monumento oxidado del espigón:**
  > *Una hélice de bronce corroída por el salitre sobre un pedestal de hormigón descascarillado. La placa dice: «A LA FLOTA PESQUERA DEL ESTRECHO (1984–2059). EL MAR SIEMPRE DEVUELVE LO QUE NO SE OLVIDA.» Alguien ha rayado debajo con una navaja: «O lo convierte en chatarra.»*
- **Faro Analógico `(44, 34)`:**
  > *Un faro bajo de chapa remachada. Su lámpara de halógeno real gira con un chirrido rítmico cada seis segundos, ignorando por completo la red satelital.*
- **Rótulo de «TALLER KURODA» `(27, 21)`:**
  > *Neón ámbar medio fundido sobre una nave de chapa recubierta de malla de cobre. «TALLER KURODA — REPARACIONES ANALÓGICAS. PROHIBIDO ENTRAR CON LENTILLAS ACTIVAS.»*

---

## 2. `Map101` — Casa de Ari
- **Sector:** Cabo Remache (Piso sobre el puesto de fideos) · **Bioma:** `:interior_cyber` (luz tungsteno doméstica suave, lluvia golpeando el cristal)

### 2.1 Cama de Ari `(03, 04)`
> **[Acto I]:** *Colchón fino sobre bastidor de acero reciclado. Huele a humedad de mar y detergente barato. ¿Descansar un poco?* (Cura al equipo en casa.)  
> **[Acto II]:** *Las sábanas siguen frías incluso por la tarde. Últimamente te cuesta dormir sin escuchar el zumbido de la plaza de Neo-Mesagosa en los oídos.*  
> **[Acto III]:** *Cada vez que cierras los ojos te preguntas si Kael todavía recuerda cómo sonaba el mar antes de ponerse ese implante.*  
> **[Postgame]:** *Por primera vez en meses no te despierta la alarma de ningún boletín corporativo. Solo el golpeteo de la lluvia contra la chapa.*

### 2.2 Escritorio con Viejo Cuaderno Táctico y PC Analógico `(06..08, 03)`
- **Cuaderno táctico (encima del escritorio):**
  > **[Acto I]:** *Un cuaderno de tapas negras con anillas dobladas. Contiene apuntes tuyos de combates callejeros, tablas de tipos escritas a lápiz y una página entera con garabatos de cuando Kael y tú inventabais estrategias con piedras en la playa.*  
  > **[Acto II]:** *Has añadido al margen anotaciones sobre el Umbral de Desfase y los turnos muertos de Nadia Voss. La letra te sale más apretada que al principio.*  
  > **[Acto III]:** *En la última página libre hay tres nombres rodeados con tinta: Elena, Kael, Julian. Debajo solo has escrito: «¿Quién decide cuando nadie mira?»*  
  > **[Postgame]:** *El cuaderno está lleno hasta la contraportada. Queda hueco justo para una línea más.*
- **Carta de deuda sobre la esquina:**
  > *«NOTIFICACIÓN DE CRÉDITO EDUCATIVO Y LICENCIA: 48.200 Cr. — VENCIMIENTO AUTOMÁTICO APLAZADO POR INSOLVENCIA DEL TITULAR.»*
- **PC Analógico:** *(Acceso al almacenamiento/configuración sin telemetría.)*

### 2.3 Consola Rota `(junto al escritorio / cama)`
> *Una consola portátil de 2074 con la carcasa quemada por un pico de tensión. Un cartucho de combate clásico sigue atascado en la ranura porque la batería interna se hinchó. No tiene módem ni conexión a la nube: lo que guardabas ahí se quedó congelado a los diez años.*

### 2.4 Ventana con Lluvia Ácida `(pared norte)`
> **[Acto I]:** *Gotas espesas resbalan por el vidrio rayado, dejando surcos opacos. Abajo, el toldo naranja de Tía Rosario tiembla bajo el viento y un dron cruza la calle como un farolillo enfermo.*  
> **[Acto II]:** *A lo lejos, tras las grúas del puerto, se distingue el resplandor azulado de Neo-Mesagosa filtrándose entre las nubes bajas. Ya no parece tan lejano como el mes pasado.*  
> **[Acto III]:** *El cielo del norte tiene un brillo eléctrico raro, violeta y frío, como un monitor a punto de estallar. Incluso el ruido de la lluvia suena distinto.*  
> **[Postgame]:** *El cristal sigue manchado por años de lluvia salina, pero las torres del norte ya no parecen una jaula mirando hacia abajo.*

### 2.5 Televisor CRT con 3 Emisiones Cambiantes por Acto `(12, 03)`
*(Al interactuar, permite cambiar entre los 3 canales disponibles del momento o muestra los 3 en secuencia.)*

**[Acto I — 3 emisiones]**
1. **Canal 1 · SYNAPSE 24h:** *"El Campeón Algorítmico Julian Aster encadena su combate oficial número 412 sin desviación estadística. La Directora Elena Moreau declara: 'La seguridad no es aburrida cuando protege vidas'."*
2. **Canal 2 · TeleTienda ORÁCULO Lite:** *"¿Cansado de perder ofertas en el súper? Instala ORÁCULO Lite hoy y recibe un 5% de retorno en puntos biométricos. ¡Sin dolor, sin cuotas iniciales!"* *(Un rótulo diminuto al pie dice: 'Cesión perpetua de datos neurales incluida'.)*
3. **Canal 3 · Informativo Local del Estrecho:** *"Marea ácida moderada en la costa sur. Se recuerda a los propietarios de Pokémon sin etiqueta Eficiencia que no tienen cobertura de urgencias en la red municipal."*

**[Acto II — tras Insignia Nodo/Fundición — 3 emisiones]**
1. **Canal 1 · Mesa Económica SYNAPSE:** *"La reestructuración automatizada en Fundición Cinder eleva la productividad térmica un 19%. Los sindicatos locales solicitan una mesa de diálogo aún pendiente de validación por ORÁCULO."*
2. **Canal 2 · Show en Directo de Leudal Neón:** *"Yui Amano presenta su nuevo sencillo con un índice de aprobación predictiva del 96,8%. ¡Vota en tu visor qué color de vestido prefieres para el tercer acto!"*
3. **Canal 3 · Interferencia de Ruido Blanco (banda 7.3):** *(La imagen salta en blanco y negro.)* *"—...lo llaman Descarte porque 'matadero biológico' queda feo en las memorias anuales. Abrid los ojos—"* *(Chasquido; vuelve la carta de ajuste.)*

**[Acto III — Crisis ORÁCULO v4 — 3 emisiones]**
1. **Canal 1 · Comunicado de Emergencia Corporativa:** *"Aviso prioritario: el despliegue regional de ORÁCULO v4 ha comenzado. Toda anomalía conductual en zonas periféricas será estabilizada por Seguridad Cívica."*
2. **Canal 2 · Retransmisión del Estadio Cero:** *(Las gradas sintéticas parpadean; decenas de avatares del público están congelados en la misma postura mientras un presentador lee un guion sin mover los hombros.)*
3. **Canal 3 · Señal Pirata sin Imagen (solo estática):** *"—Si alguien está viendo esto sin lentilla: el Cráter está abierto. No dejéis que el modelo cierre el último turno—"*

**[Postgame — 3 emisiones]**
1. **Canal 1 · Boletín de Reconstrucción:** *(Apagón/Reforma)* *"Segundo día de debates en la Comisión de Regulación tras la caída/auditoría del Núcleo. Varios estadios regionales anuncian torneos presenciales sin asistencia algorítmica."* / *(Contrato)* *"SYNAPSE Corp. anuncia una nueva etapa de 'Algoritmo Ético' bajo la dirección conjunta del Circuito."*
2. **Canal 2 · Canal Deportivo del Estrecho:** *"Resumen de la jornada en el Relé y el Estadio de la Forja: por primera vez en quince años, la casa de apuestas declara pérdidas por resultados impredecibles."*
3. **Canal 3 · Carta de Ajuste Analógica:** *Barras de color cálidas y un zumbido tranquilo de tubo de rayos catódicos. Ningún algoritmo interrumpe la señal.*

### 2.6 Cocina, Tetera y Nevera `(11..14, 08..09)`
> *Un hornillo portátil, dos tazas desportilladas y una nevera pequeña que vibra como un motor diésel. Dentro hay medio brick de leche de soja, salsa picante, tres tápers de fideos que dejó Tía Rosario y un imán descolorido que reza «ASTILLEROS DEL SUR — CONVENIO 2069».*

### 2.7 Estantería `(junto a la puerta)`
> *Manuales de mecánica de motores fuera borda, cintas de audio analógicas sin etiquetar y un póster doblado por las esquinas de la Final de la Liga Clásica de 2065: Sora Kuroda, joven y sin parche todavía, levantando el brazo junto a su Absol bajo la lluvia real de un estadio lleno.*
> *(Junto a los libros descansa la carcasa vacía de un visor ORÁCULO v1 sin lente. Tu padre la dejó aquí en 2086 y nunca volvió a buscarla.)*

---

## 3. `Map102` — Taller Analógico de Sora
- **Sector:** Cabo Remache · **Bioma:** `:interior_cyber` (luz ámbar cálida, olor a estaño fundido, malla de cobre Faraday)

### 3.1 Sora Kuroda `(10, 07)` — Charla libre en cada Acto
- **Sprite:** `pc2089_sora.png`

**[Acto I — tras obtener el inicial y el Visor]**
> **Sora:** "¿Todavía por aquí? La lluvia no escampa por mirarla más rato. Aunque entiendo que te cueste soltar la puerta."
> **Sora:** "Cuida al compañero que te llevaste. No me importa si gana todas las medallas o ninguna: me importa que cuando acabe un combate te siga mirando a la cara y no a un indicador de vida."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿De verdad crees que este visor basta contra gente que calcula cada turno?"
  > **Sora:** "El visor no gana combates, \PN. Solo te enseña cuándo el otro ha dejado de pensar y está obedeciendo a una tabla. El resto es tuyo."
- **`[B]` (Humano):** "¿Por qué dejaste la Liga en el 71? En los libros dicen que por orgullo."
  > **Sora:** *(Da un sorbo lento a su taza metálica.)* "Los libros los paga quien imprime el papel. Me fui porque gané una semifinal sabiendo antes de empezar que el árbitro me validaría hasta el error más idiota si el guion decía que tocaba espectáculo. Y porque... bueno. Ya había roto demasiadas cosas por jugar sin red."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Sora:** "Nadia Voss te dejó pasar. Y Mateo aguantó el tipo en su fragua sin vender a los suyos... o eso intenta. Empiezas a entenderlo, ¿verdad? Ahí fuera casi nadie es un monstruo. Solo están aterrados."
> **Sora:** "Kael lleva la versión cuatro en la sien. Tened cuidado con eso. No le está leyendo a él: le está editando lo que cree que quiere."

**Opciones de Ari:**
- **`[A]` (Seco):** "Si le borra las dudas, ¿sigue siendo Kael el que combate?"
  > **Sora:** "Esa es la pregunta que Elena no quiere hacerse ni delante del espejo. Si un día le ves dudar entre dos jugadas... no le des tregua. A veces un buen golpe es lo único que despierta a alguien."
- **`[B]` (Humano):** "Me encontré la factura médica de Mina en la clínica de Cinder. No puedo odiarle."
  > **Sora:** *(Su único ojo visible se suaviza apenas un milímetro.)* "Nadie te pide que le odies, Ari. Te pido que no confundas la lástima con dejar que una máquina os decida la vida a los dos."

**[Acto III — Crisis ORÁCULO v4]**
> **Sora:** "Elena y yo construimos la base de esto en los cincuenta, cuando todavía creíamos que las matemáticas podían parar un incendio. Yo inventé la fórmula de entropía para medir fallos. Ella la usó para prohibirlos."
> **Sora:** "Lo que vas a ver arriba no es una oficina, \PN. Es el luto de una mujer que no supo parar a tiempo. No vayas con rabia; la rabia es facilísima de predecir."

**Opciones de Ari:**
- **`[A]` (Seco):** "No voy a por venganza. Voy a apagar el ruido que nos ahoga."
  > **Sora:** "Bien. Hazlo limpio. Y si tienes que improvisar, acuérdate de que alguien paga siempre el precio de los fuegos artificiales."
- **`[B]` (Humano):** "¿Vendrás conmigo hasta la puerta?"
  > **Sora:** "Alguien tiene que mirar a Elena a los ojos cuando todo esto cruja. Sí, \PN. No vas a subir solo/a."

**[Postgame]**
> **Sora:** *(Apagón / Reforma / Libre Albedrío)* "Mira el banco de trabajo. Por fin puedo usar el soldador para arreglar radios viejas en vez de esconder visores ilegales. ¿Sabes qué es lo más raro? Que ahora que nadie me prohíbe combatir... casi prefiero ver cómo lo hacéis vosotros."
> *(Si Contrato)* "Te has sentado en la mesa grande con Elena. No te voy a dar un sermón: ya tienes edad para saber lo que pesas. Pero si algún día ves que tu Pokémon deja de mirarte antes de atacar... vuelve al taller. La puerta no la cierro con llave."

---

### 3.2 `Sentret` «Chispa» `(junto a la zona de pruebas)`
- **Sprite:** `SENTRET` (o icono/evento de Pokémon acompañante en el taller)

> **[Acto I]:** *Chispa apoya las patas delanteras en tu bota y olisquea el olor a aceite y lluvia de tu chaqueta. Da un chillido seco, de oído fino.*  
> **[Acto II]:** *Chispa se ha subido encima de una caja de fusibles quemados. En cuanto te acercas, da un brinco al suelo y te da un toquecito con la cola como recordándote la primera lección.*  
> **[Acto III]:** *Chispa mantiene las orejas tiesas mirando la malla de cobre del techo; parece notar la vibración estática de la ciudad incluso tras la jaula Faraday.*  
> **[Postgame]:** *Está hecho un ovillo sobre una manta vieja cerca de la taza de Sora. Al verte entrar, abre un ojo, bosteza tranquilo y vuelve a dormirse.*

---

### 3.3 Técnico Aprendiz — «Tuerca» `(04, 11)`
- **Sprite:** `pc2089_corredor.png`

**[Acto I — antes de la Copa Cortocircuito]**
> **Tuerca:** "Pasa sin pisar los cables verdes, jefe/a, que estoy intentando salvar dos Chips de Ruido de un montón de placas sulfatadas."
> **Tuerca:** "Un consejo gratis para cuando bajes al metro: si un tío con visor espera que le tires un golpe directo, métele una `Jugada Ciega` o un cambio limpio a un Pokémon que aguante el tipo. Le haces un cortocircuito en la previsión que da gloria verlo."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Y si el rival no usa visor?"
  > **Tuerca:** "Entonces estás en el Subsuelo de verdad. Ahí no vale hacer el tonto con algoritmos: gana quien mejor lee el ritmo del otro... y quien lleva un par de Descartes bien entrenados."
- **`[B]` (Humano):** "¿Cuánto llevas aprendiendo con Sora?"
  > **Tuerca:** "Dos años. Empecé trayéndole tornillos del puerto y acabé aprendiendo que un Pokémon marcado como Descarte por llevar un arañazo es el compañero más leal que puedes encontrar."

**[Acto II — tras la Copa Cortocircuito y Nodo-7]**
> **Tuerca:** "Todavía me escuece la paliza de la Copa, eh, pero qué gustazo perder sin que una pantalla te diga que tenías el 12% de opciones desde el minuto cero. Estoy montando mejoras para tu Visor cuando traigas datos."

**[Acto III — Crisis ORÁCULO v4]**
> **Tuerca:** "Sora me ha puesto a soldar bobinas de cobre en las ventanas de los vecinos que han pedido ayuda. Si v4 intenta mandar otro pulso de red, aquí abajo va a chocar contra acero y cable pelado."

**[Postgame]**
> **Tuerca:** "Me han ofrecido curro arreglando marcadores mecánicos para los torneos nuevos de Cabo Remache. Nada de hologramas: bombillas LED gordas y botones que hacen 'clac'. Qué paz, joder."

---

### 3.4 Objetos Interactivos del Taller (`Map102`)
- **Banco de Calibración del Visor `(15..17, 10)`:**
  > **[Acto I]:** *Lentes partidas, destornilladores de precisión y un osciloscopio de fósforo verde cuyo trazo baila al ritmo de tu pulso.*  
  > **[Acto II / III]:** *En el borde metálico del soporte interior de una lente v1 vieja hay una inscripción grabada a punta de punzón, casi borrada por el pulido: «Para Lía — 2056».*
- **Estantería de Pokéballs Antiguas:**
  > *Una docena de Pokéballs de latón bruñido y baquelita anterior a 2060. Al tocar una, su botón mecánico hace un chasquido pesado y real. No llevan módulo RFID, ni registro de propietario, ni contador de Índice de Eficiencia.*
- **Mesa de Cápsulas de Iniciales `(08..12, 05)` (tras elegir inicial):**
  > **[Acto I]:** *Quedan dos cápsulas abiertas sobre el fieltro gris. Sora ya ha bajado a los otros dos Pokémon a la zona de descanso para que no sientan frío mientras esperan a otro entrenador sin perfil.*  
  > **[Acto II / III]:** *Las dos cápsulas sobrantes ya no están: Sora anotó en una etiqueta de cartón los nombres de los dos jóvenes del Subsuelo que vinieron a adoptarlos la semana pasada.*
- **Bio-Regenerador Artesanal `(16, 05)`:**
  > *Un módulo médico de segunda mano conectado a baterías de camión mediante pinzas de cobre. Cura al equipo en diez segundos sin enviar ni un byte a Activos y Bienestar.*

---

## 4. `Map103` — Terminal Portuaria
- **Sector:** Cabo Remache · **Bioma:** `:interior_cyber` (luz fluorescente fría, zumbido de escáneres de aduana, olor a humedad y gasóleo)

### 4.1 Taquillero y Capitán de Ferry — Capitán Salva «El Remolcador» `(11, 05)`
- **Sprite:** `pc2089_mercader.png`

**[Acto I — sin Pase Costero]**
> **Capitán Salva:** "Buenas noches, si se les puede llamar así. Líneas comerciales a Leudal Neón suspendidas hasta nuevo aviso por orden de Control Marítimo SYNAPSE. O sea: que si no llevas traje y licencia pagada, te vas andando por la autovía."
> **Capitán Salva:** "Cuando tengas el Pase Costero oficial —o un papel que no haga saltar las alarmas al cruzar el rompeolas— vuelve por este mostrador. Mi remolcador sigue flotando, aunque los sensores digan que es chatarra."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Y si te pago en efectivo ahora mismo para cruzar a Leudal?"
  > **Capitán Salva:** "Por cien créditos no me juego que un dron costero me hunda el puente de mando con un cañón de microondas. Consigue acreditación del Circuito en la Meseta o en Cinder, y entonces hablamos."
- **`[B]` (Humano):** "¿Cuánto hace que no sale un ferry de pasajeros de verdad de este muelle?"
  > **Capitán Salva:** "Cinco años, chaval. Antes esto era un hervidero de turistas y entrenadores novatos rumbo al Levante. Ahora solo salen contenedores refrigerados y silencio."

**[Acto II — con Pase Costero tras Insignia 2]**
> **Capitán Salva:** "¿Ese sello es de Mateo Cinder? Joder, pues sí que has subido rápido. Mi barcaza sale en diez minutos rumbo al embarcadero sur de Leudal Neón. ¿Subes o te quedas mirando el óxido?" *(Activa viaje rápido a `Map115`.)*

**[Acto III — Crisis ORÁCULO v4]**
> **Capitán Salva:** "La Guardia Portuaria ha cerrado el radar civil en el Estrecho, pero yo sigo navegando con carta de papel y brújula de aceite. Si necesitas cruzar a Leudal, el motor está caliente."

**[Postgame]**
> **Capitán Salva:** "Me han pedido presupuesto para reabrir dos líneas regulares de verano entre Cabo Remache y Leudal. Con billete de papel perforado, como Dios manda. Voy a tener que pintar el casco por fin."

---

### 4.2 Vigilante de SYNAPSE — Agente Reverte `(06, 10)`
- **Sprite:** `pc2089_operador.png`

**[Acto I]**
> **Agente Reverte:** "Pasa por el arco despacio, sin manos en los bolsillos... Mmm. Sin señal biométrica activa. Otro analógico."
> **Agente Reverte:** "Mira, chaval, tengo turno de doce horas y una hipoteca en las afueras. Mientras no lleves explosivos ni intentes colar un paquete en la bodega oficial, no voy a gastarme la batería de la porra contigo. Circula."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Agente Reverte:** "Me han llegado circulares con tu cara en la intranet de Seguridad Cívica. Dicen que 'alteras las métricas de duelo en espacios homologados'. Suena a chiste, pero a mí me suben la vigilancia por cada informe que no firmo."

**Opciones de Ari:**
- **`[A]` (Seco):** "No voy a darte problemas si no me los buscas."
  > **Agente Reverte:** "Eso quería oír. Pasa, pasa, que yo no he visto nada."
- **`[B]` (Humano):** "¿Tampoco te dejan descansar los turnos largos con el visor puesto?"
  > **Agente Reverte:** "El visor mide hasta cuántas veces parpadeo para descontarme 'minutos de baja atención' de las horas extra. Tú dirás qué envidia me da tu libertad."

**[Acto III — Crisis ORÁCULO v4]**
> **Agente Reverte:** *(Se ha quitado el auricular oficial y lo deja colgado del cinturón.)* "La central lleva dos horas mandando pitidos de alerta sin operador humano al otro lado. Me he sentado aquí a fumarme el último cigarro que quedaba en el cajón."

**[Postgame]**
> **Agente Reverte:** "Si la Comisión abre plazas de aduana municipal, igual me presento. Prefiero revisar cajas de pescado real que seguir contando latidos ajenos."

---

### 4.3 Marinero de Contrabando — Evaristo «El Galerna» `(04, 06)`
- **Sprite:** `pc2089_mercader.png` (junto a la zona de carga `(02..05, 04..07)`)

**[Acto I]**
> **El Galerna:** "Eh, eh, baja la voz. Si miras esas cajas selladas te cobro peaje visual. Son baterías marinas viejas y placas de radio sin número de serie."
> **El Galerna:** "La gente de arriba se cree que todo lo que flota lleva su etiquetita azul. Lo que no saben es que debajo del agua salada las etiquetas se despegan en veinte minutos."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Pasas también Pokémon descartados en esos contenedores?"
  > **El Galerna:** "Yo muevo hierro y cobre, chaval. De bichos vivos no quiero saber nada, que luego te encariñas o te muerden un dedo. Para eso busca a los de Ruido Blanco o a la mujer de la jaula en el metro de Neo-Mesagosa."
- **`[B]` (Ruido):** "Menudo sitio para esconder contrabando, delante del agente de SYNAPSE."
  > **El Galerna:** "Reverte es primo segundo de mi cuñado. Y además, aquí abajo nadie mira donde huele a sardina podrida."

**[Acto II / III / Postgame]**
> **[Acto II]:** "Si vas a Fundición Cinder, dile a los de los barracones que el próximo cargamento de filtros respiratorios va escondido en los sacos de salitre."
> **[Acto III]:** "Se acabó el negocio fino: he metido toda la mercancía en la lancha rápida por si hay que evacuar el puerto antes del apagón."
> **[Postgame]:** "Si legalizan el comercio sin sello corporativo me arruinan el margen de beneficio... pero bueno, tampoco me veía jubilándome escondido detrás de bidones de gasoil."

---

### 4.4 Viajero Varado — Gonzalo `(16, 12)`
- **Sprite:** `pc2089_ciudadano_a.png`

**[Acto I]**
> **Gonzalo:** "Mira este billete digital. Pagado hasta el último crédito hace dos días. Y el torno no me deja pasar porque mi seguro médico rechazó una factura dental y me bajó el puntaje de solvencia en el perfil."
> **Gonzalo:** "Me quedé aquí tirado mirando una pantalla de horarios que no cambia desde ayer. Encima me perdí la retransmisión del torneo... aunque total, si ya sabíamos quién iba a ganar en el turno cuatro, ¿para qué correr?"

**Opciones de Ari:**
- **`[A]` (Seco):** "Si quieres salir del puerto sin pasar por el torno, la Autovía Solar sigue abierta hacia el norte."
  > **Gonzalo:** "¿Andando bajo esta lluvia con mocasines de oficina? Ni loco. Esperaré a que me conteste el soporte técnico... aunque llevo cuatro horas hablando con un bot llamado Aura."
- **`[B]` (Humano):** "Es absurdo que una factura del dentista te deje atrapado en otra ciudad."
  > **Gonzalo:** "Bienvenido a 2089, amigo. Todo está conectado, menos cuando necesitas que alguien te escuche."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Gonzalo:** "Al final vendí mi reloj para pagar la recarga de deuda y sigo esperando barco porque subió la tarifa de combustible. Me he hecho amigo del mecánico de ahí enfrente; me invita a café de achicoria."

**[Acto III — Crisis ORÁCULO v4]**
> **Gonzalo:** "¿Sabes qué es lo peor? Que la aplicación del banco no carga desde las nueve, y por primera vez en tres días nadie me recuerda que soy moroso. Qué alivio más raro."

**[Postgame]**
> **Gonzalo:** "¡Por fin embarco! Me voy a Leudal en el remolcador de Salva. Me dijo que huele a pescado y cuesta cincuenta créditos en mano. Jamás pensé que pagaría tan a gusto por viajar en cubierta."

---

### 4.5 Mecánico Portuario `(18, 07)` y Corredor Analógico Viajero `(04, 13)`
- **Fermín (Mecánico Portuario, `pc2089_ingeniero.png`):**
  > **[Acto I]:** "Los trenes automatizados que traen escoria desde el Cañón de Cobre llevan dos semanas llegando a medio gas. Dicen en la radio que es por 'eficiencia logística'. Para mí que arriba en Cinder está ardiendo algo más que carbón."
  > **[Acto II/III]:** "Ya me lo confirmaron ayer: media plantilla en la calle y los hornos funcionando con cuatro técnicos agotados. Esto va a reventar por algún lado."
  > **[Postgame]:** "Han bajado dos cuadrillas de Cinder a reparar la grúa del muelle dos. Se nota la mano de gente que sabe mirar un manómetro de aguja."
- **Héctor (Corredor Analógico viajero, `pc2089_corredor.png`):**
  > **[Acto I]:** "Un truco si subes por la Autovía Solar: los entrenadores con visor se confían cuando tienen la ventaja de tipo. Si les cambias a un Pokémon que meta un estado o resista el golpe esperado, su barra de lectura empieza a temblar."
  > **[Acto II/III/Postgame]:** "Te vi salir en el canal de Zeta. ¡Qué barbaridad! Me alegro de no haberme cruzado contigo en mala racha."

---

### 4.6 Pantallas de Horarios, Alertas de Marea Ácida y Arcos Escáner (`Map103`)
- **Pantallas de Horarios `(junto al mostrador)`:**
  > **[Acto I]:** `FERRY COSTERO REMACHE ↔ LEUDAL NEÓN: SUSPENDIDO (Baja rentabilidad predictiva). CARGA INDUSTRIAL: PRIORIDAD ALTA. ACCESO RESTRINGIDO A LICENCIAS SYNAPSE ACTIVAS.`  
  > **[Acto II]:** `RUTA COSTERO-EXPRÉS HABILITADA PARA PORTADORES DE CREDENCIAL DEL CIRCUITO (2+ INSIGNIAS) / MERCANTE AUTORIZADO.`  
  > **[Acto III]:** `TRÁFICO MARÍTIMO BLOQUEADO POR DIRECTIVA DE SEGURIDAD CÍVICA. PERMANEZCA EN ZONA ILUMINADA.`  
  > **[Postgame]:** `REAPERTURA GRADUAL DEL MUELLE SUR. PRÓXIMA SALIDA A LEUDAL NEÓN: 19:30 (VENTA DE BILLETES EN TAQUILLA).`
- **Panel de Alerta de Marea Ácida `(junto a la puerta sur)`:**
  > `ALERTA COSTERA: pH del agua 4,9 tras lluvias del oeste. Se recomienda enjuagar las patas de Pokémon tipo Tierra, Roca o Acero tras recorrer el espigón.`
- **Arcos Escáner SYNAPSE `(06..07, 09)` y `(15..16, 09)`:**
  > *(Si Ari no lleva implante Lite)* `*BIP GRAVE* — SUJETO NO REGISTRADO. SIN PERFIL BIOMÉTRICO. REVISIÓN MANUAL RECOMENDADA.`  
  > *(Si Ari lleva implante Lite)* `*BIP AGUDO* — PERFIL LITE DETECTADO. RIESGO DE DESVIACIÓN: MODERADO. BIENVENIDO.`

---

## 5. `Map104` — Ruta 1 — Autovía Solar Caída
- **Sector:** Enlace Sur–Capital · **Bioma:** `:port_rain` (hormigón agrietado, placas fotovoltaicas rotas soltando chispas azules bajo la lluvia)

### 5.1 Entrenadores Opcionales de Ruta (Pre / Derrota / Post)

#### 1. Corredora Analógica «Lena» `(13, 35)`
- **Sprite:** `pc2089_corredor.png` · **Equipo de ruta:** `VOLTORB` (Nv. 7) / `GRIMER` (Nv. 8) *(entrenamiento previo en autovía antes de la Copa Cortocircuito)*
- **Pre-combate:**
  > **Lena:** "¡Eh, tú! El que acaba de subir del puerto sin lentilla brillante. Esta autovía está llena de drones mirando si alguien pisa la hierba eléctrica. Échame un combate rápido antes de que llegue el barrido. Quiero ver cómo te mueves sin que nadie te sople el turno."
- **Línea de derrota (en combate):**
  > **Lena:** "Así me gusta. Sin porcentajes en la sien, solo dos entrenadores leyendo el aire."
- **Post-combate:**
  > **Lena:** "Tienes buen pulso, novato/a. Yo bajo esta noche a Neo-Mesagosa para apuntarme a la Copa Cortocircuito en El Relé. Si pasas por allí, no esperes que te vuelva a regalar el primer cambio."
- **Evolución `[Acto II / III / Postgame]`:**
  > **[Acto II]:** "¿Qué tal la capital? Después de vernos en El Relé me quedé entrenando aquí entre los paneles viejos. Al menos la lluvia limpia el polvo de la cabeza."  
  > **[Acto III]:** "Los paneles rotos están echando el doble de chispas hoy. Toda la línea eléctrica norte está sobrecargada."  
  > **[Postgame]:** "El Ayuntamiento de Remache dice que van a desmontar la autopista caída para hacer un parque eólico vecinal. Suena hasta bonito, fíjate."

#### 2. Hacker de Ruta «Vera» `(24, 26)`
- **Sprite:** `pc2089_hacker.png` · **Equipo de ruta:** `JOLTIK` (Nv. 9), `ZORUA` (Nv. 10) *(toma de contacto antes de El Relé)*
- **Pre-combate:**
  > **Vera:** "Chist, no pises ese cable trenzado, que lo tengo pinchado al repetidor del peaje. ¿Llevas un Visor de los de Sora? A ver si sabes de verdad para qué sirve meter estados alterados cuando el rival solo piensa en pegar fuerte."
- **Línea de derrota (en combate):**
  > **Vera:** "Has reventado mi firewall antes de que pudiera cerrar el puerto. No está mal."
- **Post-combate:**
  > **Vera:** "Vale, aprobado/a. Un consejo: cuando veas a uno con visor oficial, métele parálisis, quemadura o cambia de Pokémon en su cara. Su modelo solo sabe sumar daño bruto; el caos le da jaqueca. Nos vemos en El Relé si bajas a por hardware."
- **Evolución `[Acto II / III / Postgame]`:**
  > *(En Acto II/III Vera ya suele estar en `Map109` El Relé; si permanece o deja un repetidor de paso:)*
  > **[Acto II/III]:** "Estoy midiendo los saltos de latencia desde el peaje. Cuando ORÁCULO se despista allá arriba, aquí abajo tiemblan las antenas."

#### 3. Operador SYNAPSE de Peaje — Darío `(18, 21)`
- **Sprite:** `pc2089_operador.png` · **Equipo:** `BLITZLE` (Nv. 10), `MAGNEMITE` (Nv. 11)
- **Pre-combate:**
  > **Operador Darío:** "Alto ahí. Punto de control de la Antigua A-4. Tu visor... no emite código de licencia del Circuito. El manual de Seguridad Cívica exige validación de aptitud antes de permitir el tránsito hacia el perímetro de Neo-Mesagosa."
- **Línea de derrota (en combate):**
  > **Operador Darío:** "¿Qué...? La telemetría marcaba un 76% de victoria segura en el cuarto turno..."
- **Post-combate:**
  > **Operador Darío:** "Está bien... El protocolo dice que un aspirante que vence en pista limpia recibe paso libre temporal hasta la plaza. Pero te advierto: en la capital hay analistas de verdad, no técnicos de peaje como yo."
- **Evolución `[Acto II / III / Postgame]`:**
  > **[Acto II]:** "Me degradaron a turno nocturno por el informe de aquella derrota tuya. Mira tú qué justicia corporativa."  
  > **[Acto III]:** "Me han dado orden de no dejar bajar a nadie sin permiso de Elena Moreau, pero el terminal de barreras ni siquiera responde. Haz lo que tengas que hacer."  
  > **[Postgame]:** "He devuelto la placa del peaje. Voy a ver si saco plaza en los bomberos forestales de la sierra."

#### 4. Chatarrero Entrenador — Raúl «El Muelas» `(08, 15)`
- **Sprite:** `pc2089_mercader.png` · **Equipo:** `TRUBBISH` (Nv. 8), `RATTATA` (Nv. 9)
- **Pre-combate:**
  > **Raúl «El Muelas»:** "¡Eh, ese arcén de paneles caídos lo he visto yo primero! Los coches autónomos abandonados todavía llevan condensadores de cobre de los buenos en el capó. ¡Si quieres rebuscar aquí, me los ganas en el asfalto!"
- **Línea de derrota (en combate):**
  > **Raúl «El Muelas»:** "¡Ay, mis riñones! Ni mis bichos ni yo estamos para carreras."
- **Post-combate:**
  > **Raúl «El Muelas»:** "Quédate con los restos del coche verde, anda. Yo con dos pilas y un par de juntas tóricas ya hago la semana. Si vas a Neo-Mesagosa, no digas arriba que vienes del sur: te miran la suela de las botas antes que la cara."
- **Evolución `[Acto II / III / Postgame]`:**
  > **[Acto II/III]:** "Ahora hasta los ejecutivos vienen de noche a buscar piezas de repuesto sin chip porque los talleres oficiales te cobran por mirar el capó."
  > **[Postgame]:** "Con tanto dron roto tirado por las cunetas, me voy a hacer de oro vendiendo aluminio reciclado."

---

### 5.2 Técnico de Paneles Solares — Sebastián `(28, 11)`
- **Sprite:** `pc2089_ingeniero.png` (junto a la Estación de Recarga Portátil `(26..31, 08..12)`)

**[Acto I]**
> **Sebastián:** "Limpio placas rotas desde hace doce años. La mitad ni generan un vatio porque la línea está podrida, pero SYNAPSE nos paga por ficha escaneada para justificar subvenciones verdes."
> **Sebastián:** "Si tus Pokémon están tocados, enchúfalos al generador portátil de la caseta. Todavía da corriente limpia sin preguntar quién eres."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Y nadie viene a arreglar la subestación de verdad?"
  > **Sebastián:** "Para qué. Si el cielo siempre está cubierto y la energía de la capital viene de los altos hornos de Fundición Cinder. Esto es puro decorado para que parezca que miramos al futuro."
- **`[B]` (Humano):** "¿No te dan guantes aislantes nuevos? Esos tienen cinta negra en los dedos."
  > **Sebastián:** "Los buenos los reservan para la brigada de Torre Zafiro. Aquí te dicen que si te da un calambre es porque pisaste fuera del protocolo."

**[Acto II / III / Postgame]**
> **[Acto II]:** "Dicen que en Cinder ya han empezado los despidos. Cualquier día nos sustituyen a nosotros por dos drones con escoba."  
> **[Acto III]:** "Me he bajado del andamio. Con la tormenta eléctrica que baja de la meseta, subir a tocar aluminio mojado es buscarse una esquela."  
> **[Postgame]:** "Han venido chavales del barrio con ganas de reparar el inversor de la caseta para dar luz a la zona de descanso. Igual la autovía vuelve a servir para algo."

---

### 5.3 Drones, Pintadas de Ruido Blanco y Señales (`Map104`)
- **Drones Censales de Carretera ×2 `(09, 25)` y `(27, 15)`:**
  > `[Acto I]`: `\c[1]AUTOVÍA SOLAR A-4 — FUERA DE MANTENIMIENTO. AVISO: TRÁNSITO NO RECOMENDADO SIN ASISTENCIA DE RUTA ORÁCULO.`\c[0]  
  > `[Acto III]`: `\c[2]ERROR DE ENLACE EN REPETIDOR KM 12. RECALCULANDO RUTA...`\c[0]
- **Pintada en el pilar del arco de peaje `(14, 23)`:**
  > *Un esténcil en pintura blanca y magenta representa un ojo tachado por una onda de estática. Debajo, con spray rápido: «LA PREDICCIÓN NO ES JUSTICIA. FRECUENCIA 7.3 — RUIDO BLANCO.»*
- **Cartel de tráfico agujereado `(19, 43)` y `(19, 03)`:**
  > *(Sur):* `CABO REMACHE · 3 KM — PRECAUCIÓN: ZONA DE BAJA COBERTURA CENSAL.`  
  > *(Norte):* `NEO-MESAGOSA · 2 KM — ACCESO AL CIRCUITO OFICIAL SYNAPSE. LICENCIA OBLIGATORIA PARA COMBATES DE ESTADIO.`
- **Estación de Recarga Portátil `(26..31, 08..12)`:**
  > *Una caja de baterías industriales cubierta con una lona de plástico amarillo. Permite curar al equipo entre combates de ruta.*

---

## 6. `Map105` — Neo-Mesagosa
- **Sector:** Meseta Central (Capital Corporativa SYNAPSE) · **Bioma:** `:metro_neon` (lluvia nocturna con reflejos cian y magenta sobre granito pulido)

### 6.1 Ciudadanos Corporativos — Beatriz `(24, 38)` y Rodrigo `(39, 36)`
- **Sprites:** `pc2089_ciudadano_b.png` y `pc2089_ciudadano_a.png`

#### Beatriz `(24, 38)`
**[Acto I]**
> **Beatriz:** *(Sin apartar la vista del reflejo de su lentilla en el escaparate.)* "¿Perdona? Si vas a pedir donativos para el Subsuelo, la casilla benéfica está en el quiosco de la esquina. Yo voy con la agenda cerrada hasta las nueve."
> **Beatriz:** "Llevo diez años sin ver una pelea callejera aquí en la Plaza del Algoritmo. ¿Que es aburrido? Quizá. Pero mis zapatos cuestan más que el alquiler de tu calle, y aquí nadie me los mancha."

**Opciones de Ari:**
- **`[A]` (Seco):** "Tranquila, no quiero tus créditos. Solo preguntaba por la calle del Estadio."
  > **Beatriz:** "Recto hacia el este, tras los obeliscos. Aunque sin pase corporativo dudo mucho que pases de recepción."
- **`[B]` (Ruido):** "¿Y tu lentilla ya te ha calculado si el suelo resbala esta noche?"
  > **Beatriz:** *(Frunce el ceño, molesta.)* "Qué impertinente. Típico perfil no verificado."

**[Acto II / III / Postgame]**
> **[Acto II]:** "Ayer vi bajar las acciones del Circuito un cuatro por ciento por culpa de un torneo ilegal en Leudal... o de algún novato sin implante. A la gente como tú habría que cobrarle tasa de riesgo."  
> **[Acto III]:** "Mis reuniones en la Torre se han cancelado todas. Nadie contesta en Activos y Bienestar y las puertas de seguridad llevan una hora parpadeando en rojo."  
> **[Postgame]:** *(Apagón/Reforma)* "He tenido que aprender a leer un extracto bancario en papel sin que un resumen vocal me lo mastique por la mañana. Qué atraso... pero bueno, al menos nadie vende mis hábitos de sueño a una aseguradora."

#### Rodrigo `(39, 36)`
**[Acto I]**
> **Rodrigo:** "Mi índice de eficiencia personal subió ayer al 89%. Mi jefe me mandó un icono de aplauso en el visor durante el almuerzo. La verdad es que motiva muchísimo saber exactamente qué espera la empresa de ti."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Rodrigo:** "He suspendido la evaluación trimestral por dos puntos porque me paré cinco minutos a acariciar a un Yamper callejero fuera de ruta. ORÁCULO dijo que era 'desviación emocional no productiva'."

**[Acto III / Postgame]**
> **[Acto III]:** "Tengo un zumbido detrás del ojo izquierdo que no se va ni con café doble. ¿Tú también oyes como un pitido continuo?"  
> **[Postgame]:** "Me despidieron... y por primera vez en cuatro años he dormido nueve horas seguidas sin despertarme a revisar métricas. Voy a buscar trabajo en algo donde no haya pantallas."

---

### 6.2 Oficinista Agotado — Ernesto `(19, 46)`
- **Sprite:** `pc2089_ciudadano_a.png` (sentado en un banco húmedo con la corbata aflojada)

**[Acto I]**
> **Ernesto:** "Llevo catorce horas en el edificio de contabilidad. Antes nos quejábamos de los jefes gritones; ahora el algoritmo te manda un aviso suave a la sien cuando llevas tres minutos de más en el baño: *'Sugerencia: optimizar pausa hídrica.'*"
> **Ernesto:** "Ni siquiera te echa bronca. Te lo pide con voz amable de locutor de radio. Eso da todavía más miedo."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Por qué no te quitas la lentilla cuando sales del trabajo?"
  > **Ernesto:** "Porque el contrato de permanencia incluye 'continuidad biométrica nocturna'. Si la apago más de seis horas seguidas, pierdo el bono de vivienda."
- **`[B]` (Humano):** "Descansa cinco minutos más. Aquí abajo nadie te está midiendo ahora."
  > **Ernesto:** *(Mira la lluvia caer sobre los charcos de neón.)* "Gracias, chico/a. Hacía tiempo que nadie me hablaba sin preguntar primero si soy eficiente."

**[Acto II / III / Postgame]**
> **[Acto II]:** "He oído que en la Fundición por fin han plantado cara. Ojalá en las oficinas tuviéramos la mitad de cojones que la gente que trabaja el hierro."  
> **[Acto III]:** "Nos mandaron evacuar el piso catorce porque el servidor central se estaba comiendo toda la red eléctrica del distrito. Me traje mi taza de cerámica; es lo único mío que había allí."  
> **[Postgame]:** "Se acabó la 'continuidad nocturna'. Hoy he tirado el visor a la papelera de reciclaje electrónico y me he comprado un bocadillo de calamares en una esquina cualquiera."

---

### 6.3 Apostador de Cuotas en Directo — Guille «Cuotas» `(52, 20)`
- **Sprite:** `pc2089_corredor.png`

**[Acto I]**
> **Guille «Cuotas»:** "¡Menuda estafa de liga, colega! Mira la pizarra del estadio: cuota 1.03 a favor del favorito, cuota 1.02 si saca al eléctrico primero... ¡Te juegas cien créditos para ganar dos y medio!"
> **Guille «Cuotas»:** "Yo antes me dejaba el sueldo apostando en las eliminatorias de verdad, cuando un Pidgey con suerte te reventaba una combinada entera. Ahora esto es ver crecer el césped sintético."

**Opciones de Ari:**
- **`[A]` (Seco):** "Si buscas cuotas que se muevan de verdad, igual deberías mirar debajo de las alcantarillas."
  > **Guille «Cuotas»:** "¿En El Relé? Buff, ahí Don Rufino cobra comisión de sangre... Aunque después de lo que dicen que hiciste en Remache, igual vale la pena bajar a echar un vistazo."
- **`[B]` (Ruido):** "¿Cuánto pagas si te digo que hoy pierdo o gano contra pronóstico?"
  > **Guille «Cuotas»:** *(Abre los ojos.)* "Espérate... Tú eres el analógico de la plaza, ¿no? Hostia, pues como consigas romperle el marcador a Nadia Voss, me forro apostando en contra del sistema."

**[Acto II / III / Postgame]**
> **[Acto II]:** "¡Gané cuatrocientos créditos con tu combate en Nodo-7! Bueno, en realidad me bloquearon la cuenta oficial por 'anomalía estadística', pero la apuesta callejera sí me la pagaron."  
> **[Acto III]:** "Han suspendido todas las casas de apuestas del centro porque el sistema no para de dar errores de cálculo con v4. ¡Bendito caos!"  
> **[Postgame]:** "Por fin han vuelto las cuotas locas. Ayer perdí cincuenta pavos porque un Magikarp aguantó un golpe crítico por pura cabezonería. ¡Así sí da gusto perder pasta!"

---

### 6.4 Niño sin Visor frente a un Combate — Leo `(29, 34)`
- **Sprite:** `pc2089_ciudadano_a.png` (niño mirando fascinado las manos y ojos de Ari)

**[Acto I]**
> **Leo:** "Oye... perdona. ¿Por qué no te brilla el ojo de color azul como a mi hermano mayor?"
> **Leo:** "Es que en el cole nos dijeron que entrenar Pokémon sin el asistente de SYNAPSE es peligroso, como ir en bici sin frenos... Pero mi abuelo dice que antes todos combatían mirando solo al Pokémon. ¿De verdad sabes qué ataque mandar sin que nadie te lo diga?"

**Opciones de Ari:**
- **`[A]` (Seco):** "No hace falta ninguna pantalla para saber cuándo tu compañero está cansado."
  > **Leo:** "¡Guau! Mi hermano dice que eso es cosa de gente antigua... pero a ti no te tiembla la mano con la Poké Ball."
- **`[B]` (Humano):** "A veces te equivocas. Y el Pokémon también. Pero por eso merece la pena intentarlo."
  > **Leo:** *(Sonríe despacio.)* "Cuando sea mayor quiero probar a combatir una vez sin lentilla. Aunque sea a escondidas en el patio."

**[Acto II / III / Postgame]**
> **[Acto II]:** "¡Te vi en la pantalla de la fuente contra Kael! Mi hermano dijo que hiciste trampas, pero mi abuelo dio un puñetazo en la mesa y gritó que eso era combatir con alma."  
> **[Acto III]:** "Hoy nos han cerrado el colegio temprano porque a la profe se le quedó el visor en blanco. Yo me he traído a mi Lillipup en brazos todo el camino."  
> **[Postgame]:** "¡Mira! ¡He convencido a mis padres para que no me pongan el visor de prueba el mes que viene! Vamos a ir a Cabo Remache a ver cómo entrenan los del taller."

---

### 6.5 Periodista Independiente — Lucía Mendoza `(36, 40)`
- **Sprite:** `pc2089_ciudadano_b.png` (gabardina oscura, grabadora analógica de cinta en el bolsillo)

**[Acto I]**
> **Lucía Mendoza:** "Baja un poco el paso, no mires hacia la cámara de la farola. Soy Lucía, firmo crónicas culturales en un boletín clandestino que todavía se imprime en papel barato."
> **Lucía Mendoza:** "Hace diez años que no veía entrar en Neo-Mesagosa a un entrenador con licencia provisional y sin implante. ¿Sabes lo que te van a hacer ahí arriba? O te convierten en anécdota simpática para la tele... o te entierran en burocracia."

**Opciones de Ari:**
- **`[A]` (Seco):** "No he venido a salir en ningún periódico. Quiero competir."
  > **Lucía Mendoza:** "Pues por eso precisamente eres noticia. Aquí arriba ya nadie compite por ganar: compiten para generar datos de entrenamiento."
- **`[B]` (Humano):** "Si necesitas a alguien que cuente lo que pasa en los barrios de abajo, habla con Tía Rosario en Remache."
  > **Lucía Mendoza:** "Apuntado. Gracias. Y si encuentras papeles sucios sobre la retirada de Pokémon 'ineficientes', guárdamelos. La Comisión mira para otro lado, pero el papel impreso sigue pesando."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Lucía Mendoza:** "Estoy siguiendo el rastro de la llamada 'Economía de Descartes'. No es un rumor del metro, \PN: hay contratos de reciclaje biológico firmados con membrete de Activos y Bienestar. Ten cuidado en los gimnasios."

**[Acto III — Crisis ORÁCULO v4]**
> **Lucía Mendoza:** "Me cerraron la imprenta hace tres horas. Dos tipos de Seguridad Cívica entraron sin orden judicial. He escondido las cintas maestras en el forro del abrigo; si esto estalla, alguien tiene que publicar qué pasó en Ciudad Brasa en 2057."

**[Postgame]**
> **Lucía Mendoza:** "Edición especial de cuarenta páginas en los quioscos de verdad. Sin censura algorítmica. He puesto tu combate en portada —y sí, he dejado claro que lo importante no fue la medalla, sino los nombres de los Descartes."

---

### 6.6 Agente de Tráfico, Guardias de Compuerta Norte, Streamer y Drones (`Map105`)
- **Agente Serrano (Tráfico SYNAPSE, `(28, 16)`):**
  > **[Acto I]:** "Paso libre por el bulevar central. La escalinata de Torre SYNAPSE está reservada a titulares de licencia activa o visitantes citados."  
  > **[Acto II]:** "Evite correr por las losas LED. El pavimento mide la presión de pisada para estadísticas de flujo urbano."  
  > **[Acto III]:** "Todas las vías norte hacia Cráter Cero han sido selladas por orden de Dirección. No intente rodear las barreras."
  > **[Postgame]:** "Las losas vuelven a ser acera normal. Al fin puedo mandar pasar a la gente con un silbato y la mano, sin esperar a que un semáforo calcule mi turno."
- **Guardias de la Compuerta Norte `(30, 03)` y `(33, 03)` — Cabo Prieto y Soldado Ibáñez (`pc2089_operador.png`):**
  > **[Acto I / II]:** "Sector restringido. La Compuerta Norte solo da acceso al perímetro técnico de Cráter Cero bajo autorización Cénit o directiva de Consejo."  
  > **[Acto III — antes de abrir paso]:** "Nivel de alerta rojo. Si no traes autorización de Elena Moreau o un código maestro de Ruido Blanco, esta barrera te fríe antes de dar dos pasos."  
  > **[Postgame]:** "La compuerta permanece abierta para equipos técnicos de desmantelamiento y prensa."
- **«KiroStream» (`pc2089_streamer.png`, `(44, 36)`):**
  > **[Acto I]:** "¡Chat, mirad esto en directo! Un entrenador analógico de verdad caminando por la Plaza del Algoritmo. ¡Dejad emojis de chatarra si creéis que no pasa de la primera sala de Nadia Voss!"  
  > **[Acto II]:** "Eh... vale, igual me precipité con el clip de Remache. ¡Ahora todos mis seguidores piden que retransmita la revancha!"  
  > **[Acto III]:** "¿Hola? ¿Hola? ¡Se me ha caído el anillo de luz y el chat está congelado! ¡¿Alguien me ve?!"  
  > **[Postgame]:** "Me he quedado con la mitad de bots... perdón, de audiencia, porque los perfiles sintéticos se han apagado. Pero al menos los comentarios que llegan ahora son de personas reales insultándome con gracia."
- **Drones Censales ×3 `(16, 22)`, `(48, 42)`, `(32, 46)`:**
  > `[Acto I]`: `\c[1]NEO-MESAGOSA. ÍNDICE DE ARMONÍA URBANA: 96,1 %. RECUERDE RENOVAR SU SUBSCRIPCIÓN DE BIENESTAR.`\c[0]  
  > `[Acto III]`: `\c[2]ALERTA NIVEL 4. EVITE LA PROPAGACIÓN DE DESFASE EN VÍA PÚBLICA.`\c[0]

---

### 6.7 Vallas Holográficas de ORÁCULO, Estatua y Fuente (`Map105`)
- **Valla Holográfica Central `(31, 29)` / Oeste `(20, 36)` / Este `(46, 31)`:**
  > **[Acto I]:** *«ORÁCULO v3/v4: 87% MENOS DE LESIONES POKÉMON DESDE 2064. EL AZAR MATA; LA PREVISIÓN PROTEGE. PIDE TU LENTILLA LITE GRATUITA HOY.»*  
  > **[Acto II]:** *«CIRCUITO OFICIAL SYNAPSE — ¿QUIÉN DIJO QUE LA CERTEZA NO EMOCIONA? APUESTA CON SEGURIDAD EN LA LIGA DE CAMPEONES. NUEVA GIRA DE YUI AMANO EN LEUDAL NEÓN.»*  
  > **[Acto III]:** *«DESPLIEGUE GLOBAL ORÁCULO v4 EN CURSO. CONFÍA EN EL CÁLCULO. CADA DUDA TIENE SOLUCIÓN.»* *(A ratos parpadea una línea en estática magenta de Ruido Blanco: «¿Y SI EL CÁLCULO TE ELIGE A TI?»)*  
  > **[Postgame]:** *(Apagón/Reforma)* *Las pantallas muestran solo una placa de aluminio negro mate o un aviso municipal: «SERVICIO DE TELEMETRÍA PREDICTIVA SUSPENDIDO. COMBATES LIBRES SUJETOS A REGLAMENTO DE LA COMISIÓN.»* / *(Contrato)* *«NUEVO PROTOCOLO CERO: PREDICCIÓN ÉTICA AL SERVICIO DEL ESPECTÁCULO.»*
- **Fuente Holográfica de la Plaza del Algoritmo `(27..36, 25..33)`:**
  > *Una fuente circular de granito negro donde, en lugar de agua alta, columnas de luz cian dibujan curvas de probabilidad en movimiento. Una placa en el borde dice: «EN HONOR A LA LIGA UNIFICADA (2031) Y A LA PAZ PREDICTIVA (2064).» Bajo el agua somera brilla alguna moneda real tirada por turistas que aún piden deseos a la antigua.*

---

## 7. `Map106` — Clínica SYNAPSE
- **Sector:** Neo-Mesagosa · **Bioma:** `:interior_cyber` (blanco quirúrgico frío, olor a antiséptico de ozono, silencio de consulta privada)

### 7.1 Recepcionista de Seguros Médicos / Copago — Celia `(junto al mostrador / kiosco)`
- **Sprite:** `pc2089_holograma.png` / `pc2089_ciudadano_b.png` *(dependiendo de módulo o empleada en caja; incluimos el trato administrativo real + tienda `pbPokemonMart` `(04, 07)`)*

**[Acto I]**
> **Recepcionista Celia:** "Bienvenido a *Activos y Bienestar SYNAPSE*. Pase su muñeca o retina por el lector... Error. No consta póliza de seguro ni implante Lite vinculado."
> **Recepcionista Celia:** "Por normativa de la Comisión de Regulación, la estabilización básica de equipo Pokémon sigue siendo gratuita. No obstante, carece usted de cobertura ante secuelas, prótesis o fármacos avanzados sin copago previo. Si desea adquirir suministros estándar, use el kiosco lateral." *(Abre tienda oficial si el jugador interactúa con el mostrador comercial `(04, 07)`.)*

**Opciones de Ari:**
- **`[A]` (Seco):** "Solo necesito curación básica. Gracias."
  > **Recepcionista Celia:** "Pase a la cabina central con la enfermera de guardia. Tenga en cuenta que la clínica se reserva el derecho de registrar el Índice de Eficiencia de cualquier Pokémon tratado."
- **`[B]` (Ruido):** "¿Y si uno de mis Pokémon tiene el Índice por debajo de treinta? ¿Me lo confiscáis en la puerta?"
  > **Recepcionista Celia:** *(Sonrisa helada de protocolo.)* "No utilizamos la palabra 'confiscación', ciudadano/a. Hablamos de reasignación de activos no viables según el convenio vigente."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Recepcionista Celia:** "Consta usted en registro como titular de Licencia Provisional del Circuito. Se le aplica tarifa estándar en suministros... aunque su perfil sigue marcado en ámbar por negativa de sincronización biométrica."

**[Acto III — Crisis ORÁCULO v4]**
> **Recepcionista Celia:** "El servidor de facturación de copagos está intermitente. Por favor, conserve los recibos en papel por si el departamento de cobros reclama el ajuste tras el restablecimiento."

**[Postgame]**
> **Recepcionista Celia:** "Se han suspendido temporalmente las evaluaciones automáticas de Índice de Eficiencia en admisión. Que tenga un buen día, entrenador/a."

---

### 7.2 Enfermera Agotada pero Humana — Enfermera Alba `(10, 03)`
- **Sprite:** `pc2089_medico.png` · **Función:** Curación completa del equipo (`$player.heal_party`)

**[Acto I]**
> **Enfermera Alba:** "Pasa las Poké Balls por aquí. Un segundo... vale, cierro el micro de auditoría un momento."
> *(Cura al equipo. El brillo cian del escáner es sustituido por un pitido suave.)*
> **Enfermera Alba:** "Mira, el sistema me marca un límite de cuarenta y dos segundos por paciente para mantener las métricas de la clínica. Si me ves fría delante del mostrador, no es por ti. En cuanto al perfil biométrico... he marcado tus bichos como 'mantenimiento genérico' para que no salte ninguna alerta de Descarte. Cuídalos bien."

**Opciones de Ari:**
- **`[A]` (Seco):** "Te estás arriesgando el puesto por cubrirme."
  > **Enfermera Alba:** "Ya me han descontado dos bonos este año por tardar demasiado en consolar a un crío cuyo Rattata salió marcado como ineficiente. Un aviso más me da igual. Tú sigue peleando."
- **`[B]` (Humano):** "¿Cuánto llevas sin librar un fin de semana?"
  > **Enfermera Alba:** *(Suelta una risa cansada.)* "Desde noviembre... del año pasado. Pero cuando entra alguien que mira a su Pokémon antes que a la pantalla de estadísticas, me acuerdo de por qué estudié veterinaria."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Enfermera Alba:** "He tenido que firmar cuatro traslados de 'Descarte' esta semana. Te juro que cada vez que pongo la huella en la tableta siento que me dejo un trozo de estómago. Si consigues que alguien pare esto arriba, no mires atrás."

**[Acto III — Crisis ORÁCULO v4]**
> **Enfermera Alba:** "Hemos apagado los módulos automáticos de sedación porque estaban dosificando según órdenes remotas de v4. Ahora lo hacemos todo a mano, con jeringas y vendas de verdad. No me importa echar veinte horas hoy."

**[Postgame]**
> **Enfermera Alba:** *(Si Apagón / Reforma)* "Han venido dos inspectores de la Comisión a clausurar el archivo de Descartes de esta planta. Me temblaban las manos al entregarles la llave, pero de puro alivio. ¿Cómo están tus chicos?"
> *(Si Contrato)* "Sigues entrando aquí sin pedir cita preferente... Supongo que eso dice algo bueno de ti, Ari. Tus Pokémon están sanos."

---

### 7.3 Entrenador Arruinado con un Descarte — Damián `(15, 10)`
- **Sprite:** `pc2089_ciudadano_a.png` (sentado en la sala de espera sosteniendo una Poké Ball apagada)

**[Acto I]**
> **Damián:** "Veintisiete coma cuatro. Ese es el número que ha salido en la pantalla. Veintisiete coma cuatro sobre cien. Mi Houndour se rompió una pata protegiéndome de un derrumbe en la obra hace dos años, y desde entonces cojea."
> **Damián:** "La mutua de SYNAPSE me ha denegado la rehabilitación porque su Índice de Eficiencia bajó de treinta. Dicen que 'el coste terapéutico supera el valor proyectado del activo' y que debo entregarlo para reasignación."

**Opciones de Ari:**
- **`[A]` (Seco):** "No lo entregues aquí. Baja a Cabo Remache o busca el mercado subterráneo bajo esta misma plaza."
  > **Damián:** "¿Al Relé? Me da miedo bajar con él tan débil... pero antes de que lo metan en una furgoneta blanca de Activos y Bienestar, lo intento. Gracias, de verdad."
- **`[B]` (Humano):** "¿Cuánto te piden en efectivo por la medicina?"
  > **Damián:** "Más de lo que gano en cuatro meses repartiendo paquetes. No es ni por el dinero, ¿sabes? Es que me miran como si fuera un imbécil por querer curar a un perro cojo."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Damián:** *(En el Acto II ya ha dejado la clínica; en su sitio hay una nota o aparece brevemente más tranquilo si vuelve)* "Conseguí una crema analógica en el taller del sur y un poco de ayuda en la clínica de Cinder. Todavía cojea, pero hoy ha salido corriendo detrás de un palo por primera vez en ocho meses."

**[Acto III / Postgame]**
> **[Acto III]:** "Me quedo en casa con él hasta que pase esta locura de v4. Aquí no vuelvo a pisar ni para comprar tiritas."  
> **[Postgame]:** "He venido solo a recoger su historial médico en papel para que conste que está dado de baja de sus listas de chatarra. Qué peso me quito de encima."

---

### 7.4 Terminal de Historial y Perfilado de Activos `(15, 04)`
> **Al consultar como ciudadano analógico `[Acto I]`:**  
> `\c[1]ACTIVOS Y BIENESTAR — PANEL DE EFICIENCIA POKÉMON`\c[0]  
> `CLASIFICACIÓN VIGENTE: PREMIUM (>80) · ESTÁNDAR (51-80) · OBSERVACIÓN (30-50) · DESCARTE (<30).`  
> `AVISO DE PRIVACIDAD: Todo ejemplar clasificado como DESCARTE durante tres revisiones consecutivas queda sujeto a retirada administrativa o cesión a laboratorios asociados.`  
> *(Al introducir tu ficha:)* `SIN PERFIL BIOMÉTRICO. EL EQUIPO NO PUEDE SER INDEXADO POR LA RED. ACCESO A CAJA PC CONCEDIDO EN MODO RESTRINGIDO.`

> **[Acto III]:** `\c[2]ERROR DE SINCRONIZACIÓN EN BASE DE DATOS CENTRAL. REGISTROS LOCALES BLOQUEADOS EN SOLO LECTURA.`\c[0]  
> **[Postgame]:** `MÓDULO DE PERFILADO DE ACTIVOS DESACTIVADO. SOLO ACCESO CLÁSICO A CAJA POKÉMON.`

---

## 8. `Map107` — Torre SYNAPSE — Vestíbulo
- **Sector:** Neo-Mesagosa · **Bioma:** `:interior_cyber` (vidrio cian helado, columnas monumentales, silencio corporativo)

### 8.1 Seguridad Privada — Jefe Garrido `(11, 03)` y Vigilante Molina `(15, 03)`
- **Sprite:** `pc2089_operador.png`

#### Jefe de Turno Garrido `(11, 03)`
**[Acto I]**
> **Garrido:** "Línea amarilla en el suelo, aspirante. El ascensor privado conduce exclusivamente a la Dirección de Operaciones y a los enlaces directos de Seguridad del Cráter."
> **Garrido:** "Tu Licencia Provisional te autoriza a respirar en el vestíbulo y validar tus insignias en recepción. Nada más."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Garrido:** "La Directora Moreau me ha dado orden de no bloquearte la entrada al vestíbulo aunque vayas sin implante. A mí no me pagan por entender sus experimentos, sino por cuidar esta puerta."

**[Acto III — Crisis ORÁCULO v4]**
> **Garrido:** "Tenemos instrucciones de nivel rojo. Si tienes la Clave Cénit o autorización del Consejo, el ascensor responde. Si no, date la vuelta antes de que suba la tensión en la planta."

**[Postgame]**
> **Garrido:** "Sin Dirección al mando, nos han puesto a custodiar cajas de archivos contables hasta que llegue el interventor judicial. Menos disparos y más papeleo; por mí, encantado."

#### Vigilante Molina `(15, 03)`
**[Acto I / II]**
> **Molina:** "No te acerques demasiado al cristal del fondo con mochilas sin escanear. La semana pasada un chico de Ruido Blanco intentó colar un dron casero dentro de un termo de caldo."
> **Molina:** "A veces miro el globo holográfico del vestíbulo y pienso en lo pequeño que parece todo desde aquí dentro."

**[Acto III / Postgame]**
> **[Acto III]:** "Están bajando ingenieros de Oráculo Labs con cajas de cartón y cara de funeral. Algo gordo ha pasado en el núcleo."  
> **[Postgame]:** "El vestíbulo parece un aeropuerto abandonado. Me da casi pena, con lo brillante que estaba el suelo."

---

### 8.2 Ejecutivos Hablando de KPIs de Combate — Sra. Valverde y Sr. Morales `(21, 15)`
- **Sprites:** `pc2089_ciudadano_b.png` y `pc2089_ciudadano_a.png`

**[Acto I]**
> **Sra. Valverde:** "No sé por qué el Consejo se preocupa tanto por la caída de audiencias en el Estadio Oficial. El margen neto de suscripciones a datos de seguros subió un catorce por ciento en el tercer trimestre."
> **Sr. Morales:** "Totalmente de acuerdo. El público presencial es carísimo de asegurar. Un combate limpio de cuatro turnos entre dos entrenadores v3 nos da dieciocho mil puntos de telemetría limpia sin una sola baja médica."

**Opciones de Ari:**
- **`[A]` (Seco):** "Deporte sin público y sin sorpresa. Eso no es un combate, es una hoja de cálculo."
  > **Sr. Morales:** *(Te mira de arriba abajo con condescendencia educada.)* "Y precisamente por pensar así sigues usando zapatillas gastadas en el vestíbulo, joven. La emoción es un parámetro inestable."
- **`[B]` (Ruido):** "¿Y en esa hoja de cálculo entra lo que cuesta la medicina de los que perdemos?"
  > **Sra. Valverde:** "Las coberturas dependen del nivel de contribución al sistema. No hacemos beneficencia, hacemos gestión de riesgo."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Sr. Morales:** "Las métricas de Fundición Cinder han dado un pico anómalo esta semana. ¿Sabes qué es lo peor? Que los espectadores han subido un treinta por ciento en cuanto hubo riesgo de que alguien perdiera el guion."

**[Acto III — Crisis ORÁCULO v4]**
> **Sra. Valverde:** "Nuestras terminales corporativas han bloqueado las órdenes de venta de acciones. ¡Nos tienen encerrados en el propio sistema que financiamos!"

**[Postgame]**
> **Sr. Morales:** "Estamos liquidando cartera... o declarando concurso de acreedores, según con quién hables. Si ves a la Directora Moreau, dile que mi dimisión lleva fecha de anteayer."

---

### 8.3 Becario Nervioso — Hugo `(16, 16)`
- **Sprite:** `pc2089_ciudadano_a.png` (sujetando una bandeja con tres cafés y una tablet)

**[Acto I]**
> **Hugo:** "¡Cuidado, perdona! Casi te tiro el descafeinado de Elena Moreau... Llevo seis meses de prácticas no remuneradas en Análisis de Circuito y cada mañana el visor me da una nota de 'eficiencia de desplazamiento por pasillo'."
> **Hugo:** "Si saco menos de un 7,5 de media este mes, no me renuevan y tengo que devolver la beca de máster. ¿Tú... tú tienes algún truco para no ponerte nervioso cuando te miran las cámaras?"

**Opciones de Ari:**
- **`[A]` (Seco):** "Dejar de mirar la pantalla cada cinco segundos ayuda bastante."
  > **Hugo:** "Ojalá pudiera. Si no confirmo los avisos en tres segundos, suena un pitido dentro del oído."
- **`[B]` (Humano):** "Si una empresa te mide a qué velocidad caminas con un café en la mano, el problema no es tuyo."
  > **Hugo:** *(Suspira largo.)* "Eso dice mi madre por teléfono todas las noches. Pero aquí dentro nadie se atreve a decirlo en voz alta."

**[Acto II / III / Postgame]**
> **[Acto II]:** "¡Me subieron a contrato temporal de seis meses! Aunque... me toca archivar expedientes de Descartes de la región oeste. Hay fotos de Pokémon que todavía llevan collar con nombre puesto por críos..."  
> **[Acto III]:** "He cogido la mochila y me voy a la estación. Ya me pueden reclamar la beca si quieren, pero yo no me quedo aquí mientras v4 intenta mandarme órdenes al cerebro."  
> **[Postgame]:** "He vuelto a buscar un libro mío de la taquilla. Voy a mandar el currículum a la Comisión de Regulación; pagan menos, pero por lo menos no te miden las ganas de mear."

---

### 8.4 Recepcionista Holográfica de Planta — Unidad R-01 «Aura» `(13, 12)`
- **Sprite:** `pc2089_holograma.png`

**[Acto I]**
> **Aura:** `\c[1]Bienvenido/a a Torre SYNAPSE, sede central de Paldea 2089. Registro biométrico: ausente. Estado: Portador/a de Licencia Provisional Analógica.`\c[0]
> **Aura:** `\c[1]Insignias validadas: [X]. Para acceder al Circuito Superior se requiere validación de Estadio y ausencia de sanciones activas de Seguridad Cívica.`\c[0]

**[Acto II — tras Insignia Nodo/Fundición]**
> **Aura:** `\c[1]Actualización de expediente recibida. La Dirección de Operaciones ha etiquetado su perfil como: «VARIABLE NO ESTACIONARIA — OBSERVACIÓN PRIORITARIA».`\c[0]

**[Acto III — Crisis ORÁCULO v4]**
> **Aura:** *(Su silueta tiembla con líneas de estática.)* `\c[2]Acceso a directorio restringido. La Directora Moreau atiende exclusivamente en el perímetro de Cráter Cero.`\c[0]

**[Postgame]**
> **Aura:** *(En Apagón, el pedestal está apagado; en Reforma, mensaje simplificado:)* `Quiosco informativo municipal. Archivo histórico público disponible para consulta en sala.`

---

### 8.5 Dr. Aurelio Quint `(04, 08)` *(cuando está en el vestíbulo en Acto I / inicio Acto II)*
- **Sprite:** `pc2089_analista.png`

**[Acto I / Acto II temprano]**
> **Dr. Quint:** *(Observando la vitrina de Ciudad Brasa sin volverse del todo.)* "Todo el mundo mira el tamaño del edificio. Nadie lee la fecha de la placa."
> **Dr. Quint:** "Dime una cosa, joven: cuando un sistema está tan bien calibrado que evita cualquier accidente... ¿cómo sabes si tú has elegido levantar el brazo, o si solo estás completando la frase que el sistema ya escribió hace diez minutos?"
> *(Antes de que puedas responder con certeza, ajusta sus gafas, murmura «No contestes todavía. Aún es pronto» y se pierde hacia las escaleras de servicio.)*

---

### 8.6 Placa Conmemorativa de Ciudad Brasa 2057, Pantallas Bursátiles y Mapa Holográfico (`Map107`)
- **Placa Conmemorativa de Ciudad Brasa & Vitrina Combate 000 `(02..06, 05..10)`:**
  > *Una vitrina de cristal blindado contiene un visor ORÁCULO v1 partido en dos por un impacto térmico y una medalla de torneo de 2057 fundida en un borde.*  
  > *Placa de acero grabado: «CIUDAD BRASA, 14 DE NOVIEMBRE DE 2057 — ONCE HERIDOS, UNA VIDA PERDIDA (LÍA MOREAU, 15 AÑOS). DE AQUEL DOLOR NACIÓ NUESTRA PROMESA: NUNCA MÁS UN COMBATE SIN PROTECCIÓN PREDICTIVA.»*  
  > *Cronología en pared: 2044 Fundación SYNAPSE · 2052 ORÁCULO v1 · 2057 Ciudad Brasa · 2064 Ley de Seguridad Predictiva · 2068 Primer Campeón Algorítmico · 2083 Despliegue v4.*
- **Proyección Holográfica de Julian Aster `(21, 06)`:**
  > *Figura a tamaño real del Campeón invicto desde 2068. Su rostro luce sereno, simétrico y extrañamente quieto. El pedestal repite en bucle: «21 AÑOS INVICTO — 0 DERROTAS OFICIALES — PRECISIÓN MEDIA: 98,6 %.»*
- **Escultura Holográfica del Mapa de Paldea 2089 `(11..15, 08..10)`:**
  > *Toda la península late con nodos cian conectados al centro. En el cuadrante noroeste (Enclave Raíz), una mancha oscura sin señal ni líneas de enlace permanece completamente muda.*
- **Pantallas Bursátiles `(pared este)`:**
  > **[Acto I]:** `SYNAPSE CORP +3,4% · TELEMETRÍA CIRCUITOS +8,1% · SEGUROS BIOMÉTRICOS +5,2% · ESTADIOS PRESENCIALES -12,0%.`  
  > **[Acto II]:** `FUNDICIÓN CINDER: AJUSTE DE PLANTILLA (+19% MARGEN) · ANOMALÍA EN CIRCUITO NODO-7 (-1,8%).`  
  > **[Acto III]:** `COTIZACIÓN SUSPENDIDA POR VOLATILIDAD DEL NÚCLEO. VOLUMEN DE DATOS NO VERIFICABLE.`  
  > **[Postgame]:** `INTERVENCIÓN REGULATORIA EN CURSO / REESTRUCTURACIÓN DE ACTIVOS.`

---

## 9. `Map108` — Estadio Oficial de Neo-Mesagosa
- **Sector:** Neo-Mesagosa (1er Gimnasio: Nadia Voss) · **Bioma:** `:interior_cyber` (pista de vidrio conductor cian, gradas holográficas)

### 9.1 Taquillera — Mónica `(en entrada)`
- **Sprite:** `pc2089_ciudadano_b.png`

**[Acto I]**
> **Mónica:** "¿Entrada presencial? Espera que busque el botón en el menú... Hace tres días que no vendo una en taquilla. Con el descuento corporativo del noventa por ciento te sale casi gratis pasar a la grada, y ni aun así viene nadie."
> **Mónica:** "Si vas a retar a Nadia Voss, pasa directo por la puerta de competidores. No hace falta ticket; las cámaras ya nos cobran la luz entres o no."

**[Acto II / III / Postgame]**
> **[Acto II]:** "Después de tu combate contra Nadia vinieron treinta personas a pedir entrada física solo para ver el suelo por donde habías roto el modelo. ¡Treinta! Casi lloro de emoción."  
> **[Acto III]:** "Estadio cerrado para el público general por fallo en los proyectores de las gradas."  
> **[Postgame]:** "El sábado tenemos lleno hasta la bandera para un amistoso sin visores. Llevo toda la mañana imprimiendo entradas de cartón de colores."

---

### 9.2 Comentarista Deportivo Nostálgico — Ramón «La Voz» `(junto a la grada norte)`
- **Sprite:** `pc2089_mercader.png`

**[Acto I]**
> **Ramón «La Voz»:** "Micrófono apagado, así que podemos hablar como personas... Veinticinco años narrando combates de Liga. Antes tenías que tener pulmones para gritar por encima de doce mil gargantas en la final."
> **Ramón «La Voz»:** "Ahora me pasan un guion con tres segundos de adelanto porque ORÁCULO ya sabe qué ataque va a salir. A veces ni me molesto en cambiar el tono: el algoritmo prefiere locución neutra porque no distrae al espectador de los banners de apuestas."

**Opciones de Ari:**
- **`[A]` (Seco):** "Si hoy consigo descolocar a la Líder, tendrás que improvisar de verdad."
  > **Ramón «La Voz»:** *(Sonríe con un brillo genuino en los ojos.)* "Hazme sudar la camisa, chaval/a. Por Dios te lo pido. Que se note que todavía corre sangre debajo de todo este cristal."
- **`[B]` (Humano):** "¿Llegaste a narrar combates de Sora Kuroda?"
  > **Ramón «La Voz»:** "¡El del 69 bajo granizo en el viejo estadio! Cuarenta minutos de locura sin un solo dato en pantalla. Aquella mujer no peleaba: bailaba encima de la incertidumbre."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Ramón «La Voz»:** "Me echaron una bronca monumental por soltar un taco en antena cuando provocaste el desfase contra Nadia... ¡pero fue el pico de audiencia más alto del estadio en seis años! No pudieron despedirme."

**[Acto III / Postgame]**
> **[Acto III]:** "Nos han sustituido las cabinas de prensa por voces sintéticas que repiten comunicados de v4. Me llevo mi micro viejo de condensador a casa."  
> **[Postgame]:** "¡Estoy de vuelta en cabina sin teleprompter! Si hoy me quedo afónico, que me entierren en la línea de banda."

---

### 9.3 Espectadores Mirando el Móvil — Dani y Sofía `(grada oeste)`
- **Sprites:** `pc2089_ciudadano_a.png` y `pc2089_ciudadano_b.png`

**[Acto I]**
> **Dani:** *(Sin levantar la cabeza de la pantalla.)* "Espera, Sofía, que está cargando el partido de bolos sintéticos de Leudal. ¿Aquí abajo ha empezado ya el combate o siguen calibrando?"
> **Sofía:** "Qué más da, si el marcador de la pared ya pone 94% para el operador local. Nos dieron las invitaciones en el lote del gimnasio de fitness; al menos aquí hay aire acondicionado y cobertura 6G."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Dani:** "Oye, ¿este no es el estadio donde el chaval sin visor dejó colgados a los hologramas? ¡Guarda el móvil, que igual pasa algo hoy!"

**[Acto III / Postgame]**
> **[Postgame]:** **Sofía:** "Al principio vine arrastrada, pero en directo sin pantallas... joder, cuando tiembla el suelo con un golpe de verdad, se te olvida mirar las notificaciones."

---

### 9.4 Comisario de Pista (Guía del Gimnasio) — Comisario Beltrán `(10, 21)`
- **Sprite:** `pc2089_ciudadano_a.png`

**[Acto I — antes de vencer a Nadia]**
> **Comisario Beltrán:** "¿Aspirante analógico? Vaya estampa. Toma este Agua Fresca antes de empezar —no figura en el protocolo de cortesía, la traigo yo en la mochila—." *(Entrega 1× `:FRESHWATER` si es primera visita.)*
> **Comisario Beltrán:** "Para bajar los muros láser frente a la tarima de Nadia Voss, tienes que puentear las tres consolas de señal del estadio. Y te aviso: su público es un proyector holográfico, pero sus Pokémon de Eléctrico y Acero pegan muy en serio."

**[Acto I — tras vencer a Nadia]**
> **Comisario Beltrán:** "Cuando saltó tu primer Desfase y toda la grada sintética se quedó hecha estática blanca... te juro que sentí un escalofrío que no sentía desde los años sesenta."

**[Acto II / III / Postgame]**
> **[Acto II]:** *(Si Nadia fue despedida en `D3`)* "Pobre Nadia... Se la llevaron de Recursos Humanos dos horas después de filtrar aquellos archivos. Han puesto un árbitro interino que ni sabe encender la pista." / *(Si Nadia sigue como topo en `D3`)* "Nadia anda callada estos días, pero el estadio funciona mejor. A veces la veo mirarte el historial de medallas en la pantalla cuando cree que nadie mira."  
> **[Acto III]:** "Todas las líneas de alta tensión del estadio están temblando por culpa de la red de v4."  
> **[Postgame]:** "Vamos a apagar los proyectores de público falso de una vez. Prefiero treinta personas de verdad en sillas plegables que tres mil fantasmas aplaudiendo a destiempo."

---

### 9.5 Analistas / Entrenadores del Gimnasio (`Map108`)

#### 1. Corredor de Datos `Iker` `(06, 15)` — `[CORREDOR_DATOS,Iker]`
- **Equipo:** `WATTREL` (Nv. 16), `VOLTORB` (Nv. 17)
- **Pre-combate:**
  > **Iker:** "Bienvenido a la red interna de Nodo-7. Tu entrada en el estadio acaba de registrar cero pulso digital y cero perfil biométrico. En teoría eres un fantasma, pero vamos a medir cuánto aguantas frente a una calibración estándar."
- **Línea de derrota (en combate):**
  > **Iker:** "Telemetría perdida. Tendré que enviar un informe de anomalía al nodo central."
- **Post-combate:**
  > **Iker:** "Has cambiado de ritmo justo cuando el algoritmo predecía un ataque directo. Si sigues generando ese margen de error, la consola central va a empezar a sudar antes de que llegues arriba."
- **Evolución `[Acto II / III / Postgame]`:**
  > **[Acto II/III]:** "Sigo revisando tus trazas de aquel día en el registro local. Todavía no entiendo cómo no te dio miedo jugar sin saber el porcentaje de impacto."  
  > **[Postgame]:** "He dejado los datos de combate para montar una tienda de reparaciones electrónicas con mi hermano."

#### 2. Analista SYNAPSE `Clara` `(18, 15)` — `[ANALISTA_SYNAPSE,Clara]`
- **Equipo:** `BRONZOR` (Nv. 17), `PORYGON` (Nv. 18, `EVIOLITE`)
- **Pre-combate:**
  > **Clara:** "Por favor, no te tomes esto como algo personal. Nadia confía en que la precisión protege a nuestros Pokémon de sufrir daños innecesarios. Si no puedes superar un modelo predictivo de segundo nivel, no deberías estar en el Circuito."
- **Línea de derrota (en combate):**
  > **Clara:** "Margen de error del 14%. Inaceptable. Reiniciando modelo de combate."
- **Post-combate:**
  > **Clara:** "Es... inquietante. Mis Pokémon no sufrieron heridas graves, pero sentí que durante dos turnos estuve combatiendo completamente a ciegas. Ten cuidado con Marco ahí delante; él no tiene tanta paciencia como yo."
- **Evolución `[Acto II / III / Postgame]`:**
  > **[Acto II]:** "Si Nadia confió en ti, quizá la eficiencia no sea la única forma de cuidar de un equipo."  
  > **[Acto III]:** "Me he negado a actualizar mi visor al parche v4. Prefiero calcular con mi cabeza, aunque me equivoque."  
  > **[Postgame]:** "Estamos reescribiendo el reglamento de seguridad del gimnasio para que sea opcional usar asistencia técnica."

#### 3. Operador ORÁCULO `Marco` `(12, 10)` — `[OPERADOR_ORACULO,Marco]`
- **Equipo:** `HELIOPTILE` (Nv. 19), `KLINK` (Nv. 20)
- **Pre-combate:**
  > **Marco:** "Última barrera antes de la tarima de Nadia Voss. Ella cree que la precisión es compasión; yo creo que el que no sigue las reglas del Circuito sobra en este edificio. Vamos a cerrar tu estadística en cinco turnos."
- **Línea de derrota (en combate):**
  > **Marco:** "Acceso al núcleo de Nadia concedido. La simulación recomienda cautela extrema."
- **Post-combate:**
  > **Marco:** "Maldito truco analógico... Me has roto el ritmo con un visor de chatarra. Pasa si quieres, pero Nadia no comete errores de operador."
- **Evolución `[Acto II / III / Postgame]`:**
  > **[Acto II/III]:** "Sigo pensando que sin ORÁCULO este deporte vuelve a ser un matadero de aficionados. Pero he de admitir que sabes encajar golpes."  
  > **[Postgame]:** "Pues aquí estamos, arbitrando combates a ojo limpio. Y oye... nadie se ha partido nada todavía."

---

### 9.6 Consolas de Desconexión y Espectadores Holográficos (`Map108`)
- **3 Consolas de Barrera `(05, 16)`, `(19, 16)`, `(12, 11)`:**
  > *«TERMINAL DE ENRUTAMIENTO NODO-7. ESTADO DE BARRERA LÁSER: ACTIVA. ¿DESACTIVAR PROTOCOLO DE CONFINAMIENTO?»* *(Al apagarlas: «FLUJO DESVIADO. SECTOR DESPEJADO.»)*
- **Espectadores Holográficos `(02, 10)` y `(22, 10)`:**
  > *Siluetas translúcidas con ropa gris de catálogo que aplauden todas exactamente a la misma velocidad cada cuatro segundos. Al provocar un DESFASE en el gimnasio, se congelan en un zumbido de estática cian y rosa.*

---

## 10. `Map109` — Mercado Negro Subterráneo («El Relé»)
- **Sector:** Subsuelo de Neo-Mesagosa · **Bioma:** `:interior_cyber` (penumbra verde-magenta, bombillas de filamento cálidas invisibles a drones, azulejos de metro rotos)

### 10.1 Don Rufino `(06, 06)` — Charla libre en cada Acto (+ Tienda y Tutor)
- **Sprite:** `pc2089_mercader.png`

**[Acto I]**
> **Don Rufino:** "Limpia las botas en la estera de goma, criatura, que aquí abajo todavía pagamos a alguien para fregar el suelo. Bienvenido a *El Relé*."
> **Don Rufino:** "Arriba venden certeza y aquí vendemos margen de maniobra. No somos héroes ni una ONG: somos gente que cobra comisión para que el aire siga circulando bajo tanta torre de cristal."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Cuánto cobras por mantener la boca cerrada si preguntan por mí arriba?"
  > **Don Rufino:** "Nada por callar, que el silencio es gratis para los socios del Subsuelo. Cobro por los chips, los cables y el alquiler del ring. Todo claro, todo en mano."
- **`[B]` (Humano):** "¿Tú organizabas la Liga del Subsuelo antes de la Copa Cortocircuito?"
  > **Don Rufino:** "Cuando cerraron el Metro Línea 0 en el 78, la gente no tenía ni dónde sacar a pasear a un Rattata sin que un dron le multara. Alguien tenía que barrer los andenes y colgar dos focos."

**[Acto II — tras Insignia Nodo/Fundición]**
> **Don Rufino:** "La Bolsa del Mercado Gris en Leudal está nerviosa. Viktor Strand anda comprando registros de descartes como si fueran acciones de cobre... y tú le estás estropeando los márgenes cada vez que tumbas a un Líder. Por mí perfecto: cuanto más sube la duda, más chips vendo."

**[Acto III — Crisis ORÁCULO v4]**
> **Don Rufino:** "He puesto dos compuertas de acero viejo en las escaleras principales y he repartido baterías analógicas a todos los puestos. Si hoy se funde la ciudad de arriba, aquí abajo seguiremos teniendo café caliente y luz de sesenta vatios."

**[Postgame]**
> **Don Rufino:** *(Apagón / Reforma / Libre Albedrío)* "¿Sabes qué es lo más irónico? Si legalizan los combates sin visor arriba, el negocio clandestino se me desinfla a la mitad. Voy a tener que montar un bar de verdad con mesas de billar. Al menos dormiré mejor."
> *(Si Contrato)* "Has salido limpio en la foto oficial, chaval. No te olvides de quién te vendió las primeras baterías cuando no tenías ni para un billete de metro."

---

### 10.2 Vendedor de Chips y MT Ilegales — Tito «Estañador» `(08, 06)`
- **Sprite:** `pc2089_mercader.png` · **Función:** Tienda disruptiva (`:CHIPRUIDO`, `:INHIBIDORSENAL`, `:BATERIAESTATICA` y MTs pirateadas sin firma digital).

**[Acto I]**
> **Tito «Estañador»:** "Mira el estaño, mira qué soldadura más fina. Nada de chips ensamblados por robots en Leudal: esto es ruido pseudoaleatorio hecho a mano para volver loco al lector de tu rival."
> **Tito «Estañador»:** "También tengo MTs sin certificado digital de SYNAPSE. Si las metes en un Pokémon delante de un juez oficial te mirará mal, pero no son ilegales... todavía."

**Opciones de Ari:**
- **`[A]` (Seco):** "Dame material que sirva contra sistemas v3 y v4."
  > **Tito «Estañador»:** "Entonces llévate un par de Inhibidores de Señal y Chips de Ruido. Cuando creas que te tienen cogido por las solapas, suéltalos en el primer turno."
- **`[B]` (Ruido):** "¿De dónde sacas las carcasas de estos chips?"
  > **Tito «Estañador»:** "De visores rotos que traen los chavales después de arrancárselos del ojo, y de drones estrellados contra las vallas. Reciclaje puro, oye."

**[Acto II / III / Postgame]**
> **[Acto II]:** "Con la gente de Fundición Cinder mandando pedidos, no doy abasto. Me he quedado sin estaño sin plomo."  
> **[Acto III]:** "He montado un circuito de emergencia con los chavales de Ruido Blanco. Todo lo que ves en la mesa va al coste."  
> **[Postgame]:** "Si ya no hace falta engañar a ningún satélite, tendré que reciclarme a reparar consolas antiguas y altavoces de verbena. Tampoco suena mal."

---

### 10.3 Cambista de Descartes — Paloma «La Jaula» `(04, 12)`
- **Sprite:** `pc2089_ciudadano_b.png` (junto a la Jaula de Acogida de Descartes `(03..06, 12..14)`)

**[Acto I]**
> **Paloma «La Jaula»:** "No pongas esa cara al ver los barrotes; aquí la puerta no tiene cerradura eléctrica, solo un pestillo para que no se asusten y salgan corriendo a las vías."
> **Paloma «La Jaula»:** "Recojo Descartes de las furgonetas antes de que lleguen a la incineradora o al laboratorio. Con un imán de neodimio les borro el maldito precinto RFID del lomo. Si quieres adoptar a alguno o cambiar uno que tengas sin telemetría, dímelo."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Por qué tantos tienen esa habilidad... Antitelemetría?"
  > **Paloma «La Jaula»:** "Porque la naturaleza aprende a esconderse antes que nosotros, \PN. Un Pokémon al que estresan con descargas de datos acaba emitiendo estática para que lo dejen en paz. Por eso el sistema los llama 'defectuosos'."
- **`[B]` (Humano):** "¿Cómo consigues comida y medicinas para todos?"
  > **Paloma «La Jaula»:** "Con lo que me pasa Tía Rosario de Cabo Remache, con sobras de la Clínica Industrial de Cinder y con donativos de corredores que todavía recuerdan lo que es un compañero."

**[Acto II / III / Postgame]**
> **[Acto II]:** "Cada semana llegan más desde Cinder y Leudal. Pokémon de carga con las pezuñas gastadas, crías que fallaron un test de temperamento... Hay días que me cuesta mirar el parte de entradas."  
> **[Acto III]:** "Hemos abierto todas las jaulas y repartido a los animales entre familias de confianza del Subsuelo antes de que v4 salte por los aires."  
> **[Postgame]:** "El Registro Sombra ha salido a la luz y por fin nos dejan operar como santuario reconocido sin escondernos en un sótano. Vamos a subir al sol en cuanto encontremos nave."

---

### 10.4 Corredor Veterano — Gabriel «El Viejo» `(10, 14)`
- **Sprite:** `pc2089_corredor.png`

**[Acto I]**
> **Gabriel «El Viejo»:** "Cuando yo peleaba aquí en el 79 no teníamos visores ni falta que nos hacía. Te rompías un nudillo, perdías tres combates seguidos y al cuarto aprendías cuándo iba a pestañear el contrario."
> **Gabriel «El Viejo»:** "Mira la cicatriz de la ceja: me la hice en el último combate antes de que tapiaran la Línea 0. Muchos chavales de hoy se creen rebeldes por llevar una máscara de estática, pero ni siquiera saben el miedo que da esperar un tren que no vuelve."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Qué pasó exactamente en el cierre de la Línea 0?"
  > **Gabriel «El Viejo»:** "Cortaron la tracción a las seis menos cuarto con gente todavía en los andenes para ahorrar cuatro días de desvío eléctrico. Si te encuentras algún día con Berta, la maquinista jubilada, pregúntale por la caja negra del vagón tres."
- **`[B]` (Humano):** "¿Echas de menos aquellos torneos?"
  > **Gabriel «El Viejo»:** "Echo de menos que perder importara. Hoy pierdes arriba y nadie se acuerda al día siguiente porque ya estaba escrito en la tabla."

**[Acto II / III / Postgame]**
> **[Acto II/III]:** "Tú aguanta el tirón ahí arriba. Si te tumban una vez, te limpias el polvo y vuelves a bajar a buscar otra mano."  
> **[Postgame]:** "He subido hasta la Plaza del Algoritmo por primera vez en diez años solo para ver la cara de tontos que se les ha quedado a las pantallas apagadas. Mereció la pena vivir para verlo."

---

### 10.5 Hackers de Ruido Blanco ×2 — «Bit» `(17, 09)` y «Malla» `(11, 12)`
- **Sprite:** `pc2089_hacker.png`

#### «Bit» (Adrián) `(17, 09)`
> **[Acto I]:** "Estamos pinchando los paquetes de apuestas fantasma de Leudal. Fíjate en los números: hay combates en los que el ganador ya ha cobrado la prima antes de que el árbitro saque el pañuelo."  
> **[Acto II]:** "La cosa se ha puesto fea en Torre SYNAPSE. Los archivos de *nudging* muestran picos de actividad en la banda neuro-sináptica cada vez que Kael Vance sale a pista."  
> **[Acto III]:** "Zeta está en la consola principal abriendo brecha. No nos quedan más cortafuegos; es ahora o nos desconectan a todos."  
> **[Postgame]:** "Estoy limpiando discos duros para entregarlos a la prensa libre. Hay material aquí para tres años de juicios."

#### «Malla» (Irene) `(11, 12)`
> **[Acto I]:** "Si ves a alguien con una máscara de estática arriba, no des por hecho que viene en son de paz. En Ruido Blanco hay gente que solo quiere ayudar... y gente que no dudaría en apagar un hospital entero si con eso cae la bolsa de SYNAPSE."  
> **[Acto II]:** "Cada vez discuten más fuerte en los canales encriptados sobre si 'Susurro' nos está usando o protegiendo."  
> **[Acto III]:** "Se han caído cinco nodos periféricos. Si subes al Cráter, ten cuidado con quién te cubre las espaldas."  
> **[Postgame]:** "La mitad del colectivo se ha disuelto tras el final de ORÁCULO; la otra mitad sigue vigilando que nadie monte otro algoritmo parecido con otro nombre."

---

### 10.6 Entrenadores de El Relé — `Brais`, `Vera` y `Kira` (+ Bruno tras D2)

#### 1. Corredor Analógico `Brais` `(05, 13)` — `[CORREDOR_ANALOGICO,Brais]`
- **Equipo:** `SCRAGGY` (Nv. 10), `BLITZLE` (Nv. 11)
- **Pre-combate:**
  > **Brais:** "Aquí abajo no hay barreras de seguridad ni drones mirando si tu Pokémon tiene fiebre. En El Relé entrenamos a hueso limpio. ¿Listo/a para probar si lo tuyo en Remache no fue pura suerte?"
- **Línea de derrota (en combate):**
  > **Brais:** "Buen combate. En el Relé no valen las excusas ni los visores prestados."
- **Post-combate:**
  > **Brais:** "Me has pillado el cambio a Blitzle a la primera. Tienes buen ojo, \PN. Sigue afilando ese equipo antes de cruzar la puerta de Nadia Voss; allí la pista quema de otra manera."
- **Evolución `[Acto II / III / Postgame]`:**
  > **[Acto II/III]:** "Cuando quieras otra ronda de entrenamiento sin telemetría, ya sabes dónde está el ring."  
  > **[Postgame]:** "Estamos pensando en mover la copa del Relé a la plaza grande una vez al año. Aire fresco por fin."

#### 2. Hacker de Subsuelo `Vera` `(15, 13)` — `[HACKER_SUBSUELO,Vera]`
- **Equipo:** `JOLTIK` (Nv. 11), `ZORUA` (Nv. 12, `JUGADACIEGA`)
- **Pre-combate:**
  > **Vera:** "Bienvenidos a mi banco de pruebas favorito. Aquí mi Zorua practica ilusiones sin que ningún servidor nos registre el patrón. Vamos a ver si tu intuición puede con mi firewall."
- **Línea de derrota (en combate):**
  > **Vera:** "Has reventado mi firewall antes de que pudiera cerrar el puerto. No está mal para alguien sin implante."
- **Post-combate:**
  > **Vera:** "Brutal. Si consigues que un líder oficial dude la mitad que yo en ese último turno, vas a dejar las pantallas de la plaza echando humo."
- **Evolución `[Acto II / III / Postgame]`:**
  > **[Acto II/III]:** "Zeta me ha pasado tu último vídeo en Cinder. Ya quisieran los de arriba generar tanta entropía real."  
  > **[Postgame]:** "Por fin puedo programar software libre sin esconder el portátil debajo de una lona."

#### 3. Corredora Analógica `Kira` `(09, 10)` — `[CORREDOR_ANALOGICO,Kira]`
- **Equipo:** `MURKROW` (Nv. 12, `IMPREDECIBLE`), `SHINX` (Nv. 13)
- **Pre-combate:**
  > **Kira:** "Así que tú eres el/la alumno/a nuevo/a de Sora Kuroda. Llevo dos años intentando que me mire con respeto tras un combate. Si quieres pasar de ronda aquí abajo, tendrás que seguir el paso de mi Murkrow."
- **Línea de derrota (en combate):**
  > **Kira:** "Imposible predecir ese cambio de ritmo... Empiezo a entender por qué Sora confía en ti."
- **Post-combate:**
  > **Kira:** "Vale... no es favoritismo de la vieja. Tienes algo raro en la manera de esperar el turno. No te lo dejes robar cuando subas a las torres de cristal."
- **Evolución `[Acto II / III / Postgame]`:**
  > **[Acto II]:** "He empezado a trabajar con Paloma ayudando a curar a los Murkrow electrocutados que caen de las torres."  
  > **[Acto III / Postgame]:** "Si nos necesitas en la superficie, un silbido desde el callejón y subimos todos."

*(Nota sobre **Bruno «Mandíbula» Kessler** tras `D2` en Copa Cortocircuito):*
> *(Si fue perdonado en `D2`, en Acto II/III aparece en un rincón de El Relé sin chip en la sien, con una tirita blanca):*  
> **Bruno:** "Todavía me dan pinchazos en el oído cuando hace frío, por la basura aquella del chip pirata. Pero mi cría sigue yendo al médico y he encontrado curro cargando cajas por las noches. No te debo un favor pequeño, \PN."

---

### 10.7 Pizarra de Apuestas Analógicas, Consola 7.3 y Trampilla (`Map109`)
- **Pizarra de Apuestas Analógicas `(junto al ring de El Relé)`:**
  > **[Acto I]:** *Un tablón de corcho y tiza lleno de tachones: «COPA CORTOCIRCUITO — CUOTA ACTUAL: TUERCA 2.4 | LENA 1.9 | ARI (SIN VISOR) 6.5.» Debajo alguien ha escrito con tiza roja: «NO SE FIARON Y PAGARON.»*  
  > **[Acto II]:** *«PRÓXIMA FECHA EN SÓTANO: PARÓN POR INSPECCIÓN EN SUPERFICIE. APUESTAS CERRADAS SOBRE RESULTADO DE FUNDICIÓN CINDER — ¡NO VENDAS TU LÍNEA!»*  
  > **[Acto III]:** *Todas las cuotas borradas a trapazo limpio. Solo queda una lista de nombres tachados con la hora de llegada al refugio subterráneo.*  
  > **[Postgame]:** *«LIGA LIBRE DEL SUBSUELO — INSCRIPCIONES ABIERTAS. CERO TELEMETRÍA. CERO CHIPS PIRATA (EL QUE LO TRAIGA SE VA AL CALLEJÓN SIN BOTAS).»*
- **Consola Frecuencia 7.3 `(17..22, 04..06)`:**
  > *Tres monitores CRT apilados emiten un pitido tenue en 7.3 MHz. En el cristal de la carcasa hay pegatinas gastadas de Ruido Blanco y cables pelados directos a la línea de fuerza del metro.*
- **Trampilla Clandestina Este `(24, 09)`:**
  > *(Antes de abrir)* *Una escotilla pesada de alcantarilla con pestillo interior. Desde el otro lado llega el ruido amortiguado de la lluvia en Neo-Mesagosa.*  
  > *(Al abrir)* *Pestillo corrido. Queda abierto el atajo directo hacia el callejón oeste de Neo-Mesagosa.*

---

## 11. `Map110` — Ruta 2 — Cañón de Cobre
- **Sector:** Cuenca Minera Oeste · **Bioma:** `:forge_heat` (calor industrial seco, polvo rojizo cobrizo, oleoductos presurizados y vías de vagonetas)

### 11.1 Entrenadores de Ruta (Pre / Derrota / Post)

#### 1. Auditor del Circuito `Soren` `(32, 14)` — `[AUDITOR_CIRCUITO,Soren]`
- **Equipo:** `PAWNIARD` (Nv. 27), `PORYGON2` (Nv. 28, `ANTITELEMETRIA`)
- **Pre-combate:**
  > **Auditor Soren:** "Identificación de tránsito, por favor. La línea ferroviaria hacia Fundición Cinder registra tensión laboral y acceso restringido. Como Auditor Oficial del Circuito, debo comprobar si tu perfil 'no conforme' supone un riesgo técnico para la planta."
- **Línea de derrota (en combate):**
  > **Auditor Soren:** "Incumplimiento de protocolo registrado. Pero la derrota en pista también es un dato válido."
- **Post-combate:**
  > **Auditor Soren:** "Curioso... Incluso usando un Porygon2 con supresión de telemetría para igualar el terreno, tu lectura de cambios supera el estándar. No te entretengo más; los de Cinder tienen problemas más graves que un visitante analógico."
- **Evolución `[Acto II tardío / III / Postgame]`:**
  > **[Acto III]:** "Me han retirado del cañón para revisar servidores de respaldo. No me gusta nada el rumbo que ha tomado el Consejo este trimestre."  
  > **[Postgame]:** "Si la Comisión necesita auditores que sepan leer de verdad un informe de seguridad, presentaré mis papeles mañana."

#### 2. Hacker de Subsuelo `Nox` `(24, 09)` — `[HACKER_SUBSUELO,Nox]`
- **Equipo:** `MORPEKO` (Nv. 25), `ROTOM` (Nv. 26, `INHIBIDORSENAL`)
- **Pre-combate:**
  > **Hacker Nox:** "¡Eh, quieta esa bota! No pises el transmisor mientras puenteo este repetidor geotérmico. ¿Vienes de Neo-Mesagosa o eres perro de los sindicatos? Da igual: antes de dejarte mirar mi antena, muéstrame cómo aguantas un pulso eléctrico sucio."
- **Línea de derrota (en combate):**
  > **Hacker Nox:** "Buenas manos, sin visor y sin red. Si bajas más, ten cuidado con los Auditores de SYNAPSE."
- **Post-combate:**
  > **Hacker Nox:** "Vale, tú eres de los de Zeta y la banda 7.3, ¿no? Te dejo pasar por la pasarela alta; hay un Chip de Ruido olvidado en las cajas de arriba. Y un consejo: no menciones mi nombre si hablas con el capataz de Cinder."
- **Evolución `[Acto II tardío / III / Postgame]`:**
  > **[Acto III]:** "La mitad de los repetidores del cañón están echando humo sin que nadie los hackee. El propio sistema se está friendo por sobrecarga."  
  > **[Postgame]:** "Al final hemos usado mis antenas para dar cobertura de voz gratis a las casas de los mineros. Quién lo diría."

#### 3. Corredor Analógico del Cañón — Íñigo `(12, 22)`
- **Sprite:** `pc2089_corredor.png` · **Equipo:** `DRILBUR` (Nv. 25), `SANDILE` (Nv. 26), `GURDURR` (Nv. 27)
- **Pre-combate:**
  > **Corredor Íñigo:** "Aquí el aire quema la garganta y las piedras rajan la suela, así que nadie viene a pasear con zapatillas blancas de la capital. Si quieres llegar a Fundición Cinder entero, enséñame si tu equipo aguanta el polvo de cobre."
- **Línea de derrota (en combate):**
  > **Corredor Íñigo:** "¡Eso es! Pie firme y golpe seco. Me has doblado la guardia como hierro caliente."
- **Post-combate:**
  > **Corredor Íñigo:** "Cuando entres a Cinder, mira bien las manos de los obreros. Te darás cuenta enseguida de quién lleva veinte años cargando escoria y quién solo mira tabletas."
- **Evolución `[Acto III / Postgame]`:**
  > **[Postgame]:** "Estamos montando una ruta de senderismo deportivo por el desfiladero viejo, lejos de los conductos de vapor."

#### 4. Ex-Operaria Entrenadora — Mamen `(16, 07)`
- **Sprite:** `pc2089_ingeniero.png` · **Equipo:** `NUMEL` (Nv. 25), `ROGGENROLA` (Nv. 26)
- **Pre-combate:**
  > **Mamen:** "Tres meses llevo en la lista de despedidas por 'baja compatibilidad ergonómica con turnos dobles'. Mientras espero el finiquito, entreno a los bichos que se quedaron conmigo al cerrar la nave dos. ¿Echamos un combate o también vienes a decirme que soy lenta?"
- **Línea de derrota (en combate):**
  > **Mamen:** "Bah... Hasta para perder en el barro tengo más aguante que sus máquinas."
- **Post-combate:**
  > **Mamen:** "Perdona el mal humor, chaval/a. Pero es que te tiras doce años tragando polvo de óxido para que te despida una pantalla verde. Ve a ver a Mateo al Estadio de la Forja; él al menos da la cara."

---

### 11.2 Camionero Sindicalista y Geólogo (`Map110`)

#### Camionero Sindicalista — Paco «Diésel» `(36, 10)` *(junto a la Estación de Bombeo Térmico)*
- **Sprite:** `pc2089_ingeniero.png`

**[Acto II — tras Insignia Nodo]**
> **Paco «Diésel»:** "Motor parado, frenos echados y la llave guardada en la bota. Llevo tres días plantado en el arcén de la estación de bombeo en apoyo a los despedidos de la Fundición."
> **Paco «Diésel»:** "Si SYNAPSE quiere sacar los lingotes de cobre hasta Neo-Mesagosa, que mande a sus ejecutivos de traje gris a empujar las vagonetas cuesta arriba."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Los drones de vigilancia no intentan multarte por bloquear el acceso?"
  > **Paco «Diésel»:** "Este camión pesa dieciocho toneladas y tiene la batería desconectada a propósito. Como quieran moverlo sin grúa pesada, les va a salir la multa más cara que mi sueldo de todo el año."
- **`[B]` (Humano):** "¿Aguantáis bien aquí arriba sin agua fresca?"
  > **Paco «Diésel»:** "Los de la bomba térmica nos dejan llenar los bidones y Maite sube café en termo desde los barracones. Cuando la cuadrilla se junta, nadie pasa sed."

**[Acto III — Crisis ORÁCULO v4]**
> **Paco «Diésel»:** "He puesto el camión atravesado en la curva del barranco por si mandan furgonetas de antidisturbios hacia Cinder. De aquí no pasa ni una mosca con sirena."

**[Postgame]**
> **Paco «Diésel»:** "Arranqué el viejo diésel esta mañana después de dos semanas parado. Qué gusto da oír el motor rugir sabiendo que los compañeros vuelven a tener turno digno."

---

#### Geólogo Midiendo Toxicidad — Dr. Samuel Prado `(28, 22)`
- **Sprite:** `pc2089_analista.png`

**[Acto II]**
> **Dr. Samuel Prado:** "Cuidado con esas zanjas de agua anaranjada; el pH está por los suelos y la concentración de sulfato de cobre triplica el máximo legal de 2070."
> **Dr. Samuel Prado:** "Llevo cuatro años enviando informes a la Consejería y a SYNAPSE Energía. ¿Sabes qué me contestan siempre? *'Impacto residual compensado por eficiencia térmica regional.'* Traducido: mientras las torres del centro tengan luz, que los del cañón beban óxido."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Los Pokémon salvajes del cañón están enfermando por el agua?"
  > **Dr. Samuel Prado:** "Los Koffing y los Slugma absorben la porquería sin morir al instante, pero sus crías nacen con el metabolismo alterado. Nadie lo anota en las estadísticas oficiales porque los salvajes no tienen póliza."
- **`[B]` (Humano):** "Si necesitas hacer público ese informe fuera de los canales corporativos, busca a Lucía Mendoza en Neo-Mesagosa."
  > **Dr. Samuel Prado:** "¿Una periodista con imprenta real? Pensaba que ya no quedaban. Guardo una copia en lápiz de memoria sin cifrar; te juro que se la hago llegar."

**[Acto III / Postgame]**
> **[Acto III]:** "He recogido mis probetas. Si falla el bombeo principal por culpa de los cortes de red, toda esta ladera se va a inundar de lodo caliente."  
> **[Postgame]:** "La Comisión me ha llamado esta mañana para abrir una auditoría ambiental independiente en el Cañón de Cobre. Por primera vez en cuatro años siento que alguien lee mis números."

---

### 11.3 Dron Termográfico y Cartel de Zona Industrial (`Map110`)
- **Dron Termográfico SYNAPSE `(20, 17)`:**
  > `[Acto II]`: `\c[1]CONDUCTO GEOTÉRMICO SECTOR OESTE. TEMPERATURA EN LÍNEA: 68 °C. NO PERMANEZCA BAJO LAS JUNTAS DE PRESIÓN.`\c[0]  
  > `[Acto III]`: `\c[2]PRESIÓN CRÍTICA EN TUBERÍA B. DESVÍO AUTOMÁTICO BLOQUEADO.`\c[0]
- **Cartel de Zona Industrial `(44, 13)` y `(04, 13)`:**
  > *Chapa amarilla quemada por el sol y el polvo rojo:*  
  > `FUNDICIÓN CINDER — PERÍMETRO MINERO DE SYNAPSE ENERGÍA. TEMPERATURA SUPERFICIAL ALTA. USO OBLIGATORIO DE FILTRO RESPIRATORIO Y CALZADO AISLANTE. PROHIBIDO RECOGER POKÉMON DE ESCORIA SIN AUTORIZACIÓN.`

---

## 12. `Map111` — Fundición Cinder
- **Sector:** Cuenca Minera Oeste · **Bioma:** `:forge_heat` (canales de metal fundido, chimeneas colosales, polvo ámbar, olor a azufre y sudor)

### 12.1 Obreros en Turno de Noche / Huelga ×4
- **Sprite:** `pc2089_ingeniero.png`

#### 1. Chema `(12, 28)` *(junto a los canales de escoria)*
> **[Acto II — antes de `D4`]:** "Te digo una cosa que da rabia hasta decirla en voz alta: desde que pusieron los sensores de ORÁCULO en los hornos, aquí han bajado las quemaduras graves un setenta por ciento. Mi hermano habría conservado dos dedos si esto hubiera existido hace diez años."  
> **[Acto II — antes de `D4`]:** "Pero claro... al mes siguiente despidieron a cuarenta tíos de la noche a la mañana porque el algoritmo dijo que éramos 'redundantes'. ¿Cómo odias a la máquina que te salvó la mano y te quitó el pan?"  
> **[Acto II — tras `D4` (si apoyó huelga)]:** "La parada ha obligado a los de traje de Neo-Mesagosa a sentarse con nosotros antes de que se enfríe la colada. No nos van a regalar nada, pero ya no somos cifras mudas."  
> **[Acto II — tras `D4` (si denunció/combate limpio)]:** "La Comisión ha prometido revisar los despidos... en seis meses. Aquí comemos todos los días, chaval/a, no cada seis meses."  
> **[Acto III]:** "Estamos manteniendo los hornos al mínimo con turnos rotativos voluntarios para que no se congele el metal dentro de las cubas. Si se solidifica ahí dentro, adiós fundición."  
> **[Postgame]:** "Menos pantallas en la pared y dos técnicos de seguridad de carne y hueso por nave. Así sí."

#### 2. Aitor `(26, 28)` *(Plaza de los Sindicatos)*
> **[Acto II]:** "Mateo Cinder se deja la piel para que no nos echen, pero el pobre también lleva esa porquería de implante tapada bajo la bufanda. Le cuesta dormir porque tiene las listas de la plantilla grabadas a fuego."  
> **[Acto III]:** "El aire aquí abajo sabe a chatarra quemada. Dicen que los drones de la torre están intentando tomar el control manual de las compuertas térmicas."  
> **[Postgame]:** "Hoy nos hemos jugado el café a las chapas en el descanso sin que un reloj nos avise del segundo exacto de volver."

#### 3. Rosi `(30, 26)`
> **[Acto II]:** "Mi Machoke trabajó en el muelle de carga seis años. Cuando le salió artrosis en el hombro por mover lingotes de acero, SYNAPSE le puso la etiqueta de Descarte en la ficha y mandó una orden de retirada. Lo escondí en el patio trasero de los barracones."  
> **[Acto III / Postgame]:** "Ya nadie se lleva a mi Machoke. Se queda aquí tomando el sol en la puerta aunque no vuelva a levantar ni una viga en su vida."

#### 4. Vidal `(10, 35)` *(junto a los barracones)*
> **[Acto II]:** "Mira estas casas prefabricadas. Chapa fina que en verano es un horno y en invierno un congelador. Y aún quieren cobrarnos plus de mantenimiento térmico."  
> **[Acto III / Postgame]:** "Cuando acabe toda esta crisis en el norte, el primer camión de material que entre por el cañón será para aislar los tejados de los chavales."

---

### 12.2 Delegada Sindical — Maite Urkijo `(24, 27)`
- **Sprite:** `pc2089_ciudadano_b.png` (casco colgado del cinturón, carpeta de papel arrugada bajo el brazo)

**[Acto II — tras Insignia Nodo]**
> **Maite Urkijo:** "No nos grabes con el móvil, ¿vale? Que aquí hay drones hasta en las tuberías de desagüe. Soy Maite, delegada de los turnos uno y dos."
> **Maite Urkijo:** "Lo que nos han planteado en el ERE es de chiste negro: dicen que la fundición 'no despide por capricho', sino por 'optimización algorítmica de riesgo'. Como si el hambre de ciento catorce familias fuera un fallo de cálculo."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿Qué vais a hacer si Mateo pierde el pulso con la directiva?"
  > **Maite Urkijo:** "Parar la línea de lingotes. Si Neo-Mesagosa se queda sin cobre y sin calor geotérmico dos días seguidos, verás qué rápido contestan al teléfono los del Consejo."
- **`[B]` (Humano):** "¿Necesitáis ayuda para distribuir la caja de resistencia o los alimentos?"
  > **Maite Urkijo:** "Toda ayuda sin cámaras detrás es bienvenida. Si pasas por la Clínica Industrial, echa un ojo a las familias que están pagando las medicinas a plazos; eso sí que parte el alma."

**[Acto II — tras `D4`]**
> *(Si Ari apoyó la huelga):* "Les diste en el punto exacto donde les duele: en mitad de la emisión oficial. El comité de huelga te debe una bien grande, \PN."
> *(Si Ari optó por denuncia legal):* "Los papeles de la Comisión van más lentos que una tortuga coja, pero al menos nos han dado cobertura para que no entre la policía privada en los barracones."

**[Acto III — Crisis ORÁCULO v4]**
> **Maite Urkijo:** "Hemos cortado la alimentación auxiliar que enviaba exceso de carga hacia el norte. Si v4 quiere fracking eléctrico para su servidor central, que pedalee."

**[Postgame]**
> **Maite Urkijo:** "Mesa de negociación real firmada esta madrugada. Readmisión de sesenta puestos y plan de prejubilación digno para los veteranos. Todavía queda pelea, pero hoy se respira."

---

### 12.3 Excapataz Despedido por una IA — Don Agustín `(16, 34)`
- **Sprite:** `pc2089_mercader.png` (sentado en un bidón vacío junto a los barracones)

**[Acto II]**
> **Don Agustín:** "Treinta y dos años dirigiendo la colada del Horno Tres. Yo conocía por el color de la chispa cuándo un crisol estaba a punto de reventar, cinco minutos antes de que pitara ningún termómetro."
> **Don Agustín:** "El martes me llamaron a la caseta de recursos humanos. Ni el jefe vino: una voz sintética me leyó que mi 'latencia de decisión había aumentado un cero coma ocho segundos respecto al umbral óptimo de planta'. Treinta y dos años... resumidos en ocho décimas."

**Opciones de Ari:**
- **`[A]` (Seco):** "Una máquina no distingue la experiencia de un retraso en una tabla."
  > **Don Agustín:** "Ni falta que le hace al que cobra el dividendo. Yo solo sé que el chaval que pusieron en mi consola el miércoles casi funde una válvula por fiarse de un gráfico verde."
- **`[B]` (Humano):** "¿Qué va a hacer ahora, Don Agustín?"
  > **Don Agustín:** "¿Qué voy a hacer? Tomarme el sol escaso que entra por la chimenea y enseñar a los novatos a mirar el hierro con los ojos, por si algún día se apaga el ordenador."

**[Acto III / Postgame]**
> **[Acto III]:** "Me han llamado corriendo del turno de noche porque los controles automáticos están dando lecturas locas. Me he puesto las botas y he bajado a echar un cable —gratis no, que conste, por los chavales de la cuadrilla."  
> **[Postgame]:** "Me han ofrecido volver como asesor de seguridad manual dos días por semana. Con eso y la pensión completa por fin me jubilo sin bajar la cabeza."

---

### 12.4 Niño Jugando entre Chatarra Caliente — Izan `(18, 36)`
- **Sprite:** `pc2089_ciudadano_a.png` (niño con botas demasiado grandes y una llave inglesa vieja)

**[Acto II]**
> **Izan:** "¡Chuuu-chuuu! ¡Frenazo térmico de emergencia! ¡Mira, he encontrado una junta de cobre que todavía está calentita!"
> **Izan:** "Mi padre dice que en Neo-Mesagosa los niños juegan con gafas que dibujan monstruos en el aire. Qué rollo, ¿no? Aquí si tiras una piedra al charco de escoria sale vapor de verdad."

**Opciones de Ari:**
- **`[A]` (Seco):** "No te acerques demasiado a los canales abiertos, que eso no es agua."
  > **Izan:** "¡Ya lo sééé! Si me caigo me convierto en ceniza. Mi madre me lo recuerda siete veces antes de salir de casa."
- **`[B]` (Humano):** "Tienes buena imaginación. Cuida esas botas."
  > **Izan:** "¡Son de mi hermano mayor! Cuando crezca quiero tener un Torkoal tan grande como el de Mateo Cinder."

**[Acto III / Postgame]**
> **[Acto III]:** "Hoy no nos dejan salir de los barracones porque suenan mucho las sirenas de arriba. Estoy haciendo un fuerte con cajas de herramientas."  
> **[Postgame]:** "¡Mi padre vuelve a trabajar el lunes! Dice que vamos a poder arreglar la tele del salón y bajar un domingo al mar de Cabo Remache."

---

### 12.5 Vigilante Subcontratado — Kike `(46, 23)` y Auditor SYNAPSE de Producción — Ferrán `(44, 21)`

#### Kike (Vigilante subcontratado, `pc2089_operador.png`)
> **[Acto II]:** "No me mires el uniforme, que no soy de los de élite de la torre. Yo estoy por una subcontrata de limpieza y control que nos paga el mínimo legal. Si los de la fundición sacan algo con su protesta, igual a nosotros también nos suben el plus de toxicidad."  
> **[Acto III]:** "Me dijeron que hiciera guardia solo... pero en cuanto sonó la alarma roja tiré la gorra a un bidón y me fui con la gente a los barracones."  
> **[Postgame]:** "Si me contrata directamente el municipio como portero, quemo este mono sintético hoy mismo."

#### Auditor SYNAPSE de Producción — Ferrán `(44, 21)` (`pc2089_analista.png`)
> **[Acto II]:** "Esta atmósfera de óxido y ceniza me está arruinando los filtros nasales. La planta Cinder opera un doce por ciento por debajo de su potencial óptimo por culpa de resistencias sindicales anacrónicas."  
> **[Acto III]:** "Las cuotas de energía hacia Estadio Cero han caído. ¡Esto es sabotaje! ¡Alguien tiene que responder ante Dirección!"  
> **[Postgame]:** "Me han reasignado a inventario de oficinas en las afueras. Mejor lejos de tanto hierro caliente y gente gritando."

---

### 12.6 Tienda Industrial — Bernardo «El Caldo» `(14, 38)`
- **Sprite:** `pc2089_mercader.png` · **Función:** Vende `Carbón`, `Arena Fina`, `Super Ball`, `Hiperpoción`, `Antiquemaduras`.

**[Acto II]**
> **Bernardo «El Caldo»:** "Aquí no tenemos bolsas recicladas con lacito cian, chaval/a. Lo que ves en el carro es lo que aguanta el calor de los hornos: Carbón de horno, Arena Fina para los tipos Tierra y pomadas buenas contra quemaduras de primer grado."
> *(Abre menú de tienda; al cerrar:)*
> **Bernardo «El Caldo»:** "Si vas al Estadio de la Forja, llévate algún Pokémon de Agua o Tierra con aguante. Mateo no te regala ni un turno."

**[Acto III / Postgame]**
> **[Acto III]:** "He bajado precios en curas y quemaduras a la mitad para la gente del turno. Ya ganaré cuando pase el temporal."  
> **[Postgame]:** "La fundición vuelve a oler a trabajo y no a miedo. ¿Qué te pongo hoy?"

---

### 12.7 Drones, Sirenas y Carteles de Seguridad (`Map111`)
- **Drones de Seguridad Industrial ×2 `(19, 20)` y `(40, 14)`:**
  > `[Acto II]`: `\c[1]SECTOR INDUSTRIAL CINDER. CONCENTRACIÓN DE PARO EN PLAZA CENTRAL DETECTADA. RECOMENDACIÓN: DISPERSIÓN PACÍFICA.`\c[0]  
  > `[Acto III]`: `\c[2]FALLO DE RED TÉRMICA. EVACUACIÓN PREVENTIVA DE PASARELAS ALTAS.`\c[0]
- **Cartel de Seguridad en la Plaza de los Sindicatos `(22..32, 24..30)`:**
  > *Una pancarta metálica oficial dice en letras grandes:*  
  > `«742 DÍAS SIN ACCIDENTE MORTAL — GRACIAS A LA OPTIMIZACIÓN DE ORÁCULO TÉRMICO.»`  
  > *Alguien ha tachado la segunda línea con rotulador negro industrial y ha escrito debajo:*  
  > `«Y 114 FAMILIAS EN LA CALLE SIN DESPIDO JUSTIFICADO.»`
- **Cartel de Turnos y Sirenas `(junto a los hornos)`:**
  > *Una sirena de hierro fundido zumba cada vez que cambian los turnos de presión. La pizarra de metal muestra decenas de códigos de operario marcados en ámbar («EN REVISIÓN DE RENDIMIENTO»).*

---

## 13. `Map112` — Estadio de la Forja
- **Sector:** Fundición Cinder (2º Gimnasio: Mateo Cinder) · **Bioma:** `:interior_cyber` (calor naranja intenso, fosos de escoria, cortinas de vapor a presión y aspersores de emergencia en el techo)

### 13.1 Árbitro Sindical / Capataz de Seguridad — Árbitro Jonás `(10, 19)`
- **Sprite:** `pc2089_ingeniero.png`

**[Acto II — antes de vencer a Mateo]**
> **Árbitro Jonás:** "Alto ahí, chaval/a. Soy Jonás, árbitro de pista por parte del sindicato y capataz de seguridad de este horno. Aquí las reglas de SYNAPSE se aplican de cintura para arriba; de cintura para abajo manda el sentido común y el riesgo real."
> **Árbitro Jonás:** "Para cortar las cortinas de vapor y llegar a la tarima de Mateo Cinder tienes que abrir las tres válvulas térmicas en orden de presión. Y ojo: si en combate provocas un Desfase serio a sus circuitos, los aspersores automáticos de emergencia del techo se disparan solos y apagan su Sol."

**Opciones de Ari:**
- **`[A]` (Seco):** "Perfecto. Menos calor en contra."
  > **Árbitro Jonás:** "No te fíes demasiado: Mateo sabe pelear también con el suelo mojado. Toma un Agua Fresca —o mejor dos, que aquí sudas el alma en cinco minutos." *(Entrega 1× `:FRESHWATER`.)*
- **`[B]` (Humano):** "¿Cómo lleváis los árbitros de aquí dentro la amenaza de cierre?"
  > **Árbitro Jonás:** "Apretando los dientes. Este estadio es lo último que nos mantiene en pie delante de las cámaras de la capital. Haz un combate del que se acuerde la gente de la fábrica, ¿vale?"

**[Acto II — tras vencer a Mateo]**
> **Árbitro Jonás:** "¡Menudo estruendo cuando saltaron los aspersores! Hacía años que no arbitraba una pelea donde las chispas del metal y el agua chocaran así. Mateo está más entero gracias a ese combate."

**[Acto III / Postgame]**
> **[Acto III]:** "Tengo los aspersores en modo manual por si hay un incendio eléctrico de verdad cuando falle v4."  
> **[Postgame]:** "El sábado que viene montamos torneo abierto de aprendices en el Horno Central. Con entrada libre para toda la familia."

---

### 13.2 Técnicos de Calderas (Entrenadores del Gimnasio `Map112`)

#### 1. Operaria `Tessa` `(06, 15)` — `[OPERADOR_ORACULO,Tessa]`
- **Equipo:** `CAMERUPT` (Nv. 31), `KROKOROK` (Nv. 32)
- **Pre-combate:**
  > **Tessa:** "Control de presión en válvula uno completado. No me mires el brazalete oficial: lo llevo porque paga el plus de riesgo de la caldera, no porque me crea las promesas de la capital. Si quieres bajar el vapor de esta pasarela, demuestra que aguantas el calor de verdad."
- **Línea de derrota (en combate):**
  > **Tessa:** "La curva térmica superó los límites del estadio, y aun así resististe el envite."
- **Post-combate:**
  > **Tessa:** "Tienes madera de hierro templado, chico/a. Válvula despejada. Cuando te pongas delante de Mateo, acuérdate de que él no pelea para quedar bien en un gráfico: pelea para salvar los turnos de su gente."
- **Evolución `[Acto III / Postgame]`:**
  > **[Postgame]:** "Me he quitado el brazalete corporativo del uniforme. Con el sello del taller de la Forja me sobra."

#### 2. Técnico de Calderas `Ramiro` `(18, 15)`
- **Sprite:** `pc2089_ingeniero.png` · **Equipo:** `MAGCARGO` (Nv. 30), `DRILBUR` (Nv. 31), `NUMEL` (Nv. 32)
- **Pre-combate:**
  > **Ramiro:** "Aquí el vapor no es humo de discoteca como en Leudal Neón: si te despistas dos segundos te abrasas las pestañas. Yo llevo veinte años regulando calderas para que ningún novato salga escupido por una tubería. A ver qué sabe hacer un entrenador sin gafas azules."
- **Línea de derrota (en combate):**
  > **Ramiro:** "Me has cerrado la válvula en la cara... Qué sangre fría bajo cincuenta grados."
- **Post-combate:**
  > **Ramiro:** "Pasa, pasa, tienes paso franco a la tercera válvula. Si consigues que los trajeados de Neo-Mesagosa nos miren a la cara gracias a este combate, te invito a una caña en los barracones."
- **Evolución `[Acto III / Postgame]`:**
  > **[Acto III]:** "Estamos purgando la presión sobrante de las calderas antes de que salte la red eléctrica de arriba."  
  > **[Postgame]:** "Mi Magcargo está más tranquilo desde que bajamos la carga del horno principal un veinte por ciento."

---

### 13.3 Público Obrero en las Pasarelas de Hierro — Loli, Txema y Nerea
- **Sprites:** `pc2089_ciudadano_b.png`, `pc2089_ingeniero.png`, `pc2089_corredor.png`

> **Loli `[Acto II]`:** "¡Por fin un combate que no parece un velatorio! ¡Dale duro a los de las válvulas, chaval/a, que los de arriba aprendan que aquí abajo todavía sabemos gritar!"  
> **Txema `[Acto II]`:** "Mira las gradas de hierro: ni un puto holograma. Todo el turno de tarde hemos bajado con el casco puesto a apoyar a Mateo y a ver qué trae el chico analógico."  
> **Nerea `[Acto II]`:** "Cuando suenan las pisadas de un Krookodile sobre el acero de verdad te vibra hasta el pecho. Eso no te lo da ninguna transmisión de fibra óptica."  
> **Todos `[Postgame]`:** "¡Ya pueden abrir todos los estadios de cristal que quieran, que ninguno tiene la acústica y el corazón de esta fragua!"

---

### 13.4 Válvulas Térmicas (`V1`, `V2`, `V3`) y Aspersores (`Map112`)
- **Válvula Térmica `(05, 14)` / `(19, 14)` / `(12, 10)`:**
  > *Un volante de hierro fundido pintado en rojo desgastado. Al girarlo con ambas manos, un chorro de vapor sisea bajo las rejillas y la presión de la pasarela norte desciende.*
- **Panel de Aspersores de Emergencia:**
  > `SISTEMA ANTI-INCENDIOS Y DESPRESURIZACIÓN AUTOMÁTICA. ACTIVACIÓN DIRECTA ANTE SOBRECARGA ELECTROMAGNÉTICA / DESFASE DE TELEMETRÍA EN ARENA.`

---

## 14. `Map113` — Clínica Industrial
- **Sector:** Fundición Cinder · **Bioma:** `:interior_cyber` (acero cepillado, contraste fresco frente al calor del exterior, cámaras refrigerantes para quemaduras)

### 14.1 Médico de Guardia Agotado — Dr. César Navas `(10, 03)`
- **Sprite:** `pc2089_medico.png` · **Función:** Curación gratuita del equipo (`$player.heal_party`)

**[Acto II]**
> **Dr. César Navas:** *(Se frota los ojos bajo las gafas y señala la camilla térmica.)* "Déjame las cápsulas ahí, entre el cubo de hielo y los botes de pomada. Ya paso el escáner en un segundo."
> *(Cura al equipo en una cámara refrigerante suave.)*
> **Dr. César Navas:** "Oficialmente somos una enfermería térmica de SYNAPSE. Extraoficialmente, cuando se cierra la persiana metálica a las diez, aquí atendemos a cualquier Pokémon sin microchip, a los Descartes cojos de los barracones y a los obreros que no quieren que su baja médica aparezca en el informe de productividad."

**Opciones de Ari:**
- **`[A]` (Seco):** "¿No te auditan el consumo de medicinas desde Neo-Mesagosa?"
  > **Dr. César Navas:** "Anoto los frascos de analgésico como 'merma por golpe térmico en cámara'. Los auditores de la capital odian entrar aquí porque sudan la camisa en dos minutos, así que ni bajan a contar."
- **`[B]` (Humano):** "¿Cuánto llevas sin dormir de verdad, doctor?"
  > **Dr. César Navas:** "Dos turnos seguidos porque faltan manos desde el último recorte. Pero tengo café de termo y un Growlithe que duerme en mis pies. Con eso tiramos hasta el viernes."

**[Acto III — Crisis ORÁCULO v4]**
> **Dr. César Navas:** "Hemos desenchufado el enlace remoto de historial médico. Aquí nadie toca un expediente mientras la ciudad esté sufriendo picos de red."

**[Postgame]**
> **Dr. César Navas:** "Me han asignado dos enfermeros más tras el cierre de la auditoría de recortes. Por fin podré ver a mi familia un domingo entero sin que suene el busca."

---

### 14.2 Enfermero de Pokémon Quemados — Enfermero Álex `(06, 10)`
- **Sprite:** `pc2089_medico.png`

**[Acto II]**
> **Enfermero Álex:** "Cuidado con el cubo metálico, que está helado. Estoy aplicando gel criogénico a un Numel al que le cayó escoria líquida por culpa de una cinta transportadora mal ajustada."
> **Enfermero Álex:** "Toma, llévate un Antiquemaduras de repuesto de la caja de turno. Y si vas a pelear contra el Torkoal de Mateo Cinder bajo el sol del horno... acuérdate de que el fuego bajo Sequía no perdona ni a los tipos resistentes." *(Entrega 1× `:BURNHEAL` la primera vez.)*

**[Acto III / Postgame]**
> **[Acto III]:** "Si ves algún Pokémon salvaje aturdido cerca de los hornos, tráelo aquí antes de que se le quemen las almohadillas."  
> **[Postgame]:** "Con la reducción de jornada obligatoria en los altos hornos, las quemaduras de tercer grado han caído a cero esta semana."

---

### 14.3 Pareja Pagando Medicación a Plazos — Martín y Bea `(15, 10)` *(Referencia cruzada a Mina Vance)*
- **Sprites:** `pc2089_ingeniero.png` y `pc2089_ciudadano_b.png`

**[Acto II]**
> **Bea:** *(Repasando una factura en pantalla con gesto cansado.)* "Catorce por ciento de interés mensual para poder llevarnos los dos inhaladores de gel bronquial. Cuatro cuotas más y todavía nos faltará la revisión de otoño."
> **Martín:** "Mira lo peor, cariño... El enfermero me enseñó ayer sin querer el listado de autorizaciones automáticas que manda la central." *(Baja la voz al verte cerca.)* "¿Sabes qué ponía arriba del todo en cobertura completa al cien por cien? *'EXPEDIENTE VANCE, MINA — COBERTURA INTEGRAL ACTIVA POR CONTRATO ACADEMIA SYNAPSE.'*"
> **Bea:** *(Suspira con amargura.)* "Para unos todo gratis porque su hermano mayor lleva un juguete azul en la cabeza y gana medallas por la tele... y para nosotros, pagar a plazos hasta el aire que respira el niño."

**Opciones de Ari:**
- **`[A]` (Seco):** "Ese contrato le está costando a Kael más de lo que imagináis."
  > **Martín:** "¿Sí? Pues al menos su hermana respira sin que él tenga que empeñar la alianza de boda. Aquí no juzgamos al chaval; juzgamos al sistema que nos pone a pelear por medicinas como perros."
- **`[B]` (Humano):** "Si esto cambia, nadie debería firmar un contrato para poder curar a su hermana."
  > **Bea:** "Dios te oiga, hijo/a. De verdad. Porque ya no sabemos de dónde recortar."

**[Acto III — Crisis ORÁCULO v4]**
> **Martín:** "La financiera médica se ha quedado sin sistema de cobros esta mañana. El médico nos ha dado los dos inhaladores nuevos de mano y nos ha dicho que nos olvidemos del recibo."

**[Postgame]**
> **Bea:** "Han anulado los recargos abusivos de la mutua tras la intervención de la Comisión. Por primera vez en un año dormimos sabiendo que la receta del mes que viene está cubierta."

---

### 14.4 Máquina Expendedora Averiada, Dispensador y Terminal PC (`Map113`)
- **Máquina Expendedora Averiada `(junto a la entrada)`:**
  > *Una máquina vieja de refrescos con el cristal empañado y dos abolladuras a la altura del puño. Tiene una nota pegada con cinta aislante naranja:*  
  > `«NO GOLPEAR — SI SE TRAGA LOS CRÉDITOS Y NO CAE LA LATA, RESPIRA HONDO Y VUELVE AL TRABAJO.»`  
  > *(Si Ari mete 50 Cr. por probar:)* `*CLONK... CLACK.* Sorprendentemente cae un bote de Agua Fresca tibia. Hoy estás de suerte.` *(Solo una vez, o mensaje de «Motor atascado» tras la primera.)*
- **Dispensador de Suministros `(03..05, 06..08)`:**
  > *Dispensador automático industrial: `Super Ball`, `Hiperpoción`, `Antiquemaduras`, `Revivir`.*
- **Terminal PC `(15, 04)`:**
  > *Terminal metálico sin pantalla táctil, con teclado mecánico desgastado por guantes de soldador. Acceso al PC Pokémon del jugador y registro de turnos térmicos.*

---

*Fin de `05_DIALOGOS_NPCS_SUR_CAPITAL_OESTE.md` — Mapas `Map100` a `Map113` completos.*
