# ACTO I — Misiones Secundarias («Escuela Eric Lostie»)

> **Proyecto:** *Pokémon: Protocolo Cero* (La Base de Sky / Pokémon Essentials v21.1)
> **Documentos hermanos:** [ACT1_SCRIPT.md](ACT1_SCRIPT.md) · [MAP_BLUEPRINTS_ACT1.md](../world/MAP_BLUEPRINTS_ACT1.md) · [ERIC_LOSTIE_DESIGN_AUDIT.md](../benchmarks/ERIC_LOSTIE_DESIGN_AUDIT.md)
> **Plugin requerido:** `007_LostieQOL.rb` (`ProtocoloCero::QuestLog`) · `009_LinkCableAndDescarte.rb` (`ProtocoloCero::Descarte`, `:CABLEENLACE`)

**Reglas de diseño y formato (móvil/tablet + Maker Studio):**
- **≤ 3 líneas por cuadro de diálogo** para lectura cómoda en Android/NaviaXP y PC.
- **Tono cyberpunk adulto con mordacidad seca:** crítica social creíble, sin parodia ni chistes que rompan Neo-Vértex 2089.
- **Dilema humano en zona gris:** ninguna ruta es «héroe perfecto vs. villano de cartón»; cada elección tiene un coste real y cambia cómo te mira la ciudad.
- **Recompensas útiles de verdad:** Formas Neo-Vértex / Descartes, **`:CABLEENLACE`** (*Cable Enlace Analógico* para evolucionar `Gurdurr → Conkeldurr`, `Haunter`, etc.), objetos tácticos (`:INHIBIDORSENAL`, `:CHIPRUIDO`, `:BATERIAESTATICA`), mejora temprana del **Visor Analógico** y MTs competitivas.

---

## 0. Tabla Maestra de Interruptores y Quest IDs (Reservado `240–259`)

> **Sin colisiones:** la trama principal del Acto I ocupa `SW 201–239` (incluyendo `SW 234 = SW_FORZAR_DESCARTE`). Las secundarias usan exclusivamente **`SW 240–259`** (4 interruptores por misión).

| Misión | `Quest ID` (`QuestLog`) | Categoría | Mapa Inicio → Destino | Switches (`240–259`) | Recompensa Clave |
| :---: | :--- | :---: | :--- | :--- | :--- |
| **SQ-1** | `:q_lote_404` | `:side` | `[080]` Remache → `[081]` Taller | `240` Inicio · `241` Hallado · `242` Fin · `243` Rescatado | **Trubbish NV (`form = 2`, Descarte)** o `1.500 Cr.` + `:INHIBIDORSENAL` |
| **SQ-2** | `:q_frecuencia_73` | `:contract` | `[082]` Silicio → `[086]`/`[082]` Repetidores | `244` Inicio · `245` Repetidores · `246` Fin · `247` Señal Cosme | **Módulo Escaneo Descarte (Visor)** + **Murkrow NV (`form = 1`)** + MT `:TAUNT` o tutor `:JUGADACIEGA` |
| **SQ-3** | `:q_via_muerta` | `:side` | `[080]`/`[086]` Línea 0 | `248` Inicio · `249` Caja Negra · `250` Fin · `251` Orduña | **`:CABLEENLACE`** (*Cable Enlace Analógico*) + `2 × :BATERIAESTATICA` + encuentro **Noibat NV (`form = 1`)** |
| **SQ-4** | `:q_cuota_cero` | `:contract` | `[083]` Arena «El Relé» | `252` Inicio · `253` Aceptado · `254` Fin · `255` Victoria DESFASE | **`:CHIPRUIDO`** + `:BLACKSLUDGE` + **Tutor Táctico** en El Relé (o `2.000 Cr.`) |
| **SQ-5** | `:q_turno_noche` | `:side` | `[084]` Plaza SYNAPSE → `[087]`/`[084]` Canales | `256` Inicio · `257` Válvula · `258` Fin · `259` Tomás a salvo | **MT `:VOLTSWITCH`** o **MT `:PROTECT`** + encuentro **Bronzor NV (`form = 1`)** + atajo a Remache |

---

## SQ-1 · «Lote 404: El Perro sin Número»

- **Quest ID:** `:q_lote_404` (`category: :side`)
- **Disponible:** Tras el primer choque con Kael en el Callejón (`SW 210 = ON`).
- **Mapa:** `[080]` Distrito Bajo — Sector 09 (junto al puesto de Tía Rosario) y `[081]` Taller de Sora.
- **NPC:** **«El Chispas»** (ex-conductor de furgoneta de *Activos y Bienestar*; lo despidieron por frenar para no atropellar a un Descarte y dañar el parachoques corporativo).
- **Lore que introduce:** la **Economía de Descartes** — cómo SYNAPSE etiqueta con precintos RFID a los Pokémon «no rentables» y subcontrata su retirada «sin preguntas».

### Evento A — Inicio (`[080]` Distrito Bajo, NPC «El Chispas» cerca de `(30, 22)`)
**Condición:** `SW 210 == ON`, `SW 240 == OFF`.

> **El Chispas:** "Me echaron por un golpe de 400 créditos en el parachoques. El informe decía: *priorización irracional de activo no censado*."
> **El Chispas:** "Se me escapó un bicho del Lote 404. Es un Trubbish raro, cubierto de placas base. Lleva un precinto de rastreo pita que te pita."
> **El Chispas:** "Se esconde detrás de las cajas de Rosario. Si un auditor lo pilla antes que tú, va al incinerador de residuos."

**Script de inicio (Maker Studio):**
```ruby
$game_switches[240] = true # SW_SQ1_INICIADA
ProtocoloCero::QuestLog.start(
  :q_lote_404,
  "Lote 404: El Perro sin Número",
  "Un Trubbish de Neo-Vértex con precinto RFID de SYNAPSE se esconde tras el puesto de Rosario.",
  "Localiza al Trubbish tras las cajas del puesto en Barrio Remache.",
  category: :side
)
```

### Evento B — Hallazgo y Dilema (`[080]` Distrito Bajo, cajas tras el puesto `(36, 20)`)
**Condición:** `SW 240 == ON`, `SW 241 == OFF`.

> *[SFX: pitido agudo de RFID. Entre bolsas de cable pelado asoma un Trubbish acorazado con placas base fracturadas y LEDs verdes muertos.]*
> *[Detrás de ti se detiene un **Auditor Menor de SYNAPSE** con tableta en mano.]*
> **Auditor:** "Código Lote-404. Propiedad de Activos y Bienestar. Entrégalo y cobras 1.500 créditos de gratificación, sin registro."
> **Auditor:** "O hazte el héroe y explica luego por qué una chatarra ilegal te está chivando la ubicación a media ciudad."

**Script de avance:**
```ruby
$game_switches[241] = true # SW_SQ1_ENCONTRADO
ProtocoloCero::QuestLog.advance(
  :q_lote_404,
  "Decide: entregar el Trubbish NV al auditor o llevarlo al Taller de Sora para quitarle el precinto."
)
```

**ELECCIÓN (Zona Gris):**
- **Ruta A — «Llevarlo al Taller de Sora para quitarle el precinto»**
  > **Auditor:** "Tú sabrás. Si ese precinto sigue pitando en diez minutos, mando un dron."
  > *(Llevas el bulto a `[081]` Taller de Sora; Sora corta el precinto con unos alicates de cobre.)*
  > **Sora:** "Jaula de Faraday natural. Come visores rotos. Si lo adoptas, ni un satélite de SYNAPSE te lee el pulso."
  ```ruby
  pkmn = Pokemon.new(:TRUBBISH, 8)
  pkmn.form = 2 # Trubbish de Neo-Vértex (Veneno/Acero, índice 2 para no pisar Garbodor_1 Gigantamax)
  ProtocoloCero::Descarte.apply!(pkmn)
  pkmn.iv[:HP] = 31; pkmn.iv[:DEFENSE] = 31; pkmn.iv[:SPECIAL_DEFENSE] = 31
  pkmn.calc_stats
  pbAddPokemon(pkmn)
  $game_variables[209] += 6 # REP_SUBSUELO +6
  $game_switches[243] = true # SW_SQ1_RESCATADO
  $game_switches[242] = true # SW_SQ1_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_lote_404, objective: "Trubbish NV rescatado y sin precinto RFID.")
  ```
- **Ruta B — «Entregarlo al auditor (1.500 Cr. + Inhibidor)»**
  > **Auditor:** "Un analógico razonable. Te dejo un Inhibidor confiscado: a mí me sobra y a ti te hará falta si subes a Plaza."
  > **El Chispas (al volver):** "…No te juzgo, chaval. Aquí abajo la conciencia cuesta más cara que el alquiler."
  ```ruby
  $player.money += 1500
  pbReceiveItem(:INHIBIDORSENAL, 1)
  $game_variables[210] += 5 # REP_SYNAPSE +5
  $game_variables[213] += 5 # VAR_PERFIL_RIESGO +5
  $game_switches[243] = false
  $game_switches[242] = true # SW_SQ1_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_lote_404, objective: "Lote 404 devuelto al auditor a cambio de créditos y hardware.")
  ```

---

## SQ-2 · «Frecuencia 7.3»

- **Quest ID:** `:q_frecuencia_73` (`category: :contract`)
- **Disponible:** Al abrir `[082]` Callejón del Silicio / Línea 0 (`SW 212 = ON` o `SW 238 = ON`).
- **Mapa:** `[082]` Callejón del Silicio → Conductos / Línea 0 (`[086]`).
- **NPCs:** **Don Cosme** (71 años, antiguo técnico de sonido del Estadio Municipal; medio sordo, pero reconoce cualquier combate de 2065 por el rugido de la grada) y **Zeta** (Colectivo Ruido Blanco).
- **Lore que introduce:** mejora temprana del **Visor Analógico** (Módulo de Escaneo Descarte) y primer indicio sutil de **«Susurro»** (frecuencia fantasma en 7.3 MHz).

### Evento A — Inicio (`[082]` Callejón del Silicio, Don Cosme junto al puesto `(12, 07)`)
**Condición:** `SW 244 == OFF`.

> **Don Cosme:** "Siete punto tres megahercios. Ahí emitía yo el sonido de grada del Municipal. Hoy solo entra estática… y cuervos."
> **Don Cosme:** "Una bandada de Murkrow con el plumaje lleno de cobre se ha posado en los tres repetidores del conducto sur."
> **Don Cosme:** "Límpiame esos tres postes y te sueldo en el visor un filtro de banda vieja. Te avisará cuando un salvaje sea Descarte."

**Script de inicio:**
```ruby
$game_switches[244] = true # SW_SQ2_INICIADA
ProtocoloCero::QuestLog.start(
  :q_frecuencia_73,
  "Frecuencia 7.3",
  "Don Cosme necesita despejar 3 repetidores bloqueados por Murkrow de Neo-Vértex en los conductos.",
  "Despeja los 3 repetidores en los conductos del Callejón del Silicio / Línea 0.",
  category: :contract
)
```

### Evento B — Los 3 Repetidores + Encuentro Murkrow NV (`[082]` zona sur `▓` / `[086]`)
Al inspeccionar el 3er repetidor, salta un **Murkrow de Neo-Vértex (`form = 1`, Nv. 10, Siniestro/Eléctrico, Descartado)** garantizado para captura:

```ruby
$game_switches[234] = true # SW_FORZAR_DESCARTE
pkmn = Pokemon.new(:MURKROW, 10)
pkmn.form = 1 # Murkrow de Neo-Vértex (Siniestro/Eléctrico)
ProtocoloCero::Descarte.apply!(pkmn)
WildBattle.start(pkmn)
$game_switches[234] = false
$game_switches[245] = true # SW_SQ2_REPETIDORES_OK
ProtocoloCero::QuestLog.advance(
  :q_frecuencia_73,
  "Repetidores libres. Decide si devolver la frecuencia 7.3 a Don Cosme o desviarla a Zeta."
)
```

### Evento C — Dilema al volver (`[082]` Don Cosme + interferencia de Zeta)
> **Zeta (por auricular):** "Eh, aguanta. Esa banda 7.3 perfora los drones de Seguridad Cívica. Desvíamela a Ruido Blanco y te enseño *Jugada Ciega* gratis."
> **Zeta:** "Además… hay un eco viejo metido en esa frecuencia. Algo que lleva ahí desde 2059."
> **Don Cosme:** "Zeta quiere guerra con mi radio. Yo solo quiero que los viejos del bloque oigan un estadio lleno antes de morirse."

**Recompensa común (ambas rutas):** Don Cosme instala el **Módulo de Escaneo Descarte** en tu `:VISORANALOGICO` (mensaje de mejora + lore: detecta firmas analógicas en los mapas `[080]`, `[082]`, `[086]`, `[087]`).

**ELECCIÓN (Zona Gris):**
- **Ruta A — «Mantener la señal para Don Cosme»**
  > **Don Cosme:** "Gracias, muchacho/a. Escucha… ¿oyes ese rugido? Eso no lo simula ningún algoritmo."
  ```ruby
  $game_variables[209] += 8 # REP_SUBSUELO +8
  pbReceiveItem(:TM12, 1)   # MT Mofa (:TAUNT) — verificar índice de TM o entregar objeto/tutor equivalente
  $game_switches[247] = true # SW_SQ2_SENAL_COSME
  $game_switches[246] = true # SW_SQ2_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_frecuencia_73, objective: "Frecuencia 7.3 restaurada para el archivo de Don Cosme.")
  ```
- **Ruta B — «Desviar la banda a Zeta (Ruido Blanco)»**
  > **Zeta:** "Brutal. Medio distrito acaba de quedarse ciego diez minutos. Trae a tu Pokémon, que te enseño un truco sucio."
  > **Don Cosme:** "…Qué silencio más feo ha quedado. Venga, toma el filtro. Un trato es un trato."
  ```ruby
  $game_variables[212] += 10 # REP_RUIDO +10
  pbMoveTutorChoose(:JUGADACIEGA)
  $game_switches[247] = false
  $game_switches[246] = true # SW_SQ2_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_frecuencia_73, objective: "Frecuencia 7.3 desviada al Colectivo Ruido Blanco.")
  ```

---

## SQ-3 · «Vía Muerta, Último Tren»

- **Quest ID:** `:q_via_muerta` (`category: :side`)
- **Disponible:** Tras abrir Línea 0 (`SW 212 = ON`), antes o durante la Copa Cortocircuito.
- **Mapa:** `[080]` Acceso Línea 0 / `[086]` Vagón sellado de Línea 0.
- **NPCs:** **Berta** (maquinista jubilada de la Línea 0; todavía plancha su gorra reglamentaria cada mañana aunque el metro cerró hace 11 años) e **Inspector Ismael Orduña** (Comisión de Regulación).
- **Recompensa crítica QOL (escuela *Pokémon Añil*):** **`:CABLEENLACE`** (*Cable Enlace Analógico*) — permite evolucionar en solitario a `Gurdurr → Conkeldurr`, `Haunter → Gengar`, `Machoke → Machamp`, `Kadabra → Alakazam`, etc.

### Evento A — Inicio (`[080]` junto a la boca del metro / `[086]`, NPC Berta)
**Condición:** `SW 212 == ON`, `SW 248 == OFF`.

> **Berta:** "Once años cerrado y aún huelo el ozono de las seis menos cuarto. SYNAPSE dijo que evacuamos a tiempo. Mentira."
> **Berta:** "En el vagón 03 quedó la caja negra del último turno. La necesito entera. Con eso me pagan la pensión que me borraron."
> **Berta:** "Ten cuidado al abrir la puerta: algo con alas grises anida allí dentro y hace vibrar hasta los empastes."

**Script de inicio:**
```ruby
$game_switches[248] = true # SW_SQ3_INICIADA
ProtocoloCero::QuestLog.start(
  :q_via_muerta,
  "Vía Muerta, Último Tren",
  "Berta te pide recuperar la caja negra del vagón sellado 03 en Línea 0.",
  "Abre el vagón sellado de Línea 0 y recupera la caja negra.",
  category: :side
)
```

### Evento B — Vagón Sellado 03 (`[086]` Línea 0)
Al forzar la compuerta, un **Noibat de Neo-Vértex (`form = 1`, Nv. 12, Normal/Dragón, ruido blanco)** defiende su nido:

```ruby
$game_switches[234] = true # SW_FORZAR_DESCARTE
pkmn = Pokemon.new(:NOIBAT, 12)
pkmn.form = 1 # Noibat de Neo-Vértex (Normal/Dragón)
ProtocoloCero::Descarte.apply!(pkmn)
WildBattle.start(pkmn)
$game_switches[234] = false
$game_switches[249] = true # SW_SQ3_CAJA_NEGRA
ProtocoloCero::QuestLog.advance(
  :q_via_muerta,
  "Caja negra recuperada: confirma que SYNAPSE cortó la energía antes de evacuar. Elige a quién entregarla."
)
```

> *[Registro de la caja negra: «Corte de tracción ordenado a las 05:41 por Optimización SYNAPSE. Pasajeros aún en andén.»]*
> *[Al salir del andén, el **Inspector Orduña** observa el cilindro metálico bajo tu brazo.]*
> **Orduña:** "Si eso es la caja negra de Línea 0, puedo abrir expediente público hoy mismo. Pero Berta no verá un crédito en cinco años de juicio."

### Evento C — Dilema y Recompensa (`:CABLEENLACE`)
**Recompensa común (entregada por Berta al ver que abriste su vagón):**
> **Berta:** "Toma este **Cable Enlace Analógico** de la cabina. Lo usábamos para sincronizar Pokémon de carga sin pasar por la red de SYNAPSE."
> *(Nota de sistema: usa `:CABLEENLACE` desde la Mochila sobre Pokémon que evolucionan por intercambio — como `Gurdurr` o `Haunter`.)*

**ELECCIÓN (Zona Gris):**
- **Ruta A — «Entregar la caja negra al Inspector Orduña (prueba pública)»**
  > **Orduña:** "Bien. Que conste en acta aunque duela. Y toma dos Baterías Estáticas decomisadas: las necesitarás arriba."
  > **Berta:** "…Se lo van a archivar en un cajón. Pero al menos alguien lo leyó en voz alta."
  ```ruby
  pbReceiveItem(:CABLEENLACE, 1)
  pbReceiveItem(:BATERIAESTATICA, 2)
  $game_variables[211] += 8 # REP_COMISION +8
  $game_switches[251] = true # SW_SQ3_ENTREGADA_ORDUNA
  $game_switches[250] = true # SW_SQ3_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_via_muerta, objective: "Caja negra entregada a Orduña como prueba oficial.")
  ```
- **Ruta B — «Entregar la caja negra a Berta (negociación privada)»**
  > **Berta:** "Con esto me firman el acuerdo mañana mismo. No me mires así, \PN: los mártires no pagan la calefacción."
  ```ruby
  pbReceiveItem(:CABLEENLACE, 1)
  pbReceiveItem(:BATERIAESTATICA, 2)
  $player.money += 1200
  $game_variables[209] += 5 # REP_SUBSUELO +5
  $game_switches[251] = false
  $game_switches[250] = true # SW_SQ3_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_via_muerta, objective: "Caja negra devuelta a Berta para asegurar su pensión.")
  ```

---

## SQ-4 · «Apuesta de Cuota Cero»

- **Quest ID:** `:q_cuota_cero` (`category: :contract`)
- **Disponible:** Tras superar la Ronda 1 de la Copa Cortocircuito (`SW 215 = ON`).
- **Mapa:** `[083]` Arena Clandestina «El Relé» / El Pozo (zona de público).
- **NPC:** **Nico «el Ciego»**, apostador nervioso con un tic en el ojo izquierdo por un chip pirata defectuoso y una deuda impagable con corredores del Mercado Gris.

### Evento A — Inicio (`[083]` Arena «El Relé», NPC Nico en `(06, 21)`)
**Condición:** `SW 215 == ON`, `SW 252 == OFF`.

> **Nico:** "Aposté todo a que perdías en primera ronda. El chip de cuota decía 91 %. Se me ha quedado el párpado bailando y debo cuatro mil."
> **Corredor del Mercado Gris:** "Fácil, chaval. Un combate de exhibición contra nuestro hombre. Si te dejas ganar, la deuda de Nico queda a cero y te llevas 2.000 créditos."
> **Corredor:** "Si quieres ir de listo y ganar, solo te perdono su deuda si revientas nuestro visor con un **DESFASE** delante de la grada."

**Script de inicio:**
```ruby
$game_switches[252] = true # SW_SQ4_INICIADA
ProtocoloCero::QuestLog.start(
  :q_cuota_cero,
  "Apuesta de Cuota Cero",
  "Los corredores del Mercado Gris exigen un combate amañado o una victoria con DESFASE para perdonar la deuda de Nico.",
  "Combate en el ring de El Relé: déjate ganar o vence provocando al menos 1 DESFASE.",
  category: :contract
)
```

### Evento B — Combate de Exhibición (`[083]`)
Configuración de evento (usa `FORCE_ORACLE_SWITCH = 120` y `canLose`, comprobando `VAR_DESFASES_COMBATE` = `VAR 205`):
```ruby
$game_switches[253] = true  # SW_SQ4_DESAFIO_ACEPTADO
$game_switches[120] = true  # FORCE_ORACLE_SWITCH (visor pirata del matón)
$game_variables[204] = 55   # VAR_CONFIANZA_BASE
setBattleRule("canLose")
won = TrainerBattle.start(:CORREDOR_ANALOGICO, "Brais") # o matón asignado en Arena
$game_switches[120] = false
desyncs = $game_variables[205].to_i # VAR_DESFASES_COMBATE
```

**Resolución (Zona Gris):**
- **Ruta A — Victoria provocando ≥ 1 DESFASE (`won && desyncs >= 1`)**:
  > **Corredor:** "…Maldita sea. Has quemado la cuota en directo. Largaos los dos antes de que pierda más clientes."
  > **Nico:** "No tengo palabras, \PN. Quédate mi **Chip de Ruido** y este **Lodo Negro**. Y habla con el veterano de la barra: te enseñará trucos tácticos gratis."
  ```ruby
  pbReceiveItem(:CHIPRUIDO, 1)
  pbReceiveItem(:BLACKSLUDGE, 1)
  $game_variables[209] += 8 # REP_SUBSUELO +8
  $game_switches[255] = true # SW_SQ4_DESFASE_GANADO (desbloquea Tutor Táctico en [083]: KNOCKOFF / PAINSPLIT / ENCORE)
  $game_switches[254] = true # SW_SQ4_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_cuota_cero, objective: "Cuota reventada con DESFASE. Nico libre y Tutor Táctico desbloqueado.")
  ```
- **Ruta B — Derrota pactada (`!won`)**:
  > **Corredor:** "Así da gusto hacer negocios. Toma tus 2.000 créditos. Nico, estás limpio… por esta semana."
  > **Nico:** "Gracias… supongo. Aunque toda la grada te ha mirado raro."
  ```ruby
  $player.money += 2000
  $game_variables[213] += 8 # VAR_PERFIL_RIESGO +8
  $game_switches[255] = false
  $game_switches[254] = true # SW_SQ4_COMPLETADA
  ProtocoloCero::QuestLog.complete(:q_cuota_cero, objective: "Combate cedido. Deuda de Nico saldada a cambio de 2.000 Cr.")
  ```
- *(Nota: si el jugador gana SIN provocar DESFASE, el corredor se ríe y permite repetir el reto sin penalización hasta cumplir la apuesta.)*

---

## SQ-5 · «Turno de Noche en Nodo-7»

- **Quest ID:** `:q_turno_noche` (`category: :side`)
- **Disponible:** Al llegar a `[084]` Plaza Financiera SYNAPSE (`SW 221 = ON`), antes de derrotar a Nadia Voss (también completable después).
- **Mapa:** `[084]` Plaza Financiera SYNAPSE → `[087]` Canales de Refrigeración (o sótano de servicio de `[084]` si se agrupa en la demo).
- **NPC:** **Tomás** (19 años, becario de mantenimiento con ORÁCULO Lite que encadena cuatro bebidas energéticas por turno porque su visor le alerta cada vez que su pulso «baja de productividad»).

### Evento A — Inicio (`[084]` Plaza Financiera SYNAPSE, junto a la rejilla de servicio `(36, 22)`)
**Condición:** `SW 221 == ON`, `SW 256 == OFF`.

> **Tomás:** "*[sorbo largo de lata]* Mi visor dice que tengo un 14 % de riesgo de despido si no despejo la válvula criogénica en veinte minutos."
> **Tomás:** "Un Bronzor raro —oxidado, con escarcha y cables— se ha pegado al conducto. Seguridad quiere destruirlo como *fallo de activo*."
> **Tomás:** "Si bajas tú con un visor que no reporta a SYNAPSE, igual puedes sacarlo vivo sin que me arruinen la beca."

**Script de inicio:**
```ruby
$game_switches[256] = true # SW_SQ5_INICIADA
ProtocoloCero::QuestLog.start(
  :q_turno_noche,
  "Turno de Noche en Nodo-7",
  "Un Bronzor de Neo-Vértex atasca la válvula criogénica de Nodo-7. Seguridad planea eliminarlo.",
  "Baja a los canales de refrigeración y resuelve el atasco del Bronzor NV.",
  category: :side
)
```

### Evento B — Válvula Criogénica y Bronzor NV (`[087]` / Sótano de Servicio `[084]`)
Encuentro único con **Bronzor de Neo-Vértex (`form = 1`, Nv. 17, Acero/Fantasma, `:ANTITELEMETRIA`)**:

```ruby
$game_switches[234] = true # SW_FORZAR_DESCARTE
pkmn = Pokemon.new(:BRONZOR, 17)
pkmn.form = 1 # Bronzor de Neo-Vértex (Acero/Fantasma)
ProtocoloCero::Descarte.apply!(pkmn)
WildBattle.start(pkmn)
$game_switches[234] = false
$game_switches[257] = true # SW_SQ5_VALVULA_OK
ProtocoloCero::QuestLog.advance(
  :q_turno_noche,
  "Válvula despejada. Decide si encubrir la fuga para proteger a Tomás o informar a Nadia Voss."
)
```

> *[Al despejar la válvula descubres una grieta estructural en la tubería de nitrógeno: si nadie la repara, volverá a fallar en semanas. Pero informar activará una auditoría contra el turno de Tomás.]*

### Evento C — Dilema y Recompensas (`[084]` Tomás / terminal de Nodo-7)
**Recompensa común:** se desbloquea la **compuerta de mantenimiento** que abre un **atajo directo** entre `[080]` Distrito Bajo y `[084]` Plaza SYNAPSE / `[087]` Canales (`SW 258 = ON`).

**ELECCIÓN (Zona Gris):**
- **Ruta A — «Guardar el secreto y proteger la beca de Tomás»**
  > **Tomás:** "Mi pulso acaba de bajar a 98… gracias. Toma esta MT de **Voltiocambio**: la guardaba del equipo de pruebas de Nadia."
  > **Tomás:** "Y te dejo abierta la compuerta de servicio hacia el Distrito Bajo. No me preguntes cómo tengo la llave."
  ```ruby
  pbReceiveItem(:TM72, 1)   # MT Voltiocambio (:VOLTSWITCH) — verificar ID TM en items.txt
  $game_variables[209] += 6 # REP_SUBSUELO +6
  $game_switches[259] = true # SW_SQ5_TOMAS_PROTEGIDO
  $game_switches[258] = true # SW_SQ5_COMPLETADA (abre atajo de mantenimiento)
  ProtocoloCero::QuestLog.complete(:q_turno_noche, objective: "Bronzor NV a salvo, beca de Tomás protegida y atajo abierto.")
  ```
- **Ruta B — «Informar de la fuga estructural a Nadia Voss»**
  > **Nadia (por intercomunicador):** "Gracias por el aviso. Evitaste un colapso térmico en dos pisos. Sancionaré al becario con un aviso… pero conservará el puesto."
  > **Nadia:** "Toma la MT **Protección** del armario técnico. La necesitarás contra mi Magneton."
  ```ruby
  pbReceiveItem(:TM17, 1)   # MT Protección (:PROTECT) — verificar ID TM en items.txt
  $game_variables[211] += 6 # REP_COMISION +6
  $game_variables[210] += 4 # REP_SYNAPSE +4
  $game_switches[259] = false
  $game_switches[258] = true # SW_SQ5_COMPLETADA (abre atajo de mantenimiento)
  ProtocoloCero::QuestLog.complete(:q_turno_noche, objective: "Fuga reportada a Nadia Voss; seguridad restaurada y atajo abierto.")
  ```

---

## Checklist de Verificación en Maker Studio (Acto I)

- [ ] Todas las secundarias usan `SW 240–259` sin tocar `SW 201–239` (trama principal) ni `SW 120–121` (plugin).
- [ ] Cada misión registra su estado en el **Diario** (`ProtocoloCero::QuestLog.start` → `advance` → `complete`) visible desde el Menú de Pausa → `Diario`.
- [ ] `:CABLEENLACE` se obtiene garantizado en **SQ-3** (en ambas rutas) antes del tramo final del Acto I para que `Timburr → Gurdurr → Conkeldurr` nunca quede bloqueado.
- [ ] Los 4 encuentros de **Formas Neo-Vértex** (`Trubbish` con `form = 2`; `Murkrow`, `Noibat` y `Bronzor` con `form = 1`) aplican `ProtocoloCero::Descarte.apply!(pkmn)` o `SW 234` (`SW_FORZAR_DESCARTE`).
- [ ] Todos los cuadros de texto caben en ≤ 3 líneas en pantalla móvil/tablet.
