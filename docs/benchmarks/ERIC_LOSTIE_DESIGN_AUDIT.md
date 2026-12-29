# Auditoría de Diseño y Narrativa (Benchmark Eric Lostie) — *Pokémon: Protocolo Cero*

> **Rol:** Auditoría comparativa de diseño, narrativa, ritmo y alcance frente a la obra de **Eric Lostie** (*Pokémon Titán*, *Pokémon Iberia*, *Pokémon Ópalo*, *Pokémon Añil* y *Pokémon Z*).
> **Alcance auditado:** `docs/design/GDD.md`, `docs/design/WORLD_LORE.md`, `docs/design/CHARACTERS_AND_FACTIONS.md`, `docs/design/ACT1_SCRIPT.md`, `docs/design/BALANCE_AND_PROGRESSION.md`, `docs/world/MAP_BLUEPRINTS_ACT1.md`, `docs/world/ENCOUNTERS_ACT1_SPEC.md`, `LA BASE DE SKY/PBS/*_protocolo_cero.txt` y `LA BASE DE SKY/Plugins/ProtocoloCero/001`–`006`.
> **Principio rector:** Cero humo. Cada diagnóstico señala archivo y contradicción real, y propone una solución ejecutable sobre **La Base de Sky (Pokémon Essentials v21.1)**.

---

## 1. Radiografía de por qué triunfan los juegos de Eric Lostie

Eric Lostie no domina el fangaming hispano por casualidad ni solo por tener mejores gráficos: sus cinco grandes obras representan una evolución constante en **identidad, respeto al tiempo del jugador y dirección narrativa** sobre exactamente el mismo motor que usamos nosotros (*RPG Maker XP / Pokémon Essentials*).

### 1.1 Análisis obra por obra y traducción a *Protocolo Cero*

| Obra de Eric Lostie | Por qué triunfa (claves reales) | Qué **SÍ** adaptamos a *Protocolo Cero* | Qué **NO** debemos copiar |
| :--- | :--- | :--- | :--- |
| ***Pokémon Titán*** | **Ambición dramática y épica de alto riesgo:** rompe el techo infantil de los juegos oficiales con conspiraciones, facciones enfrentadas, combates con peso emocional y sensación de «gran campaña». | La escala de apuestas reales: que perder o ganar ante Kael, Nadia, Elena o Julian cambie cómo te mira la ciudad. Clímax cinematográficos con combates encadenados y aliados. | Su ritmo irregular de primera obra, picos de texto expositivo demasiado largos y combates «muro» sin herramientas tácticas claras para el jugador. |
| ***Pokémon Iberia*** | **Carisma inolvidable y voz reconocible:** cada NPC, cartel y líder tiene personalidad inmediata. El jugador recuerda frases y escenas años después porque el mundo tiene *sabor local* y crítica social afilada. | **Carisma y mordacidad social** sin romper el tono cyberpunk adulto: ironía seca de Tía Rosario, burocracia obsesiva del Inspector Orduña, publicidad corporativa cínica de SYNAPSE (*«Confía en el cálculo: un 87 % menos de emociones innecesarias»*) y picaresca realista en El Pozo. | Parodia, memes fechados, humor autorreferencial o chistes fáciles que rompan la inmersión de Neo-Vértex 2089 (`GDD.md` §9.3). |
| ***Pokémon Ópalo*** | **El estándar de oro en fangame adulto completo:** narrativa madura por arcos, **Formas Regionales de Céfira** con lore tan integrado que la gente juega solo para descubrirlas, misiones secundarias con consecuencias, dificultad táctica **~7.8/10** (exige leer equipos y usar objetos/estados) y postgame/doble región generoso. | **Formas Regionales «Neo-Vértex»** integradas en el ecosistema urbano/corporativo; estructura por **Actos cerrados**; dificultad táctica donde la mecánica **ORÁCULO/Entropía** obliga a pensar en vez de spammear el ataque más fuerte; secundarias breves pero memorables. | El gigantismo de producción (dos regiones completas + 16 medallas equivalentes) que dispara los años de desarrollo y multiplica el riesgo de abandono. |
| ***Pokémon Añil*** | **Respeto absoluto al tiempo del jugador (QOL radical):** modos de dificultad claros desde el minuto 1, curva sin farmeo tedioso, acceso temprano a herramientas competitivas (mentas, recordador, objetos tácticos, evoluciones de intercambio sin cables externos) y fluidez total de menús/combates. | Selector de dificultad desde el Prólogo (`P-02`), **Level Cap** opcional/estricto por Insignias, evolución por enlace resuelta en el Taller de Sora (vital para el starter `Timburr → Gurdurr → Conkeldurr`), tiendas de objetos competitivos y ritmo cero-relleno pensado también para partidas en Android. | La estética puramente nostálgica de remake clásico: nosotros jugamos en una IP original cyberpunk que necesita identidad propia. |
| ***Pokémon Z*** | **Dirección artística, cohesión histórica y mundo vivo:** ambientación consistente (una Kalos antigua con arquitectura, vestuario, política y religión coherentes), puesta en escena cinematográfica, misiones secundarias que retratan la vida cotidiana y decisiones con finales alternativos reales. | **Paralelismo directo Kalos antigua → Neo-Vértex 2089:** que cada edificio, anuncio, diálogo ambiental y Pokémon Descartado respire el mismo año y el mismo trauma (Ciudad Brasa 2057 y la Crisis del Aburrimiento 2078). Decisiones que dejen huella tangible en el mundo y en los finales. | Sobrecargar el Acto I con demasiadas subtramas simultáneas antes de que el jugador domine el bucle básico del Subsuelo y ORÁCULO. |

### 1.2 La fórmula del «gancho de los primeros 30 minutos» (Lostie vs. *Protocolo Cero*)

Un jugador que descarga *Ópalo*, *Añil* o *Z* decide en los primeros 30 minutos si se queda 40 horas. Lostie clava cuatro golpes en esa primera media hora:
1. **Identidad visual y promesa temática en 2 minutos** *(ya la tenemos muy bien planteada en `P-01`: el Estadio Cero vacío y el combate predicho al 97,4 %).*
2. **Respeto al jugador desde el menú inicial** *(selector de dificultad y ritmo ágil — hoy falta en `ACT1_SCRIPT.md` `P-02`).*
3. **Un gancho coleccionable exclusivo que no existe en ningún juego oficial** *(en Ópalo: formas Céfira y starters propios; hoy en Protocolo Cero tenemos el sistema ORÁCULO, pero **cero Formas Regionales** en el Subsuelo).*
4. **Un primer NPC/rival con arista emocional inmediata** *(Kael y Sora funcionan muy bien en papel, pero los textos del barrio necesitan más personalidad y menos melancolía uniforme).*

---

## 2. Propuesta de 8 Formas Regionales «Neo-Vértex» (Formas Descartadas / Ciber-Adaptadas)

### 2.1 Regla de diseño (anti-cliché)
Las **Formas Neo-Vértex** NO son «Pokémon normales con placas de metal y ojos rojos de robot». Son **adaptaciones biológicas y conductuales reales** a un entorno urbano extremo de 2089: lluvia ácida, basura electrónica (*e-waste*), campos electromagnéticos de servidores, refrigerantes criogénicos, humo de fundición e ingeniería genética corporativa.

Todas las entradas usan **índices de forma verificados como libres** en `LA BASE DE SKY/PBS/pokemon_forms.txt` (sin colisionar con Megas, Alola, Galar, Hisui ni formas de Rotom/Absol), y aprovechan la **doble entrada de Pokédex** ya definida en `GDD.md` §10 (*Ficha Corporativa SYNAPSE* vs. *Nota de Campo Subsuelo*).

### 2.2 Catálogo de las 8 Formas Neo-Vértex

#### 1. Murkrow / Honchkrow de Neo-Vértex — *«Cuervos de Repetidor»*
- **IDs PBS libres:** `[MURKROW,1]` → `[HONCHKROW,1]` (evoluciona con Piedra Trueno o `DUSKSTONE` en Neo-Vértex).
- **Tipos:** **Siniestro / Eléctrico**.
- **Habilidades:** `:IMPREDECIBLE` / `STATIC` · **Oculta:** `:ANTITELEMETRIA`.
- **Stats base (`Honchkrow NV`, BST 505):** `PS 85 / Atk 105 / Def 55 / Vel 102 / AtEsp 103 / DefEsp 55` *(atacante mixto rápido y frágil; invierte la lentitud del Honchkrow estándar para presionar a leads de ORÁCULO).*
- **Movimientos clave:** `JUGADACIEGA`, `VOLTSWITCH`, `TAUNT`, `THUNDERBOLT`, `SUCKERPUNCH`, `INTERFERENCIA`.
- **Concepto visual:** Plumaje negro mate con filamentos cobrizos y crestas erizadas por estática ámbar; patas adaptadas a posarse sobre cableado de alta tensión sin electrocutarse.
- **Lore (doble ficha):**
  - *Ficha SYNAPSE:* «Plaga aviar de alta interferencia (IE: 19 — Descarte). Sustrae módulos RFID de drones censales para tapizar sus nidos.»
  - *Nota del Subsuelo:* «Cuando una bandada se posa en un repetidor de Remache, las cámaras de Seguridad Cívica se quedan ciegas diez minutos. Los críos les echan cables pelados.»
- **Aparición:** **Acto I** — `[080]` Callejones de Remache (noche, 10 %), `[084]` Techos de Nodo-7 (noche), y recompensa de la Misión Secundaria #2 (*Frecuencia 7.3*). Candidato ideal para el equipo de Kira/Bruno en la Copa.

#### 2. Trubbish / Garbodor de Neo-Vértex — *«E-Waste Faraday»*
- **IDs PBS libres:** `[TRUBBISH,1]` → `[GARBODOR,1]` (evoluciona al Nv. 32).
- **Tipos:** **Veneno / Acero**.
- **Habilidades:** `:ANTITELEMETRIA` / `AFTERMATH` · **Oculta:** `FILTER`.
- **Stats base (`Garbodor NV`, BST 474):** `PS 85 / Atk 95 / Def 102 / Vel 55 / AtEsp 55 / DefEsp 82` *(muro físico anti-ORÁCULO y ponedor de hazards).*
- **Movimientos clave:** `TOXICSPIKES`, `GUNKSHOT`, `IRONHEAD`, `CORTACIRCUITO`, `KNOCKOFF`, `PAINSPLIT`.
- **Concepto visual:** Cuerpo formado por placas base fracturadas, condensadores abombados, lentes ORÁCULO Lite rotas y estaño fundido; brilla con LEDs verdes muertos cuando absorbe daño.
- **Lore (doble ficha):**
  - *Ficha SYNAPSE:* «Residuo biológico-electrónico no clasificado. Su carcasa metálica genera efecto jaula de Faraday e invalida el perfilado remoto.»
  - *Nota del Subsuelo:* «Come los visores que la gente tira a la alcantarilla cuando cancela su deuda. Si lo adoptas, no te rastrea ni un satélite.»
- **Aparición:** **Acto I** — `[080]` Remache y `[082]` Callejón del Silicio (encuentro urbano + Misión Secundaria #1 *Lote 404*). Escala hasta el equipo de **Viktor Strand (L6)** en Acto III.

#### 3. Noibat / Noivern de Neo-Vértex — *«Resonancia de Ruido Blanco»*
- **IDs PBS libres:** `[NOIBAT,1]` → `[NOIVERN,1]` (evoluciona al Nv. 40, rebajado desde 48 por QOL estilo *Ópalo*/*Añil*).
- **Tipos:** **Normal / Dragón**.
- **Habilidades:** `PUNKROCK` / `:IMPREDECIBLE` · **Oculta:** `INFILTRATOR`.
- **Stats base (`Noivern NV`, BST 535):** `PS 85 / Atk 65 / Def 75 / Vel 123 / AtEsp 107 / DefEsp 80` *(sweeper especial ultrasónico, inmune a Fantasma y devastador con ataques de sonido).*
- **Movimientos clave:** `BOOMBURST`, `DRAGONPULSE`, `UPROAR`, `INTERFERENCIA`, `UTURN`, `SUPERFANG`.
- **Concepto visual:** Membranas alares gris grafito con líneas blancas de espectro de onda; orejas parabólicas adaptadas a reflejar y deformar las frecuencias de los túneles del metro.
- **Lore (doble ficha):**
  - *Ficha SYNAPSE:* «Anomalía acústica de Línea 0. Emite ráfagas de ruido blanco a 110 dB que corrompen micrófonos biométricos y protocolos de voz.»
  - *Nota del Subsuelo:* «El Colectivo Ruido Blanco tomó su nombre y su símbolo del eco de estas crías en la vía muerta.»
- **Aparición:** **Acto I (raro 5 %)** en `[086]` Línea 0 (Noche) y recompensa oculta de la Misión #3 (*Vía Muerta, Último Tren*); protagonista en **Torre Cénit (Idris Kane, L8)** en Acto III.

#### 4. Koffing / Weezing de Neo-Vértex — *«Escoria de Fundición»*
- **IDs PBS libres:** `[KOFFING,2]` → `[WEEZING,2]` *(usa índice `2` para respetar `[WEEZING,1]` Forma Galar).*
- **Tipos:** **Veneno / Fuego**.
- **Habilidades:** `LEVITATE` / `NEUTRALIZINGGAS` · **Oculta:** `:ANTITELEMETRIA`.
- **Stats base (`Weezing NV`, BST 490):** `PS 70 / Atk 75 / Def 115 / Vel 60 / AtEsp 100 / DefEsp 70` *(pivote físico/especial que bloquea estrategias de habilidad y quema sweepers físicos).*
- **Movimientos clave:** `LAVAPLUME`, `SLUDGEBOMB`, `WILLOWISP`, `CLEARSMOG`, `OVERHEAT`, `PAINSPLIT`.
- **Concepto visual:** Esferas de hollín volcánico gris oscuro con grietas incandescentes color ámbar de alto horno; expulsa nubes de ceniza metálica brillante en vez de humo morado.
- **Lore (doble ficha):**
  - *Ficha SYNAPSE:* «Subespecie tolerante a temperaturas de 900 °C. Su nube de ceniza ferrosa degrada cámaras térmicas en un 64 %.»
  - *Nota del Subsuelo:* «Los soldadores de Cinder los usan de aviso: si el Weezing deja de silbar, hay fuga de gas en la galería.»
- **Aparición:** **Acto I tardío** (`[082]` Conductos Térmicos, 5 % raro) y **Acto II** en **Fundición Cinder** (pieza firma opcional de **Mateo Cinder, L2**).

#### 5. Bronzor / Bronzong de Neo-Vértex — *«Campana de Estadio Vacío»*
- **IDs PBS libres:** `[BRONZOR,1]` → `[BRONZONG,1]` (evoluciona al Nv. 33).
- **Tipos:** **Acero / Fantasma**.
- **Habilidades:** `:ANTITELEMETRIA` / `LEVITATE` · **Oculta:** `CURSEDBODY`.
- **Stats base (`Bronzong NV`, BST 500):** `PS 72 / Atk 79 / Def 116 / Vel 33 / AtEsp 89 / DefEsp 111` *(tanque anti-ORÁCULO de Trick Room / soporte de estado con una combinación de tipos defensiva élite).*
- **Movimientos clave:** `HEX`, `FLASHCANNON`, `CORTACIRCUITO`, `TRICKROOM`, `NIGHTSHADE`, `WILLOWISP`, `STEALTHROCK`.
- **Concepto visual:** Bronce oxidado cubierto de escarcha azulada y trazos de cableado roto; en el centro conserva grabado el número de grada de alguno de los 6 estadios cerrados en 2088.
- **Lore (doble ficha):**
  - *Ficha SYNAPSE:* «Objeto anómalo detectado en racks de refrigeración. Su resonancia desincroniza relojes atómicos locales en un radio de 15 metros.»
  - *Nota del Subsuelo:* «Dicen que cuando vibra en silencio, se oye el rumor de ochenta mil personas animando un combate que nadie predijo.»
- **Aparición:** **Final Acto I** en `[087]` Canales de Refrigeración (Misión Secundaria #5 *Turno de Noche en Nodo-7*) y **Acto II** en Servidores Glaciares.

#### 6. Swinub / Piloswine / Mamoswine de Neo-Vértex — *«Disipador Criotérmico»*
- **IDs PBS libres:** `[SWINUB,1]` → `[PILOSWINE,1]` → `[MAMOSWINE,1]` (evoluciona a Piloswine NV al Nv. 28 y a Mamoswine NV aprendiendo `ANCIENTPOWER` o `FLAMECHARGE`).
- **Tipos:** **Hielo / Fuego** *(combinación rarísima y gancho inmediato tipo Céfira).*
- **Habilidades:** `THERMALEXCHANGE` / `THICKFAT` · **Oculta:** `SLUSHRUSH`.
- **Stats base (`Mamoswine NV`, BST 530):** `PS 105 / Atk 125 / Def 80 / Vel 85 / AtEsp 70 / DefEsp 65` *(wallbreaker físico brutal con STAB Hielo + Fuego virtualmente sin resistencias).*
- **Movimientos clave:** `ICESHARD`, `ICICLECRASH`, `FLAREBLITZ`, `FLAMECHARGE`, `EARTHQUAKE`, `FREEZEDRY`.
- **Concepto visual:** Pelaje apelmazado por escarcha industrial azul pálido sobre el lomo, pero con colmillos y pezuñas enrojecidos por el calor residual de los núcleos de servidores bajo los que excava.
- **Lore (doble ficha):**
  - *Ficha SYNAPSE:* «Fauna invasora en centros de datos refrigerados. Absorbe nitrógeno líquido por el lomo y libera el exceso térmico por los colmillos.»
  - *Nota del Subsuelo:* «Ilse Havel quiso congelarlos para preservarlos. Se comieron el termostato y fundieron dos pasillos.»
- **Aparición:** **Final Acto I** (`[087]` Canales de Refrigeración, raro) y **Acto II** en **Servidores Glaciares (Ilse Havel, L3)**.

#### 7. Klefki de Neo-Vértex — *«Llave Maestra de Red»*
- **IDs PBS libres:** `[KLEFKI,1]`.
- **Tipos:** **Eléctrico / Hada**.
- **Habilidades:** `PRANKSTER` / `:IMPREDECIBLE` · **Oculta:** `:ANTITELEMETRIA`.
- **Stats base (`Klefki NV`, BST 470):** `PS 62 / Atk 70 / Def 86 / Vel 85 / AtEsp 85 / DefEsp 82` *(disruptor de prioridad supremo contra ORÁCULO: genera Entropía con cada estado de prioridad).*
- **Movimientos clave:** `THUNDERWAVE`, `INTERFERENCIA`, `SPIKES`, `DAZZLINGGLEAM`, `VOLTSWITCH`, `SWITCHEROO`, `REFLECT`, `LIGHTSCREEN`.
- **Concepto visual:** Aro de carbono opaco del que cuelgan tarjetas magnéticas corporativas, tokens de licencia expirados y chips ORÁCULO Lite rajados que parpadean en cian y magenta.
- **Lore (doble ficha):**
  - *Ficha SYNAPSE:* «Riesgo de seguridad nivel 3. Clona credenciales NFC por proximidad; se prohíbe su tenencia en el Distrito Medio.»
  - *Nota del Subsuelo:* «Un Klefki bien entrenado vale más que un hacker: abre tres puertas de SYNAPSE y te avisa cuando un guardia gira la esquina.»
- **Aparición:** **Final Acto I / Acto II** — `[084]` Plaza SYNAPSE (encuentro raro nocturno tras Insignia 1), **Tribunal del Circuito (Dante Okoro, L4)** y **Teatro Holográfico (Yui Amano, L5)**.

#### 8. Ferroseed / Ferrothorn de Neo-Vértex — *«Cepa Génesis»*
- **IDs PBS libres:** `[FERROSEED,1]` → `[FERROTHORN,1]` (evoluciona al Nv. 38).
- **Tipos:** **Planta / Fantasma**.
- **Habilidades:** `IRONBARBS` / `CLEARBODY` · **Oculta:** `:ANTITELEMETRIA`.
- **Stats base (`Ferrothorn NV`, BST 489):** `PS 79 / Atk 94 / Def 121 / Vel 25 / AtEsp 64 / DefEsp 106` *(ancla defensiva inmune a Lucha y Normal, con giro oscuro hacia el lore de Camila Reyes-Ortega).*
- **Movimientos clave:** `POWERWHIP`, `POLTERGEIST`, `LEECHSEED`, `STEALTHROCK`, `CURSE`, `STRENGTHSAP`, `CORTACIRCUITO`.
- **Concepto visual:** Cápsula vegetal pálida casi translúcida atravesada por zarcillos de fibra óptica bioluminiscente azul fría; sin espigas metálicas, sino filamentos huecos que no sangran savia al cortarse.
- **Lore (doble ficha):**
  - *Ficha SYNAPSE:* «Cepa Génesis #07 (Proyecto Camila Reyes-Ortega). Terminaciones nociceptivas suprimidas al 100 %. Rendimiento nominal constante.»
  - *Nota del Subsuelo:* «No se encoge cuando le golpean. No huye. Tampoco se alegra cuando gana. A veces lo peor de SYNAPSE es lo que llaman compasión.»
- **Aparición:** **Acto II (semilla narrativa)** como «Archivo 9» en la decisión `D5` (Descarte escapado) y **Acto III** como as definitivo de **Camila Reyes-Ortega (L7, Invernadero Génesis)** — elevando directamente el «Ferrothorn Génesis» ya esbozado en `CHARACTERS_AND_FACTIONS.md` línea 142.

---

## 3. Estructura de Misiones Secundarias «Estilo Lostie» para el Acto I

En *Pokémon Ópalo* y *Pokémon Z*, una buena misión secundaria cumple tres reglas: **(1)** presenta a un NPC corriente con un problema humano concreto del mundo, **(2)** ofrece una micro-decisión sin barra bueno/malo, y **(3)** entrega una **recompensa útil de verdad** que cambia cómo juegas (nunca 2 Pociones ni relleno).

Las 5 misiones siguientes se integran directamente en `ProtocoloCero::QuestLog` y en los mapas `[080]`–`[087]` del Acto I:

| # | Título (`Quest ID`) | Zona y Momento | NPC Memorable | Dilema Humano (Zona Gris) | Recompensa Real |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **1** | **Lote 404: El Perro sin Número** (`:q_lote_404`) | `[080]` Barrio Remache · Tras Kael v0 (`SW 104`) | **«El Chispas»**, ex-conductor de furgoneta de *Activos y Bienestar* que perdió el empleo por frenar para no atropellar a un Descarte. | Un **Trubbish NV (`:ANTITELEMETRIA`)** se esconde tras el puesto de Tía Rosario con un precinto de rastreo activo. Un auditor menor ofrece 1.500 Cr. por recuperarlo «sin preguntas» vs. desactivar el precinto en el Taller de Sora y quedártelo. | **Ruta A (Rescatar):** Trubbish NV Nv. 8 (`:ANTITELEMETRIA`, 3 IVs en 31) + `REP_SUBSUELO +6`.<br>**Ruta B (Entregar):** 1.500 Cr. + `:INHIBIDORSENAL` + `REP_SYNAPSE +5` (`VAR_PERFIL_RIESGO +5`). |
| **2** | **Frecuencia 7.3** (`:q_frecuencia_73`) | `[082]` Callejón del Silicio → `[086]` Línea 0 · Tras abrir Línea 0 | **Don Cosme** (71 años), antiguo técnico de sonido del Estadio Municipal, medio sordo pero capaz de reconocer un combate de 2065 solo por el ritmo del público. | Tres repetidores en Línea 0 están bloqueados por una bandada de **Murkrow NV**. Al repararlos, Zeta pide desviar la señal a **Ruido Blanco** para sabotear drones, pero Don Cosme la usa para emitir grabaciones clásicas a los ancianos del barrio. | **Ambas rutas:** **Módulo de Escaneo Descarte** para el Visor (avisa al empezar un encuentro si el salvaje es Descarte) + captura garantizada de **Murkrow NV (`:IMPREDECIBLE`)**.<br>**Extra Cosme:** `REP_SUBSUELO +8` + MT `:TAUNT` (Mofa).<br>**Extra Zeta:** `REP_RUIDO +10` + tutor gratuito de `:JUGADACIEGA`. |
| **3** | **Vía Muerta, Último Tren** (`:q_via_muerta`) | `[086]` Línea 0 (vagón sellado) · Antes o durante la Copa | **Berta**, maquinista jubilada de la Línea 0; lleva todavía la gorra reglamentaria planchada cada mañana aunque el metro cerró hace 11 años. | Al abrir el vagón sellado (custodiado por un **Noibat NV** agresivo al Nv. 12), hallas la caja negra con pruebas de que SYNAPSE cortó la energía de la línea antes de evacuar. Berta la quiere para negociar en privado su pensión; el Inspector Orduña la quiere como prueba pública. | **Objeto clave/evolutivo «Cable Enlace Analógico»** (evoluciona en el acto a `Gurdurr`, `Haunter`, `Machoke`, `Kadabra` sin intercambio externo — QOL crítico de *Añil*!) + `2 × :BATERIAESTATICA` + `REP_COMISION +8` (Orduña) o `1.200 Cr.` + curación extra gratis (Berta). |
| **4** | **Apuesta de Cuota Cero** (`:q_cuota_cero`) | `[083]` Arena «El Relé» / El Pozo · Tras Ronda 1 de la Copa | **Nico «el Ciego»**, un apostador nervioso al que un chip pirata defectuoso le dejó un tic en el ojo izquierdo y una deuda impagable con corredores del Mercado Gris. | Los cobradores te proponen un combate de exhibición contra su matón (`Scraggy` + `Pawniard` Nv. 14). Si **pierdes a propósito**, condonan la deuda de Nico y te dan 2.000 Cr. Si **ganas cumpliendo la apuesta imposible** (provocar al menos 1 DESFASE usando `FORCE_ORACLE_SWITCH`), revientas su cuota y Nico queda libre con dignidad. | **Victoria con DESFASE:** `:CHIPRUIDO` + **Lodo Negro (`:BLACKSLUDGE`)** + desbloqueo del **Tutor de Movimientos Tácticos** en El Relé (`KNOCKOFF`, `PAINSPLIT`, `ENCORE`).<br>**Perder a propósito:** 2.000 Cr. + `VAR_PERFIL_RIESGO +8`. |
| **5** | **Turno de Noche en Nodo-7** (`:q_turno_noche`) | `[084]` Plaza SYNAPSE → `[087]` Canales de Refrigeración · Antes de Nadia Voss | **Tomás**, becario de 19 años con ORÁCULO Lite que toma cuatro bebidas energéticas por turno porque su visor le avisa cada vez que su ritmo cardíaco «baja de productividad». | Un **Bronzor NV (Acero/Fantasma)** atasca la válvula criogénica del Canal de Refrigeración. Seguridad quiere destruirlo como «fallo de activo». Si lo capturas/reubicas en secreto, salvas al Pokémon y proteges la beca de Tomás; si informas a Nadia Voss, arreglan la fuga estructural pero sancionan al becario. | **MT `:VOLTSWITCH` (Voltiocambio)** o **MT `:PROTECT` (Protección)** (herramienta táctica élite para forzar cambios y Entropía contra Nadia) + encuentro único con **Bronzor NV (`:ANTITELEMETRIA`)** + atajo abierto entre `[080]` Remache y `[087]` Canales. |

---

## 4. Combates Jefe Memorables y Ritmo Cinematográfico

En *Pokémon Titán*, *Ópalo* y *Z*, los jefes no son NPCs silenciosos que sueltan 3 Pokémon y desaparecen: **hablan durante el combate, reaccionan a lo que haces y transforman el escenario**.

Hoy nuestro código en `002_OracleState.rb` y `005_BattleUI_Telemetry.rb` solo imprime mensajes técnicos del sistema (`[VISOR] ...`, `[ORÁCULO] ...`), dejando huérfanos todos los ganchos dramáticos ya escritos en `ACT1_SCRIPT.md` (§K-02, §U-07, §N-06).

### 4.1 Arquitectura mínima recomendada (`008_BossCinematics.rb`, ~120 líneas)

No hace falta instalar un megaplugin externo pesado: basta una tabla declarativa por clave `[trainer_type, trainer_name, version]` que enganche 5 disparadores ya existentes en `ProtocoloCero::OracleTracker` y `Battle`:
1. `:on_battle_start` — Frase de apertura + efecto de arena/terreno inicial.
2. `:on_confidence_below_40` — Reacción cuando el jefe pierde la certeza de ORÁCULO.
3. `:on_first_desync` — Quiebro emocional/mecánico al primer DESFASE (puede alterar el terreno/clima o disparar un cambio de fase).
4. `:on_ace_sent_out` — Al salir el último Pokémon del jefe (subida de tensión / cambio de BGM opcional).
5. `:on_player_loss` — Línea personalizada cuando el combate es `canLose` o de reintento.

### 4.2 Diseño cinematográfico de los 5 Jefes Clave

#### 1. Kael Vance (*Combates v0 Callejón, v1 Plaza SYNAPSE, v2 Fundición y Semifinal Estadio Cero*)
- **Restauración obligatoria de identidad:** Devolverle **Riolu → Lucario** como Pokémon firma en TODAS sus versiones (ver Gap #1), manteniendo `Porygon/Porygon2` como su herramienta de análisis SYNAPSE.
- **Diálogos mid-battle reactivos:**
  - *Apertura (v0):* «Probabilidad de que repitas tu ataque más fuerte: 74 %. Te leo desde que teníamos doce años, \PN.»
  - *Confianza ≤ 40 % (v1):* «¿Por qué parpadea el margen…? No, no es el visor. Eres tú.»
  - *Primer DESFASE (v1):* «¡Ghh—! Dos turnos en blanco… Es la primera vez en un año que oigo mi propia cabeza.»
  - *Al sacar a Lucario (v2/Semifinal):* «Su aura no coincide con los números de v4. Vamos, \PN… enséñame qué estoy olvidando.»
- **Mecánica de Semifinal (cierre Acto II):** Cuando el jugador provoca el **2º DESFASE** en el Estadio Cero, **ORÁCULO congela remotamente el combate** (evento narrativo real en medio de la pelea: pantalla gris + mensaje `[ORÁCULO] ANOMALÍA CRÍTICA DETECTADA. SESIÓN SUSPENDIDA POR PROTOCOLO DE SEGURIDAD`), cortando el duelo antes del golpe final. Impacto emocional puro estilo final de acto de *Ópalo* / *Z*.

#### 2. Bruno «Mandíbula» Kessler (*Final de la Copa Cortocircuito — Acto I*)
- **Regla especial de arena — «Chip Pirata Inestable» (`SW_BATALLA_CHIP_PIRATA`):**
  - Empieza con `ORÁCULO activo` (Confianza 50 %), simulando su ventaja tramposa en un torneo analógico.
  - **Al disparar el 1er DESFASE:** En vez de un Desfase normal de 2 turnos, ocurre una **Sobrecarga de Feedback**:
    - *Bruno:* «¡Arde! ¡Quema en la sien! ¡Quitádmelo!»
    - *Don Rufino (árbitro):* «¡El chip se ha frito! ¡Si sigues, peleas a pelo, Kessler!»
    - **Cambio mecánico real:** `oracle_tracker` se desactiva para el resto del combate (ya no hay predicción ni telemetría), pero su as (**Mightyena** o **Honchkrow NV**) recibe un impulso temático de desesperación (`+1 Ataque` — «Desesperación de Barrio»). El jugador siente que *su jugada* rompió físicamente el implante pirata.

#### 3. Nadia Voss (*Líder 1 — Estadio Nodo-7, Eléctrico / Acero*)
- **Regla de arena — «Red de Racks Energizados»:**
  - En Maker Studio: `setBattleRule("terrain", :Electric)` + `setBattleRule("setStyle")` (en Modo Experto).
  - **Interacción con DESFASE:** Mientras ORÁCULO tiene Alta Confianza, el Campo Eléctrico potencia su `Volt Switch` / `Thunderbolt` y protege de sueño. **Cuando provocas DESFASE**, los servidores del estadio sufren un microapagón y **el Campo Eléctrico se apaga inmediatamente** durante los 2 turnos de desfase (`battle.pbStartTerrain(nil, :None)`), abriendo una ventana táctica brutal para golpear o dormir a su `Magneton`.
- **Diálogos mid-battle reactivos:**
  - *Turno 1:* «Voltorb, Pantalla de Luz. Probabilidad de que ataques de frente: 71 %.»
  - *Confianza ≤ 40 %:* «El modelo diverge… 38 %… 31 %. ¿Qué clase de datos estás metiendo?»
  - *1er DESFASE (se apagan las luces del estadio):* «…Silencio. Dos turnos de silencio. No recordaba cuánto asusta no saber el siguiente paso.»
  - *Al sacar su as (`Magneton`):* «Bien. Si los números no bastan, te enseñaré por qué llegué a Líder antes de que existiera v3.»

#### 4. Mateo Cinder (*Líder 2 — Fundición Cinder, Fuego / Tierra*)
- **Regla de arena — «Alto Horno Automatizado»:**
  - Inicia con `setBattleRule("weather", :Sun)` (reforzado por `Torkoal` `Drought` + `Heat Rock`) y temperatura extrema que beneficia a su hiper-ofensiva (`Arcanine`, `Krookodile`, `Excadrill` y el propuesto `Weezing NV`).
  - **Interacción con DESFASE — «Aspersores de Emergencia»:** Al provocar **DESFASE**, el fallo de control térmico dispara automáticamente los aspersores industriales de la fundición: **el Sol se despeja** (`:None`) durante 2 turnos y reduce 1 nivel la Velocidad del rival activo (vapor denso). Así el jugador NO queda obligado a traer un equipo mono-Agua: cualquier equipo táctico que genere Entropía puede apagarle el horno.
- **Diálogos mid-battle reactivos:**
  - *Apertura:* «Veinte años aquí abajo. ORÁCULO salvó a media cuadrilla y echó a la otra media. Aguanta el calor y hablaremos.»
  - *1er DESFASE (aspersores):* «¡Ja! Has saltado los sensores de seguridad del horno. Hacía años que nadie me mojaba la arena.»
  - *Al sacar a `Arcanine`:* «Si caes ahora, nadie te culpará. Si aguantas esto… tendré que escuchar lo que dices.»

#### 5. Julian Aster (*Campeón Algorítmico — Estadio Cero, Final de Campaña*)
- **Estructura de Jefe Final en 2 Fases (homenaje elevado a los clímax de *Titán*, *Ópalo* y *Z*):**
  - **Fase I — «Axioma» (Confianza inicial 98 %):** Equipo perfectamente balanceado (6 Pokémon, 31 IVs, objetos tier S). Música en compás 4/4 mecánico, frío y metronómico. Cada DESFASE desconecta uno de los 3 enlaces corticales del avatar (`DESFASE 1/3`, `2/3`, `3/3`), con diálogo creciente de Julian intentando abrirse paso a través de la voz sintética de ORÁCULO:
    - *Desfase 1:* «`[ORÁCULO]` Desviación tolerada. *(voz humana quebrada)* …Sigue. Un poco más.»
    - *Desfase 2:* «`[ORÁCULO]` Redirigiendo carga neuronal. *(Julian)* Llevo veinte años sin perder un turno. Por favor…»
  - **Fase II — «Factor Humano» (tras el 3er DESFASE o al quedar 2 Pokémon):** El enlace cortical se rompe por completo (`oracle_tracker` cae a 0 % permanente). **Cambia la pista musical** a una versión emocional con guitarra/piano sin cuantizar. Sus 2 últimos Pokémon recuperan el aliento (cura parcial única o aura de voluntad sin algoritmo) y Julian combate **por pura intuición humana**, con `SkillLevel 100` pero sin ventajas artificiales de telemetría:
    - *Julian:* «Ya no me dice qué hacer. Por primera vez desde 2068… este movimiento es mío. ¡Ven con todo, \PN!»

### 4.3 Dos Combates Dobles con Compañero (`pbRegisterPartner`) — El sello emocional de Lostie

Los combates 2 vs. 2 junto a un personaje al que le tienes cariño son algunos de los picos más recordados de *Ópalo* y *Z*, y **La Base de Sky ya soporta nativamente `pbRegisterPartner(trainer_type, name, version)`**:

1. **Ari + Sora Kuroda vs. Auditores de Contención SYNAPSE** *(Puente entre Acto I y Acto II — rescate en los Conductos / salida de Nodo-7 si aceptaste los datos de Nadia en `D3`, o redada contra el Taller):*
   - Sora lucha a tu lado con **Absol (`:IMPREDECIBLE`)**, **Rotom (`:INTERFERENCIA`)** y un 3er Pokémon del taller.
   - **Valor mecánico + emocional:** El jugador experimenta por primera vez un combate doble contra ORÁCULO donde Sora inyecta Entropía contigo (`Interferencia` + tu `Jugada Ciega` potenciada ×1.5 en el mismo turno!). Refuerza la relación mentora-aprendiz jugando, no solo leyendo texto.
2. **Ari + Kael Vance vs. Unidad Autónoma de Seguridad del Núcleo** *(Clímax del Acto III — descenso bajo Estadio Cero):*
   - Si en `D9` ayudas a Kael a romper el bucle de ORÁCULO v4, Kael se arranca el visor y se une a ti con **Lucario**, **Porygon2** y **Magnezone**.
   - **Valor narrativo:** El rival que en el Acto I te decía *«Te leo desde que tenías doce»* ahora combate sin números cubriéndote el flanco. Diálogo mid-battle al primer DESFASE conjunto: *«No tengo ni idea de qué vas a hacer ahora, \PN. Y por primera vez no me importa.»*

---

## 5. Auditoría Crítica de Nuestro Repo Actual (Top 10 Gaps + Plan P0 / P1 / P2)

A continuación se listan con **honestidad brutal** las 10 debilidades reales detectadas al cruzar todos los documentos de diseño con los archivos PBS y el plugin Ruby actuales.

### 5.1 Matriz de los Top 10 Gaps Reales

| Prioridad | # | Gap / Contradicción Detectada | Evidencia Exacta en el Repo | Impacto si no se corrige |
| :---: | :---: | :--- | :--- | :--- |
| **P0** | **1** | **Doble canon del Acto I (guion vs. mapas/PBS):** dos versiones incompatibles de rivales, arena, niveles, Pokémon firma y premios. | `ACT1_SCRIPT.md` (El Pozo, Don Rufino, Tuerca/Lena/**Bruno Kessler** con chip pirata, Kael con **Riolu L6**, Sora tutorial **Sentret L5**, Nadia **L12–14** da MT `:CORTACIRCUITO`) **vs.** `MAP_BLUEPRINTS_ACT1.md` + `BALANCE_AND_PROGRESSION.md` + `PBS/trainers_protocolo_cero.txt` (Arena «El Relé», **Dante/Vera/Kira**, Bruno NO existe, Kael tiene **Porygon/Magnemite L8–9** sin Riolu, **Sora tiene el Riolu L15**, Nadia **L20–22** da `:INTERFERENCIA`). Además `GDD.md` §8 dice I1: 11–15 / I2: 16–21. | **Crítico:** al empezar a montar eventos en Maker Studio el 3 de enero habrá contradicciones en cada mapa, se pierde la decisión `D2` (Bruno) y se rompe el arco de Kael/Riolu de `CHARACTERS_AND_FACTIONS.md` L26. |
| **P0** | **2** | **Colisiones graves de nombres y género de personajes.** | `PBS/trainers_protocolo_cero.txt`: `[ANALISTA_SYNAPSE,Lia]` (L97) usa el nombre de **Lía Moreau**, la hija muerta de Elena Moreau (`WORLD_LORE.md` L14)! Y `[CORREDOR_ANALOGICO,Dante]` (L19) colisiona con **Dante Okoro** (Líder 4, `CHARACTERS_AND_FACTIONS.md` L103). Además `PBS/items_protocolo_cero.txt` L53 dice **«Comisionada Orduña»**, cuando en `ACT1_SCRIPT.md` L481 es **Inspector Ismael Orduña**. | Ruptura de inmersión inmediata y confusión de nombres únicos en la historia principal. |
| **P0** | **3** | **Dos tablas de Switches/Variables y objetos invertidos entre diseño y código.** | `MAP_BLUEPRINTS_ACT1.md` §2 usa `Switches 101–113` / `Vars 101–104` para los mismos hitos que `ACT1_SCRIPT.md` §0 mapea en `Switches 201–233` / `Vars 201–220` (`SW 102` vs `SW 206`, `VAR 102` vs `VAR 207`). Y los objetos están cruzados: `GDD.md` §5.4/§10 describe `Inhibidor` y `Chip` como usables en batalla y `Batería Estática` como equipada; `items_protocolo_cero.txt` y `004_CustomEffects.rb` implementan exactamente al revés (`BATERIAESTATICA` usable, `INHIBIDORSENAL` y `CHIPRUIDO` equipados). | Bugs de progresión en eventos y tutoriales/diálogos mintiendo al jugador sobre qué hace cada objeto. |
| **P0** | **4** | **Desalineación mecánica entre `GDD.md` §5 y el plugin Ruby (`001`–`005`).** | `GDD.md` §5 especifica umbrales `40/70`, daño DESFASE `×1.3`, Contramedida `−25 %` daño, tope `+25 Ent/turno`, modo *Impulso* en combates sin ORÁCULO (§5.7) y telegrafía sobre el botón de ataque (§5.8). `001_Config.rb`–`005_BattleUI_Telemetry.rb` implementan umbrales `25/60`, daño DESFASE `×1.15`, `+10 %` daño/precisión rival en Alta Confianza, sin Contramedida, sin Impulso, sin telegrafía y sin leer `SW_BATALLA_TUTORIAL` (231) ni `SW_BATALLA_CHIP_PIRATA` (232). | Confusión entre diseñadores, programadores y testers; promesas del GDD que el jugador no ve en pantalla. |
| **P1** | **5** | **Cero Formas Regionales en PBS y mecánica «Descarte» sin implementar en plugin.** | No existe `PBS/pokemon_forms_protocolo_cero.txt` ni los sprites de variantes, y el hook de salvajes «Descartados» (`ENCOUNTERS_ACT1_SPEC.md` §4.2) es solo un snippet en un `.md`, no un archivo activo en `Plugins/ProtocoloCero/`. | Falta el mayor gancho visual y coleccionable de la escuela Eric Lostie (*Ópalo* / *Z*) en los primeros 30 minutos. |
| **P1** | **6** | **Sin sistema de diálogos mid-battle reactivos ni combates dobles con compañero.** | `ACT1_SCRIPT.md` incluye 15+ líneas mid-battle para Sora, Kael, Bruno y Nadia, pero `002_OracleState.rb` solo llama a mensajes genéricos de `ProtocoloCero::Telemetry`. Ningún combate de `ACT1_SCRIPT.md` ni `MAP_BLUEPRINTS_ACT1.md` usa `pbRegisterPartner`. | Los combates jefe se sienten mucho más fríos y mecánicos de lo que promete el guion. |
| **P1** | **7** | **Selector de Dificultad, Level Cap y evolución de `Timburr` ausentes del flujo jugable del Acto I.** | `GDD.md` §11.5 promete 3 dificultades y §8 Level Cap, pero `ACT1_SCRIPT.md` `P-02` no incluye selector al empezar partida. `BALANCE_AND_PROGRESSION.md` L74 menciona un objeto/enlace para evolucionar `Gurdurr → Conkeldurr`, pero no existe ni en `items_protocolo_cero.txt` ni en el Taller de Sora (`[081]`). | Si el jugador elige a `Timburr` queda bloqueado en `Gurdurr`, incumpliendo el estándar QOL mínimo de *Añil*/*Ópalo*. |
| **P1** | **8** | **Vacío de misiones secundarias y exceso de solemnidad plana en el Acto I.** | `ACT1_SCRIPT.md` solo tiene 1 recado trivial (paquete a Tendero Pau por 300 Cr. y 3 Pociones). Muchos NPCs del Subsuelo y Plaza SYNAPSE repiten el mismo registro melancólico sin contraste satírico ni humor seco con mordiente. | Barrio Remache y Plaza SYNAPSE corren el riesgo de sentirse decorados pasivos en vez de un mundo vivo estilo *Z* / *Ópalo*. |
| **P2** | **9** | **Riesgo crítico de fatiga de producción (alcance «8 Gimnasios + 12 Decisiones + 5 Finales»).** | `GDD.md` proyecta 8 Líderes, 14+ zonas, 12 decisiones mayores y 5 finales (25–50 h), pero hoy solo existen equipos PBS para Nadia (L1), Mateo (L2), Valen y Elena; L3–L8 y Julian Aster son párrafos sin mapas ni equipos. | El 90 % de los fangames ambiciosos mueren entre la Medalla 3 y la 5 por desgaste. Sin estrategia episódica o recorte inteligente, el proyecto peligra. |
| **P2** | **10** | **Cabo suelto narrativo central («Susurro») y progresión del Visor Nv. 2/3 sin diseño técnico.** | `CHARACTERS_AND_FACTIONS.md` L161 deja la identidad de **Susurro** (líder de Ruido Blanco) como *«por decidir»*. `GDD.md` §5.9 define mejoras del Visor Analógico Nv. 2 y Nv. 3 (y `BALANCE_AND_PROGRESSION.md` L105 las promete tras Nadia), pero no existe variable de nivel de Visor ni efecto en `002_OracleState.rb`. | Imposible plantar pistas tempranas (foreshadowing) en el Acto I si no se sabe quién es Susurro, y el Taller de Sora pierde su bucle de mejora prometido. |

---

### 5.2 Plan de Acción Priorizado (10 mejoras exactas en orden de ejecución)

#### Fase P0 — Limpieza de Canon (Antes de levantar eventos en Maker Studio)
1. **Declarar una única fuente de verdad para el Acto I (reconciliar `ACT1_SCRIPT.md`, `MAP_BLUEPRINTS_ACT1.md` y `trainers_protocolo_cero.txt`):**
   - **Curva de niveles ganadora:** Consolidar la curva de `BALANCE_AND_PROGRESSION.md` (**Nadia Nv. 20–22, Mateo Nv. 33–35, Elena Nv. 60–64**), porque encaja con `encounters_protocolo_cero.txt`, permite evoluciones tempranas satisfactorias y se alinea con la dificultad táctica ~7.8/10 de *Ópalo*. Actualizar `GDD.md` §8 y los niveles de `ACT1_SCRIPT.md` a esa curva.
   - **Narrativa ganadora:** Conservar el nombre **Copa Cortocircuito** (en Arena «El Pozo» o «El Relé», elegir uno solo), **Don Rufino**, **Bruno «Mandíbula» Kessler** como jefe final de la Copa (añadir `[CORREDOR_ANALOGICO,Bruno]` a `trainers_protocolo_cero.txt` en Nv. 12–13 con chip pirata para salvar la decisión `D2`!) y devolver **Riolu** a **Kael** (sustituir el `Riolu` de Sora por un `Houndour` o `Scraggy` analógico).
2. **Eliminar las 3 colisiones de identidad en PBS:**
   - Renombrar `[ANALISTA_SYNAPSE,Lia]` → `Nora` (o `Celia`) en `trainers_protocolo_cero.txt` y `MAP_BLUEPRINTS_ACT1.md`.
   - Renombrar `[CORREDOR_ANALOGICO,Dante]` → `Tuerca` (recuperando al mecánico de `ACT1_SCRIPT.md` y liberando el nombre de Dante Okoro).
   - Corregir `«Comisionada Orduña»` → `«Inspector Ismael Orduña»` en `items_protocolo_cero.txt` L53.
3. **Consolidar una sola Tabla Maestra de Switches/Variables y sincronizar los 3 objetos:**
   - Adoptar un único bloque (recomendado: `201–260` para historia/decisiones/reputación y eliminar los duplicados `101–113` de `MAP_BLUEPRINTS_ACT1.md`, dejando `120–129` para el plugin).
   - Adoptar como canónica la implementación ya testeada en `items_protocolo_cero.txt` y `004_CustomEffects.rb` (`:BATERIAESTATICA` = usable en combate; `:INHIBIDORSENAL` y `:CHIPRUIDO` = equipados) y actualizar `GDD.md` §5.4/§10 y `ACT1_SCRIPT.md` §U-06 (Zeta te regala una `:BATERIAESTATICA` antes de Bruno, no un Inhibidor).
4. **Alinear `GDD.md` §5 con el plugin real (y documentar qué queda para Fase 2):**
   - Actualizar `GDD.md` §5 a las constantes ya validadas y testeadas en `001_Config.rb` (`25/60`, `×1.15`, `+10 %` Alta Confianza, deltas reales) para que documentación y código digan exactamente lo mismo.
   - Marcar explícitamente `Impulso fuera de ORÁCULO` y `Telegrafía sobre botón de movimiento` como mejoras P2 post-demo, mientras se prioriza soportar `SW_BATALLA_CHIP_PIRATA` (232) para el clímax de Bruno.

#### Fase P1 — «Factor Eric Lostie» (Demo Jugable del Acto I)
5. **Añadir las primeras 4 Formas Neo-Vértex del Acto I en PBS + activar `WildDescartes`:**
   - Crear `PBS/pokemon_forms_protocolo_cero.txt` con las 4 variantes del Acto I (**Murkrow/Honchkrow NV**, **Trubbish/Garbodor NV**, **Noibat/Noivern NV** y **Bronzor/Bronzong NV**), integrarlas en `encounters_protocolo_cero.txt` y mover el snippet de `ENCOUNTERS_ACT1_SPEC.md` §4.2 a un archivo activo en `Plugins/ProtocoloCero/` con preservación de `:ANTITELEMETRIA`/`:IMPREDECIBLE` al evolucionar.
6. **Implementar `008_BossCinematics.rb` (Diálogos mid-battle + reglas de arena de Nadia/Bruno):**
   - Activar las líneas reactivas de Sora, Kael, Bruno y Nadia ya escritas en `ACT1_SCRIPT.md`, la sobrecarga del chip pirata de Bruno y el apagón del Campo Eléctrico en Nodo-7 durante DESFASE.
7. **Cerrar el pulido QOL de inicio y evoluciones:**
   - Integrar el selector de dificultad (`Historia` / `Estándar` / `Experto Analógico` con Level Cap) en la escena `P-02` de `ACT1_SCRIPT.md` y en el taller de Sora (permitiendo cambiarlo después como en *Añil*).
   - Añadir el objeto `:CABLEENLACE` («Cable Enlace Analógico») en `items_protocolo_cero.txt` y una ruta de evolución alternativa para `Gurdurr → Conkeldurr` (y resto de evoluciones por intercambio) para que ningún starter ni captura quede atrapado.
8. **Inyectar las 5 Misiones Secundarias + pasada de «Mordacidad Social» en NPCs del Acto I:**
   - Conectar las 5 secundarias de la Sección 3 a `ProtocoloCero::QuestLog` en `[080]`, `[082]`, `[083]`, `[086]` y `[087]`.
   - Hacer una pasada de pulido de diálogos ambientales en `[080]` y `[084]` añadiendo carteles corporativos irónicos de SYNAPSE, jerga viva en El Pozo y personalidad más marcada en Orduña, Rufino y Rosario.

#### Fase P2 — Blindaje de Campaña (Actos II y III)
9. **Adoptar lanzamiento episódico oficial y auditar el número de Líderes:**
   - Publicar **Acto I (Demo / Episodio 1: «Analógico»)** completamente pulido (con las 4 formas NV, 5 secundarias, Kael, Bruno, Sora y Nadia) antes de producir mapas del Acto II — exactamente como Eric Lostie consolidó comunidad con las betas de *Ópalo* y *Z*.
   - **Decisión estratégica recomendada para Acto II–III:** evaluar seriamente reducir el Circuito Oficial de **8 Gimnasios** a **6 Nodos de Circuito inolvidables** (fusionando o convirtiendo en mini-arcos opcionales a dos líderes menos diferenciados, manteniendo intactos a Nadia, Mateo, Ilse, Yui, Viktor, Camila/Idris + Semifinal Kael + Elena + Julian Aster). Seis jefes con la calidad de *Pokémon Z* destruyen en valoración a ocho gimnasios con relleno.
10. **Fijar la identidad de «Susurro» y el sistema del Visor Nv. 2 / Nv. 3:**
    - Cerrar hoy la decisión de `CHARACTERS_AND_FACTIONS.md` L161: **recomendación de diseño → «Susurro» es un fragmento divergente del propio ORÁCULO v1 que Sora dejó sin borrar en 2059**, ayudado logísticamente por el Dr. Aurelio Quint. Esto eleva la narrativa al nivel de giro de *Ópalo*/*Z*, conecta directamente con el pasado de Sora/Elena y permite sembrar pistas desde la Misión #2 (*Frecuencia 7.3*) en el Acto I.
    - Añadir una variable `$game_variables` para el nivel del Visor Analógico (Nv. 1 / 2 / 3) con efecto real en `002_OracleState.rb` (p. ej. Nv. 2 = +15 % Entropía en disrupción; Nv. 3 = −10 % Confianza inicial rival) para dar peso real al taller de Sora a mitad de campaña.

---

*Fin de `ERIC_LOSTIE_DESIGN_AUDIT.md` — listo para ejecución P0 antes de la sesión de Maker Studio.*
