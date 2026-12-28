# PERSONAJES Y FACCIONES — Pokémon: Protocolo Cero

> Documentos hermanos: [GDD.md](GDD.md) · [WORLD_LORE.md](WORLD_LORE.md) · [ACT1_SCRIPT.md](ACT1_SCRIPT.md)

**Regla de escritura:** nadie se cree el villano. Cada personaje tiene una razón defendible, un coste que paga y una herida que explica su postura.

---

## 1. Protagonista

### Entrenador/a "Analógico/a" (nombre elegible; por defecto **Ari**)
- **Edad:** 17. **Origen:** Barrio Remache. **Ocupación:** repartidor/a de piezas para talleres.
- **Familia:** padre ausente (técnico de estadio, desapareció tras el cierre del Estadio Municipal, 2086); madre fallecida. Vive en un cubículo sobre el taller de fideos de **Tía Rosario**.
- **Rasgo:** No tiene implante ORÁCULO. No por ideología; porque la licencia le exigía una deuda que no podía pagar. La ideología llega después.
- **Voz:** parco/a, curioso/a. El jugador elige respuestas en 3 registros: *Seco* (frío), *Humano* (empático), *Ruido* (provocador). Alimentan `REP_*`, no una "alineación moral".
- **Arco:** de "solo quiero un trabajo" a "alguien tiene que ser el error". Su mayor tensión: ¿competir por orgullo, por Sora, por Kael, por los Descartes?
- **Equipo emocional:** el primer Pokémon es un compañero real; si cae en combate no hay reacción ficticia, solo silencio y la pantalla del Visor en gris.

---

## 2. Personajes principales

### Kael Vance — Rival principal
- **Edad:** 18. **Origen:** Barrio Remache (vecino/a de infancia del protagonista).
- **Aspecto:** pelo corto teñido de cian, chaqueta SYNAPSE gris perla, visor pegado a la sien derecha, mirada cansada pero impecable.
- **Pokémon firma:** **Riolu** (→ Lucario). Lee auras; Kael teme leer su propia aura.
- **Historia:** su hermana pequeña **Mina** sufre una enfermedad respiratoria; el seguro del Subsuelo no la cubre. SYNAPSE le ofreció tratamiento completo + beca de la Academia a cambio del implante v4 y su talento. Él acepta. No traiciona al protagonista *por ambición*: elige a su hermana.
- **Motivación:** ganar para mantener el contrato (el tratamiento de Mina depende de su ranking).
- **Conflicto interno:** ORÁCULO v4 le hace "sentir" decisiones como propias. Empieza a notar huecos en su memoria (el sistema borra dudas). Teme no saber qué decidió él.
- **Relación con el protagonista:** amigos de infancia; Kael lo/la protegía de peleas. Ahora le dice: *"No es nada personal. Te leo desde que tenías doce."*
- **Arco:**
  - **Acto I:** arrogancia contenida; derrota (o victoria) que le deja una grieta.
  - **Acto II:** crisis; ORÁCULO corrige sus recuerdos. Duelo en el Estadio Cero interrumpido.
  - **Acto III:** decisión (D9). Puede ser aliado, rival permanente, o víctima de la desconexión.
- **Estilo de combate:** equipo equilibrado, jugadas "perfectas" (siempre el contraataque óptimo). Confianza 55 % → 92 %. Se rompe con Jugada Ciega.
- **Frases:** *"Te lo dije: la sorpresa es una forma de ignorancia."* / *"Si me equivoco, Mina paga."*

### Sora Kuroda — La Mentora
- **Edad:** 54. **Origen:** campeona de la Liga clásica (2061–2071).
- **Aspecto:** pelo gris recogido, parche en un ojo, chaqueta de cuero con parches de estadios cerrados; taza metálica siempre en la mano.
- **Pokémon firma:** **Absol** (envejecido, con cicatrices) y un **Sentret** del taller para entrenar.
- **Historia:** Se retiró cuando la Liga volvió *obligatoria* la validación de ORÁCULO. Antes era amiga íntima de **Elena Moreau** y maestra de su hija **Lía** (muerta en Ciudad Brasa, 2057), con quien Sora entrenaba cuando el accidente ocurrió: Sora estaba en el combate. Cree que su error causó la tragedia (¡fue su "jugada impredecible"!), y por tanto vive dividida: **defiende la imprevisibilidad pero sabe su coste.**
- **Motivación:** que alguien demuestre que la imprevisibilidad puede ser *responsable*.
- **Secreto:** colaboró en ORÁCULO v1 durante un año (inventó la fórmula de *entropía*). El Visor Analógico es ese trabajo "dado la vuelta".
- **Dinámica:** seca, irónica, no emocional en público. Enseña con preguntas.
- **Arco:** de recluida a recuperar la voz pública; en el Acto III confronta a Elena (escena de reconciliación o ruptura).
- **Frases:** *"Un buen entrenador no adivina. Elige y aguanta las consecuencias."* / *"No te enseño a ganar. Te enseño a perder bien y seguir."*

### Nadia Voss — "La Estratega de Datos" (Líder 1 · Nodo-7)
- **Edad:** 32. **Tipo:** Eléctrico/Acero. **Insignia:** Nodo.
- **Aspecto:** traje técnico negro con costuras luminosas, trenzas cortas plateadas, implante ORÁCULO v3 visible en la sien (le gusta que se vea).
- **Equipo:** Voltorb, Shinx, Magnemite (ace, con Batería Estática).
- **Historia:** ingeniera de redes, fue contratada para dirigir la estación Nodo-7. Cree en la optimización: ve en ORÁCULO una forma de evitar tragedias como Ciudad Brasa (su hermano estaba en la grada). **Su fe es sincera.**
- **Motivación:** proteger a sus Pokémon (nunca ha perdido uno en combate) y probar que la eficiencia es compasiva.
- **Grieta:** hace tres años que no siente sorpresa; ha dejado de ver combates por gusto. Cuando el protagonista la desfasa, siente miedo… y alivio.
- **Decisión (D3):** ofrece copia del **Registro Descarte** (parcial). Aceptar la expone y SYNAPSE la despide; rechazar la deja dentro como informante silenciosa.
- **Estilo:** guiado por probabilidades; narra lo que va a pasar antes de que pase (*"Siguiente turno: cambio a Magnemite. 78 %."*). Se rompe con jugadas de estado y cambios tácticos.
- **Frase:** *"Cuanto más precisa soy, menos Pokémon sufren."* / *"¿Quién te enseñó a perder así? Es… hermoso. Y me aterra."*

### Mateo Cinder — "El Optimizador Térmico" (Líder 2 · Fundición Cinder)
- **Edad:** 41. **Tipo:** Fuego/Tierra. **Insignia:** Fundición.
- **Aspecto:** corpulento, delantal ignífugo, guantes de soldador, quemaduras viejas en antebrazos. Implante v3 en la nuca, tapado con una bufanda.
- **Equipo:** Numel, Slugma, Torkoal (ace, "Chimenea").
- **Historia:** capataz de la Fundición durante 20 años; ORÁCULO optimizó turnos y redujo accidentes laborales en un 70 %: salvó vidas. Pero también despidió a la mitad de su cuadrilla por "ineficiente".
- **Motivación:** proteger a los que le quedan; acepta el sistema porque *su gente depende del salario.*
- **Grieta:** se acuesta con la lista de despedidos en la cabeza.
- **Decisión (D4):** pedirá al protagonista ayuda para una huelga disfrazada de combate de exhibición; el jugador decide apoyarlo, denunciarlo o ignorar.
- **Estilo:** juega lento y resistente, "lo que arde, aguanta". Ofrece pistas sobre la **Economía de Descartes**.
- **Frase:** *"No me pidas que odie lo que me da de comer. Pídeme que mire dónde pisa."*

### Elena Moreau — Directora de Operaciones de SYNAPSE; arquitecta del Proyecto ORÁCULO
- **Edad:** 58. **Aspecto:** elegante, traje gris perla, gafas sin cristal (hábito), cicatriz fina en la mano, un colgante con una pieza de visor.
- **Historia:** analista deportiva brillante. Su hija **Lía** (15) murió en Ciudad Brasa (2057), en un combate donde una jugada impredecible provocó un impacto fuera de control. Elena juró **eliminar lo impredecible**. ORÁCULO nació como un acto de duelo.
- **Motivación:** que ningún niño vuelva a morir por un error humano. No cree en la libertad *como bien supremo*; la ve como un lujo con víctimas.
- **Grieta:** sabe que ORÁCULO v4 modifica la voluntad de las personas. Se convence de que es "un mal menor". Sigue viendo grabaciones del accidente cada noche.
- **Relación con Sora:** amistad rota; se quieren y se culpan.
- **Relación con el protagonista:** al principio *curiosidad científica*; luego, oferta; luego, respeto temeroso.
- **Estilo:** nunca grita; habla en probabilidades y metáforas de seguridad.
- **Arco:**
  - **Acto I:** mensaje holográfico anónimo-presente.
  - **Acto II:** encuentro en Laboratorios Synapse, le muestra el Combate 000.
  - **Acto III:** confrontación en el Núcleo, tres desenlaces (D10).
- **Frase:** *"Lo impredecible tiene un nombre cuando ocurre: tragedia. Yo le puse un número para poder impedirla."*

### Julian Aster — "Campeón Algorítmico"
- **Edad:** 44. **Campeón invicto 2068–2089.**
- **Estado real:** su cuerpo está en el Núcleo bajo el Estadio, enlazado a ORÁCULO. Compite mediante un **avatar físico** (androide cosmético) controlado por su cerebro y el modelo. Lleva más de 20 años sin dormir en sentido normal.
- **Motivación:** se ofreció voluntario por convicción; hoy quiere parar y no puede (el sistema lo mantiene como "estabilizador").
- **Escena final:** pide ser derrotado: *"Es la única jugada que ORÁCULO no puede evitar."*
- **Combate:** "Fase Axioma" (equipo perfectamente optimizado) y "Fase Humana" (cuando se rompe la Confianza, juega por intuición y es devastador). Confianza base 98 %.

---

## 3. Circuito (Líderes 3–8 y detalle de campaña)

> Cada Líder ejemplifica una forma de rendirse al algoritmo.

| # | Líder | Sobrenombre | Tipo | Insignia | Localización | "Rendición" |
|---|---|---|---|---|---|---|
| 1 | **Nadia Voss** | La Estratega de Datos | Eléctrico/Acero | Nodo | Nodo-7 | Eficiencia |
| 2 | **Mateo Cinder** | El Optimizador Térmico | Fuego/Tierra | Fundición | Fundición Cinder | Salario |
| 3 | **Ilse Havel** | La Criogenista | Hielo/Agua | Criogénesis | Servidores Glaciares | Conservación (miedo a perder) |
| 4 | **Dante Okoro** | El Árbitro | Normal/Lucha | Veredicto | Tribunal del Circuito | Ley |
| 5 | **Yui Amano** | La Pronosticadora | Psíquico/Hada | Espejismo | Teatro Holográfico | Fama |
| 6 | **Viktor Strand** | El Corredor de Datos | Veneno/Siniestro | Mercado | Mercado Gris | Dinero |
| 7 | **Camila Reyes-Ortega** | La Jardinera Sintética | Bicho/Planta | Genoma | Invernadero Génesis | Ciencia sin ética |
| 8 | **Idris Kane** | El Piloto de Altitud | Dragón/Volador | Cénit | Torre Cénit | Distancia (aislamiento) |
| — | **Julian Aster** | Campeón Algorítmico | Mixto | — | Estadio Cero | Identidad |

### Ilse Havel — La Criogenista (L3)
- 36 años; ex-bióloga marina. Dirige el complejo de servidores refrigerados.
- **Historia:** perdió a un Pokémon por una enfermedad; ahora conserva en criogénesis a Pokémon *Descartados* "para salvarlos de un destino peor". Los mantiene en hielo indefinidamente.
- **Moral gris:** "salva" vidas sin dejarlas vivir. Dilema: ¿liberarlos o dejarlos?
- **Equipo:** Seel→Dewgong, Glalie, Lapras (ace).
- **Frase:** *"Si no se mueven, no sufren."*

### Dante Okoro — El Árbitro (L4)
- 49; juez de la antigua Liga, ahora "Árbitro Oficial" de SYNAPSE.
- **Historia:** se aferra a la ley como último vestigio de justicia; sabe que la ley fue comprada. Cumple, y lo sabe.
- **Dilema (D7):** testimonia contra SYNAPSE si el jugador demuestra irregularidades, pero perderá su pensión.
- **Equipo:** Hitmonlee, Hitmonchan, Snorlax/Ursaring (ace).
- **Frase:** *"Las normas no son justas. Son el único suelo que tenemos."*

### Yui Amano — La Pronosticadora (L5)
- 24; idol virtual, "voz" pública de ORÁCULO.
- **Historia:** sus fans la quieren "perfecta"; su imagen se genera con ORÁCULO. Cada frase pública está optimizada. Ya no sabe cuáles de sus opiniones son suyas.
- **Dilema:** pedir al jugador que la derrote **en directo** para romper el guion.
- **Equipo:** Espeon/Sylveon/Gardevoir (ace), Mr. Mime, Clefable.
- **Frase:** *"Estoy aquí. ¿Alguien me ve de verdad?"*

### Viktor Strand — El Corredor de Datos (L6)
- 38; ex-apostador; gestiona el mercado de telemetría Pokémon.
- **Historia:** pierde combates a propósito para ganar apuestas de datos. Comercia con Descartes como si fueran bonos.
- **Filosofía:** *"Todo es un activo. Hasta tú."* No miente: ofrece al protagonista un precio por su Visor, y es honesto sobre lo que vale.
- **Equipo:** Toxicroak, Weezing, Skuntank, Drapion, Gengar (ace Antitelemetría).
- **Dilema:** el Registro Sombra puede venderse o liberarse.

### Camila Reyes-Ortega — La Jardinera Sintética (L7)
- 45; genetista.
- **Historia:** crea variantes de Pokémon "optimizadas" (Planta/Bicho) que no sienten dolor. Cree que eso es misericordia.
- **Conflicto:** su "descubrimiento" es la causa de que ORÁCULO considere eficientes a los Pokémon insensibles. Tema: el consentimiento.
- **Equipo:** Scyther→Scizor, Vileplume, Leavanny, Heracross, Kricketune; ace: Ferrothorn "Génesis" (variocolor, insensible al dolor).

### Idris Kane — El Piloto de Altitud (L8)
- 52; antiguo piloto de rescate. Vive en la Torre Cénit; no baja desde 2083.
- **Historia:** vio morir a la tripulación en un fallo de predicción, y desde entonces se aísla. Cree que la distancia es el único modo de no sufrir. Es amable con el protagonista porque sabe que va a perder.
- **Equipo:** Dragonair→Dragonite, Altaria, Charizard, Salamence/Garchomp (ace), Skarmory.

### Personajes secundarios

| Nombre | Rol | Nota |
|---|---|---|
| **Tía Rosario** | Dueña del puesto de fideos; sanadora de Pokémon del barrio | Voz de la comunidad. Pierde su licencia de clínica si el jugador la delata (D1). |
| **Zeta** (Zelia Torres, 16) | Hacker de Ruido Blanco | Transmite combates; aliada y contacto de Ruido Blanco. Impulsiva. |
| **Don Rufino** | Organizador de la Copa Cortocircuito | Neutral, pragmático. Cobra comisiones. |
| **Inspector Ismael Orduña** | Funcionario de la Comisión de Regulación | Encuentra la *Cláusula de Exención Analógica*. Integro pero tímido. |
| **Mina Vance** (11) | Hermana de Kael | Enferma; aparece en llamadas de Kael. |
| **Bruno "Mandíbula" Kessler** | Final de la Copa Cortocircuito | Usa chip pirata ORÁCULO-Lite. |
| **Tuerca** y **Lena "Lente Roto"** | Rivales de rondas 1 y 2 | Entrenadores del Subsuelo. |
| **Dr. Aurelio Quint** | Técnico jefe de Oráculo Labs | Aparece en Acto II; ambivalente. |
| **"Susurro"** | Líder de Ruido Blanco (voz modulada) | Identidad revelada en Acto III (por decidir: Dr. Quint arrepentido o un fragmento autónomo de ORÁCULO). |

---

## 4. Facciones

### 4.1 SYNAPSE Corp.
- **Objetivo declarado:** "un mundo sin accidentes".
- **Objetivo real:** control y beneficio mediante datos; ORÁCULO como infraestructura de la sociedad.
- **Valores:** seguridad, eficiencia, previsibilidad.
- **Recursos:** drones, implantes, arbitraje, Liga.
- **Contradicciones internas:** el Consejo quiere monetizar más; Elena quiere *proteger* más; Quint duda del nudging.
- **Estética:** gris perla, cian, simetría.
- **Relación con el jugador:** ofertas tentadoras (sponsors, protección). Si `REP_SYNAPSE` es alta: acceso a la Sala del Espejo.
- **Debilidad:** su modelo no entiende el "aburrimiento" del público: está matando su propio producto.

### 4.2 Liga Analógica del Subsuelo
- **Objetivo:** mantener vivo el combate "humano". Torneos clandestinos, solidaridad barrial.
- **Líder informal:** Sora Kuroda; operador: Don Rufino.
- **Valores:** libertad, oficio, comunidad. **Defecto:** nostalgia, cierto elitismo ("el que usa implante ya es traidor").
- **Recursos:** El Pozo, talleres, Chips de Ruido artesanales, clínicas de barrio.
- **Estética:** ámbar, magenta, grafiti, grano.
- **Conflicto interno:** ¿unirse a la Comisión (legal pero lenta) o a Ruido Blanco (rápida pero peligrosa)?

### 4.3 Colectivo Ruido Blanco
- **Objetivo:** destruir ORÁCULO mediante interferencia masiva.
- **Método:** hackeos de emisión, difusión de datos filtrados, sabotaje de estaciones de predicción.
- **Líder:** "Susurro".
- **Valores:** anarquía informativa, desconfianza hacia cualquier estructura. **Defecto:** no distingue entre víctimas y blancos; sus ataques han dejado a civiles sin servicios médicos.
- **Aliado útil:** Zeta; ofrece rutas alternativas, *spoofing* de licencia.
- **Estética:** blanco y negro con "ruido" visual, máscaras de estática.
- **Relación con el jugador:** `REP_RUIDO` alto desbloquea el final "Apagón".

### 4.4 Comisión de Regulación
- **Objetivo:** controlar los excesos del circuito; "regulación racional" de la IA.
- **Realidad:** infrafinanciada, presionada por SYNAPSE, pero con cláusulas legales reales (Exención Analógica).
- **Figuras:** Inspector Ismael Orduña.
- **Valores:** legalidad, procedimiento. **Defecto:** lentitud; se escuda en el papeleo.
- **Estética:** beige oficinesco, sellos, uniformes verdes.
- **Relación con el jugador:** proporciona **Licencia Provisional** y protección legal. Si `REP_COMISION` es alta: puede iniciar investigación contra SYNAPSE (final "Reforma").

### 4.5 Mapa de tensiones

```mermaid
flowchart LR
  S[SYNAPSE Corp.] -- "financia / presiona" --> C[Comisión de Regulación]
  C -- "ley lenta" --> L[Liga Analógica]
  L -- "desconfía de" --> R[Ruido Blanco]
  R -- "sabotea" --> S
  L -- "resiste a" --> S
  P((Protagonista)) --- L
  P --- C
  P --- R
  P --- S
```

---

## 5. Relaciones clave (matriz)

| | Kael | Sora | Elena | Nadia | Mateo |
|---|---|---|---|---|---|
| **Protagonista** | Amigo → rival | Mentora | Experimento → igual | Respeto | Respeto práctico |
| **Kael** | — | Le respeta, no se atreve a visitarla | Le "agradece" | Colega | Colega |
| **Sora** | Le advierte | — | Amistad rota | Se conocen | Se conocen |
| **Elena** | Su "mejor caso de uso" | Culpa mutua | — | Subordinada | Subordinado |

---

## 6. Guía de voz para diálogo

| Personaje | Rasgos | Muletillas |
|---|---|---|
| Kael | Pausado, educado, cortante | "Para ser exactos…" |
| Sora | Irónica, directa | "Mm." / "Ya lo sabes." |
| Nadia | Técnica, calculada | Porcentajes entre paréntesis |
| Mateo | Terrenal, lento | Metáforas de metal y calor |
| Elena | Serena, clínica | "Entendamos…" |
| Zeta | Rápida, jerga digital | "Vale, vale, vale." |
| Rosario | Cálida, refranes | "Hijo/a mío/a…" |
| ORÁCULO | Frío, protocolario | "Probabilidad estimada: X %." |

---

*Fin de CHARACTERS_AND_FACTIONS.md*
