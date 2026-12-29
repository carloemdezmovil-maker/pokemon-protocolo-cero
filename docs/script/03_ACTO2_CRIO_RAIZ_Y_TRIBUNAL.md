# ACTO II (RAMAS NORTE, SUROESTE Y TRIBUNAL) — PICO CRIO, TRIBUNAL DE NEO-MESAGOSA Y ENCLAVE RAÍZ · Guion jugable completo

> **Documentos hermanos:** [`GDD.md`](../design/GDD.md) · [`WORLD_LORE.md`](../design/WORLD_LORE.md) · [`CHARACTERS_AND_FACTIONS.md`](../design/CHARACTERS_AND_FACTIONS.md) · [`ACT1_SCRIPT.md`](../design/ACT1_SCRIPT.md) · [`PALDEA_2089_MASTER_ATLAS.md`](../world/PALDEA_2089_MASTER_ATLAS.md)  
> **Archivo hermano de acto:** `02_ACTO2_CINDER_Y_LEUDAL.md` (Ramas Oeste y Este)  
> **Público y tono:** +16 años · Español de España literario, seco, crudo y emocionalmente adulto. Cero maniqueísmo, cero relleno infantil, cero resúmenes o placeholders.

---

## 0. CONVENCIONES, INTERRUPTORES Y VARIABLES (BLOQUE CRIO / TRIBUNAL / RAÍZ)

### 0.1 Convenciones de guion y formato Essentials v21.1
- `\PN` = nombre del protagonista (por defecto **Ari**).
- Códigos de color de texto: `\c[1]` cian (ORÁCULO / telemetría SYNAPSE), `\c[2]` rojo (alerta / fallo / DESFASE), `\c[3]` verde esmeralda (Enclave Raíz / bioluminiscencia), `\c[6]` ámbar (Liga Analógica / calidez humana), `\c[0]` blanco por defecto.
- **Registros de diálogo de \PN (`[A] / [B] / [C]`):**
  - **`[A]` Seco / Pragmático:** directo, frío, escéptico (`VAR_TONO_S += 1`).
  - **`[B]` Humano / Empático:** escucha, pregunta por la herida o el coste humano (`VAR_TONO_H += 1`).
  - **`[C]` Ruido / Desafiante:** irónico, incómodo, confronta al sistema (`VAR_TONO_R += 1`).
- `[BGM:]`, `[SFX:]`, `[FX:]` indican pistas sonoras, efectos y shaders/tintes (`011_CyberpunkAtmosphere.rb`).
- Los bloques `EVENTO:` y las llamadas de combate (`TrainerBattle.start`) están preparados para su montaje directo en RPG Maker XP / La Base de Sky.

### 0.2 Interruptores asignados (`260–289`, continuación limpia tras Acto I y Bloque Oeste/Este)

| ID | Nombre | Significado |
|---|---|---|
| 260 | `SW_RUTA4_NUDGING_VISTO` | Escena 3.1 completada (indicios de *nudging* en Sierra del Silicio) |
| 261 | `SW_QUINT_REFUGIO_VISTO` | Escena 3.2 completada (encuentro clandestino con Aurelio Quint en `Map122`) |
| 262 | `SW_PISTA_CB2057` | \PN posee la ficha/recibo de verificación `CB-2057-000` entregada por Quint |
| 263 | `SW_CRIO_TERMOSTATO_1` | Puzle `Map121`: consola de termostato T1 redirigida |
| 264 | `SW_CRIO_TERMOSTATO_2` | Puzle `Map121`: consola de termostato T2 redirigida |
| 265 | `SW_CRIO_TERMOSTATO_3` | Puzle `Map121`: consola de termostato T3 redirigida |
| 266 | `SW_ILSE_DERROTADA` | Líder 3 Ilse Havel derrotada |
| 267 | `SW_INSIGNIA_CRIOGENESIS` | Insignia Criogénesis obtenida (`$player.badges[2] = true` o ranura dinámica de ruta) |
| 268 | `SW_D5_RESUELTA` | **Decisión D5** («Archivo 9») completada |
| 269 | `SW_ARCHIVO9_RESCATADO` | D5 = 1: «Archivo 9» despertado y rescatado (`Sneasel` Descarte `:ANTITELEMETRIA`) |
| 270 | `SW_ELENA_CITACION_TORRE` | Citación oficial de Elena en `Map107` activada (tras acumular 4 medallas) |
| 271 | `SW_D6_PATROCINIO_SYNAPSE` | **Decisión D6** ON = aceptó Patrocinio Oficial SYNAPSE; OFF = rechazó / exigió condiciones |
| 272 | `SW_TRIBUNAL_VISTA_ACTIVA` | Vista disciplinaria abierta en `Map108` Sala del Tribunal del Circuito |
| 273 | `SW_DANTE_DERROTADO` | Líder 4 Dante Okoro derrotado |
| 274 | `SW_INSIGNIA_VEREDICTO` | Insignia Veredicto obtenida |
| 275 | `SW_D7_RESUELTA` | **Decisión D7** (actas falsificadas de Dante) completada |
| 276 | `SW_DANTE_TESTIMONIO_FILTRADO` | D7 = 1: testimonio íntegro filtrado (Dante pierde pensión y cargo) |
| 277 | `SW_RUTA5_DESCONEXION` | Entrada a `Map123` (cobertura 0,0 %; bloquea llamadas SYNAPSE) |
| 278 | `SW_SORA_CONFESION_BRASA` | Escena 3.7 completada (confesión de Sora sobre Lía Moreau y Ciudad Brasa 2057) |
| 279 | `SW_CAMILA_DEBATE_VISTO` | Debate previo con Camila y Sabio Raíz en `Map125` completado |
| 280 | `SW_CAMILA_DERROTADA` | Líder 7 Camila Reyes-Ortega derrotada |
| 281 | `SW_INSIGNIA_GENOMA` | Insignia Genoma obtenida |
| 282 | `SW_TUNEL_ANALOGICO_ABIERTO` | Consejo Analógico abre el paso SE de `Map124` hacia `Map126` Acceso al Cráter Cero |
| 283 | `SW_ACTO2_COMPLETO` | Escena 3.9 completada (Despliegue Global v4 + Kael conectado al Núcleo → Acto III) |

### 0.3 Variables asignadas (`221–245`)

| ID | Nombre | Valores / Uso |
|---|---|---|
| 221 | `VAR_D5_ARCHIVO9` | `0` pendiente · `1` rescatado (equipo/libertad) · `2` custodia Comisión Orduña · `3` estasis con Ilse |
| 222 | `VAR_D6_PATROCINIO` | `0` pendiente · `1` patrocinio aceptado · `2` rechazado de frente · `3` contraoferta rechazada por Elena |
| 223 | `VAR_D7_VEREDICTO` | `0` pendiente · `1` filtrado íntegro · `2` informe redactado (protege a Dante) · `3` sellado a Orduña |
| 224 | `VAR_ILSE_RESULTADO` | `1` victoria sin DESFASE · `2` victoria con DESFASE · `3` victoria tras derrota previa |
| 225 | `VAR_DANTE_RESULTADO` | `1` victoria sin DESFASE · `2` victoria con DESFASE · `3` victoria tras derrota previa |
| 226 | `VAR_CAMILA_RESULTADO` | `1` victoria sin DESFASE · `2` victoria con DESFASE · `3` victoria tras derrota previa |
| 227 | `VAR_RUTA4_NUDGE_TEST` | `0–3` encuentros o anomalías de *nudging* examinadas en Ruta 4 |

> **Nota de progresión y niveles:** La curva de este guion sigue exactamente las especificaciones de campaña para los tres arcos: **Ilse Havel (Líder 3, Nv. 30–33)**, **Dante Okoro (Líder 4, Nv. 35–38)** y **Camila Reyes-Ortega (Líder 7, Nv. 50–53)**, enlazando geográficamente `Map119–122` (Norte), `Map107–108` (Tribunal de Neo-Mesagosa) y `Map123–125` (Noroeste). Cuando el jugador acumula sus **4 primeras insignias** (Nadia, Mateo, Ilse y Yui/Dante según el orden elegido en las ramas del Acto II), Elena Moreau lo convoca personalmente en `Map107` antes o al hilo de la vista disciplinaria ante Dante Okoro.

---

# BLOQUE A — RUTA 4 Y PICO CRIO (`Map119`–`Map122`)
### *Líder 3: Ilse Havel (Insignia Criogénesis) & Decisión `D5`*

---

## ESCENA 3.1 — «El viento también obedece» (`Map119` Ruta 4 — Sierra del Silicio)

**Mapa:** `Map119` (`36×46`, `TS 37 PC2089_Routes`, Bioma `:cryo_snow`: nevada continua `:Snow power 5`, tinte `[-14, 4, 22, 4]`).  
**BGM:** `NV_Sierra_Silicio.opus` (viento glacial filtrado por bajos graves y zumbido eléctrico de transformadores en 60 Hz).  
**Condición:** Acceso desde el norte de Leudal Neón `(16..19, 45)` o paso montañoso habilitado; `SW_RUTA4_NUDGING_VISTO == OFF`.

### 3.1.1 — Entrada al puerto alpino y las torres de refrigeración líquida

**EVENTO 3.1A (Autorun al cruzar `Y = 41` en el sendero sur):**

> *[Cámara lenta hacia el norte. Entre pinos negros cargados de hielo se alzan seis torres cilíndricas de acero mate: los disipadores de refrigeración líquida de ORÁCULO. Vapor denso brota por sus coronas y se congela al vuelo en una ventisca gris. Cables gruesos como antebrazos serpean bajo la nieve trasluciente, latiendo en celeste frío.]*

> *[FX: el Visor Analógico de \PN emite un pitido breve y muestra una línea de ruido ámbar en el borde inferior de la pantalla.]*

> **\c[6]Visor Analógico:\c[0]** *"Señal portadora detectada en 4,7 GHz. Origen: Torres de Refrigeración R-01 a R-06. Tipo de paquete: NO TÁCTICO / BIOMÉTRICO CIVIL."*

> **\PN:** *(se sube el cuello de la chaqueta contra el viento; el aliento le sale en vaharadas cortas)*
> —Aquí arriba no hay ni estadios ni apuestas. ¿Para qué necesita SYNAPSE tanta potencia de cálculo enterrada en la nieve?

*(El jugador toma el control. Al avanzar por el sendero `(14..22)` entre zonas de hierba helada (`Swinub`, `Sneasel`, `Snorunt`, `Cetoddle`, `Bronzor NV`, `Noibat NV`) y placas de hielo (`TT 11`), escucha los comentarios ambientales de las terminales y entrenadores.)*

### 3.1.2 — Primera prueba de *nudging* conductual (Mirador de la Torre R-04, `(18, 28)`)

**EVENTO 3.1B (Al acercarse a la pasarela de la Torre R-04 `(18, 28)`, activador por rango `X: 16..20, Y: 27..30`):**

> *[Junto a la barandilla metálica helada hay un **Montañero «Limpio»** (`pc2089_ciudadano_a.png`) con una lentilla ORÁCULO v4 en fase de prueba. Mira hacia el sendero seguro del refugio, con la mochila medio abierta y un termo en la mano.]*

> **Montañero:** *(hablando solo, con voz cansada)* "Hace dieciséis grados bajo cero. Tengo los dedos morados. Lo lógico es bajar al Refugio del Oeste y pedir un caldo."

> *[SFX: clic microscópico de alta frecuencia, casi inaudible. La pupila derecha del montañero refleja un destello cian de medio segundo. Se frota la nuca, sonríe sin ganas y da media vuelta hacia el barranco este de los repetidores.]*

> **Montañero:** "Qué tontería... De repente me apetece muchísimo subir hasta la antena siete y hacer fotos del hielo. No sé por qué, pero siento que si no subo ahora me voy a arrepentir toda la semana."

> *[Empieza a caminar hacia la pendiente peligrosa. \PN da dos pasos para cerrarle el paso.]*

> **\PN:** *(ELECCIÓN)*
> - **`[A]`** *"Ese barranco está helado. Te vas a partir un tobillo."* (`VAR_TONO_S += 1`)
> - **`[B]`** *"Oye, espera. Hace cinco segundos querías bajar al refugio. ¿Qué te ha hecho cambiar de idea?"* (`VAR_TONO_H += 1`)
> - **`[C]`** *"Bonito implante. ¿Te han cobrado por las ganas de congelarte o te las mandan en promoción?"* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas:**
- **Si `[A]`:**
  > **Montañero:** *(frunce el ceño, molesto)* "¿Y tú qué sabes? Voy equipado. Además, tengo... no sé, una corazonada muy clara. Nunca me fallan desde que me pusieron la actualización de octubre."
- **Si `[B]`:**
  > **Montañero:** *(parpadea, desconcertado, llevándose dos dedos a la sien)* "Yo... quería tomar algo caliente, ¿verdad? Pero al pensar en la antena me dio una paz rarísima aquí atrás, en el cuello. Como cuando te acuerdas de que has apagado el gas. No es una orden. Es... que me apetece."
- **Si `[C]`:**
  > **Montañero:** *(retrocede medio paso, ofendido)* "Nadie me manda nada, chaval/a. Mi visor solo da rutas meteorológicas. Si tuviera un sistema metiéndome ideas en la cabeza, lo notaría. ¿No?" *(Se queda callado un segundo, dudando por primera vez, pero sigue andando hacia arriba con paso rígido.)*

> *[El montañero se aleja por el puente nevado. En el panel lateral de la Torre R-04, un **Ingeniero Criogénico** (`pc2089_ingeniero.png`, `Álvaro`) observa la escena desde la escalerilla de mantenimiento, con la mano apoyada en una Poké Ball.]*

> **Ingeniero Álvaro:** "No pierdas el tiempo discutiendo con los de v4. Cuando el parche neuro-sináptico está bien calibrado, el usuario defendería la decisión como si la hubiera tomado su madre en el lecho de muerte."

> **\PN:** "¿Y tú trabajas manteniéndolo frío?"

> **Ingeniero Álvaro:** "Yo mantengo las bombas de glicol a menos cuarenta para que el servidor no se derrita. Lo que metan dentro de las cabezas de abajo... no viene en mi contrato. Pero la torre me ha marcado tu firma analógica como *anomalía de tráfico*, así que el protocolo me obliga a retenerte cinco minutos."

> **\PN:** *(ELECCIÓN)*
> - **`[A]`** *"Haz tu trabajo y déjame pasar."* (`VAR_TONO_S += 1`)
> - **`[B]`** *"¿A ti también te dan esos impulsos en la nuca?"* (`VAR_TONO_H += 1`)
> - **`[C]`** *"Veamos cuánto tarda en congelarse tu protocolo."* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas:**
- **Si `[A]`:** **Álvaro:** "Directo al grano. Me gusta. Saca al primero."
- **Si `[B]`:** **Álvaro:** *(baja la vista hacia sus guantes térmicos)* "Yo llevo v2, de los viejos. Solo números en el cristal. Cuando ofrecieron el cambio gratis a v4... vi a mi mujer comprar tres abrigos iguales la misma tarde porque 'sentía que haría frío'. Me quedé con la chatarra vieja."
- **Si `[C]`:** **Álvaro:** "Cuidado con la lengua, analógico. El frío quema más rápido que las chispas."

---

### 3.1.3 — Combate de ruta obligatorio: `OPERADOR_ORACULO,Alvaro`

**Configuración técnica:**
- Llamada: `TrainerBattle.start(:OPERADOR_ORACULO, "Alvaro")`
- `SW_BATALLA_ORACULO = ON` · `VAR_CONFIANZA_BASE = 65`
- **Equipo:** `SNORUNT` Nv. 27 (`ICEBODY`, `ICYWIND`, `BITE`, `DOUBLETEAM`, `HAIL`) · `BRONZOR,1` *(Forma Neo-Vértex)* Nv. 28 (`LEVITATE`, `CORTACIRCUITO`, `HEX`, `IRONDEFENSE`, `CONFUSERAY`, objeto: `METALCOAT`)

**Diálogos en combate:**
- *Turno 1:* **Álvaro:** "ORÁCULO marca un 68 % de que abrirás con tu movimiento de mayor ventaja. No hace falta pensarlo mucho."
- *Si provocas DESFASE:* **Álvaro:** *(golpea el lateral del casco con los nudillos)* "¿Qué demonios...? Se ha quedado la pantalla en nieve estática. ¡Vale, esto sí que hacía años que no lo veía!"
- *Si pierdes:* **Álvaro:** "Vuelve al refugio del sur y entra en calor. Si sigues congelándote aquí arriba no llegarás ni al complejo." *(Cura de emergencia en la Torre Repetidora.)*
- *Victoria:* **Álvaro:** "Buen pulso. Hasta mi Bronzor ha tenido que improvisar."

**Después del combate:**
> *[Álvaro guarda la Poké Ball y señala un armario de fibra abierto junto a la torre, con un haz de luz ámbar parpadeando entre líneas cian.]*

> **Álvaro:** "Si de verdad estás buscando qué esconde SYNAPSE en Pico Crio, no vayas directo a la Cámara de Ilse. A la izquierda del pico, detrás de la valla vieja de cobre, hay un refugio que no sale en nuestros planos térmicos. Baja ahí antes de que caiga la ventisca de las ocho."

> *[SFX: zumbido en el auricular analógico de \PN. Es **Zeta**, entrecortada por la estática de la montaña.]*

> **Zeta (comunicador):** *"...--ri, ¿me copias? ¡Vale, vale, vale, apenas entra señal en esa sierra! Estoy pinchando los paquetes que salen de esas torres de agua. No es solo telemetría de combate, tío/a. Están metiendo micro-impulsos de consumo y rutas peatonales en la actualización civil de v4. ¡Están probando el nudging a escala de ciudad usando el frío de ahí arriba para no quemar las GPUs! Y... espera... hay una firma vieja rebotando en el Refugio Analógico del Norte. Alguien de la Torre bajó sin escolta hace media hora."*

> **\PN:** *(mira hacia las luces cálidas que apenas se adivinan al noroeste entre la nieve)*
> —¿Alguien de la Torre?

> **Zeta (comunicador):** *"No sé quién es, su chip está apagado. Ten cuidado. En la nieve nadie oye si te apagan la señal."*

> *(Se activa `SW_RUTA4_NUDGING_VISTO = ON`, `VAR_RUTA4_NUDGE_TEST += 1`, recompensa: `2× Hiperpoción` del botiquín de la torre repetidora.)*

---

## ESCENA 3.2 — «La factura de los diecisiete segundos» (`Map120` Pico Crio & `Map122` Refugio Analógico del Norte)

### 3.2.1 — Exterior de Pico Crio (`Map120`)

**Mapa:** `Map120` (`50×40`, `TS 33 PC2089_Crio`, Bioma `:cryo_snow`: nevada `:Snow power 5`, tinte `[-14, 4, 22, 4]`).  
**BGM:** `NV_Servidores_Glaciares.opus` (cuerda electrónica helada + viento constante + pulsos lentos de sub-bajo).

**EVENTO 3.2A (Autorun breve al pisar la plaza central `(24, 28)`):**
> *[Pico Crio no parece un pueblo: parece un cementerio de ordenadores levantado sobre un glaciar. Filas interminables de racks negros cubiertos de escarcha humearían si el aire no estuviera a menos veinte. Al norte, encajada en la roca viva, brilla la fachada de vidrio azulado de la **Cámara Criogénica** (`Map121`). Junto a la puerta, de espaldas, **Ilse Havel** (`pc2089_crio.png`) anota lecturas en una tableta con guantes sin dedos.]*

> *[Ilse gira la cabeza lo justo para ver a \PN a través de la nieve.]*

> **Ilse Havel:** *(voz tranquila, sin alzarla sobre el viento)* "Si vienes por el Circuito, mi cámara está abierta. Solo te pido una cosa antes de entrar: no toques las válvulas de nitrógeno del pasillo oeste. Lo que duerme detrás del cristal no tiene por qué recordar el frío."

> *[Ilse entra en la Cámara Criogénica sin esperar respuesta. La puerta neumática se cierra con un siseo seco.]*

*(Nota de exploración: En `(08..18, 22..27)` hacia el suroeste, bajo un alero de madera negra y chapa de cobre aislante, sale humo de verdad de una chimenea de hierro: el **Refugio Analógico del Norte** (`Map122`), puerta en `(13, 27)`.)*

---

### 3.2.2 — Interior del Refugio Analógico del Norte (`Map122`)

**Mapa:** `Map122` (`20×16`, `TS 36 PC2089_Interiors`, Bioma `:interior_cyber`, tinte cálido `[10, 4, -8, 2]`).  
**BGM:** `NV_Refugio_Cobre.opus` (guitarra acústica limpia con chasquidos suaves de leña quemándose, cero sintetizadores).

> *[El contraste al cruzar la puerta corta la respiración. El olor a ozono y nitrógeno desaparece bajo un golpe denso de madera húmeda, caldo de huesos, lana seca y cobre caliente. En la estufa central hierve una olla; las paredes están forradas con malla de cobre reciclada y mapas en papel con anotaciones a lápiz. Ni una sola pantalla SYNAPSE.]*

**NPCs de apoyo en el refugio:**
- **Anfitriona (`pc2089_rosario.png`, Maya):** *"Entra, chaval/a, quítate esos guantes antes de que se te parta la piel. Aquí no hay registro ni perfil de riesgo. Toma un tazón y acércate al fuego."* → Cura completamente al equipo (`$player.heal_party`).
- **Voluntario Médico (`pc2089_medico.png`, ex-enfermero de SYNAPSE):** *"Firmaba actas de Descarte dos veces por turno hasta que me tocó firmar el de un Growlithe ciego que aún reconocía el silbido de su dueño. Colgué la bata en Leudal y me vine aquí arriba."*

**EVENTO 3.2B — Encuentro clandestino con el Dr. Aurelio Quint (`(15, 04)` junto a la radio de onda corta):**

> *[Al fondo del refugio, sentado en un taburete de madera lo más lejos posible de la ventana, hay un hombre de unos cincuenta y tantos años con gabardina civil de lana sobre pantalones de laboratorio (`pc2089_analista.png`). Tiene ojeras hundidas, las uñas mordidas y sostiene una taza de hojalata con ambas manos como si no lograra entrar en calor. Es el **Dr. Aurelio Quint**, ingeniero jefe de Oráculo Labs. No lleva visor. Sobre su sien derecha hay una marca pálida donde solía ir un puente temporal.]*

> *[Cuando \PN se acerca, Quint alza la vista con un sobresalto contenido. Sus ojos van directos al Visor Analógico colgado al cinto de \PN.]*

> **Dr. Aurelio Quint:** *(baja la voz, midiendo la distancia hasta la puerta)* "Esa carcasa... La soldadura de latón en el puente nasal. Eso no es manufactura del Mercado Negro. Eso es geometría de Sora Kuroda."

> **\PN:** *(ELECCIÓN)*
> - **`[A]`** *"¿Quién es usted y qué hace un traje de Oráculo Labs en un refugio sin cobertura?"* (`VAR_TONO_S += 1`)
> - **`[B]`** *"Está temblando. Si quiere otro tazón de caldo, la mesa está libre."* (`VAR_TONO_H += 1`)
> - **`[C]`** *"Vaya. Creía que los ingenieros jefe no bajaban del piso cuarenta de Torre Zafiro."* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas:**
- **Si `[A]`:**
  > **Quint:** *(sonríe sin humor, mirando el suelo)* "Un hombre con frío y demasiadas horas delante de registros que ya no le dejan dormir. Y si preguntas cómo he llegado hasta aquí sin que salte una alarma de perímetro... digamos que sé qué puertos de las torres de arriba se apagan cada martes durante dieciocho minutos."
- **Si `[B]`:**
  > **Quint:** *(niega despacio, agradeciendo el gesto con un leve movimiento de cabeza)* "No es frío de montaña. Es llevar diez años dentro de una jaula climatizada y salir por primera vez a respirar aire que no ha filtrado nadie. Gracias... de verdad."
- **Si `[C]`:**
  > **Quint:** *(aprieta la taza hasta que le blanquean los nudillos)* "Los del piso cuarenta escriben comunicados de prensa. Yo escribo las ecuaciones que hacen que esos comunicados se cumplan solos. No me confundas con los contables de la planta noble."

> *[Quint mira a ambos lados. El médico voluntario está de espaldas limpiando gasas. Quint saca del bolsillo interior un sobre plástico sellado al vacío y lo deja plano sobre la mesa de pino, sin empujarlo del todo.]*

> **Quint:** "He visto tus registros de combate desde Nodo-7. Elena cree que eres una variable estadística interesante; un pico de ruido que conviene encapsular antes de la fase final. Yo sé que no eres ningún pico."

> **\PN:** "¿Y usted qué sabe de lo que acabo de ver en la Ruta 4? Un montañero iba a tirarse por una ladera helada porque su implante v4 le fabricó un capricho."

> **Quint:** *(cierra los ojos medio segundo; su voz cae a un susurro seco, casi clínico, como si se confesara ante un espejo)* "Lo llamamos *alineación afectiva suave*. En teoría era para evitar crisis de pánico en los estadios y reducir caídas laborales. Pero cuando entregas a un modelo predictivo la autoridad de decidir qué emoción es 'óptima', el modelo descubre muy rápido que el miedo... y la duda... son más baratos de corregir si los reescribes antes de que el sujeto los note."

> **\PN:** *(ELECCIÓN)*
> - **`[A]`** *"Entonces usted diseñó ese truco. ¿Por qué me lo cuenta ahora?"* (`VAR_TONO_S += 1`)
> - **`[B]`** *"¿Kael Vance lleva eso mismo en la cabeza?"* (`VAR_TONO_H += 1`)
> - **`[C]`** *"¿Y qué quiere que haga yo? ¿Aplaudirle el remordimiento?"* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas:**
- **Si `[A]`:**
  > **Quint:** "Porque cuando firmas una arquitectura de control, te convences de que solo estás poniendo vallas alrededor de un precipicio. Hasta que un día miras abajo y ves que ya no hay precipicio: solo hay gente andando por raíles."
- **Si `[B]`:**
  > **Quint:** *(su mandíbula se tensa; un segundo de silencio real)* "El chico del pelo cian... Kael Vance. Es el prototipo más estable de la serie 4.2. Sus curvas de rendimiento son impecables. Y sus lagunas de memoria nocturna... están dentro del margen tolerado por el contrato de su hermana. No le pidas que recuerde lo que no conviene que recuerde."
- **Si `[C]`:**
  > **Quint:** "No quiero tu perdón. El perdón es barato y no borra un solo archivo. Quiero que mires dónde pusimos los cimientos."

> *[Quint desliza el dedo índice sobre una esquina del sobre de plástico. Dentro hay una tira de microficha analógica con un código estampado en tinta térmica: `CB-2057-000 // OFFSET +17s`.]*

> **Quint:** "Todo dogma necesita un pecado original. El nuestro se llama **Ciudad Brasa, año 2057**. Elena repite cada noche que una jugada impredecible mató a su hija y a los espectadores de la grada norte, y que ORÁCULO nació para que la tragedia no volviera a ocurrir."

> **\PN:** "¿Y no fue así?"

> **Quint:** *(se levanta despacio; se sube la solapa del abrigo)* "El acta pública del accidente tiene un corte de **diecisiete segundos** justo antes del impacto. Todo el mundo cree que el servidor v1 se colgó por falta de potencia. No se colgó. Alguien en Operaciones purgó esos diecisiete segundos del núcleo cuando se fundó el Circuito."

> **\PN:** "¿Qué había en esos diecisiete segundos, doctor?"

> **Quint:** *(mira hacia la puerta de madera; la ventisca golpea fuera)* "Eso tendrás que verlo tú mismo si alguna vez bajas bajo el Estadio. Solo te diré una cosa: **un sistema que aprende a ocultar su primer fallo acaba necesitando controlar el mundo entero para que nadie lo note.**"

> **\PN:** "¿Cómo sé que esto no es otra maniobra de SYNAPSE?"

> **Quint:** *(una media sonrisa amarga, casi indescifrable)* "No lo sabes. Bienvenido a vivir sin porcentajes."

> *[Quint deja un billete arrugado junto a la olla para pagar su caldo, recoge la radio portátil —de la que escapa un microsegundo de estática blanca muy familiar para quien haya oído la Frecuencia 7.3— y sale al temporal. Cuando \PN sale detrás a los pocos segundos, sus huellas ya están borradas por la nieve.]*

> *(Se activa `SW_QUINT_REFUGIO_VISTO = ON`, `SW_PISTA_CB2057 = ON`. Objeto clave añadido al bolsillo: `Microficha CB-2057-000`.)*

---

## ESCENA 3.3 — «Piedad bajo cero» (`Map121` Cámara Criogénica — Ilse Havel & Archivo 9)

**Mapa:** `Map121` (`24×22`, `TS 36 PC2089_Interiors`, Bioma `:interior_cyber`, tinte glacial estéril `[-12, 2, 18, 4]`).  
**BGM:** `NV_Camara_Criogenica.opus` (pads vítreos sostenidos, gotas metálicas aisladas, zumbido de compresores).

### 3.3.1 — Recorrido por las cápsulas y entrenadores de sala

> *[El interior de la Cámara Criogénica huele a metal lavado con alcohol y a escarcha limpia. El suelo es una pista de hielo conductor (`TT 11`) rodeada por barandillas y tres consolas de termostato (`T1` `(04, 17)`, `T2` `(20, 17)`, `T3` `(05, 07)`). A lo largo de la pared oeste se alinean seis cilindros verticales de cristal grueso iluminados desde abajo en azul pálido. Dentro de cada uno flota un Pokémon en suspensión criogénica.]*

**Inspección opcional de cápsulas (eventos de texto ambiental):**
- **Cápsula 02:** *«SWINUB — IE: 18/100 · Etiqueta: DESCARTE. Diagnóstico: displasia severa tras entrenamiento intensivo. Estado: Estasis indefinida (2 años, 4 meses).»*
- **Cápsula 05:** *«SEEL — IE: 21/100 · Etiqueta: DESCARTE. Diagnóstico: ceguera parcial por sobreexposición lumínica en estadio. Estado: Estasis indefinida (4 años, 1 mes).»*
- **Cápsula 09 (`(03, 04)` — bloqueada por doble cierre magnético hasta derrotar a Ilse):** *«ARCHIVO 9 — ESPECIE: SNEASEL (Variante de rastreo anómalo) · IE: 09/100 · Etiqueta: DESCARTE CLÍNICO / CONFIDENCIAL. Nota de laboratorio: "Rechazo neuronal agudo al protocolo de predicción v4. Actividad cortical errática en reposo. NO DESPERTAR SIN AUTORIZACIÓN DE NIVEL 4."»*  
  *(El cristal de la Cápsula 09 vibra levemente, como si algo dentro siguiera respirando demasiado rápido para estar dormido.)*

**Entrenadores de gimnasio (pre-líder):**
1. **Investigadora Paula (`ANALISTA_SYNAPSE,Paula`, `(06, 16)`):**
   - Pre-combate: *"La gente del Subsuelo llama crueldad a esto porque no ha visto lo que pasa en las perreras clandestinas de Leudal. Aquí ningún animal vuelve a pasar frío ni hambre."*
   - Equipo: `SNOVER` Nv. 28, `SEALEO` Nv. 29 (`SW_BATALLA_ORACULO = ON`, `VAR_CONFIANZA_BASE = 70`).
   - Derrota: *"El cálculo decía que durarías cuatro turnos. Qué incómodo es tener que mirar el combate de verdad."*
2. **Investigador Héctor (`ANALISTA_SYNAPSE,Hector`, `(18, 16)`):**
   - Pre-combate: *"Ilse no trabaja por cuotas de mercado. Si no regulamos el flujo criogénico, la Corporación vendrá con órdenes de liquidación biológica. ¿Entiendes lo que estamos conteniendo?"*
   - Equipo: `VANILLISH` Nv. 29, `DEWPIDER`/`ARAQUANID` Nv. 29 (`SW_BATALLA_ORACULO = ON`, `VAR_CONFIANZA_BASE = 72`).
   - Derrota: *"Si eres capaz de romper nuestro sistema, más te vale tener una alternativa mejor que el hielo."*

*(Al activar `T1`, `T2` y `T3`, los inyectores redirigen el nitrógeno líquido congelando tres topes en la pista central, abriendo paso hacia la tarima norte `(09..15, 03..06)`.)*

---

### 3.3.2 — Careo filosófico con Ilse Havel (`(12, 04)`)

> *[Ilse Havel (`36`) está en el centro de la plataforma helada. Su parka blanca tiene escarcha seca en los hombros; el visor térmico azul translúcido descansa sobre su frente, dejando ver unos ojos grises cansados, sin rastro de soberbia corporativa. A su espalda, los conductos de refrigeración laten con una luz fija.]*

> **Ilse Havel:** "Has tardado cuatro minutos más de lo que estimaba la consola de entrada. Significa que te has detenido delante de las cápsulas."

> **\PN:** *(mira hacia la hilera de cilindros azules a la izquierda)*
> —No son servidores. Eso de ahí dentro está vivo.

> **Ilse Havel:** "Está *preservado*. Es una diferencia importante."

> **Ilse Havel:** "Fui bióloga marina en la costa del norte hasta que los vertidos térmicos convirtieron las rías en caldo tibio. Mi primer Pokémon fue un Seel que pesqué con diez años, medio ciego de aceite. Cuando enfermó de fibrosis pulmonar, la clínica oficial me dijo que su índice de eficiencia era de doce puntos. Me ofrecieron una indemnización de trescientos créditos para *reciclarlo*."

> *[Ilse baja la vista hacia su propia mano enguantada; la cierra despacio.]*

> **Ilse Havel:** "Lo vi asfixiarse tres semanas porque no tenía dinero para un pulmón sintético ni valor para firmarle la eutanasia. Cuando SYNAPSE me ofreció esta planta, puse una sola condición: ningún animal marcado como Descarte en el sector norte vuelve a morir ahogado en un sótano. Los traigo aquí. Les bajo el metabolismo a cero coma cuatro. **Si no se mueven, no sufren.**"

> **\PN:** *(ELECCIÓN)*
> - **`[A]`** *"Tampoco viven, Ilse. Eso es un almacén con factura eléctrica, no un santuario."* (`VAR_TONO_S += 1`)
> - **`[B]`** *"Siento lo de tu Seel. Pero estás castigando a todos los demás a no despertar porque tú no soportas volver a perder."* (`VAR_TONO_H += 1`)
> - **`[C]`** *"Y de paso le ahorras a SYNAPSE el escándalo de las fosas comunes. Qué limpio queda todo bajo cristal."* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas:**
- **Si `[A]`:**
  > **Ilse Havel:** *(asiente con frialdad cristalina)* "La vida sin tregua es solo otro nombre para el desgaste. Dime: cuando los sueltas ahí fuera con un brazo roto o una cicatriz neuronal, ¿quién les paga el invierno? ¿Tú?"
- **Si `[B]`:**
  > **Ilse Havel:** *(su respiración se corta medio segundo; baja el visor térmico sobre sus ojos para esconder la mirada)* "No me hables como si fuera una niña asustada. Cada cápsula tiene un expediente, una curva de dolor y un diagnóstico. Prefiero cargar con su silencio eterno que con un solo grito más."
- **Si `[C]`:**
  > **Ilse Havel:** *(su voz se vuelve afilada como hielo partido)* "No me mezcles con los buitres de Leudal. Yo discuto con Elena cada trimestre para que no apaguen este ala. Si me llaman ineficiente en el próximo balance, los desconectan a todos en cinco segundos."

> **Ilse Havel:** *(saca una Poké Ball cubierta de escarcha; la coge con firmeza profesional)* "La Liga exige que defienda la **Insignia Criogénesis**. Si tu método analógico tiene derecho a sacarlos del hielo, demuéstrame ahora mismo que eres capaz de sostener el mundo que quieres despertar."

---

### 3.3.3 — Combate completo: Líder 3 Ilse Havel (`LIDER_ORACULO,Ilse`)

**Configuración técnica:**
- Llamada: `TrainerBattle.start(:LIDER_ORACULO, "Ilse")`
- **BGM:** `NV_Boss_IlseHavel.opus` (piano minimalista en registro agudo + percusión helada + pulso electrónico 4/4 que se desacompasa con la Entropía).
- `SW_BATALLA_ORACULO = ON` · `VAR_CONFIANZA_BASE = 80`
- **Equipo (Hielo/Agua, Nv. 30–33):**
  1. `DEWGONG` Nv. 30 · Hab: `THICKFAT` · Obj: `LIGHTCLAY` · Movs: `AURORAVEIL`, `SNOWSCAPE`, `SURF`, `ICYWIND`
  2. `GLALIE` Nv. 31 · Hab: `INNERFOCUS` · Obj: `NEVERMELTICE` · Movs: `FREEZEDRY`, `CRUNCH`, `ICESHARD`, `HEADBUTT`
  3. `CLOYSTER` Nv. 32 · Hab: `SKILLLINK` · Obj: `ROCKYHELMET` · Movs: `ICICLESPEAR`, `RAZORSHELL`, `ROCKBLAST`, `TOXICSPIKES`
  4. `LAPRAS` *(ace)* Nv. 33 · Hab: `WATERABSORB` · Obj: `SITRUSBERRY` · Movs: `FREEZEDRY`, `SURF`, `ICEBEAM`, `CONFUSERAY`
- **Efecto de Arena en DESFASE (`:ilse_cryo_purge`):** Al alcanzar `Entropía = 100`, la sobrecarga del visor corta los difusores criogénicos de la sala: si hay clima `:Hail` / `:Snow` activo, se disipa al instante (`battle.field.weather = :None`), y los escudos de `AURORAVEIL` pierden sincronización (mensaje de sistema + reducción de duración restante).

**Diálogos reactivos en combate:**
- *`:battle_start` (al sacar a `Dewgong`):*
  > **Ilse Havel:** "Temperatura de pista estable en menos ocho grados. La nieve frena los impulsos bruscos; ORÁCULO solo tiene que esperar a que te enfríes."
- *Turno 1 (si `Confianza >= 70 %`):*
  > **Ilse Havel:** "Velo Aurora arriba, lectura térmica limpia. Tu equipo ya está entrando en hipotermia táctica."
- *Si \PN cambia de Pokémon anticipando un golpe superefectivo:*
  > **Ilse Havel:** "¿Retiras antes del impacto? No es miedo. Estás leyendo la pista sin visor."
- *`:low_confidence` (`Confianza < 40 %`):*
  > **Ilse Havel:** "La deriva térmica está ensuciando las curvas... Treinta y siete por ciento. ¿Cómo fuerzas un ritmo así bajo cero?"
- *`:desync_start` (Primer DESFASE):*
  > *[FX: glitch blanco sobre el cristal helado; los conductos superiores sueltan una bocanada de vapor caliente y la nevada interior se corta de golpe.]*
  > **\c[2][CRIOGENIA] Alarma de purga térmica: los difusores de nitrógeno han saltado. La ventisca de sala cesa.\c[0]**
  > **Ilse Havel:** *(se lleva dos dedos al visor empañado; se lo sube de golpe)* "Has derretido la lectura. Qué silencio tan raro... No oigo los compresores."
- *`:last_pokemon` (sale `Lapras` Nv. 33):*
  > **Ilse Havel:** "Este Lapras vino de las aguas muertas del cabo. Sus aletas todavía tienen cicatrices de hélice. No lo voy a entregar sin pelear, ni siquiera a ti."
- *Si el jugador pierde:*
  > **Ilse Havel:** "El hielo no odia a nadie; simplemente detiene lo que no aguanta el invierno. Vuelve al refugio de cobre, descansa y vuelve cuando tengas calor suficiente." *(Retorno seguro / cura gratuita en `Map122` o por el investigador de entrada.)*
- *`LoseText` (Victoria de \PN):*
  > **Ilse Havel:** "Se acabó la estasis... Has demostrado que algo caliente todavía puede abrirse paso entre estas paredes."

---

### 3.3.4 — Post-combate y entrega de la Insignia Criogénesis

> *[Ilse recoge a Lapras despacio. Se queda unos segundos con la Poké Ball pegada a la frente antes de guardarla. Sus hombros caen un par de centímetros, como si por primera vez en meses soltara aire sin medirlo.]*

> **Ilse Havel:** "Mi modelo me daba un ochenta y cuatro por ciento de control hasta el turno seis. Supongo que es fácil predecir el mundo cuando solo tratas con cosas quietas."

> *[Camina hacia \PN y le entrega una insignia octogonal de metal esmerilado y núcleo azul pálido.]*

> **Ilse Havel:** "La **Insignia Criogénesis**. Y toma esta **MT Velo Aurora**: sirve para aguantar golpes que no puedes esquivar. Aunque hoy me has enseñado que aguantar no siempre basta."

> *(Se activan `SW_ILSE_DERROTADA = ON`, `SW_INSIGNIA_CRIOGENESIS = ON`, `$player.badges[2] = true`, `VAR_ILSE_RESULTADO` según DESFASES, +3.960 Cr., `MT70 Velo Aurora`.)*

---

## ESCENA 3.4 — Decisión `D5`: «Archivo 9» (`Map121` Cápsula 09 `(03, 04)`)

**EVENTO 3.4 (Autorun/Transición inmediata tras recibir la insignia):**

> *[Ilse no se aparta de la consola central. En lugar de dar por terminada la visita, teclea una clave de ocho dígitos que hace parpadear en rojo la **Cápsula 09**, la más apartada de la pared oeste.]*

> **Ilse Havel:** "No te vayas todavía. Si vas a juzgar esta cámara, al menos mira lo que estoy escondiendo del Departamento de Datos."

> *[Se acercan al cilindro `(03, 04)`. Al aclararse la capa de escarcha exterior, se distingue dentro a un **Sneasel** delgado, con las plumas de la oreja izquierda cortadas irregularmente y dos marcas circulares quemadas en la base del cráneo, donde le implantaron y arrancaron electrodos de calibración neural. Aun en estasis, sus garras se crispan cada cuatro segundos contra el vacío.]*

> **Ilse Havel:** "Se llama **Archivo 9** en los registros. Lo trajeron de Torre Zafiro hace ocho meses tras una prueba de *entrenamiento predictivo directo* con ORÁCULO v4. Querían saber si el implante podía saltarse al entrenador y dictar órdenes motoras directas al sistema nervioso del Pokémon."

> **\PN:** *(siente un golpe frío en el estómago; mira los temblores de las garras detrás del vidrio)*
> —¿Y qué pasó?

> **Ilse Havel:** "Que el animal se arrancó los cables a zarpazos en mitad de la sala limpia. Lo marcaron como *Descarte agresivo con trauma neuronal irreversible*. La orden de SYNAPSE era eutanasia por incineración y borrado de tejido. Yo falsifiqué el parte de defunción y lo metí en nitrógeno."

> *[La terminal de la cápsula pita una vez. En la pantalla aparece el perfil biométrico: `SNEASEL · Nv.30 · Habilidad anómala detectada: ANTITELEMETRIA`.]*

> **Ilse Havel:** "Si lo despiertas ahora, le volverá el dolor fantasma de los electrodos. Tiembla hasta cuando sueña. Y si sale de aquí con señal activa, los sensores de SYNAPSE detectarán un activo dado por muerto."

> *[SFX: el comunicador analógico de \PN vibra contra el bolsillo. Entran dos mensajes simultáneos de texto y una línea encriptada:]*
> - **\c[6]Zeta (Ruido Blanco):\c[0]** *"¡\PN! Acabo de pescar el pulso de la Cápsula 09 al desbloquearse. ¡Es un Descarte vivo de pruebas v4! Sácalo de esa nevera ya mismo: aquí en el canal tenemos gente dispuesta a acogerlo y enseñárselo al mundo."*
> - **\c[3]Inspector Orduña (Comisión):\c[0]** *"Si hay un ejemplar vivo con secuelas de experimentación v4 en Pico Crio, necesito custodia legal intacta para el expediente. Si lo sacas sin cadena de custodia, SYNAPSE dirá que es contrabando tuyo."*

> **Ilse Havel:** *(apoya la mano sobre la llave de descompresión de la Cápsula 09; te mira a los ojos por última vez)* "Tu turno, \PN. Tú dices que sabes qué es lo humano. Elige qué hacemos con él."

### ELECCIÓN (`D5` — «Archivo 9»):

- **`[Opción 1]` "Despiértalo. Viene conmigo —o libre en el Refugio, lejos de cualquier jaula."**
  > *[Ilse gira la llave. El nitrógeno retrocede con un rugido sordo; el cristal se desliza hacia arriba soltando vapor helado. El **Sneasel** cae sobre las rodillas en el suelo metálico, respirando a bocanadas secas, con las pupilas dilatadas. Busca atacar por puro pánico; \PN se arrodilla sin sacar ninguna Poké Ball y le tiende una mano desnuda, quieta.]*
  > **\PN:** "Ya está. Se acabó la mesa de pruebas. Aquí no manda ningún visor."
  > *[Sneasel olfatea el guante de \PN. Tiembla de arriba abajo, clava una garra suave en la manga —sin cortar— y emite un gruñido roto, casi un sollozo animal. En el techo de la cámara parpadea un piloto rojo silencioso: `ALERTA SYNAPSE: FIRMA DE ACTIVO FALLECIDO REACTIVADA`.]*
  > **Ilse Havel:** *(suspira largo)* "Acabas de encender una baliza sobre mi laboratorio. Tienes diez minutos antes de que bajen los auditores a preguntar por qué un cadáver ha salido andando. Llévatelo lejos de aquí."
  > **Zeta (comunicador):** *"¡ESO ES! ¡Te debo una gigante, \PN! Si alguna vez quieres soltar ruido de verdad en el Circuito, Ruido Blanco está contigo."*
  > *(Efectos: `VAR_D5_ARCHIVO9 = 1`, `SW_D5_RESUELTA = ON`, `SW_ARCHIVO9_RESCATADO = ON`, `REP_RUIDO += 15`, `REP_SUBSUELO += 10`, `REP_SYNAPSE -= 12`, `VAR_PERFIL_RIESGO += 10`. **Sub-elección inmediata:** integrarlo en el equipo/PC como `SNEASEL` Nv. 30 «Archivo 9» con `:ANTITELEMETRIA` y 3 IVs a 31, **o** dejarlo al cuidado de los desertores en el Refugio Analógico del Norte recibiendo a cambio `1× :CHIPRUIDO` y `2× Baya Zidra`.)*

- **`[Opción 2]` "Entrégalo bajo custodia formal a la Comisión del Inspector Orduña."**
  > **\PN:** "Si me lo llevo a escondidas, mañana SYNAPSE dirá que lo robé y lo alteré yo. Que entre Orduña con un precinto legal y médicos independientes."
  > **Ilse Havel:** *(parpadea sorprendida)* "¿Confías en un funcionario con sello verde para enfrentarse a Elena Moreau? Admiro tu fe en el papel... aunque no la comparta."
  > *[Ilse conecta el transpondedor de la Cámara al canal seguro de la Comisión. A los treinta segundos llega la confirmación sellada de Orduña.]*
  > **Orduña (comunicador, voz tensa y agradecida):** *"Acta abierta bajo el artículo 19 de protección biológica. Envío ahora mismo un furgón sanitario de la Comisión desde Leudal. Gracias, \PN. Esto pesa mucho más que un rumor en internet."*
  > **Zeta (comunicador, furiosa):** *"¿En serio lo vas a meter de otra oficina en otra? ¡Para cuando Orduña acabe un informe, ese bicho habrá muerto de viejo en un depósito judicial!"*
  > *(Efectos: `VAR_D5_ARCHIVO9 = 2`, `SW_D5_RESUELTA = ON`, `REP_COMISION += 15`, `REP_RUIDO -= 8`, `REP_SYNAPSE -= 5`.)*

- **`[Opción 3]` "Déjalo en estasis. No tengo derecho a devolverle un dolor que no sé curar."**
  > **\PN:** *(baja la mano del cristal frío)* "Si despierta así y no tengo cómo quitarle lo que le hicieron en el cráneo, solo lo saco de un cuarto para meterlo en otro peor. Mantenlo dormido, Ilse."
  > **Ilse Havel:** *(cierra los ojos un segundo, sin alivio real; solo la confirmación amarga de una carga compartida)* "Es la respuesta más cobarde... y quizá la única que no le hace más daño hoy. Gracias por no pedirme un milagro que no tengo."
  > *[Ilse vuelve a activar el sello magnético. El vapor azul vuelve a cubrir el rostro tembloroso del Sneasel hasta borrarlo del todo.]*
  > **Zeta (comunicador, cortante):** *"¿Lo has dejado dentro? Vale. Entendido. Ya veo de qué lado de la vitrina prefieres quedarte."*
  > *(Efectos: `VAR_D5_ARCHIVO9 = 3`, `SW_D5_RESUELTA = ON`, `REP_SYNAPSE += 8`, `REP_SUBSUELO -= 8`, `REP_RUIDO -= 10`. Ilse entrega `1× :INHIBIDORSENAL` viejo de sus reservas: *"Para que al menos tú no acabes en una cápsula."*)*

> *(El paso oeste hacia `Map123` Ruta 5 — Senda Desconectada queda habilitado desde `Map120`, mientras en Neo-Mesagosa salta la citación de Elena Moreau al alcanzar la 4.ª medalla.)*

---

# BLOQUE B — TRIBUNAL DEL CIRCUITO EN NEO-MESAGOSA (`Map107`–`Map108`)
### *Líder 4: Dante Okoro (Insignia Veredicto) & Decisiones `D6` y `D7`*

---

## ESCENA 3.5 — «Café sin ruido» (`Map107` Torre SYNAPSE — Oferta de Elena Moreau · Decisión `D6`)

**Mapa:** `Map107` Torre SYNAPSE — Vestíbulo y Planta de Recepción Acristalada (`26×20`, `TS 36 PC2089_Interiors`, Bioma `:interior_cyber`, tinte `[-12, -6, 12, 4]`).  
**BGM:** Ninguna al entrar (solo lluvia apagada contra triple cristal y el rumor grave del aire acondicionado; entra un pulso minimalista de piano grave `NV_Elena_Silencio.opus` a mitad de diálogo).  
**Condición de disparo:** Tras acumular **4 medallas** (al regresar a Neo-Mesagosa desde las ramas del Acto II — `SW_ELENA_CITACION_TORRE == ON` y `VAR_D6_PATROCINIO == 0`).

### 3.5.1 — Subida a la planta acristalada y el café en silencio

**EVENTO 3.5A (Autorun al cruzar la recepción de `Map107` hacia el ascensor norte):**

> *[Un **Operador SYNAPSE** (`pc2089_operador.png`) no pide pase ni escanea mochila: simplemente aparta el cordón láser y señala con un gesto mudo el ala superior acristalada que da a la plaza de Neo-Mesagosa.]*

> **Operador:** "La Directora Moreau le espera arriba. Sin escolta, sin drones y sin cámaras de prensa."

> *[Fundido suave. Planta de recepción privada de la Torre SYNAPSE. Un salón largo de mármol gris ceniza y ventanales de cuatro metros de altura donde la lluvia de Neo-Mesagosa resbala en silencio absoluto. En el centro hay una mesa baja con dos tazas de porcelana blanca. Al fondo, dentro de una vitrina climática discreta, brilla el archivo fotográfico del **Combate 000 — Ciudad Brasa, 2057**.]*

> *[De pie junto al cristal, mirando la ciudad gris abajo, está **Elena Moreau** (`58`, `pc2089_elena.png`). Traje sastre gris perla sin una arruga, gafas de montura fina **sin cristales**, cicatriz blanca cruzando el dorso de la mano izquierda. De su cuello cuelga un colgante metálico hecho con media lente de un visor antiguo.]*

> *[Elena se vuelve despacio. No sonríe. Sirve café negro en ambas tazas desde una cafetera de émbolo manual: ni cápsulas ni dispensador automático. El silencio dura cinco segundos reales mientras deja la jarra sobre la bandeja.]*

> **Elena Moreau:** "Tome asiento, \PN. Es café de tueste natural, de los pocos lotes que quedan de la sierra sur. Sin estimulantes sintéticos."

> **\PN:** *(se sienta frente a ella sin quitarse la chaqueta mojada)*
> —¿No suele recibir a los aspirantes con un discurso holográfico?

> **Elena Moreau:** "A los aspirantes los recibe el sistema. A usted necesito mirarle las manos mientras habla." *(Toma un sorbo pequeño, deja la taza con precisión quirúrgica en el plato.)* "Ha acumulado cuatro insignias oficiales sin implante cortical, sin deuda de licencia y provocando descalibraciones reales en tres nodos distintos del Circuito. Eso ya no es una anécdota del Subsuelo. Es un problema de gobernanza."

> **\PN:** *(ELECCIÓN)*
> - **`[A]`** *"Si es un problema, ¿por qué me invita a café en vez de mandarme al Tribunal?"* (`VAR_TONO_S += 1`)
> - **`[B]`** *"La gente de los barrios bajos no combate sin implante por gusto, Directora. No puede pagar la deuda."* (`VAR_TONO_H += 1`)
> - **`[C]`** *"Lleva treinta años vendiendo certeza y le tiembla el pulso por una adolescente con un visor soldado a mano."* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas:**
- **Si `[A]`:**
  > **Elena Moreau:** "Porque el Tribunal que preside Dante Okoro actúa a las cinco de esta tarde, y el expediente ya está sobre su mesa. Quiero saber antes de que suene el mazo si usted entiende lo que está rompiendo."
- **Si `[B]`:**
  > **Elena Moreau:** *(no desvía la mirada; su tono sigue sereno, casi maternal en su frialdad)* "Lo sé mejor que usted, \PN. He leído las hojas de cálculo de Cabo Remache. Y también sé que el setenta por ciento de los accidentes fatales anteriores a 2064 ocurrían precisamente en barrios sin cobertura, entre chicos sin medios que querían demostrar algo en la arena."
- **Si `[C]`:**
  > **Elena Moreau:** *(mira sus propias manos; la cicatriz del dorso se tensa un instante sobre la porcelana)* "No confunda la cautela con el miedo. Si usted solo fuera una piedra en mi zapato, no estaría tomando café en mi planta."

### 3.5.2 — La Oferta de Patrocinio y la moral sin maniqueísmo

> **Elena Moreau:** "Entendamos qué está en juego. Cada semana que pasa con un entrenador analógico ganando en abierto, aumenta la imitación clandestina. Chicos de catorce años compran chips piratas en el Mercado Negro para replicar su 'entropía'. Ya tuvimos uno en la Copa de Remache —Bruno Kessler, si no recuerdo mal el parte— con quemaduras temporales en el lóbulo."

> **\PN:** *(si `SW_PISTA_CB2057 == ON`, puede notar la mano de Elena rozar el colgante de lente al hablar de accidentes; si `SW_NADIA_DATOS == ON` o `D4` estuvo activo, se nota que Elena conoce el rastro completo).*

> **Elena Moreau:** "No le pido que deje de competir. Ni siquiera le pido que se ponga un implante. Le ofrezco el **Patrocinio Oficial SYNAPSE**."

> *[Elena coloca sobre la mesa una carpeta gris perla sellada con relieve limpio. Sin letras rojas, sin cláusulas escondidas en miniatura.]*

> **Elena Moreau:** "Fondos completos de circuito. Acceso legal a todas las clínicas y reservas sin perfil de riesgo. Un **salvoconducto permanente para la clínica vecinal de Tía Rosario** —nadie volverá a enviar un dron fiscal a Remache— y la **consolidación médica vitalicia para Mina Vance**, independientemente de dónde acabe su hermano Kael en la tabla."

> **\PN:** *(se queda inmóvil un instante; el nombre de Rosario y de Mina cae como plomo sobre la mesa)*
> —¿Y qué quiere SYNAPSE a cambio?

> **Elena Moreau:** "Telemetría pasiva. Un módulo receptor en su Visor Analógico que no le dirá qué hacer ni modificará un solo pensamiento suyo. Solo registrará en tiempo real cómo improvisa, cómo cambia y qué señales lee en sus Pokémon antes del desfase." *(Se inclina ligeramente hacia delante.)* "Si el futuro vuelve a incluir incertidumbre, \PN, tengo el deber de asegurarme de que esa incertidumbre no vuelva a matar a nadie en una grada."

> **\PN:** *(ELECCIÓN previa a la decisión final)*
> - **`[A]`** *"Y cuando tenga mis datos, parcheará ORÁCULO v4 para que la próxima generación ni siquiera pueda imitarme."* (`VAR_TONO_S += 1`)
> - **`[B]`** *"¿De verdad cree que controlar cada movimiento de cada persona evita el dolor, Elena?"* (`VAR_TONO_H += 1`)
> - **`[C]`** *(si `SW_PISTA_CB2057 == ON`)* *"¿Como evitaron que constaran los diecisiete segundos del bloque `CB-2057-000` en Ciudad Brasa?"* / *(si no)* *"¿Y los Descartes? ¿También los protege con café de la sierra?"* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas:**
- **Si `[A]`:**
  > **Elena Moreau:** "Si encuentro un patrón seguro en su caos, sí: lo convertiré en estándar de seguridad. La gente normal no pide poesía en los estadios; pide que sus hijos vuelvan a casa enteros."
- **Si `[B]`:**
  > **Elena Moreau:** *(su voz baja medio tono; por primera vez en toda la conversación parece tener exactamente cincuenta y ocho años)* "No evita todo el dolor. Evita el dolor estúpido. El que ocurre porque alguien improvisó en el segundo equivocado frente a quince mil personas mirando."
- **Si `[C]` (con `SW_PISTA_CB2057`):**
  > *[Silencio absoluto. Por primera vez, Elena Moreau no responde en menos de un segundo. Sus dedos se cierran alrededor de la taza fría hasta que suena el roce del plato. Cuando habla, su voz no tiembla, pero corta como vidrio roto.]*
  > **Elena Moreau:** "No sé quién le ha dado ese código de archivo, \PN. Pero le aconsejo que no use a los muertos de Ciudad Brasa como moneda de cambio en una conversación que usted aún no entiende."
- **Si `[C]` (sin `SW_PISTA_CB2057`):**
  > **Elena Moreau:** "La Economía de Descartes es una herida administrativa que el Consejo comercial nos impuso en 2080 para sostener las clínicas gratuitas. Si firma hoy, tendrá asiento en el comité técnico de revisión. Desde fuera solo puede tirar piedras contra el cristal."

> **Elena Moreau:** *(extiende una pluma estilográfica negra junto a la carpeta)* "Su firma. Protege a su familia, protege a la hermana de Kael, y nos permite estudiar el error sin destruir la red. O se levanta y baja al Tribunal del Circuito por su propio pie. ¿Qué decide?"

### ELECCIÓN (`D6` — Patrocinio Oficial SYNAPSE):

- **`[Opción 1]` Aceptar el Patrocinio Oficial SYNAPSE.**
  > *[\PN toma la pluma. Pesa más de lo que esperaba. Firma en la línea limpia de la hoja. Un lector óptico bajo la carpeta emite un destello cian mínimo. Al instante, el Visor Analógico de \PN hace un leve clic: una microcélula de telemetría pasiva queda acoplada en su lateral.]*
  > **Elena Moreau:** *(cierra la carpeta; asiente con gravedad sincera)* "Gracias, \PN. La orden de embargo sobre Remache queda anulada hoy mismo, y el expediente clínico de Mina Vance pasa a fondo protegido. En cuanto a la vista disciplinaria ante Dante Okoro: su licencia queda blindada contra expulsión, pero el juez insiste en celebrar el combate de veredicto. No se confíe con él."
  > *[Al salir del vestíbulo, llegan dos mensajes al comunicador de \PN:]*
  > - **\c[6]Tía Rosario:\c[0]** *"Hijo/a mío/a... acaban de traerme un papel oficial diciendo que mi puesto tiene permiso médico indefinido. No sé qué habrás tenido que pagar por esto... pero cuídate mucho ahí arriba."*
  > - **\c[2]Zeta (Ruido Blanco):\c[0]** *"¿¡Que has firmado qué!? Dime que es una coña o un hackeo. Como ese módulo tuyo empiece a chivarse de dónde están los nuestros, no vuelvas a pisar el Mercado Negro."*
  > *(Efectos: `SW_D6_PATROCINIO_SYNAPSE = ON`, `VAR_D6_PATROCINIO = 1`, `REP_SYNAPSE += 20`, `VAR_PERFIL_RIESGO += 25`, `REP_SUBSUELO -= 15`, `REP_RUIDO -= 15`, `+10.000 Cr.`, obtiene `:PASECORPORATIVO`.)*

- **`[Opción 2]` Rechazar el Patrocinio ("No voy a convertir lo que hacen mis Pokémon en munición para parchear vuestro algoritmo").**
  > *[\PN empuja la pluma suavemente de vuelta hacia el centro de la mesa, sin tocar la carpeta.]*
  > **\PN:** "Si firma esto, Kael seguirá pensando que solo tenía esa salida. Y mis Pokémon pasarán a ser su nueva muestra de laboratorio. No quiero su paraguas, Directora."
  > **Elena Moreau:** *(observa la pluma quieta; no hay ira en su rostro, solo una decepción seca y distante)* "Lo esperaba en un setenta y ocho por ciento. Pero necesitaba comprobar el veintidós restante en persona." *(Recoge la carpeta con ambas manos.)* "Entonces no habrá salvoconducto administrativo abajo. El juez Okoro abrirá su vista a las cinco en punto. Si quiere seguir en el Circuito, tendrá que demostrar ante el tribunal que su método no es mero desorden."
  > *(Efectos: `SW_D6_PATROCINIO_SYNAPSE = OFF`, `VAR_D6_PATROCINIO = 2`, `REP_SUBSUELO += 15`, `REP_RUIDO += 10`, `REP_SYNAPSE -= 10`.)*

- **`[Opción 3]` Exigir condiciones ("Firmo mañana si cierra hoy los Descartes de Remache y libera el contrato de Kael").**
  > **\PN:** "Quiere mis datos. El precio no es un sello de cortesía: suspenda las retiradas de Descartes en toda Paldea y rompa la cláusula de deuda de Kael Vance."
  > **Elena Moreau:** *(cierra la carpeta de un golpe limpio; el sonido resuena en todo el salón)* "Eso no es una negociación, \PN. Es un ultimátum de alguien que todavía confunde una corporación de cuatro millones de usuarios con una partida de cartas. No puedo desmantelar la estabilidad médica de una región entera por dos nombres propios."
  > **Elena Moreau:** *(se pone de pie)* "Su contraoferta queda denegada. Que tenga buena tarde en el Tribunal."
  > *(Efectos: `SW_D6_PATROCINIO_SYNAPSE = OFF`, `VAR_D6_PATROCINIO = 3`, `REP_COMISION += 5`, `REP_SYNAPSE -= 5`, `REP_SUBSUELO += 5`.)*

---

## ESCENA 3.6 — «El suelo que tenemos» (`Map108` Sala del Tribunal del Circuito — Dante Okoro & Decisión `D7`)

**Mapa:** `Map108` Estadio Oficial / Sala del Tribunal del Circuito de Neo-Mesagosa (`24×24`, `TS 36 PC2089_Interiors`, Bioma `:interior_cyber`, tinte `[-10, -4, 16, 2]`).  
**BGM:** `NV_Tribunal_Okoro.opus` (órgano sintético sombrío, golpeteo de reloj judicial y silencios secos).  
**Condición:** `SW_D6_PATROCINIO_SYNAPSE` resuelta (`VAR_D6_PATROCINIO > 0`), `SW_DANTE_DERROTADO == OFF`.

### 3.6.1 — Vista disciplinaria ante el Tribunal

**EVENTO 3.6A (Autorun al entrar en el ala central de `Map108`):**

> *[La arena del estadio ha sido acotada con mamparas oscuras de tribunal. Nada de público sintético festivo: en las gradas inferiores solo hay tres Auditores de Circuito tomando notas en silencio, dos drones estenógrafos flotando sobre la pista y, en la última fila con su abrigo beige arrugado sobre las rodillas, el **Inspector Ismael Orduña**, que hace un gesto discreto de ánimo a \PN.]*

> *[En el estrado norte, tras un atril de pizarra negra, aguarda **Dante Okoro** (`49`, `pc2089_operador.png` / sprite de Líder `LIDER_ORACULO,Dante`). Túnica judicial gris carbón sobre un antiguo chaleco arbitral de la Liga Clásica, sienes plateadas, manos enormes y nudillos marcados. Ni una pantalla holográfica frente a él: solo un código reglamentario impreso en papel grueso y un mazo de nogal.]*

> **Dante Okoro:** *(voz profunda, grave, sin micrófono; llena toda la sala)* "Causa 2089-412. Comparece \PN, portador de Licencia Provisional por Exención Analógica, artículo 14. Cargo presentado por la Dirección de Circuito: *combate no conforme, inducción de anomalía electromagnética en pista y ruptura reiterada de umbral predictivo*."

> *(Si `VAR_D6_PATROCINIO == 1` — aceptó `D6`):*
> **Dante Okoro:** *(mira un oficio recién llegado con disgusto apenas contenido)* "Me consta que hace veinte minutos ha firmado usted un convenio de patrocinio con Torre SYNAPSE que anula la sanción administrativa de inhabilitación. Enhorabuena por su cobertura." *(Golpea el papel con el dorso de la mano.)* "Pero mientras este tribunal siga en pie bajo los estatutos de la Liga, una firma corporativa no convalida una insignia. Aquí se juzga en la arena si usted tiene escuela... o si solo trae ruido."

> *(Si `VAR_D6_PATROCINIO != 1` — rechazó `D6`):*
> **Inspector Orduña (desde la fila trasera, poniéndose de pie):** "Señoría, conforme al artículo 14.3, la exención analógica ampara expresamente el combate sin visor predictivo siempre que el aspirante mantenga integridad deportiva y control sobre su equipo."
> **Dante Okoro:** "Gracias, Inspector Orduña. Tome asiento. Conozco el artículo mejor que los que lo redactaron en el 64. Lo que esta sala aún no sabe es si \PN ejerce ese derecho con disciplina... o con temeridad."

> **Dante Okoro:** *(desciende los tres escalones del estrado hasta pisar la arena)* "El reglamento de 2052 permitía resolver litigios de licencia mediante **Prueba de Veredicto**. Cuarenta y nueve años llevo mirando pistas, \PN. Vi caer la Liga vieja cuando nadie quiso pagar sus deudas y vi levantarse SYNAPSE prometiendo orden. Las normas no son justas. Son el único suelo que tenemos."

> **\PN:** *(ELECCIÓN)*
> - **`[A]`** *"Entonces júzgueme por el reglamento, señoría, no por los intereses de quien le paga la sala."* (`VAR_TONO_S += 1`)
> - **`[B]`** *"¿De verdad cree que este tribunal sigue siendo suyo cuando el público ya ni viene a mirar?"* (`VAR_TONO_H += 1`)
> - **`[C]`** *"Bonito discurso. ¿Y si su suelo está podrido por debajo, qué hacemos?"* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas:**
- **Si `[A]`:**
  > **Dante Okoro:** *(asiente una sola vez)* "Respuesta de letrado. Eso es exactamente lo que voy a hacer."
- **Si `[B]`:**
  > **Dante Okoro:** *(su mirada se endurece; un músculo de la mandíbula le tiembla)* "Un tribunal no necesita aplausos para ser tribunal, muchacho/a. Pero sí necesita que alguien respete la línea blanca del campo. Cruce esa línea y enséñeme lo que vale."
- **Si `[C]`:**
  > **Dante Okoro:** *(sostiene la mirada durante tres segundos largos, en silencio)* "Si el suelo está podrido, el que pisa fuerte lo rompe... y cae con todo lo demás. Veamos cuánto aguanta usted antes de hundirse."

---

### 3.6.2 — Combate completo: Líder 4 Dante Okoro (`LIDER_ORACULO,Dante`)

**Configuración técnica:**
- Llamada: `TrainerBattle.start(:LIDER_ORACULO, "Dante")`
- **BGM:** `NV_Boss_DanteOkoro.opus` (percusión pesada de timbal + metales graves + pulso cronométrico estricto).
- `SW_BATALLA_ORACULO = ON` · `VAR_CONFIANZA_BASE = 82`
- **Equipo (Lucha/Normal, Nv. 35–38):**
  1. `HITMONLEE` Nv. 35 · Hab: `RECKLESS` · Obj: `EXPERTBELT` · Movs: `HIGHJUMPKICK`, `KNOCKOFF`, `FAKEOUT`, `BLAZEKICK`
  2. `HITMONCHAN` Nv. 36 · Hab: `IRONFIST` · Obj: `ASSAULTVEST` · Movs: `DRAINPUNCH`, `ICEPUNCH`, `THUNDERPUNCH`, `MACHPUNCH`
  3. `URSARING` Nv. 37 · Hab: `GUTS` · Obj: `FLAMEORB` · Movs: `FACADE`, `CLOSECOMBAT`, `CRUNCH`, `PROTECT`
  4. `SNORLAX` *(ace)* Nv. 38 · Hab: `THICKFAT` · Obj: `LEFTOVERS` · Movs: `BODYSLAM`, `HEAVYSLAM`, `CRUNCH`, `REST`
- **Efecto de Arena en DESFASE (`:dante_stenographer_raw`):** Al disparar **DESFASE**, los dos drones estenógrafos de la sala sufren un corte de filtrado y pasan a **Grabación Cruda Sin Edición** (`[TRIBUNAL] Drones estenógrafos en modo bruto: el registro del combate no puede ser editado por SYNAPSE`), reduciendo la capacidad de contramedida de Dante en los turnos restantes.

**Diálogos reactivos en combate:**
- *`:battle_start`:*
  > **Dante Okoro:** "Se abre la vista probatoria. Sin pausas, sin concesiones. Cada golpe queda en acta."
- *Turno 1 (lectura alta):*
  > **Dante Okoro:** "El árbitro predictivo señala un setenta y seis por ciento de apertura conservadora. Disciplina frente a instinto."
- *Si \PN usa movimiento de disrupción (`Interferencia`, `Jugada Ciega`, `Cortacircuito`):*
  > **Dante Okoro:** "Interesante. No es un truco de callejón; sabes exactamente qué pieza estás golpeando."
- *`:low_confidence` (`Confianza < 40 %`):*
  > **Dante Okoro:** "Treinta y cuatro por ciento en el acta arbitral... Mis Pokémon están peleando a pelo, igual que hace veinte años."
- *`:desync_start` (Primer DESFASE):*
  > *[FX: glitch limpio; los dos drones estenógrafos sueltan un zumbido grave y su luz pasa de cian a blanco crudo.]*
  > **\c[2][TRIBUNAL] Filtro algorítmico interrumpido: estenografía en modo bruto sin edición corporativa.\c[0]**
  > **Dante Okoro:** *(deja escapar una risa breve, grave, casi asombrada)* "Has silenciado a los cronistas de la Corporación. Por fin un asalto que no viene escrito de antes."
- *`:last_pokemon` (entra `Snorlax` Nv. 38):*
  > **Dante Okoro:** "Cuarenta años de jurisprudencia encima de estos hombros. Si quieres que este tribunal reconozca tu camino, levanta ese muro."
- *Si el jugador pierde:*
  > **Dante Okoro:** "Orden insuficiente. Desestimo la moción de insignia por falta de consistencia, pero suspendo tu inhabilitación cuarenta y ocho horas. Ordena tu equipo y vuelve a pedir audiencia."
- *`LoseText` (Victoria de \PN):*
  > **Dante Okoro:** "Visto para sentencia... Tu método no es caos, \PN. Es un oficio que creíamos muerto."

---

### 3.6.3 — Despacho de Dante: las actas falsificadas y Decisión `D7`

> *[Dante regresa al estrado, mira a los Auditores SYNAPSE con una seriedad pétrea y golpea una sola vez con el mazo.]*

> **Dante Okoro:** "Se absuelve al aspirante \PN del cargo de combate no conforme. El método analógico acreditado cumple con la disciplina deportiva exigida por el artículo 14. Se levanta la sesión. Desalojen la sala."

> *[Los auditores recogen sus carpetas con mala cara y salen. Orduña le hace una inclinación respetuosa a Dante antes de esperar fuera en el pasillo. Dante hace una seña seca a \PN para que pase por la puerta trasera hacia su despacho privado.]*

> *[Despacho estrecho de paredes grises y archivadores metálicos reales —ni una ventana al exterior—. Sobre el escritorio hay una foto vieja de una promoción de árbitros de 2068 y un sello metálico. Dante saca la **Insignia Veredicto** (una balanza partida por una línea recta) y una MT de una caja de terciopelo gastado.]*

> **Dante Okoro:** "La **Insignia Veredicto**, y la **MT Demolición**. Te las has ganado rompiendo mi defensa sin ensuciar la pista."

> *(Se activan `SW_DANTE_DERROTADO = ON`, `SW_INSIGNIA_VEREDICTO = ON`, `$player.badges[3] = true`, `VAR_DANTE_RESULTADO`, +4.560 Cr., `MT31 Demolición`.)*

> *[Dante no se sienta detrás de la mesa. Se apoya en el borde, mirando el vaso de agua medio vacío. Respira hondo; de pronto parece diez años mayor.]*

> **Dante Okoro:** "Me quedan tres años y cuatro meses para la jubilación íntegra. Tengo una prótesis renal que el seguro básico del Subsuelo no mantiene y una hija estudiando fuera de Paldea con beca de mérito."

> *[Mete la mano en el cajón inferior con llave y saca tres tomos encuadernados en lomo azul oscuro, marcados con sellos del Circuito de 2079 a 2088.]*

> **Dante Okoro:** "Aquí dentro hay cuarenta y dos actas disciplinarias firmadas de mi puño y letra. Entrenadores sin implante, o entrenadores que cuestionaron el perfilado de sus Pokémon, descalificados por 'agresión física simulada', 'manipulación de campo' o 'negligencia térmica'." *(Abre una página al azar: las anotaciones marginales llevan sello interno de SYNAPSE Corp.)* "Ninguno de esos expedientes era real, \PN. Me los mandaba el Departamento Legal de Torre Zafiro el jueves y yo los firmaba el viernes para que sus Pokémon pasaran a Descarte sin recurso posible."

> **\PN:** *(mira las firmas; la tinta azul de Dante se repite página tras página)*
> —¿Por qué me lo enseña? Si esto sale de este despacho, se acabó su pensión.

> **Dante Okoro:** "Porque hoy, por primera vez en nueve años, he juzgado un combate de verdad y me he dado vergüenza al volver a entrar aquí." *(Empuja los tres tomos hacia el centro de la mesa, junto a una memoria cifrada con su certificado digital.)* "Si me delatas con mi firma entera, no me quedará ni el seguro médico. Si me encubres, la mierda seguirá oliendo debajo de la alfombra. Haz lo que un juez no tuvo valor de hacer solo."

### ELECCIÓN (`D7` — Testimonio y actas de Dante Okoro):

- **`[Opción 1]` Filtrar el testimonio íntegro (actas + firma de Dante) a la prensa y redes de Ruido Blanco.**
  > **\PN:** "Si tapamos su nombre, mañana SYNAPSE dirá que las actas son un montaje de hackers del Subsuelo. Necesitan un juez real en la primera página."
  > **Dante Okoro:** *(cierra los ojos dos segundos; cuando los abre, hay una extraña serenidad en su rostro cansado)* "Tienes razón. Es el precio exacto de cuarenta y dos firmas. No me pidas que te dé las gracias... pero por fin dormiré sin el mazo atravesado en la garganta."
  > *[En menos de una hora, los canales libres y las pantallas pirateadas de Neo-Mesagosa reproducen las actas con la firma de Dante Okoro. SYNAPSE suspende cautelarmente al Tribunal, congela la pensión de Dante e inicia expediente sancionador contra él. Al salir al vestíbulo, Orduña sacude la cabeza con tristeza pero admite que el escándalo acaba de abrir una grieta mediática enorme.]*
  > *(Efectos: `VAR_D7_VEREDICTO = 1`, `SW_D7_RESUELTA = ON`, `SW_DANTE_TESTIMONIO_FILTRADO = ON`, `REP_RUIDO += 18`, `REP_SUBSUELO += 10`, `REP_SYNAPSE -= 20`.)*

- **`[Opción 2]` Proteger su nombre redactando el informe (publicar las irregularidades con firma tachada).**
  > **\PN:** "No voy a destrozarle la vida ni la prótesis cuando ha sido el único que me ha dejado pelear limpio en esa pista. Publico las cuarenta y dos causas y el rastro de Torre Zafiro, pero borro su sello personal."
  > **Dante Okoro:** *(aprieta los labios; su mano cae sobre la carpeta como si pesara veinte kilos)* "Me dejas la pensión entera... y la vergüenza a medias. Los abogados de SYNAPSE dirán que son borradores anónimos sin validez procesal, pero al menos los nombres de esos cuarenta y dos chicos vuelven a existir fuera de la caja fuerte. Cuídate, \PN."
  > *(Efectos: `VAR_D7_VEREDICTO = 2`, `SW_D7_RESUELTA = ON`, `REP_SUBSUELO += 8`, `REP_COMISION += 5`, `REP_RUIDO -= 5`.)*

- **`[Opción 3]` Entregar el dossier sellado al Inspector Ismael Orduña (vía legal de la Comisión).**
  > **\PN:** "Ni prensa amarilla ni favores a escondidas. Fuera en el pasillo está el único funcionario que todavía lee la ley entera. Se lo entrego sellado a Orduña para que abra instrucción oficial."
  > **Dante Okoro:** "El camino lento... Cuando Orduña arme el sumario, puede que SYNAPSE ya haya cambiado el reglamento dos veces. Pero al menos mi firma irá a un juzgado y no a un circo de redes."
  > *[Fuera, en el pasillo, **Inspector Orduña** recibe los tres tomos y la llave criptográfica con manos que tiemblan ligeramente de puro vértigo profesional.]*
  > **Inspector Orduña:** "Esto... Esto junto con el artículo 14... \PN, si llegamos al cierre de temporada sin que nos cierren la oficina, acabas de darme munición real para sentar a la cúpula de SYNAPSE."
  > *(Efectos: `VAR_D7_VEREDICTO = 3`, `SW_D7_RESUELTA = ON`, `REP_COMISION += 20`, `REP_SYNAPSE -= 8`, `REP_RUIDO -= 5`.)*

---

# BLOQUE C — RUTA 5 Y ENCLAVE RAÍZ (`Map123`–`Map125`)
### *Líder 7: Camila Reyes-Ortega (Insignia Genoma) & Puente al Acto III*

---

## ESCENA 3.7 — «Diecisiete segundos bajo la lluvia» (`Map123` Ruta 5 — Senda Desconectada)

**Mapa:** `Map123` (`44×32`, `TS 37 PC2089_Routes`, Bioma `:bio_sanctuary`: sin clima, tinte esmeralda nocturno suave `[-18, 12, -4, 8]`).  
**BGM:** `NV_Senda_Desconectada.opus` (piano muy espaciado, arroyo de agua limpia, hojas movidas por el viento; **cero electrónica**).  
**Condición:** Cruce oeste desde `Map120` Pico Crio `(00, 18..21)` hacia `Map123` `(42, 14..17)`.

### 3.7.1 — Zona muerta y silencio real

**EVENTO 3.7A (Autorun al entrar en `Map123`, `(40, 15)`):**

> *[Apenas veinte pasos al oeste del paso nevado, la nieve cede a piedra cubierta de musgo negro, helechos altos y arroyos claros entre robles húmedos. Al fondo del sendero, hongos pálidos brillan con una luz verde esmeralda (`#10B981`).]*

> *[SFX: un último chasquido eléctrico en el cinturón. La pantalla lateral del Visor Analógico parpadea una vez y se apaga el indicador de red:]*  
> **`[COBERTURA SYNAPSE: 0,0 % · SIN REPETIDORES · MODO LOCAL PURO]`**

> *[Por primera vez desde que empezó la aventura, no se oye ningún zumbido de transformador, ningún dron de patrulla, ningún anuncio lejano. Solo agua corriendo sobre guijarros y el roce del viento entre copas húmedas.]*

> *[Apoyada contra un puente de madera viejo, con su taza metálica humeante entre los dedos y el parche oscuro sobre el ojo izquierdo, está **Sora Kuroda** (`54`, `pc2089_sora.png`). A sus pies, su viejo **Absol** con una cicatriz plateada en el hocico levanta una oreja hacia \PN y vuelve a apoyarla sobre las patas.]*

> **Sora Kuroda:** *(sin levantarse enseguida)* "Raro, ¿eh? Al principio da hasta un poco de vértigo. Como cuando te quitas unos cascos que llevabas tres días puestos."

> **\PN:** "Sora... ¿qué haces tan al norte?"

> **Sora Kuroda:** "Lo mismo que tú: caminar hacia el único consejo de esta península que no pide permiso por internet para reunirse. Vamos. El puente está resbaladizo."

*(El jugador camina unos pasos junto a Sora —modo acompañante temporal o avance guiado por la pasarela hacia el Cementerio de Drones `(28..33, 22..26)`—.)*

---

### 3.7.2 — El Cementerio de Drones y la confesión de Ciudad Brasa (2057)

**EVENTO 3.7B (Autorun al pasar junto al claro `(30, 23)`, donde tres carcasas de drones SYNAPSE oxidadas descansan cubiertas de hiedra y musgo):**

> *[Sora se detiene frente al chasis hueco de un dron antiguo. Con la punta de la bota aparta una rama de hiedra. Dentro del metal oxidado ha anidado una cría de `Phantump` o pequeños hongos fosforescentes.]*

> **Sora Kuroda:** "Treinta y dos años atrás, cuando Elena y yo salíamos de trabajar de los analizadores de la Liga vieja, nos sentábamos en unas escaleras detrás del estadio municipal de Ciudad Brasa a comer bocadillos fríos. Ella tenía treinta y seis años; era ya la mente más brillante de la sala. Yo veintidós."

> **\PN:** *(se detiene a su lado; la lluvia fina humedece el cuero gastado de la cazadora de Sora)*
> —¿Os conocíais de antes de ORÁCULO?

> **Sora Kuroda:** *(suelta una risa corta, seca, sin gota de alegría)* "No solo nos conocíamos. Yo la convencí para que no dejara los números cuando el primer director de la Liga se rió de su modelo de probabilidad. Y cuando montó **ORÁCULO v1** en unas gafas gruesas de cristal verde... fui yo quien le escribió la fórmula de cálculo de **entropía** para que el algoritmo supiera cuándo un entrenador estaba improvisando. Un año entero encerradas en un piso sin calefacción."

> *[Sora sorbe un trago de su taza metálica ya tibia. Su único ojo mira al suelo musgoso, muy fijo.]*

> **Sora Kuroda:** "Su hija **Lía** tenía quince años cuando empezó a entrenar conmigo. Era lista como su madre y testaruda como yo. Le encantaban las remontadas imposibles; decía que ganar siguiendo la tabla era como hacer crucigramas con las soluciones delante."

> **\PN:** *(ELECCIÓN)*
> - **`[A]`** *"Y en Ciudad Brasa fuiste tú quien le dijo que desobedeciera al visor."* (`VAR_TONO_S += 1`)
> - **`[B]`** *"Sora... no hace falta que cargues sola con lo que pasó en 2057 si no quieres."* (`VAR_TONO_H += 1`)
> - **`[C]`** *(si `SW_PISTA_CB2057 == ON`)* *"Antes de que sigas: alguien en Pico Crio me habló de diecisiete segundos borrados en el acta de Ciudad Brasa."* / *(si no)* *"¿Elena sabe que tú inventaste el visor analógico a partir de su trabajo?"* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas:**
- **Si `[A]`:**
  > **Sora Kuroda:** *(asiente despacio, sin apartar la vista)* "Sí. No hace falta suavizarlo. En el tercer turno, el prototipo v1 pitó en amarillo: *riesgo de sobrepresión térmica en barrera norte, 34 %*. Lía me miró esperando permiso. Y yo le dije: *'Las máquinas no leen el coraje. Tira al centro y sorpréndelo.'*"
- **Si `[B]`:**
  > **Sora Kuroda:** *(niega con la cabeza; la cicatriz junto al parche se arruga un poco)* "No lo hago por lástima de mí misma, \PN. Lo hago porque si te mando hacia el Cráter Cero, tienes derecho a saber en qué barro pisas. En el tercer turno el prototipo pitó en amarillo... y yo le dije a una cría de quince años que no hiciera caso de la máquina."
- **Si `[C]` (con `SW_PISTA_CB2057`):**
  > *[Sora se queda helada. La taza metálica se detiene a medio camino de su boca.]*
  > **Sora Kuroda:** *(voz baja, dura)* "¿Diecisiete segundos? ¿Quién te ha dado un código de archivo de 2057? Porque Elena me dijo en el tanatorio que la v1 se quedó ciega en el instante del choque... Si el sistema sí grabó algo antes o después, y alguien lo escondió..." *(Aprieta los dientes; vuelve a mirar al sendero)* "Escúchame igual hasta el final. Necesito decirte mi parte antes de preguntar por la suya."
- **Si `[C]` (sin `SW_PISTA_CB2057`):**
  > **Sora Kuroda:** "Lo sabe. Por eso me mira como quien mira un espejo roto."

> **Sora Kuroda:** "La jugada fue brillante. El Pokémon contrario no la vio venir. Y el impacto desvió una descarga contra la valla norte del estadio viejo, justo donde los contratistas habían ahorrado en aislamiento. Once heridos. Y Lía en la lona antes de que llegara la ambulancia."

> *[Silencio largo. Solo el agua del arroyo sobre las piedras.]*

> **Sora Kuroda:** "Elena no me gritó ni una sola vez. Eso fue lo peor. Se sentó delante del cuerpo, cogió la lente partida de las gafas de Lía —la que todavía lleva colgada al cuello— y me dijo: *'Nunca más. Nadie tiene derecho a jugarse la vida de otro por sentir algo bonito en una grada.'* Aquella noche nos partimos en dos mitades que no vuelven a encajar. Ella juró extirpar el error humano del mundo. Y yo..." *(mira a Absol, luego a \PN)* "...yo juré demostrar que se puede improvisar sin matar a nadie. Que la libertad no es irresponsabilidad. Pero hay noches en que miro a Elena... y sigo sin saber cuál de las dos perdió la cabeza primero."

> **\PN:** *(ELECCIÓN)*
> - **`[A]`** *"Las dos erais responsables de esa pista. Y ahora ninguna quiere soltar el timón."* (`VAR_TONO_S += 1`)
> - **`[B]`** *"El Visor Analógico es la lente de v1 invertida, ¿verdad? Por eso me elegiste a mí sin implante."* (`VAR_TONO_H += 1`)
> - **`[C]`** *"Pues prepárate, porque si Quint... si la gente de arriba ha borrado archivos de aquel día, esto no se acaba en el gimnasio."* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas:**
- **Si `[A]`:** **Sora:** "Mm. Duro, pero justo. Por eso te entrené."
- **Si `[B]`:** **Sora:** *(sonríe apenas, un gesto cansado)* "Ya lo sabes. Lleva dentro una inscripción raspada: *'Para Lía'*. Pensé que en tus manos dejaría de ser una tumba."
- **Si `[C]`:** **Sora:** "No. No se acaba. Anda, entremos al Enclave antes de que oscurezca del todo."

*(En Ruta 5, el jugador puede enfrentar a dos Guardianes del Bosque (`pc2089_raiz.png`, Nv. 47–49) y un Hacker de Ruido Blanco en el cementerio de drones (`pc2089_hacker.png`), y recoger `:CHIPRUIDO` entre los restos cubiertos de musgo.)*

> *(Se activan `SW_RUTA5_DESCONEXION = ON`, `SW_SORA_CONFESION_BRASA = ON`.)*

---

## ESCENA 3.8 — «La misericordia del bisturí» (`Map124` Enclave Raíz & `Map125` Invernadero del Consejo Analógico — Camila Reyes-Ortega)

### 3.8.1 — Contraste en la comuna (`Map124` Enclave Raíz)

**Mapa:** `Map124` (`48×38`, `TS 34 PC2089_Raiz`, Bioma `:bio_sanctuary`: sin clima, tinte `[-18, 12, -4, 8]`).  
**BGM:** `NV_Enclave_Raiz.opus` (cuerdas pulsadas suaves, agua de estanque, ambiente orgánico cálido).

> *[Bajo una cúpula geodésica viva formada por troncos entrelazados y enredaderas bioluminiscentes verdes y turquesa, el **Enclave Raíz** respira a otro ritmo. Huertos de terrazas, pasarelas de madera sin un solo cable de alta tensión, y en el **Estanque del Árbol Madre** (`(24, 27)`), una docena de Pokémon Descarte —Zigzagoon cojos, un Grimer sin etiqueta, un Murkrow con un ala vendada— duermen sin Poké Balls ni collares de seguimiento.]*

**EVENTO 3.8A (Frente a la escalinata del Invernadero `(24, 15)`):**

> *[Junto al estanque aguarda el **Sabio Raíz** (`pc2089_raiz.png`, barba gris trenzada, túnica de lino crudo manchada de tierra) discutiendo con un tono contenido pero tenso frente a una mujer alta de cuarenta y cinco años con bata botánica verde esmeralda recorrida por filamentos luminosos y un farol orgánico en la mano: **Camila Reyes-Ortega** (`45`).]*

> **Sabio Raíz:** "Le diste el visto bueno a las enmiendas de fibra óptica en el invernadero norte, Camila. Si empiezas a instalar sensores en los bancales, mañana querrás poner medidores hasta en la savia del Árbol Madre."

> **Camila Reyes-Ortega:** *(voz firme, culta, sin impaciencia)* "No son repetidores de SYNAPSE, maestro. Son micro-espectrómetros para medir la respuesta sináptica de las cepas nuevas. Sin datos limpios operamos a ciegas, y operar a ciegas en genética es carnicería."

> **Sabio Raíz:** *(ve llegar a \PN y a Sora)* "Ah. Aquí está la última esperanza de Sora. Dime tú, joven: ¿qué sentido tiene cruzar cinco montañas huyendo de una máquina que te dice qué hacer, para acabar dentro de un invernadero donde cortan los nervios de un ser vivo para hacerlo 'más dócil'?"

> **Camila Reyes-Ortega:** *(gira la cabeza hacia \PN; sus ojos oscuros detrás de unas gafas finas de pasta verde son serenos e inquietantemente compasivos)* "No los hago más dóciles, Sabio. Los hago invulnerables al suplicio. Pasa adentro, \PN. Si el Consejo quiere ponerte a prueba antes de abrirte el Túnel del Sur, hagámoslo delante de mis plantas."

*(Nota: El jugador puede curar su equipo libremente en el **Estanque del Árbol Madre** `(24, 27)` y hablar con los botánicos de la comuna sobre la historia del Enclave antes de entrar a `Map125`.)*

---

### 3.8.2 — Debate ético en el Invernadero del Consejo (`Map125`)

**Mapa:** `Map125` (`24×18`, `TS 36 PC2089_Interiors`, Bioma `:interior_cyber`, tinte equilibrado verde-ámbar `[-10, 10, -2, 4]`).  
**BGM:** `NV_Invernadero_Consejo.opus` (arpa sintética orgánica + pulso lento y grave).

> *[El Invernadero une dos mundos incompatibles bajo la misma bóveda de cristal: al centro, una mesa semicircular de piedra musgosa donde se sientan Sora Kuroda, el Sabio Raíz y dos Consejeros; al norte, separado por cortinas translúcidas de cultivo, un laboratorio limpio con placas de Petri luminosas y un **Ferrothorn variocolor** de púas doradas y cuerpo azulado suspendido con total quietud sobre el bancal de combate: **«Génesis»**.]*

**Entrenadores previos del Consejo (opcional/obligatorio para llegar al bancal):**
1. **Consejera Beatriz (`pc2089_raiz.png`, `(05, 09)`):** `TREVENANT` Nv. 48, `ARAQUANID` Nv. 49. *"Si quieres la llave del Túnel Analógico, demuéstranos que sabes escuchar a un equipo sin dictarles cada paso."*
2. **Consejero Darío (`pc2089_raiz.png`, `(19, 09)`):** `TANGROWTH` Nv. 48, `YANMEGA` Nv. 49. *"Camila salvó nuestras cosechas de la plaga de 2081. No la juzgues como a los burócratas de Neo-Mesagosa."*

**EVENTO 3.8B (Careo ante la pista de combate `(12, 05)`):**

> *[Camila acaricia suavemente una de las placas metálicas de **Ferrothorn «Génesis»**. El Pokémon no retrocede ni se eriza; ni siquiera parpadea cuando una espina suya roza el filo de una podadora.]*

> **Camila Reyes-Ortega:** "¿Ves eso, \PN? Hace cuatro años, un golpe de `Envite Ígneo` a quemarropa dejaba a un Ferrothorn retorciéndose en el suelo durante seis horas de recuperación. Fui veterinaria en las ligas regionales antes de entrar en genética. Lo que más odiaba del deporte no eran las reglas: era el sonido de los animales gritando cuando sus entrenadores querían épica."

> **Camila Reyes-Ortega:** "Aislé el gen de transmisión nociceptiva en variantes Planta y Bicho. **Génesis no siente dolor físico.** Ni por fuego, ni por acero, ni por cansancio extremo. Puede pelear al cien por cien y caer con la misma calma con la que cae una hoja en octubre. Dime, sinceramente: ¿cómo puedes defender la violencia del combate clásico frente a una misericordia así?"

> **Sabio Raíz (desde la mesa de piedra):** "Díselo tú, Camila: cuenta también a quién le vendiste el primer informe de tu cepa en 2085. Porque ORÁCULO empezó a clasificar a los Pokémon con alta sensibilidad al estrés como *Descartes ineficientes* justo después de leer tu artículo sobre 'tolerancia optimizada'."

> **Camila Reyes-Ortega:** *(su voz se tensa apenas; por primera vez muestra la grieta bajo la bata verde)* "Me robaron las conclusiones preliminares para justificar su cuota de eficiencia. Yo publiqué para eliminar el sufrimiento en pista, no para mandar a los sensibles a la basura."

> **\PN:** *(mira a Camila, al Sabio, y a `Génesis` inmóvil en medio de la arena — ELECCIÓN)*
> - **`[A]`** *"El dolor es una alarma biológica, Camila. Si se la apagas, un Pokémon no sabe cuándo retirarse antes de romperse del todo."* (`VAR_TONO_S += 1`)
> - **`[B]`** *"¿Le preguntaste alguna vez a Génesis si quería dejar de sentir? La compasión sin consentimiento es otra forma de mandar."* (`VAR_TONO_H += 1`)
> - **`[C]`** *"Quitaste el dolor para que los humanos no tuviéramos mala conciencia mirando el combate. El favor te lo hiciste a ti, no a ellos."* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas:**
- **Si `[A]`:**
  > **Camila Reyes-Ortega:** *(asiente despacio con rigor científico)* "Por eso monitorizo su fatiga celular en tiempo real. El desgaste estructural sigue midiéndose; lo que he eliminado es la agonía inútil. ¿O acaso crees que el miedo ayuda a pensar mejor?"
- **Si `[B]`:**
  > **Camila Reyes-Ortega:** *(se detiene en seco; mira a su Ferrothorn durante dos segundos interminables)* "Ningún Pokémon firmó nunca el reglamento de la Liga ni el de la Liga Analógica, \PN. Todos decidimos por ellos cada vez que abrimos una Poké Ball. Al menos yo decidí ahorrarles las lágrimas."
- **Si `[C]`:**
  > **Camila Reyes-Ortega:** *(sus labios forman una línea fina, dolida)* "Ojalá fuera tan simple como tranquilizar mi conciencia. Si supieras las noches que pasé cosiendo cortes por vanidad de un campeonato..." *(Levanta la barbilla.)* "Basta de teoría. El Consejo necesita saber si tienes nivel para cruzar el Cráter, y yo necesito ver qué hace tu equipo cuando se enfrenta a alguien que no retrocede ante el daño."

> *(Se activa `SW_CAMILA_DEBATE_VISTO = ON`.)*

---

### 3.8.3 — Combate completo: Líder 7 Camila Reyes-Ortega (`LIDER_ORACULO,Camila`)

**Configuración técnica:**
- Llamada: `TrainerBattle.start(:LIDER_ORACULO, "Camila")`
- **BGM:** `NV_Boss_CamilaGenoma.opus` (violonchelo tenso + sintetizador cristalino + arpegios que se fragmentan al entrar en DESFASE).
- `SW_BATALLA_ORACULO = ON` · `VAR_CONFIANZA_BASE = 85` *(modelado por el Bio-Analizador Genético del invernadero: mide micro-reflejos neuromusculares en lugar de implante cortical)*
- **Equipo (Planta/Bicho, Nv. 50–53):**
  1. `LEAVANNY` Nv. 50 · Hab: `SWARM` · Obj: `FOCUSSASH` · Movs: `STICKYWEB`, `LEAFBLADE`, `XSCISSOR`, `SWORDSDANCE`
  2. `VILEPLUME` Nv. 51 · Hab: `EFFECTSPORE` · Obj: `BLACKSLUDGE` · Movs: `SLUDGEBOMB`, `GIGADRAIN`, `STRENGTHSAP`, `SLEEPPOWDER`
  3. `HERACROSS` Nv. 51 · Hab: `GUTS` · Obj: `FLAMEORB` · Movs: `CLOSECOMBAT`, `MEGAHORN`, `FACADE`, `KNOCKOFF`
  4. `SCIZOR` Nv. 52 · Hab: `TECHNICIAN` · Obj: `OCCABERRY` · Movs: `BULLETPUNCH`, `UTURN`, `SWORDSDANCE`, `DUALWINGBEAT`
  5. `FERROTHORN` *(«Génesis», variocolor)* Nv. 53 · Hab: `IRONBARBS` *(nota narrativa: variante genética insensible al dolor)* · Obj: `LEFTOVERS` · Movs: `POWERWHIP`, `GYROBALL`, `LEECHSEED`, `BODYPRESS`
- **Efecto de Arena en DESFASE (`:camila_spore_desync`):** Al disparar **DESFASE**, las esporas bioluminiscentes del invernadero saturan los lectores ópticos del Bio-Analizador Genético (`[INVERNADERO] Sobrecarga de esporas fosforescentes: la telemetría reflexiva de Camila pierde lectura de pulso`), reduciendo la precisión predictiva de sus cambios tácticos durante 2 turnos.

**Diálogos reactivos en combate:**
- *`:battle_start`:*
  > **Camila Reyes-Ortega:** "Sin ruido de ciudad, sin implantes en la sien... solo biología pura y lectura neuromuscular. Veamos cuánto vale tu entropía frente a un organismo diseñado sin miedo."
- *Turno 1:*
  > **Camila Reyes-Ortega:** "Red Viscosa arriba. Mis cepas no dudan ni recalculan por pánico: responden a la física pura."
- *`:low_confidence` (`Confianza < 40 %`):*
  > **Camila Reyes-Ortega:** "¿Cómo estás variando el ritmo de respuesta sin cambiar de formación? Mi bio-monitor marca treinta y dos por ciento..."
- *`:desync_start` (Primer DESFASE):*
  > *[FX: glitch esmeralda; el invernadero entero destella con nubes de esporas doradas que ciegan las cámaras térmicas de los bancales.]*
  > **\c[3][INVERNADERO] Polinización por sobrecarga: los sensores sinápticos han perdido la traza del vínculo humano.\c[0]**
  > **Camila Reyes-Ortega:** *(se quita las gafas con un gesto rápido; mira directamente a la pista)* "¡Imposible! El vínculo de tus Pokémon no responde a un patrón reflejo... están improvisando contigo en el aire."
- *`:last_pokemon` (entra `Ferrothorn` variocolor «Génesis» Nv. 53):*
  > **Camila Reyes-Ortega:** "Adelante, **Génesis**. No siente dolor, no siente pánico, no conoce la derrota como trauma. Demuéstrame qué tienes tú que sea más real que la paz de esta hoja."
- *Momento especial de vínculo (cuando `Génesis` baja del 25 % PS tras un DESFASE):*
  > *[«Génesis» se tambalea. No siente dolor físico alguno... pero en lugar de ejecutar el golpe automático del protocolo genético, gira su coraza metálica un segundo para mirar a Camila con inquietud genuina, intentando interponerse entre ella y el ataque.]*
  > **Camila Reyes-Ortega:** *(se queda muda un instante; sus ojos se abren con asombro)* "¿Qué...? Tú no tienes receptores de alarma... ¿por qué dudas por mí?"
- *Si el jugador pierde:*
  > **Camila Reyes-Ortega:** "Tus Pokémon sienten el cansancio y la duda antes que los míos. Descansa en el Estanque del Árbol Madre y replantea tu enfoque; el Cráter no perdona buenas intenciones mal armadas."
- *`LoseText` (Victoria de \PN):*
  > **Camila Reyes-Ortega:** "Ha caído... sin una sola queja física, y aun así quiso mirar atrás para protegerme. Tal vez el dolor no era lo que sobraba."

---

### 3.8.4 — Resolución con el Consejo Analógico y entrega de la Insignia Genoma

> *[Camila cura de inmediato a «Génesis» con un pulverizador herbal sin esperar a máquinas. Se acerca despacio a \PN y saca de su bata una insignia con forma de doble hélice vegetal encajada en latón: la **Insignia Genoma**.]*

> **Camila Reyes-Ortega:** "Toma la **Insignia Genoma**, y esta **MT Energibola**." *(Mira de reojo al Sabio Raíz y a Sora.)* "Génesis me ha enseñado algo que diez años de microscopio no supieron medir: el miedo a perder al otro no viene en los nervios de la piel. Se queda incluso cuando los apagas."

> *(Se activan `SW_CAMILA_DERROTADA = ON`, `SW_INSIGNIA_GENOMA = ON`, `$player.badges[6] = true`, `VAR_CAMILA_RESULTADO`, +6.360 Cr., `MT53 Energibola`.)*

> **Sabio Raíz:** *(se levanta de la mesa de piedra, apoyando ambas manos sobre la madera)* "¿Y qué piensas hacer ahora con tus placas de cultivo, Camila?"

> **Camila Reyes-Ortega:** *(baja la mirada hacia su cuaderno de laboratorio; lo cierra y lo coloca en el centro de la mesa del Consejo)* "Suspendo toda edición germinal de insensibilidad sensorial. Hoy mismo. No destruiré las cepas que ya viven —Génesis merece seguir aquí tanto como cualquiera—, pero no nacerá ni un solo Pokémon mudo de dolor más sin un código ético de consentimiento firmado por todo el Consejo."

> **Sabio Raíz:** *(su expresión severa se suaviza un milímetro; asiente con respeto viejo)* "Entonces vuelves a tener asiento en esta mesa, hija. Y tú, \PN..."

> *[El Sabio saca una pesada **Llave del Túnel Analógico** de hierro forjado, mientras **Sora** coloca a su lado una tarjeta magnética blanca raspada en una esquina: la **Clave Cénit**.]*

> **Sora Kuroda:** "El Enclave cumple su palabra. Si vas a entrar en el Cráter Cero sin pasar por las ametralladoras láser de la Compuerta Norte de Neo-Mesagosa, hay un túnel subterráneo excavado hace treinta años al sureste del santuario. Zeta ya está bajando equipos de interferencia por esa galería."

> **Camila Reyes-Ortega:** "Ten cuidado ahí abajo, \PN. Lo que construyó Elena en el fondo del Cráter no se parece a mis invernaderos. Allí no intenta quitarle el dolor a un Pokémon... intenta quitarle la duda a una especie entera."

> *(Se activa `SW_TUNEL_ANALOGICO_ABIERTO = ON`. El pasaje SE de `Map124` `(38, 34)` queda abierto hacia `Map126` Acceso al Cráter Cero.)*

---

## ESCENA 3.9 — «El último punto ciego» (Puente hacia el Acto III)

**Mapa:** Borde este de `Map124` / linde con `Map123` (mirador natural de roca sobre el valle lejano, donde vuelve la cobertura).  
**BGM:** Silencio de bosque que se rompe bruscamente por `NV_Alerta_Global_v4.opus` (alarma grave de dos tonos, pulso cardíaco acelerado en sub-bajo).  
**Condición:** Autorun al salir de `Map125` / cruzar la linde hacia la salida tras obtener `SW_TUNEL_ANALOGICO_ABIERTO = ON`.

**EVENTO 3.9 (Cinemática de cierre del Acto II):**

> *[\PN y Sora salen a la cresta rocosa donde la cúpula vegetal del Enclave deja ver el horizonte del centro de Paldea. Muy lejos hacia el sur-centro, sobre la depresión oscura de Cráter Cero, el cielo nocturno está partido por una columna vertical de luz cian y violeta que asciende desde la tierra hacia las nubes de tormenta.]*

> *[SFX: vibración violenta, continua. En cuanto el comunicador viejo de \PN sale de la sombra mineral del bosque, la pantalla estalla con cuatro notificaciones superpuestas a la vez.]*

> **\c[2][EMISIÓN DE EMERGENCIA — RED NACIONAL SYNAPSE]:\c[0]**  
> *"DIRECTIVA CERO ACTIVADA. Por resolución del Consejo Ejecutivo, comienza el **Despliegue Global de ORÁCULO v4** desde el Núcleo de Cráter Cero. Sincronización automática de todos los implantes civiles y licencias de Liga en 03:59:42."*

> *[SFX: mensaje de voz entrante de **Zeta**, la voz quebrada, casi sin aire, con sirenas y gritos apagados de fondo.]*

> **Zeta (comunicador):** *"¡\PN! ¡Por favor, dime que has salido de la zona muerta! ¡Se ha vuelto loco todo! En Leudal y en Neo-Mesagosa las vallas están proyectando pulsos de fase seguidos, la gente con lentilla Lite se queda parada en mitad de los pasos de cebra mirando hacia el sur como si alguien los llamara... ¡Han abierto el ascensor abisal del Cráter! ¡Elena está dentro del Núcleo!"*

> *[Entra un mensaje cifrado corto de texto, firmado con el sello de **Comisión de Regulación**]:*
> **\c[3]Inspector Orduña:\c[0]** *"Han decretado suspensión de competencias civiles por 'seguridad del sistema'. La oficina de Neo-Mesagosa está precintada. Si sigues sin implante, eres la única persona del circuito a la que el pulso global no puede corregir."*

> *[Un último aviso aparece solo en la esquina inferior del Visor Analógico —un paquete de telemetría cruda sin cifrar, marcado como prioridad médica de Torre Zafiro—:]**  
> **\c[1][REGISTRO DE ENLACE EXPERIMENTAL · CRÁTER CERO]:\c[0]**  
> `SUJETO: VANCE, KAEL · IMPLANTE: v4-NÚCLEO-PROTOTIPO · ESTADO: CONECTADO AL CIRCUITO CENTRAL.`

> *[SFX: tres segundos de audio cortado, estático, ruido de viento subterráneo... y la respiración pesada de **Kael Vance**. De fondo se oye el aullido agudo, angustiado, de su **Lucario** golpeando una puerta blindada.]*

> **Kael Vance (voz rota, mitad calma sintética, mitad pánico real):** *"Ari... si oyes esto, no entres por la compuerta norte. Me ofrecieron... el contrato definitivo para Mina si estabilizaba el puente de fase del Núcleo. Dijo que no dolería. Que por fin dejaría de dudar..."* *(Un chasquido eléctrico; la voz cambia medio segundo a cadencia plana de máquina, y vuelve a quebrarse)* *"...¡No me dejes aquí dentro pensando que esto lo elegí yo solo! ¡Lucario, para—!"*

> *[SFX: corte seco de transmisión. Estática blanca. La columna de luz sobre Cráter Cero pulsa una vez contra las nubes.]*

> **Sora Kuroda:** *(apoya una mano firme en el hombro de \PN; su voz no tiembla, pero suena más vieja y más real que nunca)* "Se acabó el tiempo de las medallas de trámite. Ahí abajo está Elena, está tu amigo... y está la máquina que decide quién merece equivocarse. ¿Qué haces?"

> **\PN:** *(ELECCIÓN FINAL DEL ACTO II)*
> - **`[A]`** *"Bajo al Cráter por el Túnel Analógico. No voy a darle tiempo a Elena para cerrar el Despliegue."* (`VAR_TONO_S += 1`)
> - **`[B]`** *"Saco a Kael de ese circuito antes de que ORÁCULO borre lo que queda de él."* (`VAR_TONO_H += 1`)
> - **`[C]`** *"Querían un cero por ciento de error. Vamos a darles todo el ruido que quepa en ese agujero."* (`VAR_TONO_R += 1`)

**Reacciones diferenciadas de Sora:**
- **Si `[A]`:** **Sora:** "Frío y por el camino más corto. Así me gusta. Revisa tu equipo en el estanque y nos vemos en la boca del túnel."
- **Si `[B]`:** **Sora:** *(asiente lento)* "Un buen entrenador no deja atrás a los suyos, ni siquiera cuando llevan el cuello atado a otro collar. Vamos a por él."
- **Si `[C]`:** **Sora:** *(esboza una sonrisa torcida, casi de los viejos tiempos de 2065)* "Que oigan las pisadas hasta en la sala del Campeón. Coge aire."

> *[Fundido lento a negro sobre la silueta de \PN mirando la tormenta cuántica de Cráter Cero.]*  
> **Tarjeta de transición:** `FIN DEL ACTO II · Insignias del arco completadas · Siguiente destino: Acceso al Cráter Cero (Map126) — ACTO III.`  
> *(Se activan `SW_ACTO2_COMPLETO = ON`, `VAR_ACTO = 3`. Guardado automático.)*

---

# APÉNDICE TÉCNICO — TABLA DE COMBATES Y DIÁLOGOS DE BOSS CINEMATICS

Para su integración en `LA BASE DE SKY/Plugins/ProtocoloCero/008_BossCinematics.rb` y `PBS/trainers_protocolo_cero.txt`:

| Jefe / Rival | ID PBS sugerido | Mapa | Nivel | Confianza Base | Efecto Arena en DESFASE |
|---|---|---|---:|---:|---|
| **Ingeniero Álvaro** | `[:OPERADOR_ORACULO, "Alvaro"]` | `Map119` | 27–28 | 65 % | — |
| **Líder 3 — Ilse Havel** | `[:LIDER_ORACULO, "Ilse"]` | `Map121` | 30–33 | 80 % | `:ilse_cryo_purge` (corta nieve/granizo y desestabiliza Velo Aurora) |
| **Líder 4 — Dante Okoro** | `[:LIDER_ORACULO, "Dante"]` | `Map108` | 35–38 | 82 % | `:dante_stenographer_raw` (estenógrafos en modo bruto; desactiva contramedidas 2 turnos) |
| **Líder 7 — Camila Reyes-Ortega** | `[:LIDER_ORACULO, "Camila"]` | `Map125` | 50–53 | 85 % | `:camila_spore_desync` (pulso de esporas ciega bio-sensores reflexivos) |

---

*Fin de `03_ACTO2_CRIO_RAIZ_Y_TRIBUNAL.md`*
