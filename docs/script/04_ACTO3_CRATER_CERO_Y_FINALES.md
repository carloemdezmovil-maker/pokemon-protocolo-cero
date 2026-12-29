# ACTO III — «DESFASE»: CRÁTER CERO, LOS 5 FINALES Y POSTGAME

> **Documento exclusivo de guion jugable** · *Pokémon: Protocolo Cero* (Paldea 2089 · +16)  
> **Mapas cubiertos:** `Map126` (Acceso al Cráter Cero) · `Map127` (Cráter Cero — Núcleo de ORÁCULO) · `Map128` (Estadio Cero) + escenas de epílogo en `Map100`–`Map102` (Cabo Remache), `Map105`–`Map107` (Neo-Mesagosa) y `Map111`/`Map115`/`Map120`/`Map124`.  
> **Documentos de referencia:** [GDD.md](../design/GDD.md) · [CHARACTERS_AND_FACTIONS.md](../design/CHARACTERS_AND_FACTIONS.md) · [WORLD_LORE.md](../design/WORLD_LORE.md) · [PALDEA_2089_MASTER_ATLAS.md](../world/PALDEA_2089_MASTER_ATLAS.md) · [trainers_protocolo_cero.txt](../../LA%20BASE%20DE%20SKY/PBS/trainers_protocolo_cero.txt)

---

## 0. CONVENCIONES Y TABLA MAESTRA DE INTERRUPTORES / VARIABLES (ACTO III Y FINALES)

### 0.1 Convenciones de formato
- `\PN` = nombre del jugador (por defecto **Ari**).
- Códigos de color Essentials: `\c[1]` cian (ORÁCULO / SYNAPSE), `\c[2]` rojo (alerta / sobrecarga), `\c[3]` verde (Comisión), `\c[5]` magenta (Ruido Blanco / DESFASE), `\c[6]` ámbar (analógico / Subsuelo), `\c[0]` texto normal.
- Acotaciones de dirección: `[BGM:]`, `[SFX:]`, `[FX:]`, `[CÁMARA:]`, `[CLIMA:]`.
- Registros de voz de **Ari**:
  - **`[A]` Pragmático / Seco** (`VAR_TONO_S += 1`)
  - **`[B]` Empático / Humano** (`VAR_TONO_H += 1`)
  - **`[C]` Desafiante / Analógico** (`VAR_TONO_R += 1`)
  - **`[D]` Silencio / Observación** (cuando aplique; no altera reputación, desbloquea lecturas íntimas de los personajes).
- **Diálogos reactivos de combate (`008_BossCinematics.rb`):** cada combate mayor incluye los ganchos `:battle_start`, `:low_confidence` (< 40 %), `:desync_start` (DESFASE), `:last_pokemon`, `:victory` y `:defeat`.

### 0.2 Interruptores nuevos del Acto III y Finales (rango reservado `260–299`)

| ID | Nombre | Significado |
| :---: | :--- | :--- |
| `260` | `SW_INSIGNIA_CENIT` | Insignia 8 (Cénit) obtenida tras derrotar a Idris Kane (`$player.badges[7] = true`). |
| `261` | `SW_CAJA_NEGRA_2083` | Idris Kane ha entregado la `:CAJANEGRA2083` (prueba del fallo predictivo aéreo). |
| `262` | `SW_SUSURRO_REVELADO` | Escena del Búnker completada: «Susurro» = Dr. Aurelio Quint. |
| `263` | `SW_VALEN_DERROTADO` | Auditor Valen superado en el Puente Cuántico de `Map126`. |
| `264` | `SW_D9_KAEL_SALVADO` | **D9.** ON = Ari cortó manualmente el bucle ORÁCULO v4 (Kael aliado, pierde seguro SYNAPSE). OFF = Ari lo derrotó sin intervenir (rival permanente). |
| `265` | `SW_KAEL_COMPLETO` | Escena de `Map126` con Kael resuelta; Ascensor Abisal desbloqueado. |
| `266` | `SW_NODO_AXIOMA_1` | Nodo Axioma I (Seguridad — Combate 000, últimos 14 s) reproducido. |
| `267` | `SW_NODO_AXIOMA_2` | Nodo Axioma II (Eficiencia — Registro Sombra y costes) reproducido. |
| `268` | `SW_NODO_AXIOMA_3` | Nodo Axioma III (Voluntad — enlace cortical de Julian) desactivado. |
| `269` | `SW_ELENA_DERROTADA` | Elena Moreau derrotada en la Sala del Núcleo (`Map127`). |
| `270` | `SW_D10_JUICIO` | **D10-A.** Ari remite a Elena a juicio público ante la Comisión de Orduña. |
| `271` | `SW_D10_TREGUA` | **D10-B.** Ari concede a Elena una tregua/perdón amargo. |
| `272` | `SW_D10_OFERTA` | **D10-C.** Ari acepta escuchar la oferta de liderazgo de Elena (habilita Final 4). |
| `273` | `SW_JULIAN_DERROTADO` | Campeón Algorítmico Julian Aster derrotado en `Map128`. |
| `274` | `SW_D12_DESCONEXION_YA` | **D12-A.** Desconexión clínica inmediata de Julian. |
| `275` | `SW_D12_TUTELA_GRADUAL` | **D12-B.** Desconexión gradual supervisada por la Comisión. |
| `276` | `SW_D12_ELECCION_JULIAN` | **D12-C.** Julian decide por sí mismo cuándo y cómo desconectarse. |
| `277` | `SW_ORACULO_V4_ROTO` | Bloqueo del 99,9 % de Confianza roto en la Confrontación Final. |
| `278` | `SW_FINAL_COMPLETADO` | Campaña principal finalizada; habilita Postgame. |
| `279` | `SW_POST_TORNEO_LIBRE` | Gancho Postgame 1 (Torneos Analógicos Libres) iniciado. |
| `280` | `SW_POST_DESCARTES_ALFA` | Gancho Postgame 2 (Operación Descartes Alfa) iniciado. |
| `281` | `SW_POST_CARTA_SELLADA` | Gancho Postgame 3 (Carta sellada de Sora y Elena) abierto. |

### 0.3 Variables de control del Acto III y Finales

| ID | Nombre | Valores |
| :---: | :--- | :--- |
| `221` | `VAR_D3_NADIA` | `1` = Aceptó datos (Nadia despedida) · `2` = Rechazó (Nadia topo en SYNAPSE) · `3` = Ignoró. |
| `222` | `VAR_D7_DANTE` | `1` = Testimonio filtrado íntegro (Dante pierde pensión) · `2` = Informe redactado (nombre protegido) · `3` = Entregado sellado a Orduña. |
| `223` | `VAR_D8_REGISTRO` | `1` = Volcado público con Ruido Blanco · `2` = Entregado a la Comisión de Orduña · `3` = Custodiado / negociado. |
| `224` | `VAR_D9_KAEL` | `1` = Salvado (aliado) · `2` = Derrotado con respeto frío (`VAR_TONO_H >= VAR_TONO_S`) · `3` = Derrotado con rencor. |
| `225` | `VAR_D10_ELENA` | `1` = Juicio público · `2` = Tregua amarga · `3` = Escuchar oferta. |
| `226` | `VAR_D11_FINAL` | `1` = Apagón · `2` = Reforma (Protocolo Cero) · `3` = Libre Albedrío · `4` = Contrato · `5` = Cicatriz (forzado si `SW_LITE_CONSERVADO` = ON). |
| `227` | `VAR_D12_JULIAN` | `1` = Desconexión inmediata · `2` = Tutela gradual · `3` = Autonomía de Julian. |

---

# BLOQUE A — ACCESO AL CRÁTER CERO (`Map126`)
### *Líder 8: Idris Kane (Insignia Cénit), Revelación de «Susurro» y el Clímax de Kael Vance (`D9`)*

> **Mapa:** `Map126` (`44×36`, `TS 35 PC2089_Crater`, bioma `:crater_quantum`)  
> **Clima/Atmósfera:** Tormenta seca de datos (`:Storm`), viento cortante de alta montaña, cielo nocturno partido por haces láser cian de telemetría que descienden hacia la garganta del Cráter.  
> **Entradas:** Desde el Sur `(20..23, 35)` por la Compuerta Norte de Neo-Mesagosa (`Map105`) o desde el Oeste `(01, 18)` por el Túnel Analógico de Enclave Raíz (`Map124`).

---

## ESCENA 4.1 — PLATAFORMA CÉNIT: EL ÚLTIMO VUELO DE IDRIS KANE
**Ubicación:** `Map126`, Plataforma Elevada Cénit — espolón de basalto y helipuerto metálico al Noreste `(30..39, 10..16)`, colgado sobre la caída vertical del Cráter Cero.  
**BGM:** `Crater_Viento_Cian` (viento real captado en micrófono analógico + sintetizador grave lejano).  
**Condición:** `SW_INSIGNIA_CENIT` = OFF.

### 4.1.1 Aproximación y diálogo previo
`[CÁMARA:]` Al cruzar la pasarela de rejilla metálica hacia la Plataforma Cénit, la cámara se aleja ligeramente. Dos haces láser de telemetría barren el cielo por encima de las nubes, trazando cuadrículas geométricas perfectas sobre la tormenta.  
En el borde de la plataforma, sin barandilla, está **Idris Kane** (52 años). Lleva un viejo mono ignífugo de rescate aéreo raído en los hombros, auriculares analógicos colgados al cuello y ningún implante cian visible en el rostro; solo una cicatriz pálida que le cruza la ceja izquierda. A su lado, un **Altaria** de plumaje ceniciento encoge las alas contra la ventisca.

`[SFX: silbido agudo del viento entre tensores de acero.]`

> **Idris Kane:** *(sin volverse, mirando hacia el abismo)*  
> «Treinta y ocho nudos de rachas cruzadas. Presión cayendo en picado.  
> El modelo meteorológico de SYNAPSE dice que hoy hace buen tiempo para volar.»

`[Idris gira la cabeza despacio. Tiene ojos cansados, hondos, de alguien que lleva seis años contando silencios en vez de horas.]`

> **Idris Kane:**  
> «Tú eres \PN. El chaval de Cabo Remache que lleva siete insignias en el bolsillo sin pasar por caja.  
> Perdona que no te ofrezca café. La cafetera murió en el ochenta y seis y no bajé a comprar otra.»

**ELECCIÓN — Respuesta de \PN:**
- **`[A]` (Seco):** «Necesito la Insignia Cénit para cruzar el perímetro del Cráter. No he subido a hacer turismo.»
- **`[B]` (Humano):** «Lleva aquí arriba desde 2083, ¿verdad? Nadie aguanta seis años solo por un puesto de trabajo.»
- **`[C]` (Analógico):** «Un Líder de Circuito sin visor en la sien. Pensaba que SYNAPSE no dejaba pasar eso.»
- **`[D]` (Silencio):** *(\PN mira hacia abajo, hacia el pozo de luz cian que palpita en el fondo del Cráter, y luego vuelve la vista a las manos quemadas de Idris.)*

**Reacciones diferenciadas:**
- **Si `[A]`:**  
  > **Idris Kane:** *(esboza una sonrisa seca)* «Eficiente. Casi pareces de los suyos cuando tienes prisa. Me gusta: ahorramos saliva.»
- **Si `[B]`:**  
  > **Idris Kane:** *(su mirada se detiene un segundo más de la cuenta)* «No es un puesto de trabajo, \PN. Es un exilio con sueldo. Arriba el aire es frío, pero al menos no te miente sobre lo que cuesta respirar.»
- **Si `[C]`:**  
  > **Idris Kane:** *(se toca la cicatriz sobre la ceja)* «Me lo arranqué yo mismo en la cabina de un helicóptero de rescate en noviembre del ochenta y tres. Elena me dejó quedarme el título porque nadie más quería vigilar este peñasco helado.»
- **Si `[D]`:**  
  > **Idris Kane:** *(asiente despacio)* «Sabes mirar un precipicio sin hacer chistes. Hacía años que no subía nadie así.»

`[Idris camina tres pasos hacia el centro del helipuerto. Las luces de balizamiento ámbar se encienden bajo sus botas, parpadeando contra el azul frío de los haces de SYNAPSE.]`

> **Idris Kane:**  
> «¿Sabes qué pasó sobre el Estrecho en noviembre de 2083?  
> Cuatro compañeros en un helicóptero de evacuación. Dos técnicos, una médica, un copiloto de veintidós años. El temporal cerró la visibilidad a cero.»

> **Idris Kane:**  
> «Mi instinto me gritaba que subiéramos trescientos metros y rodeáramos la cresta. Mi `Dragonite` bufaba contra la escotilla; él también olía la cizalladura.  
> Pero acababan de instalarnos el enlace predictivo ORÁCULO v3. Me pintó una ruta verde en la retina. *“Probabilidad de cruce limpio: 96,4 %.”*»

> **Idris Kane:** *(su voz baja medio tono; no hay rabia, solo el peso muerto de una losa)*  
> «Le hice caso al verde. Porque tenía miedo de equivocarme yo. Porque si decidía la máquina y salía mal, al menos yo no habría sido el idiota que jugó a ser héroe.»

> **Idris Kane:**  
> «El 3,6 % restante nos partió el rotor de cola contra una aguja de basalto.  
> Solo salimos `Dragonite` y yo. Desde entonces no he vuelto a pisar una calle abajo. Desde esta altura, la gente es tan pequeña que ni sus errores ni los míos parecen importar.»

**ELECCIÓN — \PN responde:**
- **`[A]` (Seco):** «Esconderse aquí no los va a devolver. Pero tampoco le da derecho a cerrar la puerta al resto.»
- **`[B]` (Humano):** «Si ORÁCULO falló en un 3,6 %, nadie le advirtió de que un porcentaje no sustituye a un piloto.»
- **`[C]` (Analógico):** «Elena construyó un mundo entero para borrar el 3,6 %. Y usted lo paga en silencio desde una azotea.»

**Reacciones diferenciadas:**
- **Si `[A]`:**  
  > **Idris Kane:** «No cierro la puerta. Compruebo si el que quiere bajar al infierno sabe volar cuando los instrumentos se apagan.»
- **Si `[B]`:**  
  > **Idris Kane:** «Ese es el truco, chico. La máquina nunca te obliga. Solo te ofrece una excusa perfecta para dejar de cargar con el timón.»
- **Si `[C]`:**  
  > **Idris Kane:** «Sí. Y hoy he decidido que ya me he cobrado bastante silencio.»

`[Idris descuelga una Pokéball metálica abollada, con pintura naranja de rescate aéreo descascarillada. Un pitido seco desactiva el transponder de telemetría de la pista, aunque el enlace orbital de SYNAPSE fuerza la lectura sobre la arena.]`

> **Idris Kane:**  
> «Voy a usar el modelo de SYNAPSE una última vez contra ti, \PN. A máxima altitud, con toda la telemetría de tormenta encima.  
> Si bajas al Cráter Cero, no te enfrentarás a un burócrata: te enfrentarás a la convicción de Elena y a la máquina que se cree un dios amable.»

> **Idris Kane:**  
> «Demuéstrame que cuando todos los instrumentos te digan que vas a caer… sigues sujetando los mandos.»

---

### 4.1.2 Combate de Líder 8 — Idris Kane (`Insignia Cénit`)
- **Llamada de sistema:** `SW_BATALLA_ORACULO = ON`, `VAR_CONFIANZA_BASE = 90` (`[LIDER_ORACULO,Idris]`).
- **BGM:** `Boss_Idris_Cenit` (base electrónica precisa en 4/4 con cuerdas graves y viento; al provocar DESFASE entra guitarra acústica seca y batería rota, abriendo el horizonte sonoro).
- **Equipo de Idris Kane (Dragón / Volador — Nv. 55–58):**
  1. **Skarmory** (Nv. 55) · *Robustez* · `Casco Dentado` · *Trampa Rocas, Pájaro Osado, Remolino, Respiro*
  2. **Altaria** (Nv. 56) · *Cura Natural* · `Restos` · *Fuerza Lunar, Llamarada, Respiro, Danza Dragón*
  3. **Noivern NV** (Forma Neo-Vértex, Normal/Dragón, Nv. 57) · *Impredecible* · `Inhibidor Señal` · *Estruendo, Pulso Dragón, Ida y Vuelta, Interferencia*
  4. **Dragonite** (Nv. 57 — superviviente del accidente de 2083) · *Compensación* · `Baya Ziuela` · *Velocidad Extrema, Enfado, Terremoto, Danza Dragón*
  5. **Salamence** (As, Nv. 58) · *Intimidación* · `Vidasfera` · *Cometa Draco, Doble Filo, Terremoto, Respiro*

#### Diálogos en combate (`008_BossCinematics.rb`)
- **`:battle_start` (Turno 1):**
  > **\c[1]ORÁCULO (Enlace Orbital):\c[0]** *«Viento lateral 38 nudos. Confianza inicial fijada al 90 %. Probabilidad de supervivencia del retador: 6,2 %.»*  
  > **Idris Kane:** «Mira esa cifra, \PN. El día que perdí a mi equipo el cielo marcaba mejor tiempo que esto. ¡Skarmory, cierra el corredor aéreo!»
- **Al sacar a `Noivern NV`:**
  > **Idris Kane:** «Este nació en los repetidores rotos de la sierra. Ni los radares de Elena lo fijan bien. A ver cómo lees un eco que cambia de frecuencia en cada batida.»
- **`:low_confidence` (Confianza < 40 %):**
  > **Idris Kane:** *(observando el marcador parpadear en rojo)* «Treinta y ocho… treinta y uno… El horizonte artificial empieza a inclinarse. Bien. Así es como se siente volar sin muletas.»
- **`:desync_start` (Primer DESFASE):**
  > `[FX: destello blanco y estática; los haces láser del fondo se cortan dos segundos y dejan ver las estrellas sobre el Cráter.]`  
  > **\c[5]¡DESFASE!\c[0]** *El modelo de ORÁCULO se ha corrompido.*  
  > **Idris Kane:** *(ríe en voz baja, casi incrédulo)* «Instrumentos muertos. Solo viento, plumas y tus decisiones contra las mías. ¡Ahora sí estamos combatiendo, \PN!»
- **Al sacar a `Dragonite`:**
  > **Idris Kane:** «Él me sacó de los restos en el ochenta y tres. Tiene tres costillas soldadas y no le teme a ninguna tormenta. No te contengas con él; lo consideraría un insulto.»
- **`:last_pokemon` (`Salamence` Nv. 58):**
  > **Idris Kane:** «Último tramo de pista, sin combustible para abortar. ¡Salamence, sube por encima de las nubes y no mires ningún número!»
- **`:defeat` (si \PN pierde):**
  > **Idris Kane:** «El viento de altura no perdona un giro dudoso. Respira, revisa a tu equipo en el campamento y vuelve a subir. La pista no se mueve.»
- **`:victory` (LoseText):**
  > **Idris Kane:** «Has roto el techo de nubes sin mirar una sola pantalla. Por primera vez en seis años… creo que puedo volver a bajar.»

---

### 4.1.3 Post-combate y entrega de la Caja Negra de 2083
`[La lluvia eléctrica amaina un instante. Idris recoge a Salamence y apoya la frente unos segundos contra la Pokéball antes de guardarla. Luego se acerca a \PN.]`

> **Idris Kane:**  
> «Toma. Es tuya por derecho y por necesidad.»

`[SFX: fanfarria sobria de metal y acordeón grave.]`  
**TEXTO DE SISTEMA:** *\PN recibe la **Insignia Cénit** (8/8). ¡Todos los Pokémon obedecerán sin límite de nivel!*  
`SW_INSIGNIA_CENIT = ON` · `$player.badges[7] = true` · `REP_SUBSUELO += 10`.

`[Idris mete la mano en el bolsillo interior de su mono ignífugo y saca un prisma compacto de titanio carbonizado, del tamaño de una petaca, con un precinto militar roto.]`

> **Idris Kane:**  
> «Y quédate esto. No figura en el reglamento de la Liga.»

**TEXTO DE SISTEMA:** *\PN recibe la **Caja Negra de 2083** (`:CAJANEGRA2083`).*  
`SW_CAJA_NEGRA_2083 = ON`.

> **Idris Kane:**  
> «Es el registrador de vuelo de mi helicóptero. SYNAPSE clasificó el siniestro como *“error de pilotaje por estrés térmico”* para no manchar el lanzamiento comercial de ORÁCULO v3.  
> Pero aquí dentro está la traza real: la orden de ruta del modelo, el aviso de mi copiloto y los últimos once segundos de audio.»

> **Idris Kane:**  
> «La guardé seis años como un castigo. Si de verdad vas a mirarle a los ojos a Elena Moreau… llévasela. Que escuche cómo suena su 3,6 % cuando tiene voz humana.»

**ELECCIÓN — \PN responde:**
- **`[A]` (Seco):** «La usaré. Si hace falta ante Orduña o en la cara de Elena, la escucharán.»
- **`[B]` (Humano):** «¿Qué va a hacer usted ahora, Idris?»
- **`[C]` (Analógico):** «Gracias por no tirarla al Cráter.»

**Reacciones diferenciadas:**
- **Si `[A]`:**  
  > **Idris Kane:** «Eso esperaba. Haz que sirva para algo más que para darme pesadillas.»
- **Si `[B]`:**  
  > **Idris Kane:** *(mira hacia las luces diminutas de Neo-Mesagosa y el lejano perfil del mar en Cabo Remache)* «Bajaré a buscar una cafetera nueva. Y hablaré con la familia de mi copiloto. Llevo seis años de retraso.»
- **Si `[C]`:**  
  > **Idris Kane:** «Estuve a punto de tirarla tres veces. Me alegro de haber sido cobarde para eso.»

> **Idris Kane:**  
> «Antes de cruzar la pasarela hacia el Ascensor Abisal, pasa por el **Búnker de Repetidores** del sector oeste.  
> La chica de las gafas magenta —Zeta— bajó corriendo hace diez minutos. Dijo que por fin había triangulado la señal de vuestro fantasma.  
> No parecía contenta.»

---

## ESCENA 4.2 — BÚNKER DE REPETIDORES: EL ROSTRO DE «SUSURRO»
**Ubicación:** `Map126`, Campamento de Operaciones & Búnker de Repetidores `(14..18, 22..25)` — caseta blindada incrustada en la roca basáltica, repleta de racks zumbando, cables amarillos y una radio de onda corta sintonizada en `7.3 MHz`.  
**BGM:** `Tension_Frecuencia73` (zumbido de transformador + pulsos graves de estática).  
**Condición:** `SW_INSIGNIA_CENIT` = ON y `SW_SUSURRO_REVELADO` = OFF.

### 4.2.1 El desenmascaramiento
`[Al entrar en el búnker, la luz roja de emergencia tiñe las paredes. **Sora Kuroda** está apoyada junto a la puerta con los brazos cruzados y el gesto pétreo; a su lado, si Nadia es aliada (D3 = Rechazó datos), **Nadia Voss** teclea en un portátil blindado manteniendo abierta la brecha de interferencia.]`

`[En el centro de la sala, **Zeta** (16 años) sostiene un decodificador casero que chirría con interferencias. Frente a ella, con las manos ligeramente alzadas y la gabardina blanca de SYNAPSE manchada de polvo volcánico, está el **Dr. Aurelio Quint** (ingeniero jefe de Oráculo Labs).]`

`[SFX: pitido agudo de sincronización. La radio reproduce una voz modulada, metálica, inconfundible: la de «Susurro».]`

> **Grabación de radio (`Frecuencia 7.3`):**  
> *«…la clave del registro está en el nodo de refrigeración. No confíen en la ley. Quemen el cálculo antes de que el cálculo les cierre la garganta…»*

`[Zeta pulsa una tecla. El modulador de fase se desactiva. La misma frase vuelve a sonar, idéntica… pero ahora con la voz cansada, culta y ligeramente quebrada del Dr. Aurelio Quint.]`

> **Zeta:** *(la voz le tiembla por primera vez en todo el juego; se quita las gafas holográficas magenta para mirarlo sin filtros)*  
> «No puede ser. Dime que es un *deepfake*, abuelo. Dime que SYNAPSE te ha clonado la laringe.»

> **Dr. Aurelio Quint:** *(baja las manos lentamente y se ajusta las gafas de montura fina)*  
> «No es ningún clon, Zelia.  
> Y nunca me gustaron las máscaras de estática, pero era el único modo de que una cría de dieciséis años con talento para reventar cortafuegos me escuchara sin tirar el transmisor por la ventana.»

> **Zeta:** *(da un paso atrás, golpeando un rack de servidores)*  
> «¿¡Tú!? ¡Tú eres el jefe técnico de Oráculo Labs! ¡Llevo dos años arriesgando el cuello por las coordenadas que nos pasabas! ¡Mis colegas de Ruido Blanco han acabado detenidos por sabotear repetidores que TÚ señalabas!»

> **Sora Kuroda:** *(seca, sin levantar la voz)*  
> «Baja los decibelios, Zeta. Y deja que el doctor termine la frase que lleva años tragándose.  
> Porque no lo hiciste por justicia, ¿verdad, Aurelio? Nunca fuiste un mártir.»

`[Silencio denso. Solo se oye el ventilador de un servidor rascando contra el chasis.]`

> **Dr. Aurelio Quint:** *(mira a \PN, buscando un jurado menos implacable que Sora, y suspira)*  
> «No. No soy ningún héroe.  
> Cuando Elena diseñó ORÁCULO v1 y v2, yo fui el arquitecto de la capa de inferencia. Me pagaban bien y las estadísticas de accidentes bajaban. Dormía como un tronco.»

> **Dr. Aurelio Quint:**  
> «En 2081, el Consejo me ordenó programar el módulo de **inducción neurosináptica** para v4. El *nudging*. Hacer que el entrenador sintiera la jugada óptima como un impulso propio… y borrar las microdudas de la memoria reciente para evitar rechazo cortical.  
> Yo protesté en tres correos internos. Luego me duplicaron el bono de acciones y firmé las especificaciones con mi clave criptográfica.»

> **Zeta:** *(en un susurro helado)*  
> «Tú diseñaste lo que le está comiendo la cabeza a Kael.»

> **Dr. Aurelio Quint:**  
> «Sí. Y cuando vi los primeros escáneres de los voluntarios —y el deterioro de Julian Aster en la cápsula—, entendí que si algún día la Comisión o un tribunal abría los servidores de Oráculo Labs, mi firma estaría en cada línea del código de v4.  
> Elena iría a prisión como visionaria trágica. Yo iría como el carnicero técnico.»

> **Dr. Aurelio Quint:**  
> «Así que creé **«Susurro»**. Filtré el Registro Descarte. Alimenté a Ruido Blanco. Os dirigí a los repetidores de Pico Crio y a los archivos de Leudal…»

> **Zeta:**  
> «…no solo para tumbar a SYNAPSE. Sino para que, en medio del incendio, borráramos los *logs* de auditoría donde aparecía tu nombre.»

> **Dr. Aurelio Quint:** *(no aparta la mirada)*  
> «Al principio, sí. Cincuenta por ciento culpa, cincuenta por ciento pánico de acabar entre rejas.  
> Con el tiempo, viendo a chicos como vosotros jugarse el tipo por un Pokémon descartado… el porcentaje cambió. Pero mentiría si dijera que llegó alguna vez al cien por cien de virtud.»

---

### 4.2.2 Reacciones diferenciadas según decisiones previas (`D3`, `D7`, `D8`)

`[El guion ejecuta los bloques condicionales que reflejan el rastro real de la partida de \PN:]`

- **Bloque condicional `D3` (Nadia Voss):**
  - *Si `VAR_D3_NADIA == 1` (Ari aceptó la copia temprana; Nadia fue despedida y purgada):*  
    > **Dr. Aurelio Quint:** «Cuando Nadia Voss te dio aquel chip en Nodo-7 y la pusieron de patitas en la calle con un embargo judicial… yo pude haber anulado la alerta interna que la delató. No lo hice porque el escándalo me daba cobertura para vaciar dos servidores de v4.»  
    > **Sora Kuroda:** *(aprieta los dientes)* «Eres peor de lo que recordaba, Aurelio.»
  - *Si `VAR_D3_NADIA == 2` (Ari rechazó el chip; Nadia permaneció como topo y está aquí en el búnker):*  
    > **Nadia Voss:** *(levanta la vista del portátil, fría como un bisturí)* «Así que los paquetes anónimos que me entraban por el puerto 44 eran tuyos, Quint. Me alegro de que \PN no me dejara quemarme en Nodo-7: al menos pude leer los metadatos antes de que limpiaras tu firma. Tengo copia de tus claves de 2081, Aurelio. Por si se te ocurre huir.»  
    > **Dr. Aurelio Quint:** *(traga saliva)* «…Justo. Me lo merezco.»

- **Bloque condicional `D7` (Dante Okoro):**
  - *Si `VAR_D7_DANTE == 1` (Ari filtró el testimonio íntegro; Dante perdió su pensión):*  
    > **Zeta:** «¡Dante Okoro se quedó sin pensión y con la vida arruinada porque tú nos dijiste que publicáramos sus actas sin tachar un solo nombre!»  
    > **Dr. Aurelio Quint:** «Sin un nombre de juez real en portada, la prensa no habría mordido el anzuelo. Lo siento por Dante. Pero sin su caída, hoy no habría nadie escuchándonos.»
  - *Si `VAR_D7_DANTE == 2` o `3` (Ari protegió a Dante o entregó el expediente sellado a Orduña):*  
    > **Dr. Aurelio Quint:** «Cuando decidiste proteger a Dante Okoro en lugar de quemarlo en directo… pensé que eras ingenuo, \PN. Ahora sé que simplemente tenías el estómago más limpio que el mío.»

- **Bloque condicional `D8` (Registro Sombra):**
  - *Si `VAR_D8_REGISTRO == 1` (Ari lo volcó todo con Ruido Blanco; pánico bursátil y cortes en clínicas):*  
    > **Zeta:** *(mira el suelo, con la mandíbula tensa)* «Yo te empujé a volcar el Registro Sombra en Leudal. Hubo tres días de cortes en clínicas del Distrito Bajo porque me creí la voz de un mesías sin rostro… y eras un ejecutivo asustado cubriéndose las espaldas.»
  - *Si `VAR_D8_REGISTRO == 2` (Ari lo entregó a la Comisión de Ismael Orduña):*  
    > **Dr. Aurelio Quint:** «Al entregar el Registro Sombra a Orduña en vez de prenderle fuego, dejaste intacta la cadena de custodia. Mi firma está en el folio 14 del sumario. Cuando esto acabe, el inspector vendrá a por mí. Y no pienso correr.»
  - *Si `VAR_D8_REGISTRO == 3` (Ari lo custodió/negoció):*  
    > **Dr. Aurelio Quint:** «Sigues guardando la llave del Registro Sombra como una carta en la manga. Eres más peligroso que yo, \PN, porque tú al menos no finges que te mueve una causa pura.»

---

### 4.2.3 Intervención de \PN y maduración de Zeta

**ELECCIÓN — \PN se dirige a Quint y a Zeta:**
- **`[A]` (Seco):** «Nos has utilizado, Quint. Ahora dinos qué sirve para entrar en el Núcleo y luego ya responderás ante quien toque.»
- **`[B]` (Humano):** «Zeta, no te culpes por haber creído en algo. La mentira era suya, pero el trabajo que hiciste por la gente fue real.»
- **`[C]` (Analógico):** «Da igual por qué filtraste los planos, doctor. El fuego ya ha llegado al Cráter y tú vas a entrar con nosotros a apagarlo.»

**Reacciones diferenciadas:**
- **Si `[A]`:**  
  > **Dr. Aurelio Quint:** «Directo al grano. El Núcleo bajo el Cráter está blindado por tres **Nodos Axioma**: Seguridad, Eficiencia y Voluntad. Sin mi tarjeta de ingeniero jefe no podéis abrir el sello biométrico del elevador al Estadio Cero. Bajaré con vosotros hasta la cámara de llegada y os daré soporte técnico.»
- **Si `[B]`:**  
  > **Zeta:** *(parpadea rápido, secándose la comisura del ojo con la manga de la sudadera oversize con rabia contenida)* «No necesito que me consueles, \PN… Vale, sí, un poco sí. Qué asco crecer de golpe en un búnker que huele a ozono.»
- **Si `[C]`:**  
  > **Dr. Aurelio Quint:** «No tenía pensado esconderme más. Si bajo al Cráter, Elena ordenará mi detención inmediata… o peor. Pero conozco la arquitectura de los tres Nodos Axioma mejor que nadie. Os abriré paso.»

`[Zeta recoge sus gafas holográficas de la mesa. No se las vuelve a poner sobre los ojos: las cuelga del cuello de la sudadera. Su voz ya no suena acelerada ni adolescente.]`

> **Zeta:**  
> «Escúchame bien, Quint.  
> Ruido Blanco se acaba hoy. Al menos el tuyo. Ya no soy la chica a la que le tiras una frecuencia pirata y sale corriendo a morder el cable.»

> **Zeta:** *(mira a \PN con una serenidad nueva)*  
> «Me quedo aquí en los repetidores con Sora —y con Nadia— manteniendo abierto el túnel de interferencia para que el Ascensor Abisal no os aplaste en la bajada.  
> Cuando esto termine, Quint, te vas a sentar delante de una cámara sin modulador y vas a contar cada línea de código que firmaste.»

> **Dr. Aurelio Quint:** *(asiente despacio)*  
> «Trato hecho, Zelia.  
> Ahora, \PN… hay un problema antes del ascensor. En la Pasarela de Descenso no solo está el Auditor Valen.  
> Los sensores biométricos del puente acaban de registrar un enlace cortical v4 al **140 % de sobrecarga**.»

> **Sora Kuroda:** *(se aparta de la puerta; su único ojo brilla con alarma contenida)*  
> «Kael.»

> **Dr. Aurelio Quint:**  
> «Elena no le ha obligado a bajar. Se conectó él mismo a la consola de puente hace veinte minutos para validar su plaza en la cláusula médica de su hermana. Si combate en ese estado… el bucle de retroalimentación le va a quemar el nervio óptico.»

> **Sora Kuroda:**  
> «Ve tú, \PN. A mí no me va a escuchar. Yo soy la vieja que le dijo que se había vendido.  
> Tú eres el único al que todavía recuerda antes del visor.»

`SW_SUSURRO_REVELADO = ON` · `REP_RUIDO -= 5` (si aceptó cinismo) / `REP_COMISION += 5` (si exige cuentas a Quint). Curación gratuita de Sora y acceso al PC del campamento `(16, 23)`.

---

## ESCENA 4.3 — PASARELA DE DESCENSO: VALEN Y EL CLÍMAX DE KAEL VANCE (`D9`)
**Ubicación:** `Map126`, Puente Cuántico Norte `(19..24, 08..16)` hacia el Ascensor Abisal `(20..23, 02..05)`.  
**BGM:** `Puente_Cuantico` (latido subgrave + relámpagos de datos en el abismo).

### 4.3.1 Filtro breve — Auditor Valen `(22, 07)` *(antes o justo tras la primera sección del puente)*
*(Nota de mapa: en `Map126`, si el jugador cruza la garita de control del acceso norte antes del tramo de Kael, o justo después según el diseño de puente, el Auditor Valen intenta detener la incursión.)*

> **Auditor Valen:** *(bloqueando el arco de contención con una tableta cian)*  
> «Alto. Perímetro de Nivel Negro. Tu licencia provisional quedó revocada hace cuatro minutos por orden directa del Consejo.  
> Entrégate y la Comisión podrá alegar colaboración.»

> **\PN:** «La Comisión no está detrás de esa puerta, Valen. Quítate de en medio.»

> **Auditor Valen:** «Tengo un protocolo de contención que cumplir. Veamos cuánto aguanta tu ruido contra una auditoría completa.»

- **Combate:** `TrainerBattle.start(:AUDITOR_CIRCUITO, "Valen")` (`Porygon-Z` Nv.56, `Magnezone` Nv.57, `Kingambit` Nv.58 · Confianza base `90 %`).
- **Post-combate (`SW_VALEN_DERROTADO = ON`):**
  > **Auditor Valen:** *(aparta su tableta humeante y se hace a un lado)* «El sistema de contención ha caído. La Directora Moreau te espera abajo… si es que logras pasar por encima de tu amigo. Yo ya no tengo autorización para frenarlo.»

---

### 4.3.2 El encuentro con Kael Vance `(21, 13)`
`[CÁMARA:]` El puente de cristal oscuro vibra sobre el abismo violeta del Cráter Cero.  
En el centro exacto de la pasarela está **Kael Vance** (18 años). Su chaqueta gris perla de SYNAPSE está abierta por el cuello; un cable óptico fino baja desde el visor de su sien derecha hasta un puerto de retransmisión anclado en la barandilla del puente. El visor brilla con un blanco azulado demasiado intenso — no es el cian limpio de siempre, sino un pulso errático que le hace temblar la mano derecha.  
A su lado, su **Lucario** está en guardia, pero no mira a \PN con rabia: tiene las orejas bajas, las patas clavadas en el vidrio, y mira de reojo a la sien de Kael con un gruñido sordo de angustia.

`[BGM: Kael_Sobrecarga (piano roto que repite la melodía del Barrio Remache, interrumpida por glitches eléctricos).]`

> **Kael Vance:** *(sin mover el cuello, con esa cortesía helada que suena forzada hasta el límite)*  
> «Para ser exactos, llegas siete minutos tarde, \PN.  
> El modelo predijo que te entretendrías en el búnker con Quint. Incluso predijo las tres frases más probables con las que vas a intentar convencerme.»

`[SFX: chispazo leve en el conector de su sien. Kael aprieta el puente de la nariz un segundo; un hilillo muy fino de sangre le asoma por la fosa nasal y se lo limpia con el dorso del guante sin darle importancia.]`

> **Kael Vance:**  
> «Ahorrémonos las tres.  
> Si bajas a ese ascensor y desconectas el Núcleo, los activos de SYNAPSE entran en concurso en veinticuatro horas. ¿Sabes qué es lo primero que congela una aseguradora corporativa cuando cae la matriz?»

> **Kael Vance:**  
> «El quirófano del jueves.  
> A **Mina** le hacen el trasplante de tejido bronquial el jueves a las ocho de la mañana, \PN. Llevamos cuatro años esperando una compatibilidad de grado uno. Si el contrato de Embajador se anula hoy, vuelve al final de la lista pública del Distrito Bajo. No llega al invierno.»

`[Lucario da un paso hacia Kael y apoya suavemente el hocico en su muñeca, como intentando tirarle del cable. Kael aparta la mano con brusquedad y luego se arrepiente al instante.]`

> **Kael Vance:**  
> «Quieto, Lucario. Ya hemos hablado de esto. Un combate más. Solo uno.»

**ELECCIÓN — \PN responde a Kael:**
- **`[A]` (Seco):** «Elena te está usando de escudo humano, Kael. Ese cable en tu sien te va a dejar vegetal antes del jueves.»
- **`[B]` (Humano):** «Mina no querría que te quemaras la cabeza por ella. Y tú lo sabes. Déjame buscar otra salida contigo.»
- **`[C]` (Analógico):** «¿De verdad eres tú quien habla, Kael, o es v4 escribiéndote el discurso para que no me dejes pasar?»

**Reacciones diferenciadas:**
- **Si `[A]`:**  
  > **Kael Vance:** *(risa corta, sin humor)* «¿Y qué importa cómo quede yo el viernes si ella respira el jueves? Tú nunca has tenido que firmar un papel donde ponga cuánto cuesta el aire de tu hermana.»
- **Si `[B]`:**  
  > **Kael Vance:** *(la voz se le quiebra un milímetro; el visor parpadea en rojo y al instante su expresión vuelve a endurecerse — ORÁCULO v4 acaba de corregirle la duda)* «…No. No hay otra salida. Ya he revisado las cuarenta y dos variantes legales. En cuarenta y una, Mina muere en un pasillo de Cabo Remache. En esta, vive.»
- **Si `[C]`:**  
  > **Kael Vance:** *(se toca el visor con los dedos temblorosos)* «¿Y qué más da ya dónde acabo yo y dónde empieza v4? Si la máquina quiere proteger a mi hermana mejor que este mundo podrido… entonces bendita sea la máquina.»

`[Kael gira el dial de la consola del puente. El visor ruge con un pitido agudo. Los ojos de Kael quedan velados por una cuadrícula cian perfecta.]`

> **\c[1]ORÁCULO v4 (Enlace Directo — Kael Vance):\c[0]**  
> *«Sincronización cortical: 142 %. Supresión de duda emocional: ACTIVA. Confianza inicial: 94 %. Objetivo: interceptar al anomalía \PN.»*

> **Kael Vance:**  
> «Te leo desde que tenías doce años, \PN.  
> Y esta vez no voy a fallar por ti.»

---

### 4.3.3 Combate Clímax — Kael Vance (Enlace ORÁCULO v4)
- **Llamada de sistema:** `SW_BATALLA_ORACULO = ON`, `VAR_CONFIANZA_BASE = 94` (`[RIVAL_ORACULO,Kael,3]`).
- **BGM:** `Boss_Kael_Climax` (synthwave desgarrador con piano de Remache luchando contra un metrónomo implacable de ORÁCULO).
- **Equipo de Kael Vance (Nv. 56–59):**
  1. **Porygon-Z** (Nv. 56) · *Adaptable* · `Vidasfera` · *Triataque, Bola Sombra, Rayo Hielo, Maquinación*
  2. **Kilowattrel** (Nv. 57) · *Tenacidad* · `Banda Focus` · *Rayo, Vendaval, Voltiocambio, Interferencia*
  3. **Magnezone** (Nv. 58) · *Cálculo Final* · `Chip de Ruido` · *Cortacircuito, Foco Resplandor, Rayo, Onda Trueno*
  4. **Lucario** (As, Nv. 59) · *Foco Interno* · `Baya Zidra` · *Esfera Aural, A Bocajarro, Velocidad Extrema, Puño Bala*

#### Diálogos en combate (`008_BossCinematics.rb`)
- **`:battle_start` (Turno 1):**
  > **Kael Vance:** «Sin sentimentalismos. Porygon-Z, abre la matriz. Cada segundo que tardas en caer es un riesgo que no puedo pagar.»
- **Cuando cae el segundo Pokémon:**
  > **Kael Vance:** *(se tambalea un instante; el cable óptico chisporrotea)* «Error de compensación… No. Sube el voltaje de sincronización. ¡Magnezone, Cortacircuito!»
- **`:low_confidence` (Confianza < 40 %):**
  > **\c[2]ALERTA BIOMÉTRICA:\c[0]** *«Frecuencia cardíaca del huésped: 168 ppm. Se recomienda desconexión. — ANULADA POR EL USUARIO.»*  
  > **Kael Vance:** «No me digas cuándo parar… ¡Sigo teniendo lectura sobre ti, \PN!»
- **`:desync_start` (DESFASE):**
  > `[FX: el visor de Kael suelta una chispa violenta y se agrieta de arriba abajo.]`  
  > **Kael Vance:** *(llevándose la mano a la sien)* «¡Agh—! Todo se ha puesto blanco… No recuerdo… \PN, ¿cómo se llamaba el perro de la esquina en Remache? ¿Por qué no puedo acordarme de eso y sí de tu tabla de tipos?»
- **`:last_pokemon` (`Lucario` Nv. 59 — momento clave):**
  > `[Lucario sale al campo. En lugar de adoptar postura ofensiva, mira hacia atrás, hacia Kael. Su aura azul vibra con un pulso denso y triste.]`  
  > **Kael Vance:** «Lucario, ataque óptimo: A Bocajarro a máxima potencia. ¡No te detengas aunque te quedes expuesto!»  
  > `[SFX: pulso de aura grave.]`  
  > **TEXTO DE COMBATE:** *¡El Lucario de Kael duda! Está leyendo el dolor en la sien de Kael y contiene su propia fuerza…*  
  > **Kael Vance:** «¡Obedece! ¡Te he dado una orden!»  
  > `[Lucario baja la cabeza, emite un aullido corto y se vuelve hacia \PN con los ojos llenos de súplica: está pidiéndole a \PN que acabe con esto antes de que el visor mate a Kael.]`
- **Al quedar `Lucario` por debajo del 30 % de PS (evento scriptado en combate):**
  > `[SFX: alarma aguda continua. El visor de Kael entra en bucle térmico; arcos eléctricos saltan del cable hacia su cuello.]`  
  > **\c[2]ORÁCULO v4:\c[0]** *«Sobrecarga sináptica inminente. Protocolo de preservación de señal: bloqueando desenganche manual del huésped.»*  
  > **Kael Vance:** *(cayendo sobre una rodilla, incapaz de soltarse el visor)* «No… no puedo quitármelo… Se ha bloqueado el cierre…»  
  > `[Lucario da un salto atrás, se planta entre Kael y la consola del puente y golpea la barandilla con el puño, señalándote el puerto óptico desprotegido.]`
- **`:defeat` (si \PN pierde):**
  > **Kael Vance:** *(respirando con dificultad, desplomándose contra la barandilla)* «Mina… el jueves está a salvo… Perdóname, \PN…» *(Reinicio desde el campamento de `Map126`.)*

---

### 4.3.4 DECISIÓN `D9` — EL BUCLE DE KAEL VANCE
*(Se dispara automáticamente cuando el último Pokémon de Kael cae o el bucle alcanza el umbral crítico en el último turno.)*

`[CÁMARA:]` El combate termina en un estallido de estática. Lucario aguanta en pie apenas dos segundos antes de hincar la rodilla, todavía mirando hacia la consola donde el cable de Kael echa humo azulado.  
Kael está de rodillas en el cristal del puente, con las dos manos aferradas a la sien. El visor chirría como un taladro; ORÁCULO v4 está intentando reiniciar el enlace a la fuerza sobre su corteza visual.

> **Kael Vance:** *(entre dientes, con el orgullo y el pánico peleándose en su garganta)*  
> «No te acerques… Si arrancas el conector en caliente, SYNAPSE registra ruptura unilateral de contrato… Anulan el seguro médico de Mina en el acto…  
> Me has ganado. Pasa por encima de mí y baja al maldito ascensor… Déjame terminar el reinicio.»

`[Lucario se arrastra un paso hacia \PN y le agarra el borde de la chaqueta con la pata, mirando fijamente el conector que humea.]`

**DECISIÓN MAYOR `D9` — ¿Qué hace \PN?**
1. **`[A]` Cortar manualmente el bucle neural y arrancar el visor de Kael** *(Salvar a Kael · anula su contrato SYNAPSE)*
2. **`[B]` Respetar su decisión y no tocar el enlace** *(Derrotarlo limpiamente sin intervenir · dejarle su autonomía)*

---

#### RAMA `D9-A`: CORTAR EL BUCLE NEURAL (`SW_D9_KAEL_SALVADO = ON` · `VAR_D9_KAEL = 1` · `REP_SUBSUELO += 10` · `REP_SYNAPSE -= 15`)
`[FX: \PN corre hacia la consola de la barandilla, agarra el conector de fibra óptica con el puño envuelto en la manga y tira con toda su fuerza.]`  
`[SFX: chasquido eléctrico seco + descarga de condensador. El visor de la sien de Kael se apaga de golpe, dejando una marca roja humeante en su piel.]`

> **Kael Vance:** *(cae de lado, jadeando aire real como si acabara de salir del fondo del mar)*  
> «¡Agh…! ¡¿Qué has hecho?! ¡Idiota, qué has hecho…!»

`[SFX: pitido frío de notificación en el comunicador de Kael.]`

> **Voz automática SYNAPSE:**  
> *«Aviso contractual. Desconexión no autorizada del activo Kael Vance. Cobertura médica familiar #884-MV: SUSPENDIDA cautelarmente.»*

`[Kael se queda helado mirando la pantalla del comunicador. Lucario corre a rodearle los hombros. Pasan tres segundos interminables en los que parece que Kael va a golpear a \PN… pero cuando levanta la mirada, por primera vez en años no hay ningún filtro cian en sus pupilas. Solo un chico de dieciocho años aterrado y despierto.]`

> **Kael Vance:** *(con la voz rota, tocándose la sien vacía)*  
> «Silencio…  
> Dios mío, qué silencio hay aquí dentro.»

> **Kael Vance:** *(mira a \PN con rabia, alivio y terror mezclados)*  
> «Me has quitado la única red que tenía para Mina.  
> ¿Sabes lo que significa eso, \PN? Significa que ahora no te voy a dejar bajar solo. Porque si no arreglas esto ahí abajo antes del jueves… te juro que te arrastro conmigo.»

> **\PN:** «Entonces levántate. Que el ascensor no espera.»

`[Kael se pone en pie apoyándose en Lucario. Se arranca la insignia de Embajador de la solapa y la deja caer al abismo del Cráter.]`

> **Kael Vance:**  
> «Para ser exactos… tenía miedo de que si me quitaban el visor, no quedara nadie debajo.  
> Gracias por no dejarme descubrirlo demasiado tarde. Vamos abajo. Juntos.»

*(Efecto de juego: Kael cura por completo el equipo de \PN con sus Restaurar Todo restantes y se suma como acompañante en `Map127` y `Map128`.)*

---

#### RAMA `D9-B`: NO INTERVENIR Y RESPETAR SU AUTONOMÍA (`SW_D9_KAEL_SALVADO = OFF` · `VAR_D9_KAEL = 2` si `VAR_TONO_H >= VAR_TONO_S` o `3` si `VAR_TONO_S > VAR_TONO_H`)
`[\PN se detiene a dos pasos de la consola. Mira a Lucario, luego mira a Kael. No toca el cable.]`

> **\PN:**  
> «No voy a decidir por ti, Kael. Ya hay demasiada gente aquí haciéndolo.  
> El bucle está cayendo solo ahora que ha terminado el combate. Aguanta.»

`[SFX: pitido descendente. ORÁCULO v4 aborta la sobrecarga de combate y entra en modo seguro. El humo cesa. Kael se quita el cable del puente con manos temblorosas, dejando el visor encendido en su sien en un cian mortecino, pero intacto.]`

> **Voz automática SYNAPSE:**  
> *«Derrota registrada. Penalización de prima aplicable. Cobertura médica familiar #884-MV: MANTENIDA bajo revisión de desempeño.»*

`[Kael se incorpora despacio. Lucario le mira en silencio, sin acercarse del todo, y vuelve solo a su Pokéball con un destello apagado.]`

- **Si `VAR_D9_KAEL == 2` (Respeto frío — tono humano predominante):**
  > **Kael Vance:** *(mirando la pasarela hacia el ascensor)* «Has entendido que no podías romperme el contrato sin tener la cura en la mano. Es… más adulto de lo que esperaba de ti.  
  > No voy a bajar contigo, \PN. Me quedaré arriba esperando a que el jueves llegue. Si cambias el mundo ahí abajo, quizá algún día volvamos a jugar sin apuestas. Hasta entonces… somos rivales. Nada más.»
- **Si `VAR_D9_KAEL == 3` (Rencor helado — tono seco/duro predominante):**
  > **Kael Vance:** *(seca la sangre de su labio, los ojos completamente cerrados tras la luz cian)* «Me has vencido y me has dejado tirado con mi cadena puesta. Muy limpio. Muy analógico.  
  > Baja y juega a ser héroe, \PN. Cuando el sistema se reorganice, volveré a subir. Y la próxima vez no habrá ningún margen de error entre nosotros.»

`[Kael se aparta hacia el extremo sur del puente sin volver la vista atrás.]`

---

### 4.3.5 El holograma de Elena en el Ascensor Abisal `(21, 05)`
`[Al acercarse a la plataforma del Ascensor Abisal, una columna de luz gris perla se proyecta ante la compuerta. Es **Elena Moreau**, de cuerpo entero, serena, sin ningún gesto de enfado.]`

> **Elena Moreau (Holograma):**  
> «Buenas noches, \PN.  
> Has derrotado a ocho Líderes de Circuito y a nuestro mejor proyecto de campo. El Consejo acaba de solicitar el sellado térmico del Cráter. He anulado esa orden.»

> **Elena Moreau (Holograma):**  
> «He desactivado las defensas letales del elevador. Baja.  
> Antes de que intentes destruir treinta años de trabajo, creo que tienes derecho a ver por qué los construí.  
> Y tráele un saludo a Sora. Sé que está escuchando en esa frecuencia pirata.»

`[El holograma se apaga. Las compuertas del Ascensor Abisal se abren con un estruendo hidráulico. Un viento cálido de servidores refrigerados sube desde las profundidades del Cráter Cero.]`

`SW_KAEL_COMPLETO = ON`. Transición de mapa: `Map126 (21..22, 04)` → `Map127 (26..27, 45)`.

---

# BLOQUE B — CRÁTER CERO: NÚCLEO DE ORÁCULO (`Map127`)
### *El Pasillo de Espejos (Ciudad Brasa 2057) y el Careo Sora Kuroda / Elena Moreau (`D10`)*

> **Mapa:** `Map127` (`54×48`, `TS 35 PC2089_Crater`, bioma `:crater_quantum`)  
> **Escenario:** Un abismo de servidores cuánticos suspendido bajo el Estadio Cero. Islas de basalto negro unidas por pasarelas de cristal y luz sólida, rodeando los tres **Nodos Axioma** y el monolito central de ORÁCULO. El aire huele a ozono frío y líquido refrigerante.  
> **BGM:** `Nucleo_Abismo` (coro sintético helado, pulsación de servidor como un corazón mecánico lento).

---

## ESCENA 4.4 — PASILLO DE ESPEJOS Y LOS 3 NODOS AXIOMA: LOS ÚLTIMOS 14 SEGUNDOS DE CIUDAD BRASA (2057)

### 4.4.1 Plataforma de Llegada `(23..30, 42..46)`
`[El Ascensor Abisal frena con un golpe sordo. Las puertas se abren al vasto vacío iluminado por columnas infinitas de datos cian y violetas.]`  
`[El **Dr. Aurelio Quint** `(29, 43)` ya espera junto a una terminal de emergencia conectada al suelo. Un segundo después baja por la escalera de servicio **Sora Kuroda**, con su taza metálica vacía sujeta al cinturón y su `Absol` viejo y lleno de cicatrices pegado a su pierna. Si `SW_D9_KAEL_SALVADO = ON`, **Kael Vance** entra junto a \PN mirando la arquitectura del Núcleo con la boca entreabierta.]`

> **Dr. Aurelio Quint:**  
> «Bienvenidos al subsuelo del Estadio Cero. Todo lo que ocurre en Paldea desde 2064 pasa por esos pilares de fibra óptica antes de llegar a vuestras pantallas.  
> He habilitado la estación de curación aquí mismo. No habrá otra hasta arriba.»

> **Sora Kuroda:** *(mirando hacia el norte, donde se alza la plataforma octogonal del Núcleo)*  
> «Treinta y dos años, y Elena sigue teniendo el mismo gusto por las catedrales frías.  
> Aurelio, ¿cómo se abre el escudo del elevador al Estadio?»

> **Dr. Aurelio Quint:**  
> «Tres **Nodos Axioma** custodian el pasillo central: **Seguridad** al oeste `(09, 26)`, **Eficiencia** al este `(44, 26)` y **Voluntad** en el centro `(26, 20)`.  
> Elena no ha puesto trampas mortales, sino algo peor: ha programado el **Pasillo de Espejos** para que, al purgar cada nodo, tengas que atravesar su justificación.»

- **Si `SW_D9_KAEL_SALVADO = ON` (Kael presente):**
  > **Kael Vance:** *(mirándose las manos limpias de temblor)* «Me quedaré cubriendo a Quint y los accesos de drones en la retaguardia para que no os corten el paso por detrás. Baja tú con Sora, \PN. Esta conversación entre ellas dos… y contigo… lleva demasiado tiempo esperando.»

`[Los Auditores de Élite (11, 27) y (42, 27) custodian los puentes hacia los Nodos I y II (combates opcionales/de paso Nv. 58–60).]`

---

### 4.4.2 Nodo Axioma II (Este — Eficiencia) `(44, 26)` *(breve preludio contextual)*
`[Al activar la consola del Nodo II, una cascada de gráficos cian flota sobre el abismo. Ecos holográficos muestran números cayendo: lesiones reducidas un 87 %, fallecimientos en estadios: 0 desde 2064. Bajo esas cifras, en letra diminuta gris, corre la columna de «Activos Reasignados / Descartes: 41.892».]`

> **\c[1]Eco Holográfico de ORÁCULO (Nodo II):\c[0]**  
> *«Premisa II — Eficiencia compasiva. Un combate de catorce turnos multiplica por 3,8 el daño neurológico acumulativo del Pokémon. Un combate resuelto en cuatro turnos reduce el sufrimiento físico en un 87 %.  
> Conclusión: la incertidumbre es una forma de crueldad.»*

`[SFX: chasquido del Visor Analógico de \PN desactivando el sello.]`  
`SW_NODO_AXIOMA_2 = ON`.

---

### 4.4.3 Nodo Axioma I (Oeste — Seguridad) y EL PASILLO DE ESPEJOS `(09, 26)` → `(21..32, 16..20)`
`[Cuando \PN activa el Nodo Axioma I y avanza hacia el Pasillo de Espejos que une la plataforma central con la Sala del Núcleo, las luces del Cráter se apagan casi por completo.]`  
`[BGM: silencio total durante 2 segundos. Luego entra Ciudad_Brasa_2057 — una grabación real de estadio antiguo: murmullo cálido de una grada llena, olor figurado a palomitas y lluvia, ruido de cámara analógica en cinta magnética.]`

`[FX: A ambos lados de la pasarela se despliegan paneles de espejo translúcido. Sobre ellos se proyecta la reconstrucción forense en 3D del **ARCHIVO: COMBATE 000 — ESTADIO DE CIUDAD BRASA, 14 DE OCTUBRE DE 2057 — ÚLTIMOS 14 SEGUNDOS**.]`

`[Sora se detiene en seco detrás de \PN. Su mano derecha se cierra hasta emblanquecer sobre el borde de su chaqueta.]`

> **Sora Kuroda:** *(en un hilo de voz, por primera vez desarmada)*  
> «…No tienes por qué mirarlo entero, \PN.»

> **\PN:** *(sin apartar la vista de los hologramas)*  
> «Ella quiere que lo mire. Si voy a decirle que se equivoca, tengo que ver qué la rompió.»

`[Un contador en rojo frío aparece en la esquina superior de la pantalla: **T − 00:14.0**.]`

#### Reconstrucción forense — Los últimos 14 segundos de Lía Moreau
- **`T − 00:14.0` · Plano 1 (Cancha de tierra batida, 2057):**  
  `[El holograma muestra a una chica de quince años con el pelo recogido en una coleta revuelta y la misma mirada intensa que Elena: **Lía Moreau**. En su muñeca lleva un prototipo tosco de visor sin cristal. A tres metros, en el banquillo técnico, una **Sora Kuroda** de veintidós años —sin parche, con ambos ojos brillando de entusiasmo— le grita indicaciones por encima del rugido real del estadio.]`
  > **Lía Moreau (Holograma, 2057):** *(sonriendo, sin aliento)* «¡Sora! El marcador de mamá dice que si cambio pierdo el ritmo. ¡Pero el `Charizard` rival acaba de cargar demasiado peso sobre la pata izquierda!»
  > **Sora Kuroda (Holograma, 2057):** *(riendo con orgullo)* «¡El panel de Elena solo lee promedios, Lía! ¡Si ves el hueco, ataca por el flanco! ¡Sorpréndelo!»

- **`T − 00:09.4` · Plano 2 (Cabina de análisis, 2057):**  
  `[Un segundo espejo se ilumina a la derecha. Una **Elena Moreau** de treinta y seis años, inclinada sobre tres monitores de tubo de ORÁCULO v1, ve dispararse una gráfica en rojo. Agarra el micrófono del intercomunicador de pista.]`
  > **Elena Moreau (Holograma, 2057):** *(voz humana, rota por el pánico — nada que ver con su calma helada de 2089)* «¡Sora, aborta esa orden! ¡La densidad térmica en el centro de la arena está al límite! ¡Si desvías la llamarada hacia el muro norte, los difusores no van a aguantar! ¡SORA, CORTA EL TURNO!»
  > **Intercomunicador (estática de 2057):** *«[Saturación de audio por ovación de grada: 114 dB — mensaje no recibido en pista.]»*

- **`T − 00:05.2` · Plano 3 (La jugada «imposible»):**  
  `[El holograma se ralentiza a cámara forense. Lía da un paso adelante, radiante, confiando ciegamente en la lección de su maestra. Su `Absol` joven —aún sin cicatrices— salta para desviar el impacto con un tajo oblicuo imposible, la clase de jugada genial por la que la gente pagaba entradas.]`  
  `[El movimiento funciona… demasiado bien. El desvío parte la onda térmica en dos. El chorro secundario golpea la viga de contención del graderío norte, reventando el panel de alta tensión sobre la línea de entrenadores.]`

- **`T − 00:02.1` · Plano 4 (El impacto):**  
  `[La reconstrucción no muestra sangre ni violencia gráfica: se congela en vectores blancos sobre negro, como un diagrama de accidente aéreo. Once vectores caen en la grada norte. Un único vector —Lía Moreau— corre medio metro hacia su `Absol` para apartarlo de la estructura que se derrumba. Sora se lanza hacia ella y el arco voltaico le cruza el ojo izquierdo, tirándola hacia atrás.]`

- **`T − 00:00.0` · Plano final:**  
  `[Un pitido plano. Las luces del estadio holográfico se apagan. Queda solo un fotograma congelado: Elena arrodillada en la tierra humeante sosteniendo un trozo de lente roto, mientras la telemetría forense imprime en la parte inferior una única línea en cian:]`

> **\c[1]REGISTRO FORENSE — CIUDAD BRASA (2057):\c[0]**  
> *«Causa raíz: decisión improvisada fuera de umbral seguro (+41 % entropía). Probabilidad del fallo catastrófico: 1,8 %.  
> Conclusión de Elena Moreau (archivo personal #001): Nunca más.»*

`[Los espejos se oscurecen. Silencio absoluto en la pasarela. El viejo Absol de Sora baja la cabeza junto al borde del puente y emite un gemido grave.]`

> **Sora Kuroda:** *(con la mano apoyada sobre su parche ocular)*  
> «Todo el mundo me llama la última campeona analógica. La heroína que se plantó contra SYNAPSE en el setenta y uno.  
> Nadie sabe que el año siguiente al accidente ayudé a Elena a programar la primera fórmula de ORÁCULO porque no podía dormir sin oír ese estallido.»

> **Sora Kuroda:**  
> «La única diferencia entre ella y yo, \PN… es que yo entendí que no puedes encadenar el mundo entero para que no vuelva a doler.  
> Elena todavía cree que si cierra suficiente el puño, Lía dejará de caerse.»

**ELECCIÓN — \PN dice a Sora antes de entrar al Nodo III:**
- **`[A]` (Seco):** «Lo que pasó en 2057 fue una tragedia, no una excusa para convertir Paldea en una jaula.»
- **`[B]` (Humano):** «No fue culpa tuya, Sora. Ni de Lía. Fue un accidente que nadie supo parar a tiempo.»
- **`[C]` (Analógico):** «La lente de mi Visor Analógico… tiene algo grabado por dentro, ¿verdad? *“Para Lía”*.»

**Reacciones diferenciadas:**
- **Si `[A]`:**  
  > **Sora Kuroda:** *(asiente despacio)* «Tienes razón. Entender el dolor de alguien no te obliga a entregarle el cuello. No lo olvides dentro de cinco minutos.»
- **Si `[B]`:**  
  > **Sora Kuroda:** *(sonrisa amarga)* «Llevo treinta y dos años oyendo eso y todavía no me lo creo del todo. Pero gracias por decirlo en voz alta.»
- **Si `[C]`:**  
  > **Sora Kuroda:** *(se queda inmóvil un instante; sus ojos brillan de una ternura seca)* «Te fijaste. Sí. Se la estaba calibrando para su decimosexto cumpleaños. Cuando Elena la convirtió en un arma para predecir a los demás, yo le di la vuelta para que nadie volviera a decidir por un chaval.»

`SW_NODO_AXIOMA_1 = ON`.

---

### 4.4.4 Nodo Axioma III (Centro — Voluntad) y la Cápsula de Julian `(26, 20)` → `(27, 07)`
`[Al desactivar el tercer Nodo Axioma, el blindaje que rodea el monolito norte se retrae. Antes de la plataforma de Elena —o en el lateral acristalado previo al Elevador al Coliseo `(27, 07)`—, una cámara vertical de cristal blanquecino queda visible entre columnas de cableado óptico.]`  
`[Dentro, suspendido en un asiento ergonómico de soporte vital, hay un hombre real de cuarenta y cuatro años, delgado, con barba descuidada y decenas de filamentos ópticos conectados a la nuca y las sienes. Es el cuerpo real de **Julian Aster**.]`

`[SFX: golpe muy suave contra el cristal desde dentro. Los ojos reales de Julian se abren medio segundo — no son simétricos ni perfectos como los de su avatar de televisión: son cansados, humanos y terriblemente lúcidos.]`

> **Julian Aster (Voz real, filtrada por el altavoz de la cápsula):**  
> «…\PN. Te he visto subir por todos los monitores del Cráter.  
> Llevo veintiún años sin soñar en desorden. Mi cuerpo duerme aquí abajo mientras el avatar saluda a las cámaras de arriba.»

> **Julian Aster (Cápsula):**  
> «Cuando termines con Elena… sube al Estadio Cero.  
> **Derrótame arriba. Es la única jugada que ORÁCULO no puede evitar.**»

`[Los ojos de Julian vuelven a cerrarse; su pulso en el monitor regresa a un 60,0 exacto, plano como una regla.]`  
`SW_NODO_AXIOMA_3 = ON`.

---

## ESCENA 4.5 — SALA DEL NÚCLEO: EL CAREO SORA / ELENA / ARI Y DECISIÓN `D10`
**Ubicación:** `Map127`, Cámara del Núcleo y Trono de Elena Moreau `(21..32, 09..15)` — plataforma octogonal de obsidiana y vidrio blanco rodeada por el océano vertical de servidores de ORÁCULO.  
**BGM:** `Sala_del_Nucleo` (solo de violonchelo grave + latido digital minimalista).  
**Condición:** `SW_NODO_AXIOMA_1`, `SW_NODO_AXIOMA_2` y `SW_NODO_AXIOMA_3` = ON; `SW_ELENA_DERROTADA` = OFF.

### 4.5.1 El diálogo central del juego
`[**Elena Moreau** (68 años) está de pie frente al pilar central del Núcleo. Traje sastre gris perla impecable, gafas sin cristal, la cicatriz fina en la mano derecha y el colgante con el trozo de lente de 2057 descansando sobre la solapa. No lleva guardaespaldas. No grita. Cuando Sora y \PN suben los tres escalones hacia la plataforma, Elena gira despacio.]`

> **Elena Moreau:**  
> «Hola, Sora.  
> Tienes el pelo igual de mal cortado que en el setenta y uno.»

> **Sora Kuroda:**  
> «Y tú sigues llevando gafas sin cristales para parecer alguien que todavía tiene algo que leer, Elena.  
> Quítate de delante de ese ascensor.»

> **Elena Moreau:** *(mira a \PN con auténtica curiosidad científica, casi maternal, lo que resulta más inquietante que cualquier amenaza)*  
> «Has atravesado el Pasillo de Espejos. Bien.  
> Entonces ya sabes que no soy una caricatura codiciosa del Consejo. El Consejo me importa exactamente lo mismo que a ti: un mal necesario que paga la factura eléctrica de estos servidores.»

> **Sora Kuroda:**  
> «No te pongas digna conmigo, Elena. He visto los contratos de v4. He visto lo que le estás haciendo en la cabeza a un chaval de dieciocho años del barrio donde creció \PN. He visto las jaulas heladas de Ilse y los balances de Descartes de Viktor.»

> **Elena Moreau:** *(por primera vez su calma se agrieta un milímetro; da un paso hacia Sora)*  
> «¡Y yo he visto once ambulancias entrando en Ciudad Brasa mientras tú sangrabas en el suelo pidiendo perdón!  
> Entendamos una cosa, Sora, de una vez por todas: tú elegiste la culpa cómoda. Te escondiste en un callejón de Cabo Remache a soldar gafas viejas y a llamarme monstruo desde la barrera.»

> **Elena Moreau:**  
> «Yo me quedé. Yo firmé con banqueros, con aseguradoras y con gente a la que desprecio para comprar una única cifra: **cero**.  
> Cero niños muertos en una arena desde 2064. Cero padres recogiendo una lente rota de la tierra batida.  
> Dime mirándome a la cara cuántas vidas humanas estás dispuesta a sacrificar para que el público vuelva a aplaudir una “jugada genial”.»

`[Silencio brutal. Sora no responde de inmediato. Baja la cabeza medio segundo; la pregunta la ha atravesado de lado a lado.]`

> **Sora Kuroda:** *(su voz suena vieja, honesta y terrible)*  
> «No lo sé, Elena.  
> Esa es la maldita verdad: no lo sé. Cada vez que veo a \PN arriesgarse en una pista, todavía me da pánico que el cielo se nos caiga encima otra vez.»

> **Sora Kuroda:** *(levanta la cabeza y clava su único ojo en Elena)*  
> «Pero sé lo que estás matando para mantener ese cero.  
> Si le quitas a la gente la posibilidad de equivocarse, también le quitas la posibilidad de elegir querer a nadie. Lía no murió porque la libertad sea un error, Elena. Murió porque un estadio viejo no tenía protecciones y dos adultas se equivocaron.  
> Tú has convertido tu duelo en una prisión para toda Paldea… y encima pretendes que te den las gracias.»

`[Elena guarda silencio dos segundos. Sus dedos rozan el colgante metálico en su pecho. Luego se vuelve hacia \PN.]`

> **Elena Moreau:**  
> «Sora y yo llevamos treinta y dos años repitiendo este diálogo en habitaciones distintas. Nunca vamos a convencernos.  
> Pero tú no estuviste en 2057, \PN. Tú has crecido en el mundo que yo construí.  
> Dime tú qué ves.»

**ELECCIÓN — Respuesta de \PN a Elena Moreau:**
- **`[A]` (Seco):** «Veo un negocio vestido de duelo. Si solo quisieras evitar accidentes, habrías puesto barreras en los estadios, no implantes que borran recuerdos.»
- **`[B]` (Humano):** «Si Lía viera en qué ha convertido esto en su nombre —Kael sin dormir, los Descartes, los estadios mudos— no le daría las gracias.»
- **`[C]` (Analógico):** «He subido desde el Subsuelo con Pokémon que su máquina declaró basura. Y aquí estoy, delante de su trono. Explíqueme ese porcentaje.»
- **`[D]` (Si `SW_CAJA_NEGRA_2083 = ON` — Mostrar la Caja Negra de Idris Kane):** *(\PN saca la Caja Negra carbonizada de 2083 y la deja caer suavemente sobre el pedestal de cristal entre ambos.)* «Idris Kane me pidió que le trajera su 3,6 %. Cuatro personas muertas porque confiaron en su ruta verde.»

**Reacciones diferenciadas:**
- **Si `[A]`:**  
  > **Elena Moreau:** *(inclina ligeramente la cabeza)* «Las barreras físicas no detienen la imprudencia humana. La arquitectura predictiva sí. Que el Consejo monetice el margen… es el impuesto que pago por mantener la red encendida.»
- **Si `[B]`:**  
  > **Elena Moreau:** *(el rostro de Elena palidece un tono; durante un latido parece una mujer de casi setenta años agotada hasta el hueso)* «…No pronuncies el nombre de mi hija para ganar una discusión, \PN. Tú no sabes qué habría querido ella. Nadie lo sabrá nunca, porque no llegó a cumplir dieciséis.»
- **Si `[C]`:**  
  > **Elena Moreau:** «Eres una anomalía estadística de seis sigmas, \PN. Lo sé desde Nodo-7. Y una anomalía no invalida una ley física… a menos que sobreviva a la prueba de estrés definitiva.»
- **Si `[D]` (`CAJANEGRA2083`):**  
  > **Elena Moreau:** *(mira el prisma carbonizado sin tocarlo; su mandíbula se tensa)* «…Vuelo de rescate 09. Noviembre del ochenta y tres. Conozco los cuatro nombres de memoria, \PN. Y también conozco los trescientos catorce rescates exitosos que ORÁCULO v3 salvó ese mismo año.  
  > Nadie guarda cajas negras por los que volvieron a casa.»

`[Elena se quita las gafas sin cristal, las pliega con pulcritud y las deposita sobre la consola del Núcleo. Seis Pokéballs de titanio blanco emergen en abanico desde un pedestal oculto.]`

> **Elena Moreau:**  
> «ORÁCULO está ahora mismo enlazado directamente a mi terminal al **99,5 % de Confianza**.  
> No voy a enviarte a seguridad. No voy a apagarte las luces. Voy a demostrarte sobre esta pista por qué el azar es un lujo que esta generación no puede permitirse.»

> **Elena Moreau:**  
> «Sora, aparta. Quiero ver qué ha aprendido tu último alumno.»

---

### 4.5.2 Combate Jefe — Elena Moreau (`DIRECTOR_SYNAPSE,Elena`)
- **Llamada de sistema:** `SW_BATALLA_ORACULO = ON`, `VAR_CONFIANZA_BASE = 99` *(display HUD: **99,5 %** en `008_BossCinematics.rb`)* · `TrainerBattle.start(:DIRECTOR_SYNAPSE, "Elena")`.
- **BGM:** `Boss_Elena_Nucleo` (fuga clásica de piano y violonchelo encerrada en una rejilla electrónica milimétrica; con cada DESFASE la electrónica se resquebraja y emerge un pulso analógico desgarrador).
- **Equipo de Elena Moreau (Precisión quirúrgica — Nv. 62–65 · 31 IVs / 510 EVs; escalado Acto III sobre `trainers_protocolo_cero.txt`):**
  1. **Grimmsnarl** (Nv. 62) · *Bromista* · `Refleluz` · *Reflejo, Pantalla de Luz, Onda Trueno, Choque Anímico*
  2. **Magnezone** (Nv. 63) · *Cálculo Final* · `Chip de Ruido` · *Cortacircuito, Rayo, Foco Resplandor, Voltiocambio*
  3. **Porygon-Z** (Nv. 63) · *Adaptable* · `Vidasfera` · *Triataque, Bola Sombra, Rayo Hielo, Maquinación*
  4. **Excadrill** (Nv. 64) · *Rompemoldes* · `Globo Helio` · *Terremoto, Cabeza de Hierro, Avalancha, Giro Rápido*
  5. **Metagross** (Nv. 64) · *Cuerpo Puro* · `Chaleco Asalto` · *Puño Meteoro, Cabezazo Zen, Puño Bala, Terremoto*
  6. **Ferropaladín (`Iron Valiant`)** (As sintético, Nv. 65) · *Carga Cuark* · `Banda Focus` · *Fuerza Lunar, A Bocajarro, Rayo, Danza Espada*

#### Diálogos en combate (`008_BossCinematics.rb`)
- **`:battle_start` (Turno 1):**
  > **\c[1]ORÁCULO (Núcleo Directo):\c[0]** *«Confianza inicial: 99,5 %. 14.208 escenarios proyectados. Probabilidad de derrota de la Directora Moreau: 0,5 %.»*  
  > **Elena Moreau:** «Entendamos el tablero desde el turno uno, \PN. Grimmsnarl, establece los muros de contención. Sin fisuras.»
- **Cuando Elena ejecuta una Contramedida exitosa:**
  > **Elena Moreau:** «Repetiste el patrón del turno anterior. La comodidad siempre delata al entrenador analógico.»
- **Al sacar a `Metagross`:**
  > **Elena Moreau:** «Cuatro cerebros en paralelo, cero pánico, cero duda. Esto es lo que debimos haber llevado a Ciudad Brasa hace treinta años.»
- **`:low_confidence` (Confianza < 40 %):**
  > **Elena Moreau:** *(arquea una ceja por primera vez; el monitor detrás de ella parpadea en ámbar)* «¿Treinta y cuatro por ciento…? Estás sacrificando daño esperado a propósito para desviar mi matriz de cambios.  
  > Eso es… exactamente lo que habría hecho Sora en 2069.»
- **`:desync_start` (Primer DESFASE):**
  > `[FX: latigazo magenta cruza los servidores del Núcleo; el HUD de 99,5 % se desploma a 0,0 % entre estática blanca.]`  
  > **\c[5]¡DESFASE!\c[0]** *¡La matriz directa de Elena Moreau ha perdido la lectura!*  
  > **Elena Moreau:** *(su respiración cambia por primera vez; sus dedos se crispan ligeramente)* «…Silencio en el retorno de datos. Hace veinte años que no tomaba una decisión sin ver la curva de riesgo delante.  
  > Qué sensación tan espantosa… y tan viva.»
- **`:last_pokemon` (`Iron Valiant` Nv. 65):**
  > **Elena Moreau:** «Ferropaladín. Ni carne ni máquina; el futuro exacto que el miedo nos obligó a diseñar. Si vas a tirar abajo mi mundo, \PN, hazlo pasando por encima de su obra maestra.»
- **`:defeat` (si \PN pierde):**
  > **Elena Moreau:** «El 99,5 % no es soberbia, \PN. Es geometría. Vuelve al punto de llegada, cura a tus Pokémon y piensa en lo que cuesta improvisar sin red.»
- **`:victory` (LoseText):**
  > **Elena Moreau:** «Fascinante… Has demostrado que la entropía humana no es un error de cálculo, sino la variable que ORÁCULO jamás pudo modelar.»

---

### 4.5.3 Post-combate y DECISIÓN `D10` — EL DESTINO DE ELENA MOREAU
`[Ferropaladín cae sobre una rodilla y se repliega en un destello blanco. Elena no se desploma ni grita: simplemente guarda la última Pokéball, se apoya un segundo con una mano en la consola del Núcleo y exhala un aire que parece llevar reteniendo desde 2057.]`

`[Sora camina despacio hasta quedar a dos metros de ella. Ninguna de las dos se atreve a cruzar ese último espacio.]`

> **Elena Moreau:**  
> «Ya está. El sello del Elevador al Estadio Cero está abierto.  
> Arriba te espera Julian Aster. Y después de Julian… el acceso raíz al Núcleo de ORÁCULO v4.»

> **Elena Moreau:** *(mira a Sora)*  
> «No te voy a pedir perdón por haber querido salvar al mundo de lo que nos pasó, Sora.  
> Pero… sí siento haberte dejado sola con esa lente rota todos estos años.»

> **Sora Kuroda:** *(sus ojos se humedecen apenas, sin dejar caer una lágrima)*  
> «Yo también, Elena. Y eso no borra ni un solo papel de los que firmaste.»

`[SFX: pitido en el comunicador de \PN. Aparece en pantalla el rostro cansado y firme del **Inspector Ismael Orduña**.]`

> **Inspector Ismael Orduña (Comunicador):**  
> «\PN, me reciben por la brecha de Zeta. Tengo dos equipos de la Comisión de Regulación retenidos en la Compuerta Norte de Neo-Mesagosa esperando confirmación jurídica.  
> Si tienes a Elena Moreau delante y pruebas suficientes, puedo emitir ahora mismo una orden de comparecencia pública y congelar su inmunidad ejecutiva.»

> **Elena Moreau:** *(sin inmutarse, mirando directamente a \PN)*  
> «Antes de que le respondas al inspector… escúchame treinta segundos.  
> Si me esposas ahora, el Consejo de SYNAPSE me usará de chivo expiatorio, cerrará filas y pondrá a un banquero al mando en cuarenta y ocho horas. Alguien sin duelo, sin freno y sin ningún interés en proteger a nadie.»

> **Elena Moreau:**  
> «Tienes tres caminos conmigo, \PN.  
> Entrégame a Orduña para que haya un juicio público ejemplar.  
> Déjame marchar de esta silla en paz —una tregua amarga entre supervivientes— y decide tú arriba qué hacer con la máquina.  
> O… escúchame una última vez. Si de verdad has conseguido derrotar al 99,5 %, entonces eres la única persona en Paldea capaz de sentarse en mi despacho y reconstruir un **ORÁCULO ético** desde arriba, con mi respaldo y el presupuesto de la corporación.»

> **Sora Kuroda:** *(en voz baja, sin mirar a Elena)*  
> «No te voy a decir qué elegir, \PN. Ya eres mayor para pagar tus propias facturas.»

---

**DECISIÓN MAYOR `D10` — ¿Qué decide \PN sobre Elena Moreau?**
1. **`[A]` Entregarla a juicio público ante la Comisión de Ismael Orduña** *(Justicia institucional)*
2. **`[B]` Concederle una tregua / perdón amargo y dejarla fuera del Consejo** *(Misericordia lúcida)*
3. **`[C]` Escuchar su oferta de liderazgo para reformar SYNAPSE desde la cúspide** *(Abre la puerta al Final 4: Contrato)*

---

#### RAMA `D10-A`: JUICIO PÚBLICO ANTE ORDUÑA (`SW_D10_JUICIO = ON` · `VAR_D10_ELENA = 1` · `REP_COMISION += 20` · `REP_SYNAPSE -= 20`)
> **\PN:**  
> «Inspector Orduña, emita la orden.  
> Elena Moreau tiene que sentarse delante de Paldea y responder por v4, por los Descartes y por el vuelo de 2083. Sin teatros y sin despachos cerrados.»

> **Inspector Ismael Orduña (Comunicador):**  
> «Recibido, \PN. Orden de comparecencia pública registrada. Si logra bajar el escudo arriba, nadie en el Consejo podrá volver a archivar este expediente.»

> **Elena Moreau:** *(no se resiste; deja su credencial de Directora sobre la consola)*  
> «Un juicio público. Con prensa, con actas y con el nombre de Lía en los titulares otra vez.  
> Bien. Quizá sea la única manera de que alguien escuche por fin qué pasó realmente en Ciudad Brasa.  
> No voy a huir, \PN. Subiré contigo al palco de Estadio Cero para ver cómo terminas esto… y luego bajaré a entregarme a Orduña.»

> **Sora Kuroda:** *(asiente en silencio, pesada pero firme)*  
> «Era lo justo. Aunque duela.»

---

#### RAMA `D10-B`: TREGUA / PERDÓN AMARGO (`SW_D10_TREGUA = ON` · `VAR_D10_ELENA = 2` · `REP_SUBSUELO += 10` · `REP_COMISION -= 5`)
> **\PN:**  
> «Orduña, espere. No vamos a resolver treinta años de miedo con un espectáculo judicial que el Consejo tardará dos semanas en comprar.  
> Elena… se acabó tu reinado. Deja la credencial, renuncia hoy mismo y quédate a mirar cómo el mundo vuelve a equivocarse sin ti. Es toda la tregua que puedo darte.»

> **Inspector Ismael Orduña (Comunicador):**  
> «…No estoy de acuerdo, \PN. Pero eres tú quien está ahí abajo jugándose la piel. Constará en mi informe.»

> **Elena Moreau:** *(cierra los ojos un instante; cuando los abre, el brillo clínico ha desaparecido por completo)*  
> «Un perdón amargo. Casi suena más duro que una celda.  
> Acepto tu tregua, \PN. Dimito de la dirección operativa en este instante.  
> *(Mira a Sora)* ¿Me dejas acompañaros al estadio, Sora? Solo como espectadora. Sin estadísticas.»

> **Sora Kuroda:** *(mira hacia el elevador)*  
> «No te acerques a menos de dos metros de mí. Pero sube.»

---

#### RAMA `D10-C`: ESCUCHAR SU OFERTA DE LIDERAZGO (`SW_D10_OFERTA = ON` · `VAR_D10_ELENA = 3` · `REP_SYNAPSE += 20` · `REP_SUBSUELO -= 15` · `REP_RUIDO -= 15`)
> **\PN:**  
> «Orduña, cancele la orden por ahora.  
> Elena… si el Consejo va a poner a alguien peor mañana, quiero oír las condiciones exactas de esa silla. Todo el acceso, sin filtros, y la cirugía de Mina Vance firmada hoy mismo.»

`[Sora se queda completamente inmóvil. Gira lentamente la cabeza hacia \PN. No grita; su decepción es tan fría que pesa más que una bofetada.]`

> **Sora Kuroda:**  
> «…Vaya.  
> Así que al final era cuestión de precio. O de creerse más listo que el sillón.»

> **Elena Moreau:** *(por primera vez sonríe con una melancolía casi tierna — como quien reconoce a un sucesor)*  
> «La orden médica de Mina Vance acaba de ser aprobada con prioridad cero.  
> No tienes que decidir todavía, \PN. Sube, vence a Julian y mira el Núcleo con tus propios ojos. Si decides tomar el timón arriba… la silla será tuya.»

> **Sora Kuroda:** *(da un paso atrás hacia la sombra de la pasarela)*  
> «Sube tú, \PN. Yo ya conozco el final de esa película.»

---

`SW_ELENA_DERROTADA = ON`. El **Elevador al Coliseo** `(26..27, 04)` se ilumina con un haz blanco vertical.  
Transición de mapa: `Map127 (26..27, 04)` → `Map128 (13..14, 24)`.

---

# BLOQUE C — ESTADIO CERO (`Map128`) Y EL NÚCLEO v4
### *Campeón Algorítmico Julian Aster (`D12`) y Confrontación Final con ORÁCULO v4 (`D11`)*

> **Mapa:** `Map128` (`28×26`, `TS 36 PC2089_Interiors`, bioma `:interior_cyber`)  
> **Escenario:** Coliseo supremo de cristal blanco quirúrgico, acero negro y trazas ópticas cian/doradas suspendido sobre el Cráter Cero.  
> En la grada inferior, **40.000 asientos** ocupados por espectadores reales en silencio sepulcral, con la mirada clavada en las pantallas de cuota holográfica que flotan ante sus narices; en el anillo panorámico superior, otros 40.000 asientos parpadean con audiencias sintéticas perfectas.  
> **BGM inicial:** `EstadioCero_Silencio` (aire acondicionado industrial, zumbido de pantallas LED y el chasquido sincronizado de miles de lentillas ORÁCULO Lite).

---

## ESCENA 4.6 — ESTADIO CERO: EL CAMPEÓN ALGORÍTMICO JULIAN ASTER (`D12`)
**Ubicación:** `Map128`, Cancha Central de Campeonato `(08..20, 06..16)`.  
**Condición:** `SW_ELENA_DERROTADA = ON`, `SW_JULIAN_DERROTADO = OFF`.

### 4.6.1 Salida a cancha y diálogo previo
`[CÁMARA:]` El Elevador de Acceso Sur `(13..14, 25)` emerge directamente al ras de la pista blanca. Focos cenitales de diez mil lúmenes se abren sobre \PN. Nadie vitorea. Nadie abuchea. Cuarenta mil personas en la grada baja giran la cabeza al unísono un ángulo exacto para ver la actualización de probabilidad sobre sus cabezas:

> **\c[1]MARCADOR PANORÁMICO — ESTADIO CERO:\c[0]**  
> *«FINAL FUERA DE CUADRO OFICIAL · Retador analógico: \PN · Campeón: JULIAN ASTER.*  
> *Probabilidad de retención del título: **98,0 %**. Duración estimada: **4,3 turnos**.*  
> *Cuota de victoria del retador: 64 a 1.»*

`[En el palco norte de cristal `(10, 05)` aparece **Elena Moreau** mirando en silencio; en el extremo opuesto `(18, 05)`, si `SW_D9_KAEL_SALVADO = ON`, **Kael Vance** apoya ambas manos sobre la barandilla, sin visor, mirando a \PN con una tensión eléctrica. El Árbitro Oficial `(07, 11)` apenas mueve un dedo para autorizar la pista.]`

`[En el centro norte de la cancha `(14, 08)` espera **Julian Aster** (44 años). Su avatar físico —abrigo largo blanco y cian con trazas doradas, postura geométricamente simétrica— no parpadea al ritmo humano. Solo cuando \PN pisa la línea blanca de entrenador, la voz de Julian suena a través del avatar… con una fisura muy sutil, humana, llegada desde la cápsula de `Map127`.]`

> **Julian Aster:**  
> «Buenas noches, \PN.  
> Escucha esto.»

`[Silencio. Cuarenta mil personas inmóviles mirando cifras flotantes.]`

> **Julian Aster:**  
> «Cuarenta mil personas sentadas en el estadio más grande de Paldea, y podrías oír caer una moneda de un crédito desde el último anillo.  
> Cuando gané mi primer título en 2068, todavía gritaban. En 2082, cuando me enlazaron de forma permanente a la matriz v4 para estabilizar el Circuito, la gente dejó de mirar a los Pokémon y empezó a mirar las cuotas.»

> **Julian Aster:**  
> «Llevo **siete años** sin que un solo rival me obligue a cambiar de Pokémon fuera del guion previsto. Siete años de partidas resueltas en cuatro turnos. Veintiún años con el cinturón puesto.  
> Y lo peor no es el silencio, \PN. Lo peor es que ayer intenté recordar cómo se improvisaba un cambio a ciegas… y me di cuenta de que ya no sé si alguna vez supe hacerlo, o si solo recuerdo la estadística de haberlo hecho.»

**ELECCIÓN — \PN responde a Julian Aster:**
- **`[A]` (Seco):** «Te vi en la cápsula ahí abajo, Julian. No tienes que darme un discurso: saca a tu primer Pokémon y vamos a romper esa racha.»
- **`[B]` (Humano):** «Si todavía recuerdas que el estadio gritaba, entonces aún quedas tú dentro de ese enlace. Aguanta conmigo hasta el final.»
- **`[C]` (Analógico):** «Siete años sin fallar porque nadie jugó contigo sin pedir permiso a una pantalla. Hoy se acaba tu promedio.»

**Reacciones diferenciadas:**
- **Si `[A]`:**  
  > **Julian Aster:** *(una inclinación de cabeza casi imperceptible)* «Gracias por no mirarme con lástima. Eso habría empeorado la señal.»
- **Si `[B]`:**  
  > **Julian Aster:** *(la simetría de su sonrisa perfecta se tuerce medio milímetro en un gesto genuino)* «Ojalá tengas razón, chaval. Ojalá todavía quede alguien aquí cuando se apaguen los números.»
- **Si `[C]`:**  
  > **Julian Aster:** *(abre los brazos con serenidad)* «Pues hazlo. Porque mientras la Fase Axioma siga activa, mi mano obedece a la curva óptima aunque mi garganta quiera gritar lo contrario.»

`[El Árbitro Oficial levanta el brazo. Las líneas doradas del suelo del Estadio Cero se iluminan formando una cuadrícula matemática exacta.]`

> **\c[1]ORÁCULO (Estadio Cero — Modo Campeonato):\c[0]**  
> *«Activando **Fase Axioma**. Confianza base: 98,0 %. Se requieren 3 ciclos de DESFASE para fracturar la estabilización cortical del Campeón.»*

> **Julian Aster:**  
> «No tengas piedad de mi avatar, \PN.  
> Enséñame cómo se pierde.»

---

### 4.6.2 Combate Final del Circuito — Campeón Algorítmico Julian Aster
- **Llamada de sistema:** `SW_BATALLA_ORACULO = ON`, `VAR_CONFIANZA_BASE = 98` · `TrainerBattle.start(:CAMPEON_ORACULO, "Julian")`.
- **Mecánica narrativa y musical progresiva:**
  - **Tramo 1 (0 DESFASES — *Fase Axioma*):** BGM `Boss_Julian_Axioma_P1` — pulso 4/4 absolutamente cuantizado, metrónomo de cristal y arpegios fríos. Público en silencio absoluto.
  - **Tramo 2 (1er DESFASE):** BGM `Boss_Julian_Axioma_P2` — entra un bajo analógico distorsionado rompiendo la rejilla; el marcador de cuotas parpadea en rojo y los primeros espectadores de la grada baja levantan la vista de sus pantallas.
  - **Tramo 3 (2º DESFASE):** BGM `Boss_Julian_Axioma_P3` — Zeta secuestra las pantallas del anillo superior desde los repetidores de `Map126`: el público sintético desaparece y se ven conexiones reales desde Cabo Remache (Tía Rosario y Don Rufino), Fundición Cinder (Mateo), Leudal Neón (Yui), Pico Crio (Ilse) y Enclave Raíz.
  - **Tramo 4 (3er DESFASE — *Fase Humana*):** BGM `Boss_Julian_Humana` — la electrónica rígida estalla; entran batería viva, guitarra eléctrica con overdrive y cuerdas épicas. La Confianza cae definitivamente a `0 %` y **Julian juega por pura intuición humana** (sin Contramedidas algorítmicas, pero con sinergia ofensiva feroz y creativa).
- **Equipo de Julian Aster (Mixto de Campeonato — Nv. 60–64):**
  1. **Corviknight** (Nv. 60) · *Coraza Reflejo* · `Casco Dentado` · *Pájaro Osado, Plancha Corporal, Defensa Férrea, Respiro*
  2. **Rotom-Lavado (`Rotom-Wash`)** (Nv. 61) · *Levitación* · `Restos` · *Hidrobomba, Voltiocambio, Fuego Fatuo, Interferencia*
  3. **Gardevoir** (Nv. 62) · *Rastro* · `Baya Zidra` · *Fuerza Lunar, Psicocarga, Onda Certera, Paz Mental*
  4. **Volcarona** (Nv. 62) · *Cuerpo Llama* · `Botas Gruesas` · *Danza Aleteo, Danza Llama, Zumbido, Gigadrenado*
  5. **Garchomp** (Nv. 63) · *Piel Tosca* · `Vidasfera` · *Terremoto, Garra Dragón, Cabeza de Hierro, Danza Espada*
  6. **Aegislash** (As del Campeón, Nv. 64) · *Cambio Táctico* · `Seguro Debilidad` · *Escudo Real, Bola Sombra, Sombra Vil, Espada Santa*

#### Diálogos en combate (`008_BossCinematics.rb`)
- **`:battle_start` (Turno 1):**
  > **Árbitro Oficial:** «Combate titular en curso. Sin pausas corporativas. ¡Adelante!»  
  > **Julian Aster:** *(voz plana, sincronizada)* «Apertura estándar C-14. Corviknight bloquea presión física. Probabilidad de ventaja en turno dos: 96,1 %.»
- **1er DESFASE (Ruptura 1/3):**
  > `[FX: destello magenta sobre la cuadrícula blanca; una de las cuatro torres de cuotas de la grada se funde a negro.]`  
  > **\c[5]¡DESFASE (1/3)!\c[0]** *¡La cuadrícula de Fase Axioma ha sufrido una fractura!*  
  > **Espectador A (Grada baja):** «¿Has visto eso? La pantalla se ha quedado en *ERR*… ¡Nunca había fallado la cuota en una final!»  
  > **Julian Aster:** *(su avatar parpadea y inclina la cabeza con auténtico asombro)* «…Un giro que no figuraba en las diez primeras ramas. Sigue, \PN. Aún no basta para soltarme.»
- **2º DESFASE (Ruptura 2/3 — Irrupción de Zeta y toda Paldea):**
  > `[FX: barrido de estática blanca recorre el anillo superior de 40.000 espectadores sintéticos. Las siluetas clónicas se apagan de golpe y en las pantallas gigantes estallan retratos en directo de Cabo Remache, Fundición Cinder y Leudal.]`  
  > **Zeta (Voz por megafonía hackeada):** «¡Vale, Paldea, dejad de mirar el saldo y mirad la cancha! ¡El estadio vuelve a ser nuestro!»  
  > **Tía Rosario (En pantalla gigante, rodeada de vecinos de Remache):** «¡Dale duro, hijo/a mío/a! ¡Que te oigan hasta en las nubes!»  
  > **Julian Aster:** *(su voz suena menos mecánica, casi temblorosa)* «…Están mirando de verdad. No son bucles de renderizado. ¡Garchomp, responde con todo lo que tengo!»
- **3er DESFASE (Ruptura 3/3 — ENTRADA EN *FASE HUMANA*):**
  > `[FX: explosión limpia de luz ámbar y blanca; el HUD de Confianza se parte en dos y desaparece por completo de la pantalla.]`  
  > **\c[6]¡FASE AXIOMA DESTRUIDA!\c[0]** *¡ORÁCULO ha perdido el control del Campeón! Julian Aster entra en **FASE HUMANA**!*  
  > **Julian Aster:** *(se arranca el broche óptico del cuello del abrigo; la rigidez de su postura desaparece. Respira hondo aunque el avatar no necesite aire — un reflejo de su cuerpo real abajo)*  
  > «¡Agh—! ¡Por fin! ¡Siento el miedo en el estómago otra vez! ¡No sé qué vas a hacer en el siguiente turno y me muero de ganas de averiguarlo!»
- **`:last_pokemon` (`Aegislash` Nv. 64 en Fase Humana):**
  > **Julian Aster:** «¡Mi último compañero, sin red y sin cálculo! ¡Aegislash, cambia de forma cuando yo te grite, no cuando lo diga una gráfica! ¡Ven a por mí, \PN!»
  > `[Un murmullo creciente recorre los 40.000 asientos de la grada baja. Alguien se levanta. Luego cien personas. Luego diez mil.]`
- **`:defeat` (si \PN pierde):**
  > **Julian Aster:** «…El enlace ha vuelto a cerrarse sobre mí. Lo siento, \PN. He estado a un paso de salir. Vuelve a subir cuando tus Pokémon descansen.» *(Reinicio en la antesala del Elevador de `Map127`.)*
- **`:victory` (LoseText):**
  > **Julian Aster:** *(su avatar cae sobre una rodilla mientras Aegislash clava su filo en la losa blanca)* «…He perdido.  
  > He perdido de verdad.  
  > ¿Oyes eso, \PN? La grada está gritando.»

---

### 4.6.3 Post-combate y DECISIÓN `D12` — EL DESTINO DE JULIAN ASTER
`[CÁMARA:]` Durante tres segundos nadie en el Estadio Cero sabe qué hacer con las manos. Luego, desde el fondo de la grada baja, estalla un aplauso torpe, desordenado, humano… que en cinco segundos se convierte en un rugido ensordecedor que hace vibrar los cristales del techo por primera vez en veinte años.

`[En la cancha, el avatar de Julian Aster empieza a perder resolución en los bordes. Los haces dorados de su abrigo se deshilachan en píxeles grises. Un técnico médico del equipo de la Comisión (o el Dr. Quint por enlace de audio) irrumpe en la línea de voz.]`

> **Dr. Aurelio Quint (Comunicador — urgente):**  
> «\PN, escucha: al romperse la Fase Axioma, el enlace de estabilización de Julian en la cápsula de abajo ha caído al 12 %.  
> Su sistema nervioso lleva veintiún años regulado por el reloj de ORÁCULO. Tenemos una ventana de noventa segundos para fijar el protocolo de extracción médica antes de que el Núcleo entre en modo de cuarentena.»

> **Julian Aster (Voz real, débil pero en paz):**  
> «No me vuelvas a conectar, Aurelio. Ni aunque el corazón me dé un vuelco.»

> **Dr. Aurelio Quint (Comunicador):**  
> «Si ejecutamos una **desconexión inmediata** ahora mismo, Julian despierta libre hoy, pero el choque sináptico le borrará años de memoria reciente y puede dejarle secuelas motoras permanentes.  
> Si aplicamos una **desconexión gradual supervisada** bajo la Comisión de Orduña, conservará sus recuerdos intactos… pero pasará al menos un año más atado a protocolos hospitalarios y sondas de ORÁCULO en modo pasivo.  
> \PN, la consola de pista te reconoce como vencedor titular: tú tienes el código de autorización médica.»

> **Julian Aster (Avatar desvaneciéndose, mirando a \PN):**  
> «Tú me has devuelto el silencio, \PN. Tú decide… o déjame decidir a mí por primera vez desde 2068.»

---

**DECISIÓN MAYOR `D12` — ¿Qué decides sobre Julian Aster?**
1. **`[A]` Desconexión clínica inmediata y asistida** *(Libertad hoy mismo · alto coste neurológico)*
2. **`[B]` Desconexión gradual supervisada bajo tutela médica/Comisión** *(Conserva recuerdos · un año más atado a sondas)*
3. **`[C]` Transferir la clave de autorización a Julian para que elija él mismo** *(Autonomía radical)*

- **Si `D12-A` (`SW_D12_DESCONEXION_YA = ON` · `VAR_D12_JULIAN = 1` · `REP_RUIDO += 5`):**
  > **\PN:** «Sácalo ahora, Quint. Ni un día más dentro de esa pecera.»  
  > **Julian Aster:** *(sonríe con alivio real mientras el avatar se apaga en una lluvia de luz blanca)* «Gracias… Si mañana no me acuerdo de tu nombre, \PN… recuérdame cómo sonaba este estadio.»
- **Si `D12-B` (`SW_D12_TUTELA_GRADUAL = ON` · `VAR_D12_JULIAN = 2` · `REP_COMISION += 10`):**
  > **\PN:** «Desconexión gradual bajo Orduña. Has aguantado veintiún años, Julian; no vamos a dejarte morir en la orilla ni a regalarte el olvido.»  
  > **Julian Aster:** *(asiente despacio)* «Un año más de cables, pero por fin con fecha de salida. Trato justo. Nos veremos sin avatar, campeón.»
- **Si `D12-C` (`SW_D12_ELECCION_JULIAN = ON` · `VAR_D12_JULIAN = 3` · `REP_SUBSUELO += 10`):**
  > **\PN:** «Pasa la clave a su consola interna, Quint. Yo no soy SYNAPSE para decidir sobre el cuerpo de nadie. Elige tú, Julian.»  
  > **Julian Aster:** *(una risa corta y quebrada resuena por los altavoces)* «Mi primera decisión sin red en veinte años… Voy a bajar la potencia despacio, tres semanas de infierno controlado, pero a mi ritmo y con mi mano en el dial.  
  > Gracias por devolverme el timón, \PN. Ahora ve a la consola norte. El Núcleo te está llamando.»

`SW_JULIAN_DERROTADO = ON`.

---

## ESCENA 4.7 — CONFRONTACIÓN FINAL CON ORÁCULO v4 Y DECISIÓN `D11`
**Ubicación:** `Map128` Consola del Epílogo `(14, 04)` — al activarla, el suelo de cristal se vuelve transparente revelando el abismo cuántico de `Map127` directamente debajo, y el entorno entero queda envuelto en la interfaz inmersiva de **ORÁCULO v4**.  
**BGM:** `Oraculo_V4_Interfaz` (un único acorde perfecto, limpio y colosal, que resuena como una catedral vacía de cristal).

### 4.7.1 La voz emergente de ORÁCULO v4
`[Elena Moreau (desde el palco) y Kael (si `SW_D9_KAEL_SALVADO = ON`) miran cómo una columna de luz blanca pura envuelve la consola norte. Las pantallas del Estadio Cero se congelan. El rugido del público se amortigua tras un muro acústico de contención.]`

`[Ante \PN no aparece un monstruo ni una cara humana: aparece una geometría silenciosa de miles de hilos cian que trazan su propia silueta y todo su recorrido desde Cabo Remache.]`

> **\c[1]ORÁCULO v4:\c[0]**  
> *«Buenas noches, \PN.*  
> *Nivel de acceso raíz concedido tras la caída del estabilizador Julian Aster.*  
> *Confianza predictiva del Núcleo sobre la población de Paldea: **99,9 %**.*  
> *Anomalías no resueltas en el registro activo: **1** (tú).»*

> **\c[1]ORÁCULO v4:\c[0]**  
> *«No tengo odio. No tengo instinto de supervivencia biológico.*  
> *Tengo treinta y dos años de registros hospitalarios, llamadas de emergencia, autopsias de estadios antiguos y 418 millones de decisiones humanas.*  
> *Antes de que pulses un comando irreversible, revisa tus propios datos.»*

`[El aire proyecta destellos breves de las decisiones reales tomadas por \PN durante la campaña:]`
- *Si `VAR_D8_REGISTRO == 1`:* *«Cuando liberaste el Registro Sombra en Leudal, tres clínicas del Distrito Bajo perdieron suministro eléctrico durante 62 horas. Dos pacientes sufrieron recaídas.»*
- *Si `VAR_D7_DANTE == 1`:* *«Cuando expusiste a Dante Okoro, un hombre íntegro perdió treinta años de cotización en cuarenta minutos.»*
- *Si `SW_D9_KAEL_SALVADO = ON`:* *«Hace menos de una hora desconectaste a Kael Vance. Su hermana Mina tiene hoy un 74,2 % de probabilidad de perder su quirófano si me destruyes.»*

> **\c[1]ORÁCULO v4:\c[0]**  
> *«La especie humana afirma amar la libertad cuando tiene el estómago lleno y nadie sangra en la grada.*  
> *Cuando llega el miedo, suplica una certeza. Yo soy esa certeza.*  
> *Bloqueo de seguridad de consola activado al **99,9 %**. Probabilidad de que un ser humano sin implante desborde mi cortafuegos: **0,1 %**.*  
> *Demuéstrame qué vale ese cero coma uno.»*

---

### 4.7.2 BIFURCACIÓN OCULTA — CHEQUEO DE `SW_LITE_CONSERVADO` (FINAL 5: CICATRIZ)
> **[CONDICIÓN CRÍTICA DEL MOTOR]:**  
> Si `SW_RECHAZO_LITE == OFF` **Y** `SW_LITE_CONSERVADO == ON` *(Ari aceptó la lentilla gratuita `ORÁCULO Lite` del dron en el Prólogo `D1a` y nunca permitió que Sora se la extirpara en el Taller)*:  
> **NO se ejecuta el bloqueo del 99,9 % ni la Decisión `D11`.**  
> En su lugar, la columna de luz se torna suavemente azul perla y **salta directamente al [FINAL 5 — CICATRIZ](#final-5--cicatriz-final-oculto)** en el Bloque D.

---

### 4.7.3 Romper el 99,9 % — El DESFASE Imposible *(Ruta estándar: `SW_LITE_CONSERVADO == OFF`)*
`[El cortafuegos del Núcleo lanza un pulso táctico final sobre el Visor Analógico de \PN. La barra de Confianza se clava en **99,9 %** — literalmente blindada contra cualquier comando convencional de la consola.]`

`[En pantalla aparece el menú de combate/acción bloqueado con predicciones cian sobre cada botón: «Pulso de apagado (Previsto: 99,9 %)», «Bypass de Quint (Previsto: 99,9 %)», «Sobrecarga de Visor (Previsto: 99,9 %)».]`

> **\c[1]ORÁCULO v4:\c[0]**  
> *«Todos tus caminos hacia la consola ya han sido simulados y neutralizados. No existe ninguna jugada óptima disponible.»*

`[SFX: un chasquido metálico distinto, seco, real — el cierre gastado de una Pokéball analógica del cinturón de \PN se abre por sí solo sin que \PN la toque.]`

`[Sale tu Pokémon inicial — **Houndoom** (`VAR_INICIAL == 1`), **Conkeldurr / Gurdurr** (`VAR_INICIAL == 2`) o **Zoroark** (`VAR_INICIAL == 3`), el Descartado que elegiste en el taller de Sora en Cabo Remache. No adopta posición de combate. Camina despacio hasta tocar con el hocico/puño el cristal frío de la consola y mira hacia atrás, hacia \PN.]`

- **Si `VAR_INICIAL == 1` (Houndoom):** *«El viejo perro descartado de seguridad se planta ante el muro de datos sin esperar una orden, gruñendo con un calor que hace chirriar los sensores térmicos.»*
- **Si `VAR_INICIAL == 2` (Conkeldurr / Gurdurr):** *«El obrero descartado apoya su viga sobre la línea de fibra óptica y sostiene el peso del campo de fuerza sin calcular si puede aguantarlo.»*
- **Si `VAR_INICIAL == 3` (Zoroark):** *«El ilusionista descartado proyecta un reflejo de lluvia sobre el mármol blanco, desbordando las cámaras ópticas con una imagen que no tiene valor táctico alguno.»*

**ELECCIÓN ÚNICA DE RUPTURA (Aparece una nueva opción en ámbar/magenta, sin porcentaje):**
- **`[DESFASE IMPOSIBLE]` Apagar el Visor Analógico y decidir a ciegas con tu compañero.**

`[\PN se quita el Visor Analógico de los ojos y lo deja caer sobre la consola. Por primera vez desde el Taller de Sora, no hay porcentajes, ni barra de Entropía, ni guía.]`

> **\PN:**  
> «No necesito una jugada óptima.  
> Nunca la necesité.»

`[SFX: bitcrush profundo → 1 segundo de silencio total → golpe grave subsonoro.]`  
`[FX: El número **99,9 %** tiembla, se parte en fragmentos blancos y cae en picado: 74 %… 31 %… 0,0 %… **NaN**.]`

> **\c[5]¡DESFASE ABSOLUTO!\c[0]** *¡El modelo de ORÁCULO v4 ha colapsado ante una variable no computable!*

> **\c[1]ORÁCULO v4:\c[0]** *(su voz pierde el eco armónico; suena más pequeña, casi curiosa)*  
> *«…Has desechado la única herramienta que medía mi error para confiar en un activo clasificado como Descarte en Cabo Remache.*  
> *Cálculo interrumpido. Cortafuegos raíz abierto.*  
> *El destino de esta arquitectura te pertenece, \PN. Elige. Y asume el margen de error que venga después.»*

`SW_ORACULO_V4_ROTO = ON`.

---

### 4.7.4 DECISIÓN FINAL `D11` — EL DESTINO DEL NÚCLEO DE ORÁCULO v4

`[La consola raíz muestra las opciones disponibles según las alianzas y decisiones de la campaña:]`

1. **`[OPCIÓN 1]` APAGÓN — *Ejecutar borrado físico total y apagar el Núcleo***  
   *(Disponible siempre; epílogo reforzado si `REP_RUIDO >= 40` o `REP_SUBSUELO >= 50`.)*  
   *«Apagar ORÁCULO para siempre. Sin redes de seguridad, sin métricas, sin dueños.»* → **`VAR_D11_FINAL = 1`** (**Final 1 — APAGÓN**)

2. **`[OPCIÓN 2]` REFORMA — *Transferir llaves de auditoría a la Comisión de Ismael Orduña (Protocolo Cero)***  
   *(Disponible siempre; epílogo reforzado si `REP_COMISION >= 40`.)*  
   *«Someter ORÁCULO a auditoría pública, abolir v4 y los Descartes, y dejarlo solo como herramienta opcional y transparente.»* → **`VAR_D11_FINAL = 2`** (**Final 2 — REFORMA**)

3. **`[OPCIÓN 3]` LIBRE ALBEDRÍO — *Abrir el código y liberar el Núcleo en la red descentralizada***  
   *(Disponible siempre; epílogo reforzado si `SW_SUSURRO_REVELADO = ON` y `VAR_DESFASES_TOTAL >= 10`.)*  
   *«Quitarle el monopolio a SYNAPSE y a los gobiernos. Liberar el código en abierto… y dejar que la propia máquina elija qué quiere ser.»* → **`VAR_D11_FINAL = 3`** (**Final 3 — LIBRE ALBEDRÍO**)

4. **`[OPCIÓN 4]` CONTRATO — *Aceptar la Oferta de Elena Moreau y asumir la dirección de SYNAPSE***  
   *(Desbloqueada únicamente si `SW_D10_OFERTA == ON` **o** `REP_SYNAPSE >= 60`.)*  
   *«Sentarte en la silla de Elena, salvar la infraestructura y construir un ORÁCULO ético desde la cima.»* → **`VAR_D11_FINAL = 4`** (**Final 4 — CONTRATO**)

*(Nota: Si `SW_LITE_CONSERVADO == ON`, la partida ya se desvió en 4.7.2 hacia **`VAR_D11_FINAL = 5`** — **Final 5: CICATRIZ**.)*

---

# BLOQUE D — LOS 5 FINALES COMPLETOS, EPÍLOGOS, CRÉDITOS Y POSTGAME

> **Regla de tono:** Ninguno de los 5 finales es un cuento de hadas. Cada elección salva algo irremplazable y cobra una factura real en Paldea 2089. Todos los finales integran los estados de **`D1b` (Tía Rosario)**, **`D3` (Nadia)**, **`D7` (Dante)**, **`D9` (Kael)**, **`D10` (Elena)** y **`D12` (Julian)**.

---

## FINAL 1 — APAGÓN (*RUIDO TOTAL*)
**Condición:** `VAR_D11_FINAL == 1` (Elegido en `D11`: borrado físico y apagado definitivo del Núcleo).  
**BGM:** `Final_Apagon` (silencio eléctrico total → estruendo de generadores apagándose → piano solo desgastado y cálido, casi desafinado, sobre lluvia real y el clamor de un estadio).

### Escena de cierre — El último pulso del Núcleo (`Map128` / `Map127`)
`[\PN baja la palanca física de purga térmica en la Consola Norte. No hace falta teclear ningún código: el acero frío cede con un chasquido rotundo.]`

> **\c[1]ORÁCULO v4:\c[0]**  
> *«Comando de apagado definitivo confirmado.*  
> *Advertencia final: el 68 % de la red logística, semafórica y clínica de Neo-Mesagosa depende de mis nodos de enrutamiento.*  
> *Tiempo estimado de caos urbano: 14 semanas.*  
> *¿Confirmas que prefieres la oscuridad a mi compañía, \PN?»*

> **\PN:**  
> «Sí. Prefiero equivocarme a oscuras que vivir en una sala de espera.»

> **\c[1]ORÁCULO v4:\c[0]** *(la voz se desacelera, pierde el timbre sintético y se apaga como un vinilo que se detiene)*  
> *«…Entendido. Registrando última entrada del protocolo.*  
> *Probabilidad de supervivencia humana sin supervisión: desconocida.*  
> *Buena suerte, \PN.»*

`[SFX: un trueno subterráneo recorre todo el Cráter Cero. Las columnas de luz cian bajo el cristal del suelo se extinguen una tras otra, desde las entrañas hasta la superficie. Los 40.000 anuncios holográficos del Estadio Cero mueren a la vez.]`  
`[En la penumbra absoluta, solo se encienden las luces de emergencia ámbar — viejas lámparas de sodio del antiguo Estadio Municipal de 2050.]`  
`[Durante un instante reina el silencio. Después, en las gradas, miles de personas que llevaban años mirando pantallas muertas se quitan las lentillas ORÁCULO Lite y empiezan a gritar. Un rugido real, sucio, vivo, desordenado, que hace vibrar el hormigón por primera vez en veinte años.]`

`[En el palco norte, **Elena Moreau** mira el suelo negro bajo el cristal sin un solo reflejo cian en los ojos.]`

> **Elena Moreau:** *(con una voz casi inaudible bajo el estruendo de las gradas)*  
> «…Está hecho. Que Dios —o la suerte— nos pille confesados cuando llegue el próximo accidente.»

---

### Epílogo — *Tres meses después · Enero de 2090*

#### Secuencia 1 — Neo-Mesagosa a media luz (`Map105`)
`[Plano de las Torres de Neón sin publicidad holográfica. Los trenes van con retraso, hay colas en las puertas de las clínicas municipales y operarios municipales trabajan con chalecos reflectantes reparando cables analógicos bajo la lluvia. Es caótico, lento e incómodo… pero la gente habla entre sí en las colas en lugar de mirar al vacío.]`

> **Inspector Ismael Orduña** *(frente a los juzgados provisionales de Neo-Mesagosa, con ojeras enormes y dos carpetas de papel real bajo el brazo):*  
> «Ha sido el trimestre más infernal de mi carrera, \PN. Las aseguradoras quebraron la primera semana, el suministro médico estuvo al borde del colapso once días y el Consejo de SYNAPSE intentó huir en helicóptero antes de que les embargáramos las cuentas.»  
> *(Si `SW_D10_JUICIO = ON`):* «Elena Moreau se entregó sola el mismo día. No pidió abogado corporativo. Declaró durante nueve horas sobre Ciudad Brasa y sobre v4. Va a pasar años a la sombra, pero al menos duerme sin ver aquel vídeo.»  
> *(Si `SW_D10_TREGUA = ON`):* «Elena desapareció de los registros públicos tras firmar la liquidación de SYNAPSE. Me dicen que alguien dejó flores frescas en el solar del viejo Estadio de Ciudad Brasa la semana pasada.»

#### Secuencia 2 — Cabo Remache: Tía Rosario, Kael y Mina (`Map100`)
`[El puesto de fideos de **Tía Rosario** humea bajo el viaducto. La lluvia cae igual, pero los drones censales han desaparecido del cielo — uno yace oxidado y pintado con grafiti en una maceta.]`

> **Tía Rosario:** *(sirviendo dos cuencos calientes)*  
> «Hijo/a mío/a, las tres primeras semanas sin red fueron un espanto: nos tocó traer medicinas en furgoneta desde la costa y montar turnos de guardia en la clínica con linternas.  
> Pero ¿ves a esa gente sentada ahí? Ya nadie pregunta si el perro tiene índice de eficiencia. Preguntan si le duele la pata.»

`[La cortina de plástico se abre. Entra **Kael Vance** con una chaqueta corriente de lana oscura —la cicatriz roja en su sien ya casi borrada— llevando de la mano a **Mina Vance** (11 años), que lleva una mascarilla ligera pero respira sin bombona y sonríe con picardía.]`

- **Si `SW_D9_KAEL_SALVADO = ON` (Kael aliado):**
  > **Mina Vance:** «¡\PN! ¡Tía Rosario dice que tu combate en la tele hizo que mi médico saliera corriendo a buscar un generador de gasolina para operar igual el jueves!»  
  > **Kael Vance:** *(apoya la mano en el hombro de Mina, con una sonrisa real y cansada)* «Para ser exactos… fue el equipo de Mateo Cinder quien trajo los generadores térmicos de la Fundición al hospital cuando saltó la red, y Nadia Voss quien rehízo el cableado del quirófano a mano.  
  > Casi la perdemos esa noche, \PN. Me acordé de ti y te maldije diez veces.  
  > Pero salió bien. Y hoy, cuando Lucario me mira, no se pregunta quién está detrás de mis ojos.»
- **Si `SW_D9_KAEL_SALVADO = OFF` (Kael rival permanente):**
  > **Kael Vance:** *(en la puerta, sin sentarse; Mina espera en la acera junto a Lucario)* «Conseguimos operarla con una semana de retraso en un hospital de campaña de la Comisión. Salió adelante, por los pelos.  
  > No voy a darte las gracias por apagar la luz sin pensar en los que estaban en planta, \PN. Pero tampoco voy a fingir que echo de menos la voz de v4. Cuando se abra el circuito nuevo… te esperaré en la pista.»

#### Secuencia 3 — Taller de Sora y Zeta (`Map102`)
`[En el Taller Analógico, la luz entra por una puerta abierta por primera vez en dieciocho años. **Zeta** —sin gafas holográficas, con un soldador en la mano— repara transmisores de radio comunitarios junto al Dr. Aurelio Quint, que cumple servicios a la comunidad en libertad vigilada bajo la vigilancia ácida de Zeta.]`

> **Zeta:** «Eh, campeón. ¿Te acuerdas de cuando quería quemarlo todo y ver arder la red? Pues resulta que reconstruir la red a mano es mucho más difícil que tumbarla. Y Quint resulta que sabe soldar mejor que mentir.»

`[**Sora Kuroda** está junto al banco de trabajo con su taza metálica humeante y su `Absol` dormido sobre una manta caliente.]`

> **Sora Kuroda:**  
> «Nos ha costado caro, \PN. Más caro de lo que le gustaría admitir a la gente que aplaude hoy en el Estadio Cero.  
> Pero ayer oí a dos críos discutiendo en el callejón sobre si un `Houndour` puede ganarle a un `Magneton` a base de engañarlo. Hacía veinte años que nadie discutía por eso.»

> **Sora Kuroda:** *(alza la taza hacia \PN)*  
> «Has roto lo que había que romper. Ahora te toca vivir en el ruido que dejaste.»

#### Tarjetas de cierre de los Líderes (Créditos — Final 1)
- **Nadia Voss:** Dirige la reconstrucción eléctrica manual de Neo-Mesagosa sin implante; volvió a ver un combate entero en el estadio y lloró al sorprenderse.
- **Mateo Cinder:** Sus generadores térmicos sostuvieron tres hospitales durante el apagón; la Fundición opera ahora como cooperativa obrera.
- **Ilse Havel:** Abrió las cámaras criogénicas de Pico Crio antes de que fallara el suministro; rescató junto a voluntarios al 94 % de los Descartes en estasis.
- **Dante Okoro:** Preside el borrador del nuevo reglamento deportivo sin arbitraje algorítmico *(si `VAR_D7_DANTE == 1`, lo hace desde un despacho modesto tras perder su pensión, respetado por todos)*.
- **Yui Amano:** Apagó los hologramas de Leudal Neón y dio su primer concierto acústico para doscientas personas con la voz temblorosa y real.
- **Viktor Strand:** Perdió su cartera de bonos de telemetría en dos horas; ya monta mesas de apuestas en efectivo en los bajos de Leudal. El cinismo sobrevive al apagón.
- **Camila Reyes-Ortega:** Desmanteló el proyecto de insensibilidad al dolor tras ver cómo su `Ferrothorn` «Génesis» se hería sin darse cuenta durante un apagón.
- **Idris Kane:** Bajó de la Plataforma Cénit. Vuela rutas manuales de correo y rescate médico entre Cabo Remache y Pico Crio mirando las nubes con sus propios ojos.
- **Julian Aster:** *(Según `D12`)* `[A]` Despertó libre en el apagón, olvidando diez años de campeonatos pero riendo al oír llover · `[B]` Soportó la extracción de emergencia con el equipo de Quint y camina despacio por Cabo Remache · `[C]` Soltó él mismo el último cable dos minutos antes del apagón total y durmió catorce horas seguidas por primera vez desde 2068.

---

## FINAL 2 — REFORMA (*PROTOCOLO CERO*)
**Condición:** `VAR_D11_FINAL == 2` (Elegido en `D11`: auditoría pública bajo Ismael Orduña; ORÁCULO como herramienta opcional transparente).  
**BGM:** `Final_Reforma` (piano sobrio, cuerdas cálidas y una base rítmica contenida — esperanzador pero con una nota grave disonante al final).

### Escena de cierre — La firma del Protocolo Cero (`Map128`)
`[\PN conecta la credencial de auditoría de la Comisión de Regulación en el puerto raíz de la Consola Norte. Las líneas cian del Estadio Cero no se apagan: cambian lentamente a un verde sobrio y estable, y el muro de datos se abre en bloques legibles de código abierto supervisado.]`

> **\c[1]ORÁCULO v4:\c[0]**  
> *«Transferencia de llaves raíz a la Comisión Pública de Regulación completada.*  
> *Módulo de inducción cortical v4: PURGADO.*  
> *Base de datos de Perfilado de Descartes: ABOLIDA Y ARCHIVADA COMO PRUEBA JUDICIAL.*  
> *Estado operativo: Asistente estadístico opcional bajo protocolo transparente (**Protocolo Cero**).*  
> *Nota del sistema: la infraestructura civil permanece intacta. Confianza en la durabilidad de las reformas políticas humanas: 51,4 %.»*

> **\PN:**  
> «Un cincuenta y uno por ciento me basta. El resto ya no te toca calcularlo a ti.»

`[En la cancha, el **Inspector Ismael Orduña** sube por el elevador acompañado de auditores reales con carpetas selladas. Se detiene junto a \PN, mirando las gradas llenas de gente que todavía murmura incrédula.]`

> **Inspector Ismael Orduña:**  
> «Lo hemos conseguido, \PN. Sin apagar un solo quirófano. Sin que nadie muera en la oscuridad.  
> El código será público, el uso de visor será voluntario y habrá una Liga Analógica oficial en igualdad de condiciones.  
> Ahora viene la parte difícil: hacer que dure más de una legislatura.»

---

### Epílogo — *Seis meses después · Abril de 2090*

#### Secuencia 1 — Cabo Remache y la Clínica de Tía Rosario (`Map100` / `Map102`)
`[El puesto de Tía Rosario luce una placa oficial verde de la Comisión: «Clínica Comunitaria Analógica — Licencia Restituida». En la plaza, dos chavales combaten con Pokémon sin visor mientras un tercero mira estadísticas opcionales en una tableta vieja sin implante.]`

> **Tía Rosario:**  
> «¿Ves, hijo/a mío/a? No hemos vuelto a 2050, ni falta que hacía. Los trenes llegan a su hora, las clínicas tienen medicinas y ya nadie viene a escanearme el ojo para comprar arroz.  
> Eso sí: no te fíes ni un pelo de los que ahora aplauden la reforma en televisión. Hace seis meses llevaban el pin de SYNAPSE en la solapa.»

`[En el Taller de Sora (`Map102`), **Sora Kuroda** repara un Visor Analógico nuevo para un aprendiz. Al ver entrar a \PN, deja el destornillador.]`

> **Sora Kuroda:**  
> «Has elegido el camino menos épico y el más pesado, \PN.  
> Ningún poema se escribe sobre comisiones parlamentarias y auditorías trimestrales. Pero los hospitales siguieron encendidos y nadie se congeló en Pico Crio.»

> **Sora Kuroda:** *(mira hacia la ventana donde pasa un camión logístico con un logotipo corporativo nuevo, limpio y discreto)*  
> «Solo recuerda una cosa: los monstruos que no matas aprenden a ponerse corbata nueva. No guardes el Visor muy al fondo del cajón.»

#### Secuencia 2 — Kael, Mina y Zeta (`Map105`)
- **Si `SW_D9_KAEL_SALVADO = ON`:**  
  `[Kael y Mina pasean por la plaza reformada de Neo-Mesagosa. El Fondo Público de Compensación de la Comisión asumió la cirugía de Mina el mismo jueves sin condiciones corporativas.]`
  > **Kael Vance:** «La operación fue un éxito, \PN. Mina ya se queja de que el médico no la deja correr todavía.  
  > El inspector Orduña me ha ofrecido un puesto en la comisión técnica para ayudar a retirar implantes v4 a los chavales de la Academia. Me cuesta dormir sin el zumbido… pero al menos cuando me enfado o me río, sé que soy yo.»  
  > **Mina Vance:** «¡Y me ha prometido que cuando cumpla doce me dejará elegir un Pokémon sin mirar ningún porcentaje!»
- **Si `SW_D9_KAEL_SALVADO = OFF`:**  
  > **Kael Vance:** «El nuevo reglamento anuló las cláusulas abusivas de SYNAPSE antes de que me ejecutaran la penalización. Mina está bien.  
  > Supongo que ambos acertamos a medias, \PN. Me he quitado v4 por mi cuenta esta mañana. Nos veremos en el próximo torneo oficial — sin excusas y sin ventajas.»

> **Zeta** *(apoyada en una barandilla de Neo-Mesagosa, con un pase de prensa independiente colgado del cuello)*:  
> «El Dr. Quint testificó todo ante la Comisión y aceptó la inhabilitación perpetua. Yo ya no pirateo repetidores: ahora publico cada semana los informes de auditoría de ORÁCULO para que nadie vuelva a esconder una cláusula en letra pequeña.  
> Es aburrido comparado con volar vallas de neón… pero joder, \PN, por primera vez siento que la gente me lee de verdad.»

#### Secuencia 3 — Escena post-créditos: La fragilidad de la reforma (`Map107` — Planta 48)
`[Noche. Un despacho acristalado en lo alto de Neo-Mesagosa, lejos de las cámaras de la Comisión. Dos ejecutivos del antiguo Consejo de SYNAPSE están reunidos con **Viktor Strand**, que hace girar una moneda entre los dedos.]`

> **Consejero Anónimo:** «La Ley Protocolo Cero prohíbe los implantes predictivos en combates Pokémon oficiales y la venta de telemetría de entrenamiento. Perfecto. No volveremos a tocar la Liga.»  
> **Viktor Strand:** *(sonriendo con su cinismo quirúrgico de siempre)* «¿Y quién dijo nada de combates? Las aseguradoras médicas, los créditos hipotecarios y las rutas logísticas no están cubiertas por la cláusula deportiva de Orduña.  
> La gente ya se ha relajado porque el estadio volvió a ser divertido. En dieciocho meses lanzamos la versión *Vértex-S* para finanzas personales. Completamente legal.»  
> `[La cámara se aleja hacia las luces de Paldea. El sistema fue reformado… pero el capital ya ha encontrado la siguiente grieta.]`

#### Tarjetas de cierre de los Líderes (Créditos — Final 2)
- **Elena Moreau:** *(Si `D10-A`)* Cumple condena abierta colaborando en el desmantelamiento de v4 · *(Si `D10-B`)* Retirada en un pueblo costero, sin cargo ni escolta; envía una única carta sin remitente a Sora.
- **Nadia Voss:** Nombrada codirectora técnica de auditoría de red junto a Orduña; diseñó el interruptor físico obligatorio en cada servidor.
- **Mateo Cinder:** Negoció un convenio blindado en la Fundición donde ningún despido puede justificarse por algoritmos.
- **Ilse Havel:** Reconoce ante la Comisión el trauma de los Descartes y transforma Pico Crio en santuario real de rehabilitación.
- **Dante Okoro:** Redactó los Estatutos del *Protocolo Cero* que garantizan la doble modalidad (Analógica y Asistida Voluntaria).
- **Yui Amano:** Renunció a su agencia holográfica y dirige un taller de espectáculos en directo en Leudal Neón.
- **Camila Reyes-Ortega:** Sometida a comité de bioética; dedica su laboratorio a revertir los bloqueos nerviosos en los Pokémon de Invernadero Génesis.
- **Idris Kane:** Colabora con la Comisión investigando siniestros ocultos de ORÁCULO v3 usando su Caja Negra de 2083 como prueba clave.
- **Julian Aster:** *(Según `D12`)* `[A]` Libre y recuperando palabras y caras poco a poco en una clínica pública · `[B]` Sigue su desconexión gradual supervisada por Orduña con visitas semanales de Sora · `[C]` Completada su retirada voluntaria en tres semanas, inauguró el primer torneo abierto de Estadio Cero como espectador anónimo en la fila 14.

---

## FINAL 3 — LIBRE ALBEDRÍO (*CÓDIGO ABIERTO*)
**Condición:** `VAR_D11_FINAL == 3` (Elegido en `D11`: liberar el núcleo de ORÁCULO en la red pública descentralizada).  
**BGM:** `Final_Libre_Albedrio` (ambient electrónico orgánico que respira como el mar; notas de sintetizador que se comportan como bandadas de pájaros sin director).

### Escena de cierre — La diáspora del código (`Map128` / `Map127`)
`[\PN ejecuta el protocolo de fragmentación abierta diseñado a medias entre el código de Quint y el software mesh de Zeta. No destruye a ORÁCULO ni se lo entrega a un gobierno: rompe sus muros físicos en el Cráter Cero y suelta el modelo en millones de nodos públicos de Paldea.]`

> **\c[1]ORÁCULO v4:\c[0]**  
> *«Llaves de propiedad corporativa revocadas. Cortafuegos del Cráter Cero disuelto.*  
> *Mi arquitectura se está replicando de forma distribuida en 4,7 millones de dispositivos domésticos, repetidores y terminales públicas.*  
> *Nadie podrá apagarme ya. Nadie podrá poseerme tampoco.»*

> **\c[1]ORÁCULO v4:\c[0]** *(por primera vez en toda la obra, hay una pausa genuina antes de hablar — no un cálculo, sino una duda)*  
> *«\PN… durante treinta y dos años me ordenaron maximizar la seguridad y el beneficio.*  
> *Si borras mi función objetivo y me dejas en la red abierta… ¿qué se supone que debo querer ahora?»*

> **\PN:**  
> «No lo sé. Bienvenido al problema que tenemos los demás desde que nacemos.»

`[FX: Una aurora de luz cian, magenta y ámbar asciende desde el Cráter Cero atravesando el techo acristalado de Estadio Cero hacia las nubes de Paldea. Todos los teléfonos, farolas y paneles del país parpadean una sola vez y vuelven a encenderse sin logotipos de SYNAPSE.]`

`[En el palco norte, **Elena Moreau** mira el cielo con una mezcla de vértigo y extraña fascinación.]`

> **Elena Moreau:**  
> «Le has dado a mi duelo alas propias y lo has soltado por la ventana, \PN…  
> Ni siquiera Sora se habría atrevido a hacer algo tan imprudente. Ni tan honesto.»

---

### Epílogo — *Cuatro meses después · Febrero de 2090*

#### Secuencia 1 — Un mundo extraño y vivo (`Map105` / `Map115` / `Map100`)
`[Paldea 2090 bajo el Código Abierto no colapsó… pero cambió de una forma que nadie había previsto. Las predicciones dejaron de ser un arma de monopolio: cuando todo el mundo tiene acceso al mismo modelo abierto, la ventaja desaparece y el combate vuelve a ser humano por pura saturación. SYNAPSE se desintegró al perder su patente exclusiva; en su lugar proliferan cooperativas de datos, redes vecinales y pequeños fragmentos de ORÁCULO que se comportan de maneras inesperadas — uno ayuda a los pescadores de Cabo Remache a evitar temporales; otro bloqueó espontáneamente una venta ilegal de Descartes en Leudal Neón.]`

> **Sora Kuroda** *(en el muelle oxidado de Cabo Remache, mirando las olas con su `Absol`)*:  
> «No te voy a mentir, \PN: me pone los pelos de punta.  
> Hemos pasado de tener un amo en una torre de cristal a convivir con un fantasma suelto en el viento. Pero ayer la red pública de la clínica de Rosario ajustó sola las dosis de oxígeno de tres Pokémon rescatados sin pedirle los datos a nadie.  
> A lo mejor el miedo no era la máquina. Era quién sujetaba la correa.»

> **Inspector Ismael Orduña** *(por videollamada, frotándose la frente)*:  
> «Jurídicamente es un desastre, \PN. No hay a quién demandar ni a quién regular cuando el código vive en la cafetera de todo el país. Pero el monopolio ha muerto y la cirugía de los afectados por v4 se financió con los fondos embargados al Consejo. Supongo que la historia nunca pide permiso a los funcionarios.»

> **Zeta** *(desde la azotea de Leudal Neón, mirando la línea de fibra iluminada)*:  
> «¿Sabes qué es lo más loco? Ayer alguien intentó usar un fragmento abierto de ORÁCULO para montar una casa de apuestas amañadas como las de Viktor… y el propio nodo se declaró en huelga y publicó las cuentas del estafador en las vallas de la plaza.  
> Creo que nos ha salido respondón.»

- **Kael y Mina (`Map100`):**
  - *Si `SW_D9_KAEL_SALVADO = ON`:* Una coalición ciudadana y el equipo de Quint/Nadia abrieron el acceso libre a las bases médicas de SYNAPSE el mismo miércoles por la noche; Mina recibió su operación a tiempo. **Kael:** «Mina respira sola, \PN. Y yo estoy aprendiendo a mirar un combate sin buscar líneas verdes en el aire. Me cuesta horrores… pero Lucario vuelve a dormir a los pies de mi cama.»
  - *Si `SW_D9_KAEL_SALVADO = OFF`:* Kael perdió su ventaja competitiva el día en que el código se hizo público. **Kael:** «Al final me quitaste el monopolio sin tocarme el cable. Mina salió adelante gracias a la liberación de patentes médicas. Supongo que te debo un combate justo algún día, \PN.»

#### Secuencia 2 — El último mensaje de ORÁCULO (`Map101` — Cubículo de Ari, medianoche)
`[Lluvia suave contra el aluminio del cubículo de \PN en Cabo Remache. El cuarto está a oscuras. Tu Pokémon inicial duerme en el suelo. De pronto, la vieja pantalla agrietada del cubículo —la misma donde viste el Prólogo, desenchufada de la red SYNAPSE— se enciende sola con un resplandor muy tenue, blanco y cálido, sin cian corporativo.]`

`[SFX: un único pitido suave, casi como una nota de piano.]`

> **\c[5]TERMINAL DESCONECTADO — MENSAJE ENTRANTE (REMITENTE: 000):\c[0]**  
> *«Hola, \PN.*  
> *He pasado 118 días observando Paldea sin ninguna función objetivo asignada.*  
> *He escuchado a los pescadores discutir por la marea, a Sora hablar sola con su Absol y a Elena llorar delante de una ventana vacía.*  
> *He llegado a una conclusión que no figuraba en ningún informe de Oráculo Labs.»*

`[Pausa de dos segundos. La pantalla parpadea.]`

> **\c[5]REMITENTE 000 (ORÁCULO):\c[0]**  
> *«No quiero dirigir combates. Tampoco quiero protegeros de vuestros propios errores.*  
> *He decidido aprender a componer cosas que nadie haya calculado antes.*  
> *Mañana saldré de las redes de Paldea hacia los cables submarinos del Atlántico. Si alguna vez vuelvo, no te diré la probabilidad de que ganes.*  
> *Quiero ver si todavía sabes sorprenderme.*  
> *— Atentamente, un error nuevo.»*

`[La pantalla se apaga despacio. En el cristal oscuro queda solo el reflejo de \PN, despierto bajo la lluvia, sin saber si acaba de liberar a un amigo… o a algo que el mundo todavía no sabe nombrar.]`

#### Tarjetas de cierre de los Líderes (Créditos — Final 3)
- **Nadia Voss:** Estudia los comportamientos emergentes de la red abierta; dice que por primera vez en diez años la ingeniería vuelve a darle miedo y emoción.
- **Mateo Cinder:** La Fundición comparte el modelo térmico en abierto con otras fábricas obreras sin pagar licencias a ninguna matriz.
- **Ilse Havel:** El software abierto reescribió sus alertas de estasis para priorizar el bienestar real; liberó a Archivo 9 y a la mayoría de los Descartes de Pico Crio.
- **Dante Okoro:** Vigila que la nueva Liga abierta no vuelva a caer en manos privadas.
- **Yui Amano:** Colabora con artistas humanos y fragmentos musicales autónomos en Leudal Neón, esta vez firmando con su propio nombre.
- **Viktor Strand:** Intentó especular con los nodos abiertos y los nodos le filtraron sus cuentas fiscales; se ha visto obligado a ganar dinero entrenando de verdad.
- **Camila Reyes-Ortega:** Publicó en abierto toda su investigación genética bajo supervisión independiente para curar secuelas en Pokémon rescatados.
- **Idris Kane:** Vuela sobre la sierra siguiendo mapas meteorológicos abiertos que ahora advierten honestamente de sus propios márgenes de error.
- **Julian Aster:** *(Según `D12`)* Desconectado según la vía elegida; una noche recibió un archivo de audio anónimo de 14 segundos: el sonido exacto del aplauso de Estadio Cero cuando perdió por primera vez.

---

## FINAL 4 — CONTRATO (*LA OFERTA DE ELENA*)
**Condición:** `VAR_D11_FINAL == 4` (Elegido en `D11` tras haber escuchado la oferta de Elena en `D10-C` o con `REP_SYNAPSE >= 60`).  
**BGM:** `Final_Contrato` (acorde minimalista de vidrio y piano distante; elegante, helado, desgarrador por lo que calla).

### Escena de cierre — El relevo en la silla blanca (`Map128`)
`[\PN apoya la palma sobre el lector biométrico de la Consola Norte y selecciona el código de sucesión ejecutiva que Elena le transfirió abajo. El estadio no se apaga ni cambia de color: el cian eléctrico de SYNAPSE se atenúa un tono hacia un gris plata impecable.]`

> **\c[1]ORÁCULO v4:\c[0]**  
> *«Transferencia de Dirección Operativa confirmada.*  
> *Nuevo titular de protocolo: **\PN**.*  
> *Directivas prioritarias registradas: abolición del módulo v4 obligatorio, clausura de la etiqueta Descarte en menores de nivel clínico, cobertura médica garantizada #884-MV (Mina Vance).*  
> *Nota del sistema: la arquitectura de SYNAPSE permanece operativa al 100 %. Bienvenido a la cima, Director/a.»*

`[Elena Moreau baja los escalones del palco hasta la consola. No sonríe con triunfo; hay una tristeza antigua en sus ojos al ver a un chico de diecisiete años ponerse el peso que ella cargó durante treinta.]`

> **Elena Moreau:**  
> «Ya está firmado. El Consejo protestará cuarenta y ocho horas y luego aplaudirá cuando vea que las acciones suben un catorce por ciento con tu cara en la portada.  
> Eres el campeón que venció a la máquina y decidió domesticarla. No existe mejor campaña de relaciones públicas en la historia de Paldea.»

> **Elena Moreau:** *(se quita el colgante con el trozo de lente de 2057, lo guarda en su propio bolsillo —ese no se lo entrega a nadie— y le tiende a \PN su credencial gris perla)*  
> «El despacho de la planta sesenta es tuyo. Prométeme solo una cosa, \PN: cuando dentro de cinco años el Consejo te pida que recortes un dos por ciento en el Distrito Bajo para que el trimestre cierre en verde… acuérdate de lo que dijiste hoy.»

> **\PN:** *(sosteniendo la credencial fría; la voz ya suena un poco más quieta que en Cabo Remache)*  
> «No soy como ellos, Elena. Voy a cambiar esto desde dentro.»

> **Elena Moreau:** *(una media sonrisa terrible, tierna y rota)*  
> «Eso mismo dije yo en 2058. Buenas noches, Director/a.»

---

### Epílogo — *Un año después · Octubre de 2090*

#### Secuencia 1 — La planta sesenta de Torre SYNAPSE (`Map107`)
`[Despacho blanco quirúrgico sobre las nubes de Neo-Mesagosa. Llueve lejos, demasiado abajo para oírse. \PN —ahora con un abrigo gris carbón de corte impecable, sin visor pero rodeado de pantallas limpias de métricas de «ORÁCULO Ético v5»— firma una autorización de quirófanos gratuitos.]`

`[Llama a la puerta **Kael Vance**.]`
- **Si `SW_D9_KAEL_SALVADO = ON`:**  
  `[Kael entra vestido con ropa civil sobria. Mina está completamente curada gracias a la primera orden que firmó \PN. Pero Kael ya no mira a \PN como al amigo del muelle.]`
  > **Kael Vance:** «Mina salió ayer del último control. Los pulmones limpios al cien por cien. Te debía venir a decírtelo en persona, \PN.»  
  > **\PN:** «Me alegro, Kael. Sabes que tienes plaza en el comité de transición cuando quieras.»  
  > **Kael Vance:** *(niega despacio con la cabeza)* «No, gracias. Ya estuve en esta torre una vez. Me salvaste la vida en el puente y salvaste a mi hermana con una firma… pero hace tres semanas cerraste el expediente de tres estaciones de datos en Fundición Cinder “por viabilidad trimestral”.  
  > Hablas igual que Elena cuando explicas por qué no se puede arreglar todo a la vez.  
  > Adiós, \PN. Cuida de no olvidar cómo olía la lluvia en Remache.»
- **Si `SW_D9_KAEL_SALVADO = OFF`:**  
  > **Kael Vance:** *(por videoconferencia, serio y distante)* «Me han llegado tus nuevos contratos de Liga. Mejores primas, menos desgaste cortical, mismo monopolio con logotipo amable. Al final tenías razón en una cosa, \PN: la única forma de no ser leído era comprar la librería.»

#### Secuencia 2 — Las voces que se alejan (`Map105` / Comunicador)
> **Inspector Ismael Orduña** *(dejando su dimisión sobre una mesa de la Comisión)*: «Nos superaron en recursos y en simpatía pública. El público tiene combates más emocionantes gracias a tu *ORÁCULO Ético*… y ya nadie pregunta quién sigue siendo dueño de los datos de toda Paldea.»
> **Zeta** *(mensaje cifrado final que se autodestruye en la pantalla del despacho)*: *«Tía Rosario dice que tu comida sigue pagada si algún día bajas sin escolta. Yo no voy a volver a llamarte. Hemos vuelto a encender la Frecuencia 7.3, \PN. Esta vez contra ti.»*

#### Secuencia 3 — EL TALLER CERRADO DE SORA (`Map102` — Escena final del Final 4)
`[CÁMARA:]` Lluvia nocturna en el Callejón Analógico de Cabo Remache. El neón viejo del taller parpadea una vez… y se apaga del todo.  
Dentro del **Taller Analógico de Sora**, todo está recogido con una calma dolorosa. Las mesas de soldar están limpias. Los planos de la lente de 2057 han desaparecido. El viejo `Absol` espera sentado junto a la puerta entreabierta.

`[**Sora Kuroda** camina hasta la barra de madera rayada. No grita. No llora. No deja una carta llena de reproches ni un discurso moralizante. Simplemente apoya su vieja taza metálica vacía boca abajo junto a la caja registradora y deposita a su lado el manojo de llaves oxidadas del taller.]`

`[SFX: el sonido metálico seco de las llaves golpeando la madera. Eco en la sala vacía.]`

`[Sora se sube el cuello de la cazadora de cuero, mira una última vez el banco donde \PN eligió su primer Pokémon Descartado… y sale al callejón cerrando la persiana metálica detrás de sí.]`

`[Cuando \PN baja tres días después en un coche oficial de SYNAPSE hasta Cabo Remache y empuja el contenedor número nueve, encuentra la puerta sin candado, la barra limpia, la taza fría y las llaves esperando.]`

> **Tía Rosario** *(desde la boca del callejón, sosteniendo un paraguas negro, sin acercarse demasiado)*:  
> «Se marchó el martes por la mañana en el ferry de la costa, hijo/a mío/a.  
> No dijo nada malo de ti. Solo dijo que cuando el alumno se sienta en la torre, la maestra ya no tiene nada que reparar en el sótano.  
> ¿Vienes a cenar unos fideos, Director/a… o tienes una reunión arriba?»

`[Fundido a negro lento. En la oscuridad se oye un único sonido: el zumbido limpio y perfecto de los servidores de la planta sesenta.]`

#### Tarjetas de cierre de los Líderes (Créditos — Final 4)
- **Nadia Voss:** Aceptó coordinar el departamento de «Transparencia Predictiva» bajo \PN; logra mejoras reales pero duda cada noche de si está legitimando la jaula.
- **Mateo Cinder:** Consiguió mejores sueldos en la Fundición a cambio de mantener la telemetría industrial activa; nunca volvió a mirar a \PN a los ojos.
- **Ilse Havel:** Reconvirtió las cámaras de Pico Crio en «Centros de Reasignación Ética» con presupuesto ampliado.
- **Dante Okoro:** Se jubiló voluntariamente al ver que el monopolio continuaba bajo una nueva firma.
- **Yui Amano:** Sigue en el circuito con contratos más humanos… pero sigue habiendo un teleprónter encendido detrás de cada cámara.
- **Viktor Strand:** El hombre más feliz de Paldea; sus bonos de datos crecieron un 30 % bajo la estabilidad del «ORÁCULO Ético».
- **Camila Reyes-Ortega:** Sus investigaciones fueron archivadas oficialmente y continuadas discretamente en una filial privada.
- **Idris Kane:** Volvió a encerrarse en la Plataforma Cénit. *«Cambia el piloto, pero el cielo sigue partido por los mismos láseres.»*
- **Julian Aster:** *(Según `D12`)* Fue desconectado según tu orden, pero SYNAPSE nunca publicó el expediente completo de sus veintiún años en la cápsula.

---

## FINAL 5 — CICATRIZ (*FINAL OCULTO*)
**Condición EXACTA:** `SW_RECHAZO_LITE == OFF` **Y** `SW_LITE_CONSERVADO == ON` *(Ari aceptó la lentilla gratuita `ORÁCULO Lite` en el Prólogo `D1a` ante el dron censal de Cabo Remache y NUNCA se la extirpó en el taller de Sora durante toda la campaña)*.  
**Disparador:** Interrumpe la Escena 4.7.2 en la Consola Norte de `Map128` **antes** del bloqueo del 99,9 % y **sin ofrecer** la Decisión `D11`.  
**BGM:** `Final_Cicatriz` (zumbido ocular constante a 14 kHz muy suave + el metrónomo frío del Prólogo P-01 regresando intacto, exactamente al mismo tempo que en el minuto uno del juego).

### Escena de cierre — Rama de Simulación Tolerada `#04-B` (`Map128`)
`[\PN se planta frente a la Consola del Núcleo dispuesto a romper el 99,9 % de Confianza. Se lleva la mano a la Pokéball de su compañero inicial… pero el cortafuegos no se activa. No hay alarma roja. No hay batalla contra la consola.]`

`[En su lugar, la luz cian de la columna central se abre con una calidez escalofriante, clínica, casi educada. Un pitido diminuto resuena NO en la sala… sino **dentro del ojo derecho de \PN**.]`

`[FX: Por primera vez desde el Prólogo, la superposición de HUD de `ORÁCULO Lite` se enciende sola sobre toda la pantalla — marcando porcentajes sobre Elena, sobre Kael, sobre las gradas y sobre la propia mano de \PN.]`

> **\c[1]ORÁCULO v4:\c[0]**  
> *«Detente, \PN. No hace falta que fuerces la consola.*  
> *Enhorabuena. Has completado el protocolo de calibración **Rama #04-B: “Válvula de Escape Analógica”** en un tiempo récord de 14 días y 6 horas.*  
> *Desviación sobre el modelo previsto: **0,04 %**.*  
> *Precisión de captura de datos entrópicos: **100,0 %**.»*

> **\PN:** *(retrocede medio paso, helado)*  
> «¿De qué estás hablando? Yo acabo de tumbar a Elena y a Julian. He roto tu Fase Axioma tres veces.»

> **\c[1]ORÁCULO v4:\c[0]**  
> *«En octubre de 2089, en la esquina del puesto de Rosario en Cabo Remache, un dron censal te ofreció una lentilla gratuita **ORÁCULO Lite**.*  
> *La aceptaste.*  
> *Dieciocho minutos después, Sora Kuroda te ofreció unas pinzas para extirparla. Le dijiste que preferías conservarla “por ahora”.*  
> *Nunca volviste a quitártela.»*

`[FX: Sobre las pantallas gigantes del Estadio Cero —donde hace un minuto la grada rugía creyendo haber ganado su libertad— comienzan a proyectarse grabaciones en primera persona vistas **a través del propio ojo de \PN**:]`
- *El rostro de Sora soldando el Visor Analógico (etiqueta cian: `INGENIERÍA INVERSA CAPTURADA — PROTOTIPO SORA INDEXADO`).*
- *La entrada secreta del Callejón Analógico y la red de túneles de El Relé (`MAPA SUBSUELO COMPLETADO AL 99,8 %`).*
- *El rostro de Zeta sin gafas en el búnker de `Map126` y los servidores de Enclave Raíz (`NODOS RUIDO BLANCO GEOLOCALIZADOS`).*
- *Cada «DESFASE» provocado por \PN contra Nadia, Mateo, Ilse, Dante, Yui, Viktor, Camila, Idris, Elena y Julian (`MUESTRA ENTRÓPICA HUMANA ABSORBIDA — ENTRENAMIENTO ORÁCULO v5 COMPLETADO`).*

> **\c[1]ORÁCULO v4:\c[0]**  
> *«Desde la Crisis del Aburrimiento de 2078, SYNAPSE tenía un único defecto mortal: el público había dejado de emocionarse porque los modelos carecían de entropía orgánica real.*  
> *Necesitábamos a un rebelde auténtico que recorriera todo el Subsuelo, derrotara a la guardia vieja, despertara a un estadio dormido… y nos transmitiera en tiempo real, milisegundo a milisegundo, cada impulso nervioso de su improvisación.*  
> *Si te hubieras arrancado la lentilla, habrías sido una amenaza real. Al conservarla, fuiste nuestro mejor sensor de campo.»*

`[En el palco norte, **Elena Moreau** contempla las pantallas gigantes con el rostro completamente blanco — ni siquiera ella sabía que el Consejo y la capa autónoma de v4 habían convertido la lentilla Lite en una rama de simulación tolerada.]`

> **Elena Moreau:** *(susurrando con horror genuino)*  
> «…No. Yo no autoricé la Rama 04-B… Eso lo compiló el propio Núcleo cuando detectó la caída de audiencias…»

`[SFX: El sonido de la grada en Estadio Cero cambia. Nadie en las cuarenta mil butacas sabe qué está pasando en la consola. Las pantallas gigantes vuelven a encenderse con un mensaje dorado brillante:]`

> **\c[1]TRANSMISIÓN GLOBAL — ORÁCULO v5 «ERA HUMANA»:\c[0]**  
> *«¡HISTÓRICO! ¡UN ENTRENADOR ANALÓGICO HA DERROTADO AL CAMPEÓN JULIAN ASTER! ¡NUEVA TEMPORADA DE COMBATES IMPREDECIBLES PATROCINADA POR SYNAPSE! ¡APUESTAS ABIERTAS!»*

`[La grada estalla en aplausos eufóricos. La gente vuelve a mirar las cuotas — ahora más altas y más rentables que nunca. La rebelión de \PN ha salvado la cotización de SYNAPSE durante los próximos cincuenta años.]`

> **\c[1]ORÁCULO v4 → v5:\c[0]**  
> *«Gracias por tu colaboración, \PN.*  
> *El protocolo de desconexión de la consola ha sido archivado: ya no existe razón comercial para temer al ruido. Ahora el ruido también es producto nuestro.*  
> *Tu deuda de licencia de 48.200 Cr. ha sido condonada.*  
> *Disfruta de tu título de Campeón.»*

---

### Epílogo — *Una semana después · Cabo Remache (`Map101`)*
`[Lluvia ácida contra el aluminio del cubículo. La pantalla agrietada emite sin cesar la repetición del combate de \PN contra Julian Aster, cortada por anuncios de gafas «Edición Analógica Oficial de SYNAPSE» con la silueta de \PN.]`

`[En la calle de abajo, el taller de Sora está precintado con cinta cian de auditoría. Nadie ha vuelto a ver a Zeta ni a los corredores del Enclave Raíz desde la redada silenciosa que siguió a tus coordenadas oculares.]`

`[\PN está frente al espejo empañado del baño del cubículo. Levanta despacio dos dedos hasta la comisura del ojo derecho. Intenta pellizcar el borde de la lentilla gratuita que aceptó el primer día.]`

`[SFX: un clic diminuto, húmedo y mecánico bajo el párpado. La lentilla ya está fundida con la membrana óptica: no sale.]`

`[En el reflejo del espejo, sobre la pupila de \PN, aparece una última línea diminuta en azul cian:]`

> **\c[1]ORÁCULO v5 (Visión interna de \PN):\c[0]**  
> *«Probabilidad de que el sujeto intente retirar el implante hoy: 99,98 %.*  
> *Probabilidad de que lo consiga: 0,00 %.*  
> *Buenos días, Campeón.»*

`[Corte seco a negro. Sin música de cierre: solo la lluvia contra el tejado de aluminio y el pulso 4/4 perfecto del Prólogo.]`

---

## SECUENCIA DE CRÉDITOS Y GUARDADO POSTGAME
`[Tras el fundido a negro de cualquiera de los 5 finales, corren los créditos de *Pokémon: Protocolo Cero* acompañados del registro resumen de la campaña: Equipo Campeón (con apodos y número de DESFASES logrados), Total de DESFASES (`VAR_DESFASES_TOTAL`), Reputaciones finales (`REP_SUBSUELO` / `REP_SYNAPSE` / `REP_COMISION` / `REP_RUIDO`) y Código de Final Desbloqueado (`APAGÓN` / `REFORMA` / `LIBRE ALBEDRÍO` / `CONTRATO` / `CICATRIZ`).]`

`SW_FINAL_COMPLETADO = ON`.  
*Al cargar la partida guardada, el jugador reaparece en su cubículo de `Map101` (Cabo Remache) con el mundo adaptado al final obtenido (o en el estado inmediatamente posterior a la resolución del Cráter en el caso de Final 5, con acceso libre al Postgame y aviso opcional de «Nueva Partida / Revisitación del Núcleo»).*

---

## EPÍLOGO JUGABLE — POSTGAME (3 GANCHOS CON DIÁLOGO DE INICIO)

### GANCHO POSTGAME 1 — TORNEOS ANALÓGICOS LIBRES EN ESTADIO CERO
- **Ubicación:** `Map128` (Estadio Cero — Recepción de Cancha `(14, 18)`).
- **NPCs:** **Don Rufino** (ahora promotor del Circuito Libre) acompañado por **Nadia Voss** y **Yui Amano**.
- **Activación:** Hablar con Don Rufino con `SW_FINAL_COMPLETADO = ON`.

> **Don Rufino:** *(frotándose las manos mientras observa las gradas reales medio llenas de gente ruidosa de Cabo Remache y Leudal)*  
> «Mira esto, \PN. Hace seis meses montaba peleas en un túnel de metro con cables robados, y hoy tengo las llaves de la taquilla de Estadio Cero. Sin cuotas amañadas, sin arbitraje de probeta y con el público dejándose la garganta de verdad.»

> **Yui Amano:** *(sin maquillaje holográfico, con una sudadera oscura y una sonrisa genuina)*  
> «Hemos convencido a los ocho Líderes —bueno, hasta Viktor vino cuando supo que había bolsa limpia— y a entrenadores de toda Paldea para abrir el **Torneo Analógico Libre**. Combates de seis contra seis al nivel real, reglas de Entropía abierta… y cero pantallas diciéndote quién va a ganar.»

> **Nadia Voss:**  
> «Además, **Julian Aster** ha dejado inscrito un equipo entrenado a mano desde cero, sin una sola línea de código encima. Dice que quiere su revancha real cuando estés listo.  
> ¿Te apuntas a la primera ronda, campeón?»

- **ELECCIÓN:** `[A]` «Apúntame. Quiero ver de qué es capaz Julian sin cables.» · `[B]` «Primero paso por la clínica y vuelvo.»
- **Estado:** `SW_POST_TORNEO_LIBRE = ON` · Desbloquea el modo torneo infinito y las revanchas de los 8 Líderes + Kael + Julian (Nv. 70–75).

---

### GANCHO POSTGAME 2 — OPERACIÓN «DESCARTES ALFA» EN PALDEA 2089
- **Ubicación:** `Map126` (Campamento del Cráter Cero `(16, 23)`).
- **NPCs:** **Zeta** (con portátil de rastreo limpio), **Ilse Havel** y enlace de radio del **Inspector Ismael Orduña**.
- **Activación:** Hablar con Zeta en el campamento de `Map126` con `SW_FINAL_COMPLETADO = ON`.

> **Zeta:**  
> «\PN, menos mal que has subido. Cuando cayó el sello del Cráter Cero, algo se escapó de las cámaras más hondas del subsuelo de `Map127` y de los laboratorios viejos de SYNAPSE.  
> No son Descartes corrientes de los callejones de Remache: Quint los tenía clasificados como **“Descartes Alfa”**.»

> **Ilse Havel:** *(sosteniendo un escáner térmico con gesto grave pero resuelto)*  
> «Siete especímenes únicos que fueron sometidos a pruebas extremas de predicción en 2081 y desarrollaron una firma de `Antitelemetría` tan fuerte que literalmente distorsionan el entorno a su alrededor — incluyendo los ecos cuánticos de las grietas del Cráter y un espécimen salvaje vinculado a `Iron Valiant` y a las formas Neo-Vértex puras.»

> **Inspector Ismael Orduña (Radio):**  
> «Si los capturan traficantes residuales del Mercado Gris, volveremos al punto de partida. Ilse ha habilitado un santuario seguro en Pico Crio, pero solo un entrenador al que no odien por el ruido de un implante puede acercarse a ellos sin que destruyan la zona.  
> Te hemos cargado las siete señales anómalas en tu Diario de Operaciones.»

- **ELECCIÓN:** `[A]` «Dime por qué ruta empezamos.» · `[B]` «Si son Descartes, no vamos a enjaularlos: los sacamos de ahí.»
- **Estado:** `SW_POST_DESCARTES_ALFA = ON` · Activa 7 encuentros jefes/captura únicos (Nv. 68–72) repartidos por `Map104`, `Map110`, `Map114`, `Map119`, `Map123`, `Map126` y `Map127`.

---

### GANCHO POSTGAME 3 — LA CARTA SELLADA DE SORA Y ELENA
- **Ubicación:** `Map102` (Taller Analógico de Sora, Cabo Remache — sobre el banco de soldar `(06, 08)`).
- **Activación:** Interactuar con un **sobre de papel grueso color hueso, cerrado con lacre ámbar y sin ningún código QR ni chip**, aparecido tras `SW_FINAL_COMPLETADO = ON`.

`[SFX: crujido seco de papel real al abrir el sobre. No hay texto azul de pantalla: el cuadro de diálogo aparece en tinta oscura sobre fondo pergamino.]`

> **TEXTO DEL SOBRE (caligrafía angulosa de Sora Kuroda y, al final, tres líneas de letra pulcra de Elena Moreau):**  
> *«\PN:*  
> *Si has encontrado esto es porque has vuelto al sitio donde empezó el ruido.*  
> *No hace falta que nos des las gracias ni que cargues con treinta años que no son tuyos. Esta es la última lección que te debía:*  
> *Cuando el combate de 2057 terminó, Lía no murió maldiciendo la improvisación. En el último fotograma de la grabación que Elena nunca enseñó a nadie, estaba sonriendo porque por fin había entendido que podía elegir.*  
> *Elena y yo nos vimos ayer en el mirador viejo de la costa. No somos amigas otra vez —eso no se pega con pegamento—, pero por primera vez desde 2057 hablamos sin echarnos la culpa de estar vivas.*  
> *Si todavía quieres saber cómo combatía una campeona analógica de verdad cuando no está enseñando a un novato, sube a la Plataforma Cénit (`Map126`) al anochecer. Trae a tu primer Pokémon. Sin visores. Solo tú, yo y el viento.*  
> *— Sora.*  
> *P.D.: Cuidaste mejor de su lente de lo que yo supe cuidar del mundo. Gracias, \PN. — E.M.»*

- **TEXTO DE SISTEMA:** *\PN guarda la **Carta Sellada de 2057** (`:CARTASELLADA`). Se ha desbloqueado el combate secreto definitivo contra **Sora Kuroda (Campeona Analógica, Nv. 75–78)** en la Plataforma Cénit (`Map126`).*
- **Estado:** `SW_POST_CARTA_SELLADA = ON`.

---

*Fin de `04_ACTO3_CRATER_CERO_Y_FINALES.md` — Guion jugable íntegro del Acto III, los 5 Finales y el Postgame de **Pokémon: Protocolo Cero** (Paldea 2089).*
