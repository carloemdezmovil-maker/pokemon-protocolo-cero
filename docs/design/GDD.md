# POKÉMON: PROTOCOLO CERO — Documento de Diseño de Juego (GDD)

> Versión 1.0 · Base técnica: **La Base de Sky (Pokémon Essentials v21.1)** · Idioma de referencia: español
> Documentos hermanos: [WORLD_LORE.md](WORLD_LORE.md) · [CHARACTERS_AND_FACTIONS.md](CHARACTERS_AND_FACTIONS.md) · [ACT1_SCRIPT.md](ACT1_SCRIPT.md)

---

## 1. Visión general

**Pitch (una frase):** En 2089 una IA predictiva llamada ORÁCULO ha resuelto los combates Pokémon; tú eres el último entrenador *analógico* y tu arma es lo único que ningún modelo puede calcular: la imprevisibilidad humana.

**Género:** JRPG de captura y combate por turnos (fangame de Pokémon), tono **cyberpunk serio y adulto**.
**Público objetivo:** jugadores de 16+ que crecieron con Pokémon y buscan un enfoque maduro: temas de vigilancia, deuda, mercantilización de la vida y libre albedrío. Sin violencia gráfica gratuita, sin humor infantil, sin mascotas "monas" de relleno.
**Plataformas:** PC (Windows/Linux, teclado + mando) y Android/tablet (táctil). Ver §11.
**Duración estimada:** 25–35 h (historia principal), 50 h+ con contenido opcional.

### 1.1 Qué es y qué NO es

| Sí es | No es |
|---|---|
| Un Pokémon con un sistema de combate adicional (Entropía vs. Confianza) | Un rediseño completo de las reglas de tipos/estadísticas |
| Una historia política-íntima con zonas grises | Una historia de "malvados" que quieren dominar el mundo |
| Un mundo vertical (Subsuelo → Torres) con identidad visual fuerte | Un mundo abierto sin estructura |
| Respeto a los Pokémon como seres con agencia | Pokémon-mascota sin consecuencias |

---

## 2. Pilares de diseño

1. **Lo impredecible es poder.** Cada sistema (combate, exploración, diálogo) premia la creatividad sobre la optimización. El jugador siempre puede "romper el modelo".
2. **Cada líder es una pregunta, no un obstáculo.** Cada líder de circuito representa una forma de rendirse al algoritmo (comodidad, seguridad, fama, dinero…) y el combate es también un argumento.
3. **Zonas grises.** Nadie en SYNAPSE es un villano de caricatura. El jugador debe entender a quien derrota, y a veces decidir si perdonarle.
4. **Verticalidad social.** El mundo se asciende literalmente: de las calles bajo la lluvia ácida del Subsuelo a las Torres de Neón y la azotea del Estadio Cero. Cada altura cambia luz, música y lenguaje.
5. **Claridad primero.** Un sistema nuevo solo funciona si se lee de un vistazo: medidores, colores y sonidos distintos para Entropía, Confianza y DESFASE, también en móvil.

---

## 3. Bucle de juego (Game Loop)

### 3.1 Micro-bucle (minutos)
`Explorar → Encontrar Pokémon salvaje / entrenador → Combatir (generar Entropía) → Recompensa (XP, objetos, datos) → Curar (Centro / Punto de Datos) → Explorar`

### 3.2 Meso-bucle (una zona, 1–3 h)
`Llegar a distrito → Conocer facción local → Misiones/puzzles de zona (infiltración, caza de señal) → Prueba de entrada del Gimnasio (de circuito) → Combate de Líder → Decisión moral → Insignia + MT + avance narrativo`

### 3.3 Macro-bucle (campaña)
`Reputación (Subsuelo / SYNAPSE / Comisión / Ruido Blanco) → desbloquea servicios, zonas y finales → 8 Insignias → Estadio Cero → Campeón Algorítmico → Epílogo según decisiones`

### 3.4 Economía del jugador
- **Créditos (₿ → "Cr.")**: moneda ordinaria. Tiendas del Subsuelo venden objetos analógicos; tiendas SYNAPSE venden objetos "optimizados" con telemetría (baratos pero te rastrean: sube *Perfil de Riesgo*).
- **Datos (Fragmentos de Telemetría)**: moneda secundaria; se obtiene escaneando/capturando Pokémon y venciendo rivales. Se usa para mejorar el Visor Analógico y fabricar objetos (Chip de Ruido, Inhibidor de Señal).
- **Perfil de Riesgo (0–100)**: cuanto más usas servicios SYNAPSE, más te conocen; afecta a *Confianza inicial* del rival (+hasta 10%) — ver §5.6.

---

## 4. Estructura narrativa (3 actos)

Resumen; el detalle de escenas del Acto 1 está en [ACT1_SCRIPT.md](ACT1_SCRIPT.md).

### Acto I — "Analógico" (Subsuelo → Nodo-7) · ~6–8 h
Barrio Remache, Distrito Bajo. El protagonista rechaza el implante ORÁCULO Lite. Sora Kuroda le entrega su primer Pokémon y el **Visor Analógico**. Kael Vance, ex-mejor amigo, regresa fichado por SYNAPSE; el primer combate muestra qué significa ser leído. El protagonista gana notoriedad en la **Copa Cortocircuito** (torneo clandestino) y consigue una licencia provisional por una cláusula legal olvidada. Primera Insignia: **Nadia Voss** (Nodo-7, Eléctrico/Acero).
**Cierre:** Elena Moreau contacta personalmente al protagonista. La ofrece un contrato. Es la primera vez que la corporación le teme.

### Acto II — "Ruido" (Circuito oficial, Insignias 2–5) · ~10–12 h
Ascenso por las Torres. Mateo Cinder (Insignia 2), Ilse Havel (3), Dante Okoro (4), Yui Amano (5). El jugador descubre la **Economía de Descartes**: Pokémon que ORÁCULO clasifica como "ineficientes" son retirados del circuito y "reciclados". El **Colectivo Ruido Blanco** ofrece métodos radicales; la **Comisión de Regulación** ofrece un camino legal lento. Kael sufre su propia crisis: ORÁCULO v4 empieza a corregir sus recuerdos de forma silenciosa. **Punto medio:** el protagonista visita los Laboratorios Synapse y comprende que ORÁCULO ya no solo predice: *influye* (nudging).
**Cierre:** Kael y el protagonista se enfrentan en el Estadio Cero Semifinal; el combate se interrumpe porque ORÁCULO "pausa" la partida.

### Acto III — "Desfase" (Insignias 6–8, Estadio Cero) · ~8–10 h
Viktor Strand (6), Camila Reyes-Ortega (7), Idris Kane (8). Revelación: el **Campeón Algorítmico, Julian Aster**, es un humano enlazado al núcleo de ORÁCULO. Elena Moreau explica su motivación (ver CHARACTERS). El jugador llega al Estadio Cero.
**Clímax:** combate final con el Campeón; después, decisión final sobre ORÁCULO (ver §7.3).
**Epílogo:** el mundo cambia según la decisión; Kael, Sora y Elena tienen destinos distintos.

### Diagrama de progresión

```mermaid
flowchart TD
  P[Prólogo: Barrio Remache] --> S[Taller de Sora: inicial + Visor]
  S --> K[Combate 1: Kael]
  K --> C[Copa Cortocircuito]
  C --> L[Licencia provisional]
  L --> N[Insignia 1: Nadia Voss]
  N --> A2[Acto II: Insignias 2-5]
  A2 --> A3[Acto III: Insignias 6-8]
  A3 --> E[Estadio Cero: Campeón Algorítmico]
  E --> F{Decisión final}
  F --> F1[Apagar ORÁCULO]
  F --> F2[Reformar ORÁCULO]
  F --> F3[Ruido total: liberar el núcleo]
  F --> F4[Aceptar la oferta de Elena]
```

---

## 5. Sistema central: ORÁCULO vs. ENTROPÍA

> Esta sección es **especificación de diseño**. Las cifras son valores iniciales de balance; los scripts de combate (agente de Ruby) deben exponerlos como constantes editables en un único módulo (`module ProtocoloCero::Balance`).

### 5.1 Resumen para el jugador (texto de tutorial)
- Los rivales corporativos llevan **ORÁCULO**: calculan tu siguiente movimiento. Su **Confianza de Predicción** (0–100 %) mide cuánto te "tienen leído".
- Tu **Visor Analógico** convierte lo inesperado en **Entropía** (0–100). Cuando la Entropía llega a 100 provocas **DESFASE**: ORÁCULO falla durante **2 turnos**.

### 5.2 Medidores

| Medidor | Quién | Rango | Dónde se ve | Color |
|---|---|---|---|---|
| **Confianza de Predicción** | Rival con ORÁCULO | 0–100 % | Barra sobre el panel de datos del rival | Cian → Rojo al bajar |
| **Entropía** | Jugador (equipado con `:VISORANALOGICO`) | 0–100 | Barra vertical en el lado del jugador | Magenta/Neón |
| **DESFASE** | Estado | 2 turnos | Efecto de glitch + icono parpadeando | Blanco con ruido |

Los combates **sin ORÁCULO** (salvajes, Subsuelo) no muestran Confianza; la Entropía sí puede acumularse pero tiene efecto reducido (ver 5.7).

### 5.3 Confianza de Predicción: qué hace en combate (diseño)

Confianza inicial = `Base del rival` + `Perfil de Riesgo del jugador / 10` (máx. +10) − `Modificadores de Antitelemetría` (ver 5.8).

| Tramo | Estado ORÁCULO | Efecto para el rival (IA) |
|---|---|---|
| **70–100 %** | *Lectura total* | IA en máxima habilidad (skill 100). **Contramedida:** si repites la misma categoría de movimiento dos turnos seguidos, el rival reduce un 25 % el daño de ese movimiento y recupera +10 % Confianza. Elige cambios óptimos con antelación. |
| **40–69 %** | *Lectura parcial* | IA estándar (skill 80). Sin Contramedida. |
| **1–39 %** | *Lectura degradada* | El 30 % de los turnos el rival elige acción subóptima aleatoria. Telegrafías desaparecen. |
| **0 % (DESFASE)** | *Colapso* | Ver 5.5 |

La Confianza baja con cada jugada impredecible del jugador (ver tabla de Entropía) a razón de **−1 % por cada 2 puntos de Entropía generados**, y sube en cada Contramedida. Esto hace que acumular Entropía tenga un doble efecto: acerca el DESFASE y degrada la IA gradualmente (feedback constante).

### 5.4 Entropía: cómo se gana y se pierde

**Ganancia (por turno, se acumula; tope +25/turno):**

| Acción del jugador | Entropía | Notas |
|---|---|---|
| Movimiento de **estado** que se ejecuta con éxito | +8 | Incluye mejoras, estados alterados, terreno |
| **Cambio táctico**: cambiar de Pokémon *después* de que el rival eligiera un movimiento superefectivo contra tu activo (el cambio absorbe el golpe) | +12 | Cambios "gratuitos" sin presión: +4 |
| **Novedad**: usar un movimiento no utilizado en los últimos 3 turnos | +6 | |
| **Disrupción**: `Interferencia`, `Cortacircuito`, Intimidación-like, moves que alteran stats/objeto/habilidad del rival | +15 | Dan además efecto propio |
| **Jugada Ciega** (`:JUGADACIEGA`) | +20 | Movimiento de coste: no puedes ver el resultado hasta ejecutarse |
| **Sinergia no óptima**: ganar un intercambio usando un movimiento que *no* era la opción de mayor daño esperado | +5 | Se evalúa con la tabla de tipos |
| **Chip de Ruido** (objeto de batalla) | +10 | 1 uso por combate |
| **Inhibidor de Señal** (objeto de batalla) | Reduce Confianza −15 % inmediatamente | No da Entropía |

**Pérdida:**
- −5 por turno en el que el jugador elige el **movimiento de mayor daño esperado** *y* es el mismo que el turno anterior ("jugada de manual").
- −10 cuando el rival ejecuta Contramedida con éxito.
- Reinicio parcial tras DESFASE (ver 5.5).

**Habilidades relacionadas:**
- `:IMPREDECIBLE`: los efectos secundarios y el orden del turno no son anticipables; +50 % de Entropía por acciones de este Pokémon.
- `:ANTITELEMETRIA`: el Pokémon no cuenta para el Perfil de Riesgo y reduce un 10 % la Confianza inicial del rival.

### 5.5 DESFASE (estado de 2 turnos)

Cuando Entropía = 100:
1. Animación de glitch (0.8 s máximo; saltable) y SFX distintivo. El texto: *"¡DESFASE! El modelo de ORÁCULO se ha corrompido."*
2. Confianza se fija a 0 % y **durante 2 turnos**:
   - El rival elige acciones al azar entre las legales (excluyendo la peor evaluada).
   - El rival **no puede cambiar de Pokémon** salvo forzado.
   - Los ataques del jugador infligen **×1.3** de daño y no pueden ser anticipados (sin Contramedida, sin Protección predictiva de IA).
   - Si el rival es un entrenador de élite (Líder o superior), un 20 % de los turnos *pierde la acción* ("ORÁCULO está reconstruyendo el modelo").
3. Tras DESFASE → **Recalibración**: Entropía vuelve a **25**, la Confianza vuelve al **60 % de su valor base** y cada DESFASE posterior en el mismo combate genera −10 % de Entropía por jugada (ORÁCULO "aprende").
4. Un combate tipo Líder está diseñado para permitir **1–2 DESFASES**; los combates de jefe final, hasta 3.

### 5.6 Estrategia de diseño: qué buscamos
- **Anti-optimización:** jugar la "opción matemáticamente mejor" cada turno hace que ORÁCULO te lea mejor. El jugador debe mezclar roles.
- **No obliga a un solo estilo:** los equipos de estado/cambios, los de disrupción y los de "sorpresas" alcanzan el DESFASE por rutas distintas.
- **Curva de dificultad (Confianza base sugerida):**

| Rival | Confianza base | Entropía necesaria para DESFASE |
|---|---|---|
| Kael (combate 1, Acto I) | 55 % | 100 (tutorial: se explica en vivo) |
| Entrenadores SYNAPSE genéricos | 40–60 % | 100 |
| Nadia Voss (L1) | 70 % | 100 |
| Mateo Cinder (L2) | 75 % | 100 |
| Líderes 3–5 | 80 % | 100 |
| Líderes 6–8 | 85–90 % | 100 |
| Kael (final) | 92 % | 100 |
| Campeón Algorítmico | 98 % | 100 (3 DESFASES requeridos para romper la "Fase Axioma") |

### 5.7 Combates sin ORÁCULO
Pokémon salvajes y entrenadores del Subsuelo: no hay Confianza. La Entropía se muestra pero actúa como "Impulso": al llegar a 100 desencadena un **Impulso de Sorpresa** (+1 prioridad en el siguiente turno y ×1.2 de daño). Esto enseña el medidor sin trivializar.

### 5.8 Requisitos de interfaz (para el agente de UI)
- Barra de **Confianza** sobre el nombre del rival; marca de umbrales 40/70.
- Barra de **Entropía** vertical junto al Pokémon del jugador; efecto de pulso cerca de 100.
- Indicador de **telegrafía ORÁCULO**: un icono pequeño que *parpadea* sobre el movimiento que ORÁCULO cree que usarás, visible al elegir movimiento si Confianza ≥ 70 % y el jugador tiene Visor equipado (el Visor muestra *su* lectura incorrecta: se vuelve parte del juego, el jugador ve la predicción y decide apartarse).
- Número flotante de ganancia de Entropía (`+8`, `+15`) para refuerzo inmediato.
- Opciones de accesibilidad: modo daltónico (formas distintas además de colores), reducir glitch/flash.

### 5.9 Progresión del Visor Analógico
El Visor mejora con Datos (3 niveles):
- **Nv1 (inicial):** ver Confianza y la predicción de ORÁCULO.
- **Nv2 (tras Insignia 2):** +10 % de ganancia de Entropía por disrupción; ve el "motivo" de la predicción.
- **Nv3 (tras Insignia 5):** DESFASE dura 2 turnos pero el primero es *gratis* (el rival pierde la acción).
Las mejoras se compran/construyen en el Taller de Sora (hub).

---

## 6. Pokémon, captura y equipo

- **Dex:** el juego usa el Pokédex nacional de Essentials, con **Pokédex Regional "Neo-Vértex"** curada por zonas (agente PBS). Prioridad a especies que encajen en el tono (Eléctricos/Acero, Veneno, Siniestro, Psíquico, Fantasma, Fuego industrial…).
- **Captura:** se mantiene; los Pokémon se capturan en "Zonas Salvajes" (túneles, chatarrerías, parques abandonados). Los **Pokémon "Desechados"** (ex-activos de SYNAPSE) aparecen en el Subsuelo con la marca `Descarte` y habilidades ocultas más fuertes.
- **Los Pokémon como seres con agencia:** los Pokémon reaccionan a decisiones del jugador (felicidad, lealtad). En la Confianza de ORÁCULO, los Pokémon de felicidad alta son *menos predecibles* (+3 % Entropía), reforzando el vínculo emocional.
- **Starters sugeridos:** Houndour (Siniestro/Fuego), Timburr (Lucha), Zorua (Siniestro) — ver ACT1_SCRIPT. Cada uno es útil contra uno u otro Líder del Acto I y II para mostrar que no hay "elección incorrecta".

---

## 7. Decisiones morales y ramificaciones

### 7.1 Principios
- **No hay barra "bueno/malo".** Hay reputaciones de facción y decisiones con consecuencias materiales.
- **Pocas pero pesadas:** ~12 decisiones mayores en toda la campaña, ninguna evaluada explícitamente por el juego.
- **Reversibilidad limitada:** las decisiones del Acto I afectan escenas del Acto II/III pero no bloquean el progreso.

### 7.2 Reputaciones (variables)
| Variable | Qué mide | Efecto |
|---|---|---|
| `REP_SUBSUELO` (0–100) | Lealtad de la Liga Analógica | Tiendas, MT raras, aliados en Acto III |
| `REP_SYNAPSE` (0–100) | Cercanía con la corporación | Ofertas de Elena, descuentos, *pero* aumenta Perfil de Riesgo |
| `REP_COMISION` (0–100) | Cumplimiento regulatorio | Acceso legal a zonas, protección contra detención |
| `REP_RUIDO` (0–100) | Cercanía al Colectivo Ruido Blanco | Hackeos, rutas alternativas, finales radicales |

### 7.3 Decisiones principales (catálogo)

| # | Acto | Decisión | Consecuencias |
|---|---|---|---|
| D1 | I | Aceptar o no el **ORÁCULO Lite** gratis (Prólogo) | Si lo aceptas, empiezas con SYNAPSE+; no puedes usar el Visor Analógico... salvo si lo desactivas en el Taller (final alternativo "Cicatriz") |
| D2 | I | Perdonar o delatar al **piloto ilegal de chip pirata** (final de la Copa) | `REP_SUBSUELO` ±; desbloquea o cierra tienda en Barrio Remache |
| D3 | I | **Datos de Nadia**: aceptar su copia de telemetría de Descartes o dejar que la conserve | Aceptar: pruebas tempranas (Comisión), Nadia es despedida. Rechazar: Nadia sigue dentro como aliada silenciosa |
| D4 | II | Ayudar a Mateo Cinder en la fundición o denunciar condiciones | Afecta destino del barrio Fundición |
| D5 | II | **Rescatar o capturar** a un Pokémon Descartado ("Archivo 9") | Equipo/aliado; Ruido Blanco vs. Comisión |
| D6 | II | Aceptar patrocinio SYNAPSE tras Insignia 4 | Más recursos / pierde confianza del Subsuelo |
| D7 | II | Qué filtrar a la prensa (testimonio de Dante Okoro) | Comisión actúa / Dante cae |
| D8 | III | Compartir o no el **Registro Sombra** completo | Desencadena un colapso del circuito o una reforma gradual |
| D9 | III | Destino de **Kael** (salvarle del bucle de ORÁCULO v4, o derrotarlo de nuevo) | Kael aliado / Kael rival permanente |
| D10 | III | Cómo tratar a **Elena Moreau** | Juicio, perdón, o aliarse |
| D11 | III | Liberar o apagar el *núcleo* | Decide final |
| D12 | III | Destino de **Julian Aster** | Final personal |

### 7.4 Finales (resumen)
1. **Apagón (Ruido total):** ORÁCULO se destruye. Los torneos vuelven a ser caos; SYNAPSE colapsa, pierdes tiempo de infraestructura. Final agridulce.
2. **Reforma (Protocolo Cero):** ORÁCULO queda como herramienta opcional bajo auditoría. Final "esperanzador pero frágil".
3. **Libre albedrío (Distribución abierta):** ORÁCULO se libera y pasa a ser código público (la IA elige). Final ambiguo.
4. **Contrato (la oferta de Elena):** el protagonista acepta liderar el circuito con ORÁCULO "ético". Final oscuro (la corporación se queda).
5. **Cicatriz (final oculto):** si aceptaste el implante en D1 y no lo revertiste; ver "ACT1_SCRIPT".

---

## 8. Mundo y progresión

- **Estructura:** hub-and-spoke vertical. **Barrio Remache** (hub del Subsuelo) conecta con túneles a cada distrito inferior; las Torres de Neón se ascienden por ascensores públicos (requieren Licencia).
- **Zonas del juego (resumen):** Barrio Remache, Callejón Analógico, Línea 0 (metro abandonado), El Pozo (arena clandestina), Nodo-7 (Gimnasio 1), Fundición Cinder (Gimnasio 2), Servidores Glaciares (3), Tribunal del Circuito (4), Teatro Holográfico (5), Mercado Gris (6), Invernadero Génesis (7), Torre Cénit (8), Estadio Cero y Laboratorios Synapse. Descripción detallada en [WORLD_LORE.md](WORLD_LORE.md).
- **Niveles de enemigo (guía):** Insignia 1: 11–15 · I2: 16–21 · I3: 22–26 · I4: 27–31 · I5: 32–37 · I6: 38–43 · I7: 44–49 · I8: 50–56 · Campeón: 58–64.
- **Candados:** Licencia de Entrenador (Acto I), Pase de Torre (Acto II), Clave Cénit (Acto III). Se refuerzan con *niveles tope* configurables (Level Cap sugerido de Essentials v21).

### 8.1 Insignias (nombres)
1. **Nodo** — Nadia Voss
2. **Fundición** — Mateo Cinder
3. **Criogénesis** — Ilse Havel
4. **Veredicto** — Dante Okoro
5. **Espejismo** — Yui Amano
6. **Mercado** — Viktor Strand
7. **Genoma** — Camila Reyes-Ortega
8. **Cénit** — Idris Kane

---

## 9. Tono visual y sonoro

### 9.1 Dirección de arte
- **Paleta base:** negro azulado, gris cemento húmedo, **cian eléctrico** (ORÁCULO / corporativo), **magenta/ámbar** (analógico, cálido, humano). Regla: *lo corporativo es frío y simétrico; lo analógico es cálido, desordenado y con ruido.*
- **Subsuelo:** lluvia ácida, neones rotos, cables colgando, cartelería en español con mezcla de idiomas, mercados de chatarra, vapor.
- **Torres de Neón:** hologramas, vidrio, simetría perfecta, silencio. Anuncios de ORÁCULO dictando *"Probabilidad de victoria: 91.2 %"*.
- **Laboratorios Synapse / Estadio Cero:** blanco quirúrgico y superficies de espejo.
- **Tilesets:** estilo pixel art 32×32 con luces dinámicas (capas de glow). Evitar estética "Pokémon alegre". Los sprites de personajes: ropa técnica, parches, visores.
- **Interfaz:** HUD de combate con marcos finos, tipografía monoespaciada para datos de ORÁCULO y una sans humanista para texto. Todo lo analógico usa texturas de ruido/grano.
- **Efectos:** *glitch* breve en DESFASE; scan-lines ligeras opcionales.

### 9.2 Dirección sonora
- **Subsuelo:** synthwave oscuro, bajos analógicos, percusión industrial, ambiente de lluvia y metales.
- **Torres:** ambient sintético, pads fríos, pulsos 4/4 minimalistas.
- **Combates ORÁCULO:** loops rítmicos *demasiado* regulares (cuadrícula perfecta) que **se rompen** (swing, silencios) conforme sube la Entropía. Este "des-cuantizado" es la señal sonora de que el jugador gana.
- **DESFASE:** corte de audio con *bitcrush* + silencio breve + golpe grave.
- **Voces:** sin doblaje; "voz" de ORÁCULO como bips y voz sintética opcional (frases cortas, en español neutro).
- **Mezcla Android:** limitar capas simultáneas; assets en OGG, 44.1 kHz, loops <2 MB.

### 9.3 Tono narrativo
Frases cortas, adultas, con ironía seca. Prohibido: chistes infantiles, "¡Vamos amigo!", onomatopeyas de dibujos. Permitido: dudas, cansancio, cinismo, ternura contenida.

---

## 10. Sistemas de apoyo

- **Pokédex → "Registro":** entradas de Pokédex con texto de campo desde la perspectiva del Subsuelo o de SYNAPSE (la misma especie tiene dos descripciones: *"Ficha Corporativa"* y *"Nota de Campo"*).
- **Diario de Operaciones:** registro de misiones y decisiones (UX: recordatorio de "qué hacer ahora").
- **PC / Almacenamiento:** "Nube Residual" con estética de terminal.
- **Centros Pokémon:** "Puntos de Recuperación" (Subsuelo: clínica de Rosario / Torres: Estación Synapse) con distinta dinámica de rastreo.
- **Objetos clave:** `:VISORANALOGICO`, `Licencia Provisional`, `Pase de Torre`, `Clave Cénit`, `Pase Analógico`.
- **Objetos temáticos:** `Inhibidor de Señal`, `Chip de Ruido`, `Batería Estática` (objeto equipado: +Entropía por movimiento eléctrico; ver PBS).
- **Movimientos temáticos:** `Interferencia` (reduce Confianza), `Jugada Ciega`, `Cortacircuito` (anula habilidad / objeto del rival 3 turnos).
- **Sistema de rastreo (opcional, Acto II+):** las zonas de SYNAPSE tienen cámaras predictoras; el jugador debe moverse de forma irregular (mini-puzzle de sigilo).

---

## 11. UX y plataformas (PC y Android/tablet)

### 11.1 Principios
1. **Dos esquemas, un solo diseño:** toda la interfaz se diseña *touch-first* (objetivos ≥ 48 dp) y teclado/mando se añaden como capa.
2. **Nada oculto bajo hover:** no hay tooltips solo con ratón. Mantener pulsado = info (tooltip) en móvil.
3. **Lectura a 6″:** fuente mínima 16 px a 640×480 base escalado; contraste AA mínimo.

### 11.2 Controles
| Acción | PC (teclado/mando) | Android/tablet |
|---|---|---|
| Moverse | Flechas/WASD · D-pad | Joystick virtual flotante (izq.) |
| Confirmar/Hablar | Z / Enter · A | Botón A grande (der.) o toque en NPC |
| Cancelar | X / Esc · B | Botón B |
| Menú | C / Esc · Y | Botón Menú (esquina sup. der.) |
| Correr | Shift · X | Alternar auto-correr (opción) |
| Combate: elegir movimiento | Flechas + Z | Toque directo sobre movimiento |
| Ver predicción ORÁCULO | Tecla V · botón L | Botón "Visor" dedicado |

Todos los botones táctiles reposicionables y con opacidad ajustable.

### 11.3 Combate en móvil
- Panel de movimientos en 2×2 con botones grandes; Confianza/Entropía legibles sin zoom.
- Botón de **velocidad ×2** de animaciones y opción "saltar animación de DESFASE".
- Confirmación en dos pasos solo para acciones irreversibles (Huir, Usar objeto raro).

### 11.4 Rendimiento
- Objetivo: 60 FPS en PC; 30 FPS estables en gama media Android (4 GB RAM).
- Shaders/efectos de iluminación con **ajuste "Calidad"** (Alta/Media/Baja).
- Resolución lógica sugerida 512×384 (Essentials) escalada; evitar capas de glow a pantalla completa en "Baja".
- Guardado automático al cambiar de mapa/zona principal + guardado manual; guardado seguro ante cierre de la app.

### 11.5 Accesibilidad
- Modo daltónico, reducir destellos, velocidad de texto, subtítulos de SFX críticos ("¡DESFASE!").
- Textos de diálogo con fondo oscuro 80 % de opacidad.
- Opciones de dificultad: *Narrativa* (Confianza −20 %), *Estándar*, *Algoritmo* (Confianza +10 %, sin Entropía pasiva).

---

## 12. Contratos técnicos para el resto del equipo

| Elemento | ID / Nombre | Notas |
|---|---|---|
| Objeto clave | `:VISORANALOGICO` | Debe estar en el bolso para ver medidores |
| Objetos | `Inhibidor de Señal`, `Chip de Ruido`, `Batería Estática` | IDs a definir en PBS (propuesta: `:INHIBIDORSENAL`, `:CHIPRUIDO`, `:BATERIAESTATICA`) |
| Movimientos | `Interferencia`, `Jugada Ciega`, `Cortacircuito` | Propuestas: `:INTERFERENCIA`, `:JUGADACIEGA`, `:CORTACIRCUITO` |
| Habilidades | `Impredecible`, `Antitelemetría` | Propuestas: `:IMPREDECIBLE`, `:ANTITELEMETRIA` |
| Interruptores/variables | Rango **201–299** (switches) y **201–299** (variables) reservado para esta campaña | Tabla completa para Acto I en ACT1_SCRIPT.md §0 |
| Constantes de combate | `ProtocoloCero::Balance` | Valores de §5 |
| Estado de combate | `battle.pc_confianza[side]`, `battle.pc_entropia`, `battle.pc_desfase_turnos` | Propuesta de nombres para el agente de Ruby |

---

## 13. Alcance y riesgos

| Riesgo | Mitigación |
|---|---|
| Complejidad del sistema ORÁCULO/Entropía | Tutorial progresivo en Acto I; todo con números visibles |
| Balance (DESFASE demasiado fácil/difícil) | Constantes en un solo módulo; dificultad opcional |
| Alcance (8 gimnasios + campeón) | Acto I completo en vertical slice; actos II–III en documentos y plantillas |
| Rendimiento en Android | Opciones de calidad, assets comprimidos |
| Tono maduro vs. clasificación | Sin contenido gráfico explícito; temas adultos tratados con seriedad (PEGI 12–16) |

### Vertical Slice recomendado
Prólogo → Taller de Sora → Combate 1 con Kael → Copa Cortocircuito → Nodo-7 → Nadia Voss. (= ACT1_SCRIPT.md)

---

*Fin del GDD v1.0*
