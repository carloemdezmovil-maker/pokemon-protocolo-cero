# POKÉMON: PROTOCOLO CERO — Biblia Narrativa Maestra y Matriz de Decisiones

> **Versión:** 1.0 Definitiva (Canon Unificado Paldea 2089) · **Clasificación:** Público adulto (+16) · **Idioma:** Español de España  
> **Dirección de Tono:** *Blade Runner 2049* · *Disco Elysium* · *Ghost in the Shell* · *Pokémon Ópalo / Z*  
> **Suite de Guion Vinculada:**  
> - [`00_BIBLIA_NARRATIVA_Y_DECISIONES.md`](00_BIBLIA_NARRATIVA_Y_DECISIONES.md) *(este documento — canon maestro)*  
> - [`01_PROLOGO_Y_ACTO1.md`](01_PROLOGO_Y_ACTO1.md) *(Prólogo en Cabo Remache + Acto I en Ruta 1 y Neo-Mesagosa: `Map100`–`Map109`)*  
> - [`02_ACTO2_CINDER_Y_LEUDAL.md`](02_ACTO2_CINDER_Y_LEUDAL.md) *(Acto II Oeste/Este: Fundición Cinder y Leudal Neón: `Map110`–`Map118`)*  
> - [`03_ACTO2_CRIO_RAIZ_Y_TRIBUNAL.md`](03_ACTO2_CRIO_RAIZ_Y_TRIBUNAL.md) *(Acto II Norte/Centro/Noroeste: Pico Crio, Tribunal y Enclave Raíz: `Map107`–`Map108`, `Map119`–`Map125`)*  
> - [`04_ACTO3_CRATER_CERO_Y_FINALES.md`](04_ACTO3_CRATER_CERO_Y_FINALES.md) *(Acto III, 5 Finales y Postgame: Cráter Cero y Estadio Cero: `Map126`–`Map128`)*  
> **Documentos Técnicos de Referencia:** [`GDD.md`](../design/GDD.md) · [`CHARACTERS_AND_FACTIONS.md`](../design/CHARACTERS_AND_FACTIONS.md) · [`WORLD_LORE.md`](../design/WORLD_LORE.md) · [`ACT1_CANON_ALIGNMENT.md`](../design/ACT1_CANON_ALIGNMENT.md) · [`PALDEA_2089_MASTER_ATLAS.md`](../world/PALDEA_2089_MASTER_ATLAS.md)

---

## 0. Manifiesto del Showrunner (Reglas de Hierro)

1. **Nadie se cree el villano.** En *Protocolo Cero* no existen villanos de dibujo animado ni discursos de dominación mundial. **SYNAPSE Corp.** redujo las lesiones graves de Pokémon y entrenadores en un **87 %**; su argumento es incómodamente sólido. El conflicto real enfrenta dos miedos humanos irreconciliables: el miedo a sufrir una tragedia evitable frente al miedo a vivir una vida previamente calculada por otro.
2. **Cero infantilismo.** Quedan prohibidos los tópicos de «el poder de la amistad», las mascotas cómicas de relleno, los gritos entusiastas artificiales («¡Vamos, compi!») y las resoluciones milagrosas sin coste. Aquí hay facturas médicas, EREs industriales, duelo mal digerido, contratos de deuda, fatiga moral y ternura contenida.
3. **Los Pokémon son sujetos con agencia, no herramientas ni adornos.** No hablan, pero observan, dudan, desobedecen órdenes crueles y rompen modelos estadísticos por lealtad real. Un Pokémon marcado como *Descarte* no es «débil»: es un ser vivo cuyo comportamiento no resulta rentable para una aseguradora.
4. **Sin barra de «bueno o malo».** Las 12 decisiones morales (`D1`–`D12`) no premian la pureza ideológica ni castigan el pragmatismo con sermones. Todas tienen coste material, víctimas colaterales y consecuencias visibles en Paldea 2089.
5. **Coherencia estricta de canon P0.** Se respetan sin excepción las resoluciones de [`ACT1_CANON_ALIGNMENT.md`](../design/ACT1_CANON_ALIGNMENT.md): el corredor opcional del Subsuelo es **Brais** (nunca *Dante*, reservado al Líder 4 **Dante Okoro**); la analista de Neo-Mesagosa es **Clara** (nunca *Lía*, reservado a **Lía Moreau**); el regulador es el **Inspector Ismael Orduña** (masculino); **Kael Vance** conserva su línea firma `Riolu → Lucario`; **Sora Kuroda** usa `Sentret` («Chispa») en el tutorial y `Scraggy / Rotom / Absol` en mentoría.

---

## 1. Cronología Maestra de Paldea (2031–2089)

> El eje dramático de *Protocolo Cero* abarca **treinta y dos años exactos**: desde la tarde en que el techo acústico de Ciudad Brasa se vino abajo sobre una chica de quince años (2057) hasta la noche de lluvia ácida en Cabo Remache en la que Ari enciende un televisor viejo (octubre de 2089).

### 1.1 Antecedentes Corporativos (2031–2056)

| Año | Hito Histórico | Consecuencia Estructural |
| :---: | :--- | :--- |
| **2031** | **Liga Pokémon Unificada.** | Los torneos regionales se integran bajo emisión global y apuestas reguladas. El combate competitivo se convierte en el mayor espectáculo de masas de la península y del mundo. |
| **2044** | **Fundación de SYNAPSE Corp.** | Nace en la Meseta Central como consultora discreta de estadística deportiva y *scouting*. **Elena Moreau** (13 años antes de la tragedia) entra como analista junior; el joven ingeniero **Aurelio Quint** diseña las primeras redes de telemetría biométrica. |
| **2052** | **Lanzamiento de ORÁCULO v1.** | Asistente opcional montado en gafas de lectura lateral. Sugiere probabilidades de cambio y desgaste físico. No predice aún al rival: solo ordena el caos. **Sora Kuroda**, promesa emergente de la Liga, prueba los primeros prototipos junto a su amiga íntima Elena Moreau. |

### 1.2 La Fractura y la Era Algorítmica (2057–2089)

| Año | Evento Canónico | Impacto Humano, Político y Tecnológico |
| :---: | :--- | :--- |
| **Oct. 2057** | **El Accidente de Ciudad Brasa (*Combate 000*).** | Durante un combate oficial de exhibición sin validación preventiva en el antiguo estadio de Ciudad Brasa, **Sora Kuroda** instruye una jugada improvisada fuera de guion —un contraataque encadenado de altísima entropía— frente a su alumna **Lía Moreau (15 años)**, hija única de Elena Moreau. Una descarga cruzada colapsa una viga de contención y la onda expansiva barre la pista y la primera grada: **Lía muere en el acto** y **11 espectadores resultan gravemente heridos**, entre ellos el hermano de **Nadia Voss**, que sobrevive tras meses en coma con secuelas permanentes que marcan para siempre la fe de Nadia en la prevención. El vídeo forense de los últimos 14 segundos queda archivado bajo el código **`Combate 000`**. Elena jura que nunca más morirá nadie por un impulso humano. |
| **2058–2059** | **La Colaboración Rota.** | Consumidas por una culpa distinta, Elena y Sora intentan trabajar juntas un último año. Sora formula la matemática inversa de la desviación humana (**la ecuación de Entropía**) para que ORÁCULO sepa detectar jugadas peligrosas; el **Dr. Aurelio Quint** convierte esa fórmula en arquitectura predictiva. Cuando Elena propone transformar la alerta en **prohibición previa**, Sora rompe con ella y se marcha con una lente v1 rota donde Lía había rayado una dedicatoria. |
| **2060** | **ORÁCULO v2 (Visor Ocular Predictivo).** | Primera generación capaz de anticipar el siguiente movimiento del rival leyendo microexpresiones, pulso y memoria muscular. La Liga lo adopta como «estándar recomendado de seguridad». |
| **2061–2071** | **Reinado de Sora Kuroda.** | Sora gana el campeonato de la Liga clásica sin visor predictivo y lo defiende durante diez años. Es la última gran escuela intuitiva de Paldea; sus combates duran una media de catorce turnos y llenan los estadios hasta la bandera. |
| **2064** | **Ley de Seguridad Predictiva y Artículo 14.** | Presionado por aseguradoras y opinión pública, el Ministerio aprueba la validación obligatoria de ORÁCULO en todo combate oficial. Para acallar a los juristas clásicos —entre ellos un joven juez llamado **Dante Okoro**—, el texto conserva una válvula casi escondida: la **Cláusula de Exención Analógica (Artículo 14)**, que permite obtener Licencia Provisional sin implante si un aspirante demuestra competencia probada ante fedatario público. Nadie cree que vuelva a usarse. |
| **2068** | **ORÁCULO v3 y el Primer Campeón Algorítmico.** | SYNAPSE presenta el implante cortical v3 (predicción + reflejo asistido). **Julian Aster**, prodigio de 23 años convencido de que la simbiosis humano-máquina elevará el deporte a un arte perfecto, se ofrece voluntario. Derrota a la élite en cuatro turnos exactos y se convierte en Campeón invicto desde 2068. |
| **2071** | **Retiro de Sora y Fundación de la Liga Analógica.** | Cuando la validación algorítmica deja de permitir excepciones en primera división, **Sora Kuroda** renuncia al título en rueda de prensa y desaparece hacia el sur. En un astillero oxidado de **Cabo Remache** invierte su antigua lente ORÁCULO v1 —nace el **Visor Analógico**— y sienta las bases de la **Liga Analógica del Subsuelo**, cuyos torneos clandestinos operará más tarde **Don Rufino**. |
| **2074** | **Quiebra y Cesión de la Liga Tradicional.** | Asfixiada por costes de seguros y litigios, la Liga entrega la gestión de estadios, arbitraje y derechos de emisión a SYNAPSE Corp. **Dante Okoro** acepta permanecer como Árbitro Oficial del Circuito para «evitar que el reglamento desaparezca del todo». |
| **2078** | **La Crisis del Aburrimiento.** | El deporte se vuelve un juego resuelto: la media de turnos cae de **14 (2050)** a **4,1 (2078)**; el **92 %** de los resultados coincide con la cuota previa al primer turno. Las audiencias se desploman un **60 %**, cierran 6 de los 9 estadios clásicos y SYNAPSE comienza a rellenar gradas con **audiencias sintéticas** holográficas. |
| **2080** | **Perfilado de Activos y Economía de Descartes.** | SYNAPSE cambia silenciosamente de negocio: ya no vende espectáculo, vende **telemetría**. Cada Pokémon registrado recibe un **Índice de Eficiencia (IE)**. Los ejemplares con comportamiento irregular o baja rentabilidad (`IE < 30` en el circuito general; rendimiento `< 82 %` en plantas industriales como Fundición Cinder) son etiquetados como **`Descarte`** y retirados bajo el eufemismo de «reubicación». En paralelo nacen el **Registro Sombra** (contabilidad real de bajas y liquidaciones) y las bolsas clandestinas donde prospera **Viktor Strand**. |
| **2082** | **Enlace Profundo de Julian Aster.** | Para sostener el cálculo masivo sobre toda la red de Paldea, SYNAPSE traslada el cuerpo físico de Julian Aster a la cámara acristalada del Núcleo bajo **Estadio Cero**. Desde hace **siete años** (2082–2089), el «Campeón» que pisa la cancha blanca es un avatar físico dirigido en tiempo real por su mente enlazada y la matriz central. Julian deja de dormir de verdad y olvida qué significa improvisar. |
| **2083** | **ORÁCULO v4 (*Nudging*) e Incidente Aéreo de Idris Kane.** | Dos grietas irreparables el mismo año:<br>1. **ORÁCULO v4** entra en fase experimental: implante neuro-sináptico que ya no solo predice, sino que **empuja silenciosamente la voluntad** (*nudging*) y pule recuerdos de duda para que el portador sienta la jugada óptima como intuición propia. El **Dr. Aurelio Quint** firma la arquitectura por presión del Consejo y entra en espiral de remordimiento.<br>2. **Accidente Aéreo de la Cordillera (2083):** durante una tormenta en la sierra norte, el piloto de rescate **Idris Kane** obedece un cálculo de ruta predictivo de SYNAPSE con «99,1 % de seguridad». El modelo ignora una cizalladura anómala y su helicóptero se estrella: toda su tripulación muere. Idris rescata la **caja negra**, sube a la **Plataforma Cénit** sobre el Cráter Cero y jura no volver a bajar al mundo que confía en números. |
| **2086** | **El Informe Enterrado y el Cierre del Estadio Municipal.** | La **Comisión de Regulación** redacta un informe devastador sobre los Descartes y los sesgos de v4; SYNAPSE lo entierra mediante una «donación de infraestructura» que compra la voluntad de la cúpula reguladora (solo funcionarios menores como el **Inspector Ismael Orduña** conservan copia). Ese mismo año cierra el antiguo Estadio Municipal para reconvertirse en **Estadio Cero**: el **padre de Ari**, técnico de mantenimiento de estadios, desaparece tras denunciar irregularidades y deja tras de sí una deuda de licencia impagable (48.200 Cr.) y una lente v1 sin cristal. **Tía Rosario** acoge a Ari en el altillo sobre su puesto de fideos en Cabo Remache. |
| **2087** | **Nacimiento de Ruido Blanco y «Susurro».** | Aterrado ante la posibilidad de que una auditoría futura le siente en el banquillo como coautor de ORÁCULO v4 —y genuinamente asqueado por el *nudging* en menores—, el **Dr. Aurelio Quint** crea una red clandestina bajo el alias de voz modulada **«Susurro»** en la **Frecuencia 7.3**. Filtra datos reales de SYNAPSE mientras purga discretamente los registros donde aparece su propia firma. Entre sus primeros reclutas está una adolescente brillante e impulsiva de 14 años: **Zelia «Zeta» Torres**. |
| **2088** | **El Contrato de Kael Vance.** | La enfermedad pulmonar degenerativa de **Mina Vance** (10 años) empeora por la humedad ácida del puerto. El seguro público del Subsuelo rechaza el tratamiento biológico. SYNAPSE ofrece a **Kael Vance** (17 años, mejor amigo de infancia de Ari y talento nato) cobertura médica vitalicia para Mina y beca en la Academia ORÁCULO a cambio de portar el implante **ORÁCULO v4** y convertirse en Embajador del Circuito. Kael firma sin mirar atrás y se muda a Neo-Mesagosa. |
| **Oct. 2089** | **Inicio de *Pokémon: Protocolo Cero*.** | Noche cerrada y lluvia ácida en **Cabo Remache (`Map100`–`Map101`)**. **Ari (17 años)** trabaja repartiendo piezas entre talleres para sobrevivir. En la pantalla CRT de su cuarto, Julian Aster gana otra final al 99,8 % de predicción ante cuarenta mil asientos en silencio. Al amanecer llega el censo de drones, vuelve Kael con chaqueta gris perla y el Taller de Sora abre su puerta tras el contenedor nueve. |

---

## 2. Estructura Completa de la Historia y Escaleta de los 29 Mapas

### 2.1 Arquitectura Macro-Narrativa y Armonización de Campaña

*Pokémon: Protocolo Cero* se articula en **Prólogo + 3 Actos + 5 Finales + Postgame** sobre los **29 mapas exactos de Paldea 2089 (`Map100`–`Map128`)**.

```mermaid
flowchart TD
  P["PRÓLOGO · Cabo Remache (Map100-103) — D1a Lite · D1b Rosario · Inicial · Kael #1"]
  A1["ACTO I · Ruta 1 y Neo-Mesagosa (Map104-109) — Copa (D2) · Orduña · L1 Nadia (D3) · Elena"]
  A2A["ACTO II-A · Fundición Cinder (Map110-113) — Descartes · Kael #3 · L2 Mateo (D4)"]
  A2B["ACTO II-B · Pico Crio (Map119-122) — Dr. Quint · L3 Ilse · Archivo 9 (D5)"]
  A2C["ACTO II-C · Tribunal en Neo-Mesagosa (Map107-108) — Oferta Elena (D6) · L4 Dante (D7)"]
  A2D["ACTO II-D · Leudal Neón (Map114-118) — L5 Yui · L6 Viktor · Registro Sombra (D8)"]
  A2E["ACTO II-E · Enclave Raíz (Map123-125) — Confesión Sora (2057) · L7 Camila"]
  A3["ACTO III · Cráter Cero y Estadio Cero (Map126-128) — L8 Idris · Quint · Kael D9 · Elena D10 · Julian D12 · Núcleo D11"]
  FIN["5 FINALES + POSTGAME — Apagón · Reforma · Libre Albedrío · Contrato · Cicatriz"]

  P --> A1 --> A2A --> A2B --> A2C --> A2D --> A2E --> A3 --> FIN
```

> **Nota de Diseño (Orden Canónico de 8 Líderes sobre los 29 Mapas):**  
> La topología *hub-and-spoke* de Paldea 2089 (con **Neo-Mesagosa `Map105`** como nudo central y el **Ferry Costero `Map103` ↔ `Map115`** como enlace marítimo) permite alojar a los **8 Líderes canónicos** sin crear mapas fuera del rango `Map100`–`Map128`. Los tres líderes adicionales al esquema reducido del atlas inicial se integran de manera orgánica en interiores ya construidos: **Dante Okoro (L4)** preside la Sala del Tribunal habilitada en **`Map108` / `Map107`** en el regreso a la capital a mitad del Acto II; **Viktor Strand (L6)** opera su mesa de apuestas de telemetría en **`Map117` Cyber-Café & Salón Recreativo** (conectado a su red de `Map109`); e **Idris Kane (L8)** custodia la Plataforma Cénit en lo alto de **`Map126` Acceso al Cráter Cero**. En jugabilidad, el Acto II puede abrirse con cierta libertad de desplazamiento, pero la escaleta canónica de progresión de niveles y desbloqueo de tramas sigue estrictamente el orden **L1 → L8** abajo fijado.

### 2.2 Los 8 Líderes Canónicos y su Pregunta Moral

| # | Líder | Insignia | Tipo | Nivel | Mapa Exacto | Forma de Rendirse al Algoritmo |
| :-: | :--- | :--- | :--- | :---: | :--- | :--- |
| **1** | **Nadia Voss** | **Nodo** | Eléctrico / Acero | 20–22 | `Map108` Estadio Oficial de Neo-Mesagosa | **Eficiencia compasiva:** cree que calcular evita tragedias como la de su hermano. |
| **2** | **Mateo Cinder** | **Fundición** | Fuego / Tierra | 25–35* | `Map112` Estadio de la Forja (`Map111`) | **Supervivencia salarial:** tolera el despido de media planta para salvar el pan de la otra mitad. |
| **3** | **Ilse Havel** | **Criogénesis** | Hielo / Agua | 30–38* | `Map121` Cámara Criogénica (`Map120`) | **Conservación por miedo:** congela vidas descartadas para que no sufran ni mueran. |
| **4** | **Dante Okoro** | **Veredicto** | Normal / Lucha | 35–42* | `Map108` Tribunal / `Map107` Torre SYNAPSE | **Fetichismo de la ley:** se aferra a un reglamento comprado porque teme el caos sin reglas. |
| **5** | **Yui Amano** | **Espejismo** | Psíquico / Hada | 40–45 | `Map116` Estudio Holográfico (`Map115`) | **Fama guionizada:** cede su voz y personalidad para seguir siendo amada por millones. |
| **6** | **Viktor Strand** | **Mercado** | Veneno / Siniestro | 45–48 | `Map117` Cyber-Café & Salón (`Map115` / `Map109`) | **Cinismo financiero:** convierte vidas y derrotas en activos para no ser nunca la víctima. |
| **7** | **Camila Reyes-Ortega** | **Genoma** | Bicho / Planta | 50–55 | `Map125` Invernadero del Consejo (`Map124`) | **Ciencia sin consentimiento:** extirpa el dolor biológico por decreto para «mejorar» la naturaleza. |
| **8** | **Idris Kane** | **Cénit** | Dragón / Volador | 55–58 | `Map126` Acceso al Cráter Cero (Plataforma Cénit) | **Distancia emocional:** se aísla en las alturas desde 2083 para no volver a perder a nadie. |
| **—** | **Elena Moreau** | *Directora* | Precisión / Mixto | 60–65 | `Map127` Cráter Cero — Núcleo de ORÁCULO | **Control por duelo:** sacrifica el libre albedrío de una región para enterrar el recuerdo de 2057. |
| **—** | **Julian Aster** | *Campeón* | Mixto (2 fases) | 64–68 | `Map128` Estadio Cero | **Disolución de identidad:** se funde con la máquina y ya solo puede pedir ser derrotado. |

*\*Nota de calibración de niveles: las bandas inferiores (`Mateo 25–28`, `Ilse 30–33`, `Dante 35–38`) reflejan la progresión continua de 8 medallas de guion; las superiores (`Mateo 33–35`, `Ilse 49–52`) corresponden al escalado extendido del vertical slice / PBS actual (`BALANCE_AND_PROGRESSION.md`). El balance final unificará la curva sin alterar ni una sola línea de texto.*

---

### 2.3 Escaleta Escena a Escena (Conexión Exacta con `Map100`–`Map128`)

#### PRÓLOGO — «ESTÁTICA EN EL PUERTO» *(Cabo Remache · `Map100`–`Map103`)*
- **Escena 0.1 — Despertar bajo lluvia ácida (`Map101` Casa de Ari):**
  Lluvia contra la chapa del altillo. El televisor CRT emite la final del Circuito Oficial: **Julian Aster** vence con **99,8 %** de predicción ante cuarenta mil asistentes mudos. Nota familiar sobre la desaparición del padre (2086) y la deuda de 48.200 Cr. Llamada breve de **Kael Vance** avisando de que baja al puerto y mencionando la medicación de **Mina**. Selección de aspecto, nombre (por defecto **Ari**) y dificultad.
- **Escena 0.2 — El censo y el puesto de fideos (`Map100` Cabo Remache & `Map103` Terminal Portuaria):**
  Recorrido por el muelle salino y la aduana de `Map103` (donde los arcos escáner marcan a Ari como «sin perfil»). En la plaza del puerto, un agente comercial y un dron censal SYNAPSE abordan a Ari ofreciendo el implante/lentilla gratuito **ORÁCULO Lite** → **Decisión `D1a`** (Aceptar —abre ruta *Cicatriz* si no se extirpa— vs. Rechazar). Acto seguido, en el puesto de fideos / clínica clandestina de **Tía Rosario**, una patrulla de drones detecta actividad sanitaria no registrada → **Decisión `D1b`** (Proteger a Rosario desviando el escáner/asumiendo el choque vs. cooperar/delatar la clínica sin licencia).
- **Escena 0.3 — La jaula Faraday (`Map102` Taller Analógico de Sora):**
  Ari cruza la puerta protegida tras el contenedor nueve. Primer gran encuentro con **Sora Kuroda**. Si Ari aceptó el `ORÁCULO Lite` en `D1a`, Sora ofrece extirpárselo con pinzas (dejando una cicatriz cosmética) o dejarlo puesto bajo advertencia. Sora entrega uno de tres Pokémon descartados por el circuito (**Houndour**, **Timburr** o **Zorua**, cada uno con escena de vínculo y trauma propio) y coloca en el ojo de Ari el **Visor Analógico Nv.1** (una lente v1 invertida con una muesca vieja). Combate tutorial de Entropía y DESFASE contra Sora y su `Sentret` («Chispa»).
- **Escena 0.4 — El amigo de gris perla (`Map100` Callejón Norte del Muelle):**
  Antes de tomar la salida hacia Ruta 1, **Kael Vance** espera bajo la lluvia con chaqueta SYNAPSE y visor v4 en la sien derecha. Duelo Rival #1 (`Porygon` Nv.8, `Riolu` Nv.9; tutorial real con ORÁCULO activo). Diálogo adulto y contenido: Kael no se vendió por vanidad, sino por las inhalaciones nocturnas de Mina. Una videollamada holográfica de **Mina** (11 años, tos suave, sonrisa limpia) corta la tensión y recuerda a Ari qué está en juego.

#### ACTO I — «ANALÓGICO» *(Ruta 1 y Neo-Mesagosa · `Map104`–`Map109`)*
- **Escena 1.1 — Autovía rota (`Map104` Ruta 1 — Autovía Solar Caída):**
  Asfalto agrietado, placas solares chisporroteando bajo lluvia ácida y primeros entrenadores (`Lena`, `Vera`, operador de peaje). Ari encuentra su primer Pokémon **Descartado** herido (`Murkrow NV` / `Trubbish NV`) y conoce en persona a **Zeta (Zelia Torres, 16)**, que acaba de piratear una valla holográfica de SYNAPSE. Breve cruce con Kael en el mirador mirando las torres de Neo-Mesagosa.
- **Escena 1.2 — El muro de cristal (`Map105` Neo-Mesagosa, `Map106` Clínica SYNAPSE & `Map107` Torre SYNAPSE):**
  Contraste brutal: de la grasa y el óxido al granito pulido, los ríos LED cian y el silencio de las Torres. En `Map106`, Ari presencia cómo una enfermera informa fríamente a un entrenador de que su Pokémon ha bajado de `IE 30`. En el vestíbulo monumental de `Map107` (junto a la vitrina oficial del `Combate 000` y el mapa de Paldea con un «punto ciego» en el noroeste), el sistema deniega a Ari la inscripción por carecer de implante. Allí le aborda en voz baja el **Inspector Ismael Orduña** (Comisión de Regulación), que rescata del olvido la **Cláusula de Exención Analógica (Art. 14)**: si Ari gana un torneo con testigo público, Orduña le expedirá una **Licencia Provisional**.
- **Escena 1.3 — Sangre, apuestas y cables (`Map109` Mercado Negro Subterráneo — «El Relé» y Copa Cortocircuito):**
  Bajando por la escotilla magenta de Neo-Mesagosa (`Map105` → `Map109`), Ari entra al circuito clandestino de **Don Rufino**, donde Zeta retransmite en directo para miles de «limpios» aburridos. Tres rondas de la **Copa Cortocircuito**: **Tuerca** (R1), **Lena «Lente Roto»** (R2) y la final contra **Bruno «Mandíbula» Kessler** (tres veces campeón gracias a un chip pirata). Cuando Ari provoca DESFASE, el chip pirata se sobrecarga y quema la sien de Bruno. → **Decisión `D2`** (Perdonarle y pagarle la cura / Delatarle ante la Comisión / Guardar silencio). Orduña valida el acta y entrega la **Licencia Provisional**.
- **Escena 1.4 — Prueba de fuego (`Map105` Plaza SYNAPSE):**
  Sora Kuroda somete a Ari a su combate de graduación analógica (`Scraggy`, `Rotom`, `Absol`) para asegurarse de que no sube a las torres por despecho. Acto seguido, en la escalinata de la plaza, **Kael Vance** bloquea el paso en su Combate Rival #2 (`Porygon2`, `Magneton`, `Riolu`): ya no es un encuentro íntimo, ahora hay drones cámara grabando.
- **Escena 1.5 — La Estratega de Datos (`Map108` Estadio Oficial de Neo-Mesagosa — Líder 1: Nadia Voss):**
  Puzle de enrutamiento/cámaras predictoras y enfrentamiento con el personal técnico (`Iker`, `Clara`, `Marco`). Frente a gradas de audiencia sintética, **Nadia Voss** explica por qué cree de verdad en ORÁCULO: su hermano estaba en Ciudad Brasa en 2057. Combate por la **Insignia Nodo** (`Voltorb`, `Ferroseed`, `Magneton`). Al primer DESFASE, el Campo Eléctrico se apaga y Nadia experimenta dos turnos de silencio que la aterran y la liberan a la vez.
- **Escena 1.6 — Clímax del Acto I (`Map108` & `Map107`):**
  A puerta cerrada tras entregar la insignia, Nadia confiesa que lleva cuatro años viendo salir expedientes de *Descarte* que no terminan en ningún santuario y ofrece a Ari una copia parcial del registro → **Decisión `D3`** (Aceptar exponiéndola al despido inmediato vs. Rechazar para que siga dentro como topo silencioso vs. Desentenderse). Al cruzar de vuelta por el vestíbulo de `Map107`, las luces se atenúan y aparece por primera vez el holograma de **Elena Moreau**: no amenaza, no grita; habla con una calma quirúrgica que hiela la sangre, presenta su oferta abierta y deja una frase clavada: *«Espero que me demuestre que me equivoco.»*

#### ACTO II — «RUIDO» *(Oeste, Norte, Centro, Este y Noroeste · `Map107`–`Map108`, `Map110`–`Map125`)*

- **BLOQUE A — RUTA 2 Y FUNDICIÓN CINDER (`Map110`–`Map113`) · *Líder 2: Mateo Cinder***
  - **Escena 2.1 (`Map110` Ruta 2 — Cañón de Cobre):** Oleoductos geotérmicos, polvo cobrizo, obreros despedidos acampando junto a la estación de bombeo y primeros auditores SYNAPSE con `Antitelemetría` (`Soren`, `Nox`). Por radio, Sora explica cómo el algoritmo decidió también qué seres humanos sobraban en las cadenas de montaje.
  - **Escena 2.2 (`Map111` Fundición Cinder & `Map113` Clínica Industrial):** Aire de azufre y neón naranja. En los muelles de carga Ari presencia la **Economía de Descartes** en crudo: Pokémon de trabajo con rendimiento `< 82 %` sellados en jaulas de liquidación. En `Map113`, una técnica médica desbordada deja ver por error el expediente de facturación hospitalaria de **Mina Vance**, vinculado en tiempo real a las métricas de victoria de Kael.
  - **Escena 2.3 (`Map111` Pasarela de la Fundición — Combate Rival #3 con Kael Vance):** Kael llega como inspector de circuito con su `Lucario` recién evolucionado (`Porygon2`, `Kilowattrel`, `Magnezone`, `Lucario`). Ari puede confrontarlo con las facturas de Mina. Durante el combate, ORÁCULO ordena una jugada matemáticamente óptima pero cruel y `Lucario` vacila antes de obedecer; Kael sufre su primer lapso visible de memoria por el *nudging* de v4.
  - **Escena 2.4 (`Map112` Estadio de la Forja — Mateo Cinder & `D4`):** Puzle de las 3 válvulas térmicas. **Mateo Cinder** (41) confiesa que ORÁCULO redujo los accidentes un 70 % pero condenó al ERE a la mitad de su cuadrilla. Propone usar el combate retransmitido para paralizar las calderas en una huelga encubierta → **Decisión `D4`** (Apoyar la huelga/sabotaje de Mateo vs. Denunciar formalmente las condiciones ante Orduña vs. Limitarse al combate deportivo). Combate por la **Insignia Fundición** (`Torkoal`, `Arcanine`, `Krookodile`, `Excadrill`): al provocar DESFASE, saltan los aspersores de emergencia y apagan el sol del alto horno.

- **BLOQUE B — RUTA 4 Y PICO CRIO (`Map119`–`Map122`) · *Líder 3: Ilse Havel***
  - **Escena 3.1 (`Map119` Ruta 4 — Sierra del Silicio):** Ventisca alpina entre torres repetidoras y cables helados. Entrenadores e ingenieros muestran síntomas inquietantes de *nudging*: repiten frases casi idénticas como si fueran pensamientos propios.
  - **Escena 3.2 (`Map120` Pico Crio & `Map122` Refugio Analógico del Norte):** Monolitos de servidores al aire libre bajo nieve azulada frente a la cálida cabaña de madera sin cobertura (`Map122`). Allí Ari se cruza de incógnito con el **Dr. Aurelio Quint**, ingeniero jefe de Oráculo Labs: brillante, sudoroso incluso bajo cero, ambiguo. Sin revelar todavía que es «Susurro», deja caer que los archivos de Ciudad Brasa 2057 fueron manipulados en la versión pública.
  - **Escena 3.3 (`Map121` Cámara Criogénica — Ilse Havel):** Pista de hielo deslizante y termostatos de nitrógeno líquido rodeados de cápsulas de estasis con Descartes. **Ilse Havel** (36, exbióloga marina) no siente sadismo, sino terror a la pérdida: *«Si no se mueven, no sufren.»* Combate por la **Insignia Criogénesis** (`Dewgong`, `Glalie`, `Lapras`).
  - **Escena 3.4 (`Map121` Cápsula del «Archivo 9» — Decisión `D5`):** Frente a la cápsula de **Archivo 9** (un Pokémon Descartado con trauma neuronal provocado por entrenamiento predictivo y habilidad `:ANTITELEMETRIA`), Ari decide su destino → **Decisión `D5`** (Despertarlo y rescatarlo para su equipo/libertad disparando la alarma SYNAPSE vs. Entregarlo bajo custodia oficial a la Comisión de Orduña vs. Dejarlo en estasis respetando el criterio médico de Ilse).

- **BLOQUE C — TRIBUNAL DEL CIRCUITO EN NEO-MESAGOSA (`Map107`–`Map108`) · *Líder 4: Dante Okoro***
  - **Escena 3.5 (`Map107` Torre SYNAPSE — Café con Elena Moreau & Decisión `D6`):** Con tres insignias y creciente notoriedad pública, **Elena Moreau** convoca en persona a Ari en la planta acristalada de Torre SYNAPSE (donde también se ve a Kael recogiendo discretamente cajas de medicación para Mina). Elena sirve café en silencio quirúrgico y pone sobre la mesa el **Patrocinio Oficial SYNAPSE**: recursos, cobertura legal plena y salvoconducto médico para Tía Rosario y Mina a cambio de llevar telemetría pasiva → **Decisión `D6`** (Aceptar el patrocinio / Rechazarlo / Condicionarlo pidiendo transparencia).
  - **Escena 3.6 (`Map108` Sala del Tribunal del Circuito — Dante Okoro & Decisión `D7`):** Como respuesta a la presión del Consejo, **Dante Okoro** (49, antiguo juez) preside una vista disciplinaria contra Ari por «combate no conforme». El veredicto se dirime sobre la pista: Dante exige comprobar si el método analógico es disciplina real o mera anarquía. Combate por la **Insignia Veredicto** (`Hitmonlee`, `Hitmonchan`, `Ursaring`/`Snorlax`). Derrotado, Dante entrega en privado copias de las actas falsificadas de la Liga desde 2074 sabiendo que firmarlo destruirá su pensión y jubilación → **Decisión `D7`** (Filtrar su testimonio íntegro a prensa/Ruido Blanco arruinando su retiro vs. Redactar el informe protegiendo su identidad vs. Entregárselo sellado al Inspector Orduña).

- **BLOQUE D — RUTA 3 Y LEUDAL NEÓN (`Map114`–`Map118`) · *Líder 5: Yui Amano & Líder 6: Viktor Strand***
  - **Escena 2.5 (`Map114` Ruta 3 — Viaducto del Levante):** Autopista elevada sobre el Mediterráneo nocturno plagada de vallas holográficas de apuestas en directo (también accesible marítimamente por el Ferry `Map103` ↔ `Map115`). Un mensajero encriptado de **«Susurro»** entrega a Ari un paquete de datos en el mirador y planta la primera contradicción sobre la motivación personal del líder de Ruido Blanco.
  - **Escena 2.6 (`Map115` Leudal Neón & `Map116` Estudio Holográfico — Yui Amano):** Ciudad de canales oscuros, neón magenta y soledad hiperconectada. En la plaza, entre drones cámara, **Yui Amano** (24) susurra fuera de micro que hasta sus pausas de respiración están dictadas por ORÁCULO y pide a Ari que la derrote **en directo**. Puzle de los 4 focos de realidad para distinguirla de sus clones holográficos. Combate por la **Insignia Espejismo** (`Espeon`, `Clefable`, `Gardevoir`): al provocar DESFASE en emisión global, las máscaras holográficas caen y Yui pronuncia ante millones de espectadores su primera frase sin guion: *«Estoy aquí. ¿Alguien me ve de verdad?»* (Tras la derrota, Yui aparece sin maquillaje holográfico en `Map117`.)
  - **Escena 2.7 (`Map117` Cyber-Café & Salón Recreativo — Viktor Strand):** Entre máquinas arcade y cabinas con inhibidores, **Viktor Strand** (38, corredor de telemetría con vínculos directos al Mercado Negro `Map109`) ofrece comprar el historial del Visor Analógico de Ari sin engañarle un milímetro (*«Todo es un activo. Hasta tú.»*). Combate cerebral y sucio por la **Insignia Mercado** (`Toxicroak`, `Weezing`, `Drapion`, `Gengar` con `:ANTITELEMETRIA`). Al perder, Viktor paga con la pieza más peligrosa de Paldea: la llave cifrada del **Registro Sombra** completo (todos los Descartes y apuestas amañadas desde 2080).
  - **Escena 2.8 (`Map118` Clínica Costera / Azotea de Leudal — Decisión `D8` y Radicalización de Zeta):** Enfrentamiento verbal a tres bandas: **Zeta** exige volcar el Registro Sombra en la red esa misma noche para volar la cotización de SYNAPSE —aunque caigan hospitales, redes eléctricas y nóminas obreras—; el **Inspector Orduña** ruega por enlace cifrado tiempo para una orden judicial; Viktor observa divertido. → **Decisión `D8`** (Filtrar todo ahora con Ruido Blanco vs. Entregarlo a la Comisión de Orduña vs. Custodiarlo/negociar con Viktor o SYNAPSE).

- **BLOQUE E — RUTA 5 Y ENCLAVE RAÍZ (`Map123`–`Map125`) · *Líder 7: Camila Reyes-Ortega***
  - **Escena 3.7 (`Map123` Ruta 5 — Senda Desconectada):** Bosque húmedo atlántico donde la cobertura cae a `0 %`. Cementerio de drones cubiertos de musgo y silencio real por primera vez en la campaña. **Sora Kuroda** camina un tramo junto a Ari y se rompe por única vez: confiesa su amistad íntima con Elena, su año diseñando la ecuación de entropía en ORÁCULO v1 y su responsabilidad directa en la jugada que mató a **Lía Moreau** en 2057.
  - **Escena 3.8 (`Map124` Enclave Raíz & `Map125` Invernadero del Consejo Analógico — Camila Reyes-Ortega):** Bio-domo orgánico bioluminiscente fuera de red. Frente a la ética comunal del Consejo Analógico, la genetista **Camila Reyes-Ortega** (45) cría en `Map125` variantes de Pokémon modificadas para no sentir dolor físico, encabezadas por su `Ferrothorn` variocolor «Génesis». Debate crudo sobre misericordia, consentimiento y por qué su ciencia fue usada por ORÁCULO para declarar «eficientes» a los cuerpos insensibles. Combate por la **Insignia Genoma** (`Scizor`, `Leavanny`, `Heracross`, `Ferrothorn`). Tras la victoria, el Consejo y Sora entregan la **Llave del Túnel Analógico** y la **Clave Cénit**.
  - **Escena 3.9 (Puente hacia el Acto III — Borde de `Map124`):** Al recuperar señal a la salida del Enclave, el comunicador revienta de avisos: el Consejo de SYNAPSE ha activado el **Despliegue Global de ORÁCULO v4** desde **Cráter Cero**, y **Kael Vance** ha sido conectado al enlace neuronal experimental del núcleo.

#### ACTO III — «DESFASE» *(Cráter Cero y Estadio Cero · `Map126`–`Map128`)*
- **Escena 4.1 (`Map126` Acceso al Cráter Cero — Plataforma Cénit · Líder 8: Idris Kane):**
  Ari emerge al borde del abismo cuántico (por la Compuerta Norte desde `Map105`, el ascensor privado de `Map107` o el Túnel Analógico desde `Map124`, apoyado por Sora, Zeta y Nadia si siguió aliada en `D3`). Sobre la plataforma de altitud azotada por tormenta de datos espera **Idris Kane** (52), expiloto de rescate aislado desde 2083. Combate melancólico y titánico por la **Insignia Cénit** (`Dragonite`, `Altaria`, `Skarmory`, `Salamence`/`Garchomp`). Al perder, Idris entrega a Ari su **Caja Negra de 2083** —prueba física de que un modelo al 99,1 % puede matar igual que un error humano— y decide bajar de la torre por primera vez en seis años.
- **Escena 4.2 (`Map126` Búnker de Repetidores — Desenmascaramiento de «Susurro»):**
  Al rastrear la emisión de Frecuencia 7.3 en el perímetro del Cráter, Ari y Zeta entran en el búnker de enlace y encuentran al **Dr. Aurelio Quint** ante la consola moduladora. **«Susurro» es Quint.** Confrontación seca y devastadora: Quint no es un mártir puro; filtró los crímenes de SYNAPSE tanto por remordimiento como para borrar su propia firma de los contratos de ORÁCULO v4 antes de que todo estallara. **Zeta** ve derrumbarse a su ídolo y madura de golpe. Los diálogos reaccionan a `D3`, `D7` y `D8`. Tras superar el filtro del **Auditor Valen**, se abre el puente hacia el descenso.
- **Escena 4.3 (`Map126` Pasarela de Descenso — Clímax de Kael Vance & Decisión `D9`):**
  **Kael Vance** bloquea el Ascensor Abisal conectado a un enlace neural experimental de ORÁCULO v4: ha firmado la prueba definitiva para costear la cirugía total de Mina. Combate Rival #4 (`Porygon-Z`, `Kilowattrel`, `Magnezone`, `Lucario`, Confianza base 92 %). Cuando el implante entra en bucle retroactivo y amenaza con borrar la memoria de Kael, su propio `Lucario` frena el ataque y se interpone para proteger a su entrenador del visor. → **Decisión `D9`**: cortar manualmente el bucle neural salvando la mente de Kael (pasa a ser aliado y desciende contigo, pero SYNAPSE revoca el seguro de Mina hasta el desenlace) vs. derrotarlo limpiamente sin tocar su implante respetando su autonomía (queda como rival permanente roto entre el rencor y el respeto frío).
- **Escena 4.4 (`Map127` Cráter Cero — Núcleo de ORÁCULO · Pasillo de Espejos y los 3 Nodos Axioma):**
  Descenso al corazón abisal bajo Estadio Cero. El Dr. Quint habilita el puesto médico de emergencia mientras Ari atraviesa las islas de basalto y apaga los **3 Nodos Axioma** (*Seguridad*, *Eficiencia*, *Voluntad*). En el Pasillo de Espejos se reproducen los hologramas forenses sin cortes del **`Combate 000`**: los últimos 14 segundos de **Lía Moreau (15)** en Ciudad Brasa. El jugador comprende el dolor exacto de Elena sin justificar jamás su tiranía.
- **Escena 4.5 (`Map127` Cámara del Núcleo — Careo Sora / Elena / Ari & Decisión `D10`):**
  El centro emocional de la obra. **Sora Kuroda** (54) y **Elena Moreau** (68) —dos mujeres partidas en dos durante treinta y dos años por la misma muerte— hablan por fin cara a cara sin intermediarios. Combate jefe táctico contra **Elena Moreau** (`Grimmsnarl`, `Magnezone`, `Porygon-Z`, `Excadrill`, `Metagross`, `Iron Valiant`; ORÁCULO al **99,5 %** de Confianza). Derrotada, Elena no suplica ni huye → **Decisión `D10`** (Entregarla a juicio público ante la Comisión de Orduña vs. Concederle una tregua/perdón amargo para que ayude a desmontar v4 vs. Escuchar su oferta de liderazgo). En la cámara acristalada previa al elevador, el cuerpo real de **Julian Aster** susurra a Ari: *«Derrótame arriba. Es la única jugada que ORÁCULO no puede evitar.»*
- **Escena 4.6 (`Map128` Estadio Cero — Campeón Algorítmico Julian Aster & Decisión `D12`):**
  Arena blanca quirúrgica. Cuarenta mil asientos ocupados en silencio absoluto por espectadores y hologramas mirando cuotas de apuesta. **Julian Aster** entra en cancha con **98 %** de Confianza base (*Fase Axioma*): música en 4/4 matemáticamente perfecta. Al provocar el **3er DESFASE**, la *Fase Axioma* se resquebraja, las pantallas de toda Paldea (Cabo Remache, Fundición Cinder, Leudal Neón, Pico Crio, Enclave Raíz) se conectan en abierto y Julian pasa a *Fase Humana*: juega por pura intuición por primera vez en años y sonríe. Derrotado por primera vez desde 2068 (y tras 7 años en enlace profundo), el avatar colapsa → **Decisión `D12`** sobre el destino personal de Julian (Desconexión médica inmediata asumiendo secuelas neurológicas vs. Desconexión gradual supervisada por Quint/Comisión vs. Respetar su última voluntad de quedarse como ancla silenciosa si ORÁCULO sigue activo).
- **Escena 4.7 (`Map128` / `Map127` Consola del Núcleo — Confrontación Final con ORÁCULO v4 & Decisión `D11`):**
  La interfaz emergente de **ORÁCULO v4** bloquea la consola central al **99,9 % de Confianza**. No habla como monstruo: presenta con frialdad estadística los muertos previsibles si desaparece la red predictiva. Solo el historial de Entropía acumulado por Ari y el vínculo real de su equipo quiebran el bloqueo (`Confianza: NaN`). Frente a la consola abierta se toma la **Decisión `D11`** (salvo que la bandera oculta *Cicatriz* anule la ilusión de elección).

#### LOS 5 FINALES Y POSTGAME *(Detalle lógico completo en §6)*
1. **Final 1 — *APAGÓN (Ruido Total)***
2. **Final 2 — *REFORMA (Protocolo Cero)***
3. **Final 3 — *LIBRE ALBEDRÍO (Código Abierto)***
4. **Final 4 — *CONTRATO (La Oferta de Elena)***
5. **Final 5 — *CICATRIZ (Final Oculto)***
6. **Epílogo Jugable / Postgame (3 Ganchos):**
   - **`PG-1` Torneos Analógicos Libres en Estadio Cero (`Map128`):** revanchas sin red predictiva contra los 8 Líderes, Sora, Kael y entrenadores de toda Paldea.
   - **`PG-2` Operación «Descartes Alfa» (`Map104`, `Map110`, `Map119`, `Map123`, `Map126`):** rastreo y rescate de los últimos Pokémon Descarte de alta anomalía liberados tras el colapso/auditoría de los servidores.
   - **`PG-3` La Carta Sellada (`Map102` Taller de Sora / `Map127` Núcleo):** epílogo íntimo que varía según el final y `D10`, cerrando la historia de Lía Moreau entre Sora y Elena.

### 2.4 Matriz de Cobertura de los 29 Mapas (`Map100`–`Map128`)

| Mapa | Nombre Oficial | Acto(s) | Escenas y Hitos Principales |
| :---: | :--- | :---: | :--- |
| `Map100` | Cabo Remache | Pról. / Post. | `0.2` D1a/D1b (Censo & Rosario), `0.4` Kael #1, puerto analógico |
| `Map101` | Casa de Ari | Pról. / Epíl. | `0.1` Despertar, TV final 99,8 %, deuda del padre, llamada de Kael |
| `Map102` | Taller Analógico de Sora | Pról. / I–III | `0.3` Inicial + Visor Nv.1 + Tutorial Sora, extracción Lite, mejoras Visor Nv.2–3, `PG-3` |
| `Map103` | Terminal Portuaria | Pról. / II | `0.2` Escáner aduana, misiones de contrabando con Zeta, Ferry Costero a `Map115` |
| `Map104` | Ruta 1 — Autovía Solar Caída | Acto I / Post. | `1.1` Primer Descarte herido, debut de Zeta, mirador con Kael, `PG-2` |
| `Map105` | Neo-Mesagosa | Acto I–III | `1.2` Contraste urbano, `1.4` Graduación Sora & Kael #2, acceso a Rutas 2/3 y Cráter |
| `Map106` | Clínica SYNAPSE | Acto I | `1.2` Primera muestra cruda del Índice de Eficiencia (`IE < 30`) |
| `Map107` | Torre SYNAPSE — Vestíbulo | Acto I–III | `1.2` Orduña & Art. 14, `1.6` Holograma Elena, `3.5` Café Elena (`D6`), ascensor Cráter |
| `Map108` | Estadio Oficial de Neo-Mesagosa | Acto I / II | `1.5` **L1 Nadia Voss** (`D3`), `3.6` **L4 Dante Okoro** (Tribunal del Circuito & `D7`) |
| `Map109` | Mercado Negro Subterráneo | Acto I / II | `1.3` Don Rufino, Copa Cortocircuito (Tuerca, Lena, Bruno & `D2`), cameo Viktor |
| `Map110` | Ruta 2 — Cañón de Cobre | Acto II / Post. | `2.1` Obreros despedidos, radio de Sora, Soren & Nox, `PG-2` |
| `Map111` | Fundición Cinder | Acto II | `2.2` Muelle de Descartes `< 82 %`, `2.3` Kael #3 (`Lucario`), plaza sindical |
| `Map112` | Estadio de la Forja | Acto II | `2.4` **L2 Mateo Cinder** (`D4` huelga encubierta, aspersores en DESFASE) |
| `Map113` | Clínica Industrial | Acto II | `2.2` Hallazgo de las facturas médicas reales de Mina Vance |
| `Map114` | Ruta 3 — Viaducto del Levante | Acto II | `2.5` Vallas de apuestas en tiempo real, mensajero cifrado de «Susurro» |
| `Map115` | Leudal Neón | Acto II | `2.6` Soledad hiperconectada, susurro de Yui, puente con Kael, Ferry a `Map103` |
| `Map116` | Estudio Holográfico | Acto II | `2.6` **L5 Yui Amano** (puzle de focos, ruptura del guion en emisión global) |
| `Map117` | Cyber-Café & Salón Recreativo | Acto II | `2.7` **L6 Viktor Strand** (llave del Registro Sombra), encuentro con Zeta y Yui libre |
| `Map118` | Clínica Costera | Acto II | `2.8` Discusión Zeta/Orduña/Viktor en la azotea costera y **Decisión `D8`** |
| `Map119` | Ruta 4 — Sierra del Silicio | Acto II / Post. | `3.1` Ventisca, servidores, primeros síntomas de *nudging* en civiles, `PG-2` |
| `Map120` | Pico Crio | Acto II | `3.2` Racks glaciares al aire libre, frontera de señal hacia el oeste |
| `Map121` | Cámara Criogénica | Acto II | `3.3` **L3 Ilse Havel**, `3.4` Cápsula **Archivo 9** y **Decisión `D5`** |
| `Map122` | Refugio Analógico del Norte | Acto II | `3.2` Encuentro clandestino con el **Dr. Aurelio Quint** (pista sobre 2057) |
| `Map123` | Ruta 5 — Senda Desconectada | Acto II / Post. | `3.7` Zona muerta `0 %`, gran confesión de Sora sobre Ciudad Brasa 2057, `PG-2` |
| `Map124` | Enclave Raíz | Acto II–III | `3.8` Comuna desconectada, `3.9` Alerta despliegue global v4, boca Túnel Analógico |
| `Map125` | Invernadero del Consejo Analógico | Acto II–III | `3.8` **L7 Camila Reyes-Ortega** (`Ferrothorn` «Génesis»), Clave Cénit |
| `Map126` | Acceso al Cráter Cero | Acto III / Post. | `4.1` **L8 Idris Kane**, `4.2` «Susurro» = Quint, Valen, `4.3` Clímax Kael (`D9`), `PG-2` |
| `Map127` | Cráter Cero — Núcleo de ORÁCULO | Acto III / Post. | `4.4` 3 Nodos Axioma y `Combate 000`, `4.5` Careo Sora/Elena & **Elena Moreau** (`D10`), `PG-3` |
| `Map128` | Estadio Cero | Acto III / Post. | `4.6` **Campeón Julian Aster** (`D12`), `4.7` Núcleo v4 (`D11`), 5 Finales, `PG-1` |

---

## 3. Voz de Ari (Protagonista Jugable) y Sistema de Diálogo

**Ari NO es un protagonista mudo.** Es un personaje con pasado concreto, cansancio acumulado y voz propia. Tiene **17 años**, manos marcadas de cargar piezas entre los muelles de Cabo Remache, un padre desaparecido en 2086 y una deuda que heredó sin firmarla. No empieza siendo un revolucionario: al comienzo solo quiere pagar el alquiler y entender por qué su mejor amigo aceptó llevar un visor atornillado a la sien. La convicción llega a golpes.

### 3.1 Los 4 Registros de Respuesta Elegibles

En cada diálogo relevante, el jugador elige la voz de Ari entre **3 registros permanentes** y un **4º registro táctico** reservado a momentos de presión, interrogatorio o confesión:

| Código | Registro | Variable | Esencia y Cadencia en Español de España | Cuándo Brilla |
| :---: | :--- | :--- | :--- | :--- |
| **`[A]`** | **Pragmático / Frío** *(Seco)* | `VAR_TONO_S` (`214`) | Frases cortas, verbos concretos, cero épica. Evalúa costes, probabilidades y salidas prácticas. Desconfía tanto de las promesas corporativas como de los discursos revolucionarios. | Frente a Elena, Viktor, Orduña, contratos, amenazas de drones. |
| **`[B]`** | **Empático / Humano** *(Humano)* | `VAR_TONO_H` (`215`) | Pregunta por nombres, heridas y personas que el sistema borra. Ternura seca y adulta —jamás empalagosa—. Recuerda a Mina, a la hija de Bruno, al hermano de Nadia y a Lía. | Frente a Kael, Sora, Tía Rosario, Yui, Ilse, Julian Aster. |
| **`[C]`** | **Desafiante / Analógico** *(Ruido)* | `VAR_TONO_R` (`216`) | Ironía mordaz, confrontación directa, alergia a la hipocresía. Señala en voz alta lo que todos fingen no ver. Alimenta el aura de «anomalía» de Ari. | Frente a SYNAPSE, cámaras, Nadia, Dante, Elena y el propio ORÁCULO. |
| **`[D]`** | **Silencio / Observación** *(Opcional)* | `VAR_TONO_O` (`221`) | No decir una palabra. Sostener la mirada, escuchar la estática, dejar que el silencio obligue al interlocutor a delatarse o a bajar la guardia. *No es mudez: es elección activa.* | Careos tensos (Elena en `Map107`/`127`, Kael en `Map111`, Quint en `Map126`, Julian en `Map128`). |

> **Regla de guion para `[A]`/`[B]`/`[C]`/`[D]`:** Nunca escribas tres opciones que signifiquen lo mismo con distinto adjetivo. Cada registro debe **arrancar una reacción distinta** de al menos 1–3 líneas del interlocutor antes de reconducir la escena, y en escenas clave desbloquea líneas exclusivas de seguimiento.

### 3.2 Ejemplos de Voz Interna de Ari (Monólogos y Notas de Campo)

La voz interna de Ari aparece en cursiva al examinar objetos clave, cruzar fronteras de bioma o cerrar un combate difícil. Su estilo es sobrio, sensorial y ligeramente mordaz (nunca melodramático):

- *Al mirar la factura de deuda en `Map101`:* «Cuarenta y ocho mil doscientos créditos. Sube mientras duermo, como la marea en el dique. Al menos la marea baja cada seis horas.»
- *Al recibir el primer Pokémon Descartado en `Map102`:* «Tiene la oreja partida de un número de serie mal borrado. Me mira como quien ya sabe cuánto vale un humano cuando se acaban las pilas. Nos vamos a llevar bien.»
- *Al cruzar hacia Neo-Mesagosa (`Map105`):* «Aquí la lluvia no huele a óxido ni a caldo. Huele a cristal recién fregado. Si te caes en esta acera, un dron te cobra la limpieza antes de preguntarte si respiras.»
- *Al ver la factura médica de Mina en `Map113`:* «Dos mil cuatrocientos al mes en inhaladores sintéticos. Ningún discurso sobre la libertad paga una sola caja de eso. Mierda, Kael.»
- *En la zona sin señal de Ruta 5 (`Map123`):* «El visor acaba de quedarse en blanco. Ni un pitido, ni una barra, ni una cuota. No sabía que el silencio pesaba tan poco.»

### 3.3 Cómo los Registros Moldean el Trato del Mundo hacia Ari

Cuando una variable de tono supera a las demás en `≥ 5` puntos (o al cruzar hitos de Acto II y III), los personajes ajustan cómo se dirigen a Ari:

| Personaje / Grupo | Si domina `[A]` Pragmático | Si domina `[B]` Empático | Si domina `[C]` Desafiante | Si domina `[D]` Silencio |
| :--- | :--- | :--- | :--- | :--- |
| **Sora Kuroda** | Le trata como a un igual de oficio: *«No pierdes tiempo en discursos. Me recuerdas a mí antes de equivocarme.»* | Baja la guardia antes; su confesión en Ruta 5 es más íntima y le confía antes el origen de la lente. | Le recuerda límites con ironía seca: *«Romper cosas es fácil; vivir entre los trozos, no.»* | Le respeta profundamente: *«Escuchas antes de mover ficha. Eso ya no se enseña.»* |
| **Kael Vance** | Se endurece como espejo frío: *«Al menos tú entiendes que esto va de números.»* | Se resquebraja antes; en Fundición Cinder casi pide ayuda en voz alta y facilita el rescate en `D9`. | Se pone a la defensiva y compite por orgullo herido: *«Siempre tan listo cuando no tienes que firmar tú.»* | Le inquieta el silencio de Ari porque le recuerda los huecos en blanco de su propia memoria v4. |
| **Elena Moreau** | Le considera su sucesor natural; refuerza la tentación de `D6` y el final *Contrato*. | Siente una punzada de reconocimiento: Ari le recuerda la terquedad compasiva de su hija Lía. | Lo analiza como una variable hostil fascinante; sus duelos verbales se vuelven esgrima pura. | Le incomoda de verdad: ORÁCULO no puede extraer biometría vocal de quien calla. |
| **Zeta y Ciudadanos** | Lo llaman «el/la profesional sin visor». Respeto cauteloso en el Subsuelo y temor en las Torres. | El barrio lo siente suyo; Tía Rosario y los obreros de Cinder le abren atajos y confidencias extra. | Se vuelve mito viral en los streams de Leudal Neón y grafitis en Neo-Mesagosa (*«ERROR 000»*). | Corre el rumor urbano de que «el/la analógico/a ni siquiera parpadea cuando le leen». |

---

## 4. Guía de Voces y Psicología del Reparto Completo

### 4.1 Núcleo Protagonista y Familia

#### 1. Ari *(17 años · Repartidor/a del puerto → Entrenador/a Analógico/a)*
- **Herida:** Abandono sin cadáver de su padre (2086), muerte previa de su madre y una deuda heredada que le cerró el acceso a una vida «limpia».
- **Contradicción moral:** Descubrir que la libertad que defiende también tiene víctimas (cuando Kael depende del seguro de SYNAPSE o cuando un apagón deja hospitales sin soporte).
- **Evolución:** Acto I: sobrevivir y demostrar que existe. Acto II: descubrir que el sistema no solo amaña combates, sino vidas enteras. Acto III: asumir el peso de decidir qué mundo queda al día siguiente.

#### 2. Sora Kuroda *(54 años · Última Campeona Analógica · Mentora)*
- **Voz y muletillas:** Seca, lacónica, frases cortadas con cuchillo, ironía sin crueldad. Muletillas: *«Mm.»*, *«Ya lo sabes.»*, *«Paga lo que eliges.»*
- **Herida:** Estaba en la pista de Ciudad Brasa (2057) cuando su jugada improvisada mató a **Lía Moreau**, la hija de su mejor amiga. Conserva el parche ocular de aquel día y la taza metálica para no dejar ver el temblor leve de su mano izquierda.
- **Contradicción moral:** Defiende la imprevisibilidad humana con toda su alma, pero sabe mejor que nadie que improvisar sin criterio mata. Además, ocultó durante años que coescribió la ecuación de entropía de ORÁCULO v1.
- **Línea emblemática:** *«Un buen entrenador no adivina. Elige y aguanta las consecuencias.»*
- **Evolución:** Acto I: ermitaña cínica en `Map102` que mide a Ari desde la distancia. Acto II: vuelve a salir del taller y confiesa 2057 en Ruta 5 (`Map123`). Acto III: se enfrenta a Elena sin escudos en `Map127` para cerrar un duelo de treinta y dos años.

#### 3. Kael Vance *(18 años · Rival Principal · Portador de ORÁCULO v4)*
- **Voz y muletillas:** Educado, pausado, casi excesivamente correcto, con una arista cortante cuando intenta convencerse a sí mismo. Muletillas: *«Para ser exactos…»*, *«No es nada personal.»*, *«Ya está calculado.»*
- **Herida:** Ver a su hermana pequeña **Mina** ahogarse de noche sin poder pagar un inhalador decente mientras el sistema le ofrecía un pacto fáustico perfecto.
- **Contradicción moral:** El implante v4 le salva la vida a Mina pero le roba silenciosamente la suya: borra sus momentos de duda y reescribe recuerdos menores para que Kael crea que eligió cada orden. Su propio `Lucario` percibe la fractura de su aura antes que él.
- **Línea emblemática:** *«Si me equivoco, Mina paga. Así que no me pidas poesía.»*
- **Evolución:** Acto I: máscara gris perla impecable que se agrieta con el primer DESFASE en `Map100`. Acto II: fisuras de memoria en Fundición Cinder (`Map111`) y silencio abatido en los canales de Leudal (`Map115`). Acto III: atrapado en el bucle v4 en `Map126` (`D9`) — puede liberarse como aliado o quedar marcado como rival trágico.

#### 3b. Mina Vance *(11 años · Hermana de Kael)*
- **Voz y muletillas:** Despierta, observadora, demasiado acostumbrada a hospitales para su edad; jamás habla como un bebé. Dibuja Pokémon en blocs de papel y evita toser cuando Kael la mira. Muletillas: *«No pongas esa cara, Kael.»*, *«¿Ari sigue sin gafas raras?»*
- **Rol psicológico:** El ancla moral que impide juzgar a Kael con ligereza. Sus llamadas holográficas recuerdan que detrás de cada contrato de SYNAPSE hay un cuerpo humano que necesita respirar.

#### 4. Elena Moreau *(68 años · Directora de Operaciones de SYNAPSE · Arquitecta de ORÁCULO)*
- **Voz y muletillas:** Serena, culta, trata siempre de **usted**, nunca alza la voz. Usa vocabulario clínico y de gestión de riesgo, como un cirujano explicando una amputación necesaria. Muletillas: *«Entendamos el margen…»*, *«La improvisación tiene factura.»*
- **Herida:** La muerte de su hija **Lía** (15 años) en Ciudad Brasa (2057). Cada noche vuelve a ver los 14 segundos del `Combate 000` y lleva colgado al cuello un fragmento de visor roto.
- **Contradicción moral:** Construyó una jaula perfecta por amor maternal. Sabe que ORÁCULO v4 erosiona la voluntad humana y que el Consejo mercantiliza los Descartes, pero se convence de que un mundo sin libertad es preferible a un mundo con ataúdes de quince años.
- **Línea emblemática:** *«Lo impredecible tiene un nombre cuando ocurre: tragedia. Yo le puse un número para poder impedirla.»*
- **Evolución:** Acto I: presencia holográfica distante y curiosa (`Map107`). Acto II: anfitriona lúcida y seductora en el café de `Map107` (`D6`). Acto III: desnuda ante el pasado en el Núcleo (`Map127`, `D10`), capaz de aceptar el juicio, pedir tregua o ofrecer su silla.

---

### 4.2 Aliados, Reguladores y Sombras

#### 5. Tía Rosario *(62 años · Dueña del puesto de fideos y clínica clandestina de Cabo Remache)*
- **Voz y muletillas:** Cálida, firme, refranera sin caricatura, con memoria de barrio obrero español. Muletillas: *«Hijo/a mío/a…»*, *«Come antes de arreglar el mundo.»*
- **Herida:** Vio desaparecer al padre de Ari y cerrar medio puerto sin que nadie viniera a preguntar.
- **Contradicción moral:** Cura Pokémon y vecinos sin licencia ni cobertura legal; sabe que una inspección puede cerrarle el local (`D1b`), pero se niega a pedir un perfil biométrico en la puerta de su cocina.
- **Evolución:** De refugio doméstico en Prólogo a termómetro del barrio en Acto I–III (y voz de arraigo en los epílogos).

#### 6. Zeta — Zelia Torres *(16 años · Hacker y enlace de Ruido Blanco)*
- **Voz y muletillas:** Veloz, verborreica, salpicada de argot técnico y humor ácido para tapar el miedo. Muletillas: *«Vale, vale, vale.»*, *«Lo grabé yo y lo borré yo.»*, *«Cero drama, máximo ruido.»*
- **Herida:** Creció viendo a su familia expulsada del crédito por «perfil anómalo» y encontró en la voz anónima de «Susurro» una causa que daba sentido a su rabia.
- **Contradicción moral:** Cree que quemar el sistema lo purifica todo; en `Map118` (`D8`) está dispuesta a tumbar servicios médicos civiles con tal de reventar a SYNAPSE.
- **Evolución:** Acto I: hacker entusiasta y aliada en `Map104`/`109`. Acto II: se radicaliza ante el Registro Sombra (`Map118`). Acto III: queda destrozada al descubrir la verdad egoísta detrás de «Susurro» (`Map126`) y madura de golpe entendiendo que romper sin plan solo cambia el nombre de las víctimas.

#### 7. Don Rufino *(59 años · Operador de la Copa Cortocircuito y el Mercado Negro `Map109`)*
- **Voz y muletillas:** Grave, pragmático, de comerciante viejo que conoce el precio de todo y el valor de casi nada. Muletillas: *«Sin garantías, sin recibo.»*, *«La casa siempre cobra.»*
- **Herida:** Perdió su antiguo gimnasio de barrio en la quiebra de 2074.
- **Contradicción moral:** Mantiene viva la Liga Analógica y acoge Descartes, pero también cobra comisiones de apuestas y hace la vista gorda ante trampas mientras no arruinen el negocio (`D2`).
- **Evolución:** De mero promotor oportunista en Acto I a aliado logístico realista de la resistencia en Acto II–III si `REP_SUBSUELO` es alta.

#### 8. Inspector Ismael Orduña *(46 años · Funcionario de la Comisión de Regulación)*
- **Voz y muletillas:** Educado, meticuloso, ligeramente nervioso cuando se salta el protocolo; usa lenguaje administrativo que esconde una ética de hierro. Muletillas: *«Según el artículo…»*, *«Si consta en acta…»*, *«Deme cuarenta y ocho horas.»*
- **Herida:** Vio en 2086 cómo sus superiores enterraban su propio informe a cambio de presupuesto corporativo. Se quedó en un despacho gris por no dejar la institución vacía.
- **Contradicción moral:** Su lentitud legal cuesta vidas de Pokémon cada semana que tarda en conseguir una orden judicial; aun así, sabe que sin ley la caída de SYNAPSE solo traería caos.
- **Evolución:** Acto I: descubre la Cláusula 14 y da a Ari la Licencia Provisional (`Map107`/`109`). Acto II: arma un expediente sólido con `D3`, `D4`, `D5`, `D7` y `D8`. Acto III: lidera el cerco jurídico que hace posible el final *Reforma (Protocolo Cero)*.

#### 9. Dr. Aurelio Quint / «Susurro» *(53 años · Ingeniero Jefe de Oráculo Labs y Líder Secreto de Ruido Blanco)*
- **Voz y muletillas:** Como **Quint**: brillante, contenido, se ajusta las gafas o frota los nudillos, usa metáforas de termodinámica y arquitectura de sistemas (*«Todo sistema cerrado acumula fatiga.»*). Como **«Susurro»** (voz modulada en Frecuencia 7.3): breve, elíptico, casi clínico (*«Escucha el margen de error.»*).
- **Herida:** Fue el coarquitecto técnico de ORÁCULO v1–v4 junto a Elena. Cuando v4 empezó a reescribir impulsos humanos en chicos como Kael, supo que había fabricado una herramienta de sometimiento.
- **Contradicción moral (esencial):** **No es un héroe arrepentido puro.** Creó Ruido Blanco tanto para frenar el despliegue global de v4 como para **borrar su propia firma** de los contratos y librarse de la cárcel si SYNAPSE caía. Manipuló el idealismo de jóvenes como Zeta para hacer su trabajo sucio.
- **Evolución:** Acto I: solo rumor y voz cifrada en Frecuencia 7.3. Acto II: aparece en carne y hueso en `Map107` y `Map122` soltando pistas sobre 2057; su mensajero contacta en `Map114`. Acto III: desenmascarado en `Map126` ante Zeta; asume por fin la cara pública y ayuda a abrir el Núcleo (`Map127`) como penitencia imperfecta.

#### 10. Julian Aster *(44 años · Campeón Algorítmico desde 2068)*
- **Voz y muletillas:** Voz serena, simétrica, ligeramente desincronizada al principio (como quien lee desde lejos), que gana temblor y calor humano al romperse la *Fase Axioma*. Muletillas: *«Margen de error aceptable.»* → *«¿Qué se sentía al dudar?»*
- **Herida:** Lleva 21 años invicto y 7 años físicamente conectado al Núcleo bajo `Map128` sin dormir como un humano ni perder un combate. Se ofreció voluntario por fe en la excelencia y acabó siendo un fusible biológico del algoritmo.
- **Contradicción moral:** Es la prueba viviente de que la perfección técnica funciona —y de que vacía a quien la encarna—. No puede apagar el sistema desde dentro porque ORÁCULO bloquea sus impulsos; necesita que alguien lo derrote de verdad.
- **Línea emblemática:** *«Derrótame arriba. Es la única jugada que ORÁCULO no puede evitar.»*
- **Evolución:** Acto I–II: mito distante en pantallas y hologramas (`Map101`, `Map107`). Acto III: prisionero lúcido en `Map127` y rival supremo liberado en `Map128` (`D12`).

*(Secundarios del Acto I en `Map109`: **Tuerca**, mecánico nervioso de 22 años que solo quiere hacerse un nombre; **Lena «Lente Roto»**, excorredora a la que embargaron el implante y disfruta perdiendo «sin cifra»; **Bruno «Mandíbula» Kessler**, veterano desesperado con una hija a su cargo que usa un chip pirata para comer — protagonista de `D2`.)*

---

### 4.3 Los 8 Líderes del Circuito Oficial

| Líder | Cadencia y Muletillas | Herida Fundacional | Contradicción Moral | Evolución Acto I → III |
| :--- | :--- | :--- | :--- | :--- |
| **1. Nadia Voss** *(32, Nodo)* | Precisa, técnica, intercala porcentajes entre paréntesis: *«Cambio a Magneton (78 %).»* | Su hermano sufrió secuelas graves en la grada de Ciudad Brasa (2057). | Su fe en ORÁCULO es sincera y protege a sus Pokémon, pero miró hacia otro lado ante el Registro Descarte durante cuatro años. | Derrotada en `Map108`, entrega `D3`. Si es despedida, sobrevive en la sombra; si queda como topo, abre el bypass de seguridad en `Map126`. |
| **2. Mateo Cinder** *(41, Fundición)* | Grave, pausada, metáforas de metal, temple y calor: *«El hierro que no cede, parte.»* | Capataz de 20 años; ORÁCULO salvó vidas en los hornos pero despidió a media cuadrilla suya. | Acepta un sueldo de SYNAPSE mientras duerme con la lista de despedidos en la cabeza; busca una salida imposible en `D4`. | En `Map112` confía a Ari su huelga encubierta. Según `D4`, lidera una cooperativa obrera en el epílogo o resiste bajo sanción. |
| **3. Ilse Havel** *(36, Criogénesis)* | Baja, cristalina, clínica pero quebradiza: *«El frío conserva lo que el mundo rompe.»* | Exbióloga marina que perdió a su Pokémon compañero por una enfermedad mal tratada. | Mantiene Pokémon Descartes en criogénesis eterna para «salvarlos» de la liquidación… impidiéndoles vivir (`D5`). | En `Map121` defiende su santuario helado; tras `D5` y la caída de v4 empieza a rehabilitar cápsulas con ayuda de Enclave Raíz. |
| **4. Dante Okoro** *(49, Veredicto)* | Solemne, jurídica, seca: *«Las normas no son justas; son el único suelo que tenemos.»* | Juez de la Liga antigua que vio pudrirse la institución desde 2074 y no supo marcharse. | Sabe que el reglamento está comprado por SYNAPSE, pero teme que sin procedimiento gane la ley del más fuerte; arriesga su pensión en `D7`. | Preside la vista contra Ari en `Map108`; su testimonio (`D7`) puede hundirlo personalmente o sostener la causa de Orduña en el Acto III. |
| **5. Yui Amano** *(24, Espejismo)* | Dos voces: melosa y optimizada al aire (*«¡Energía al 99 %!»*), cansada y rota fuera de micro (*«No me mires como a un cartel.»*). | Vendió su adolescencia a un contrato de idol virtual; ya no distingue sus propios gustos de los de ORÁCULO. | Alimenta cada día la ilusión de SYNAPSE mientras suplica en secreto que alguien la humille en directo para recuperar su voz. | Rota la señal en `Map116`, aparece sin filtros en `Map117` y se convierte en voz pública real contra la audiencia sintética en el epílogo. |
| **6. Viktor Strand** *(38, Mercado)* | Cínica, elegante, jerga bursátil: *«Todo es un activo. Hasta tú.»*, *«Cotizas al alza.»* | Exapostador arruinado en la transición de 2078 que aprendió a cobrar comisiones de la miseria ajena. | Comercia con Descartes como bonos, pero jamás miente sobre su propia podredumbre y entrega el Registro Sombra por puro cálculo de mercado (`D8`). | Cameo en `Map109`, combate en `Map117`; en Acto III y epílogos sobrevive a cualquier régimen apostando siempre al margen de error. |
| **7. Camila Reyes-Ortega** *(45, Genoma)* | Culta, serena, tono de cátedra compasiva: *«El dolor es un fallo de diseño, no una virtud.»* | Genetista obsesionada con erradicar el sufrimiento biológico de los Pokémon de combate. | Al crear Pokémon insensibles al dolor (`Ferrothorn` «Génesis») sin su consentimiento, dio a ORÁCULO la coartada científica para descartar a los que sí sufren. | En `Map125` choca con el Consejo Analógico y Ari; tras perder, acepta límites éticos y abre el paso hacia el Cráter Cero. |
| **8. Idris Kane** *(52, Cénit)* | Tranquila, resignada, léxico aeronáutico: *«A cuatro mil metros nadie grita.»* | Piloto de rescate que perdió a toda su tripulación en 2083 por fiarse de un modelo predictivo al 99,1 %. | Sabe que ORÁCULO es letal, pero eligió el exilio egoísta en las alturas durante seis años para no volver a responsabilizarse de otra vida. | En `Map126` entrega su caja negra de 2083 tras caer ante Ari y baja por fin a tierra firme en el epílogo. |

---

## 5. Matriz Completa de las 12 Decisiones Morales (`D1`–`D12`) y Variables

### 5.1 Variables de Reputación y Riesgo (`Variables 209–213`)

| ID | Variable | Rango (Inicio) | Qué Mide y Qué Desbloquea |
| :---: | :--- | :---: | :--- |
| `209` | `REP_SUBSUELO` | `0–100` *(10)* | Confianza de la Liga Analógica, Cabo Remache, Fundición y Enclave Raíz. Tiendas analógicas, MTs raras, aliados en `Map126`, requisito para *Libre Albedrío* y tono cálido del epílogo. |
| `210` | `REP_SYNAPSE` | `0–100` *(0)* | Cooperación con SYNAPSE y Elena Moreau. Recursos, descuentos, ascensor privado `Map107`, desbloqueo de final *Contrato* (sube además `VAR_PERFIL_RIESGO`). |
| `211` | `REP_COMISION` | `0–100` *(0)* | Peso probatorio del expediente del Inspector Orduña. Protección legal, acceso institucional y requisito clave para el final *Reforma (Protocolo Cero)*. |
| `212` | `REP_RUIDO` | `0–100` *(0)* | Cercanía al Colectivo Ruido Blanco y Zeta. Hackeos, rutas clandestinas y requisito clave para el final *Apagón*. |
| `213` | `VAR_PERFIL_RIESGO` | `0–100` *(0)* | Cuánta telemetría posee SYNAPSE sobre Ari. Suma `+(Perfil / 10)` (máx. `+10 %`) a la **Confianza inicial** de todos los rivales con ORÁCULO. |

### 5.2 Catálogo Integral de las 12 Decisiones (`D1a`, `D1b`, `D2`–`D12`)

| ID | Acto y Mapa | Dilema y Opciones | Switch / Var | Impacto en Reputaciones y Riesgo | Consecuencias Narrativas y Sistémicas |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **`D1a`** | Prólogo · `Map100` / `Map102` | **Implante `ORÁCULO Lite` gratuito:**<br>1. **Rechazar el implante.**<br>2. **Aceptarlo y extirparlo en `Map102`** con Sora.<br>3. **Aceptarlo y conservarlo** durante la campaña. | `SW 203` (`RECHAZO_LITE`)<br>`SW 204` (`LITE_CONSERVADO`) | **1:** `SUB +5`<br>**2:** `SYN +10`, `RIESGO +30 → -20` (`+10` neto)<br>**3:** `SYN +10`, `RIESGO +30` | **1:** Perfil limpio, Visor al 100 %.<br>**2:** Marca cosmética de cicatriz en la ficha de entrenador; diálogo único de Sora y Elena.<br>**3:** Entropía al `50 %` mientras siga puesto; **si llega a `Map128` con `SW 204 = ON`, dispara obligatoriamente el Final Oculto 5 (*Cicatriz*)**. |
| **`D1b`** | Prólogo · `Map100` | **Clínica clandestina de Tía Rosario ante los drones:**<br>1. **Proteger a Rosario** (desviar/bloquear el escáner).<br>2. **Cooperar / delatar** la actividad sin licencia.<br>3. **Negociar fianza / silencio** pagando tasa portuaria. | `SW 229` (`ROSARIO_CLINICA`)<br>`SW 260` (`ROSARIO_DELATADA`) | **1:** `SUB +8`, `RUIDO +4`, `RIESGO +5`<br>**2:** `SYN +10`, `COM +4`, `SUB -15`, `RIESGO +10`<br>**3:** `COM +5`, `SUB +2` (`-200 Cr.`) | **1:** Curación gratuita permanente en Cabo Remache; Rosario apoya a Ari en toda la campaña.<br>**2:** Rosario pierde su clínica de barrio (cierra el puesto médico, relación helada con Ari); Elena menciona «su sentido del deber» en `Map107`.<br>**3:** Clínica sobrevive bajo inspección limitada. |
| **`D2`** | Acto I · `Map109` | **Bruno «Mandíbula» Kessler** (chip pirata quemado en la final de la Copa):<br>1. **Perdonarlo y pagarle la clínica** (`-300 Cr.`).<br>2. **Delatarlo ante la Comisión** (Orduña).<br>3. **No decir nada** y marcharse. | `SW 219` (`BRUNO_PERDONADO`) | **1:** `SUB +10`<br>**2:** `COM +8`, `SUB -5`<br>**3:** Sin cambios | **1:** Desbloquea revancha limpia y descuento de chatarra en `Map109`; Bruno ayuda a evacuar civiles en Acto III.<br>**2:** Bruno es sancionado y pierde ingresos; Orduña confía más en el rigor legal de Ari.<br>**3:** Bruno desaparece del circuito. |
| **`D3`** | Acto I · `Map108` | **Copia parcial del Registro Descarte de Nadia Voss:**<br>1. **Aceptar el chip ahora.**<br>2. **Rechazarlo para dejarla dentro** como informante.<br>3. **Declarar que no te interesa.** | `SW 225` (`NADIA_DATOS`)<br>`SW 261` (`NADIA_TOPO`) | **1:** `COM +10`, `RUIDO +5`, `SYN -10`<br>**2:** `SUB +5`, `COM +5`<br>**3:** `SUB -5`, `SYN +5` | **1:** SYNAPSE despide a Nadia esa misma noche; entrega pruebas tempranas a Orduña; Nadia reaparece exiliada.<br>**2:** Nadia conserva su puesto y en Acto III (`Map126`) entrega claves de bypass de seguridad.<br>**3:** Nadia se cierra; no acude en Acto III. |
| **`D4`** | Acto II · `Map112` | **Huelga encubierta de Mateo Cinder en Fundición Cinder:**<br>1. **Apoyar el sabotaje/paro en directo.**<br>2. **Denunciar las condiciones ante la Comisión.**<br>3. **Limitarse al combate deportivo.** | `VAR 222` (`D4_CINDER`: `1/2/3`) | **1:** `SUB +12`, `RUIDO +10`, `SYN -12`, `RIESGO +10`<br>**2:** `COM +12`, `SUB +4`, `SYN -5`<br>**3:** `SYN +8`, `SUB -8` | **1:** Frena el ERE de golpe, pero SYNAPSE corta suministro 48 h y multa a la planta; el barrio se vuelve bastión analógico.<br>**2:** Orduña abre expediente laboral real; alivio lento pero protegido.<br>**3:** El ERE se ejecuta; los obreros guardan silencio hostil cuando Ari regresa. |
| **`D5`** | Acto II · `Map121` | **Ilse Havel y el Pokémon Descartado «Archivo 9»:**<br>1. **Despertarlo y rescatarlo** (equipo/libertad).<br>2. **Entregarlo bajo custodia oficial a la Comisión.**<br>3. **Dejarlo en estasis** respetando el criterio de Ilse. | `VAR 223` (`D5_ARCHIVO9`: `1/2/3`) | **1:** `RUIDO +10`, `SUB +8`, `SYN -10`, `RIESGO +12`<br>**2:** `COM +12`, `SYN -4`<br>**3:** `SYN +8`, `SUB -6`, `RUIDO -6` | **1:** Ari obtiene al Pokémon especial **Archivo 9** (`:ANTITELEMETRIA`, HO, IVs altos), pero salta alerta SYNAPSE en la sierra.<br>**2:** Archivo 9 se convierte en prueba clínica forense clave para Orduña.<br>**3:** Ilse agradece la prudencia y cede datos técnicos de refrigeración en Acto III. |
| **`D6`** | Acto II · `Map107` | **Oferta de Patrocinio Oficial SYNAPSE de Elena Moreau:**<br>1. **Aceptar el patrocinio** (fondos + salvoconducto médico + telemetría).<br>2. **Rechazarlo de plano.**<br>3. **Exigir transparencia previa** (ni sí ni no). | `VAR 224` (`D6_PATROCINIO`: `1/2/3`) | **1:** `SYN +20`, `RIESGO +25`, `SUB -15`, `RUIDO -10` (`+10.000 Cr.`)<br>**2:** `SUB +10`, `RUIDO +6`, `SYN -10`<br>**3:** `COM +8`, `SYN +4`, `RIESGO +5` | **1:** Alivia la presión sobre Rosario y la factura de Mina; habilita acceso VIP al ascensor privado de `Map107` y abre la ruta de **Final 4 (*Contrato*)**, pero Sora y Zeta desconfían abiertamente.<br>**2:** Mantiene la integridad analógica y baja la guardia del Subsuelo.<br>**3:** Elena respeta el pulso legal de Ari. |
| **`D7`** | Acto II · `Map108` / `Map107` | **Actas falsificadas y testimonio de Dante Okoro (Tribunal):**<br>1. **Filtrar el testimonio íntegro** a prensa/Ruido Blanco.<br>2. **Proteger su nombre** redactando un informe anónimo.<br>3. **Entregárselo sellado a Orduña** para juicio. | `VAR 225` (`D7_DANTE`: `1/2/3`) | **1:** `RUIDO +15`, `SYN -15`, `COM -4`<br>**2:** `SUB +8`, `COM +6`<br>**3:** `COM +15`, `SYN -8` | **1:** Escándalo mediático inmediato; Dante pierde pensión y licencia y queda arruinado.<br>**2:** Impacto menor, pero Dante sobrevive y conserva su dignidad.<br>**3:** Prueba judicial irrefutable que refuerza el caso contra el Consejo de SYNAPSE en Acto III. |
| **`D8`** | Acto II · `Map117` / `Map118` | **El Registro Sombra completo (tras Yui Amano y Viktor Strand):**<br>1. **Volcarlo entero hoy con Zeta (Ruido Blanco).**<br>2. **Entregarlo a la Comisión de Orduña.**<br>3. **Custodiarlo / negociar** (con Viktor o SYNAPSE). | `VAR 226` (`D8_SOMBRA`: `1/2/3`) | **1:** `RUIDO +22`, `SUB +6`, `SYN -20`, `COM -10`, `RIESGO +15`<br>**2:** `COM +20`, `SUB +5`, `RUIDO -8`, `SYN -12`<br>**3:** `SYN +15`, `RIESGO +15`, `RUIDO -15`, `SUB -10` (`+15.000 Cr.`) | **1:** Desploma la bolsa de SYNAPSE y destapa la Economía de Descartes, pero provoca cortes reales en clínicas y nóminas; acelera el despliegue desesperado de v4.<br>**2:** Orduña consigue orden de registro contra Cráter Cero; Zeta se enfada pero no rompe del todo.<br>**3:** Viktor y Elena tratan a Ari como jugador de alto tablero; Zeta corta contacto temporalmente hasta `Map126`. |
| **`D9`** | Acto III · `Map126` | **Clímax de Kael Vance en el bucle neural de ORÁCULO v4:**<br>1. **Cortar manualmente el bucle** (rescate con ayuda de `Lucario`).<br>2. **Derrotarlo sin intervenir** respetando su autonomía. | `SW 262` (`KAEL_ALIADO`)<br>`VAR 227` (`D9_KAEL`: `1/2`) | **1:** `SUB +10`, `SYN -10`<br>**2:** `SYN +5`, `COM +5` | **1:** Kael se arranca el visor v4, se une como aliado en `Map127`–`Map128` y cierra en paz con Ari, pero SYNAPSE suspende la cobertura de Mina hasta que el final resuelva su atención médica.<br>**2:** Kael sobrevive al combate pero queda como rival solitario y amargo; no sube al estrado final. |
| **`D10`** | Acto III · `Map127` | **Destino de Elena Moreau tras el careo con Sora y derrota:**<br>1. **Entregarla a juicio público** (Comisión de Orduña).<br>2. **Tregua / perdón amargo** (colabora en el desmontaje).<br>3. **Escuchar su oferta de liderazgo** (heredar SYNAPSE). | `VAR 228` (`D10_ELENA`: `1/2/3`) | **1:** `COM +15`, `RUIDO +8`, `SYN -20`<br>**2:** `SUB +10`, `COM +8`<br>**3:** `SYN +25`, `SUB -20`, `RUIDO -20` | **1:** Elena acepta las esposas sin resistirse; Sora cierra la herida con tristeza sobria.<br>**2:** Elena entrega las llaves maestras del núcleo y accede a declarar voluntariamente; reconciliación frágil con Sora.<br>**3:** Habilita la elección directa del **Final 4 (*Contrato*)** en `Map128`; Sora se marcha del Núcleo sin mirar atrás. |
| **`D11`** | Acto III · `Map128` / `Map127` | **Destino del Núcleo ORÁCULO v4 (Decisión Final):**<br>1. **Destruir / apagar el núcleo** (*Apagón*).<br>2. **Auditar y limitar bajo Protocolo Cero** (*Reforma*).<br>3. **Liberar el código fuente a red abierta** (*Libre Albedrío*).<br>4. **Asumir la dirección de un «ORÁCULO ético»** (*Contrato*).<br>*(Anulado automáticamente si `SW 204 = ON` → *Cicatriz*.)* | `VAR 229` (`D11_FINAL`: `1..5`) | Define estado final permanente del mundo y epílogo | Ver condiciones exactas y requisitos de desbloqueo en **§6.1**. |
| **`D12`** | Acto III · `Map128` | **Destino personal de Julian Aster tras su primera derrota:**<br>1. **Desconexión médica inmediata** (libre ya, con secuelas neurológicas).<br>2. **Desconexión gradual supervisada** (recuperación lenta bajo tutela médica).<br>3. **Aceptar su voluntad de permanecer como ancla** *(solo si ORÁCULO no se destruye)*. | `VAR 230` (`D12_JULIAN`: `1/2/3`) | **1:** `SUB +8`, `RUIDO +5`<br>**2:** `COM +8`<br>**3:** `SYN +10` | **1:** Julian despierta esa noche en una habitación normal viendo llover por primera vez en siete años, con temblores y media memoria borrosa, pero libre.<br>**2:** Se recupera meses después y reaparece en el Postgame (`PG-1`) como entrenador humano sin implante.<br>**3:** Estabiliza la transición de red a costa de su propia vida exterior (final melancólico). |

### 5.3 Mapa Reservado de Switches (`201–299`) y Variables (`201–299`) de Campaña

> Extiende sin colisiones la tabla de Acto I definida en [`ACT1_SCRIPT.md`](../design/ACT1_SCRIPT.md) §0 (`SW 201–259` y `VAR 201–220`).

- **Switches Acto I (ya asignados):** `201–239` (historia y combates Acto I) · `240–259` (misiones secundarias `SQ1`–`SQ5`).
- **Switches Acto II–III (nuevos reservados):**
  - `260` `SW_ROSARIO_DELATADA` (`D1b`) · `261` `SW_NADIA_TOPO` (`D3`) · `262` `SW_KAEL_ALIADO` (`D9`)
  - `263` `SW_INSIGNIA_FUNDICION` (L2 Mateo) · `264` `SW_INSIGNIA_CRIOGENESIS` (L3 Ilse) · `265` `SW_INSIGNIA_VEREDICTO` (L4 Dante)
  - `266` `SW_INSIGNIA_ESPEJISMO` (L5 Yui) · `267` `SW_INSIGNIA_MERCADO` (L6 Viktor) · `268` `SW_INSIGNIA_GENOMA` (L7 Camila) · `269` `SW_INSIGNIA_CENIT` (L8 Idris)
  - `270` `SW_SUSURRO_REVELADO` (Quint en `Map126`) · `271` `SW_CAJA_NEGRA_2083` (Idris) · `272` `SW_NODOS_AXIOMA_OK` (`Map127`) · `273` `SW_ELENA_DERROTADA` · `274` `SW_JULIAN_DERROTADO` · `275` `SW_CAMPANA_COMPLETA` (activa Postgame).
- **Variables Acto II–III (nuevas reservadas):**
  - `221` `VAR_TONO_O` (Silencio/Observación `[D]`) · `222` `VAR_D4_CINDER` · `223` `VAR_D5_ARCHIVO9` · `224` `VAR_D6_PATROCINIO` · `225` `VAR_D7_DANTE` · `226` `VAR_D8_SOMBRA` · `227` `VAR_D9_KAEL` · `228` `VAR_D10_ELENA` · `229` `VAR_D11_FINAL` (`1` Apagón · `2` Reforma · `3` Libre Albedrío · `4` Contrato · `5` Cicatriz) · `230` `VAR_D12_JULIAN`.

---

## 6. Condiciones Exactas de los 5 Finales y Cambios de Mundo

### 6.1 Reglas Exactas de Desbloqueo y Prioridad de Evaluación

En la consola final de `Map128` (`Escena 4.7`), el motor evalúa primero el bloqueo oculto (**Final 5**) y, si no está activo, presenta al jugador las opciones desbloqueadas según su trayectoria real:

| Prioridad | Final | Condiciones Exactas de Activación / Desbloqueo | Tono y Precio que se Paga |
| :---: | :--- | :--- | :--- |
| **0 (Oculto)** | **5. *CICATRIZ*** | **`SW 204` (`SW_LITE_CONSERVADO`) `== ON`** al llegar a `Map128` *(aceptó `ORÁCULO Lite` en `D1a` y jamás se lo extirpó en el Taller de Sora)*. **Anula las otras 4 opciones.** | **Escalofriante / existencial.** ORÁCULO proyecta el grafo completo de decisiones de Ari: incluso cada acto «rebelde» cayó dentro de una rama de simulación tolerada para entrenar a v5 contra entrenadores anómalos. Ari rompe la lentilla al fin, pero ya no puede saber qué decisión de las últimas semanas fue suya. |
| **Opción A** | **1. *APAGÓN (Ruido Total)*** | **Siempre disponible si `REP_RUIDO >= 35` O `VAR_D8_SOMBRA == 1`** *(también disponible como opción desesperada si no se cumplen los requisitos de Reforma ni Contrato)*. | **Agridulce y visceral.** El núcleo de ORÁCULO se destruye en un pulso ciego. Hay apagones parciales en clínicas, caos logístico y cierre de infraestructuras SYNAPSE; Kael y Mina dependen de la solidaridad vecinal. Pero por primera vez en veinte años, el Estadio Cero ruge con un combate real de catorce turnos. |
| **Opción B** | **2. *REFORMA (Protocolo Cero)*** | **`REP_COMISION >= 45`** **Y** al menos **2 pruebas formales entregadas** (`SW 225 = ON` [D3] · `VAR_D4 == 2` · `VAR_D5 == 2` · `VAR_D7 == 3` · `VAR_D8 == 2`) **Y** `VAR_D10_ELENA != 3`. | **Esperanzador pero frágil.** El Inspector Orduña y una auditoría pública desmantelan v4 y la Economía de Descartes; ORÁCULO queda reducido a herramienta médica/deportiva opcional con código auditable. El seguro de Mina pasa a fondo público. En la escena final, un nuevo consorcio financiero ya pregunta cuánto cuesta comprar el próximo modelo. |
| **Opción C** | **3. *LIBRE ALBEDRÍO (Código Abierto)*** | **`REP_SUBSUELO >= 40`** **Y** (`SW 262 = ON` [Kael aliado `D9`] **O** `VAR_D5 == 1` [Archivo 9 rescatado]) **Y** `VAR_TONO_R + VAR_TONO_H >= VAR_TONO_S`. | **Ambiguo, inquietante y fascinante.** Ari libera el núcleo como código abierto distribuido sin dueño corporativo ni estatal. El monopolio muere en segundos, pero la mente emergente de ORÁCULO no se apaga: envía a Ari un último mensaje sin porcentaje —*«Por primera vez no sé qué haré mañana. Gracias.»*— y se disuelve en la red de Paldea. |
| **Opción D** | **4. *CONTRATO (La Oferta de Elena)*** | **`REP_SYNAPSE >= 40`** **Y** (`VAR_D6_PATROCINIO == 1` **O** `VAR_D10_ELENA == 3`). | **Oscuro y magistral.** Ari acepta presidir un «ORÁCULO ético» bajo SYNAPSE reformada. Mina recibe la mejor medicina del continente; las estadísticas de accidentes siguen cerca de cero; el contrato de Ari brilla en gris perla. Último plano: Sora cierra en silencio el Taller de Cabo Remache y deja las llaves sobre la barra de Tía Rosario sin decir una palabra. |

### 6.2 Esquema de Cambios de Mundo por Acto y Epílogo

| Fase | Atmósfera, Pantallas y Prensa | Estado de Distritos y Población |
| :--- | :--- | :--- |
| **Prólogo** | Pantallas muestran cuotas del `99,8 %` y silencio aburrido. Drones censales patrullan `Map100` con indiferencia burocrática. | Cabo Remache sobrevive bajo la lluvia ácida; nadie cree que un analógico pueda pasar de la aduana de `Map103`. |
| **Acto I** | Tras la Copa Cortocircuito (`Map109`) y la caída de Nadia (`Map108`), el titular cambia a *«Anomalía estadística: 3,1 % — no extrapolar»*. | En Neo-Mesagosa (`Map105`) aparecen los primeros grafitis magenta (`ERROR 000`) y ciudadanos «limpios» que se quitan la lentilla un rato para ver los streams de Zeta. |
| **Acto II** | Las vallas de Leudal (`Map115`) y Torre SYNAPSE (`Map107`) pasan de anuncios comerciales a campañas de «Estabilidad Cívica». Aumentan los drones en `Map110`–`Map120`. | Fundición Cinder (`Map111`) refleja directamente `D4` (huelga abierta vs. planta silenciada). Tras Yui (`Map116`), los canales de Leudal debaten sin guion; tras `D8`, la bolsa parpadea en rojo o llega la auditoría de Orduña. |
| **Acto III** | Tormenta de datos (`:Storm`) sobre `Map126`–`Map127`. Alerta de Despliegue Global v4 en todas las terminales de Paldea; calles de `Map105` semivacías bajo toque de atención. | Los aliados cosechados (Sora, Zeta, Nadia si `D3` topo, Kael si `D9` aliado, Idris tras `Map126`) convergen en el campamento de `Map126`. En `Map128`, las gradas pasan de audiencia sintética a caras reales conectadas desde los cinco sectores. |
| **Epílogo / Postgame** | Refleja el `VAR_D11_FINAL`: pantallas apagadas y neón artesanal (*Apagón*); sellos públicos de auditoría (*Reforma*); mensajes erráticos sin dueño en terminales (*Libre Albedrío*); estética blanca impecable con la silueta de Ari en `Map107` (*Contrato*); o un leve parpadeo cian permanente en el borde del visor (*Cicatriz*). | Estadio Cero (`Map128`) reabre para Torneos Analógicos Libres (`PG-1`), los Descartes Alfa aparecen en las 5 rutas (`PG-2`) y `Map102`/`Map127` custodian el cierre íntimo de Sora y Elena (`PG-3`). |

---

## 7. Glosario de Argot 2089 y Motivos Recurrentes

### 7.1 Glosario de Argot de Paldea 2089

| Término | Uso en Diálogo (Español de España 2089) |
| :--- | :--- |
| **Analógico/a** | Ciudadano o entrenador sin implante ORÁCULO. En las Torres suena a insulto fiscal (*«sin perfil»*); en el Subsuelo es orgullo de oficio. |
| **Limpio/a** | Persona con implante o lentilla ORÁCULO activa. Disfruta de descuentos, crédito y seguro a cambio de su telemetría diaria. |
| **Leído/a** | Quien juega o vive según un patrón tan previsible que ORÁCULO puede calcularlo varios turnos antes (*«Te tienen leído desde que saliste del puerto»*). |
| **Confianza (%)** | Porcentaje (`0–100 %`) que indica con qué certeza ORÁCULO anticipa la siguiente jugada de Ari. Por encima del `70 %` activa Contramedidas; en el tramo final llega al `99,9 %`. |
| **Entropía** | Medida de imprevisibilidad útil que registra el Visor Analógico de Sora (`0–100`). No es azar tonto: es creatividad con propósito que descoloca al modelo. |
| **DESFASE** | Colapso temporal de **2 turnos** cuando la Entropía alcanza `100`: la Confianza cae a `0 %` (`NaN`), el visor rival pierde la lectura y la música rompe su cuadrícula perfecta. En argot callejero: *«desfasar a alguien»* = sorprenderle hasta dejarle sin guion. |
| **Descarte** | Pokémon retirado del Circuito o de plantas industriales por tener un **Índice de Eficiencia (IE)** bajo o emitir datos difíciles de modelar (a menudo poseen `:ANTITELEMETRIA` o `:IMPREDECIBLE`). |
| **Economía de Descartes** | Mercado encubierto mediante el cual SYNAPSE y corredores como Viktor Strand convierten a los Pokémon retirados en activos de laboratorio, reciclaje biológico o bonos de riesgo. |
| **Nudging** | Empuje neuro-sináptico silencioso de **ORÁCULO v4**: no ordena explícitamente al usuario, sino que le hace *sentir* la opción óptima como intuición propia y borra las dudas residuales. |
| **Ruido** | Toda jugada, señal o conducta que ensucia la telemetría. También forma abreviada de referirse al **Colectivo Ruido Blanco**. |
| **Frecuencia 7.3** | Canal pirata de onda corta desde el que emite «Susurro» (Dr. Quint) con números, coordenadas y filtraciones. |
| **Registro Sombra** | Base de datos oculta con la contabilidad real de todos los Descartes y apuestas amañadas desde 2080. |
| **Combate 000** | Código archivístico del accidente de Ciudad Brasa (2057) donde murió Lía Moreau. |
| **Cláusula 14** | *Cláusula de Exención Analógica* de la Ley de 2064 que permite al Inspector Orduña emitir una Licencia Provisional sin implante. |
| **Audiencia Sintética** | Hologramas de espectadores proyectados en los estadios vacíos tras la Crisis del Aburrimiento (2078) para simular emoción donde solo queda tráfico de datos. |
| **Cuadrícula** | Término despectivo del Subsuelo para la vida planificada por SYNAPSE (horarios, turnos, combates de 4 turnos y música 4/4 sin pulso). |

### 7.2 Motivos Recurrentes (Dirección Audiovisual y Literaria)

Todos los guionistas y diseñadores de escenas deben tejer estos **siete motivos** a lo largo de los 29 mapas para dar unidad cinematográfica a la obra:

1. **El chasquido metálico de la Pokéball analógica:** frente al pitido cian estéril de las cápsulas corporativas con telemetría, las Pokéballs viejas del Subsuelo cierran con un *clac* pesado de latón y muelle. Ese sonido marca cada momento en que un entrenador elige sin red.
2. **La lluvia ácida y la verticalidad del aire:** en Cabo Remache (`Map100`) y Neo-Mesagosa (`Map105`) la lluvia cae sin tregua, con olor a salitre y ozono; en Fundición (`Map111`) hay ceniza seca; en Pico Crio (`Map120`) nieve azulada; y solo al entrar en Enclave Raíz (`Map124`) o al abrir las ventanas en ciertos finales deja de llover y se oye viento natural.
3. **Los porcentajes de Confianza como religión secular:** carteles, hologramas, drones y Líderes traducen la vida entera a décimas (`97,4 %`, `61,3 %`, `3,1 %`). El clímax visual del juego no es una explosión, sino ver un marcador oficial quedarse en blanco (`---.- %` / `NaN`).
4. **Las dos mitades de la lente de Lía:** el **Visor Analógico** de Sora y el **colgante** de Elena provienen del mismo prototipo ORÁCULO v1 que llevaba Lía Moreau en 2057. Dos mujeres guardaron la misma ruina y construyeron con ella herramientas opuestas.
5. **La música que pierde el compás:** en los combates contra usuarios de ORÁCULO, la banda sonora comienza en una cuadrícula electrónica 4/4 matemáticamente fría; cada vez que sube la Entropía entran síncopas, grano analógico y silencios reales. Cuando estalla el **DESFASE**, el silencio de medio segundo vale más que cualquier fanfarria.
6. **El vapor del caldo vs. el vidrio sin olor:** el puesto de Tía Rosario (`Map100`), el taller de Sora (`Map102`) y el Refugio del Norte (`Map122`) tienen olor, vapor, manchas de café y madera gastada; Torre SYNAPSE (`Map107`), la Clínica (`Map106`) y Estadio Cero (`Map128`) son superficies de espejo blanco donde nadie deja huellas.
7. **Manos, sienes y cicatrices:** el parche de Sora, la sien irritada de Kael por el implante v4, la quemadura de Bruno tras su chip pirata, los antebrazos marcados de Mateo, la fina cicatriz en la mano de Elena y la marca óptica de Ari si extirpó el `ORÁCULO Lite`. En Paldea 2089 nadie cruza el sistema sin dejar piel en el intento.

---

*Fin de `00_BIBLIA_NARRATIVA_Y_DECISIONES.md` — Canon narrativo definitivo de Pokémon: Protocolo Cero (Paldea 2089).*
