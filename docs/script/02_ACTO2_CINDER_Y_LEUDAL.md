# ACTO II (RAMAS OESTE Y ESTE) — «CENIZA Y ESPEJISMO» · Guion Jugable Completo

> **Juego:** *Pokémon: Protocolo Cero* (Paldea 2089 · Público adulto +16 · Español de España)  
> **Alcance de este volumen:**
> - **Bloque A — Rama Oeste:** `Map110` Ruta 2 (Cañón de Cobre) → `Map111` Fundición Cinder → `Map113` Clínica Industrial → `Map112` Estadio de la Forja (**Combate Rival #3: Kael Vance**, **Líder 2: Mateo Cinder — Insignia Fundición** y **Decisión `D4`**).
> - **Bloque B — Rama Este:** `Map114` Ruta 3 (Viaducto del Levante) → `Map115` Leudal Neón → `Map116` Estudio Holográfico → `Map117` Cyber-Café & Salón Recreativo → `Map118` Clínica Costera / Azotea (**Mensajero de «Susurro»**, **Líder 5: Yui Amano — Insignia Espejismo**, **Líder 6: Viktor Strand — Insignia Mercado** y **Decisión `D8`**).
>
> **Documentos hermanos:** [`CHARACTERS_AND_FACTIONS.md`](../design/CHARACTERS_AND_FACTIONS.md) · [`WORLD_LORE.md`](../design/WORLD_LORE.md) · [`PALDEA_2089_MASTER_ATLAS.md`](../world/PALDEA_2089_MASTER_ATLAS.md) · [`BALANCE_AND_PROGRESSION.md`](../design/BALANCE_AND_PROGRESSION.md) · [`03_ACTO2_CRIO_RAIZ_Y_TRIBUNAL.md`](03_ACTO2_CRIO_RAIZ_Y_TRIBUNAL.md)

---

## 0. CONVENCIONES, ESTADO Y VARIABLES DEL ACTO II (OESTE / ESTE)

### 0.1 Convenciones de Guion Jugable (RPG Maker XP / Essentials v21.1)
- **`\PN`** = nombre del jugador (por defecto **Ari**). En este guion aparece como **Ari** para lectura fluida; al importar a eventos, sustituir por `\PN` cuando otro personaje le nombra.
- **Códigos de color Essentials:** `\c[1]` cian (ORÁCULO / telemetría SYNAPSE) · `\c[2]` rojo (alertas / Descarte / DESFASE) · `\c[6]` ámbar (Subsuelo / Fundición / radio analógica) · `\c[5]` magenta (Leudal Neón / Ruido Blanco) · `\c[0]` texto normal.
- **Registros elegibles de Ari:**
  - **`[A]` Pragmático / Seco** → suma `+1` a `VAR_TONO_S` (`214`).
  - **`[B]` Empático / Humano** → suma `+1` a `VAR_TONO_H` (`215`).
  - **`[C]` Desafiante / Ruido** → suma `+1` a `VAR_TONO_R` (`216`).
- **Acotaciones técnicas:** `[BGM:]`, `[SFX:]`, `[FX:]`, `[CLIMA:]` y `[EVENTO:]` están listos para traslación directa a eventos y al plugin `LA BASE DE SKY/Plugins/ProtocoloCero/` (`008_BossCinematics.rb`, `011_CyberpunkAtmosphere.rb`).
- **Nota de progresión entre bloques:** El **Bloque A (Fundición Cinder, Líder 2)** ocurre inmediatamente tras el Acto I y la derrota de Nadia Voss. El **Bloque B (Leudal Neón, Líderes 5 y 6)** se sitúa tras los arcos intermedios de Pico Crio (Líder 3, Ilse Havel) y el Tribunal del Circuito en Neo-Mesagosa (Líder 4, Dante Okoro), recogidos en `03_ACTO2_CRIO_RAIZ_Y_TRIBUNAL.md`.

### 0.2 Interruptores y Variables (Sincronizados con `00_BIBLIA_NARRATIVA_Y_DECISIONES.md`)

| ID | Nombre | Significado |
| :---: | :--- | :--- |
| `SW 263` | `SW_INSIGNIA_FUNDICION` | *(Canónico)* Mateo Cinder derrotado · Insignia Fundición (`$player.badges[1] = true`) |
| `SW 266` | `SW_INSIGNIA_ESPEJISMO` | *(Canónico)* Yui Amano derrotada en directo · Insignia Espejismo (`$player.badges[4] = true`) |
| `SW 267` | `SW_INSIGNIA_MERCADO` | *(Canónico)* Viktor Strand derrotado · Insignia Mercado (`$player.badges[5] = true`) |
| `SW 276` | `SW_RUTA2_RADIO_SORA` | Escena 2.1 completada (radio con Sora sobre automatización y ERE) |
| `SW 277` | `SW_CINDER_DESCARTES_VISTOS` | Escena 2.2A completada (muelle de carga de Descartes < 82 %) |
| `SW 278` | `SW_FACTURA_MINA_LEIDA` | Escena 2.2B completada (factura médica de Mina Vance encontrada en `Map113`) |
| `SW 279` | `SW_KAEL3_COMPLETO` | Escena 2.3 completada (duelo en la Pasarela de la Fundición) |
| `SW 280` | `SW_KAEL3_CONFRONTO_MINA` | Ari confrontó a Kael con las facturas de Mina en `Map111` |
| `SW 281` | `SW_FORJA_VALVULAS_OK` | Puzle de las 3 válvulas térmicas (`V1`, `V2`, `V3`) resuelto en `Map112` |
| `SW 282` | `SW_D4_HUELGA` | **D4 — Rama A** (`VAR 222 = 1`): Ari apoyó la huelga-sabotaje retransmitida de Mateo |
| `SW 283` | `SW_D4_COMISION` | **D4 — Rama B** (`VAR 222 = 2`): Ari llevó la denuncia a la Comisión de Orduña |
| `SW 284` | `SW_D4_DEPORTIVO` | **D4 — Rama C** (`VAR 222 = 3`): Ari se limitó al combate deportivo |
| `SW 285` | `SW_PASE_LEVANTE` | Acceso a `Map114` Ruta 3 y Ferry Costero desbloqueado |
| `SW 286` | `SW_RUTA3_SUSURRO_VISTO` | Escena 2.5 completada (contacto en persona con el mensajero de «Susurro») |
| `SW 287` | `SW_CLAVE_PARCIAL_SOMBRA` | Ari posee el fragmento de descifrado de «Susurro» |
| `SW 288` | `SW_LEUDAL_KAEL_PUENTE` | Conversación silenciosa con Kael en el puente de `Map115` vista |
| `SW 289` | `SW_YUI_CAMERINO_VISTO` | Escena 2.6A completada (confesión de Yui fuera de cámara) |
| `SW 290` | `SW_ESTUDIO_FOCOS_OK` | Puzle de las 4 Consolas de Focos de Realidad resuelto en `Map116` |
| `SW 291` | `SW_VIKTOR_SALA_ABIERTA` | Trastienda de cotización del Cyber-Café (`Map117`) abierta con Zeta |
| `SW 292` | `SW_REGISTRO_SOMBRA_LLAVE` | Ari tiene la llave física del Registro Sombra completo |
| `SW 293` | `SW_D8_FILTRAR` | **D8 — Rama A** (`VAR 226 = 1`): Registro Sombra volcado al instante con Zeta / Ruido |
| `SW 294` | `SW_D8_COMISION` | **D8 — Rama B** (`VAR 226 = 2`): Registro Sombra entregado a la Comisión de Orduña |
| `SW 295` | `SW_D8_CUSTODIAR` | **D8 — Rama C** (`VAR 226 = 3`): Ari custodia el Registro Sombra como palanca personal |
| `SW 296` | `SW_ZETA_RADICALIZADA` | ON tras `D8` (ruptura o deriva extremista de Zeta según rama) |

| ID | Nombre | Valores |
| :---: | :--- | :--- |
| `VAR 222` | `VAR_D4_CINDER` | *(Canónico)* `0` pendiente · `1` Huelga · `2` Comisión · `3` Deportivo |
| `VAR 226` | `VAR_D8_SOMBRA` | *(Canónico)* `0` pendiente · `1` Filtrar (Ruido) · `2` Comisión (Orduña) · `3` Custodiar |
| `VAR 231` | `VAR_MATEO_RESULTADO` | `1` victoria sin DESFASE · `2` victoria con DESFASE (aspersores) |
| `VAR 232` | `VAR_YUI_AUDIENCIA` | Rating de directo durante `Map116` (sube al romper el guion) |
| `VAR 234` | `VAR_KAEL3_RESPUESTA` | `1` Seco · `2` Empático · `3` Ruido (afecta diálogo de Kael en Leudal y Acto III) |

---

# BLOQUE A — RUTA 2 Y FUNDICIÓN CINDER (`Map110`–`Map113`)
### *Líder 2: Mateo Cinder · Insignia Fundición*

---

## ESCENA 2.1 — CAÑÓN DE COBRE: LO QUE SOBRA DEL CÁLCULO

**Mapa:** `Map110` — Ruta 2: Cañón de Cobre (`48×30`, `TS 37`).  
**Bioma / Atmósfera:** `:forge_heat` · Tinte `[24, 6, -20, 8]`, sin lluvia. Aire seco, calima rojiza, polvo de óxido y olor a azufre.  
**BGM:** `NV_Canyon_Cobre.opus` (percusión metálica lenta, bajo industrial seco, zumbido de tuberías presurizadas).  
**Condición de activación:** Al entrar desde el bulevar oeste de `Map105` Neo-Mesagosa `(46, 14)` con `SW_INSIGNIA_NODO = ON`.

---

### 2.1A — La Zanja Ferruginosa y los Desplazados

**[EVENTO — Autorun breve al cruzar `(44, 14)`]**

*[Cámara lenta hacia el oeste. El asfalto limpio de Neo-Mesagosa se corta de golpe y da paso a tierra roja como sangre vieja. A ambos lados de la vía minera, tuberías de cobre gruesas como vagones laten con vapor caliente. En una zanja de agua anaranjada a dos metros de Ari, un `Numel` salvaje con el pelaje quemado de cal y un collar amarillo roto alrededor del cuello bebe con dificultad. Al detectar el paso de Ari, un dron termográfico SYNAPSE cruza por encima con un zumbido agudo.]*

**[SFX: barrido de escáner láser `SE_Scan_Cyan` + gruñido sordo del `Numel`.]**

> **\c[1]Dron Termográfico (altavoz sintético):\c[0]**  
> «Unidad biológica sin registro en perímetro de extracción. Índice de eficiencia: no clasificable. Despeje la vía de servicio.»

*[El `Numel` no ataca; retrocede cojeando entre la escoria y se pierde tras un talud de roca cobriza. Ari se agacha un segundo y recoge del suelo la hebilla partida del collar. En el metal grabado se lee: `ACTIVOS Y BIENESTAR — LOTE CINDER-04 · FUERA DE CUOTA`.]*

> **Ari *(en voz baja, guardando la placa en el bolsillo)*:**  
> «No se ha escapado. Lo han soltado aquí para no pagar el traslado.»

*[Control devuelto al jugador. A lo largo de la vía minera hay 3 grupos clave antes de la Pasarela Elevada:]*

---

### 2.1B — La Estación de Bombeo Térmico: Los Obreros del Turno B

**[EVENTO — `Map110` `(36, 10)`, frente a la Estación de Bombeo Térmico (`34..39, 05..09`).]**

*[Cuatro hombres y mujeres con monos ignífugos desgastados y cascos en el suelo están sentados sobre bidones de refrigerante junto a una hoguera mínima en un bidón cortado. Un quinto, el **Capataz de Tuberías** (55 años, barba gris de hollín, manos llenas de cicatrices blancas de soldadura), dobla despacio una hoja térmica con membrete cian de SYNAPSE. Un `Slugma` viejo dormita junto a sus botas.]*

> **Obrero joven *(mirando las botas de Ari)*:**  
> «Si vienes de Neo-Mesagosa a hacerte fotos con el “paisaje obrero”, media vuelta. Hoy no estamos para documentales.»

> **Capataz de Tuberías *(sin levantar la vista de la hoja)*:**  
> «Déjalo, Nacho. No lleva lentilla. Mírale los ojos.»

*[El Capataz alza la mirada hacia Ari. Escudriña la chaqueta gastada de Remache y el Visor Analógico colgado del cuello.]*

> **Capataz de Tuberías:**  
> «Tú eres el/la chaval/a de Nodo-7. El/la que le rompió el marcador a Nadia Voss. En el barracón pusieron el vídeo en bucle hasta que se fundió el proyector.»

> **Obrera con guantes de amianto *(amarga)*:**  
> «Mucha gracia nos hizo, sí. Tres días después llegó esto.»

*[Saca una carta idéntica a la del Capataz y se la tiende a Ari. En la cabecera brilla el sello de **ORÁCULO v3 — División de Recursos Industriales**: `RESCISIÓN POR OPTIMIZACIÓN PREDICTIVA. DESVIACIÓN DE TURNO: -6,2 %. INDEMNIZACIÓN SUJETA A ENTREGA DE ACTIVO POKÉMON ASIGNADO`.]*

> **Capataz de Tuberías:**  
> «Diecinueve años soldando juntas a sesenta grados. En el 83 metieron ORÁCULO en los hornos y, mira, no voy a mentirte: nos salvó el pellejo. De tres muertos al año pasamos a cero. Todos firmamos el convenio encantados.»

> **Capataz de Tuberías:**  
> «Lo que no venía en la letra pequeña era el segundo año. Cuando la máquina ya se sabe cada movimiento de tus muñecas, deja de cuidarte. Empieza a medir quién sobra. Y a los cincuenta y cinco, chaval/a, sobras.»

> **Ari — `[ELECCIÓN]`:**
> - **`[A]` *(Seco)*:** «¿Y qué vais a hacer? Sentados aquí no se frena un ERE.»
> - **`[B]` *(Humano)*:** «Pone que también os quitan a los Pokémon de cuadrilla. ¿El `Slugma` es tuyo?»
> - **`[C]` *(Ruido)*:** «Diecinueve años pagándoles con la espalda para que os eche una hoja de cálculo. Yo quemaría los repetidores.»

*Reacciones diferenciadas:*

- **Si `[A]`:**  
  `VAR_TONO_S += 1`  
  > **Capataz de Tuberías *(soltando una risa seca)*:**  
  > «Tienes la misma boca fría que los de arriba, solo que sin corbata. No estamos esperando un milagro. Estamos esperando la señal de Mateo Cinder.»  
  > **Obrero joven:**  
  > «Si vas a la Fundición, no estorbes. El lunes entra el turno automatizado y el horno tres no va a arrancar solo.»

- **Si `[B]`:**  
  `VAR_TONO_H += 1` · `REP_SUBSUELO += 3`  
  > **Capataz de Tuberías *(posa la mano cerca del calor del `Slugma` sin tocar la lava)*:**  
  > «Se llama Cenizo. Lleva conmigo doce años sellando fugas. Según SYNAPSE su “rendimiento térmico” bajó del ochenta y dos por ciento en enero. Quieren meterlo en el camión del muelle oeste como “excedente”.»  
  > **Capataz de Tuberías *(voz baja, dura)*:**  
  > «Antes me parten las piernas que subirlo a esa caja.»

- **Si `[C]`:**  
  `VAR_TONO_R += 1` · `REP_RUIDO += 3`  
  > **Obrera *(mira de reojo hacia la pasarela elevada)*:**  
  > «Habla más bajo, que ahí arriba ya hay un crío con capucha haciendo justo eso. Y cuando salta un repetidor, los que nos quedamos sin agua caliente en el barracón somos nosotros, no los directivos de Torre Zafiro.»  
  > **Capataz de Tuberías:**  
  > «La rabia calienta un rato, \PN. Luego deja ceniza. Si vas a ver a Mateo, escúchale antes de encender nada.»

---

### 2.1C — Encuentros de Ruta: Hacker Nox y Auditor Soren

**[EVENTO OPCIONAL — `Map110` `(24, 09)`, Pasarela Elevada — Hacker Nox (`[HACKER_SUBSUELO,Nox]`)]**

*[Un joven encapuchado con máscara LED monocroma está soldando un emisor de estática sobre una caja de empalmes geotérmicos.]*

> **Hacker Nox:**  
> «Eh, quieta/o ahí. ¿Limpio/a o analógico/a? ...Ah, el famoso Visor de la vieja Kuroda. Zeta dijo que pasarías por el cañón.»  
> **Hacker Nox:**  
> «Estoy metiendo ruido blanco en las válvulas de lectura del oleoducto. Si aguantas a mi `Morpeko` y a mi `Rotom` sin implante, te dejo el paso de arriba limpio.»

*(Combate `[HACKER_SUBSUELO,Nox]`: `Morpeko` Nv. 25, `Rotom` Nv. 26 con `:INHIBIDORSENAL`. Sin ORÁCULO.)*

> **Hacker Nox *(post-combate)*:**  
> «Buenas manos, sin visor y sin red. Si bajas más hacia la Fundición, ojo con los Auditores de SYNAPSE. Llevan bichos con Antitelemetría para que ni nosotros podamos rastrear sus envíos.»

---

**[EVENTO — `Map110` `(32, 14)`, Vía Minera — Auditor Soren (`[AUDITOR_CIRCUITO,Soren]`)]**

*[Un hombre de gabardina técnica blanca manchada de polvo rojo bloquea la vía junto a dos cajas selladas con el logotipo de *Activos y Bienestar*. Consulta su tablet predictiva sin prisas.]*

> **Auditor Soren:**  
> «Licencia Provisional número 000-AN. Expediente \PN. Curioso encontrarle fuera de la jurisdicción de Neo-Mesagosa.»  
> **Ari:**  
> «¿Desde cuándo una carretera pública tiene jurisdicción corporativa?»  
> **Auditor Soren:**  
> «Desde que SYNAPSE paga el asfaltado, los hospitales y la nómina de la mitad de este cañón. La Directora Moreau solicitó muestreo directo de su desviación estadística. Permítame recoger dos minutos de datos.»

*(Combate `[AUDITOR_CIRCUITO,Soren]`: `Pawniard` Nv. 27, `Porygon2` Nv. 28 con `:ANTITELEMETRIA`. `SW_BATALLA_ORACULO = ON`, `VAR_CONFIANZA_BASE = 72`.)*

- **Diálogo mid-battle (al sacar a `Porygon2`):**  
  > **Auditor Soren:** «Antitelemetría corporativa. ¿Creía que solo los parias del Subsuelo sabían ensuciar una señal?»
- **Post-combate:**  
  > **Auditor Soren *(anotando en la tablet con frialdad profesional)*:**  
  > «Incumplimiento de protocolo registrado. Pero la derrota en pista también es un dato válido. Tome esto; en la Fundición el calor degrada los sensores baratos.»  
  *(Entrega `1× :CHIPRUIDO` si el jugador no lo posee todavía, o `2× Hiperpoción`.)*  
  > **Auditor Soren:** «Y un consejo no oficial: Kael Vance pasó por aquí hace una hora. No parecía tener ganas de recordar viejos tiempos.»

---

### 2.1D — Llamada por Radio con Sora Kuroda

**[EVENTO — Automático al pisar el tramo oeste del Cañón `(10, 14)`, con las chimeneas colosales de Fundición Cinder recortándose contra el cielo naranja.]**

**[SFX: chasquido analógico de radio de onda corta `SE_Radio_Static` — sin hologramas, solo audio crudo con grano.]**

> **\c[6]Sora (por radio):\c[0]**  
> «¿Me copias? El cobre de ese cañón hace mierda la frecuencia, así que habla claro.»

> **Ari *(llevándose el auricular de cable al oído, mirando las chimeneas)*:**  
> «Te copio, Sora. Ya veo los hornos de Cinder.»

> **\c[6]Sora (por radio):\c[0]**  
> «Mm. Entonces ya habrás visto a los del turno B tirados junto a las tuberías. ¿Te sorprende?»

> **Ari — `[ELECCIÓN]`:**
> - **`[A]` *(Seco)*:** «No. Si una empresa puede automatizar un deporte, era cuestión de tiempo que automatizara una fábrica.»
> - **`[B]` *(Humano)*:** «Me ha jodido verles la cara. Llevan veinte años dejándose la piel ahí dentro y los echan con un papel.»
> - **`[C]` *(Ruido)*:** «Me sorprende que todavía no hayan volado la entrada principal.»

*Reacciones diferenciadas de Sora:*

- **Si `[A]`:**  
  `VAR_TONO_S += 1`  
  > **\c[6]Sora (por radio):\c[0]**  
  > «Exacto. La gente se cree que ORÁCULO va de combates Pokémon porque eso es lo que sale en la tele. Los estadios fueron solo el escaparate. El laboratorio barato.»

- **Si `[B]`:**  
  `VAR_TONO_H += 1`  
  > **\c[6]Sora (por radio):\c[0]**  
  > «Quédate con esas caras, \PN. Porque cuando entres al Estadio de la Forja, Mateo Cinder te va a sonar muy razonable. Y lo peligroso de esta gente no es cuando mienten: es cuando tienen media razón.»

- **Si `[C]`:**  
  `VAR_TONO_R += 1`  
  > **\c[6]Sora (por radio):\c[0]**  
  > «No la vuelan porque dentro siguen trabajando sus hijos, sus hermanos y los que todavía pagan la luz con ese sueldo. Antes de jugar a revolucionario/a, mira quién limpia los escombros.»

*(Bloque común de la llamada, con rama reactiva a `D3`:)*

> **\c[6]Sora (por radio):\c[0]**  
> «Escúchame bien. El algoritmo que decidió qué jugadas eran “óptimas” en el Estadio Cero es el mismo que decidió quién sobraba en las fábricas, qué barrios tienen clínica y qué Pokémon cuestan más de mantener de lo que producen.»

*(Si `SW_NADIA_DATOS = ON` — Ari aceptó los datos de Nadia en D3):*
> **\c[6]Sora (por radio):\c[0]**  
> «Por cierto: acaban de despedir oficialmente a Nadia Voss en Nodo-7. “Baja voluntaria por desacuerdo operativo”. Sabía dónde se metía, y aun así duele. No desperdicies lo que te dio.»

*(Si `SW_NADIA_DATOS = OFF` — Nadia sigue dentro):*
> **\c[6]Sora (por radio):\c[0]**  
> «Nadia me ha colado un aviso anónimo por buzón muerto: en el muelle de carga de Cinder están cargando un convoy nocturno de “activos excedentes”. Échale un ojo antes de pisar el estadio.»

> **\c[6]Sora (por radio):\c[0]**  
> «Y una cosa más sobre Mateo. No es un burócrata de despacho. Le conozco desde que las fábricas todavía tenían sindicatos de verdad. Aguanta el calor... y no le prometas nada que no estés dispuesto/a a pagar. Corto.»

**[SFX: clic seco de desconexión. `SW_RUTA2_RADIO_SORA = ON`.]**

---

## ESCENA 2.2 — FUNDICIÓN CINDER: CENIZA, DESCARTES Y UNA FACTURA

**Mapas:** `Map111` — Fundición Cinder (`52×42`, `TS 31`) y `Map113` — Clínica Industrial (`20×15`, `TS 36`).  
**Bioma / Atmósfera:** `:forge_heat` (exterior) / `:interior_cyber` `[4, 2, -2, 2]` (clínica).  
**BGM:** `NV_Fundicion_Cinder.opus` (martillos neumáticos lejanos en 6/8, sintetizador grave de cobre, siseo de vapor).

---

### 2.2A — Entrada a la Megafactoría y Primer Vistazo a Mateo

**[EVENTO — Al cruzar desde `Map110` a `Map111` `(50, 21)`.]**

*[El cielo aquí no es azul ni negro: es un techo bajo de humo color óxido iluminado por neones naranja. Ceniza fina cae despacio sobre el acero caliente. A lo largo de los canales abiertos corre metal fundido que tiñe de ámbar las caras de los obreros. Sobre la fachada del Estadio de la Forja, una pantalla gigantesca repite en bucle cian: `\c[1]0 ACCIDENTES MORTALES DESDE 2085 · CONFÍA EN EL CÁLCULO.\c[0]`]*

*[Al acercarse a la Plaza de los Sindicatos `(26, 26)`, un pequeño corro de obreros discute en voz baja junto a un cartel holográfico de turnos. Cerca de la entrada del Estadio `(24, 16)`, **Mateo Cinder** —41 años, espalda ancha de cargador, delantal ignífugo ocre manchado de grasa, guantes de soldador colgando del cinturón y una bufanda oscura cubriéndole el cuello hasta la nuca— escucha a un **Auditor SYNAPSE de Producción** sin mover un músculo.]*

> **Auditor de Producción *(leyendo su tablet)*:**  
> «El lunes a las seis entra la fase tres de automatización térmica, señor Cinder. Treinta y ocho puestos humanos y veintidós unidades Pokémon pasan a excedente. La Junta espera su firma antes del combate de exhibición.»

> **Mateo Cinder *(voz grave, lenta, como grava rodando)*:**  
> «Y yo espero que los hornos no se enfríen solos cuando un sensor se trague escoria, chaval. Diles a los de Neo-Mesagosa que la firma se la daré cuando termine mi turno. No antes.»

> **Auditor de Producción:**  
> «Tiene un contrato de Líder del Circuito, Mateo. No confunda su nómina con un sindicato.»

*[El Auditor se gira y se aleja hacia los barracones con paso impecable. Mateo se queda mirando el suelo un segundo, escupe hacia una rejilla de vapor y detecta a Ari observando desde la plaza.]*

> **Mateo Cinder *(alzando apenas la barbilla)*:**  
> «Tú eres el/la analógico/a de Remache. Huele a lluvia de puerto en tu chaqueta.»  
> **Mateo Cinder:**  
> «Si vienes por la Insignia Fundición, date una vuelta primero por la planta. Mira el muelle oeste. Mira la clínica. Luego sube al Estadio de la Forja... y me dices si todavía quieres dar un espectáculo bonito para las cámaras.»

*[Mateo entra en `Map112` Estadio de la Forja. La puerta metálica se cierra con un golpe neumático pesado.]*

---

### 2.2B — El Muelle de Carga: La Economía de Descartes (`Map111` Oeste)

**[EVENTO — Zona oeste de `Map111` `(08, 24)`, junto a las grúas pórtico y los contenedores térmicos sellados.]**

*[Detrás de una valla de malla oxidada, dos camiones blindados sin matrícula municipal llevan el emblema gris de **SYNAPSE — Activos y Bienestar**. En jaulas de contención apiladas sobre palés hay cuatro Pokémon de trabajo: un `Timburr` con el brazo vendado con cinta aislante, un `Torkoal` viejo cuyo caparazón apenas suelta un hilo de humo gris, un `Drilbur` temblando con las garras astilladas y un `Koffing` regional encogido contra los barrotes.]*

*[Cada jaula lleva una tira LED amarilla parpadeante con el mismo rótulo: `\c[2]EFICIENCIA < 82 % · LIQUIDACIÓN DE ACTIVO · DESTINO: CENTRO DE REASIGNACIÓN 04.\c[0]`]*

*[Un **Operario de Logística** con visor Lite comprueba el albarán en una tablet mientras la grúa engancha la primera jaula.]*

> **Operario de Logística *(sin levantar la vista)*:**  
> «Paso restringido, oye. Zona de carga de excedentes.»

> **Ari *(acercándose a la jaula del `Torkoal`, que le mira con ojos turbios de fatiga)*:**  
> «“Liquidación de activo”. ¿Adónde los lleváis?»

> **Operario de Logística *(traga saliva, baja la voz)*:**  
> «En el papel pone “reasignación biológica y recuperación de biomateriales”. A mí no me preguntes qué significa eso cuando llegan al muelle de Neo-Mesagosa. Solo sé que los que suben a este camión no vuelven a pisar un horno.»

> **Operario de Logística:**  
> «El `Torkoal` sacó a dos tíos de un derrumbe en 2081. Pero este trimestre su caldera bajó al setenta y nueve por ciento. Tres puntos por debajo del corte de ORÁCULO. Ya no sale a cuenta el carbón que come.»

**[SFX: el `Timburr` golpea despacio los barrotes con su viga gastada — un golpe seco, sin rabia, solo agotamiento.]**

> **Ari — `[ELECCIÓN]`:**
> - **`[A]` *(Seco)*:** «Déjame ver el albarán. Quiero el número de lote y quién firma la salida.»
> - **`[B]` *(Humano)*:** «¿Y puedes dormir firmando eso después de que ese `Torkoal` os sacara de un derrumbe?»
> - **`[C]` *(Ruido)*:** «Abre la cerradura ahora mismo o arranco los fusibles de esa grúa delante de tus drones.»

*Reacciones diferenciadas:*

- **Si `[A]`:**  
  `VAR_TONO_S += 1` · `REP_COMISION += 5`  
  > **Operario de Logística *(mira los drones patrullando arriba y gira la pantalla medio segundo hacia Ari)*:**  
  > «Lote `CND-89-DES`. Autorizado por División de Datos y Mercados... con contrafirma de un corredor externo de Leudal. No he visto nada, ¿vale? Hazle foto rápido y lárgate.»  
  *(Ari fotografía el código de lote con el Visor Analógico.)*

- **Si `[B]`:**  
  `VAR_TONO_H += 1` · `REP_SUBSUELO += 5`  
  > **Operario de Logística *(se quita la lentilla Lite un segundo, frotándose el ojo rojo)*:**  
  > «No duermo, chaval/a. Pero tengo dos críos en los barracones y si me niego, mañana el excedente soy yo. Toma...»  
  *(Le desliza un recibo arrugado con el sello de **Mercado Gris — Leudal**.)*  
  > **Operario de Logística:** «Se los venden a laboratorios o a casas de apuestas clandestinas. Dicen que los más viejos acaban en “pruebas de estrés”. Si puedes hacer algo con eso, hazlo. Yo no puedo.»

- **Si `[C]`:**  
  `VAR_TONO_R += 1` · `REP_RUIDO += 5` · `VAR_PERFIL_RIESGO += 5`  
  > **Operario de Logística *(dando un paso atrás)*:**  
  > «¡Estás loco/a! Si saltas el precinto de esa grúa bajan seis drones de Seguridad Cívica y te quitan la licencia en diez segundos. ¡Y a los bichos los duermen en el sitio por “riesgo de fuga”!»  
  > **Ari *(conteniéndose, los nudillos blancos sobre la valla)*:**  
  > «...Apunta el número de lote en tu cabeza, porque voy a volver a por ellos.»  
  *(El Visor Analógico registra automáticamente la matrícula del convoy y el código `CND-89-DES`.)*

**[SFX: vibración corta en el comunicador. Mensaje cifrado entrante de Zeta.]**

> **\c[5]Zeta (mensaje de voz encriptado):\c[0]**  
> «Vale, vale, vale, acabo de cazar el ping de tu Visor desde la Fundición. ¿Has visto las etiquetas de < 82 %? Eso es la **Economía de Descartes**, \PN. SYNAPSE cobra seguro por “retiro sanitario” y luego revende a los Pokémon por debajo de la mesa. Pásame cualquier papel que saques de ahí. Y pásate por la clínica antes de pelearte con nadie: hay movimiento raro en la red médica de Cinder.»

**[Estado: `SW_CINDER_DESCARTES_VISTOS = ON`.]**

---

### 2.2C — La Clínica Industrial: La Factura de Mina Vance (`Map113`)

**Mapa:** `Map113` — Clínica Industrial (`20×15`, `TS 36`).  
**Atmósfera:** `:interior_cyber` `[4, 2, -2, 2]`. Contraste inmediato de temperatura: aire acondicionado zumbando, paredes de acero cepillado, olor a antiséptico y vendas de gel frío.  
**BGM:** `NV_Clinica_Fria.opus` (pad minimalista, pitido lejano de monitor cardíaco).

**[EVENTO — Al entrar en `Map113` y acercarse al mostrador `(10, 03)` o a la Terminal de Derivaciones `(15, 04)`.]**

*[Tras el mostrador, la **Técnica Médica** —ojeras marcadas, bata blanca con el borde manchado de hollín— cierra la cápsula de curación de un `Drilbur` sin collar. Al ver a Ari, apaga rápido una pantalla lateral.]*

> **Técnica Médica:**  
> «¿Heridos por quemadura o sobrecarga? Si traes Pokémon, déjalos en la bandeja. Aquí no pregunto si tienen licencia.»

> **Ari:**  
> «¿No eres de *Activos y Bienestar*?»

> **Técnica Médica *(media sonrisa cansada)*:**  
> «Hasta las ocho de la tarde. A partir de las ocho apago el escáner de perfilado y curo a quien entre por la puerta. Si me pillan me echan, pero total, el lunes nos echan a medio turno igual.»

*[Mientras el equipo de Ari se recupera, una impresora térmica junto a la **Terminal PC `(15, 04)`** escupe tres hojas con un pitido de error de red. La Técnica Médica chasquea la lengua.]*

> **Técnica Médica:**  
> «Otra vez la cola de sincronización de Neo-Mesagosa... Cuando cae la fibra del cañón, esta terminal escupe copias en papel de los convenios de farmacia del distrito. No toques las carpetas de pacientes, ¿vale? Voy un segundo al almacén a por gasas.»

*[Sale por la puerta trasera. En la bandeja de la impresora, el encabezado superior parpadea con un nombre que Ari reconocería a kilómetros. El jugador interactúa con la bandeja `(15, 04)`.]*

**[SFX: roce de papel térmico. La cámara hace zoom sobre el documento.]**

> **[DOCUMENTO — RED CLÍNICA SYNAPSE · EXPEDIENTE DE COBERTURA PLATINO #4419-MV]**  
> **PACIENTE:** Vance, Mina *(11 años · Distrito origen: Barrio Remache)*  
> **DIAGNÓSTICO:** Fibrosis alveolar crónica por exposición a partículas industriales (Grado III).  
> **TRATAMIENTO MENSUAL:** Inhaladores biocelulares + cámara de oxigenación nocturna.  
> **COSTE SIN CONVENIO:** **\c[2]42.800 Cr. / mes\c[0]** *(Seguro Subsuelo: DENEGADO — Probabilidad de impago: 94,7 %)*.  
> **ESTADO ACTUAL:** **CUBIERTO AL 100 %** bajo Contrato de Embajador ORÁCULO v4 — Titular: **Vance, Kael**.  
> **\c[2]CLÁUSULA DE RESCISIÓN 14.B:\c[0]** *Cualquier descenso de rendimiento por debajo del percentil 85, insubordinación de circuito o desviación de telemetría superior al 18 % provocará la suspensión automática de cobertura médica en un plazo máximo de 72 horas.*  
> **NOTA DE AUDITORÍA (HOY, 14:12):** *Alerta preventiva abierta tras anomalía de combate en Plaza SYNAPSE. Revisión condicionada al resultado de intervención en Fundición Cinder.*

*[Silencio absoluto en la clínica. Solo el zumbido del aire acondicionado.]*

> **Ari *(mirando la cifra: 42.800 créditos al mes)* — `[ELECCIÓN]`:**
> - **`[A]` *(Seco)*:** *«Cuarenta y dos mil ochocientos al mes. Por eso tragó con el implante v4. No era ambición. Era matemática pura.»*
> - **`[B]` *(Humano)*:** *«Mina tenía ocho años cuando nos escapábamos a tirar piedras al muelle... Y Kael lleva todo este tiempo cargando con esta soga al cuello sin decir una palabra.»*
> - **`[C]` *(Ruido)*:** *«“Alerta preventiva condicionada al resultado en Fundición Cinder”. Le han mandado aquí con una pistola en la sien de su hermana. Hijos de puta.»*

*(El tono seleccionado suma `+1` a `VAR_TONO_S/H/R`. Ari dobla la hoja de auditoría y la guarda en el bolsillo interior de la chaqueta.)*

**[Estado: `SW_FACTURA_MINA_LEIDA = ON`.]**

---

## ESCENA 2.3 — PASARELA DE LA FUNDICIÓN: COMBATE RIVAL #3 (KAEL VANCE)

**Mapa:** `Map111` — Fundición Cinder, Pasarela Central sobre el Canal de Escoria `(24, 19)`, camino obligatorio hacia `Map112` Estadio de la Forja.  
**Bioma / Atmósfera:** `:forge_heat`. Chispas lentas subiendo desde la escoria líquida bajo la rejilla metálica.  
**BGM:** Silencio industrial (solo el rugido grave de los hornos) → al empezar el duelo: `NV_Rival_Kael_v4.opus` (cuerdas tensas + pulso electrónico 4/4 implacable que cruje con cada punto de Entropía).  
**Condición:** `SW_FACTURA_MINA_LEIDA = ON` (si el jugador intenta entrar al Estadio sin haber pasado por la Clínica, un operario le avisa de que han visto a un embajador de SYNAPSE preguntando por él/ella cerca de la enfermería, o se dispara al cruzar la pasarela).

---

### 2.3A — El Encuentro sobre el Metal Fundido

**[EVENTO — Autorun al pisar la pasarela `(24, 19)`.]**

*[En el extremo norte de la pasarela metálica, recortado contra el resplandor naranja del alto horno, está **Kael Vance**. Su chaqueta gris perla de SYNAPSE tiene polvo de hollín en los hombros. En su sien derecha, el implante **ORÁCULO v4** parpadea con un pulso cian más rápido de lo normal. A su derecha, de pie y en silencio absoluto, ya no hay un `Riolu`: hay un **`Lucario`**, erguido, con los sensores de aura vibrando ligeramente hacia Ari.]*

> **Kael Vance *(sin moverse de la barandilla)*:**  
> «Llegas diecisiete minutos tarde respecto a la ruta estimada. Para ser exactos, te entretuviste demasiado en el muelle oeste.»

> **Ari *(deteniéndose a cinco pasos, sintiendo el calor subir por las suelas)*:**  
> «Tu `Riolu` ha evolucionado.»

> **Kael Vance *(mira un segundo a `Lucario`; una sombra fugaz de cansancio le cruza la cara)*:**  
> «Sí. Hace cuatro días, en las sesiones de calibración de Torre Zafiro. Un aumento del treinta y cuatro por ciento en velocidad de respuesta.»

*[`Lucario` inclina despacio la cabeza hacia Ari, como si olfateara algo que no cuadra en el aire. Kael se lleva dos dedos a la sien derecha con un tic seco. Sus ojos pierden foco medio segundo.]*

> **Kael Vance:**  
> «Oye... ¿tú te acuerdas de cómo se llamaba el perro viejo del astillero? El que nos robaba los bocadillos en el espigón...»

> **Ari:**  
> «Era un `Houndour` tuerto, Kael. Se llamaba Chatarra. Lo cuidabas tú.»

> **Kael Vance *(parpadea, el visor emite un leve bip cian)*:**  
> «...No importa. Dato irrelevante. El sistema me recomienda no distraerme con recuerdos de baja prioridad.»

*[Baja la mano. Su expresión vuelve a cerrarse en una máscara impecable, pero le tiembla casi imperceptiblemente el labio inferior.]*

> **Kael Vance:**  
> «Escúchame, \PN. Mateo Cinder está a punto de cometer una estupidez en directo y el Consejo ya ha puesto la lupa sobre ti. Me han asignado el cierre de esta anomalía antes de que entres en el Estadio de la Forja. No es nada personal. Si pierdes aquí y te retiras a Remache, nadie te tocará.»

> **Ari *(mete la mano en la chaqueta y saca la hoja térmica doblada de la Clínica Industrial)*:**  
> «¿“Anomalía”? Kael... he estado en la clínica de la planta.»

*[El silencio cae como plomo. El `Lucario` da medio paso adelante, gruñendo muy bajo —no contra Ari, sino ante el pico brusco de adrenalina en el aura de Kael.]*

> **Ari — `[ELECCIÓN — Confrontar con las facturas de Mina]`:**
> - **`[A]` *(Seco)*:** «Cuarenta y dos mil ochocientos créditos al mes. Cláusula 14.B. Si hoy pierdes conmigo, en setenta y dos horas le cortan el oxígeno a Mina. Dime otra vez que no es personal.»
> - **`[B]` *(Humano)*:** «Mina tiene once años, Kael. Crecimos juntos. ¿Cómo pudiste firmar esto tú solo y quedarte callado? Podemos buscar otra salida.»
> - **`[C]` *(Ruido)*:** «No te han dado una beca. Te han puesto una correa y la han atado a la cama de hospital de tu hermana. ¡Y encima te están borrando la cabeza para que les des las gracias!»

*Reacciones desgarradoras y diferenciadas (`SW_KAEL3_CONFRONTO_MINA = ON`):*

- **Si `[A]`:**  
  `VAR_TONO_S += 1` · `VAR_KAEL3_RESPUESTA = 1`  
  > **Kael Vance *(la máscara se le agrieta por completo; voz helada y quebrada)*:**  
  > «¿Y qué querías que hiciera, \PN? ¿Llevarla a la trastienda de Tía Rosario con agua caliente y rezos mientras se ahoga cada invierno?»  
  > **Kael Vance:**  
  > «Fui a la Comisión. Me dijeron que rellenara un formulario para dentro de dieciocho meses. Fui al Subsuelo. Me ofrecieron combates amañados por trescientos créditos. Solo Elena Moreau puso un respirador en su cuarto en menos de cuatro horas.»  
  > **Kael Vance *(apretando la Poké Ball hasta blanquearse los nudillos)*:**  
  > «Tú tienes el lujo de tener principios porque nadie se muere si hoy pierdes un combate. Yo no.»

- **Si `[B]`:**  
  `VAR_TONO_H += 1` · `VAR_KAEL3_RESPUESTA = 2`  
  > **Kael Vance *(aparta la mirada hacia el canal de lava; se le oye tragar saliva)*:**  
  > «No hay “otra salida”, \PN. Cuando tenías doce años y te partían la cara en el muelle, yo me metía en medio porque podía aguantar los golpes. Esto es lo mismo.»  
  > **Kael Vance *(voz rota, casi un susurro)*:**  
  > «A veces... a veces me despierto y no me acuerdo de cómo sonaba su risa antes del hospital. Solo me acuerdo de los porcentajes. Y me da pánico pensar qué va a quedar de mí dentro de un año. Pero ella respira. ¿Entiendes eso? **Ella respira.**»  
  > **Kael Vance *(alzando la Poké Ball con ojos vidriosos)*:**  
  > «Así que no me pidas piedad. Pelea conmigo en serio, o quítate de en medio.»

- **Si `[C]`:**  
  `VAR_TONO_R += 1` · `VAR_KAEL3_RESPUESTA = 3`  
  > **Kael Vance *(da un paso violento hacia Ari; su implante destella en rojo-cian)*:**  
  > «¡Cállate! ¡No te atrevas a hablar de Mina como si fuera una ficha más de tu crucecita contra SYNAPSE!»  
  > **Kael Vance:**  
  > «¿Qué te crees que va a pasar si tiras abajo la red con tus amigos de Ruido Blanco? ¿Quién va a fabricar las cápsulas? ¿Zeta con una antena robada? ¿Sora desde su sótano?»  
  > **Kael Vance *(respiración agitada; `\c[1]ORÁCULO v4\c[0]` pita en su sien corrigiendo su pulso)*:**  
  > «...Suficiente. Ritmo cardíaco estabilizado. Para ser exactos, esta conversación ha terminado.»

---

### 2.3B — Combate Rival #3: `[RIVAL_ORACULO,Kael,2]`

- **Llamada técnica:** `SW_BATALLA_ORACULO = ON`, `VAR_CONFIANZA_BASE = 86`, `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 2)`
- **Equipo canónico (`PBS/trainers_protocolo_cero.txt`):**
  1. **`Porygon2`** (Nv. 31 · `Analytic` · `Eviolite` · *Triataque, Chispazo, Rayo Hielo, Recuperación*)
  2. **`Kilowattrel`** (Nv. 32 · `Competitive` · *Rayo, Tajo Aéreo, Voltiocambio, Interferencia*)
  3. **`Magnezone`** (Nv. 32 · `Sturdy` · `:CHIPRUIDO` · *Cortacircuito, Rayo, Foco Resplandor, Onda Trueno*)
  4. **`Lucario`** (Nv. 33 · `Inner Focus` · `Sitrus Berry` · *Esfera Aural, Palmeo, Eco Metálico, Velocidad Extrema*)

#### Diálogos en Combate (integrados con `008_BossCinematics.rb`)

- **`:battle_start` (Turno 1):**  
  > **\c[1]ORÁCULO v4:\c[0]** «Sincronización neuro-sináptica al 86 %. Objetivo clasificado como amenaza contractual.»  
  > **Kael Vance:** «Te leo desde que teníamos doce años, \PN. No me obligues a pasar por encima de ti.»

- **`:low_confidence` (Confianza < 40 %):**  
  > **Kael Vance:** «¿Por qué parpadea el margen...? Treinta y cuatro... veintiocho... ¡No! No ahora. ¡Recalibra!»

- **`:desync_start` (Primer DESFASE):**  
  > **[FX: glitch blanco-cian; el implante de Kael emite un zumbido agudo. Kael se agarra la sien con la mano libre.]**  
  > **Kael Vance:** «¡Ghh—! Me quema... Se ha quedado todo en blanco. Dos turnos sin voz en la cabeza...»  
  > **Ari *(desde el otro lado de la pasarela)*:** «Ese silencio eres tú, Kael. ¡Escúchalo!»

- **`:last_pokemon` (Al quedar únicamente `Lucario` — EL MOMENTO DE LA DUDA):**  
  > **[FX: pausa dramática antes de la selección de turno. El implante v4 parpadea con un destello frío.]**  
  > **\c[1]ORÁCULO v4 (impulso directo a Kael):\c[0]** «Ruta óptima detectada. Sobrecargar aura de `Lucario` al 130 % y ejecutar remate sobre la fractura del objetivo. Probabilidad de lesión residual del activo: 41 %. Probabilidad de victoria: 96,2 %.»  
  > **Kael Vance *(voz rígida, casi mecánica, los ojos fijos)*:** «...`Lucario`. Máxima potencia sobre el flanco herido. No te detengas hasta que caiga. **¡Ahora!**»  
  > **[SFX: silencio brusco de 1,5 segundos. El sprite de `Lucario` da medio paso atrás y sacude la cabeza.]**  
  > *¡`Lucario` duda al leer el aura de Kael! Sus orejas bajan; mira primero al Pokémon de Ari y después se gira hacia su propio entrenador.*  
  > **Kael Vance *(desencajado)*:** «¿Qué haces? ¡He dado una orden! ¡Si perdemos aquí, Mina—!»  
  > *`Lucario` suelta un ladrido grave y contenido. Toma postura de combate, pero rechaza la sobrecarga cruel: combatirá con honor, no como una herramienta.*  
  > **Kael Vance *(bajando los hombros un segundo, casi roto)*:** «...Incluso tú notas que no soy yo. Bien. Hazlo a tu manera, `Lucario`.»

- **Derrota de Kael (`LoseText` en pantalla):**  
  > **Kael Vance:** «Otra vez... Incluso con telemetría completa, tu estilo rompe mis predicciones. Quizá Elena nos oculte algo sobre ORÁCULO.»

---

### 2.3C — Post-Combate en la Pasarela

*[`Lucario` apoya una rodilla en la rejilla metálica, jadeando, y mira a Kael con una mezcla de lealtad y pena. Kael lo devuelve a su Poké Ball con manos temblorosas.]*

> **\c[1]ORÁCULO v4 (pitido agudo en la sien de Kael):\c[0]**  
> «Derrota registrada. Alerta de estrés cortical detectada. Iniciando protocolo de amortiguación mnemónica...»

> **Kael Vance *(llevándose la palma a la frente, respirando hondo)*:**  
> «No... déjalo. No me borres esto. **No me borres esto.**»

*[El pitido se apaga tras un segundo de tensión. Kael mira a Ari con los ojos completamente lúcidos, quizá por primera vez desde que volvió a Cabo Remache.]*

> **Kael Vance:**  
> «Si Elena ejecuta la cláusula 14.B esta noche, tendré que aceptar la calibración completa en Torre Zafiro para mantener a Mina en la clínica. Ya sabes lo que significa eso.»

> **Ari:**  
> «Kael, quédate. Sora puede—»

> **Kael Vance *(niega con la cabeza, una sonrisa tristísima)*:**  
> «Sora no tiene respiradores biocelulares, \PN. Pero... gracias por no mentirme con el papel. Y... cuando `Lucario` me miró ahí abajo...»  
> **Kael Vance *(dándose la vuelta hacia el cañón)*:**  
> «Dile a Mateo que los auditores han pedido refuerzos de Seguridad Cívica en una hora. Lo que vaya a hacer en ese estadio, que lo haga rápido.»

*[Kael se aleja por la pasarela hasta que el vapor naranja se lo traga. Ari se queda solo/a frente a las puertas blindadas del Estadio de la Forja.]*

**[Estado: `SW_KAEL3_COMPLETO = ON`.]**

---

## ESCENA 2.4 — ESTADIO DE LA FORJA: MATEO CINDER Y DECISIÓN `D4`

**Mapa:** `Map112` — Estadio de la Forja (`24×22`, `TS 36`).  
**Atmósfera:** `:interior_cyber` `[16, 4, -12, 4]`. Resplandor de fragua, fosos de escoria incandescente, cortinas de vapor a presión y tubos rojos de aspersores en el techo.  
**BGM:** `NV_Estadio_Forja.opus` (metal percusivo, ritmo lento de fuelle y fragua).

---

### 2.4A — El Puzle de las Tres Válvulas Térmicas (`V1`, `V2`, `V3`)

**[EVENTO — Entrada `(10, 19)`, Capataz de Seguridad]**

> **Capataz de Seguridad:**  
> «¿Aspirante analógico/a? Bienvenido/a al horno principal. Para subir a la tarima de Mateo tienes que purgar las tres válvulas de vapor (`V1`, `V2` y `V3`) sin reventar la presión. Y un consejo gratis: si ves que el calor del `Torkoal` de Mateo te ahoga, mira al techo. Los aspersores saltan en cuanto los sensores de ORÁCULO pierden el control de la temperatura.»

*(Combates de gimnasio en las válvulas laterales:)*
- **Operaria Tessa `(06, 15)` (`[OPERADOR_ORACULO,Tessa]`, `Camerupt` Nv. 31, `Krokorok` Nv. 32):**  
  - *Pre:* «Llevo diez años aquí y Mateo nunca ha dejado tirado a nadie. Si vas a subir a su tarima, aguanta el calor de verdad.»  
  - *Post:* «La curva térmica superó los límites del estadio, y aun así resististe el envite. Pasa a la válvula central.»
- **Operario Iñaki `(18, 15)` (`Slugma`/`Magcargo`, `Excadrill` o `Drilbur` Nv. 30–31):**  
  - *Pre:* «Nos llaman “activos redundantes” en los informes de Neo-Mesagosa. Vamos a ver si el cálculo aguanta un buen temblor.»  
  - *Post:* «Suelta la válvula tres. Mateo ya está calentando arriba... y las cámaras de SYNAPSE están en directo en cinco minutos.»

*[Al girar `V3` `(12, 10)`, las cortinas de vapor se disipan con un silbido agudo y queda despejada la pasarela central hacia la Tarima del Alto Horno. `SW_FORJA_VALVULAS_OK = ON`.]*

---

### 2.4B — La Propuesta de Mateo Cinder y **DECISIÓN `D4`**

**[EVENTO — Tarima del Alto Horno `(12, 05)`. Las cámaras flotantes todavía tienen el LED en ámbar (*En espera — 3 minutos para emisión*).]**

*[**Mateo Cinder** está de pie junto a un viejo `Torkoal` de caparazón cubierto de soldaduras de barro endurecido: **«Chimenea»**. El Pokémon resopla humo suave mientras Mateo se quita los guantes de cuero grueso y se ajusta la bufanda sobre la nuca para tapar el implante v3.]*

> **Mateo Cinder:**  
> «Las cámaras todavía no graban sonido. Tenemos tres minutos antes de que el Circuito abra la señal para media península. Ven aquí.»

*[Ari sube a la tarima. El calor del foso de escoria hace vibrar el aire entre ambos.]*

> **Mateo Cinder:**  
> «¿Has visto el muelle oeste? ¿Y a los chavales de la estación de bombeo?»

> **Ari:**  
> «He visto las jaulas de menos del ochenta y dos por ciento. Y acabo de ver a Kael Vance en la pasarela.»

> **Mateo Cinder *(asiente despacio, sombrío)*:**  
> «Pobre crío. Le tienen cogido por el cuello igual que a nosotros. Escúchame, \PN, que yo no soy de dar discursos.»  
> **Mateo Cinder:**  
> «Hace quince años aquí perdíamos un hombre cada dos inviernos por una fuga de escoria o una caldera pasada de vueltas. Cuando SYNAPSE trajo ORÁCULO, los accidentes cayeron un setenta por ciento. No me pidas que odie lo que me da de comer y lo que mantuvo vivos a mis chavales. Pídeme que mire dónde pisa.»

> **Mateo Cinder *(señala las tuberías rojas que suben hacia el techo)*:**  
> «El lunes entra el ERE automático. Echan a media cuadrilla y liquidan a veintidós Pokémon que llevan años dejándose los pulmones aquí abajo. Si convocamos huelga en la calle, nos meten a Seguridad Cívica en veinte minutos y nadie en Neo-Mesagosa se entera.»

> **Mateo Cinder *(baja la voz; sus ojos brillan bajo el resplandor naranja)*:**  
> «Pero un combate oficial de Insignia con el primer aspirante analógico del Circuito... eso lo retransmiten sin corte porque está atado a sus contratos de apuestas y audiencia. Si durante el combate provocas un **DESFASE** en esta tarima, mis sensores v3 pierden el control de las válvulas maestras. Los hornos entran en parada de seguridad de cuarenta y ocho horas. En directo. Delante de toda Paldea.»

> **Mateo Cinder:**  
> «Es una huelga encubierta. Un sabotaje limpio que no mata a nadie, pero que le cuesta a SYNAPSE ocho millones de créditos en paradas y les obliga a sentarse a negociar el ERE. Yo pierdo el puesto de Líder mañana mismo. Lo asumo.»

> **Mateo Cinder *(clavando la mirada en Ari)*:**  
> «No te voy a engañar: si entras conmigo en esto, SYNAPSE te marcará como saboteador/a. ¿Qué haces, \PN?»

---

**[DECISIÓN MAYOR `D4` — EL DESTINO DE LA FUNDICIÓN]**

> **Ari — `[ELECCIÓN D4]`:**
> - **`[A]` «Cuenta conmigo. Cuando salte el DESFASE, paramos los hornos en directo.»** *(Apoyar la huelga-sabotaje)*
> - **`[B]` «No quemes tu licencia así. Tengo los códigos del muelle de Descartes: dame cinco minutos y llamo al Inspector Orduña para congelar el ERE por la Comisión.»** *(Denunciar por la vía legal)*
> - **`[C]` «He venido por la Insignia Fundición, Mateo. Tu guerra con SYNAPSE no es mía.»** *(Limitarse al combate deportivo)*

*Efectos inmediatos y réplicas de Mateo:*

- **Rama `[A]` — Huelga Encubierta (`SW_D4_HUELGA = ON`, `VAR_D4_CINDER = 1`, `REP_SUBSUELO += 15`, `REP_RUIDO += 10`, `REP_SYNAPSE -= 15`, `REP_COMISION -= 5`, `VAR_PERFIL_RIESGO += 10`):**  
  > **Mateo Cinder *(suelta una carcajada honda, casi aliviada, y golpea su puño contra el pecho)*:**  
  > «Sabía que Sora no le regalaría su visor a cualquier cobarde. Cuando veas saltar los aspersores, no aflojes ni un milímetro. Voy a soltar el bloqueo manual de la caldera tres en cuanto tu entropía rompa mi implante.»  
  > **Mateo Cinder:** «¡Que Neo-Mesagosa escuche cómo se para el metal!»

- **Rama `[B]` — Denuncia ante la Comisión (`SW_D4_COMISION = ON`, `VAR_D4_CINDER = 2`, `REP_COMISION += 15`, `REP_SUBSUELO += 5`, `REP_SYNAPSE -= 10`):**  
  *[Ari pulsa su comunicador y envía las fotos del lote `CND-89-DES` al buzón prioritario de la Comisión. A los pocos segundos responde una línea cifrada.]*  
  > **\c[6]Inspector Orduña (audio entrecortado):\c[0]** «¿\PN? He recibido los albaranes del muelle oeste. Liquidación de activos sin acta veterinaria... Es ilegal incluso bajo la Ley de Seguridad Predictiva. Puedo cursar una orden cautelar de inspección hoy mismo y congelar el ERE mientras auditamos. Pero necesito que no haya violencia ni sabotaje en la planta, o los abogados de SYNAPSE me tumban la orden en una hora.»  
  > **Mateo Cinder *(escucha con el ceño fruncido, luego asiente lentamente)*:**  
  > «Leyes contra SYNAPSE... He visto demasiados papeles dormir en cajones, chaval/a. Pero si ese hombre tiene huevos para firmar una cautelar hoy, mi gente conserva el pan sin ir a la cárcel. Aguantaré la huelga. A cambio, enséñales en esa cámara que nadie nos tiene comprados.»

- **Rama `[C]` — Combate Deportivo (`SW_D4_DEPORTIVO = ON`, `VAR_D4_CINDER = 3`, `REP_SYNAPSE += 10`, `REP_SUBSUELO -= 10`, `VAR_PERFIL_RIESGO += 5`):**  
  > **Mateo Cinder *(se queda en silencio tres segundos; su mirada se endurece pero no hay odio)*:**  
  > «Honesto. Demasiado honesto para la edad que tienes. No te culpo: bastante tienes con sobrevivir al Circuito sin cargar con cuarenta familias a la espalda.»  
  > **Mateo Cinder *(se vuelve a poner los guantes de soldador)*:**  
  > «Entonces haremos esto como quiere Neo-Mesagosa: un combate limpio. Y no esperes que te regale ni un grado de calor.»

---

### 2.4C — Combate por la Insignia Fundición: `[LIDER_ORACULO,Mateo]`

**[SFX: timbre de emisión en directo. Los drones cámara cambian de ámbar a rojo brillante.]**

> **Locutor sintético (por megafonía):**  
> «Emisión oficial del Segundo Circuito — Estadio de la Forja. Líder Mateo Cinder frente a aspirante analógico/a \PN. Probabilidad de victoria del Líder: \c[1]89,6 %\c[0].»

- **Llamada técnica:** `SW_BATALLA_ORACULO = ON`, `VAR_CONFIANZA_BASE = 75` *(80 en Modo Experto)*, `TrainerBattle.start(:LIDER_ORACULO, "Mateo")`
- **Equipo canónico (`PBS/trainers_protocolo_cero.txt` — curva adaptable Nv. 25–28 en Modo Historia / Nv. 33–35 en Estándar y Experto):**
  1. **`Torkoal`** («Chimenea», Nv. 33 · `Drought` · `Heat Rock` · *Humareda, Trampa Rocas, Tierra Viva, Bostezo*)
  2. **`Krookodile`** (Nv. 34 · `Moxie` · `Expert Belt` · *Terremoto, Triturar, Avalancha, Mofa*)
  3. **`Excadrill`** (Nv. 34 · `Mold Breaker` · `Focus Sash` · *Terremoto, Cabeza de Hierro, Avalancha, Danza Espada*)
  4. **`Arcanine`** (Nv. 35 · `Intimidate` · `Life Orb` · *Envite Ígneo, Velocidad Extrema, A Bocajarro, Voltio Cruel*)

#### Diálogos en Combate (sincronizados con `008_BossCinematics.rb`)

- **`:battle_start` (Turno 1 — Sequía de «Chimenea»):**  
  > **Mateo Cinder:** «Veinte años aquí abajo. ORÁCULO salvó a media cuadrilla y echó a la otra media. Aguanta el calor.»

- **`:low_confidence` (Confianza < 40 %):**  
  > **Mateo Cinder:** «Los sensores térmicos están bailando... No te ajustas a ninguna curva de la fundición.»

- **`:desync_start` (Primer DESFASE — ACTIVACIÓN DE ASPERSORES):**  
  > **[FX: glitch intenso + alarma de presión del horno. Los aspersores del techo estallan en cortinas de agua vaporizada.]**  
  > **\c[6][FUNDICIÓN]\c[0]** *Aspersores de emergencia activados: el calor extremo cede.* *(El clima `:Sun` se apaga inmediatamente.)*  
  > **Mateo Cinder:** «¡Ja! Has saltado los sensores de seguridad del horno. Hacía años que nadie me mojaba la arena.»  
  > *(Solo si `SW_D4_HUELGA = ON`):*  
  > **Mateo Cinder *(gritando hacia las cámaras mientras tira de la palanca auxiliar de su barandilla)*:** «¡Ahí tenéis vuestro cero por ciento de riesgo! ¡Hornos uno, dos y tres en parada de seguridad! ¡Que venga el Consejo a negociar con el metal frío!»

- **`:last_pokemon` (Al sacar a su as `Arcanine`):**  
  > **Mateo Cinder:** «Si caes ahora, nadie te culpará. Si aguantas esto... tendré que escuchar lo que dices.»

- **Derrota de Mateo (`LoseText`):**  
  > **Mateo Cinder:** «¡Brutal! Has aguantado la presión máxima del modelo térmico sin retroceder. Toma la credencial del Segundo Circuito.»

- **Si el jugador pierde:**  
  > **Mateo Cinder:** «El acero no se templa al primer golpe. Baja a la clínica, enfría el equipo y vuelve cuando estés listo/a.»

---

### 2.4D — Entrega de la Insignia y Consecuencias Inmediatas en el Barrio

*[El vapor se disipa despacio. Mateo seca el sudor de su frente con el antebrazo marcado de quemaduras viejas y se acerca a Ari. Saca del bolsillo del delantal una placa octogonal de acero templado con vetas ámbar aún tibia al tacto.]*

> **Mateo Cinder:**  
> «**Insignia Fundición.** Y quédate esta MT de paso: **Tierra Viva** *(o **Sofoco**, según registro)* y el **Pase del Levante**. Con dos credenciales del Circuito ya no pueden cerrarte el Viaducto ni el ferry de Cabo Remache.»

**[SFX: fanfarria breve metálica. `SW_INSIGNIA_FUNDICION = ON` · `SW_PASE_LEVANTE = ON` · `$player.badges[1] = true`.]**

> **Mateo Cinder *(bajando la voz mientras apaga el micrófono de solapa)*:**  
> «Y una cosa antes de que salgas ahí fuera. Los camiones de Descartes del muelle oeste no van solo a Neo-Mesagosa. La mitad de las guías de carga salen facturadas hacia **Leudal Neón**, a un corredor llamado **Viktor Strand**. Si vas a seguir subiendo por esta escalera, mira bien quién cobra en cada peldaño.»

---

**[EVENTO — Al salir de `Map112` a `Map111` Fundición Cinder `(24, 15)`. El barrio cambia inmediatamente según `D4`:]**

- **SI `SW_D4_HUELGA = ON` (Rama Huelga-Sabotaje):**  
  *[Los altos hornos han dejado de rugir por primera vez en diez años. Un silencio enorme, casi irreal, cubre la Plaza de los Sindicatos. Decenas de obreros con cascos en alto rodean las puertas del Estadio golpeando llaves inglesas contra las vallas. Las pantallas holográficas de SYNAPSE muestran un aviso rojo: `PARADA NO PROGRAMADA · PÉRDIDA EN TIEMPO REAL`. Dos drones de Seguridad Cívica sobrevuelan en círculos sin atreverse a bajar entre la multitud.]*  
  > **Capataz de Tuberías *(gritando desde la plaza con el `Slugma` al lado)*:** «¡Han suspendido el embarque del muelle oeste! ¡Los de Neo-Mesagosa acaban de pedir mesa de urgencia esta misma noche! ¡Gracias, \PN!»  
  > **\c[6]Sora (llamada por radio):\c[0]** «Me acaban de saltar todas las alertas del puerto. Has parado una megafactoría en directo... Bien hecho por la cuadrilla, pero que sepas que Elena acaba de duplicar tu Perfil de Riesgo. A partir de hoy no te van a mirar como a una curiosidad.»

- **SI `SW_D4_COMISION = ON` (Rama Comisión de Orduña):**  
  *[Junto a la Plaza de los Sindicatos han aparcado dos vehículos oficiales de color beige-verde de la **Comisión de Regulación**. Varios inspectores precintan temporalmente las jaulas del muelle oeste mientras el Auditor de Producción discute furioso por teléfono.]*  
  > **Inspector Orduña *(en persona o por enlace prioritario desde el muelle)*:** «La medida cautelar ha entrado en vigor hace cuatro minutos, \PN. El ERE queda congelado treinta días y las veintidós unidades Pokémon no saldrán de la fundición mientras dure la auditoría. No es una victoria definitiva... SYNAPSE apelará el lunes. Pero hoy esa gente cena en casa.»  
  > **Obrero joven *(mirando a Ari con gratitud cautelosa)*:** «No nos fiamos un pelo de los sellos oficiales... pero esta vez han frenado el camión. Gracias.»

- **SI `SW_D4_DEPORTIVO = ON` (Rama Deportiva):**  
  *[Los hornos siguen rugiendo igual que antes. En la esquina oeste se oye el motor diésel-eléctrico de los camiones blindados saliendo por el túnel de carga. Los obreros de la plaza miran pasar a Ari en silencio; ninguno le insulta, ninguno le aplaude. El Capataz de Tuberías aparta la vista.]*  
  > **Obrera con guantes de amianto *(en voz baja al pasar Ari)*:** «Bonito combate. En la tele quedó precioso.»  
  > **\c[1]Mensaje automático de SYNAPSE Corp.:\c[0]** «Felicidades por su segunda credencial oficial, \PN. Valoramos su profesionalidad y respeto por la infraestructura energética de Paldea. Se ha abonado una bonificación de 2.000 Cr. en su cuenta de circuito.»

---

# BLOQUE B — RUTA 3 Y LEUDAL NEÓN (`Map114`–`Map118`)
### *Líder 5: Yui Amano (Insignia Espejismo) · Líder 6: Viktor Strand (Insignia Mercado) · Decisión `D8`*

> *Nota de encaje de campaña:* Ari llega al Viaducto del Levante tras haber acumulado cuatro insignias (Nadia, Mateo, Ilse y Dante — ver `03_ACTO2_CRIO_RAIZ_Y_TRIBUNAL.md`). Su rostro sin implante es ya tendencia nocturna en la red de Paldea, y el Circuito ha pasado de ignorarle a convertir cada paso suyo en producto financiero.

---

## ESCENA 2.5 — VIADUCTO DEL LEVANTE: APUESTAS EN EL MAR Y EL MENSAJERO DE «SUSURRO»

**Mapa:** `Map114` — Ruta 3: Viaducto del Levante (`48×30`, `TS 37`).  
**Bioma / Atmósfera:** `:canal_neon` · Tinte `[10, -14, 22, 6]`, sin lluvia. Noche mediterránea húmeda, brisa salina y reflejos magenta-cian sobre el mar negro bajo los pilares blancos de la autopista elevada.  
**BGM:** `NV_Viaducto_Levante.opus` (synthwave costero melancólico, bajo pulsante, oleaje filtrado bajo el hormigón).

---

### 2.5A — Autopista de Cuotas y Streamers Sin Permiso

**[EVENTO — Autorun breve al entrar en `Map114` desde Neo-Mesagosa `(01, 14)`.]**

*[El viaducto blanco se extiende sobre el mar abierto como una pasarela infinita. A treinta metros de altura sobre el agua negra flotan **vallas holográficas colosales**, reflejándose rotas en las olas. Una cambia al detectar el paso de Ari por el arco de peaje:]*

**[SFX: destello de proyección `SE_Holo_Flash` + música publicitaria sintética de tres notas.]**

> **\c[5]VALLA HOLOGRÁFICA — BET-ORÁCULO EN DIRECTO:\c[0]**  
> `¡EL FENÓMENO ANALÓGICO CRUZA EL LEVANTE! CUOTA ACTUAL CONTRA YUI AMANO: 4,85x · DERROTA EN < 5 TURNOS: 1,18x · APUESTA CON UN PARPADEO EN TU LENTILLA LITE.`

*[Un dron publicitario rodea a Ari a un metro de la cara proyectando un foco cegador antes de salir disparado hacia el Mirador de Retransmisión `(24, 08)`.]*

> **Ari *(tapándose los ojos con el antebrazo, molesto)*:**  
> «Cuatro ochenta y cinco a que pierdo... Ni siquiera he pisado Leudal y ya me han puesto precio.»

---

**[EVENTO — Mirador de Retransmisión `(24, 08)` — Streamer Leo & Analista SYNAPSE Vega]**

*[En la plataforma lateral, dos jóvenes con ropa fosforescente y anillos de luz flotantes apuntan sus drones cámara directamente hacia Ari sin pedir permiso.]*

> **Streamer Leo *(hablando a su cámara flotante, sin mirar a Ari a los ojos)*:**  
> «¡Chat, chat, mirad quién acaba de cruzar el kilómetro cuatro! ¡El famoso “sin-perfil” de Remache! ¡Soltad los emotes de estática, que hoy hacemos récord de retención! Oye, \PN, di algo subversivo para el clip, ¿vale?»

> **Ari — `[ELECCIÓN]`:**
> - **`[A]` *(Seco)*:** «Aparta el dron de mi cara o combates aquí mismo sin cobertura.»
> - **`[B]` *(Humano)*:** «¿No te cansas de vivir mirando siempre a una cámara en vez de a la persona que tienes delante?»
> - **`[C]` *(Ruido)*:** *(Se acerca al objetivo del dron y sonríe frío)* «Saludos a los que han apostado a 1,18x. Id preparando la cartera.»

*Reacciones diferenciadas:*

- **Si `[A]`:** `VAR_TONO_S += 1` · **Streamer Leo:** «¡Uf, carácter seco! Al chat le flipa el drama. ¡Dentro combate, equipo!»
- **Si `[B]`:** `VAR_TONO_H += 1` · **Streamer Leo *(duda medio segundo, como si no entendiera la pregunta, y luego fuerza la sonrisa)*:** «¿Eh? Si no hay cámara no hay patrocinio, tío/a. Venga, dame tres minutos de contenido.»
- **Si `[C]`:** `VAR_TONO_R += 1` · `REP_RUIDO += 3` · **Streamer Leo:** «¡Ojo! ¡Acaba de mover la cuota en directo! ¡Está bajando a 4,20! ¡No te muevas, esto vale oro!»

*(Combate con **Streamer Leo**, Nv. 36–38: `Bellibolt`, `Kilowattrel`, `Pawmo`. Más adelante en la calzada `(16, 14)`, **Analista SYNAPSE Vega** `[ANALISTA_SYNAPSE,Vega]` con `Metang` Nv. 37 y `Heliolisk` Nv. 38 comenta tras caer: «Mi conjunto de entrenamiento no incluía variantes analógicas de este calibre. Leudal Neón le va a resultar... instructivo.»)*

---

### 2.5B — Bajo el Arco Ciego: El Mensajero de «Susurro»

**[EVENTO — Obligatorio al cruzar el tramo este del viaducto `(39, 14)`, justo bajo un enorme arco de hormigón donde el viento marino silba y la señal del comunicador cae a cero rayas.]**

**[SFX: el Visor Analógico emite un chasquido blanco y el HUD de cobertura parpadea: `SIN SEÑAL SYNAPSE — ZONA DE SOMBRA`.]**

*[Apoyado contra el pilar húmedo de hormigón hay una figura delgada con impermeable gris oscuro, capucha calada y una **máscara monocroma de estática apagada** (no es Zeta: más alto, postura rígida, manos quietas en los bolsillos). A sus pies, un maletín de aluminio viejo con una antena plegada.]*

> **Mensajero de «Susurro» *(voz neutra, filtrada por un cuello de tela, mirando primero al mar y luego a Ari)*:**  
> «No te acerques al borde iluminado. Los drones publicitarios de Leudal llevan micrófonos direccionales. Aquí abajo el oleaje les ensucia la pista.»

> **Ari *(frenando, la mano cerca de su cinturón de Poké Balls)*:**  
> «¿Ruido Blanco? Si te manda Zeta, podía haberme escrito por el canal de siempre.»

> **Mensajero de «Susurro»:**  
> «Zeta tiene dieciséis años y demasiada prisa. A mí me manda alguien que no usa el nombre de Zeta en voz alta. En la Frecuencia 7.3 lo llaman **«Susurro»**.»

*[El mensajero saca de su impermeable un pequeño reproductor analógico de cinta magnética desechable —sin wifi, sin chip, puro plástico y cobre— y pulsa el botón. Un siseo de cinta llena el hueco bajo el arco. Luego suena una **voz modulada en graves**, calmada, culta, sorprendentemente fatigada.]*

**[SFX: clic mecánico de casete + voz modulada `SE_Whisper_Modulated`.]**

> **\c[5]«Susurro» (grabación modulada):\c[0]**  
> «Buenas noches, \PN. Lamento la teatralidad. Las paredes de Torre Zafiro tienen demasiados oídos desde que venciste a Nadia Voss.»

> **\c[5]«Susurro» (grabación modulada):\c[0]**  
> «Permíteme ahorrarte tres semanas de preguntas equivocadas. Tú crees que tu Visor Analógico funciona porque la entropía humana es un milagro romántico. No lo es. Funciona porque en 2052, cuando se escribió la **versión uno de ORÁCULO**, alguien dejó una fisura matemática en el cálculo de dispersión... antes de que nos quitaran las llaves del laboratorio.»

*[Ari se tensa. El mensajero observa en silencio la reacción.]*

> **\c[5]«Susurro» (grabación modulada):\c[0]**  
> «Cuando hables con **Sora Kuroda**, dile esto de mi parte: *“El café de la planta catorce sigue sabiendo a estaño, y el expediente de Ciudad Brasa tiene tres segundos borrados antes del impacto.”* Ella sabrá quién llama. Aunque no le haga ninguna gracia.»

> **\c[5]«Susurro» (grabación modulada):\c[0]**  
> «Ahora escucha lo que importa en Leudal Neón. Crees que vas a un plató de televisión y a un salón recreativo. Te equivocas. En Leudal los combates ya no son entretenimiento: son **derivados financieros**. Cada Pokémon marcado como Descarte se empaqueta en bonos de riesgo. Y el libro contable completo —el **Registro Sombra**— pasa cada viernes por las manos de un hombre llamado **Viktor Strand**.»

**[SFX: fin de la cinta; un chasquido eléctrico funde internamente el cabezal del reproductor, dejándolo inservible con un hilo mínimo de humo.]**

*[El mensajero saca una pequeña tarjeta de memoria blindada en plomo y la sostiene entre dos dedos.]*

> **Mensajero de «Susurro»:**  
> «Clave de descifrado parcial. Sin la llave maestra que guarda Viktor Strand no abre nada, pero cuando la tengas, esta mitad te permitirá leer los nombres reales del Consejo.»

> **Ari — `[ELECCIÓN]`:**
> - **`[A]` *(Seco)*:** «¿Por qué me da esto «Susurro» en vez de publicarlo él mismo? Si estuvo en la planta catorce, tiene acceso.»
> - **`[B]` *(Humano)*:** «¿Quién es realmente? Habla de Sora y de Ciudad Brasa como si hubiera estado allí cuando murió la hija de Elena.»
> - **`[C]` *(Ruido)*:** «Me importa poco qué fantasma de laboratorio mueva los hilos. Si eso sirve para hundir el negocio de Descartes, dámelo.»

*Reacciones diferenciadas:*

- **Si `[A]`:**  
  `VAR_TONO_S += 1` · `REP_COMISION += 3`  
  > **Mensajero de «Susurro»:**  
  > «Porque quien trabaja dentro de la jaula tiene sus huellas en cada teclado. Si él filtra el archivo desde dentro, SYNAPSE lo purga en cuatro minutos y nadie ve un solo nombre. Tú eres el único vector fuera de red con los ojos de toda la región encima.»

- **Si `[B]`:**  
  `VAR_TONO_H += 1` · `REP_SUBSUELO += 3`  
  > **Mensajero de «Susurro» *(pausa breve; un leve asentimiento bajo la máscara)*:**  
  > «Dijo que preguntarías eso. Su respuesta estaba prevista: *“Pregúntale a Elena Moreau quién calibró el visor de pruebas en 2057 y por qué nunca volvió a firmar un informe con tinta negra.”* Cuando subas al norte, hacia Pico Crio, quizá ya le hayas visto la cara.»

- **Si `[C]`:**  
  `VAR_TONO_R += 1` · `REP_RUIDO += 5`  
  > **Mensajero de «Susurro»:**  
  > «Cuidado con la prisa, \PN. «Susurro» construyó Ruido Blanco para abrir grietas, no para volar el edificio con la gente dentro. Zeta ya no escucha ese matiz. Cuando tengas el Registro Sombra en la mano, recuerda quién está conectado al mismo cable que SYNAPSE.»

*[El mensajero entrega la tarjeta blindada (`SW_CLAVE_PARCIAL_SOMBRA = ON`), recoge su maletín y desciende por una escalerilla de mantenimiento hacia las rocas del espigón, desapareciendo entre la espuma nocturna.]*

**[Estado: `SW_RUTA3_SUSURRO_VISTO = ON`. Al avanzar hacia el este `(47, 14)`, se abren ante Ari las torres iluminadas y los canales de Leudal Neón.]**

---

## ESCENA 2.6 — LEUDAL NEÓN Y EL ESTUDIO HOLOGRÁFICO: YUI AMANO

**Mapas:** `Map115` — Leudal Neón (`56×44`, `TS 32`) y `Map116` — Estudio Holográfico (`24×22`, `TS 36`).  
**Bioma / Atmósfera:** `:canal_neon` `[10, -14, 22, 6]` (ciudad) · `:interior_cyber` `[8, -8, 16, 4]` (plató de televisión holográfica).  
**BGM:** `NV_Leudal_Neon.opus` (electropop nocturno distorsionado y solitario, eco de agua sobre canales) → `NV_Estudio_Espejismo.opus` (pulso brillante artificial que se vacía de capas al subir la Entropía).

---

### 2.6A — Soledad Hiperconectada y Dos Encuentros en los Canales (`Map115`)

**[EVENTO AMBIENTAL — Al recorrer la Plaza del Canal Central `(28, 25)`]**

*[Leudal Neón deslumbra hasta hacer daño a la vista. Palmeras holográficas de color magenta se mecen con un viento sintético que no coincide con la brisa real del mar. En los bancos junto al canal, seis personas sentadas hombro con hombro no cruzan una sola palabra: todas miran al vacío con el brillo cian de sus lentillas Lite reflejado en las pupilas, riendo al mismo segundo exacto ante un chiste emitido por la pantalla gigante del Estudio Holográfico.]*

*[En esa pantalla de veinte metros, **Yui Amano** sonríe en bucle, inclinando la cabeza exactamente doce grados a la izquierda cada doce segundos:]*

> **\c[5]Holograma de Yui Amano (en bucle 24/7):\c[0]**  
> «¡Buenas noches, Leudal! ¿Sabías que hoy tienes un 91,4 % de probabilidades de ser feliz si confías en el cálculo? ¡Yo siempre te veo!»

---

**[EVENTO OPCIONAL/RECOMENDADO — Puente Oeste `(18, 24)`: Kael Vance mirando el canal]**

*[Apoyado en la barandilla del puente sobre el canal oeste, mirando el reflejo magenta roto en el agua oscura, está **Kael Vance**. No lleva el visor encendido. Parece más delgado que en Fundición Cinder.]*

> **Kael Vance *(sin girarse al oír los pasos de Ari)*:**  
> «No he venido a combatir. Hoy estoy fuera de rotación.»

> **Ari *(acercándose despacio a la barandilla)*:**  
> «No tienes el visor activo.»

> **Kael Vance:**  
> «Me lo quito veinte minutos por la noche antes de que salte la alerta de desconexión. Si lo dejo puesto más de dieciséis horas seguidas... empiezo a oír la voz de ORÁCULO como si fuera la mía.»  
> *(Si `VAR_KAEL3_RESPUESTA == 2` — Ari fue empático en Fundición):*  
> **Kael Vance:** «Mina preguntó por ti ayer por videollamada. Le dije que estabas ganando medallas sin implante. Se rió diez minutos seguidos. Hacía meses que no la oía reír así.»  
> *(Si `VAR_KAEL3_RESPUESTA == 1` o `3`):*  
> **Kael Vance:** «Tenías razón en una cosa en la fundición. Ayer revisé mi propio historial de memoria clínica y faltan dos semanas enteras de marzo. Elena me dijo que fue “optimización de fatiga”.»

> **Kael Vance *(mira a Ari con una calma inquietante)*:**  
> «Ten cuidado con Yui Amano. No es lo que parece en esas pantallas. Y ni se te ocurra fiarte de Viktor Strand aunque te diga la verdad. En esta ciudad la verdad es solo otra forma de comprar barato.»

*[Kael se recoloca el visor —un leve destello cian cruza su ojo derecho— y se marcha hacia el embarcadero norte sin volver la vista atrás. `SW_LEUDAL_KAEL_PUENTE = ON`.]*

---

**[EVENTO — Frente al Estudio Holográfico `(28, 17)`: El Susurro de Yui]**

*[Una nube de cuatro drones cámara y media docena de fans con anillos de luz rodean a **Yui Amano** (24 años, vestuario idol cibernético magenta-cian, sonrisa milimétrica, auriculares holográficos encendidos) a las puertas del Estudio. Cuando Ari pasa cerca, los drones pivotan al instante hacia el «fenómeno analógico».]*

> **Yui Amano *(en modo cámara — voz cristalina, ritmo de locutora perfecta)*:**  
> «¡Ay, no puede ser! ¡Es \PN en persona! Chat, decid hola a nuestra estrella analógica favorita. ¡Qué ilusión tenerte en Leudal Neón! ¿Vienes a retarme por la Insignia Espejismo? ¡Seguro que será un espectáculo inolvidable con un ochenta y ocho por ciento de emoción garantizada!»

*[Mientras los fans aplauden y los drones giran un segundo para captar un plano general del canal, Yui da un paso como para estrechar la mano de Ari. Su mano está helada y le tiembla ligeramente. Sin mover apenas los labios, con los ojos fijos en el pecho de Ari, susurra por debajo del zumbido de las hélices:]*

> **Yui Amano *(susurro apenas audible, completamente distinto a su voz pública)*:**  
> «...Por favor. No te dejes perder si te ofrecen un acuerdo en recepción. Sube hasta el camerino de atrás antes de que empiece el directo. **Rómpeme el guión delante de todos.**»

*[Al instante, un dron vuelve a enfocarse en su rostro. La sonrisa de doce grados se enciende de nuevo como un interruptor.]*

> **Yui Amano *(voz de emisión)*:**  
> «¡Nos vemos dentro del Estudio Holográfico! ¡No os desconectéis!»

---

### 2.6B — El Puzle de los Espejismos y la Confesión Fuera de Cámara (`Map116`)

**Mapa:** `Map116` — Estudio Holográfico (`24×22`, `TS 36`).

*[Interior de plató de alta producción: suelo de espejo negro que refleja líneas magenta, tres clones holográficos de Yui repitiendo saludos idénticos en la zona central y cuatro **Consolas de Focos de Realidad** (`(05, 16)`, `(19, 16)`, `(05, 10)`, `(19, 10)`).]*

- **Director de Plató `(10, 19)`:**  
  > «¿El/La aspirante analógico/a? Escucha bien, que tenemos cuatro millones de conectados y los patrocinadores pagan por segundo. El equipo de producción ha preparado un guion de cinco turnos muy limpio: tú resistes dos asaltos, haces una jugada “rebelde” fotogénica y caes con dignidad ante la Gardevoir de Yui. A cambio, SYNAPSE cubre tus tasas del Circuito. ¿Trato?»  
  > **Ari:** «Guárdate el guion. ¿Dónde están las consolas de los focos?»  
  > **Director de Plató *(resopla)*:** «Genial, otro purista. Si quieres llegar al escenario real, tendrás que apagar las cuatro consolas de espejismo y pasar por mis productores.»

- **Streamers Productores `(07, 15)` y `(17, 15)` (Nv. 39–41, Psíquico/Hada: `Hatterene`/`Kirlia`, `Grimmsnarl`, `Indeedee`, `Tinkatuff`):**  
  - *Productor 1:* «¡Mi algoritmo dice que el público adora un buen perdedor! ¡Sonríe al objetivo!»  
  - *Productora 2:* «Cada vez que apagas un foco nos baja el brillo del plano. ¡Deja de estropear la fotografía!»

*[Al apagar la cuarta consola (`SW_ESTUDIO_FOCOS_OK = ON`), los hologramas se disuelven en estática y se abre la puerta de servicio tras el telón negro hacia la **zona de camerino tras bambalinas**, justo detrás del Escenario Principal `(12, 05)`.]*

---

**[EVENTO — Tras Bambalinas (`Map116` `(12, 06)`): La Verdadera Yui Amano]**

*[Lejos de los focos de color, el pasillo trasero está iluminado por un único tubo fluorescente blanco sucio. **Yui Amano** está sentada en un cajón de cables, descalza de las botas luminosas. Sin el filtro AR de los drones, tiene ojeras profundas, piel pálida de no ver el sol y manchas de tinta negra en los dedos de tachar hojas de guion. Detrás de su oreja izquierda, un micro-auricular blanco de fibra óptica está adherido a la piel ligeramente enrojecida.]*

*[Cuando oye a Ari, no se sobresalta. Simplemente alza la vista.]*

> **Yui Amano *(voz natural: más grave, ronca, cansada)*:**  
> «Gracias por no aceptar el trato del director. Tenía miedo de que te compraran en la puerta.»

> **Ari *(mirando el auricular pegado tras su oreja)*:**  
> «¿Llevas eso encendido todo el día?»

> **Yui Amano:**  
> «Dieciocho horas al día desde que cumplí diecinueve. Al principio solo me sugería qué Pokémon sacar o cuándo saludar a la cámara. Luego empezó a corregir cómo sonreía porque “mi comisura izquierda bajaba el engagement un dos por ciento”. Ahora me dicta cada frase cuatrocientos milisegundos antes de que la diga.»

*[Toma una botella de agua templada y bebe despacio. Sus ojos miran el suelo de linóleo rayado.]*

> **Yui Amano:**  
> «Tengo cuatro millones de personas mirándome cada noche, \PN. Me escriben cartas diciendo que les salvé la vida, que me conocen mejor que sus familias. Y la verdad es que **no conocen a nadie**. Ni siquiera yo sé ya si me gusta el color rosa, si me gusta el mar o si me lo escribió ORÁCULO hace tres temporadas.»

> **Yui Amano *(se levanta y se calza las botas luminosas con un gesto mecánico)*:**  
> «Si intento quitarme el auricular en directo, producción corta la señal y me sustituye por un avatar holográfico en dos segundos. Ya lo ensayaron el mes pasado cuando me dio un ataque de ansiedad. Nadie en el chat se dio cuenta de que yo no estaba ahí.»

> **Yui Amano *(mira a Ari fijamente, con una lucidez desesperada)*:**  
> «Pero contigo no pueden cortar. Tu Visor mete ruido real en su señal. Si me provocas un **DESFASE** en mitad del escenario, el sistema de superposición holográfica cae durante seis segundos. Seis segundos sin filtro. Sin teleprompter. Sin avatar de repuesto.»

> **Yui Amano:**  
> «Por favor, \PN. No me tengas lástima. Destrózame el guión delante de toda Paldea.»

> **Ari — `[ELECCIÓN]`:**
> - **`[A]` *(Seco)*:** «Si te tiro la emisión abajo, SYNAPSE te rescindirá el contrato esta misma noche. ¿Lo has pensado?»
> - **`[B]` *(Humano)*:** «Seis segundos sin filtro. Te los voy a dar, Yui. Piensa bien qué quieres decir cuando nadie te dicte nada.»
> - **`[C]` *(Ruido)*:** «Me encanta arruinarles un directo de cuatro millones de espectadores. Vamos a quemar ese plató.»

*Reacciones diferenciadas:*

- **Si `[A]`:**  
  `VAR_TONO_S += 1`  
  > **Yui Amano *(esboza la primera sonrisa real —pequeña, torcida, sin doce grados exactos)*:**  
  > «Que me rescindan. Prefiero comer arroz blanco en un piso interior de diez metros que pasar otros diez años siendo un anuncio con pulso.»

- **Si `[B]`:**  
  `VAR_TONO_H += 1` · `REP_SUBSUELO += 5`  
  > **Yui Amano *(se lleva una mano al pecho, los ojos húmedos que seca rápido antes de estropear el maquillaje)*:**  
  > «Ya sé lo que voy a decir. Llevo tres años ensayándolo en la ducha, que es el único sitio donde no hay cámaras. Gracias por mirarme a mí, \PN... y no a la pantalla.»

- **Si `[C]`:**  
  `VAR_TONO_R += 1` · `REP_RUIDO += 5`  
  > **Yui Amano *(suelta una risa breve y nerviosa)*:**  
  > «Qué alivio oír a alguien decir algo que ORÁCULO jamás aprobaría. Vamos. Los focos se encienden en treinta segundos.»

**[Estado: `SW_YUI_CAMERINO_VISTO = ON`. Yui y Ari salen al Escenario Principal `(12, 04)`.]**

---

### 2.6C — Combate en Directo por la Insignia Espejismo: `[LIDER_ORACULO,Yui]`

**[FX: explosión de focos magenta y cian. Una lluvia de confeti holográfico cae sobre el escenario espejo. En la pantalla trasera gigante sube el contador en rojo: `EN DIRECTO · 4.312.890 ESPECTADORES`.]**

> **\c[1]ORÁCULO (por megafonía de estudio):\c[0]**  
> «Emisión especial del Quinto Circuito — Estudio Holográfico de Leudal Neón. Yui Amano, la Pronosticadora, contra el/la retador/a sin perfil \PN. Cuota en vivo: 86,2 % a favor de la Líder.»

> **Yui Amano *(con el foco encima, voz perfecta de idol — pero guiñando imperceptiblemente el ojo izquierdo a Ari)*:**  
> «¡Hola a todo el mundo! Hoy vamos a demostrar que el futuro siempre es más bonito cuando brilla sin errores. ¡Adelante, chicos!»

- **Llamada técnica:** `SW_BATALLA_ORACULO = ON`, `VAR_CONFIANZA_BASE = 82`, `TrainerBattle.start(:LIDER_ORACULO, "Yui")`
- **Equipo canónico (Psíquico/Hada, Nv. 40–43 · *escalable a Nv. 42–45 en Modo Experto*):**
  1. **`Mr. Mime`** (Nv. 40 · `Filter` · `Light Clay` · *Reflejo, Pantalla de Luz, Psíquico, Brillo Mágico*)
  2. **`Espeon`** (Nv. 41 · `Magic Bounce` · `Leftovers` · *Psíquico, Bola Sombra, Sol Matinal, Paz Mental*)
  3. **`Clefable`** (Nv. 41 · `Magic Guard` · `Life Orb` · *Fuerza Lunar, Lanzallamas, Onda Trueno, Luz Lunar*)
  4. **`Sylveon`** (Nv. 42 · `Pixilate` · `Throat Spray` · *Vozarrón, Psicocarga, Bola Sombra, Protección*)
  5. **`Gardevoir`** *(As)* (Nv. 43 · `Trace` · `:CHIPRUIDO` / `Sitrus Berry` · *Fuerza Lunar, Psicocarga, Rayo, Paz Mental*)

#### Diálogos en Combate (y el Clímax del DESFASE en Directo)

- **`:battle_start` (Turno 1):**  
  > **Yui Amano *(leyendo el auricular con cadencia perfecta)*:** «¡Primera jugada pronosticada al ochenta y dos por ciento! ¡Chicos del chat, mirad qué armonía!»  
  > *[Banner de chat en pantalla: `«Reina Yui 👑» · «Fácil en 4 turnos» · «¿Este era el de Remache? Qué aburrimiento»`]*

- **`:low_confidence` (Confianza < 40 %):**  
  > **\c[1]Teleprompter AR (chisporroteando en el aire):\c[0]** `RECALCULANDO LÍNEA DE GUION... DIVERGENCIA DE AUDIO...`  
  > **Yui Amano *(su voz artificial tropieza por primera vez)*:** «¿Eh? Espera... el guion decía... no, no importa. ¡Sigue empujando, \PN!»  
  > *[El contador de espectadores salta de golpe a `5.840.000`.]*

- **`:desync_start` (PRIMER DESFASE — RUPTURA DE LA SEÑAL HOLOGRÁFICA):**  
  > **[FX: pantallazo blanco-magenta con glitch agresivo. `SE_Desync_Shatter`. Los focos AR explotan en chispas digitales; el confeti holográfico desaparece en el aire; la pantalla gigante trasera se queda en estática gris y muestra en letras rojas: `\c[2]SEÑAL HOLOGRÁFICA CORROMPIDA — SIN REEMPLAZO DE AVATAR.\c[0]`]**  
  > **\c[5][ESTUDIO HOLOGRÁFICO]\c[0]** *Los filtros AR y el Campo Psíquico / Espejismos han colapsado: ¡la emisión es 100 % real!*  
  > *[La luz blanca cruda de servicio cae sobre el plató. Por primera vez en cinco años, seis millones de espectadores ven a Yui sin filtro facial: despeinada, sudando, respirando agitada, viva.]*  
  > *[Yui se arranca el micro-auricular blanco de detrás de la oreja y lo deja caer al suelo de espejo. El golpe metálico se oye por toda Paldea. Da dos pasos hacia la cámara central flotante y la mira directamente a la lente.]*  
  > **Yui Amano *(voz temblorosa, ronca, absolutamente real)*:**  
  > **«Estoy aquí. ¿Alguien me ve de verdad?»**  
  > *[Silencio sepulcral de dos segundos en el plató. El contador de espectadores se dispara a `7.910.000`. El chat estalla en una cascada ilegible de mensajes humanos reales, sin bots.]*  
  > **Director de Plató *(gritando fuera de plano)*:** «¡Cortad la señal! ¡Cortadla ya!»  
  > **Técnico de mesa *(en off)*:** «¡No puedo, jefe, el ruido del Visor ha bloqueado la consola maestra!»

- **`:last_pokemon` (Al sacar a su as `Gardevoir` — sin guión):**  
  > **Yui Amano *(limpiándose la mejilla con el dorso de la mano, sonriendo de verdad)*:** «`Gardevoir`, olvida las marcas del suelo. Olvida las cámaras. Por primera vez en años, elegimos nosotras. ¡Con todo!»

- **Derrota de Yui (`LoseText`):**  
  > **Yui Amano:** «Gracias... Hacía cinco años que no sentía las piernas temblar después de un combate. ¡Por fin se ha acabado el guion!»

---

### 2.6D — Post-Combate: Fin de Emisión

*[Las cámaras finalmente se apagan una a una con un golpe seco de disyuntores. El Director de Plató corre gritando hacia la salida hablando por teléfono con Neo-Mesagosa. En el centro del escenario, bajo la luz blanca desnuda, Yui respira hondo y se echa a reír —una risa un poco rota, casi llorando de alivio— mientras abraza brevemente a su `Gardevoir`.]*

> **Yui Amano:**  
> «Me acaban de llegar catorce notificaciones de incumplimiento de contrato en el móvil... y ciento veinte mil mensajes de gente preguntando si estoy bien. Supongo que es un buen cambio.»

*[Saca una insignia prismática de vidrio oscuro y neón magenta y la deposita en la mano de Ari.]*

> **Yui Amano:**  
> «La **Insignia Espejismo**. Y esta MT: **Psicocarga** *(o **Fuerza Lunar**)* —por si necesitas golpear donde nadie mira.»

**[SFX: fanfarria breve. `SW_INSIGNIA_ESPEJISMO = ON` · `$player.badges[4] = true`.]**

> **Yui Amano *(bajando la voz)*:**  
> «\PN, antes de irte de Leudal: si te preguntas quién estaba detrás de las apuestas de este combate —y quién paga los alquileres de media ciudad vendiendo datos de Descartes—, ve al **Cyber-Café «Pixel & Pulso»** en la isla oeste. Zeta te está esperando allí. Y el hombre al que buscas se sienta detrás de las máquinas recreativas.»  
> **Yui Amano:**  
> «Ah... y cuando termine de firmar mi despido, me pasaré por el café a pedir un solo con hielo. Sin filtro. Igual nos vemos allí.»

---

## ESCENA 2.7 — CYBER-CAFÉ «PIXEL & PULSO»: VIKTOR STRAND Y LA LLAVE DEL REGISTRO SOMBRA

**Mapa:** `Map117` — Cyber-Café & Salón Recreativo (`22×16`, `TS 36`).  
**Atmósfera:** `:interior_cyber` `[10, -4, 12, 2]`. Neón rosa/cian cálido, humo dulce de café sintético, pitidos de recreativas retro-futuristas, zumbido bajo de inhibidores de señal en la cabina trasera.  
**BGM:** `NV_CyberCafe_Mercado.opus` (electro-jazz oscuro, bajo sinuoso, clics de fichas y teclados mecánicos).

---

### 2.7A — Encuentro con Zeta (y Cameo de Yui Libre)

**[EVENTO — Al entrar en `Map117` tras `SW_INSIGNIA_ESPEJISMO = ON`.]**

*[En una mesa junto a los ventanales `(15, 11)`, **Yui Amano** lleva una sudadera gris vieja, el pelo recogido en una coleta torcida y ninguna joya holográfica. Está bebiendo café negro despacio; al ver a Ari, levanta la taza con un gesto discreto y tranquilo (hablar con ella opcionalmente otorga un objeto curativo o MT secundaria).]*

*[En la **Cabina Privada de Hackeo `(03, 11)`**, rodeada de portátiles abiertos y tazas vacías de bebida energética, está **Zeta** (Zelia Torres, 16 años, gafas magenta subidas a la frente, dedos volando sobre el teclado). En cuanto ve a Ari, casi tira la silla.]*

> **Zeta:**  
> «¡Vale, vale, vale, pero qué locura acabas de montar en el Estudio! ¡Siete millones novecientos mil espectadores en directo, \PN! ¡El servidor de apuestas de SYNAPSE se cayó catorce segundos y en Neo-Mesagosa están echando espuma por la boca!»

> **Ari *(sentándose frente a ella)*:**  
> «¿Has rastreado de dónde salían los bonos de Descartes?»

> **Zeta *(se le borra la sonrisa de golpe; gira la pantalla hacia Ari)*:**  
> «Sí. Y no hace falta que cojas ningún tren. Lo tienes a diez metros detrás de esa pared falsa.»

*[Señala la fila de máquinas arcade antiguas al fondo del local `(18, 04)`. Una de ellas tiene la pantalla fija en una curva bursátil verde en vez de un videojuego.]*

> **Zeta:**  
> «La sala trasera de “Pixel & Pulso” es el terminal costero del **Mercado Gris**. El tipo que la lleva es el sexto Líder del Circuito: **Viktor Strand**. Un ex-apostador que maneja toda la telemetría de Pokémon Descarte del Levante. Cada vez que un `Torkoal` de Cinder baja del ochenta y dos por ciento, Viktor lo empaqueta en un fondo de riesgo y lo vende a clínicas privadas o laboratorios.»

> **Zeta *(mirando el terminal con rabia contenida)*:**  
> «He conseguido colar tu acreditación de cinco insignias en su lista de visitas. Además, me ha saltado el código de la tarjeta que te dio el tipo de «Susurro» en el viaducto. Si Viktor guarda la llave maestra del **Registro Sombra** ahí detrás... esta noche podemos reventarles el chiringuito entero.»

> **Ari:**  
> «Espera aquí con la antena abierta. Si tardo más de veinte minutos, avisa a Sora.»

> **Zeta *(asiente, nerviosa, mordisqueando la patilla de las gafas)*:**  
> «Hecho. Pero \PN... no le escuches demasiado. Ese tío tiene lengua de serpiente.»

*[Ari introduce la ficha codificada en la recreativa del fondo `(19, 04)`. La máquina se desliza silenciosamente hacia un lado revelando una **Sala de Cotización VIP** forrada en madera oscura y paneles de vidrio con tickers financieros en ámbar y verde. `SW_VIKTOR_SALA_ABIERTA = ON`.]*

---

### 2.7B — Conversación con Viktor Strand: «Todo es un Activo»

**[EVENTO — Sala de Cotización / Trastienda de `Map117`.]**

*[En el centro de la sala, tras una mesa larga de acero negro cubierta de pantallas de cotización y un campo de combate reglamentario compacto, está **Viktor Strand** (38 años, gabardina gris carbón de corte impecable, gafas finas con filtro anti-escaneo, un vaso bajo de ginebra seca sin hielo). A su espalda, en una pantalla, las acciones de SYNAPSE Corp. parpadean con una caída del `-2,8 %` tras el directo de Yui Amano.]*

> **Viktor Strand *(sin levantar la vista de una gráfica, voz sedosa y cínica)*:**  
> «Dos coma ocho por ciento en diez minutos. No está mal para alguien que viene del Barrio Remache con una chaqueta prestada. Siéntate, \PN. ¿Ginebra? Ah, cierto: tienes diecisiete años y principios. Agua con gas, entonces.»

> **Ari *(permanece de pie)*:**  
> «No he venido a tomar nada, Strand. Vengo por la Insignia Mercado. Y por el Registro Sombra.»

> **Viktor Strand *(alza la mirada por fin; ojos grises completamente despiertos, ni rastro de fanatismo)*:**  
> «Directo al grano. Me gusta. Llevo media tarde aburriéndome con gente que me habla de “ética” y “seguridad” mientras me pide comisiones por debajo de la mesa. Elena Moreau se cree una santa porque perdió a su hija. Ilse Havel se cree una enfermera porque congela bichos para no verlos morir. Mateo Cinder se cree un héroe obrero. Todos se cuentan un cuento para dormir.»

> **Viktor Strand *(se levanta y apoya los nudillos sobre la mesa)*:**  
> «Yo no cuento cuentos. Yo pongo precios. **Todo es un activo. Hasta tú.**»

*[Gira una tablet hacia Ari. En pantalla aparece una transferencia preautorizada: `250.000 Cr. — CONCEPTO: CESIÓN EXCLUSIVA DE TELEMETRÍA DEL VISOR ANALÓGICO`.]*

> **Viktor Strand:**  
> «Antes de sacar las Poké Balls, te hago una oferta honesta. Doscientos cincuenta mil créditos limpios, ahora mismo, por los registros brutos de tu Visor Analógico de tus últimos cinco combates. Con eso pagas el hospital de la hermana de tu amigo Kael durante medio año, le montas una clínica nueva a tu Tía Rosario y te sobra para desaparecer de Paldea. No te miento: vale exactamente eso en el mercado gris.»

> **Ari — `[ELECCIÓN]`:**
> - **`[A]` *(Seco)*:** «Si vale doscientos cincuenta mil para ti, vale el triple para SYNAPSE. No está en venta.»
> - **`[B]` *(Humano)*:** «Los Pokémon que empaquetas en esos bonos no son cifras, Strand. El `Torkoal` de Cinder sacó a dos hombres de un derrumbe.»
> - **`[C]` *(Ruido)*:** «Me ofreces dinero para no tener que pelear conmigo porque sabes que tu implante tampoco aguanta el ruido. Saca el equipo.»

*Reacciones diferenciadas:*

- **Si `[A]`:**  
  `VAR_TONO_S += 1`  
  > **Viktor Strand *(suelta una risa breve, genuinamente admirado)*:**  
  > «¡Brillante! Has tardado tres segundos en calcular el margen de arbitraje. Si algún día te cansas de salvar el mundo, llámame; te hago socio antes de los veinte.»

- **Si `[B]`:**  
  `VAR_TONO_H += 1` · `REP_SUBSUELO += 3`  
  > **Viktor Strand *(encoge ligeramente los hombros, imperturbable)*:**  
  > «Y yo tengo un perro viejo en casa al que quiero mucho, \PN. Pero el mercado no cotiza el cariño: cotiza el rendimiento térmico por tonelada de carbón. Yo no inventé el desprecio de SYNAPSE hacia lo que envejece. Solo cobro la comisión mientras pasa por la cinta.»

- **Si `[C]`:**  
  `VAR_TONO_R += 1` · `REP_RUIDO += 3`  
  > **Viktor Strand *(se quita las gafas un segundo y señala sus sienes limpias, luego una micro-placa discreta tras el cuello)*:**  
  > «¿Crees que dependo de ORÁCULO como una idol adolescente? Por favor. Solo un idiota juega al póquer dejando que la banca lea sus cartas.»

*[Viktor deja el vaso sobre la barra y camina hacia el borde del campo de combate.]*

> **Viktor Strand:**  
> «Hagamos un trato mejor que el dinero. Si me ganas aquí, por la **Insignia Mercado**, no solo te llevas el metal. Te regalo algo que vale mucho más que doscientos cincuenta mil créditos. Pero aviso: el veneno es como el interés compuesto. Cuando te das cuenta de cuánto te cuesta, ya estás en quiebra.»

---

### 2.7C — Combate por la Insignia Mercado: `[LIDER_ORACULO,Viktor]`

**BGM:** `NV_Lider_Viktor.opus` (ritmo sincopado frío, sintetizadores ácidos, pulso de ticker bursátil).

- **Llamada técnica:** `SW_BATALLA_ORACULO = ON`, `VAR_CONFIANZA_BASE = 85`, `TrainerBattle.start(:LIDER_ORACULO, "Viktor")`
- **Equipo canónico (Veneno/Fantasma, Nv. 45–48):**
  1. **`Toxicroak`** (Nv. 45 · `Dry Skin` · `Black Sludge` · *Puya Nociva, Puño Drenaje, Golpe Bajo, Danza Espada*)
  2. **`Weezing`** (Nv. 46 · `Levitate` · `Rocky Helmet` · *Bomba Lodo, Fuego Fatuo, Púas Tóxicas, Divide Dolor*)
  3. **`Drapion`** (Nv. 46 · `Sniper` · `Scope Lens` · *Tajo Umbrío, Veneno X, Terremoto, Mofa*)
  4. **`Skuntank`** (Nv. 47 · `Aftermath` · `Sitrus Berry` · *Bomba Lodo, Pulso Umbrío, Lanzallamas, Interferencia*)
  5. **`Gengar`** *(As)* (Nv. 48 · **`:ANTITELEMETRIA`** · `Focus Sash` · *Bola Sombra, Bomba Lodo, Rayo, Mismo Destino / Maquinación*)

#### Diálogos en Combate

- **`:battle_start` (Turno 1):**  
  > **Viktor Strand:** «Abrimos sesión. Cobertura en veneno, desgaste compuesto y margen del ochenta y cinco por ciento. Veamos tu liquidez, \PN.»

- **`:low_confidence` (Confianza < 40 %):**  
  > **Viktor Strand:** «Mmm. Mi terminal acaba de perder la correlación de tus cambios. Interesante... esto va a mover las apuestas de la isla este.»

- **`:desync_start` (Primer DESFASE):**  
  > **[FX: glitch verde-violeta sobre los paneles de cotización de la sala. Los tickers bursátiles se vuelven rojos de golpe.]**  
  > **\c[5][MERCADO GRIS]\c[0]** *Desincronización de telemetría: las coberturas algorítmicas de Viktor han colapsado.*  
  > **Viktor Strand *(riendo entre dientes mientras mira caer las gráficas a su espalda)*:** «¡Precioso! Acabas de reventar tres fondos de cobertura en Neo-Mesagosa en dos segundos. Qué espectáculo tan caro eres.»

- **`:last_pokemon` (Al sacar a su as `Gengar` con `:ANTITELEMETRIA`):**  
  > **Viktor Strand:** «Mi último activo... y el único que SYNAPSE jamás ha podido auditar. `Gengar` lleva **Antitelemetría** natural. ¿De verdad pensabas que iba a jugarme mi cartera dejando que el modelo de Elena me leyera a mí también?»

- **Derrota de Viktor (`LoseText`):**  
  > **Viktor Strand:** «Cierre de sesión en pérdidas nominales... y beneficios netos en la sombra. Impecable, \PN.»

---

### 2.7D — La Bomba: La Llave del Registro Sombra

*[Viktor devuelve a su `Gengar` sin el menor rastro de enfado. Al contrario: mira un mensaje verde que acaba de parpadear en su reloj y sonríe con satisfacción tranquila.]*

> **Viktor Strand:**  
> «Por si tenías curiosidad: hace veinte minutos abrí una posición en corto contra mi propia victoria con apalancamiento diez a uno. Acabas de hacerme ganar cuatrocientos ochenta mil créditos. Te debo una cena.»

*[Lanza con limpieza una insignia metálica negra y violeta que Ari atrapa al vuelo: la **Insignia Mercado**, junto con la MT **Bomba Lodo** *(o **Bola Sombra**)* .]*

**[SFX: fanfarria seca y elegante. `SW_INSIGNIA_MERCADO = ON` · `$player.badges[5] = true`.]**

*[Antes de que Ari pueda girarse hacia la puerta, Viktor abre una caja fuerte térmica empotrada bajo la mesa y deposita un cilindro metálico frío del tamaño de un mechero con sello biométrico roto.]*

> **Viktor Strand:**  
> «Y ahora, lo que prometí. La llave física maestra del **Registro Sombra** completo.»

> **Ari *(mirando el cilindro con desconfianza)*:**  
> «¿Me lo das así, sin más? ¿Dónde está la trampa?»

> **Viktor Strand:**  
> «Ninguna trampa. Te digo exactamente lo que contiene: nueve años de contratos de liquidación de Pokémon Descarte, cada firma del Consejo de SYNAPSE, las clínicas privadas que compran biomaterial, y la contabilidad real de todos los combates amañados del Circuito Oficial desde 2080 —incluidas las transferencias que financian el implante v4.»

> **Viktor Strand *(toma un sorbo de ginebra)*:**  
> «¿Por qué te lo doy? Porque Elena Moreau está a punto de desplegar ORÁCULO v4 a escala global desde Cráter Cero. Y un monopolio perfecto donde nadie puede equivocarse **destruye la volatilidad**. Sin volatilidad, un corredor de datos se muere de hambre. Yo necesito que SYNAPSE sangre... no que reine para siempre.»

> **Viktor Strand *(mira su reloj)*:**  
> «Tienes dieciocho minutos antes de que el salto de autorización del sello térmico haga saltar una alarma roja en Torre Zafiro. Coge a tu amiga hacker, sal de aquí antes de que los drones cierren el edificio, y decide si quieres incendiar el mundo... o negociar con las cenizas.»

*[Ari guarda el cilindro metálico. Al combinarse en el bolso con la tarjeta blindada de «Susurro» (`SW_CLAVE_PARCIAL_SOMBRA`), el dispositivo emite un clic suave de acoplamiento: **Registro Sombra Descifrado**. `SW_REGISTRO_SOMBRA_LLAVE = ON`.]*

---

## ESCENA 2.8 — AZOTEA DE LA CLÍNICA COSTERA: DECISIÓN `D8` Y LA RADICALIZACIÓN DE ZETA

**Mapa:** `Map118` — Clínica Costera (Azotea Técnica / Helipuerto de Servicio sobre la Clínica, accedida tras salir corriendo de `Map117` mientras las sirenas silenciosas de barrido barren los canales de Leudal Neón).  
**Bioma / Atmósfera:** `:canal_neon` nocturno abierto al Mediterráneo. Viento salino fuerte, neones de Leudal abajo, y justo bajo las suelas de Ari y Zeta el resplandor blanco-turquesa de los ventanales de la **Clínica Costera**, donde una enfermera atiende pacientes nocturnos.  
**BGM:** `NV_Decision_RegistroSombra.opus` (viento marino, piano grave minimalista, pulso de tensión creciente).

---

### 2.8A — La Azotea y el Enlace a Tres Bandas

**[EVENTO — Autorun al subir a la azotea de `Map118` con Zeta.]**

*[**Zeta** apoya su portátil sobre una unidad de aire acondicionado y enchufa el cilindro del Registro Sombra junto con la tarjeta de «Susurro». Miles de filas de texto —nombres de Pokémon, números de lote como `CND-89-DES`, cifras millonarias, facturas médicas, contratos de Líderes y actas del Consejo de SYNAPSE— corren a toda velocidad por la pantalla reflejándose en sus gafas magenta.]*

*[Su respiración se acelera. Los dedos le tiemblan sobre el teclado.]*

> **Zeta *(voz ahogada por la rabia y la adrenalina)*:**  
> «Está todo aquí, \PN... Todo. Cuarenta y dos mil Pokémon liquidados en nueve años. Los sobornos a dos ministros. La contabilidad negra de *Activos y Bienestar*. La cláusula de Kael. Lo que le hicieron a Yui. ¡Está TODO aquí!»

> **Zeta *(prepara un paquete de difusión masiva en Frecuencia 7.3)*:**  
> «Tengo la antena de la clínica puenteada a los repetidores del viaducto. Un solo `Enter` y lo volcamos en todas las pantallas de Paldea, en todas las lentillas Lite, en la bolsa de Neo-Mesagosa... junto con un paquete de saturación de Ruido Blanco que les tumba los servidores de cotización antes de que salga el sol. ¡Se acabó SYNAPSE! ¡Dime que le doy!»

**[SFX: pitido agudo de entrada prioritaria en el comunicador de Ari. Dos líneas simultáneas: la señal oficial cifrada del Inspector Ismael Orduña y una llamada anónima de voz.]**

> **Ari *(abriendo el enlace de Orduña en altavoz)*:**  
> «Quieta, Zeta. Espera un segundo.»

> **\c[6]Inspector Ismael Orduña (audio cifrado, voz tensa y jadeante):\c[0]**  
> «¿\PN? Me ha saltado el código de extracción del Mercado Gris en la terminal de auditoría. Dime que tienes el Registro Sombra. Y dime por lo que más quieras que Zelia Torres no está a punto de volcarlo con un ataque de saturación.»

> **Zeta *(inclinándose sobre el comunicador, furiosa)*:**  
> «¡No me llames por mi nombre completo, burócrata! ¿Qué pasa, te da miedo quedarte sin escritorio? ¡Llevas diez años archivando informes mientras trituraban Pokémon en camiones!»

> **\c[6]Inspector Orduña (sin levantar la voz, pero con firmeza temblorosa):\c[0]**  
> «Escúchame, Zelia, por favor. No estoy protegiendo a SYNAPSE. Si lanzas un volcado con saturación de red esta noche, las acciones de SYNAPSE se desploman un ochenta por ciento al abrir los mercados y **sus servidores de *Activos y Bienestar* entran en bloqueo automático por impago y emergencia de seguridad**.»

> **\c[6]Inspector Orduña:\c[0]**  
> «¿Sabes dónde estás subida ahora mismo? ¡Encima de la Clínica Costera! Tres hospitales de Neo-Mesagosa, doscientas salas de recuperación Pokémon y **todos los convenios de soporte vital crónico del Subsuelo —incluido el tratamiento pulmonar de Mina Vance—** cuelgan de esa misma nube de pagos y suministros. Si revientas la bolsa esta noche sin intervención judicial previa, mañana por la mañana no hay oxígeno ni nóminas para cincuenta mil familias.»

*[Silencio brutal. Solo se oye el viento del mar golpeando la antena. Zeta se queda rígida un segundo... y luego su cara se endurece con una frialdad que Ari nunca le había visto.]*

> **Zeta *(voz quebrada, peligrosa, sin dar un paso atrás)*:**  
> «¡Siempre igual! ¡Siempre nos ponen a los rehenes delante del escudo para que bajemos los brazos! ¿Sabes cuánta gente y cuántos Pokémon mueren cada mes mientras tú preparas tus putos expedientes? ¡Mina Vance ya está de rehén! ¡Mateo ya está de rehén! ¡Todo Remache lleva treinta años ahogándose despacito para que no se rompa nada en las torres!»

> **Zeta *(mira a Ari con ojos ardientes)*:**  
> «Si esperamos a que la Comisión firme papeles, Elena Moreau enciende el despliegue global de v4 el mes que viene y nadie volverá a poder pensar por sí mismo. ¿Eso quieres? ¡A veces hay que romper el escaparate para poder respirar!»

> **\c[6]Inspector Orduña:\c[0]**  
> «No te pido fe ciega, \PN. Te pido cadena de custodia. Con el Registro Sombra completo *(si `SW_NADIA_DATOS = ON`: más los datos que te dio Nadia)* puedo obligar al Tribunal Superior a intervenir SYNAPSE en setenta y dos horas manteniendo los hospitales en marcha. Sí, es lento. Sí, intentarán enterrarlo y probablemente me arruinen la vida. Pero nadie se muere mañana por nuestra prisa.»

**[SFX: chasquido en la segunda línea. Una voz serena, burlona, con ruido de motor de coche cruzando el viaducto.]**

> **\c[5]Viktor Strand (por línea de voz):\c[0]**  
> «Qué debate tan conmovedor. La pirómana contra el notario. Os falta la tercera opción, que es la única que usan los adultos cuando tienen una bomba en la mano: **no se detona y no se regala gratis**.»

> **\c[5]Viktor Strand:\c[0]**  
> «Guárdate la llave, \PN. No se la des a la niña para que queme la clínica que tiene debajo, ni al inspector para que un juez comprado la encierre en una caja fuerte durante seis años. Llévala hasta la mesa de Elena Moreau. Cuando alguien sabe que tienes la cuerda que la cuelga, escucha mucho mejor antes de pulsar ningún botón.»

**[SFX: Viktor cuelga con un clic seco.]**

*[En la pantalla del portátil de Zeta, el cursor parpadea sobre `[EJECUTAR VOLCADO MASIVO — FRECUENCIA 7.3]`. Abajo, a través del tragaluz de la clínica, una enfermera ajusta la mascarilla de un Pokémon herido. A lo lejos, las sirenas silenciosas de los drones de SYNAPSE ya se acercan por el canal central.]*

> **Zeta *(la mano sobre el teclado, mirando a Ari)*:**  
> «Decide, \PN. ¿Estás con los que quieren derribar esto... o con los que quieren administrarlo?»

---

### 2.8B — **DECISIÓN MAYOR `D8`: EL DESTINO DEL REGISTRO SOMBRA**

> **Ari — `[ELECCIÓN D8]`:**
> - **`[A]` «Dale, Zeta. Volcamos el Registro Sombra ahora mismo. Que toda Paldea vea lo que están haciendo antes de que puedan taparlo.»** *(Filtrar todo con Ruido Blanco)*
> - **`[B]` «Quita la mano del teclado, Zeta. Se lo envío sellado al Inspector Orduña. No voy a pagar nuestra victoria con los hospitales de abajo.»** *(Entregar a la Comisión de Orduña)*
> - **`[C]` «Ni arde esta noche ni duerme en un juzgado. Me quedo yo la llave y la llevo en persona frente a Elena Moreau.»** *(Custodiar / Negociar)*

---

#### RAMA `[A]` — VOLCADO TOTAL CON RUIDO BLANCO
`SW_D8_FILTRAR = ON` · `SW_ZETA_RADICALIZADA = ON` · `VAR_D8_SOMBRA = 1`  
`REP_RUIDO += 25` · `REP_SUBSUELO += 10` · `REP_SYNAPSE -= 25` · `REP_COMISION -= 15` · `VAR_PERFIL_RIESGO += 15`

*[Ari asiente despacio. Zeta no duda ni medio segundo: golpea la tecla `Enter` con fuerza.]*

**[SFX: barrido electromagnético colosal `SE_Broadcast_Hijack`. Durante tres segundos, todas las luces de Leudal Neón parpadean al unísono.]**

*[Desde la azotea, Ari y Zeta ven el espectáculo más sobrecogedor de sus vidas. Cada pantalla gigante de los canales —donde hace una hora sonreía Yui Amano— se tiñe de blanco y negro con estática de Ruido Blanco y empieza a escupir listas interminables de lotes de Descartes, fotografías de jaulas, firmas del Consejo de SYNAPSE y contratos de apuestas amañadas. En el cielo, los hologramas bursátiles se tiñen de rojo sangre: `-18 %... -34 %... -51 %... COTIZACIÓN SUSPENDIDA`.]*

*[Por el comunicador se oye el suspiro roto del Inspector Orduña.]*

> **\c[6]Inspector Orduña:\c[0]**  
> «Dios mío... ¿Qué habéis hecho? Ya me están entrando alertas de bloqueo de pagos en la red de clínicas... Voy a intentar pedir fondo de emergencia estatal, pero... \PN, esto ya no lo controla nadie.»

*[Línea cortada. Justo debajo de la azotea, en la Clínica Costera, **las luces blancas parpadean y salta la luz ámbar de generadores de emergencia** con un pitido de alarma interior.]*

*[Ari mira el tragaluz con un nudo helado en el estómago. A su lado, Zeta observa las torres de Leudal arder en datos filtrados. No está asustada: **está sonriendo**, una sonrisa demasiado tensa, demasiado fría para alguien de dieciséis años.]*

> **Zeta *(sin apartar la vista del horizonte en llamas digitales)*:**  
> «¿Lo oyes? Por primera vez en treinta años tienen miedo ellos. Si caen dos piezas hoy para salvar el futuro de todos, que caigan. «Susurro» dirá que me he pasado... me da igual. Alguien tenía que empezar el incendio de verdad.»

> **Ari *(mirándola, sintiendo que algo en Zeta acaba de cambiar para siempre)*:**  
> «Zeta... abajo hay gente conectada a esos generadores.»

> **Zeta *(cierra el portátil y se ajusta la mochila con un gesto seco)*:**  
> «Sobrevivirán. Siempre sobrevivimos. Te veo cuando toque entrar en Cráter Cero, \PN. A partir de hoy ya no hay vuelta atrás.»

---

#### RAMA `[B]` — ENTREGA LEGAL A LA COMISIÓN DE ORDUÑA
`SW_D8_COMISION = ON` · `SW_ZETA_RADICALIZADA = ON` · `VAR_D8_SOMBRA = 2`  
`REP_COMISION += 25` · `REP_SUBSUELO += 5` · `REP_SYNAPSE -= 15` · `REP_RUIDO -= 20`

*[Ari sujeta con firmeza la muñeca de Zeta antes de que toque el teclado y desconecta el cilindro del portátil. Con el otro brazo, conecta el dispositivo a su propio comunicador en canal judicial cifrado.]*

> **Zeta *(tirando del brazo, incrédula)*:**  
> «¿Qué haces? ¡Suéltame! ¡Estaba a un segundo de subirlo!»

> **Ari *(pulsando enviar hacia el buzón de la Comisión)*:**  
> «No voy a desconectar el respirador de Mina ni esta clínica para sentir que hemos ganado durante diez minutos. Orduña, lo tienes entrando ahora mismo. Cadena de custodia íntegra. Haz que valga la pena.»

**[SFX: confirmación de transferencia cifrada `SE_Upload_Complete`.]**

> **\c[6]Inspector Orduña *(voz emocionada, firme)*:**  
> «Recibido y sellado con firma triple en el registro del Tribunal. \PN... gracias. Me acabo de jugar el puesto y probablemente algo más, pero mañana a primera hora abrimos diligencias contra el Consejo de SYNAPSE. Los hospitales seguirán abiertos. Y esta vez no podrán comprar al juez.»

*[Se corta la comunicación. En la azotea, Zeta mira a Ari como si tuviera delante a un desconocido.]*

> **Zeta *(retrocediendo dos pasos, la voz temblándole de rabia y decepción)*:**  
> «Papel sellado. Diligencias. Setenta y dos horas.»  
> **Zeta:**  
> «¿Sabes cuántas veces he oído eso desde que tenía diez años? En setenta y dos horas SYNAPSE ya habrá borrado los servidores de los muelles, habrá puesto a dos directivos de chivo expiatorio y seguirá vendiendo Descartes con otro nombre. ¡Te has vuelto uno de ellos, \PN! ¡Solo que sin implante!»

> **Ari:**  
> «Zeta, escúchame—»

> **Zeta *(se cuelga la mochila y se pone la máscara de estática blanca y magenta que casi nunca usaba delante de Ari)*:**  
> «No. Ya te he escuchado bastante. Si tú y «Susurro» preferís jugar a los buenos modales con la Comisión, perfecto. En Ruido Blanco todavía queda gente que no tiene miedo de mancharse las manos. No me vuelvas a buscar por el canal abierto.»

*[Zeta salta la barandilla hacia la escalera de incendios y desaparece entre las sombras de los canales. Ari se queda solo/a en la azotea mirando la luz tranquila y estable de la Clínica Costera bajo sus pies.]*

---

#### RAMA `[C]` — CUSTODIAR Y NEGOCIAR LA LLAVE
`SW_D8_CUSTODIAR = ON` · `SW_ZETA_RADICALIZADA = ON` · `VAR_D8_SOMBRA = 3`  
`REP_SYNAPSE += 5` · `REP_SUBSUELO += 5` · `REP_COMISION -= 5` · `REP_RUIDO -= 10`

*[Ari retira el cilindro del portátil de Zeta y se lo guarda en el bolsillo interior de la chaqueta, cerrando la cremallera con un sonido seco.]*

> **Ari:**  
> «No se filtra hoy. Y no lo encierro en un cajón judicial tampoco.»

> **Zeta *(atónita)*:**  
> «¿Que te lo quedas? ¿Te has vuelto loco/a? ¡Viktor te acaba de comer la cabeza en tres frases!»

> **\c[6]Inspector Orduña *(por el comunicador, helado)*:**  
> «\PN, piénsalo bien. Si guardas pruebas de delito sin cadena de custodia, SYNAPSE te perseguirá en silencio para quitártelas y yo no podré protegerte legalmente. Esto no es un combate de gimnasio.»

> **Ari *(mirando las luces lejanas de Neo-Mesagosa más allá de la bahía)*:**  
> «Precisamente porque no es un combate de gimnasio. Si lo quemo ahora, pagan los hospitales. Si lo meto en un juzgado, lo ralentizan seis meses. Mientras yo tenga esta llave en el pecho, Elena Moreau no puede tocar a Mina, ni a Tía Rosario, ni cerrarme el paso al Estadio Cero. Voy a negociar con ella cara a cara.»

> **\c[6]Inspector Orduña *(pausa larga, abatido)*:**  
> «Rezo para que sepas con quién te sientas a la mesa. Si cambias de idea... ya sabes mi frecuencia.» *(Cuelga.)*

> **Zeta *(cerrando su portátil de un golpe, fría y amarga)*:**  
> «Genial. Ahora juegas a ser otro corredor de datos más. Mira que pensé que eras distinto/a a Kael y a todos los de arriba... pero al final todos queréis tener la sartén por el mango.»  
> **Zeta *(alejándose hacia las escaleras)*:**  
> «Guárdate tu llave, \PN. Ruido Blanco ya buscará su propia manera de abrir la puerta.»

*[Cuando la puerta de la azotea se cierra tras Zeta, llega un único mensaje de texto a la pantalla de Ari —remitente oculto, estilo inconfundible de Viktor Strand:* `«Buena jugada. Por fin piensas como alguien que quiere sobrevivir al tercer trimestre.»`*]*

---

### 2.8C — Cierre del Bloque B: Radio Nocturna de Sora

**[EVENTO — Automático 3 segundos después de cerrarse `D8`, mirando el Mediterráneo oscuro desde la barandilla de la azotea de `Map118`.]**

**[SFX: chasquido familiar de onda corta de Sora Kuroda.]**

> **\c[6]Sora (por radio):\c[0]**  
> «¿Sigues de una pieza en Leudal?»

> **Ari *(apoyando los codos en el muro húmedo de la azotea)*:**  
> «Sigo. Y tengo un recado para ti de alguien que se hace llamar «Susurro». Dijo: *“El café de la planta catorce sigue sabiendo a estaño, y el expediente de Ciudad Brasa tiene tres segundos borrados antes del impacto.”*»

*[Silencio absoluto al otro lado de la radio durante cuatro segundos enteros. Solo se oye el zumbido de la estática y, muy lejos, la respiración contenida de Sora.]*

> **\c[6]Sora (por radio, voz más baja y áspera que nunca):\c[0]**  
> «...Maldita sea. Así que era él.»

> **Ari:**  
> «¿Quién es, Sora?»

> **\c[6]Sora (por radio):\c[0]**  
> «Alguien que debería haberse quedado callado en 2057... o haber hablado hace treinta años. No me preguntes por radio, \PN. Cuando nos veamos en el camino hacia el **Enclave Raíz**, te contaré la verdad entera sobre Ciudad Brasa y sobre Elena.»

*(Breve reacción de Sora según `D8`:)*
- **Si `SW_D8_FILTRAR = ON`:**  
  > **\c[6]Sora (por radio):\c[0]** «Y sobre lo que acabas de soltar en Leudal... las pantallas de Remache están ardiendo. La gente grita en la calle y las farmacias están en pánico. Has elegido el golpe seco. Ahora toca aguantar las consecuencias.»
- **Si `SW_D8_COMISION = ON`:**  
  > **\c[6]Sora (por radio):\c[0]** «Me han dicho que le diste el archivo a Orduña y que Zeta se marchó echando humo. No te voy a decir si has acertado o no. Solo que vigiles la espalda: cuando la gente joven pierde la paciencia, hace cosas muy feas.»
- **Si `SW_D8_CUSTODIAR = ON`:**  
  > **\c[6]Sora (por radio):\c[0]** «Así que te has quedado la llave para plantársela a Elena en la cara. Tienes agallas... o te estás volviendo tan fría/o como ella. No pierdas de vista para qué empezaste esto.»

> **\c[6]Sora (por radio):\c[0]**  
> «Descansa esta noche en Leudal. Con seis insignias ya solo quedan los que viven demasiado alto o demasiado lejos para escuchar el ruido. Te veo arriba. Corto.»

**[FX: fundido suave sobre los reflejos magenta de los canales de Leudal Neón. Guardado automático.]**

---

# APÉNDICE TÉCNICO DE IMPLEMENTACIÓN (BLOQUES A Y B)

## 1. Entrenadores y Combates Clave (`PBS/trainers_protocolo_cero.txt`)

| Escena | Mapa | Llamada Maker Studio / PBS | Equipo Canónico | Confianza ORÁCULO | Mecánica Especial en DESFASE |
| :--- | :---: | :--- | :--- | :---: | :--- |
| **2.1C** — Hacker Nox | `Map110` | `TrainerBattle.start(:HACKER_SUBSUELO, "Nox")` | `Morpeko` (25), `Rotom` (26, `:INHIBIDORSENAL`) | No | Impulso de Sorpresa |
| **2.1C** — Auditor Soren | `Map110` | `TrainerBattle.start(:AUDITOR_CIRCUITO, "Soren")` | `Pawniard` (27), `Porygon2` (28, `:ANTITELEMETRIA`) | 72 % | Desfase estándar |
| **2.3B** — **Kael Vance #3** | `Map111` | `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 2)` | `Porygon2` (31), `Kilowattrel` (32), `Magnezone` (32, `:CHIPRUIDO`), **`Lucario`** (33) | 86 % | Evento narrativo de duda de `Lucario` en `:last_pokemon` |
| **2.4A** — Operaria Tessa | `Map112` | `TrainerBattle.start(:OPERADOR_ORACULO, "Tessa")` | `Camerupt` (31), `Krokorok` (32) | 74 % | Desfase estándar |
| **2.4C** — **Líder 2: Mateo Cinder** | `Map112` | `TrainerBattle.start(:LIDER_ORACULO, "Mateo")` | `Torkoal` «Chimenea» (33), `Krookodile` (34), `Excadrill` (34), `Arcanine` (35) *(escalable Nv. 25–28 en Historia)* | 75 % | **`:mateo_sprinklers`** (`008_BossCinematics.rb`): apaga `:Sun` y, si `SW_D4_HUELGA`, dispara parada de hornos en directo |
| **2.5A** — Analista Vega | `Map114` | `TrainerBattle.start(:ANALISTA_SYNAPSE, "Vega")` | `Metang` (37), `Heliolisk` (38) | 78 % | Desfase estándar |
| **2.6C** — **Líder 5: Yui Amano** | `Map116` | `TrainerBattle.start(:LIDER_ORACULO, "Yui")` | `Mr. Mime` (40), `Espeon` (41), `Clefable` (41), `Sylveon` (42), **`Gardevoir`** (43) | 82 % | **`:yui_holo_crash`** (propuesto para `008_BossCinematics.rb`): limpia Campo Psíquico/Pantallas AR y dispara línea *«Estoy aquí. ¿Alguien me ve de verdad?»* |
| **2.7C** — **Líder 6: Viktor Strand** | `Map117` | `TrainerBattle.start(:LIDER_ORACULO, "Viktor")` | `Toxicroak` (45), `Weezing` (46), `Drapion` (46), `Skuntank` (47), **`Gengar`** (48, `:ANTITELEMETRIA`) | 85 % | **`:viktor_market_crash`** (propuesto para `008_BossCinematics.rb`): descalabra cobertura predictiva; `Gengar` mantiene `:ANTITELEMETRIA` |

## 2. Checklist de Continuidad y QA Narrativo
- [ ] `SW_FACTURA_MINA_LEIDA` (`Map113`) puede descubrirse antes de cruzar la Pasarela de la Fundición (`Map111`); si el jugador no ha entrado aún en la Clínica, un operario le dirige allí o Kael ofrece una variante sin la hoja impresa (respetando que el flujo principal lleva por `Map113` primero).
- [ ] Los tres estados de `D4` (`VAR 222 = 1/2/3`, `SW 282/283/284`) alteran los eventos visibles de la Plaza de los Sindicatos en `Map111` al salir de `Map112`.
- [ ] El contacto de «Susurro» en `Map114` planta las pistas del café de la planta 14, la ecuación v1 y Ciudad Brasa **sin nombrar aún al Dr. Aurelio Quint**.
- [ ] En `Map116`, el DESFASE de Yui Amano activa la línea exacta *«Estoy aquí. ¿Alguien me ve de verdad?»* y el cambio de iluminación del plató.
- [ ] Los tres estados de `D8` (`VAR 226 = 1/2/3`, `SW 293/294/295`) fijan `SW_ZETA_RADICALIZADA = ON` (por exceso revolucionario en `[A]` o por ruptura hostil en `[B]`/`[C]`) y condicionan los eventos de Leudal Neón, la Clínica Costera (`Map118`) y el Acto III.
- [ ] Todos los interruptores de batalla (`SW_BATALLA_ORACULO`) se reinician tanto en victoria como en derrota.

---

*Fin de `02_ACTO2_CINDER_Y_LEUDAL.md`*
