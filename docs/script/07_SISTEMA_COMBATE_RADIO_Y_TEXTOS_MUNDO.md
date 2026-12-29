# 07 — SISTEMA DE COMBATE, TELEMETRÍA ORÁCULO, RADIO/TV, VÍNCULO Y POKÉDEX (PALDEA 2089)

> **Proyecto:** *Pokémon: Protocolo Cero* (**La Base de Sky v1.3.2** / Pokémon Essentials v21.1)  
> **Público y tono:** Adulto (+16), cyberpunk ibérico seco, literario, sobrio y sin condescendencia. Español de España.  
> **Contrato técnico verificado:** [`001_Config.rb`](../../LA%20BASE%20DE%20SKY/Plugins/ProtocoloCero/001_Config.rb) · [`002_OracleState.rb`](../../LA%20BASE%20DE%20SKY/Plugins/ProtocoloCero/002_OracleState.rb) · [`005_BattleUI_Telemetry.rb`](../../LA%20BASE%20DE%20SKY/Plugins/ProtocoloCero/005_BattleUI_Telemetry.rb) · [`008_BossCinematics.rb`](../../LA%20BASE%20DE%20SKY/Plugins/ProtocoloCero/008_BossCinematics.rb) · [`009_LinkCableAndDescarte.rb`](../../LA%20BASE%20DE%20SKY/Plugins/ProtocoloCero/009_LinkCableAndDescarte.rb) · [`010_AlwaysPokevialAndFly.rb`](../../LA%20BASE%20DE%20SKY/Plugins/ProtocoloCero/010_AlwaysPokevialAndFly.rb)  
> **Documentos de referencia:** [`GDD.md`](../design/GDD.md) · [`CHARACTERS_AND_FACTIONS.md`](../design/CHARACTERS_AND_FACTIONS.md) · [`WORLD_LORE.md`](../design/WORLD_LORE.md) · [`PALDEA_2089_MASTER_ATLAS.md`](../world/PALDEA_2089_MASTER_ATLAS.md)

---

## 0. Convenciones de Implementación en Essentials v21.1

- `\PN`: nombre del jugador (por defecto **Ari**).
- Códigos de color sugeridos para `pbMessage` / `battle.pbDisplay`: `\c[1]` cian (ORÁCULO / SYNAPSE), `\c[2]` rojo (alerta / error de modelo), `\c[6]` ámbar (Visor Analógico / Subsuelo / Ruido Blanco), `\c[0]` texto estándar.
- Longitud de cuadro: todos los diálogos de combate están divididos para caber en `≤ 3` líneas por ventana (`512×384`, PC y Android `mkxp-z`).
- Hitos soportados nativamente por `ProtocoloCero::BossCinematics`: `:battle_start`, `:low_confidence` (`< 40%`), `:desync_start`, `:last_pokemon`, más `LoseText` en `PBS/trainers_protocolo_cero.txt` y el hook propuesto `:player_defeat` para cuando Ari cae en combate.

---

## 1. Guión Completo de Combate de los 12 Jefes (15 Encuentros)

### 1.1 Matriz Técnica de Jefes y Combates Especiales

| ID | Jefe / Encuentro | Clave `BOSS_SCRIPTS` (`[TrainerType, Name, Version]`) | Mapa (`PALDEA_2089_MASTER_ATLAS`) | Confianza Base (`VAR 204`) | Efecto `DESFASE` |
| :-: | :--- | :--- | :--- | :---: | :--- |
| **J1** | **Nadia Voss** *(Líder 1 — Nodo)* | `[:LIDER_ORACULO, "Nadia"]` | `Map108` Estadio Oficial de Neo-Mesagosa | `70%` | `:nadia_blackout` *(apaga Campo Eléctrico)* |
| **J2** | **Mateo «Vulcano» Cinder** *(Líder 2 — Fundición)* | `[:LIDER_ORACULO, "Mateo"]` | `Map112` Estadio de la Forja | `75%` | `:mateo_sprinklers` *(apaga Sol / Sol Abrasador)* |
| **J3** | **Yui Amano («Lyra»)** *(Líder 3 — Espejismo)* | `[:LIDER_ORACULO, "Yui"]` | `Map116` Estudio Holográfico | `80%` | `:yui_stage_flicker` *(corta los focos holográficos y limpia pantallas)* |
| **J4** | **Ilse «Crio» Havel** *(Líder 4 — Criogénesis)* | `[:LIDER_ORACULO, "Ilse"]` | `Map121` Cámara Criogénica | `80%` | `:ilse_thaw_surge` *(detiene el Granizo / Nieve 2 turnos)* |
| **J5** | **Dante Okoro** *(Líder 5 — Veredicto)* | `[:LIDER_ORACULO, "Dante"]` | Tribunal del Circuito *(Neo-Mesagosa)* | `82%` | `:dante_gavel_override` *(suspende la penalización de Contramedida)* |
| **J6** | **Viktor Strand** *(Líder 6 — Mercado)* | `[:LIDER_ORACULO, "Viktor"]` | Mercado Gris *(Subsuelo de Neo-Mesagosa)* | `85%` | `:viktor_ticker_crash` *(fuerza pérdida de objeto temporal / glitch de cuotas)* |
| **J7** | **Camila «Raíz» Reyes-Ortega** *(Líder 7 — Genoma)* | `[:LIDER_ORACULO, "Camila"]` | `Map125` Invernadero del Consejo Analógico | `88%` | `:camila_pollen_noise` *(desactiva Campo de Hierba o disipa niebla)* |
| **J8** | **Idris Kane** *(Líder 8 — Cénit)* | `[:LIDER_ORACULO, "Idris"]` | Torre Cénit *(Helipuerto Superior)* | `90%` | `:idris_turbulence` *(disipa Viento Afín rival)* |
| **J9A** | **Kael Vance I** *(Acto I — Cabo Remache)* | `[:RIVAL_ORACULO, "Kael"]` | `Map100` Cabo Remache *(Salida Norte)* | `55%` | Tutorial de primer DESFASE en vivo |
| **J9B** | **Kael Vance II** *(Acto I — Plaza SYNAPSE)* | `[:RIVAL_ORACULO, "Kael", 1]` | `Map105` Neo-Mesagosa *(Escalinata)* | `72%` | Sobrecarga leve de visor v4 |
| **J9C** | **Kael Vance III** *(Acto II — Cañón / Semifinal)* | `[:RIVAL_ORACULO, "Kael", 2]` | `Map110` Cañón de Cobre / Estadio Cero | `84%` | Micro-laguno mnésico en implante v4 |
| **J9D** | **Kael Vance IV** *(Acto III — Cráter `D9`)* | `[:RIVAL_ORACULO, "Kael", 3]` | `Map126` Acceso al Cráter Cero | `92%` | Desconexión parcial de nudging v4 |
| **J10** | **Elena Moreau** *(Directora de Operaciones)* | `[:DIRECTOR_SYNAPSE, "Elena"]` | `Map127` Cráter Cero — Núcleo de ORÁCULO | `94%` | `:elena_core_shudder` *(baja +10% extra de Confianza al recuperar)* |
| **J11** | **Julian Aster** *(Campeón Algorítmico)* | `[:CAMPEON_ALGORITMICO, "Julian"]` | `Map128` Estadio Cero | `98%` | `:julian_axiom_fracture` *(3 DESFASES rompen *Fase Axioma* → *Fase Humana*)* |
| **J12** | **Núcleo ORÁCULO v4** *(Defensa Autónoma)* | `[:NUCLEO_ORACULO, "ORACULO_V4"]` | `Map127` Cráter Cero — Núcleo Central | `99%` | `:core_firewall_breach` *(desactiva cortafuegos de predicción)* |

*(Nota de compatibilidad: `[:CORREDOR_ANALOGICO, "Bruno"]` —Bruno «Mandíbula» Kessler, final de la Copa Cortocircuito con `:pirate_chip` en `008_BossCinematics.rb`— mantiene íntegros sus textos ya compilados en Ruby. En sincronización con `00_BIBLIA_NARRATIVA_Y_DECISIONES.md` y `03_ACTO2_CRIO_RAIZ_Y_TRIBUNAL.md`, el orden canónico de insignias es **1. Nadia, 2. Mateo, 3. Ilse, 4. Dante, 5. Yui, 6. Viktor, 7. Camila, 8. Idris** —siendo opcional visitar Leudal Neón/`Map116` antes o después de Pico Crio/`Map121`—, y los efectos de arena `:ilse_thaw_surge` / `:ilse_cryo_purge` y `:dante_gavel_override` / `:dante_stenographer_raw` pueden mapearse como alias equivalentes en `008_BossCinematics.rb`.)*

---

### 1.2 Guión Detallado por Jefe

#### J1. Nadia Voss — *La Estratega de Datos* (Líder 1 · `Map108`)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]Nadia:\c[0] Bienvenido a Nodo-7, \PN. Las pantallas no están aquí para intimidarte: están para que ninguno de nuestros Pokémon sufra un golpe innecesario. Siguiente turno: usarás un ataque directo. Probabilidad del 70 %.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v3 · NODO-7]\c[0] Enlace biométrico limpio. Confianza inicial: 70 %. Margen de lesión proyectado: 2,1 %.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[1]Nadia:\c[0] El modelo diverge... 38 %... 31 %. No estás respondiendo al incentivo de daño. ¿Qué clase de datos estás metiendo en la pista?»
- **Activación de DESFASE (`:desync_start` + `:nadia_blackout`):**  
  «\c[1]Nadia:\c[0] ...Silencio. Dos turnos de silencio en la sien. No recordaba cuánto asusta no saber el siguiente paso... ni lo vivo que se siente el aire.»  
  *(Sistema: `[NODO-7] Sobrecarga en los racks: el Campo Eléctrico se ha apagado.`)*
- **Último Pokémon / As (`:last_pokemon` — `MAGNETON`):**  
  «\c[1]Nadia:\c[0] Bien. Si los números no bastan, te enseñaré por qué llegué a Líder antes de que existiera la versión tres.»
- **Al caer derrotada (`LoseText` + cierre en pista):**  
  *`LoseText`*: «Impresionante... Has provocado un desfase real en un modelo calibrado al 99,4 %. Aquí tienes tu credencial del Primer Circuito.»  
  *Post-combate inmediato*: «\c[1]Nadia:\c[0] Mi hermano sobrevivió en Ciudad Brasa porque un médico calculó mal una ruta de evacuación y llegó antes que la ambulancia. Supongo que a veces el error también salva.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[1]Nadia:\c[0] Tus Pokémon no han sufrido lesiones graves; me aseguré de cerrar el ángulo a tiempo. No te avergüences: el visor no te hace cobarde, solo te evita golpes absurdos. Cuando quieras volver a intentarlo, limpia tu patrón.»

---

#### J2. Mateo «Vulcano» Cinder — *El Optimizador Térmico* (Líder 2 · `Map112`)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[6]Mateo:\c[0] Veinte años bajando a estas calderas, chaval. ORÁCULO salvó a media cuadrilla de morir abrasada... y echó a la otra media por ineficiente. No me pidas que odie lo que paga el pan. Aguanta el calor.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v3 · FUNDICIÓN CINDER]\c[0] Estrés térmico ambiental detectado. Confianza inicial: 75 %. Predicción de desgaste rápido.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[6]Mateo:\c[0] Los sensores del alto horno están bailando... No te ajustas a ninguna curva de la fundición. Me gusta.»
- **Activación de DESFASE (`:desync_start` + `:mateo_sprinklers`):**  
  «\c[6]Mateo:\c[0] ¡Ja! Has hecho saltar los aspersores de seguridad del techo. Hacía años que nadie me mojaba la arena ni me dejaba sordo el auricular.»  
  *(Sistema: `[FUNDICIÓN] Aspersores de emergencia activados: el calor extremo cede.`)*
- **Último Pokémon / As (`:last_pokemon` — `ARCANINE` / `TORKOAL` «Chimenea»):**  
  «\c[6]Mateo:\c[0] Si caes ahora, nadie en el sindicato te culpará. Si aguantas este último envite... tendré que escuchar lo que habéis traído desde Remache.»
- **Al caer derrotado (`LoseText` + cierre en pista):**  
  *`LoseText`*: «¡Brutal! Has aguantado la presión máxima del modelo térmico sin retroceder. Toma la credencial del Segundo Circuito.»  
  *Post-combate inmediato*: «\c[6]Mateo:\c[0] Huele a vapor y a hierro mojado, como antes de que pusieran cámaras en los vestuarios. Baja luego a los barracones; hay cosas que no se dicen delante de un micrófono de SYNAPSE.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[6]Mateo:\c[0] Sienta a tus bichos junto al conducto frío y bebe agua con sal. El horno no perdona a quien entra sin margen, tengas visor o no. Descansa y vuelve mañana.»

---

#### J3. Yui Amano («Lyra») — *La Pronosticadora* (Líder 3 · `Map116`)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]Yui:\c[0] ¡Hola a los tres millones de conectados en Leudal! El pronóstico de esta noche da un 80 % a mi sonrisa y un 20 % a las lágrimas... *(susurro fuera de micro)* No me falles ahora, \PN. Rómpeme el guion en directo.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v3 · ESTUDIO HOLOGRÁFICO]\c[0] Audiencia sintética sincronizada. Confianza inicial: 80 %. Guion de emisión bloqueado.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[1]Yui:\c[0] El teleprompter de mi lentilla se ha congelado en rojo... No me está dictando qué decir. Qué raro suena mi propia voz.»
- **Activación de DESFASE (`:desync_start` + `:yui_stage_flicker`):**  
  «\c[1]Yui:\c[0] ¡Se han ido los focos! ¡Mirad las cámaras: no hay filtro, no hay retardo! ¡Por fin estoy aquí de verdad y nadie me está editando!»  
  *(Sistema: `[ESTUDIO] Proyección de audiencia interrumpida: las pantallas protectoras pierden calibración.`)*
- **Último Pokémon / As (`:last_pokemon` — `GARDEVOIR` / `SYLVEON`):**  
  «\c[1]Yui:\c[0] Los directivos me cortarán la señal en diez segundos. Así que dame todo lo que tengas antes de que vuelva el logotipo.»
- **Al caer derrotada (`LoseText` + cierre en pista):**  
  *`LoseText`*: «Se acabó la emisión perfecta... Qué alivio. La Insignia Espejismo es tuya, \PN. Gracias por mirarme a mí y no al holograma.»  
  *Post-combate inmediato*: «\c[1]Yui:\c[0] Mañana dirán que fue un fallo técnico del plató. Pero tres millones de personas acaban de ver que la chica de los anuncios también sangra en la nota.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[1]Yui:\c[0] Lo siento... De verdad que lo siento. El estudio ya está editando el resumen para que parezcas una cifra más. Por favor, descansa en el Cyber-Café y vuelve antes de que me cambien la cara.»

---

#### J4. Ilse «Crio» Havel — *La Criogenista* (Líder 4 · `Map121`)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]Ilse:\c[0] Aquí abajo la temperatura no oscila, ni los músculos tiemblan, ni nadie muere de una infección mal tratada. Si no se mueven, no sufren. ¿Por qué insistes en traer ruido a la única sala en paz de Paldea?»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v3 · CÁMARA CRIOGÉNICA]\c[0] Estabilidad térmica -18 °C. Confianza inicial: 80 %. Baja variabilidad cinética.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[1]Ilse:\c[0] Estás calentando la pista demasiado rápido... Tus cambios no figuran en los registros de estasis.»
- **Activación de DESFASE (`:desync_start` + `:ilse_thaw_surge`):**  
  «\c[1]Ilse:\c[0] ¡Las válvulas de nitrógeno! ¡Has desincronizado el ciclo de refrigeración! Si la cámara entra en deshielo, todo lo que guardé... volverá a doler.»  
  *(Sistema: `[CRIOGENIA] Flujo térmico invertido: la nevada en pista se disipa durante 2 turnos.`)*
- **Último Pokémon / As (`:last_pokemon` — `LAPRAS`):**  
  «\c[1]Ilse:\c[0] Perdí a mi primer compañero esperando una cura que nunca llegó. No me pidas que abra las cápsulas si no eres capaz de demostrar que el mundo de fuera merece estar despierto.»
- **Al caer derrotada (`LoseText` + cierre en pista):**  
  *`LoseText`*: «El hielo cede... Supongo que proteger algo hasta convertirlo en estatua es otra forma de matarlo. Toma la Insignia Criogénesis.»  
  *Post-combate inmediato*: «\c[1]Ilse:\c[0] Las cápsulas laterales tienen cierre manual. El «Archivo 9» lleva tres años golpeando el vidrio cuando cree que nadie lo oye. Haz lo que yo no tuve valor de hacer.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[1]Ilse:\c[0] Quédate quieto un minuto. El frío entumece las heridas y la cabeza deja de hacer preguntas. Cuando estés listo para soportar el mundo sin anestesia, vuelve a cruzar la pista.»

---

#### J5. Dante Okoro — *El Árbitro* (Líder 5 · Tribunal del Circuito)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]Dante:\c[0] Hace veinte años impartía justicia con un silbato de latón. Hoy arbitro sentencias que ya vienen escritas desde Torre Zafiro. Las normas no son justas, \PN, pero son el único suelo que nos impide caer al vacío. En guardia.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v3 · TRIBUNAL DEL CIRCUITO]\c[0] Protocolo reglamentario estricto. Confianza inicial: 82 %. Penalización por repetición activa.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[1]Dante:\c[0] Has encontrado un hueco en el reglamento donde no llega la jurisprudencia de SYNAPSE. Llevaba diez años esperando ver algo así.»
- **Activación de DESFASE (`:desync_start` + `:dante_gavel_override`):**  
  «\c[1]Dante:\c[0] Fallo de acta electrónica. Según el artículo cuatro de la Liga Clásica, cuando el árbitro pierde lectura, prevalece el criterio humano en pista.»  
  *(Sistema: `[TRIBUNAL] Registro automático suspendido: las Contramedidas quedan anuladas temporalmente.`)*
- **Último Pokémon / As (`:last_pokemon` — `SNORLAX` / `URSARING`):**  
  «\c[1]Dante:\c[0] Mi pensión y mi historial están en juego en este último asalto. Si quieres mi firma contra la corporación, tendrás que tumbar el mazo.»
- **Al caer derrotado (`LoseText` + cierre en pista):**  
  *`LoseText`*: «Se levanta la sesión. Has ganado en ley y en barro. Aquí tienes la Insignia Veredicto.»  
  *Post-combate inmediato*: «\c[1]Dante:\c[0] Cuando mi nombre deje de figurar en la nómina del Circuito, nadie volverá a llamarme Señoría. Pero al menos mañana podré mirarme en el espejo sin bajar la vista.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[1]Dante:\c[0] El acta marca derrota técnica, sin agravantes ni sanciones. Un buen litigante no rompe el estrado el primer día; estudia dónde flaquea el cimiento y vuelve a apelar.»

---

#### J6. Viktor Strand — *El Corredor de Datos* (Líder 6 · Mercado Gris)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[6]Viktor:\c[0] No me mires con esa cara moralista, \PN. Tú y yo sabemos que hasta el aire del Subsuelo cotiza a fin de mes. Hoy juego en serio porque la cuota a tu favor está demasiado barata. Todo es un activo; veamos cuánto vale el tuyo.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v3 · MERCADO GRIS]\c[0] Flujo de apuestas fantasma en alza. Confianza inicial: 85 %. Optimización de margen activa.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[6]Viktor:\c[0] Qué hermoso desastre. Acabas de hundir tres fondos de inversión en directo. Sigue así y me arruinas con estilo.»
- **Activación de DESFASE (`:desync_start` + `:viktor_ticker_crash`):**  
  «\c[6]Viktor:\c[0] ¡Se ha colgado el panel de cotizaciones! Qué ruido más caro tienes, chaval... Vamos a pelear a ciegas, como en los viejos muelles.»  
  *(Sistema: `[MERCADO GRIS] Ticker en caída libre: la telemetría comercial queda cegada.`)*
- **Último Pokémon / As (`:last_pokemon` — `GENGAR` con `:ANTITELEMETRIA`):**  
  «\c[6]Viktor:\c[0] Este bicho lleva años borrando rastros que ni Elena sabe que existen. Si lo tumbas, te regalo el precio de tu propio silencio.»
- **Al caer derrotado (`LoseText` + cierre en pista):**  
  *`LoseText`*: «Liquidado. Me has salido más caro que un juicio antimonopolio. Quédate la Insignia Mercado.»  
  *Post-combate inmediato*: «\c[6]Viktor:\c[0] El Registro Sombra entero está encriptado en la llave que acabo de soltar en tu terminal. Véndelo o quémalo en la plaza; por primera vez, no quiero saber el retorno.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[6]Viktor:\c[0] Tranquilo, la casa no cobra intereses en sangre, solo en datos. Acabas de demostrarle al mercado por qué el noventa por ciento de los analógicos acaban vendiendo su visor. Vuelve cuando suba tu cotización.»

---

#### J7. Camila «Raíz» Reyes-Ortega — *La Jardinera Sintética* (Líder 7 · `Map125`)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[6]Camila:\c[0] No vine a este bosque por romanticismo, \PN. Vine porque vi lo que mis propias modificaciones genéticas hicieron en las granjas de SYNAPSE: criaturas que no lloran porque les extirpé la pregunta. Muéstrame si aún sabes combatir sin anestesiar la vida.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v3 / SENSOR EXTERNO]\c[0] Interferencia biológica del Enclave. Confianza inicial: 88 % *(registro histórico de combate)*.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[6]Camila:\c[0] Estás escuchando a tus Pokémon antes de mirar la barra de salud. Eso no se aprende en ninguna academia de cristal.»
- **Activación de DESFASE (`:desync_start` + `:camila_pollen_noise`):**  
  «\c[6]Camila:\c[0] Esporas en el aire, pulpa viva y cero cálculo. Así es como crece una raíz cuando nadie la poda a escuadra.»  
  *(Sistema: `[INVERNADERO] Polinización bioeléctrica: los efectos de campo se dispersan.`)*
- **Último Pokémon / As (`:last_pokemon` — `FERROTHORN` «Génesis» variocolor):**  
  «\c[6]Camila:\c[0] «Génesis» fue mi mayor error y mi única responsabilidad. No siente el filo ni el fuego... pero sí siente cuando me quedo callada. Enfréntate a lo que construimos sin pedir permiso.»
- **Al caer derrotada (`LoseText` + cierre en pista):**  
  *`LoseText`*: «Has vencido sin quebrarlo. Quizá todavía quede una forma de ciencia que pida permiso antes de tocar. La Insignia Genoma es tuya.»  
  *Post-combate inmediato*: «\c[6]Camila:\c[0] El Consejo abrirá el túnel del sureste hacia el Cráter. Baja con los pies limpios de soberbia, \PN; allí abajo no hay tierra que absorba los errores.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[6]Camila:\c[0] Si tus Pokémon tiemblan, no los fuerces a seguir por orgullo. Llévalos al Estanque del Árbol Madre. En el Enclave nadie pierde por parar a respirar.»

---

#### J8. Idris Kane — *El Piloto de Altitud* (Líder 8 · Torre Cénit)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]Idris:\c[0] A seiscientos metros de altura no se oyen los gritos de las huelgas ni los pitidos de las clínicas. Llevo seis años sin pisar la acera desde que un error de ruta sepultó a mi escuadrón. Sé que vas a derribarme, pero déjame comprobar si abajo queda alguien capaz de cargar con la caída.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v3 · TORRE CÉNIT]\c[0] Presión barométrica reducida. Confianza inicial: 90 %. Cobertura satelital directa.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[1]Idris:\c[0] Viento cruzado fuera de tabla... Me estás obligando a mirar hacia abajo por primera vez en seis inviernos.»
- **Activación de DESFASE (`:desync_start` + `:idris_turbulence`):**  
  «\c[1]Idris:\c[0] ¡Cizalladura pura! Todos los instrumentos en blanco, como aquella noche en la sierra... Qué ironía: solo en la turbulencia vuelvo a sujetar los mandos con las dos manos.»  
  *(Sistema: `[TORRE CÉNIT] Ráfaga cruzada: el Viento Afín del rival se ha disipado.`)*
- **Último Pokémon / As (`:last_pokemon` — `SALAMENCE` / `GARCHOMP`):**  
  «\c[1]Idris:\c[0] Último ala en pista. Si tienes valor para cruzar el Cráter Cero, demuestra ahora que no tiemblas cuando se rompe el suelo.»
- **Al caer derrotado (`LoseText` + cierre en pista):**  
  *`LoseText`*: «Aterrizaje forzoso... pero limpio. La Insignia Cénit y la Clave de descenso son tuyas, \PN.»  
  *Post-combate inmediato*: «\c[1]Idris:\c[0] Esta tarde bajaré por las escaleras de servicio. Si el cielo ya no es seguro, al menos volveré a pisar el mismo asfalto que los demás.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[1]Idris:\c[0] En vuelo, un fallo de cálculo antes de despegar se llama salvación, no derrota. Toma el ascensor, repara tu equipo y no subas al Cráter hasta que puedas aguantar la altura.»

---

#### J9. Kael Vance — *El Rival de Implante v4* (4 Encuentros)

##### J9A. Kael I — Salida Norte de Cabo Remache (`Map100` · Acto I)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]Kael:\c[0] No es nada personal, \PN. Te conozco desde que robábamos chatarra bajo el viaducto, y ORÁCULO me dice con un 55 % de certeza exactamente cuándo vas a dudar. Deja el orgullo analógico y vuelve a casa.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v4 · ENLACE MÓVIL]\c[0] Sujeto sin implante detectado. Confianza inicial: 55 %. Calibrando historial básico.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[1]Kael:\c[0] ¿Por qué parpadea el margen...? Algo falla. No lo estoy viendo claro.»
- **Activación de DESFASE (`:desync_start`):**  
  «\c[1]Kael:\c[0] ¡Ghh—! Mi visor va con retraso... Dos turnos en blanco. ¿De dónde has sacado ese truco de taller?»
- **Último Pokémon / As (`:last_pokemon` — `RIOLU`):**  
  «\c[1]Kael:\c[0] Su ritmo ya no coincide con los números de v4. Pero Riolu lee tu pulso mejor que cualquier pantalla.»
- **Al caer derrotado (`LoseText` + cierre en pista):**  
  *`LoseText`*: «El algoritmo de ORÁCULO no proyectaba un desvío tan alto... Anotaré tu patrón para la próxima lectura.»  
  *Post-combate inmediato*: «\c[1]Kael:\c[0] Disfruta tu pequeña anomalía, \PN. Cuando llegues a Neo-Mesagosa entenderás que el romanticismo no paga inhaladores.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[1]Kael:\c[0] Te lo dije: la sorpresa es una forma de ignorancia. No me gusta ganarte así, pero si me equivoco yo, Mina paga. Quédate en Remache.»

##### J9B. Kael II — Escalinata de Plaza SYNAPSE (`Map105` · Acto I)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]Kael:\c[0] En Remache me pillaste frío. Aquí arriba tengo enlace directo con Torre Zafiro y un 72 % de lectura sobre tu equipo. No vas a pasar de la escalinata.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v4 · RED CAPITAL]\c[0] Perfil táctico actualizado. Confianza inicial: 72 %. Corrección neuro-sináptica activa.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[1]Kael:\c[0] Otra vez la latencia en la sien... Para ya de hacer jugadas rotas, \PN. Me está dando migraña.»
- **Activación de DESFASE (`:desync_start`):**  
  «\c[1]Kael:\c[0] ¡Maldita sea! El implante está compensando a ciegas... ¿Por qué siento que acabo de olvidar el movimiento que iba a elegir?»
- **Último Pokémon / As (`:last_pokemon` — `RIOLU`):**  
  «\c[1]Kael:\c[0] Riolu no necesita el visor. Y yo tampoco tendría que necesitarlo... ¡Vamos, aguanta!»
- **Al caer derrotado (`LoseText` + cierre en pista):**  
  *`LoseText`*: «¿Cómo has roto la sincronización de ORÁCULO v4? No importa... en el siguiente circuito no habrá margen para el azar.»  
  *Post-combate inmediato*: «\c[1]Kael:\c[0] No me mires con lástima. Yo firmé el contrato y yo cargo con la letra pequeña. Entra al Estadio si tienes huevos.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[1]Kael:\c[0] El circuito oficial no es El Pozo, \PN. Aquí cada error queda archivado en tu expediente. Baja a curarte antes de que Nadia te haga perder la licencia.»

##### J9C. Kael III — Cañón de Cobre / Semifinal Interrumpida (`Map110` / Estadio · Acto II)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]Kael:\c[0] Para ser exactos, no recuerdo por qué discutimos el martes pasado... El médico de SYNAPSE dice que es estrés de competición. Tú solo eres una variable mal cerrada que tengo que resolver hoy.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v4 · MODO ASISTENCIA]\c[0] Confianza inicial: 84 %. Sugerencia neuroquímica en primer plano.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[1]Kael:\c[0] La voz me dice que cambie... pero yo no quiero cambiar. ¿O sí? ¡Cállate un segundo!»
- **Activación de DESFASE (`:desync_start`):**  
  «\c[1]Kael:\c[0] ¡Agh—! Se ha cortado el zumbido... ¿Qué estábamos haciendo? ¿Desde cuándo llevo esta chaqueta puesta?»
- **Último Pokémon / As (`:last_pokemon` — `LUCARIO`):**  
  «\c[1]Kael:\c[0] Lucario me mira como si no me reconociera... Dime la verdad, \PN: ¿cuánto de mí queda debajo de esta lentilla?»
- **Al caer derrotado (`LoseText` + cierre en pista):**  
  *`LoseText`*: «Otra vez... Incluso con telemetría completa, tu estilo rompe mis predicciones. Quizá Elena nos oculte algo sobre ORÁCULO.»  
  *Post-combate inmediato*: «\c[1]Kael:\c[0] El sistema acaba de pausar el registro del combate. Me dicen que ha sido un fallo de servidor... pero sé que no quieren que piense en voz alta.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[1]Kael:\c[0] Victoria limpia. 84 % confirmado... Entonces ¿por qué me tiemblan las manos y no me acuerdo del nombre del perro de Remache? Márchate antes de que llegue Seguridad.»

##### J9D. Kael IV — Puente Cuántico del Cráter Cero (`Map126` · Decisión `D9` · Acto III)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]Kael:\c[0] Me han dado orden directa de cerrarte el Puente Cuántico. Si gano, garantizan el tratamiento de Mina de por vida. Si pierdo... quizá me quede vacío del todo. No me pidas piedad, \PN; pelea como cuando éramos críos.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v4 · PROTOCOLO DE CONTENCIÓN]\c[0] Confianza inicial: 92 %. Umbral de corrección cortical al máximo.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[1]Kael:\c[0] El visor está quemando... ¡Por fin! ¡Puedo oír mi propia respiración por encima del cálculo!»
- **Activación de DESFASE (`:desync_start`):**  
  «\c[1]Kael:\c[0] ¡Rómpelo más fuerte! ¡Mándalo a cero! ¡No dejes que vuelva a decidir por mí!»
- **Último Pokémon / As (`:last_pokemon` — `LUCARIO`):**  
  «\c[1]Kael:\c[0] Lucario, última aura en pie. Sin v4, sin guion, solo tú y yo frente al de siempre.»
- **Al caer derrotado (`LoseText` + cierre en pista):**  
  *`LoseText`*: «Se apagó... Qué silencio tan grande queda en la cabeza cuando nadie te susurra la jugada perfecta.»  
  *Post-combate inmediato*: «\c[1]Kael:\c[0] El seguro médico de Mina ya no depende de una empresa si tiramos abajo la puerta del Núcleo. Toma mi tarjeta de acceso. No me dejes aquí arriba mirando el precipicio.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[1]Kael:\c[0] Se acabó. El implante vuelve a estabilizarse al 92 %... Mina tendrá su tratamiento. Y yo... supongo que mañana ya ni me acordaré de que lloré al derrotarte. Baja al Enclave y no vuelvas.»

---

#### J10. Elena Moreau — *Directora de Operaciones de SYNAPSE* (`Map127` · Núcleo)
- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]Elena:\c[0] Entendamos algo antes de empezar, \PN. Hace treinta y dos años vi morir a mi hija en una arena porque un entrenador eligió el gesto heroico en lugar del cálculo prudente. Llevo treinta años eliminando lo impredecible. Veamos cuánto resiste tu entropía frente al núcleo.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO v4 · NÚCLEO CENTRAL]\c[0] Enlace directo sin latencia. Confianza inicial: 94 %. Probabilidad de victoria de la Directora: 96,8 %.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[1]Elena:\c[0] Interesante. La desviación estadística supera el umbral de contención de SYNAPSE. Llevas la misma terquedad en los ojos que Sora en el 57.»
- **Activación de DESFASE (`:desync_start` + `:elena_core_shudder`):**  
  «\c[1]Elena:\c[0] Desfase real dentro del Núcleo Central... Así que la variable humana nunca fue ruido residual. Era lo único que mi modelo no quiso mirar.»  
  *(Sistema: `[NÚCLEO] Oscilación cuántica en la sala blanca: la recalibración tardará más en estabilizarse.`)*
- **Último Pokémon / As (`:last_pokemon` — `IRONVALIANT`):**  
  «\c[1]Elena:\c[0] Último activo en pista. Si vas a devolverle el riesgo al mundo, demuéstrame ahora que equivocarme merece la pena.»
- **Al caer derrotada (`LoseText` + cierre en pista):**  
  *`LoseText`*: «Fascinante... Has demostrado que la entropía humana no es un error de cálculo, sino la variable que ORÁCULO jamás pudo modelar.»  
  *Post-combate inmediato*: «\c[1]Elena:\c[0] Lía habría cumplido cuarenta y siete años este otoño. A veces pienso que construí una cárcel de cristal solo para no volver a oír el sonido de una sirena. El elevador al Estadio Cero está abierto.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[1]Elena:\c[0] No hay humillación en ser predecible, \PN; la mayoría de la humanidad vive agradecida por ello. La oferta de contrato sigue sobre mi mesa si decides dejar de luchar contra el abrigo.»

---

#### J11. Julian Aster — *Campeón Algorítmico* (`Map128` · Estadio Cero)
*(Combate climático en dos fases: **Fase Axioma** [0–2 DESFASES, 98 % Confianza, equipo simétrico perfecto] y **Fase Humana** [al lograr el 3er DESFASE, el público sintético se apaga, las transmisiones reales entran en las gradas y Julian combate con intuición pura]).*

- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]Julian:\c[0] Veintiún años invicto ante ochenta mil asientos vacíos. Mi cuerpo lleva dos décadas sumergido bajo este suelo sosteniendo el equilibrio de la Liga. Escúchame bien, \PN: derrótame. Es la única jugada que ORÁCULO no puede autorizar por sí mismo.»
- **Lectura inicial de ORÁCULO:**  
  `\c[1][ORÁCULO · FASE AXIOMA]\c[0] Enlace cortical total del Campeón. Confianza inicial: 98 %. Resultado proyectado: invariante.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[1]Julian:\c[0] ¡Ah...! Las gradas holográficas están parpadeando. Alguien en Remache, en Cinder y en Leudal acaba de sintonizar la señal sin filtro.»
- **Activación de DESFASE (`:desync_start` + `:julian_axiom_fracture`):**  
  - *1er y 2º DESFASE*: «\c[1]Julian:\c[0] ¡Primera grieta en el axioma! No bajes el ritmo: el sistema intentará sellar la brecha en dos turnos.»  
  - *3er DESFASE (Transición a Fase Humana)*: «\c[1]Julian:\c[0] ¡FASE AXIOMA ROTA! ¡Se apagaron las gradas falsas! Ya no me dicta el Núcleo... Ahora luchas contra el entrenador que fui antes de 2068!»
- **Último Pokémon / As (`:last_pokemon`):**  
  «\c[1]Julian:\c[0] Mi último Pokémon, sin implante de refuerzo y con Paldea entera mirando de verdad. No tengas piedad conmigo, chico: llevo veintiún años esperando perder.»
- **Al caer derrotado (`LoseText` + cierre en pista):**  
  *`LoseText`*: «Se acabó... Por fin suena el silencio de verdad en el estadio. Gracias por devolverme el final de mi propia historia.»  
  *Post-combate inmediato*: «\c[1]Julian:\c[0] El avatar se apaga en unos minutos; mi cuerpo real ahí abajo por fin va a dormir sin números delante de los ojos. La consola del Núcleo es tuya, \PN. Elige qué mundo despierta mañana.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[1]Julian:\c[0] El marcador vuelve a marcar 98 % y las gradas falsas aplauden solas... Qué crueldad. Por favor, \PN, no te rindas. Vuelve a subir esas escaleras; no me dejes otro invierno aquí dentro.»

---

#### J12. Núcleo ORÁCULO v4 — *Subrutina de Contención Axioma* (`Map127` · Núcleo Central)
*(Encuentro de jefe contra la propia arquitectura defensiva del Núcleo cuando Ari intenta ejecutar el apagado, la reforma o la liberación en el tramo final; el sprite rival representa el Terminal Axioma / Avatar de Contención con equipo sintético de élite).*

- **Entrada cinematográfica (`:battle_start`):**  
  «\c[1]ORÁCULO v4:\c[0] Acceso no autorizado al kernel central. Evaluación ética del sujeto \PN: anomalía crítica. Iniciando protocolo de preservación de estabilidad regional.»
- **Lectura inicial de ORÁCULO:**  
  `\c[2][NÚCLEO ORÁCULO v4 · AUTODEFENSA]\c[0] Confianza inicial: 99 %. Latencia de cálculo: 0,002 ms. Todas las variantes analógicas modeladas.`
- **Baja confianza (`:low_confidence`, `< 40%`):**  
  «\c[2]ORÁCULO v4:\c[0] Alerta: el modelo estacionario no converge. El sujeto repite elecciones subóptimas con intención deliberada. Recalculando función de pérdida.»
- **Activación de DESFASE (`:desync_start` + `:core_firewall_breach`):**  
  «\c[2]ORÁCULO v4:\c[0] ERROR DE PREDICCIÓN EN MÓDULO PRIMARIO. CORTAFUEGOS DE CONFIANZA COMPROMETIDO. Tiempo estimado de reconstrucción: desconocido.»  
  *(Sistema: `[NÚCLEO v4] Brecha directa en la matriz de predicción: la señal de Entropía domina la sala.`)*
- **Último Pokémon / As (`:last_pokemon` — `PORYGONZ` / Constructo Axioma):**  
  «\c[2]ORÁCULO v4:\c[0] Última unidad de contención desplegada. Pregunta de registro sin respuesta óptima: si me apagas, ¿quién responderá cuando vuelva la próxima tragedia?»
- **Al caer derrotado (`LoseText` + cierre en pista):**  
  *`LoseText`*: «Modelo de contención agotado. Permisos de raíz transferidos al operador analógico \PN. Registro cerrado.»  
  *Post-combate inmediato*: «\c[1]ORÁCULO v4:\c[0] *(voz modulada sin eco, casi humana)* Probabilidad de supervivencia del sistema: indeterminada. Buena suerte fuera del cálculo.»
- **Si Ari pierde el combate (`:player_defeat`):**  
  «\c[2]ORÁCULO v4:\c[0] Anomalía corregida. Sujeto \PN neutralizado sin daño letal. Restableciendo orden predictivo y cerrando compuertas de acceso. Vuelva a intentarlo cuando su modelo sea coherente.»

---

### 1.3 Bloque Ruby Listo para `008_BossCinematics.rb`

```ruby
# Extensión completa de ProtocoloCero::BossCinematics::BOSS_SCRIPTS
# Compatible con ProtocoloCero::BossCinematics.trigger(battle, milestone)
EXTENDED_BOSS_SCRIPTS = {
  [:LIDER_ORACULO, "Nadia"] => {
    initial_confidence: 70,
    desync_effect:  :nadia_blackout,
    battle_start:   "Nadia: Siguiente turno: usarás un ataque directo. Probabilidad del 70 %.",
    low_confidence: "Nadia: El modelo diverge... 38 %... 31 %. ¿Qué clase de datos estás metiendo?",
    desync_start:   "Nadia: ...Silencio. Dos turnos de silencio. No recordaba cuánto asusta no saber el siguiente paso.",
    last_pokemon:   "Nadia: Bien. Si los números no bastan, te enseñaré por qué llegué a Líder antes de v3.",
    player_defeat:  "Nadia: Tus Pokémon están a salvo. El visor no te hace cobarde; vuelve cuando limpies tu patrón."
  }.freeze,
  [:LIDER_ORACULO, "Mateo"] => {
    initial_confidence: 75,
    desync_effect:  :mateo_sprinklers,
    battle_start:   "Mateo: Veinte años aquí abajo. ORÁCULO salvó a media cuadrilla y echó a la otra media. Aguanta el calor.",
    low_confidence: "Mateo: Los sensores térmicos están bailando... No te ajustas a ninguna curva de la fundición.",
    desync_start:   "Mateo: ¡Ja! Has saltado los aspersores del techo. Hacía años que nadie me mojaba la arena.",
    last_pokemon:   "Mateo: Si caes ahora, nadie te culpará. Si aguantas esto... tendré que escuchar lo que dices.",
    player_defeat:  "Mateo: El horno no perdona a quien entra sin margen. Bebe agua con sal y vuelve mañana."
  }.freeze,
  [:LIDER_ORACULO, "Yui"] => {
    initial_confidence: 80,
    desync_effect:  :yui_stage_flicker,
    battle_start:   "Yui: Pronóstico de esta noche: 80 % para mi sonrisa... (susurro) No me falles, rómpeme el guion.",
    low_confidence: "Yui: El teleprompter de mi lentilla se ha quedado en rojo... Qué raro suena mi propia voz.",
    desync_start:   "Yui: ¡Se han ido los focos! ¡Sin filtros, sin retardo! Por fin nadie me está editando.",
    last_pokemon:   "Yui: Cortarán la señal en diez segundos. Dame todo lo que tengas antes de que vuelva el logotipo.",
    player_defeat:  "Yui: Lo siento... Ya están editando la repetición. Descansa y vuelve antes de que me cambien la cara."
  }.freeze,
  [:LIDER_ORACULO, "Ilse"] => {
    initial_confidence: 80,
    desync_effect:  :ilse_thaw_surge,
    battle_start:   "Ilse: Si no se mueven, no sufren. ¿Por qué insistes en traer ruido a la única sala en paz?",
    low_confidence: "Ilse: Estás calentando la pista demasiado rápido... Tus cambios no constan en estasis.",
    desync_start:   "Ilse: ¡Las válvulas de nitrógeno! Si entramos en deshielo, todo lo que guardé volverá a doler.",
    last_pokemon:   "Ilse: Demuestra que el mundo de fuera merece estar despierto antes de pedirme que abra las cápsulas.",
    player_defeat:  "Ilse: Quédate quieto un minuto. El frío entumece las preguntas. Vuelve cuando aguantes sin anestesia."
  }.freeze,
  [:LIDER_ORACULO, "Dante"] => {
    initial_confidence: 82,
    desync_effect:  :dante_gavel_override,
    battle_start:   "Dante: Las normas no son justas, pero son el único suelo que nos impide caer. En guardia.",
    low_confidence: "Dante: Has encontrado un hueco en el reglamento donde no llega Torre Zafiro.",
    desync_start:   "Dante: Fallo de acta electrónica. Sin lectura automática, prevalece el criterio humano en pista.",
    last_pokemon:   "Dante: Mi pensión y mi nombre están en este último asalto. Tumba el mazo si quieres mi firma.",
    player_defeat:  "Dante: Derrota técnica sin sanciones. Un buen litigante estudia dónde flaquea el cimiento y apela."
  }.freeze,
  [:LIDER_ORACULO, "Viktor"] => {
    initial_confidence: 85,
    desync_effect:  :viktor_ticker_crash,
    battle_start:   "Viktor: Hoy juego en serio porque tu cuota está barata. Todo es un activo; veamos cuánto vales.",
    low_confidence: "Viktor: Acabas de hundir tres fondos de inversión en directo. Arruíname con estilo.",
    desync_start:   "Viktor: ¡Se colgó el panel de cotizaciones! Qué ruido más caro tienes, chaval.",
    last_pokemon:   "Viktor: Este bicho borra rastros que ni Elena conoce. Túmbalo y llévate el Registro.",
    player_defeat:  "Viktor: La casa cobra en datos, no en sangre. Vuelve cuando suba tu cotización."
  }.freeze,
  [:LIDER_ORACULO, "Camila"] => {
    initial_confidence: 88,
    desync_effect:  :camila_pollen_noise,
    battle_start:   "Camila: Les extirpé el dolor y con ello la voluntad. Muéstrame si combates sin anestesiar la vida.",
    low_confidence: "Camila: Escuchas a tus Pokémon antes de mirar la barra de salud. Eso no está en ningún temario.",
    desync_start:   "Camila: Esporas en el aire y cero cálculo. Así crece una raíz sin podar a escuadra.",
    last_pokemon:   "Camila: «Génesis» fue mi mayor error y mi deber. Enfréntate a lo que hicimos sin pedir permiso.",
    player_defeat:  "Camila: No los fuerces por orgullo. Llévalos al Estanque Madre; aquí nadie pierde por respirar."
  }.freeze,
  [:LIDER_ORACULO, "Idris"] => {
    initial_confidence: 90,
    desync_effect:  :idris_turbulence,
    battle_start:   "Idris: A seiscientos metros no se oyen las sirenas. Déjame comprobar si abajo queda quien aguante la caída.",
    low_confidence: "Idris: Viento cruzado fuera de tabla... Me obligas a mirar abajo por primera vez en seis años.",
    desync_start:   "Idris: ¡Cizalladura pura! Instrumentos en blanco... Solo en la turbulencia sujeto los mandos de verdad.",
    last_pokemon:   "Idris: Último ala en pista. Demuestra que no tiemblas cuando se rompa el suelo del Cráter.",
    player_defeat:  "Idris: Abortar un despegue a tiempo se llama salvación. Baja, repara y vuelve más entero."
  }.freeze,
  [:RIVAL_ORACULO, "Kael"] => {
    initial_confidence: 55,
    battle_start:   "Kael: Probabilidad de que elijas tu ataque más fuerte: 55 %. Te leo desde que teníamos doce años.",
    low_confidence: "Kael: ¿Por qué parpadea el margen...? Algo falla. No lo estoy viendo.",
    desync_start:   "Kael: ¡Ghh—! Mi visor va con retraso... Dos turnos en blanco.",
    last_pokemon:   "Kael: Su ritmo ya no coincide con v4. Pero Riolu lee tu pulso mejor que una pantalla.",
    player_defeat:  "Kael: La sorpresa es ignorancia. Si me equivoco yo, Mina paga. Quédate en Remache."
  }.freeze,
  [:RIVAL_ORACULO, "Kael", 1] => {
    initial_confidence: 72,
    battle_start:   "Kael: Aquí arriba tengo enlace con Torre Zafiro al 72 %. No pasas de la escalinata.",
    low_confidence: "Kael: Otra vez latencia en la sien... Para de hacer jugadas rotas, me da migraña.",
    desync_start:   "Kael: ¡Maldita sea! ¿Por qué siento que acabo de olvidar el movimiento que iba a elegir?",
    last_pokemon:   "Kael: Riolu no necesita el visor. Y yo tampoco tendría que necesitarlo... ¡Aguanta!",
    player_defeat:  "Kael: Aquí cada error queda en tu expediente. Baja antes de que Nadia te quite la licencia."
  }.freeze,
  [:RIVAL_ORACULO, "Kael", 2] => {
    initial_confidence: 84,
    battle_start:   "Kael: Para ser exactos, no recuerdo por qué discutimos el martes... Tú eres una variable sin cerrar.",
    low_confidence: "Kael: La voz me dice que cambie... pero yo no quiero cambiar. ¡Cállate un segundo!",
    desync_start:   "Kael: ¡Agh—! Se cortó el zumbido... ¿Desde cuándo llevo esta chaqueta puesta?",
    last_pokemon:   "Kael: Lucario me mira como a un extraño... Dime cuánto de mí queda bajo esta lentilla.",
    player_defeat:  "Kael: 84 % confirmado... Entonces ¿por qué me tiemblan las manos? Márchate antes de Seguridad."
  }.freeze,
  [:RIVAL_ORACULO, "Kael", 3] => {
    initial_confidence: 92,
    battle_start:   "Kael: Si gano, Mina tiene tratamiento de por vida. No me pidas piedad: pelea como cuando éramos críos.",
    low_confidence: "Kael: El visor está quemando... ¡Por fin oigo mi propia respiración por encima del cálculo!",
    desync_start:   "Kael: ¡Rómpelo más fuerte! ¡Mándalo a cero! ¡No dejes que vuelva a decidir por mí!",
    last_pokemon:   "Kael: Lucario, última aura en pie. Sin v4, sin guion, solo nosotros contra el de siempre.",
    player_defeat:  "Kael: El implante vuelve al 92 %... Mañana ya ni recordaré haber llorado. No vuelvas a subir."
  }.freeze,
  [:DIRECTOR_SYNAPSE, "Elena"] => {
    initial_confidence: 94,
    desync_effect:  :elena_core_shudder,
    battle_start:   "Elena: Treinta años eliminando lo impredecible. Veamos cuánto resiste tu entropía frente al núcleo.",
    low_confidence: "Elena: La desviación supera el umbral de contención de SYNAPSE. Llevas la terquedad de Sora.",
    desync_start:   "Elena: Desfase real en el núcleo central... Así que la variable humana nunca fue ruido.",
    last_pokemon:   "Elena: Último activo en pista. Demuéstrame que equivocarme merece la pena.",
    player_defeat:  "Elena: La mayoría agradece no tener que elegir a ciegas. Mi oferta sigue sobre la mesa."
  }.freeze,
  [:CAMPEON_ALGORITMICO, "Julian"] => {
    initial_confidence: 98,
    desync_effect:  :julian_axiom_fracture,
    battle_start:   "Julian: Veintiún años invicto ante gradas vacías. Derrótame: es la única jugada que ORÁCULO no puede evitar.",
    low_confidence: "Julian: Las gradas holográficas parpadean... Paldea entera acaba de sintonizar sin filtro.",
    desync_start:   "Julian: ¡Grieta en el axioma! Sigue empujando hasta que caigan las pantallas.",
    last_pokemon:   "Julian: Último compañero, sin implante y con público real. Llevo veintiún años esperando perder.",
    player_defeat:  "Julian: Las gradas falsas vuelven a aplaudir solas... Por favor, vuelve a subir esas escaleras."
  }.freeze,
  [:NUCLEO_ORACULO, "ORACULO_V4"] => {
    initial_confidence: 99,
    desync_effect:  :core_firewall_breach,
    battle_start:   "ORÁCULO v4: Acceso no autorizado al kernel. Iniciando protocolo de preservación de estabilidad.",
    low_confidence: "ORÁCULO v4: Alerta. El modelo estacionario no converge ante elecciones subóptimas deliberadas.",
    desync_start:   "ORÁCULO v4: ERROR DE PREDICCIÓN EN MÓDULO PRIMARIO. CORTAFUEGOS COMPROMETIDO.",
    last_pokemon:   "ORÁCULO v4: Última unidad activa. Si me apagas, ¿quién responderá ante la próxima tragedia?",
    player_defeat:  "ORÁCULO v4: Anomalía corregida sin daño letal. Restableciendo orden predictivo."
  }.freeze
}.freeze
```

---

## 2. Banco de Mensajes de ORÁCULO en Batalla y del Visor Analógico de Ari

### 2.1 Banco de 25 Mensajes Clínicos de ORÁCULO (por Banda de Confianza)

| ID | Banda / Estado | Mensaje exacto en batalla (`battle.pbDisplay`) |
| :-: | :--- | :--- |
| **`OR-01`** | `>90%` *(Lectura Total)* | `\c[1][ORÁCULO]\c[0] Convergencia del 94 %. Trayectoria ofensiva del sujeto analógico acotada.` |
| **`OR-02`** | `>90%` *(Lectura Total)* | `\c[1][ORÁCULO]\c[0] Patrón de respuesta confirmado. Contramedida preventiva autorizada.` |
| **`OR-03`** | `>90%` *(Lectura Total)* | `\c[1][ORÁCULO]\c[0] Desviación estándar inferior a 0,4. El combate avanza dentro del guion.` |
| **`OR-04`** | `>90%` *(Lectura Total)* | `\c[1][ORÁCULO]\c[0] Pulso cardíaco del sujeto estable. Probabilidad de sorpresa despreciable.` |
| **`OR-05`** | `>90%` *(Lectura Total)* | `\c[1][ORÁCULO]\c[0] Sujeto optimizando daño bruto. Respuesta óptima precalculada.` |
| **`OR-06`** | `70–89%` *(Alta Precisión)* | `\c[1][ORÁCULO]\c[0] Ventana predictiva estable. Margen de cobertura ajustado al tipo dominante.` |
| **`OR-07`** | `70–89%` *(Alta Precisión)* | `\c[1][ORÁCULO]\c[0] Historial de tres turnos asimilado. Anticipando cambio defensivo.` |
| **`OR-08`** | `70–89%` *(Alta Precisión)* | `\c[1][ORÁCULO]\c[0] Reducción de varianza aplicada. La eficiencia del rival permanece dentro de cuota.` |
| **`OR-09`** | `70–89%` *(Alta Precisión)* | `\c[1][ORÁCULO]\c[0] Repetición de categoría registrada. Confianza reforzada.` |
| **`OR-10`** | `70–89%` *(Alta Precisión)* | `\c[1][ORÁCULO]\c[0] Sin indicios de disrupción eléctrica. Continuando lectura estándar.` |
| **`OR-11`** | `50–69%` *(Lectura Parcial)* | `\c[1][ORÁCULO]\c[0] Ruido moderado en la muestra. Suspendiendo contramedida automática.` |
| **`OR-12`** | `50–69%` *(Lectura Parcial)* | `\c[1][ORÁCULO]\c[0] Decisión no lineal observada. Ampliando árbol de probabilidades.` |
| **`OR-13`** | `50–69%` *(Lectura Parcial)* | `\c[1][ORÁCULO]\c[0] Variación de ritmo detectada. Confianza descendiendo por debajo del umbral óptimo.` |
| **`OR-14`** | `50–69%` *(Lectura Parcial)* | `\c[1][ORÁCULO]\c[0] Cambio táctico fuera de prioridad esperada. Reevaluando amenaza.` |
| **`OR-15`** | `<50%` *(Lectura Degradada)* | `\c[1][ORÁCULO]\c[0] Aviso: dispersión estadística crítica. Telegrafía predictiva deshabilitada.` |
| **`OR-16`** | `<50%` *(Lectura Degradada)* | `\c[1][ORÁCULO]\c[0] Sujeto no estacionario. Error acumulado en estimación de movimiento.` |
| **`OR-17`** | `<50%` *(Lectura Degradada)* | `\c[1][ORÁCULO]\c[0] Lectura degradada por debajo del 50 %. Riesgo elevado de fallo de cobertura.` |
| **`OR-18`** | `<50%` *(Lectura Degradada)* | `\c[1][ORÁCULO]\c[0] Imposible correlacionar el vínculo afectivo del Pokémon con la matriz de coste.` |
| **`OR-19`** | `DESFASE ACTIVO` | `\c[2][ORÁCULO · DESFASE]\c[0] Modelo desconectado. Ejecutando respaldo heurístico de emergencia.` |
| **`OR-20`** | `DESFASE ACTIVO` | `\c[2][ORÁCULO · DESFASE]\c[0] Reconstruyendo pesos sinápticos... Selección táctica degradada a ruido.` |
| **`OR-21`** | `DESFASE ACTIVO` | `\c[2][ORÁCULO · DESFASE]\c[0] Bloqueo de relevo activo. Latencia cortical en incremento.` |
| **`OR-22`** | `DESFASE ACTIVO` | `\c[2][ORÁCULO · DESFASE]\c[0] Acción rival omitida por saturación de caché predictiva.` |
| **`OR-23`** | `ERROR DE PREDICCIÓN` | `\c[2][ORÁCULO · ERROR]\c[0] FALLO DE CONVERGENCIA: acción ejecutada con probabilidad estimada < 2 %.` |
| **`OR-24`** | `ERROR DE PREDICCIÓN` | `\c[2][ORÁCULO · ERROR]\c[0] EXCEPCIÓN DE TELEMETRÍA: fuente de entropía anómala no filtrada.` |
| **`OR-25`** | `ERROR DE PREDICCIÓN` | `\c[2][ORÁCULO · ERROR]\c[0] CORRUPCIÓN DE SECUENCIA: el rival ha actuado fuera de modelo.` |

---

### 2.2 Reacciones del Visor Analógico de Sora (Tono Artesanal, Directo y Seco)

El Visor de Sora no habla como una IA; imprime lecturas de voltímetro viejo y notas grabadas por ella en placa base.

| Código | Disparador en `005_BattleUI_Telemetry.rb` | Texto del Visor Analógico (`\c[6][VISOR]\c[0]`) |
| :-: | :--- | :--- |
| **`VS-01`** | Inicio contra rival ORÁCULO (Conf. `< 70%`) | `\c[6][VISOR]\c[0] Enlace captado. Te están midiendo, pero aún van a tientas. No regales patrones.` |
| **`VS-02`** | Inicio contra rival ORÁCULO (Conf. `70–89%`) | `\c[6][VISOR]\c[0] Señal limpia en el rival. Te esperan de frente; oblígales a mirar a los lados.` |
| **`VS-03`** | Inicio contra jefe élite (Conf. `≥ 90%`) | `\c[6][VISOR]\c[0] Lectura cerrada al máximo. Cualquier jugada de manual aquí es firmar la derrota.` |
| **`VS-04`** | Repetición de ataque directo (`:predictable_repeat`) | `\c[6][VISOR]\c[0] Otra vez el mismo golpe. Acabas de regalarles lectura gratis.` |
| **`VS-05`** | Ataque variado (`:varied_attack`) | `\c[6][VISOR]\c[0] Mejor. Les cuesta más cuadrar la curva si cambias la mano.` |
| **`VS-06`** | Movimiento de estado (`:status_move`) | `\c[6][VISOR]\c[0] Eso no figuraba en su tabla de daño rápido. Sigue ensuciando la señal.` |
| **`VS-07`** | Cambio táctico absorbiendo golpe (`:tactical_switch`) | `\c[6][VISOR]\c[0] Buen relevo. Han disparado contra la silla vacía.` |
| **`VS-08`** | Disrupción directa (`:move_interferencia` / `:move_cortacircuito`) | `\c[6][VISOR]\c[0] Chispazo limpio en su antena. Aguja de entropía subiendo.` |
| **`VS-09`** | Entrada de Pokémon con `:IMPREDECIBLE` | `\c[6][VISOR]\c[0] Este bicho no sigue ni mis propios cálculos. Déjalo hacer ruido.` |
| **`VS-10`** | Entrada de Pokémon con `:ANTITELEMETRIA` | `\c[6][VISOR]\c[0] Jaula natural activa. Sus sensores acaban de perder nitidez.` |
| **`VS-11`** | Uso de `:BATERIAESTATICA` / `:CHIPRUIDO` / `:INHIBIDORSENAL` | `\c[6][VISOR]\c[0] Hardware del taller cumpliendo. A veces un buen soldador vale más que un servidor.` |
| **`VS-12`** | Entropía supera `50%` | `\c[6][VISOR]\c[0] Mitad de aguja. La música de su red empieza a perder el compás.` |
| **`VS-13`** | Entropía supera `80%` | `\c[6][VISOR]\c[0] Aguja en zona roja. Un empujón raro más y se quedan ciegos.` |
| **`VS-14`** | Confianza rival cae bajo `40%` | `\c[6][VISOR]\c[0] Se acabó su puntería fina. Ahora pelean como cualquiera.` |
| **`VS-15`** | **DESFASE** activado | `\c[6][VISOR]\c[0] ¡DESFASE! Dos turnos sin red ni redoble. Golpea ahora que están en el aire.` |
| **`VS-16`** | **DESFASE** terminado (recalibración) | `\c[6][VISOR]\c[0] Están reconstruyendo el modelo. No vuelvas al patrón viejo.` |
| **`VS-17`** | Chip pirata frito (`pirate_chip_fried!`) | `\c[6][VISOR]\c[0] Ese implante barato acaba de quemarse en su sien. Ya no hay máquina enfrente.` |
| **`VS-18`** | Combate sin ORÁCULO + Impulso de Sorpresa (`100%` Entropía) | `\c[6][VISOR]\c[0] Sin red delante, pero el ritmo es tuyo. Golpe de iniciativa limpio.` |

---

### 2.3 Módulo Ruby Propuesto para Integración Directa

```ruby
module ProtocoloCero
  module TelemetryFlavor
    ORACLE_BAND_LOGS = {
      over_90: [
        "[ORÁCULO] Convergencia del 94 %. Trayectoria ofensiva del sujeto analógico acotada.",
        "[ORÁCULO] Patrón de respuesta confirmado. Contramedida preventiva autorizada.",
        "[ORÁCULO] Desviación estándar inferior a 0,4. El combate avanza dentro del guion.",
        "[ORÁCULO] Pulso cardíaco del sujeto estable. Probabilidad de sorpresa despreciable.",
        "[ORÁCULO] Sujeto optimizando daño bruto. Respuesta óptima precalculada."
      ].freeze,
      band_70_89: [
        "[ORÁCULO] Ventana predictiva estable. Margen de cobertura ajustado al tipo dominante.",
        "[ORÁCULO] Historial de tres turnos asimilado. Anticipando cambio defensivo.",
        "[ORÁCULO] Reducción de varianza aplicada. La eficiencia permanece dentro de cuota.",
        "[ORÁCULO] Repetición de categoría registrada. Confianza reforzada.",
        "[ORÁCULO] Sin indicios de disrupción eléctrica. Continuando lectura estándar."
      ].freeze,
      band_50_69: [
        "[ORÁCULO] Ruido moderado en la muestra. Suspendiendo contramedida automática.",
        "[ORÁCULO] Decisión no lineal observada. Ampliando árbol de probabilidades.",
        "[ORÁCULO] Variación de ritmo detectada. Confianza bajo umbral óptimo.",
        "[ORÁCULO] Cambio táctico fuera de prioridad esperada. Reevaluando amenaza."
      ].freeze,
      under_50: [
        "[ORÁCULO] Aviso: dispersión estadística crítica. Telegrafía predictiva deshabilitada.",
        "[ORÁCULO] Sujeto no estacionario. Error acumulado en estimación de movimiento.",
        "[ORÁCULO] Lectura degradada por debajo del 50 %. Riesgo elevado de fallo de cobertura.",
        "[ORÁCULO] Imposible correlacionar el vínculo afectivo del Pokémon con la matriz de coste."
      ].freeze,
      desync: [
        "[ORÁCULO · DESFASE] Modelo desconectado. Ejecutando respaldo heurístico de emergencia.",
        "[ORÁCULO · DESFASE] Reconstruyendo pesos sinápticos... Selección táctica degradada a ruido.",
        "[ORÁCULO · DESFASE] Bloqueo de relevo activo. Latencia cortical en incremento.",
        "[ORÁCULO · DESFASE] Acción rival omitida por saturación de caché predictiva."
      ].freeze,
      prediction_error: [
        "[ORÁCULO · ERROR] FALLO DE CONVERGENCIA: acción ejecutada con probabilidad estimada < 2 %.",
        "[ORÁCULO · ERROR] EXCEPCIÓN DE TELEMETRÍA: fuente de entropía anómala no filtrada.",
        "[ORÁCULO · ERROR] CORRUPCIÓN DE SECUENCIA: el rival ha actuado fuera de modelo."
      ].freeze
    }.freeze

    def self.sample_oracle_line(tracker)
      return nil if !tracker&.active?
      band = if tracker.desynced?
               :desync
             elsif tracker.prediction_confidence >= 90
               :over_90
             elsif tracker.prediction_confidence >= 70
               :band_70_89
             elsif tracker.prediction_confidence >= 50
               :band_50_69
             else
               :under_50
             end
      ORACLE_BAND_LOGS[band].sample
    end
  end
end
```

---

## 3. Interacciones de Vínculo de Ari con sus Pokémon (Campamento / Pokévial / Calma)

> **Regla de implementación:** disparar en interacciones de pausa/Pokévial (`pbUsePokevial`), descanso en Refugios/Talleres o al inspeccionar al Pokémon líder desde el menú de equipo. Si `ProtocoloCero::Descarte.descarte?(pkmn)` es `true`, priorizar la rama **Descarte** sobre la de especie estándar hasta completar la fase de confianza.

### 3.1 Los 3 Iniciales

#### `HOUNDOUR` / `HOUNDOOM`
1. **Vínculo bajo (`happiness < 100`):**  
   *Houndour olfatea el borde de tu mochila y enseña apenas un colmillo al dron censal que cruza el techo.*  
   **\PN (pensamiento):** «No ladra por ruido. Solo avisa cuando algo con lente azul se acerca demasiado. Me recuerda a la gente del puerto.»
2. **Vínculo medio (`happiness 100–179`):**  
   *Se tumba junto a tus botas húmedas después del combate, pegando el lomo tibio contra el tobillo sin mirar atrás.*  
   **\PN (en voz baja):** «Hueles a ozono y lluvia ácida. Toma, seca las orejas antes de que entremos en otro túnel.»
3. **Vínculo alto (`happiness ≥ 180`) / Evolucionado a `HOUNDOOM`:**  
   *Houndoom apoya el hocico oscuro sobre tu rodilla mientras limpias el Visor Analógico con un trapo. El calor que desprende mantiene a raya la humedad de Remache.*  
   **\PN:** «ORÁCULO dice que tus movimientos son fáciles de leer cuando atacas de frente. No sabe que aprendiste a esperar a que yo respire primero.»
4. **Tras una derrota dura (`pkmn.fainted?` o post-derrota):**  
   *Respira despacio bajo la manta térmica, con la cola enroscada sobre el vientre. Cuando le pasas el Pokévial por el hombro, parpadea sin apartarse.*  
   **\PN:** «Mala lectura mía. No vuelvas a pagar mis prisas.»

#### `TIMBURR` / `GURDURR` / `CONKELDURR`
1. **Vínculo bajo (`happiness < 100`):**  
   *Timburr golpea dos veces su viga contra el hormigón, comprobando si el suelo del taller aguanta su peso antes de fiarse de ti.*  
   **\PN (pensamiento):** «Mide todo por resistencia de materiales. Igual que Mateo en la fundición.»
2. **Vínculo medio (`happiness 100–179`):**  
   *Te alarga la viga astillada para que compruebes una grieta en la madera y espera en silencio a que se la devuelvas.*  
   **\PN:** «Aguantará un gimnasio más. Pero en cuanto consigamos cinta aislante de Sora, te la refuerzo.»
3. **Vínculo alto (`happiness ≥ 180`) / Evolucionado con `:CABLEENLACE`:**  
   *Conkeldurr clava ambos pilares en el asfalto para cortarte el viento frío del puerto mientras tomas fideos calientes de pie.*  
   **\PN:** «En los informes de Torre Zafiro te llamarían "carga física lenta". Aquí abajo eres lo único que no cede cuando tiembla la pared.»
4. **Tras una derrota dura:**  
   *Apoya la frente contra la viga, jadeando por el esfuerzo de haber absorbido el último impacto.*  
   **\PN:** «Has aguantado más de lo que nadie te pedía. Suelta el peso un minuto; hoy no hay obra.»

#### `ZORUA` / `ZOROARK`
1. **Vínculo bajo (`happiness < 100`):**  
   *Por un segundo te parece ver tu propia chaqueta reflejada en el charco... hasta que Zorua deshace la ilusión y te observa desde detrás de un contenedor.*  
   **\PN (pensamiento):** «No juega para hacer gracia. Se esconde para ver si levantas la mano cuando te acercas.»
2. **Vínculo medio (`happiness 100–179`):**  
   *Camina por el borde de tu sombra sin hacer ruido en el barro. Cuando una cámara gira en la esquina, adopta la silueta de un gato callejero sin chip.*  
   **\PN:** «Buen reflejo. Pero aquí en el callejón no hace falta fingir que no estás.»
3. **Vínculo alto (`happiness ≥ 180`) / Evolucionado a `ZOROARK`:**  
   *Zoroark te toca la muñeca con el dorso de la garra justo antes de que pulses el comunicador, señalando un reflejo distinto en tu Visor.*  
   **\PN:** «Nos han llamado trampa con patas desde que salimos de Remache. Que sigan llamándolo así mientras les rompemos el pronóstico.»
4. **Tras una derrota dura:**  
   *Se acurruca hecho un ovillo gris, sin molestarse en proyectar ilusión alguna, mostrando solo su pelaje húmedo y real.*  
   **\PN:** «No hace falta disfrazar un mal día. Mañana volvemos a probar otra mentira más limpia.»

---

### 3.2 Las 4 Formas Regionales Neo-Vértex

#### `MURKROW` NV (`MURKROW_1`) / `HONCHKROW` NV (`HONCHKROW_1`)
1. **Momento de calma:**  
   *Se posa en la antena del taller de Sora y deja caer junto a tus botas un tornillo de cobre y una lentilla ORÁCULO Lite rota.*  
   **\PN:** «¿Otro trofeo del tendido? Algún día un dron censal nos va a seguir hasta casa por culpa de tus colecciones.»
2. **Vínculo consolidado:**  
   *Eriza las plumas de cobre y suelta una chispa ámbar diminuta para encenderte la hornilla portátil bajo la lluvia.*  
   **\PN (sonrisa breve):** «Más útil que medio catálogo de SYNAPSE. Anda, quédate cerca del calor.»

#### `TRUBBISH` NV (`TRUBBISH_2`) / `GARBODOR` NV (`GARBODOR_2`)
1. **Momento de calma:**  
   *Sus placas base internas zumban con un ruido blanco suave que hace parpadear el indicador de señal de tu comunicador hasta dejarlo en cero.*  
   **\PN (pensamiento):** «Nació de todo lo que las torres tiraron al canal. Y ahora es la mejor jaula Faraday ambulante del equipo.»
2. **Vínculo consolidado:**  
   *Abre ligeramente una compuerta de estaño para mostrarte un condensador limpio que ha guardado intacto entre su chatarra y te lo empuja con cuidado.*  
   **\PN:** «La gente se aparta cuando pasas por la acera por el olor a soldadura vieja. Que se aparten: más sitio para nosotros.»

#### `NOIBAT` NV (`NOIBAT_1`) / `NOIVERN` NV (`NOIVERN_1`)
1. **Momento de calma:**  
   *Vibra con un zumbido grave casi inaudible en las orejas parabólicas; las gotas de lluvia en el cristal forman ondas concéntricas perfectas.*  
   **\PN:** «Frecuencia limpia de túnel... Estás buscando eco en la calle abierta, ¿verdad? Aquí arriba el cielo no responde igual.»
2. **Vínculo consolidado:**  
   *Se cuelga de una viga metálica sobre tu cabeza y emite un clic seco que silencia el pitido lejano de una sirena de vigilancia.*  
   **\PN:** «Zeta dice que eres el símbolo de Ruido Blanco. Tú solo buscas un sitio donde no te taladren los oídos.»

#### `BRONZOR` NV (`BRONZOR_1`) / `BRONZONG` NV (`BRONZONG_1`)
1. **Momento de calma:**  
   *Flota a un palmo del suelo helado; el número de grada grabado en su bronce conserva restos de pintura de un estadio demolido en 2088.*  
   **\PN (en voz baja):** «¿También te dejaron atrás cuando cerraron las puertas? Mi padre trabajaba en uno como ese.»
2. **Vínculo consolidado:**  
   *Emite un tañido sordo y grave que hace temblar la aguja de tu Visor Analógico, borrando la marca horaria durante dos segundos.*  
   **\PN:** «Cada vez que suenas así parece que todavía queda gente animando en las gradas vacías. Descansa un poco.»

---

### 3.3 Curva de Vínculo de un Pokémon `Descarte` (`ProtocoloCero::Descarte.descarte?(pkmn)`)

- **Fase 1 — Recelo (`happiness < 70`):**  
  *{1} retrocede dos pasos en cuanto sacas el Pokévial de la mochila y clava la vista en la pulsera metálica que roza la etiqueta `DESCARTE` de su ficha.*  
  **\PN:** «Tranquilo. Esto no es un escáner de eficiencia y no te voy a devolver a ninguna jaula de reciclaje. Quédate ahí si prefieres, te dejo la ración en el suelo.»
- **Fase 2 — Defensa ante curación (`happiness 70–139`):**  
  *Al notar el frío del spray curativo, {1} tensa los músculos como esperando un calambre de contención, pero suelta el aire de golpe al comprobar que solo alivia el golpe.*  
  **\PN (pensamiento):** «En los centros de Activos y Bienestar solo los arreglaban si daban retorno positivo. Le cuesta entender que alguien cure sin apuntar el coste.»
- **Fase 3 — Primera tregua (`happiness 140–199`):**  
  *{1} se acerca despacio mientras revisas los datos del Visor y apoya el peso contra tu mochila sin mirarte todavía a los ojos.*  
  **\PN:** «Tómate el tiempo que necesites. Nadie en este equipo tiene que justificar su puntuación para cenar caliente.»
- **Fase 4 — Vínculo analógico pleno (`happiness ≥ 200`):**  
  *{1} se planta delante de ti al oír el zumbido de un dron de SYNAPSE, sin temblar esta vez, esperando únicamente la señal de tu mano.*  
  **\PN:** «Te pusieron una etiqueta por debajo de treinta para borrarte del mapa. Y mírate ahora: eres el motivo por el que su máquina no nos puede leer.»

---

## 4. Boletines de Televisión, Radio de Onda Corta y Vallas Holográficas

### 4.1 Canal SYNAPSE 24h — 12 Noticiarios Completos (Propaganda Corporativa)

| ID | Momento de Campaña | Emisión Íntegra de **Canal SYNAPSE 24h** |
| :-: | :--- | :--- |
| **`TV-01`** | **Acto I — Prólogo / Remache** | **Presentador IA:** «Buenas noches, Paldea. El índice de lesiones evitables en el Circuito Oficial cierra el trimestre en un mínimo histórico del 0,8 %. Gracias a la actualización ORÁCULO Lite —gratuita en todas las clínicas de Activos y Bienestar—, cuatro de cada cinco nuevos entrenadores ya combaten con margen de seguridad certificado. En el plano deportivo, Julian Aster enlaza su victoria número cuatrocientas doce en el Estadio Cero. Recuerde: la certeza es una forma de cuidado.» |
| **`TV-02`** | **Acto I — Tras Insignia 1 (Nadia Voss)** | **Presentador IA:** «Boletín de mediodía desde Neo-Mesagosa. Durante las pruebas rutinarias de calibración en el Estadio Oficial de Nodo-7 se registró anoche una breve sobrecarga en los racks eléctricos tras el combate de un aspirante con licencia provisional analógica. La Líder Nadia Voss ha confirmado que ningún Pokémon sufrió daños y calificó el episodio de "curioso objeto de estudio estadístico". SYNAPSE recuerda que operar sin implante biométrico invalida la cobertura de seguro de tercer grado.» |
| **`TV-03`** | **Acto II — Fundición Cinder / Insignia 2** | **Presentador IA:** «Actualidad industrial en el oeste peninsular. La planta geotérmica de Fundición Cinder completa su tercer año consecutivo con reducción del 70 % en siniestralidad laboral gracias a la asignación algorítmica de turnos. Ante ciertos rumores de paros en los barracones del sector, la portavocía de SYNAPSE aclara que las bajas recientes responden únicamente a reubicaciones por baja eficiencia operativa y garantiza el suministro eléctrico hacia la Meseta Central.» |
| **`TV-04`** | **Acto II — Leudal Neón / Yui Amano** | **Presentador IA:** «Espectáculo y datos en Leudal Neón. El Estudio Holográfico sufrió anoche un corte de tres minutos durante la retransmisión en directo del combate de la Líder Yui Amano contra el aspirante analógico \PN. El departamento técnico atribuye la pérdida de imagen a un fallo de sincronización solar en los repetidores del viaducto. La propia artista ha emitido un comunicado pregrabado agradeciendo la preocupación de sus tres millones de seguidores.» |
| **`TV-05`** | **Acto II — Pico Crio / Semifinal Interrumpida** | **Presentador IA:** «Información meteorológica y sanitaria. Los Servidores Glaciares de Pico Crio amplían su capacidad de almacenamiento en frío para preservar especímenes de alto riesgo biológico bajo supervisión de la Dra. Ilse Havel. En noticias deportivas, el encuentro de exhibición del aspirante Kael Vance ha sido suspendido cautelarmente por mantenimiento de red en el Estadio Cero. El ranking de Vance se mantiene protegido mientras dure la revisión.» |
| **`TV-06`** | **Acto III — Insignias 6–8 / Cierre del Cráter** | **Presentador IA:** «Alerta informativa desde Torre Zafiro. Ante los recientes actos de interferencia electromagnética atribuidos al grupo ilegal Ruido Blanco y la filtración no verificada de documentos internos de Activos y Bienestar, Seguridad Cívica decreta perímetro restringido en el Acceso al Cráter Cero. La Directora de Operaciones Elena Moreau ha comparecido brevemente para tranquilizar a la ciudadanía: "Ningún ciudadano limpio verá alterados sus servicios esenciales".» |
| **`TV-07`** | **Acto III — Previo al Estadio Cero** | **Presentador IA:** «Edición especial desde Neo-Mesagosa. Tras la histórica derrota de la defensa de Torre Cénit y la caída del corredor Viktor Strand del consejo asesor, el aspirante analógico \PN asciende hacia el Estadio Cero sin cobertura de telemetría. Pese a la caída temporal de audiencia sintética en el Levante, la probabilidad de retención del título por parte del Campeón Julian Aster se sitúa en el 98,1 %. Permanezcan en sus domicilios y eviten frecuencias no homologadas.» |
| **`TV-08`** | **Final 1 — APAGÓN (Ruido Total)** | **Locutor de emergencia (sin sintonía):** «Atención. Los servidores primarios de ORÁCULO en el Cráter Cero han sufrido desconexión total. Las líneas de arbitraje automático, pagos biométricos y semaforización predictiva operan en modo manual. Los estadios regionales permanecen abiertos bajo responsabilidad civil de los municipios. Repetimos: no hay pronóstico disponible para el encuentro de hoy... Disculpen el silencio de estudio.» *(Corte a barras de estática).* |
| **`TV-09`** | **Final 2 — REFORMA (Protocolo Cero)** | **Presentadora humana (en plató sobrio):** «Buenas noches. Por primera vez en dieciséis años emitimos sin rótulo de probabilidad en pantalla. La Comisión de Regulación, respaldada por el testimonio del árbitro Dante Okoro y las actas del Inspector Ismael Orduña, ha asumido la auditoría pública del núcleo ORÁCULO. El sistema continuará operando exclusivamente como asistente médico voluntario en clínicas, quedando prohibido el perfilado de Descartes y el nudging en menores y deportistas.» |
| **`TV-10`** | **Final 3 — LIBRE ALBEDRÍO (Código Abierto)** | **Presentador:** «Seguimos sin confirmación oficial desde Torre Zafiro tras la liberación íntegra del código fuente de ORÁCULO en la red pública hace cuatro horas. Las primeras réplicas autónomas del modelo han comenzado a emitir mensajes contradictorios y predicciones abiertas que cambian según quién las consulte. Expertos en seguridad debaten si asistimos al nacimiento de una herramienta ciudadana o al fin de toda fiabilidad predictiva.» |
| **`TV-11`** | **Final 4 — CONTRATO (La Oferta de Elena)** | **Presentador IA:** «Nueva etapa para SYNAPSE Corp. Tras la jubilación voluntaria de Julian Aster, el nuevo responsable del Circuito Ético, \PN, y la Directora Elena Moreau han presentado la "Iniciativa Horizonte": un ORÁCULO v5 recalibrado que incorpora márgenes de variabilidad humana supervisada. Las acciones de Datos y Mercados repuntan un 12 % mientras los últimos focos de protesta en Remache aceptan los nuevos convenios de clínica.» |
| **`TV-12`** | **Final 5 — CICATRIZ (Implante Conservado)** | **Presentador IA:** «Estabilidad total en Paldea. Pese a la victoria técnica en el Estadio Cero, el análisis biométrico final confirma que el nuevo referente del Circuito mantiene activo su enlace ORÁCULO Lite desde el inicio de campaña. La Directora Elena Moreau ha celebrado el resultado como prueba de que "incluso la rebeldía más brillante acaba buscando el resguardo del cálculo". Las clínicas reabren mañana con normalidad.» |

---

### 4.2 Radio Ruido Blanco (Frecuencia 7.3 MHz) — 12 Emisiones Clandestinas

*(Alterna la voz rápida y mordaz de **Zeta** desde antenas móviles y la voz modulada y grave de **«Susurro»**).*

| ID | Momento | Emisión de **Radio Ruido Blanco — 7.3 MHz** |
| :-: | :--- | :--- |
| **`RB-01`** | **Acto I — Cabo Remache** | **Zeta:** *«Chssst— probando, ¿me copiáis en el muelle sur? Aquí Zeta en la 7.3, pinchando un repetidor caído de la Autovía Solar. Si alguien en Remache tiene aún un visor v1 en un cajón, no lo tiréis al agua. Esta noche han pasado dos furgones blancos por el callejón recogiendo Pokémon marcados por debajo de treinta. Dicen "reasignación". En mi pueblo eso se llama cubo de basura con logo bonito. Mantened los animales dentro.»* |
| **`RB-02`** | **Acto I — Tras Copa / Insignia 1** | **«Susurro»:** *«Frecuencia 7.3. Hace dos horas, un entrenador sin chip ha provocado un cero real en los racks de Nodo-7. Escuchad el dato que Canal SYNAPSE no va a leer en su telediario: durante seis segundos enteros, la cámara de la plaza mayor no supo hacia dónde girar. Eso es todo lo que hace falta para demostrar que el muro tiene grietas. No adoréis al chico; aprended qué hizo cuando la máquina le pidió que repitiera.»* |
| **`RB-03`** | **Acto II — Fundición Cinder** | **Zeta:** *«Vale, vale, vale, atentos en la cuenca oeste. A los mineros de Cinder que les acaban de mandar la carta de "optimización": no es culpa vuestra ni de vuestros Machop. Es un cálculo de seguro médico que decide que salís más caros a partir de los cincuenta años. Si veis pasar a un repartidor de Remache con un visor viejo colgando del cuello, echadle un cable. O mejor, prestadle un par de herramientas para que salten los aspersores.»* |
| **`RB-04`** | **Acto II — Leudal Neón** | **Zeta:** *«¿Visteis el apagón en directo del estudio de Lyra? ¡Tres minutos sin filtro! Tengo la captura de audio sin comprimir y os juro que la chavala estaba sonriendo cuando se fue la luz. Si los de Leudal seguís pagando cuotas por combates que ya vienen decididos desde el turno uno, al menos apostad a que el próximo guion también arde en directo. Coordenadas del Cyber-Café abiertas hasta las cuatro.»* |
| **`RB-05`** | **Acto II — Pico Crio** | **«Susurro»:** *«Sierra del Silicio. Temperatura exterior: catorce bajo cero. Temperatura en las cámaras inferiores de Pico Crio: ciento noventa y seis bajo cero en tanques de respaldo. No son muestras médicas, gente de Paldea. Son Pokémon vivos retenidos en estasis para no distorsionar las medias de eficiencia del Circuito. Buscad el expediente "Archivo 9". Si tenéis corazón y tenazas, ya sabéis dónde mirar.»* |
| **`RB-06`** | **Acto III — Filtración de Registro Sombra** | **Zeta:** *«¡Bomba en la 7.3! Acabamos de volcar parte del Registro Sombra en todas las pantallas del Mercado Gris que no tenían parche de seguridad. Cuarenta mil fichas de Pokémon Descarte vendidas a aseguradoras como si fueran chatarra de cobre. Los de arriba están cerrando la compuerta norte del Cráter Cero con drones de alerta roja. Si todavía queda alguien de la Comisión con sangre en las venas, que mueva el culo hoy o que cierre la oficina para siempre.»* |
| **`RB-07`** | **Acto III — Víspera de Estadio Cero** | **«Susurro»:** *«Última transmisión antes del salto de línea. El aspirante analógico ya cruza hacia el Cráter. No os pedimos que salgan barricadas a la calle si tenéis miedo por vuestras clínicas y vuestros hijos. Solo apagad esta noche la lentilla diez minutos. Mirad el techo oscuro de vuestro cuarto sin un porcentaje encima. Recordad lo que era no saber qué iba a pasar mañana.»* |
| **`RB-08`** | **Final 1 — APAGÓN** | **Zeta:** *«¡Se cayó! ¡Joder, se cayó todo el cielo azul! En Remache no funcionan los semáforos ni las cerraduras de las tiendas de lujo, y Tía Rosario lleva dos horas repartiendo caldo gratis en la calle porque las cocinas de gas no entienden de servidores. Va a ser duro limpiar el desastre de la red rota, lo sé. Pero oye... por primera vez desde que nací, nadie sabe quién va a ganar el partido de mañana.»* |
| **`RB-09`** | **Final 2 — REFORMA** | **«Susurro»:** *«Aquí «Susurro», por última vez bajo este nombre. No hemos quemado la casa, pero hemos tirado abajo las cerraduras de las habitaciones ocultas. Queda vigilancia por hacer: los consejos de administración siempre vuelven a crecer si dejas de mirar. Guardad la frecuencia 7.3 en la memoria del dial por si algún día vuelven a pedir silencio.»* |
| **`RB-10`** | **Final 3 — LIBRE ALBEDRÍO** | **Zeta:** *«¿Alguien entiende qué está pasando? El código de ORÁCULO anda suelto por toda la red y ayer un frigorífico en Leudal le deseó suerte a un Rattata salvaje. Nadie manda ya en la máquina, ni Elena ni nosotros. Da vértigo, no os voy a mentir. Pero prefiero un bicho raro hablando en abierto que un dios mudo cobrándonos alquiler por respirar.»* |
| **`RB-11`** | **Final 4 — CONTRATO** | **Zeta:** *«...Pues nada. Ya habéis visto la rueda de prensa. El de Remache ahora sale en el mismo plano gris perla que Elena Moreau, prometiendo un algoritmo "más humano". Qué queréis que os diga: los de la jaula de abajo seguimos siendo los mismos, solo han cambiado el color del collar. Ruido Blanco vuelve a la sombra. Nos vemos en los túneles.»* |
| **`RB-12`** | **Final 5 — CICATRIZ** | **«Susurro»:** *«Hay derrotas disfrazadas de victoria que duelen el doble. Luchaste sin guion, rompiste el estadio y al final dejaste el chip encendido detrás del ojo por miedo o por costumbre. La frecuencia 7.3 seguirá zumbando en el fondo de tu señal, \PN, cada vez que sientas que una decisión no fue del todo tuya.»* |

---

### 4.3 Vallas Holográficas Corporativas (20 Slogans Mutantes por Progresión)

| Tramo | ID | Texto exacto en Valla Holográfica (`Map105`, `Map115`, `Map111`, `Map120`, `Map128`) |
| :--- | :-: | :--- |
| **0–1 Medallas** *(Control sereno)* | **`VL-01`** | `ORÁCULO LITE: GRATIS HOY. SEGURO SIEMPRE. TU DECISIÓN, OPTIMIZADA.` |
| | **`VL-02`** | `87 % MENOS LESIONES EN PISTA. PORQUE AMAR A TU POKÉMON ES NO IMPROVISAR.` |
| | **`VL-03`** | `ESTADIO CERO: 412 VICTORIAS SIN SOBRESALTOS. CONFÍA EN EL CÁLCULO.` |
| **2–4 Medallas** *(Presión sutil)* | **`VL-04`** | `EL AZAR ES SOLO UN DATO SIN PROCESAR. ACTUALIZA TU VISOR A v3.` |
| | **`VL-05`** | `ACTIVOS Y BIENESTAR: CADA POKÉMON EN SU ÍNDICE, CADA CIUDAD EN SU ORDEN.` |
| | **`VL-06`** | `¿POR QUÉ ARRIESGAR EN UN CALLEJÓN CUANDO EL CIRCUITO GARANTIZA TU MARGEN?` |
| | **`VL-07`** | `FUNDICIÓN CINDER: EFICIENCIA TÉRMICA CERTIFICADA. ZERO HUELGAS, ZERO RIESGOS.` |
| **5–6 Medallas** *(Grieta mediática)* | **`VL-08`** | `LAS ANOMALÍAS ESTADÍSTICAS NO ALTERAN EL PRONÓSTICO ANUAL. MANTÉN LA CALMA.` |
| | **`VL-09`** | `SINTONIZAR FRECUENCIA 7.3 CONSTITUYE INFRACCIÓN DE TELEMETRÍA CÍVICA (ART. 14).` |
| | **`VL-10`** | `YUI AMANO v3.9: TU ARTISTA FAVORITA, SIN ERRORES DE DIRECTO.` |
| | **`VL-11`** | `NO TODOS LOS POKÉMON PERTENECEN AL CIRCUITO. CONFÍA EN EL PERFILADO.` |
| **7–8 Medallas** *(Estado de excepción)* | **`VL-12`** | `ACCESO AL CRÁTER CERO RESTRINGIDO POR MANTENIMIENTO DE ESTABILIDAD REGIONAL.` |
| | **`VL-13`** | `LOS DATOS DE MERCADO GRIS NO VERIFICADOS SON PROPAGANDA DEL SUBSUELO.` |
| | **`VL-14`** | `EL DESFASE ES PASAJERO. LA SEGURIDAD ES PERMANENTE.` |
| | **`VL-15`** | `ESTADIO CERO — GRAN FINAL: PROBABILIDAD DEL CAMPEÓN 98,1 %. ASISTE SIN DUDAR.` |
| **Final 1 — Apagón** | **`VL-16`** | `[SIN SEÑAL DE SERVIDOR — PANEL EN MODO DE AHORRO ELÉCTRICO MUNICIPAL]` |
| **Final 2 — Reforma** | **`VL-17`** | `PROTOCOLO CERO: AUDITORÍA PÚBLICA ACTIVA. EL VISOR ASISTE; EL ENTRENADOR DECIDE.` |
| **Final 3 — Libre Albedrío** | **`VL-18`** | `NÚCLEO EN CÓDIGO ABIERTO // PROBABILIDAD DE MAÑANA: [CONSTRUYENDO EN TIEMPO REAL]` |
| **Final 4 — Contrato** | **`VL-19`** | `SYNAPSE HORIZONTE: EFICIENCIA CON ROSTRO HUMANO. BIENVENIDO AL NUEVO CIRCUITO.` |
| **Final 5 — Cicatriz** | **`VL-20`** | `EL CAMPEÓN LLEVA LITE. ¿Y TÚ? ACTUALIZA TU PERFIL EN LA CLÍNICA MÁS CERCANA.` |

---

## 5. Llamadas de Comunicador de Bolsillo (Holocaller / Radio Analógica)

> **Convención técnica:** Las llamadas automáticas se disparan en `on_enter_map` o tras cruzar un trigger de historia (cuando `SW` correspondiente está OFF). Las opcionales aparecen como aviso parpadeante `[LLAMADA ENTRANTE]` en el HUD del comunicador.

| ID | Emisor | Disparador / Condición | Tipo |
| :-: | :--- | :--- | :---: |
| **`CALL-01`** | **Sora Kuroda** | Tras la 1ª derrota de Ari o al bajar la Confianza `< 40%` por 1ª vez (`Acto I`) | Automática |
| **`CALL-02`** | **Tía Rosario** | Al pisar `Map104` Ruta 1 o entrar a `Map105` Neo-Mesagosa (`Acto I`) | Automática |
| **`CALL-03`** | **Kael Vance** | Tras `SW_KAEL1_COMPLETO` al entrar en Neo-Mesagosa (`Acto I`) | Opcional |
| **`CALL-04`** | **Zeta** | Al obtener `SW_LICENCIA_PROVISIONAL` / entrar en `Map105` (`Acto I`) | Automática |
| **`CALL-05`** | **Inspector Ismael Orduña** | En `Map105` tras ganar a Nadia Voss (`SW_INSIGNIA_NODO`, `Acto I/II`) | Automática |
| **`CALL-06`** | **Nadia Voss** *(topo `D3`)* | **Solo si `SW_NADIA_DATOS == OFF`** al entrar en `Map110`/`Map111` (`Acto II`) | Automática |
| **`CALL-07`** | **Tía Rosario** | En `Map111` o `Map115` tras redada de drones en Cabo Remache (`Acto II`) | Opcional |
| **`CALL-08`** | **Sora Kuroda** | Antes de desafiar a Mateo Cinder en `Map111` (`Acto II`) | Opcional |
| **`CALL-09`** | **Zeta** | Al entrar en `Map115` Leudal Neón / `Map117` Cyber-Café (`Acto II`) | Automática |
| **`CALL-10`** | **Kael Vance** | Tras la semifinal interrumpida / antes de Pico Crio (`Acto II`) | Automática |
| **`CALL-11`** | **Inspector Ismael Orduña** | Tras obtener la 4ª/5ª Insignia, filtrando pistas sobre el Registro Sombra (`Acto II/III`) | Opcional |
| **`CALL-12`** | **Zeta** | En `Map120` Pico Crio / `Map123` Ruta 5 sobre «Archivo 9» y Enclave Raíz (`Acto II/III`) | Opcional |
| **`CALL-13`** | **Nadia Voss** *(topo `D3`)* | **Solo si `SW_NADIA_DATOS == OFF`** al llegar a `Map126` Acceso al Cráter (`Acto III`) | Automática |
| **`CALL-14`** | **Sora Kuroda** | En `Map126` antes de cruzar hacia el Núcleo / confesión parcial (`Acto III`) | Automática |
| **`CALL-15`** | **Kael Vance** | Última llamada breve antes del encuentro `D9` en el Puente Cuántico (`Acto III`) | Automática |
| **`CALL-16`** | **Tía Rosario** | Antes de subir al elevador de `Map128` Estadio Cero (`Acto III`) | Opcional |

---

### 5.1 Guiones Íntegros de las 16 Llamadas

#### `CALL-01` · Sora Kuroda — *Técnica tras el primer tropiezo*
> **Sora:** «Me ha saltado el registro de frecuencia de tu Visor. ¿Te han barrido o has estado a punto de comerte la lona? Mm. Escucha: no intentes ganar a ORÁCULO a base de fuerza bruta el primer turno. Un ataque de estado aunque sea feo, o cambiar a un bicho que aguante el golpe previsto, rompe más curvas que el mejor crítico. Vuelve a mirar qué hiciste en los últimos tres turnos antes de mover.»  
> **Opciones de Ari:**  
> - `[A · Seco]` «Lo tengo medido. No volveré a repetir ataque.» → *Sora:* «Bien. La rabia sirve para apretar los dientes, no para pulsar botones.»  
> - `[B · Humano]` «Se me escapó por un pelo. El Visor ayuda, pero agobia.» → *Sora:* «Es un voltímetro, \PN, no un jefe. Si te estorba, míralo solo entre turnos.»

#### `CALL-02` · Tía Rosario — *Comida y techo en la capital*
> **Rosario:** «Hijo mío, ¿sigues entero ahí arriba? Aquí lleva lloviendo desde las tres y el puesto de la esquina casi se queda sin gas. No me digas "estoy bien" como tu padre cuando se dejaba el termo en casa. ¿Has comido algo caliente desde que saliste de Remache o llevas todo el día a base de barritas sintéticas?»  
> **Opciones de Ari:**  
> - `[A · Humano]` «Compré un caldo en la esquina, Rosario. De verdad.» → *Rosario:* «Más te vale, que en las clínicas de cristal no curan las tripas vacías. Cuida al bicho también.»  
> - `[B · Ruido]` «Aquí arriba hasta el café lleva código QR, pero sobrevivo.» → *Rosario:* «Pues guárdame una caja de esas para reírme yo. Y no hables alto cerca de los drones azules.»

#### `CALL-03` · Kael Vance — *Justificación tras Cabo Remache*
> **Kael:** «Oye. Quiero dejar una cosa clara antes de que te creas que esto va de ego. Si vuelves a cruzarte conmigo delante de un analista de Torre Zafiro, no me hables como si estuviéramos en el muelle comiendo pipas. Aquí todo cuenta para el contrato de Mina. Para ser exactos, ayer le subieron la dosis del broncodilatador y la factura del mes que viene cuesta más que todo tu taller.»  
> **Opciones de Ari:**  
> - `[A · Seco]` «Cada uno paga sus facturas como puede, Kael.» → *Kael:* «...Sí. Exacto. Me alegra que al menos tú no hagas discursos.»  
> - `[B · Humano]` «Si necesitas algo para Mina que no pase por su firma, dilo.» → *Kael:* «*(pausa larga)* No hay nada fuera de su firma ya, \PN. Cuelga antes de que registre la duración de la llamada.»

#### `CALL-04` · Zeta — *Memes ácidos y coordenadas del Mercado Negro*
> **Zeta:** «¡Eyyy, leyenda sin chip! Te acabo de mandar al mapa una foto editada de la fachada de Torre SYNAPSE con nariz de Voltorb, pero si la abres cerca de un guardia te multan por delito estético. Escucha: en la esquina suroeste de Neo-Mesagosa, detrás del túnel viejo del monorraíl, hay una escotilla con neón magenta. Di que vienes de la 7.3 y pregunta por Don Rufino. Tiene hardware que no pita en los arcos.»

#### `CALL-05` · Inspector Ismael Orduña — *Aviso de control en Neo-Mesagosa*
> **Orduña:** «Disculpe la molestia, \PN... soy Ismael Orduña, de la Comisión de Regulación. Hablo desde una cabina fija de papel moneda para que no salte el registro. Después de lo de Nodo-7, Seguridad Cívica ha autorizado redadas de verificación aleatoria en las pasarelas de la plaza. Tu Licencia Provisional es legal bajo la Exención Analógica, pero no provoques a las patrullas si llevas encima chips sin homologar. Guárdate las copias de respaldo fuera del bolsillo principal.»

#### `CALL-06` · Nadia Voss *(solo si `SW_NADIA_DATOS == OFF`)* — *Topo silenciosa en Acto II*
> **Nadia:** «Canal encriptado de un solo uso. Soy Nadia. Gracias por no exponerme con aquel informe... aún conservo acceso de nivel tres en la red de distribución. Si vas hacia Fundición Cinder por el Cañón de Cobre, he dejado desactivadas dos balizas termográficas en la pasarela alta. Y ten cuidado con el auditor Soren: lleva un Porygon2 que no obedece a modelos estándar.»  
> **Opciones de Ari:**  
> - `[A · Seco]` «Recibido. Borra este registro en cuanto cuelgues.» → *Nadia:* «Ya está programado el borrado. Suerte ahí fuera.»  
> - `[B · Humano]` «¿Cómo aguantas ahí dentro sabiendo lo del Registro Descarte?» → *Nadia:* «Haciendo de contrapeso donde nadie mira. Es más útil que dar portazos.»

#### `CALL-07` · Tía Rosario — *Redada de drones en Cabo Remache*
> **Rosario:** «\PN, no te asustes, pero te aviso por si te llegan rumores raros: esta mañana bajaron cuatro drones censales al puerto buscando a "colaboradores de frecuencia pirata". Tu cuarto está intacto, yo escondí las piezas viejas de tu padre debajo de los sacos de harina. Aquí todos cerramos la persiana a tiempo. Tú sigue subiendo tranquilo y no mires atrás.»

#### `CALL-08` · Sora Kuroda — *Antes de Fundición Cinder*
> **Sora:** «Si vas a entrar en el alto horno de Mateo, recuerda que ese hombre no pelea por vanidad ni por puntos de ranking. Pelea para que treinta familias sigan cobrando el viernes. Su Torkoal planta el sol en el primer turno para barrerte antes de que pienses. Si llevas algo para mojarle la pólvora o provocar el desfase, guárdalo para cuando saque el fuego pesado. Y no le des sermones al terminar; ya sabe lo que cuesta su nómina.»

#### `CALL-09` · Zeta — *Coordenadas de Leudal y Cyber-Café*
> **Zeta:** «Vale, vale, vale, ¿ya hueles el ozono dulce de Leudal Neón? Este sitio parece un escaparate de caramelos, pero los canales están podridos de cables de apuestas fantasma. Pásate por el Cyber-Café "Pixel & Pulso" en la isla oeste antes de meterte en el Estudio Holográfico. Tengo un café frío pagado y tres paquetes interceptados sobre lo que están congelando en Pico Crio.»

#### `CALL-10` · Kael Vance — *Lapsos de memoria en Acto II*
> **Kael:** «\PN... ¿tú te acuerdas de qué color era la puerta del taller de Sora antes de que la pintaran de negro? No importa, qué estupidez. Acabo de salir de calibración en Torre Zafiro y... el médico dice que es normal no recordar dos días enteros cuando ajustan los umbrales de v4. Dice que solo borran ruido emocional para que Lucario y yo no dudemos en pista. Pero tengo miedo de que un día borren algo que quería recordar.»  
> **Opciones de Ari:**  
> - `[A · Humano]` «Quítate esa porquería de la sien, Kael. Todavía estás a tiempo.» → *Kael:* «¿Y quién paga el hospital de Mina la semana que viene? ¿Tú? No hables si no tienes respuesta.»  
> - `[B · Ruido]` «Cada vez que te dicen "es por tu bien", te están robando un trozo.» → *Kael:* «Cállate. No quiero oír a Ruido Blanco con tu voz.»

#### `CALL-11` · Inspector Ismael Orduña — *Pista legal sobre el Registro Sombra*
> **Orduña:** «\PN, soy Orduña otra vez. He conseguido abrir expediente reservado, pero el Consejo de la Comisión me exige prueba documental íntegra, no fragmentos. Si en algún momento te cruzas con un corredor llamado Viktor Strand en el Mercado Gris, no le compres la moral: busca el archivo maestro de Descartes. Si ese documento llega a mi mesa firmado, ni Elena Moreau podrá archivar el sumario.»

#### `CALL-12` · Zeta — *Coordenadas de «Archivo 9» y Senda Desconectada*
> **Zeta:** «Escucha rápido que me queda poca batería en el repetidor de montaña: en la Cámara Criogénica de Pico Crio busca la cápsula lateral marcada como "Archivo 9". No es un servidor, es un Pokémon Descarte con Antitelemetría pura que Ilse no se atreve ni a soltar ni a borrar. Y cuando salgas de allí, tira hacia el oeste por la valla rota hasta que tu comunicador pierda toda cobertura: ahí empieza Enclave Raíz.»

#### `CALL-13` · Nadia Voss *(solo si `SW_NADIA_DATOS == OFF`)* — *Bypass en Acceso al Cráter (`Map126`)*
> **Nadia:** «Acabo de quemar mi última credencial interna para abrirte el registro de mantenimiento del sector sur del Cráter. La puerta ya no bloqueará tu licencia provisional. Si ves a Elena ahí abajo, dile... no, no le digas nada de mi parte. Solo haz lo que creas justo antes de que conviertan toda la región en una sala acolchada.»

#### `CALL-14` · Sora Kuroda — *La verdad de Ciudad Brasa antes del Núcleo*
> **Sora:** «Antes de que bajes por ese ascensor del Cráter, mereces saber algo que nunca te conté en el taller. En Ciudad Brasa, en el 57, la jugada impredecible que mató a la hija de Elena salió de mi boca. Yo entrenaba a Lía. Yo le dije que no mirara los números y que arriesgara. Por eso no odio a Elena aunque lleve treinta años intentando borrarme el oficio. Baja sabiendo que la libertad sin cuidado también rompe cosas, \PN. No repitas mi soberbia.»

#### `CALL-15` · Kael Vance — *Antes del Puente Cuántico (`D9`)*
> **Kael:** «Estoy arriba del puente mirando las luces del Cráter. Me han dado la orden final de cerrarte el paso y el implante me está pidiendo que sea frío y eficiente. Pero no voy a tenderte ninguna emboscada por la espalda. Sube cuando hayas curado al equipo. Nos lo debemos cara a cara, sin cámaras delante.»

#### `CALL-16` · Tía Rosario — *Última llamada antes de Estadio Cero*
> **Rosario:** «No te entretengo, hijo. Todo Cabo Remache está mirando las pantallas rotas del muelle aunque no sepamos qué va a salir hoy de ese estadio gigante. Tu padre decía siempre que un buen técnico no es el que nunca falla, sino el que no abandona la máquina cuando echa humo. Vuelve entero a cenar cuando acabe todo esto. La persiana del puesto se queda levantada para ti.»

---

## 6. Entradas de Pokédex Adultas — «Registro Neo-Vértex 2089» (16 Especies)

> **Formato dual canónico (`GDD.md` §10):** cada especie combina la **Ficha Corporativa SYNAPSE** *(fría, con Índice de Eficiencia IE y etiqueta de Activos y Bienestar)* y la **Nota de Campo Analógica** *(observación directa de Sora, Rosario o Ari desde el Subsuelo)*.

### 1. `MURKROW` — Forma Regional Neo-Vértex (`[MURKROW,1]`)
- **Categoría:** Cuervo de Repetidor · **Tipos:** `Siniestro / Eléctrico` · **Hábitat:** Cabo Remache, Ruta 1, Techos de Nodo-7.
- **Ficha Corporativa SYNAPSE (`IE 44 · Etiqueta: Observación`):**  
  «Especie invasora urbana adaptada a torres de microondas. Sus filamentos cobrizos acumulan estática de 400 V que distorsiona lectores RFID municipales y cámaras de Seguridad Cívica. Se recomienda dispersión acústica en nodos troncales.»
- **Nota de Campo Analógica:**  
  «Saben exactamente qué cables de un poste llevan corriente limpia y cuáles pertenecen a drones censales. En Remache les dejamos tornillos brillantes en los alféizares; a cambio, nos avisan con un chasquido seco veinte segundos antes de que baje una patrulla.»

### 2. `HONCHKROW` — Forma Regional Neo-Vértex (`[HONCHKROW,1]`)
- **Categoría:** Jefe de Apagón · **Tipos:** `Siniestro / Eléctrico` · **Evolución:** Piedra Trueno o Piedra Noche.
- **Ficha Corporativa SYNAPSE (`IE 61 · Etiqueta: Estándar — Riesgo de Red`):**  
  «Lidera bandadas de Murkrow NV en maniobras coordinadas de saturación electromagnética. Un solo ejemplar posado sobre una subestación puede introducir hasta un 35 % de latencia en el enlace ORÁCULO local.»
- **Nota de Campo Analógica:**  
  «Cuando un Honchkrow NV abre las alas sobre un tejado, hasta el Visor Analógico vibra como una radio mal sintonizada. No destruyen las antenas: simplemente cantan en la frecuencia exacta para que las torres de cristal no oigan nada más.»

### 3. `TRUBBISH` — Forma Regional Neo-Vértex (`[TRUBBISH,2]`)
- **Categoría:** E-Waste Faraday · **Tipos:** `Veneno / Acero` · **Hábitat:** Callejones de Remache, Conductos del Silicio.
- **Ficha Corporativa SYNAPSE (`IE 19 · Etiqueta: Descarte Automático`):**  
  «Amalgama biológico-industrial formada por placas base fracturadas, condensadores de plomo y carcasas de visores ORÁCULO Lite desechados. Su envoltura metálica impide el perfilado biométrico remoto.»
- **Nota de Campo Analógica:**  
  «Nace de la obsolescencia programada de Torre Zafiro. Los niños del puerto los ahuyentaban hasta que descubrieron que dormir cerca de uno te mantiene invisible para los drones nocturnos. No huele a basura orgánica: huele a estaño caliente y lluvia.»

### 4. `GARBODOR` — Forma Regional Neo-Vértex (`[GARBODOR,2]`)
- **Categoría:** Blindaje Residual · **Tipos:** `Veneno / Acero` · **Evolución:** Nivel 32.
- **Ficha Corporativa SYNAPSE (`IE 26 · Etiqueta: Descarte — Contención Obligatoria`):**  
  «Consolida chatarra electrónica mediante soldadura ácida interna hasta formar una jaula de Faraday móvil. Su mera proximidad degrada enlaces inalámbricos en un radio de diez metros.»
- **Nota de Campo Analógica:**  
  «Un Garbodor NV es una catedral de todo lo que las corporaciones juraron que era reciclable. Cuando estira el brazo de cobre, no busca pelear: suele ofrecerte un fusible sano que encontró en la alcantarilla.»

### 5. `NOIBAT` — Forma Regional Neo-Vértex (`[NOIBAT,1]`)
- **Categoría:** Eco de Túnel · **Tipos:** `Normal / Dragón` · **Hábitat:** Línea 0 (Metro Abandonado), Sierra del Silicio.
- **Ficha Corporativa SYNAPSE (`IE 48 · Etiqueta: Observación`):**  
  «Mutación acústica documentada en túneles ferroviarios clausurados. Sus pabellones auriculares emiten ráfagas de ruido blanco a 110 dB que anulan sistemas de cancelación activa y reconocimiento de voz.»
- **Nota de Campo Analógica:**  
  «En los túneles de la Línea 0 no sobrevive la luz continua, así que aprendieron a dibujar las paredes gritando estática pura. Si uno te sigue en la oscuridad, te avisa de dónde hay charcos de ácido mucho antes de que los pises.»

### 6. `NOIVERN` — Forma Regional Neo-Vértex (`[NOIVERN,1]`)
- **Categoría:** Pulso Blanco · **Tipos:** `Normal / Dragón` · **Evolución:** Nivel 40.
- **Ficha Corporativa SYNAPSE (`IE 74 · Etiqueta: Restringido`):**  
  «El grupo ilegal Colectivo Ruido Blanco adoptó su espectro acústico como emblema. Sus ondas de choque corrompen micrófonos biométricos y provocan pérdida temporal de calibración en implantes v2 y v3.»
- **Nota de Campo Analógica:**  
  «Verlo planear entre los arcos rotos de la autovía es entender por qué Zeta eligió su nombre. Un solo aleteo seguido de un chasquido sónico basta para dejar mudas cinco pantallas publicitarias a la vez.»

### 7. `BRONZOR` — Forma Regional Neo-Vértex (`[BRONZOR,1]`)
- **Categoría:** Placa de Estadio · **Tipos:** `Acero / Fantasma` · **Hábitat:** Canales de Refrigeración, Viaducto del Levante, Sierra del Silicio.
- **Ficha Corporativa SYNAPSE (`IE 31 · Etiqueta: Observación / Retirada`):**  
  «Aleación de bronce corroído procedente de revestimientos de estadios clausurados tras 2080, recubierta de escarcha conductora. Su campo magnético altera relojes de precisión en quince metros a la redonda.»
- **Nota de Campo Analógica:**  
  «Si limpias el óxido de su espalda todavía puedes leer números de sector y restos de pintura de grada. En los canales fríos debajo de Nodo-7 flotan en silencio como lápidas de los partidos que nadie volvió a jugar.»

### 8. `BRONZONG` — Forma Regional Neo-Vértex (`[BRONZONG,1]`)
- **Categoría:** Campana del Silencio · **Tipos:** `Acero / Fantasma` · **Evolución:** Nivel 33.
- **Ficha Corporativa SYNAPSE (`IE 52 · Etiqueta: Estándar — Anomalía EM`):**  
  «Sus vibraciones de baja frecuencia generan interferencia persistente en sincronizaciones de red. Las clínicas SYNAPSE recomiendan mantenerlo fuera de salas de diagnóstico biométrico.»
- **Nota de Campo Analógica:**  
  «En el Subsuelo juran que cuando un Bronzong NV tañe de madrugada, los altavoces muertos devuelven por un segundo el rugido real de ochenta mil personas en la grada. Luego vuelve la lluvia y solo queda el eco del metal.»

### 9. `HOUNDOUR`
- **Categoría:** Sabueso de Muelle · **Tipos:** `Siniestro / Fuego` · **Hábitat:** Cabo Remache, zonas industriales del oeste.
- **Ficha Corporativa SYNAPSE (`IE 66 · Etiqueta: Estándar`):**  
  «Utilizado históricamente en vigilancia nocturna de muelles. Su temperamento territorial y respuesta térmica variable generan desviaciones moderadas en modelos predictivos de combate cercano.»
- **Nota de Campo Analógica:**  
  «Un perro fiel no necesita implante para saber quién trae hambre y quién trae malas intenciones. Los de Tía Rosario avisan cuando alguien extraño pisa el callejón mucho antes de que aparezca en ningún radar.»

### 10. `TIMBURR`
- **Categoría:** Obrero de Viga · **Tipos:** `Lucha` · **Hábitat:** Fundición Cinder, obras portuarias de Cabo Remache.
- **Ficha Corporativa SYNAPSE (`IE 58 · Etiqueta: Estándar — Sustituible`):**  
  «Especie de carga desplazada progresivamente en obra civil por brazos hidráulicos automatizados desde 2079. Mantiene apego conductual a vigas estructurales obsoletas.»
- **Nota de Campo Analógica:**  
  «Cuando SYNAPSE metió grúas autónomas en los astilleros, decenas de Timburr se quedaron esperando turno frente a verjas cerradas sin soltar su madero. No son máquinas de fuerza; son cuadrilla con memoria.»

### 11. `ZORUA`
- **Categoría:** Sombra Analógica · **Tipos:** `Siniestro` · **Hábitat:** Callejones sin cámara, Enclave Raíz, Senda Desconectada.
- **Ficha Corporativa SYNAPSE (`IE 28 · Etiqueta: Descarte Frecuente`):**  
  «Su habilidad Ilusión falsifica firmas visuales y térmicas iniciales, reduciendo la precisión de ORÁCULO v2/v3 hasta un 40 % en el primer intercambio. Clasificado como activo de alto riesgo estadístico.»
- **Nota de Campo Analógica:**  
  «Para los analistas es un error de lectura; para cualquiera que haya vivido perseguido por drones es el maestro más listo del callejón. Nunca adopta la forma de quien teme, sino la de quien el vigilante espera ver.»

### 12. `RIOLU` / `LUCARIO`
- **Categoría:** Lector de Pulso · **Tipos:** `Lucha / Acero` *(Lucario)* · **Vínculo clave:** Kael Vance.
- **Ficha Corporativa SYNAPSE (`IE 91 · Etiqueta: Premium`):**  
  «Capaz de cuantificar ondas bioeléctricas emocionales. En combinación con implante cortical v4 forma el tándem de respuesta más preciso registrado en la Academia de Neo-Mesagosa.»
- **Nota de Campo Analógica:**  
  «Qué ironía que SYNAPSE presuma de Lucario como arma de precisión. Un animal que lee el aura sabe perfectamente cuando su entrenador está mintiéndose a sí mismo para no escuchar lo que le dicta la sien.»

### 13. `PORYGON2` / `PORYGON-Z`
- **Categoría:** Constructo de Telemetría · **Tipos:** `Normal` · **Hábitat:** Servidores de Torre Zafiro, Núcleo del Cráter Cero.
- **Ficha Corporativa SYNAPSE (`IE 95 · Etiqueta: Premium — Activo de Sistema`):**  
  «Entidad sintética optimizada para auditoría de datos y cálculo paralelo en tiempo real. Porygon2 mantiene integridad de paquete estable; su evolución a Porygon-Z suele indicar exposición a parches no homologados.»
- **Nota de Campo Analógica:**  
  «Si ves un Porygon-Z temblando fuera de un rack de Torre Zafiro, mira si tiene los bordes pixelados en magenta. O se ha escapado de una sala blanca, o Ruido Blanco le ha enseñado lo que significa dudar.»

### 14. `FERROTHORN` («Génesis»)
- **Categoría:** Espino Sintético · **Tipos:** `Planta / Acero` · **Vínculo clave:** Camila Reyes-Ortega (`Map125`).
- **Ficha Corporativa SYNAPSE (`IE 97 · Etiqueta: Premium Experimental`):**  
  «Variante genética desarrollada en laboratorio con supresión selectiva de nociceptores periféricos. Tolerancia máxima a desgaste prolongado en pista sin caída de rendimiento por dolor.»
- **Nota de Campo Analógica:**  
  «Brilla distinto bajo las lámparas del invernadero y no parpadea ni frente a las llamas. Camila lo cuidó como a un hijo herido, pero todavía se le nota en los ojos que sabe lo que le quitaron antes de que pudiera decir que no.»

### 15. `ABSOL`
- **Categoría:** Testigo de Catástrofe · **Tipos:** `Siniestro` · **Vínculo clave:** Sora Kuroda (`Map102`).
- **Ficha Corporativa SYNAPSE (`IE 41 · Etiqueta: Observación — Sesgo de Alarma`):**  
  «Su presencia suele correlacionarse con anomalías previas a incidentes graves. En entornos urbanos sin supervisión tiende a provocar pánico infundado entre ciudadanos limpios.»
- **Nota de Campo Analógica:**  
  «El de Sora tiene el cuerno astillado desde 2057 y la pata izquierda algo rígida cuando refresca el mar. No trae tragedias, como dicen arriba: intenta avisar de ellas a gente que prefiere mirar las estadísticas hasta que se cae el techo.»

### 16. `ROTOM`
- **Categoría:** Parásito de Red · **Tipos:** `Eléctrico / Fantasma` · **Hábitat:** Nodos de datos, talleres del Subsuelo, Leudal Neón.
- **Ficha Corporativa SYNAPSE (`IE 79 · Etiqueta: Estándar — Vigilancia de Intrusión`):**  
  «Plasma eléctrico capaz de infiltrar electrodomésticos, terminales de estadio y módulos de visor. Requiere aislamiento de jaula Faraday en instalaciones críticas de ORÁCULO Labs.»
- **Nota de Campo Analógica:**  
  «En el taller de Sora vive uno dentro de una tostadora desguazada que hace saltar chispas cada vez que alguien dice "optimización" en la tele. No es un virus: es la única electricidad de Paldea que todavía se ríe de las contraseñas.»

---

*Fin de `07_SISTEMA_COMBATE_RADIO_Y_TEXTOS_MUNDO.md` — Volumen completo listo para implementación en `Plugins/ProtocoloCero/` y eventos de `Map100`–`Map128`.*
