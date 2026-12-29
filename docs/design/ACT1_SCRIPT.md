# ACTO 1 — "ANALÓGICO" · Guion jugable

> Documentos hermanos: [GDD.md](GDD.md) · [WORLD_LORE.md](WORLD_LORE.md) · [CHARACTERS_AND_FACTIONS.md](CHARACTERS_AND_FACTIONS.md) · [ACT1_SIDEQUESTS.md](ACT1_SIDEQUESTS.md) · [MAP_BLUEPRINTS_ACT1.md](../world/MAP_BLUEPRINTS_ACT1.md)
> Duración objetivo: 6–8 h. Nivel del jugador al terminar (curva canónica): 20–22 (Nadia Voss).

**Convenciones de escritura**
- `\PN` = nombre del jugador (código de texto de Essentials). `\c[n]` colores de Essentials (sugeridos: `\c[1]` azul = ORÁCULO, `\c[2]` rojo = alerta, `\c[6]` ámbar = Subsuelo).
- `[SFX:]`, `[BGM:]`, `[FX:]` = notas de sonido/efecto; los nombres de archivo los resuelve el agente de audio.
- **ELECCIÓN** = Mostrar opciones. Tres registros de respuesta: **(S)eco**, **(H)umano**, **(R)uido**; cada elección suma +1 a `VAR_TONO_S/H/R` (cosmético, y sirve para variar reacciones menores).
- Los bloques `EVENTO:` están escritos para pasar directamente a RPG Maker XP/Essentials: página, condición, activador, comandos.
- Los textos son cortos (≤ 3 líneas por cuadro) para caber en pantalla móvil.

---

## 0. TABLA MAESTRA DE INTERRUPTORES Y VARIABLES (Acto I)

Rango reservado de la campaña: **Interruptores 201–299 · Variables 201–299.** (Evitar los rangos usados por Essentials y por *La Base de Sky*; el coordinador debe verificar colisiones con `Settings.rb` antes de importar.)

### 0.1 Interruptores

| ID | Nombre | Significado |
|---|---|---|
| 201 | `SW_PROLOGO_COMPLETO` | Prólogo terminado |
| 202 | `SW_NOMBRE_ELEGIDO` | El jugador ya eligió nombre/género |
| 203 | `SW_RECHAZO_LITE` | **D1.** ON = rechazó el ORÁCULO Lite; OFF = lo aceptó |
| 204 | `SW_LITE_CONSERVADO` | ON = aceptó Lite *y* se negó a quitárselo en el taller (rama "Cicatriz") |
| 205 | `SW_TALLER_VISITADO` | Entró al Taller de Sora |
| 206 | `SW_INICIAL_ELEGIDO` | Tiene su primer Pokémon |
| 207 | `SW_VISOR_ENTREGADO` | Tiene `:VISORANALOGICO` |
| 208 | `SW_TUTORIAL_ENTROPIA_OK` | Completó combate tutorial con Sora |
| 209 | `SW_KAEL1_PENDIENTE` | Kael espera en el Callejón (autorun) |
| 210 | `SW_KAEL1_COMPLETO` | Combate con Kael terminado (gane o pierda) |
| 211 | `SW_KAEL1_GANADO` | El jugador ganó a Kael |
| 212 | `SW_LINEA0_ABIERTA` | Puerta de Línea 0 abierta |
| 213 | `SW_SEGUNDO_POKEMON` | Equipo con ≥ 2 Pokémon (requisito del torneo) |
| 214 | `SW_TORNEO_INSCRITO` | Inscrito en la Copa Cortocircuito |
| 215 | `SW_TORNEO_R1` | Ronda 1 ganada |
| 216 | `SW_TORNEO_R2` | Ronda 2 ganada |
| 217 | `SW_TORNEO_FINAL` | Final ganada |
| 218 | `SW_TORNEO_CAMPEON` | Premios entregados |
| 219 | `SW_BRUNO_PERDONADO` | **D2.** ON = perdonó a Bruno; OFF = lo delató |
| 220 | `SW_LICENCIA_PROVISIONAL` | Tiene la Licencia Provisional |
| 221 | `SW_NODO7_ACCESO` | Pasó el control de acceso de Nodo-7 |
| 222 | `SW_NODO7_PUZZLE_OK` | Resolvió el sigilo de Nodo-7 |
| 223 | `SW_NADIA_DERROTADA` | Derrotó a Nadia |
| 224 | `SW_INSIGNIA_NODO` | Tiene la Insignia Nodo |
| 225 | `SW_NADIA_DATOS` | **D3.** ON = aceptó la copia del Registro Descarte |
| 226 | `SW_ELENA_CONTACTO` | Elena ya contactó al jugador |
| 227 | `SW_ACTO1_COMPLETO` | Fin del Acto I |
| 228 | `SW_ZETA_ALIADA` | Zeta es contacto permanente |
| 229 | `SW_ROSARIO_CLINICA` | Clínica de Rosario disponible (curar Pokémon gratis) |
| 230 | `SW_BATALLA_ORACULO` | **Sistema:** el próximo combate usa Confianza/Entropía. Se apaga al terminar el combate |
| 231 | `SW_BATALLA_TUTORIAL` | **Sistema:** el combate muestra textos de tutorial |
| 232 | `SW_BATALLA_CHIP_PIRATA` | **Sistema (`008_BossCinematics.rb`):** el rival usa el modo "chip pirata" (se fríe al primer DESFASE) |
| 233 | `SW_DESFASE_LOGRADO_1` | Provocó su primer DESFASE (logro/diálogo) |
| 234 | `SW_FORZAR_DESCARTE` | **Sistema (`009_LinkCableAndDescarte.rb`):** fuerza que el próximo encuentro salvaje sea «Descartado» (HO + ≥ 2 IVs 31) |
| 235 | `SW_NODO7_NODO_ALFA` | Puzle `[085]` Nodo-7: consola Alfa puenteada (desactiva barrera `L1`) |
| 236 | `SW_NODO7_NODO_BETA` | Puzle `[085]` Nodo-7: consola Beta puenteada (desactiva barrera `L2`) |
| 237 | `SW_NODO7_NODO_GAMMA` | Puzle `[085]` Nodo-7: consola Gamma sobrecargada (desactiva barrera `L3`) |
| 238 | `SW_MERCADO_INHIBIDOR_OK` | `[082]` Callejón del Silicio: hardware inicial obtenido con Zeta (abre acceso a `[083]`) |
| 239 | `SW_KAEL2_SYNAPSE_OK` | `[084]` Plaza SYNAPSE: 2º combate contra Kael (`RIVAL_ORACULO,Kael,1`) superado |
| 240–259 | `SW_SQ1..SQ5_*` | **Reservado — Misiones Secundarias del Acto I** (4 switches por misión; ver [ACT1_SIDEQUESTS.md](ACT1_SIDEQUESTS.md) §0) |

### 0.2 Variables

| ID | Nombre | Rango/valores |
|---|---|---|
| 201 | `VAR_ACTO` | 1–3 |
| 202 | `VAR_ESCENA` | ID de progreso (ver tabla §0.3) |
| 203 | `VAR_ENTROPIA_FINAL` | 0–100; la escribe el combate al terminar |
| 204 | `VAR_CONFIANZA_BASE` | 0–100; **se escribe antes de cada combate ORÁCULO** (lectura por el sistema) |
| 205 | `VAR_DESFASES_COMBATE` | nº de DESFASES en el último combate (lo escribe el sistema) |
| 206 | `VAR_DESFASES_TOTAL` | acumulado de campaña |
| 207 | `VAR_INICIAL` | 1 = Houndour · 2 = Timburr · 3 = Zorua |
| 208 | `VAR_TORNEO_RONDA` | 0–3 |
| 209 | `REP_SUBSUELO` | 0–100 (inicial 10) |
| 210 | `REP_SYNAPSE` | 0–100 (inicial 0) |
| 211 | `REP_COMISION` | 0–100 (inicial 0) |
| 212 | `REP_RUIDO` | 0–100 (inicial 0) |
| 213 | `VAR_PERFIL_RIESGO` | 0–100 (inicial 0; +30 si aceptó Lite) |
| 214 | `VAR_TONO_S` | contador de respuestas Secas |
| 215 | `VAR_TONO_H` | contador de respuestas Humanas |
| 216 | `VAR_TONO_R` | contador de respuestas Ruido |
| 217 | `VAR_KAEL1_RESULTADO` | 0 pendiente · 1 ganó · 2 perdió |
| 218 | `VAR_NADIA_RESULTADO` | 0 pendiente · 1 ganó sin DESFASE · 2 ganó con DESFASE · 3 ganó tras perder antes |
| 219 | `VAR_NODO7_ALERTAS` | veces detectado por cámaras (0–3) |
| 220 | `VAR_TEMP` | scratch |

### 0.3 `VAR_ESCENA` (checkpoints)
`0` Inicio · `10` P-02 · `20` P-04 · `30` Taller · `40` Inicial elegido · `50` Tutorial OK · `60` Kael1 · `70` Línea 0 · `80` Copa · `90` Licencia · `100` Nodo-7 · `110` Nadia · `120` Fin Acto I.

### 0.4 Objetos clave y tácticos del Acto I
`:VISORANALOGICO` (Sora) · `:PASEANALOGICO` (Sora) · `:LICENCIAPROVISIONAL` (Orduña) · `:CHIPRUIDO` (equipado, Sora / SQ-4) · `:INHIBIDORSENAL` (equipado, Zeta / Mercado / SQ-1) · `:BATERIAESTATICA` (usable en combate, Zeta antes de Bruno / SQ-3) · `:CABLEENLACE` (*Cable Enlace Analógico*, SQ-3, evoluciona `Gurdurr`, `Haunter`, etc. en solitario) · MT con `:CORTACIRCUITO` (Nadia).
> **Misiones secundarias del Acto I:** ver [ACT1_SIDEQUESTS.md](ACT1_SIDEQUESTS.md) (5 encargos estilo Eric Lostie registrados en `ProtocoloCero::QuestLog`, switches `240–259`).

---

# PRÓLOGO

## P-01 · "Predicción" (secuencia inicial, no jugable)
**Mapa:** pantalla de cinemática. **BGM:** pulso sintético frío, 4/4 perfecto.
**Evento:** *Autorun*, Interruptor `SW_PROLOGO_COMPLETO` = OFF. Mostrar imagen fija de una pantalla agrietada con la transmisión del Estadio Cero.

> *[Imagen: Estadio Cero casi vacío; gradas con siluetas repetidas (audiencia sintética). Panel ORÁCULO sobre la cancha.]*
> **Locutor sintético:** "Final del Circuito Oficial, turno uno. Campeón Julian Aster contra el retador Park."
> **\c[1]ORÁCULO:\c[0]** "Probabilidad de victoria del Campeón: 97,4 %. Jugada esperada: *Placaje Férreo*."
> *[El Pokémon del Campeón ejecuta exactamente eso. Silencio. Una única persona aplaude en la grada.]*
> **Locutor:** "Y como estaba previsto… el Campeón conserva su título."
> *[FX: la pantalla parpadea. Se ve el reflejo de un rostro.]*
> **Voz (\PN, en off):** "Lo vi ocurrir antes de que ocurriera. Otra vez."

**Cierre:** fundido a negro → "POKÉMON: PROTOCOLO CERO" → P-02.
**Notas:** botón "Saltar" visible tras 3 s (móvil: toque largo). Permitir saltar solo si hay partida previa.

---

## P-02 · Cubículo de \PN (nombre y género)
**Mapa:** `Remache_Cubiculo` (4×6). **BGM:** lluvia + sintetizador suave.
**EVENTO:** *Autorun* tras P-01. Fija `VAR_ESCENA` = 10.

1. [Texto] *Lluvia contra el aluminio. La pantalla del cubículo sigue repitiendo el final.*
2. **Selección de aspecto:** mostrar opciones "Opción A / Opción B" (sprites de entrenador/a) → Script: `pbChangePlayer(n)`.
3. **Nombre:** Script: `pbTrainerName` (por defecto **Ari**). Fija `SW_NOMBRE_ELEGIDO`.
4. **Selector de Dificultad (estilo *Pokémon Añil*, `007_LostieQOL.rb`):**
   - Script: `ProtocoloCero::Difficulty.choose_difficulty_prompt`
   - Opciones mostradas al jugador:
     - **Modo Historia (`:STORY`)**: narrativa cyberpunk sin farmeo (Confianza ORÁCULO −15 %, Entropía ×1.25, sin Level Cap).
     - **Modo Estándar (`:STANDARD`, por defecto)**: experiencia equilibrada base + Level Cap suave opcional.
     - **Modo Experto (`:EXPERT`)**: Reto Analógico (Confianza +10 % tope 98, Entropía ×0.85, Level Cap estricto por Insignias y sin curación de Mochila en combates de entrenador).
   - *Nota al jugador:* «Puedes cambiar el modo de dificultad en cualquier momento desde el Menú de Pausa → Opciones → Dificultad o en la terminal del Taller de Sora.»
5. Un mensaje en el móvil viejo del jugador:

> **Rosario (mensaje de voz):** "Hijo/a mío/a, ya son las siete y las ollas no se vigilan solas. Baja, que hoy hay trabajo… y noticias."

6. **Objetos del cubículo (eventos de interacción, opcionales):**
   - *Fotografía del padre:* "Mi padre, en el Estadio Municipal. Antes de que lo cerraran."
   - *Visor roto:* "Un visor ORÁCULO v1 sin lente. Me lo dejó mi padre. No funciona. Nunca funcionó."
   - *Cartel de deudas:* "Deuda de licencia: 48.200 Cr. Seguiría creciendo aunque no hiciera nada."

7. Salida: puerta del cubículo → `Remache_Puesto` (activa `VAR_ESCENA` = 15).

---

## P-03 · Puesto de Tía Rosario
**Mapa:** `Remache_Puesto`. **BGM:** `Remache_Dia` (guitarra eléctrica con reverb, lluvia).
**EVENTO:** NPC *Rosario*, activador *Botón de acción*, condición `VAR_ESCENA` = 15.

> **Rosario:** "Mira quién baja con cara de no haber dormido. Siéntate, que te sirvo."
> **Rosario:** "¿Has visto la tele? Otra final sin sorpresas. Mi sobrino ni la miró."
> **\PN:** *(ELECCIÓN)*
> - **(S)** "Ya sabía el resultado."
> - **(H)** "Me gustaría que alguien, alguna vez, perdiera."
> - **(R)** "Apuesto a que mañana aciertan otra vez. Qué asco."
> *(Reacción breve de Rosario según tono; mismo avance.)*
> **Rosario:** "Hoy vuelve Kael. Lo anunciaron en el barrio: *Joven talento de Remache regresa como Embajador SYNAPSE.* Han puesto carteles hasta en mi puerta."
> **Rosario:** "Cuando se fue… tú no dijiste nada. Él tampoco. Pero te vi mirar la estación."
> **Rosario:** "Anda, reparte esto a la tienda de piezas de la esquina, y vuelve con vida."

**Acción:** Rosario entrega 1 *Paquete de Piezas* (objeto temporal).
**Tutorial implícito:** movimiento, interacción, menú. Mostrar pistas de control (PC/táctil) la primera vez.

---

## P-04 · El censo (D1)
**Mapa:** `Remache_Calle`. **BGM:** `Remache_Dia`. Fija `VAR_ESCENA` = 20.
**EVENTO:** *Contacto con el jugador* en la esquina, un **dron de Seguridad Cívica** (sprite flotante, luz cian).

> **Dron:** "\c[1]Censo Voluntario de Optimización.\c[0] Ciudadano sin perfil detectado. Distrito: Remache."
> **Dron:** "Se le ofrece \c[1]ORÁCULO Lite\c[0] sin coste. Beneficios: descuentos de transporte, seguro básico, acceso a licencias. Instalación: 4 segundos."
> **Dron:** "Perfil estimado de ciudadano analógico: probabilidad de impago, 61,3 %."

**ELECCIÓN (D1):**
- **Aceptar el implante Lite.**
  - Texto: *Una lentilla fría se acopla a tu ojo. El mundo se llena de porcentajes.*
  - `SW_RECHAZO_LITE` = OFF · `VAR_PERFIL_RIESGO` += 30 · `REP_SYNAPSE` += 10.
  - Mostrar un instante la HUD de ORÁCULO sobre los transeúntes ("Fulano: probabilidad de mentir 12 %").
  - Dron: "Gracias. Su perfil ha sido actualizado."
- **Rechazar.**
  - `SW_RECHAZO_LITE` = ON · `REP_SUBSUELO` += 5.
  - Dron: "Rechazo registrado. Se aplicará *Prioridad Baja* en servicios."
- **Preguntar el precio real.** (Opción informativa; vuelve al menú.)
  - Dron: "El servicio es gratuito. Los datos recopilados son propiedad de SYNAPSE Corp."

**Después (ambas ramas) — Escena P-05 "Zeta":**
**EVENTO:** *Autorun* tras la elección. Un parpadeo en el dron.

> *[SFX: ruido de estática. El dron gira sobre sí mismo.]*
> **Dron:** "Error… probabilidad… indeterminada…"
> **Voz (megáfono hackeado):** "¡Vale, vale, vale! Uno… dos… ya está. ¡No me mires así, que te estoy salvando el día!"
> *[Aparece Zeta bajando de una escalera de incendios: chaqueta con parches, antena casera.]*
> **Zeta:** "Te llevaba siguiendo desde ayer. Eres \PN, el/la del paquete de piezas. El/la que no tiene perfil. Eso es casi un milagro."
> **\PN:** *(ELECCIÓN)*
> - **(S)** "¿Qué quieres?"
> - **(H)** "Gracias por lo del dron."
> - **(R)** "¿Me estabas espiando? Qué profesional."
> **Zeta:** "Quiero que vayas a ver a alguien. Callejón Analógico, tras el contenedor nueve. Dile que te manda Zeta. No le gusta la gente que no se anuncia."
> **Zeta:** "Y si te preguntan… esto nunca pasó. Lo grabé yo, y lo borré yo."
> *[Zeta desaparece por los tejados.]*
> **Si `SW_RECHAZO_LITE` = OFF:** **Zeta:** "…Ah. Ya te han puesto la lentilla. Mala suerte. Llévala bien cubierta. Sora no tiene paciencia."

**Estado:** Activa `SW_LINEA0_ABIERTA` = OFF; mapa `Remache_Callejon` accesible. `VAR_ESCENA` = 25.
**Mini-misión:** entregar el paquete en la tienda de la esquina (NPC *Tendero Pau*): recompensa 300 Cr. y 3 Pociones. Tendero: "Dicen que ya no hay combates de verdad. Pero a mí me gusta mirar… cuando hay."

---

# ACTO 1.1 — EL TALLER DE SORA

## S-01 · Callejón Analógico
**Mapa:** `Remache_Callejon` → `Taller_Sora`. **BGM:** `Subsuelo_Taller` (bajo analógico, reloj de pared).
**EVENTO:** *Contenedor nº 9* (empuje). Pequeño puzzle de entrada: el contenedor se mueve (Autorun de empuje) y revela un portón con mirilla.

> **Portón (voz):** "Nombre."
> **\PN:** "\PN. Me manda Zeta."
> **Portón:** "Zeta manda a muchos. Entra… pero deja el ruido en la puerta."
> *[SFX: cerrojo.]*

## S-02 · Sora
**Mapa:** `Taller_Sora`. Fija `SW_TALLER_VISITADO` = ON; `VAR_ESCENA` = 30.
**EVENTO:** Autorun al entrar. Sora (de espaldas) soldando una lente.

> **Sora:** "Cierra la puerta. Los drones oyen mejor que la gente."
> **Sora:** *(sin girarse)* "Tienes el paso de alguien que no mira datos. Eso es raro."
> **Sora:** "Soy Sora Kuroda. Si has venido a pedirme un autógrafo, la tienda de recuerdos está cerrada desde 2071."
> **\PN:** *(ELECCIÓN)*
> - **(S)** "No vengo por un autógrafo."
> - **(H)** "Mi padre veía sus combates."
> - **(R)** "¿La campeona que se rindió?"
> **Respuestas de Sora:**
> - (S): "Mejor."
> - (H): "…Los de antes tenían sonido de verdad. Gracias por decirlo."
> - (R): "(sonríe) Directa. Seguro que acabas mal. O muy bien."

**Rama D1 — si `SW_RECHAZO_LITE` = OFF (llevas la lentilla):**
> **Sora:** *(se gira)* "…Ah. Lo llevas puesto."
> **Sora:** "ORÁCULO Lite. Gratis. Siempre es gratis lo que te cuesta lo que eres."
> **ELECCIÓN:**
> - **"Quitármela."** → Sora extrae la lente con unas pinzas. `SW_RECHAZO_LITE` = ON, `VAR_PERFIL_RIESGO` −20. *"Cuidado: no se puede revertir del todo, deja marca."* (efecto cosmético: icono de cicatriz en la ficha del entrenador).
> - **"Conservarla (por ahora)."** → `SW_LITE_CONSERVADO` = ON. **Sora:** "Es tu ojo. Pero en este taller, no mientas: el Visor funcionará a medias mientras lleves eso." *(Efecto: −50 % de Entropía mientras `SW_LITE_CONSERVADO` esté ON; se puede revertir visitando a Sora.)*

> **Sora:** "Siéntate. Te voy a contar cómo se acaba un deporte."

**Exposición (3 cuadros, saltable):**
> **Sora:** "ORÁCULO empezó como un asistente. Una pantalla. Un consejo. Y funcionó: nadie volvió a lesionarse."
> **Sora:** "Luego vino la validación obligatoria. Y después… los combates ya no tenían sorpresa. Un combate sin sorpresa es un trámite."
> **Sora:** "Yo me fui. Y tú has venido. ¿Para qué?"
> **\PN:** *(ELECCIÓN)*
> - **(S)** "Necesito dinero."
> - **(H)** "Quiero saber qué se siente al decidir de verdad."
> - **(R)** "Quiero romper algo."
> **Sora (según tono):** (S) "Honesto. Empieza por ahí." / (H) "Eso no se enseña. Se descubre." / (R) "Rompe lo correcto, y no a quien no debes."

---

## S-03 · Elección de inicial
**Mapa:** `Taller_Sora`, mesa central con tres cápsulas.
**EVENTO:** *Botón de acción* en cada cápsula (Ev. A, B, C). Condición: `SW_INICIAL_ELEGIDO` = OFF. Sora comenta antes de que elijas.

> **Sora:** "No son 'iniciales'. Son Pokémon que nadie quiso. Descartados por el circuito. Los recojo, los curo y espero a alguien que no los lea mal."
> **Sora:** "Mira bien. No hay respuesta correcta. Solo una que no sabrás evaluar hasta que la pagues."

### Opciones (sugeridas; estadísticas y movimientos finales a cargo de PBS)

| Cápsula | Pokémon | Tipo | Nivel | Perfil | Nota narrativa |
|---|---|---|---|---|---|
| A | **Houndour** | Siniestro/Fuego | 5 | Ofensivo, impulsivo | "Un perro de seguridad descartado por 'comportamiento agresivo impredecible'." Habilidad sugerida: `:ANTITELEMETRIA` (oculta) |
| B | **Timburr** | Lucha | 5 | Duro, paciente | "Operario de obra industrial. Tiene el brazo roto de un contrato." Ventaja contra Acero (Nadia) |
| C | **Zorua** | Siniestro | 5 | Astuto, impredecible | "Zorua de feria. Era el 'truco' de una caravana. ORÁCULO lo marcó 'ineficiente' por no repetir patrones." Habilidad sugerida: `:IMPREDECIBLE` (oculta) |

**Diálogo al examinar una cápsula** (mismo formato; reemplazar nombre):
> *[Se abre la cápsula. El Pokémon te observa con desconfianza.]*
> **Sora:** "¿Este?" *(ELECCIÓN: Sí / No)*
> **Si Sí:** Script: `pbAddPokemon(:HOUNDOUR, 5)` (o según opción) · `VAR_INICIAL` = 1/2/3 · `SW_INICIAL_ELEGIDO` = ON · Apodo opcional (`pbNicknamePokemon`).

**Reacciones de Sora al elegir:**
- **Houndour:** "Se quemó el pelo de la cola en un contrato. No le gusta la gente con prisas."
- **Timburr:** "Lleva vigas que no son suyas desde que nació. Dale algo que sea solo suyo."
- **Zorua:** "Miente por oficio. Si te dice que está bien, no lo está. Si te dice que está mal, a lo mejor tampoco."

> **Sora:** "Pon un nombre si quieres. Un nombre es lo primero que ORÁCULO no sabe predecir."
> *[SFX: Pokémon cry. FX: pequeño destello ámbar.]*
**Estado:** `VAR_ESCENA` = 40.

---

## S-04 · El Visor Analógico
**EVENTO:** Autorun tras S-03. Sora abre un cajón con un visor de lente única, remendado con cinta.

> **Sora:** "Esto es lo que hago cuando no duermo."
> **Sora:** "ORÁCULO te mira y calcula qué vas a hacer. Mi visor… mira cuánto se equivoca ORÁCULO sobre ti."
> **Sora:** "No te dice qué jugar. Solo mide la Entropía: lo imprevisible que eres."
> *[Sora te pone el visor. FX: la pantalla muestra dos barras: Confianza (cian) y Entropía (magenta).]*
> **Sora:** "Cuando la Entropía llega a cien, ORÁCULO falla durante dos turnos. Lo llamamos **Desfase**."
> **Sora:** "Eso no significa que ganes. Significa que te ve con claridad menos tiempo."
> **\PN:** *(ELECCIÓN)*
> - **(S)** "¿Y si me predice igual?"
> - **(H)** "¿Funciona siempre?"
> - **(R)** "Suena a trampa."
> **Sora (S):** "Entonces pierdes. Y aprendes por qué." / **(H):** "Con humanos, a veces. Con Pokémon… más." / **(R):** "Es trampa para quien juega con ventaja. Tú no la tienes."

**Estado:** Entrega `:VISORANALOGICO` (key item) · `SW_VISOR_ENTREGADO` = ON. Mostrar mensaje de objeto clave. Tutorial de pantalla: "Los medidores aparecerán en combate contra rivales con ORÁCULO."

---

## S-05 · Combate de entrenamiento (tutorial de Entropía)
**Mapa:** `Taller_Sora` (zona de pruebas, suelo gris).
**Rival:** Sora, con **Sentret Lv. 5** ("Chispa").
**Reglas:** `SW_BATALLA_ORACULO` = ON · `SW_BATALLA_TUTORIAL` = ON · `VAR_CONFIANZA_BASE` = 60 · Combate no letal (si el equipo cae, Sora cura y repite).
Script: `setBattleRule("canLose")` + `TrainerBattle.start(:TUTORIAL_SORA, "Sora", 0)` (id sugerido; PBS).

**Pre-combate**
> **Sora:** "Voy a simular a ORÁCULO. No te preocupes: yo no calculo, repito patrones."
> **Sora:** "Primera lección: **Mira cómo sube la Confianza cuando haces lo evidente.**"

**Textos de tutorial en combate (ganchos para el agente de Ruby):**
- *Turno 1 (antes de elegir movimiento):* "ORÁCULO predice: **Tu ataque más fuerte** (82 %). Haz otra cosa."
- *Al usar un movimiento de estado con éxito:* "**+8 Entropía.** Las jugadas de estado confunden el modelo."
- *Al usar un movimiento nuevo (Novedad):* "**+6 Entropía.** ORÁCULO no esperaba ese movimiento."
- *Si usa dos veces seguidas el mismo ataque:* "**Contramedida.** ORÁCULO adapta su defensa. −10 Entropía."
- *Entropía ≥ 70:* "Falta poco. Una jugada ciega, un cambio o una interferencia pueden bastar."
- *Al provocar DESFASE:* "**¡DESFASE!** ORÁCULO pierde el modelo durante 2 turnos."

**Post-combate**
> **Sora:** "Has jugado limpio. Quiero decir: has jugado sucio. Es lo mismo aquí."
> **Sora:** "Toma. No es un regalo, es una herramienta."
**Recompensas:** 5 Poké Balls · 3 Pociones · 1 `:CHIPRUIDO` · `SW_TUTORIAL_ENTROPIA_OK` = ON · `SW_DESFASE_LOGRADO_1` = ON si hubo DESFASE · `VAR_ESCENA` = 50.

---

# ACTO 1.2 — EL PRIMER COMBATE CONTRA KAEL

## K-01 · Reencuentro en el Callejón
**Mapa:** `Remache_Callejon` (entrada del taller). **BGM:** `Kael_Tema` (piano sobrio + percusión cuantizada).
**EVENTO:** *Autorun*. Condición: `SW_TUTORIAL_ENTROPIA_OK` = ON, `SW_KAEL1_COMPLETO` = OFF. Al salir del taller, `SW_KAEL1_PENDIENTE` = ON.

*[Kael espera apoyado en la pared, uniforme SYNAPSE impecable. Un dron pequeño lo flanquea.]*

> **Kael:** "No me ha costado encontrarte. Siempre vas por el mismo camino cuando dudas."
> **Kael:** "Vaya. Sin implante. Sigues siendo tú."
> **\PN:** *(ELECCIÓN)*
> - **(S)** "Hola, Kael."
> - **(H)** "Te echaba de menos."
> - **(R)** "Bonita chaqueta. ¿Viene con correa?"
> **Kael (S):** "Educado. Bien." / **(H):** "…Y yo. Aunque ya no importa." / **(R):** "(ligera sonrisa) Es la primera vez en meses que alguien me dice algo que no estaba previsto."

> **Kael:** "Me han nombrado Embajador del Circuito. Mi primera obligación era venir a verte."
> **Kael:** "Mina está bien. Mejor. El tratamiento funciona."
> *(Pausa. Su voz baja.)* "No hubo otra forma. Lo sabes."
> **Kael:** *(señala el visor de \PN)* "Eso es una lente v1 invertida. Sora. Todavía sigue con eso."
> **Kael:** "Un combate. Ahora. Sin público. Solo para que sepas qué hay al otro lado de esa lente."
> **\PN:** *(ELECCIÓN)*
> - **"Acepto."**
> - **"Esto no tiene sentido."** → Kael: "Lo tendrá. No te preocupes." *(Aceptar es obligatorio; la negativa inicia igualmente el combate con un cuadro de texto adicional.)*

**Estado:** `VAR_ESCENA` = 60.

## K-02 · Combate: Kael Vance (1)
**Reglas:**
- `SW_BATALLA_ORACULO` = ON · `SW_BATALLA_TUTORIAL` = OFF · `VAR_CONFIANZA_BASE` = **55** (+ `VAR_PERFIL_RIESGO`/10, máx +10).
- 1 Pokémon cada uno: Kael **Riolu Lv. 6** (movimientos: Placaje/Golpe Cabeza… *ajustar a PBS*, Contraataque).
- Preferencia de diseño: la IA de Kael *anticipa* el movimiento más fuerte del jugador y se defiende con Contraataque.
- No game over: si el jugador pierde, la escena continúa (`setBattleRule("canLose")`).

**Ganchos de diálogo en combate:**
- *Inicio:* **Kael:** "Probabilidad de que elijas el ataque más fuerte: 74 %." *(Aparece como texto de batalla.)*
- *Cuando Confianza ≤ 40 %:* **Kael:** "…Algo falla. No lo estoy viendo."
- *DESFASE:* **Kael:** "¿Qué…? Mi visor… va con retraso. *(se lleva la mano a la sien)*"
- *Si Kael gana:* **Kael:** "88 %. Lo vi venir."

**Resultados** (escribe `VAR_KAEL1_RESULTADO`):

### Si el jugador gana (`VAR_KAEL1_RESULTADO` = 1, `SW_KAEL1_GANADO` = ON)
> **Kael:** *(respira hondo)* "Dos turnos. Dos turnos sin ver. No es mucho… pero lo sentí."
> **Kael:** "Es como cuando oyes tu propia voz grabada y no te reconoces."
> **Kael:** "No se lo diré a nadie. Pero no vuelvas a hacerme esto en público."
> **Kael:** "Los Pokémon se mantienen sobre los datos. El tuyo… *(mira a tu compañero)* …lo has hecho distinto."
> `REP_SUBSUELO` += 5.

### Si el jugador pierde (`VAR_KAEL1_RESULTADO` = 2)
> **Kael:** "Lo siento. No quería ganar así."
> **Kael:** "Mi visor te leyó antes de que decidieras. Tú *sabías* que ibas a hacerlo. Y lo hiciste igual. Eso es lo peor."
> **Kael:** "Practica. Sora te enseñará. Y luego busca el circuito oficial: ahí habrá gente mucho peor que yo."
> *(Heal automático del equipo por Sora al volver.)*

**Cierre común (K-03):**
> *[Kael recibe una llamada. Pantalla holográfica de Mina: tos suave, sonrisa pequeña.]*
> **Mina:** "¿Kael? ¿Ya has visto a \PN? ¡Dile que me guarde un dibujo!"
> **Kael:** *(voz baja)* "Luego te llamo, Mina."
> *[Kael cuelga. Sus ojos van de \PN al suelo.]*
> **Kael:** "Si llegas al circuito, no esperes que te trate distinto. Solo… no desaparezcas."
> *[Kael se marcha. El dron lo sigue.]*
> **Sora:** *(en la puerta)* "Ya has visto cómo ve el otro lado. Ahora ya sabes contra qué compites."
**Estado:** `SW_KAEL1_COMPLETO` = ON · `SW_KAEL1_PENDIENTE` = OFF · `VAR_ESCENA` = 65.

---

# ACTO 1.3 — EL SUBSUELO Y LA COPA CORTOCIRCUITO

## U-01 · Plan de Sora
**Mapa:** `Taller_Sora`.
> **Sora:** "El circuito oficial no te abre la puerta si no tienes licencia. Y no puedes obtenerla sin implante."
> **Sora:** "Pero el Subsuelo tiene su propio torneo. La **Copa Cortocircuito**. Tres rondas, en El Pozo. Si te ven ganar, alguien con poder preguntará quién eres."
> **Sora:** "Necesitas dos Pokémon para inscribirte. Línea 0 está al final del callejón. Allí hay de sobra."
> **Sora:** "Toma. Esto es un **Pase Analógico**. Te permitirá entrar en El Pozo."
**Recompensa:** `:PASEANALOGICO` · `SW_LINEA0_ABIERTA` = ON · `VAR_ESCENA` = 70.

## U-02 · Línea 0 (zona + captura)
**Mapa:** `Linea0_01`, `Linea0_02`, `Linea0_03`. **BGM:** `Linea0_Eco` (goteo, bajo profundo).
- **Pokémon salvajes:** Zubat, Rattata, Voltorb, Magnemite, Grimer (encuentros `Cave` y `Land`).
- **Evento:** *Zeta* en una cabina (transmite en directo).
> **Zeta:** "¡Eh! Capturar es como pedir perdón: pasa mejor si no avisas. ¿Quieres lanzar una?"
> *(Tutorial de captura opcional.)*
> **Zeta:** "Si capturas uno con Antitelemetría, te lo compro. Bromeo. O no."
- **NPC "Ratas de Metro" (entrenadores 2 combates):** Rattata Lv. 5 / Zubat Lv. 6. Diálogo: "¿Un analógico? Mi madre me dijo que no existían."
- **Objeto escondido:** `Chip de Ruido` en un banco.
- **Evento:** Al capturar un segundo Pokémon: `SW_SEGUNDO_POKEMON` = ON (Condición paralela: contar equipo ≥ 2).

## U-03 · El Pozo
**Mapa:** `ElPozo_Entrada`, `ElPozo_Arena`. **BGM:** `ElPozo_Ambiente` (bajo, aplausos reales, voces).
**EVENTO:** Entrada: el guardia pide el Pase Analógico.
> **Guardia:** "Pase. *(lo mira)* Analógico. Poca gente trae esto. Pasa."

**Don Rufino** (organizador) en la barra:
> **Rufino:** "Bienvenido/a a la Copa Cortocircuito. Tres combates. Sin ORÁCULO, sin garantías."
> **Rufino:** "Inscripción: 500 Cr. Premio: 3.000 y un nombre que se corre rápido."
> **Rufino:** "Y escucha: el último año ganó uno con un chip pirata. Si ves a alguien actuando como una máquina… no lo digas en voz alta. Díselo al árbitro."
**ELECCIÓN:** *Inscribirse (500 Cr.)* / *Pensarlo.* Si el jugador no tiene dinero, Rufino ofrece pagar a cambio de "una buena historia" (deuda de 500).
**Estado:** `SW_TORNEO_INSCRITO` = ON · `VAR_TORNEO_RONDA` = 0 · `VAR_ESCENA` = 80.

## U-04 · Ronda 1: Tuerca
**Rival:** **Tuerca**, mecánico de 22 años. Equipo: Rattata Lv. 6, Zubat Lv. 6. Sin ORÁCULO: `SW_BATALLA_ORACULO` = OFF (usa "Impulso" §5.7 del GDD).
> **Tuerca:** "¡Es mi primer torneo grande! No me lo arruines, hermano."
> *(Combate.)*
**Victoria:**
> **Tuerca:** "Ya me lo temía. Ahora que has ganado, habla bien de mí en el barrio."
> `SW_TORNEO_R1` = ON · `VAR_TORNEO_RONDA` = 1 · `REP_SUBSUELO` += 3.

## U-05 · Ronda 2: Lena "Lente Roto"
**Rival:** **Lena**, ex-corredora con visor roto en el ojo derecho. Equipo: Voltorb Lv. 7, Grimer Lv. 8. `SW_BATALLA_ORACULO` = OFF.
**Previo:**
> **Lena:** "Tuve ORÁCULO cinco años. Me lo quitaron cuando se me agotó la deuda. Ahora veo el mundo sin números… y es raro."
> **Lena:** "No te voy a regalar nada, ¿vale? Pero me gusta que tu Pokémon no te mire como si fueras un mapa."
**Victoria:**
> **Lena:** "Me gusta perder así. Sin cifra."
> `SW_TORNEO_R2` = ON · `VAR_TORNEO_RONDA` = 2.

## U-06 · Intermedio (escena en el vestuario)
**EVENTO:** *Autorun* en `ElPozo_Vestuario`. **BGM:** silencio, goteo.
> **Zeta:** *(entra con el portátil)* "¡Dos mil espectadores! Y no son ratas: son limpios que se conectaron por curiosidad. Tu nombre está en una lista. Más de una."
> **Zeta:** "Alguien de la Comisión ha pedido el vídeo. Y un tal Kael Vance ha reproducido tu combate cuatro veces."
> **\PN:** *(ELECCIÓN)*
> - **(S)** "No me interesa la fama."
> - **(H)** "¿Kael lo ha visto?"
> - **(R)** "Dile que lo haga una quinta."
> **Zeta:** "Mira, ahí fuera hay un tipo, Bruno 'Mandíbula'. Ha ganado tres años seguidos. Sin fallar un turno. Tiene algo… raro en la sien."
**Zeta:** *(te entrega un `Inhibidor de Señal`)* "Por si acaso. Un solo uso. Dice 'pulso de baja potencia', pero zumba como una tostadora."
`SW_ZETA_ALIADA` = ON · objeto: `Inhibidor de Señal` ×1.

## U-07 · Final: Bruno "Mandíbula" Kessler (chip pirata)
**Rival:** Bruno Kessler. Equipo: Poochyena Lv. 9, Koffing Lv. 9, Mightyena Lv. 10 (ace) *(ajustable)*.
**Reglas:** `SW_BATALLA_ORACULO` = ON · `SW_BATALLA_CHIP_PIRATA` = ON · `VAR_CONFIANZA_BASE` = **45** · Si el jugador usa `Inhibidor de Señal`, Confianza −15 inmediata.

**Previo**
> **Bruno:** "No hay nada personal. Gano porque me dicen cuándo. Si pierdo, vuelvo al barro."
> **Bruno:** "Tengo una hija. Entiende que el dinero es dinero."
> **\PN:** *(ELECCIÓN)*
> - **(S)** "Eso es un chip pirata."
> - **(H)** "Todos tenemos algo que perder."
> - **(R)** "Veamos cuánto dura la batería."
> **Bruno:** "…No lo digas muy alto."

**Ganchos de combate:**
- *Turno 1:* **Bruno:** "Veinte por ciento de que cambies… ¿ya ves? No cambiarás."
- *Confianza < 30 %:* *(FX: chispa en la sien de Bruno)* **Bruno:** "Hey… no… no, no."
- *DESFASE:* **Bruno:** *(cae de rodillas, mano a la sien)* "¡Arde! ¡Arde! ¡Apagadlo!"
  - **Árbitro (Rufino):** "¡Parad! ¡El chip está sobrecargado!"
  - *(El combate se pausa; Bruno se quita el chip; el combate continúa "a ciegas" con Mightyena. El rival pasa a IA aleatoria durante el DESFASE y sin chip después.)*

**Posterior**
> **Rufino:** *(a \PN)* "El chip lo ha frito el feedback. Tiene quemaduras en la sien. Sobrevivirá."
> **Bruno:** *(sentado, sin chip)* "Lo ha frito… esa luz tuya. Mi hija come gracias a esos premios."
> **ELECCIÓN (D2):**
> - **"Perdonarlo y pagarle la clínica."** → `SW_BRUNO_PERDONADO` = ON · `REP_SUBSUELO` += 10 · −300 Cr. *Bruno: "No lo olvidaré."*
> - **"Delatarlo a la Comisión."** → `SW_BRUNO_PERDONADO` = OFF · `REP_COMISION` += 8 · `REP_SUBSUELO` −5. *Bruno: "Me lo merezco… pero no me mires."*
> - **"No decir nada."** → Neutral, sin efectos.

**Estado:** `SW_TORNEO_FINAL` = ON · `VAR_TORNEO_RONDA` = 3.

## U-08 · Entrega de premios y la Cláusula
**Mapa:** `ElPozo_Arena`. **BGM:** `ElPozo_Victoria` (aplausos, sintetizador cálido).
> **Rufino:** "¡Ganadora/Ganador de la Copa Cortocircuito: \PN!"
> *[El público hace ruido. Dos mil conexiones en directo: Zeta emite desde un rincón.]*
**Recompensa:** 3.000 Cr. · `REP_SUBSUELO` += 10 · `SW_TORNEO_CAMPEON` = ON.

*[Entre la multitud avanza un hombre con traje beige y portafolios gastado.]*
> **Inspector Orduña:** "\PN. Soy Ismael Orduña, de la Comisión de Regulación."
> **Orduña:** "Hay una cláusula: **Exención Analógica**, artículo 14. Si un ciudadano demuestra competencia sin ORÁCULO ante un testigo público, puede solicitar una Licencia Provisional."
> **Orduña:** "Nadie la ha invocado en nueve años. Probablemente porque nadie ganaba sin implante."
> **Orduña:** *(en voz baja)* "Mi superior cree que esto es una pérdida de tiempo. Yo creo que es lo único serio que tenemos."
> **ELECCIÓN:**
> - **"Acepto."** → Orduña te entrega `:LICENCIAPROVISIONAL`. `SW_LICENCIA_PROVISIONAL` = ON · `REP_COMISION` += 10.
> - **"¿Qué ganas tú?"** → Orduña: "Que alguien, por una vez, use la ley como se escribió." (continúa: acepta igualmente).
> **Orduña:** "Esta licencia es temporal. Si te detectan ilegalidades, la retiro. Y si no… tienes el derecho de retar a los Líderes."
> **Orduña:** "El primero es **Nadia Voss**, en Nodo-7. Es justa. Y muy buena. Cuidado con su visor."

**Cierre (Remache)**
> **Rosario:** *(en su puesto, con pantalla)* "¡Te vi! ¡Todo el barrio te vio! Hijo/a mío/a, no vuelvas con ese traje… ¡con otro más limpio!"
> **Sora:** "No lo hagas por mí. Hazlo porque quieres. Si un día no quieres, no hay deuda."
**Recompensa:** `SW_ROSARIO_CLINICA` = ON (curación gratuita). `VAR_ESCENA` = 90.

---

# ACTO 1.4 — NODO-7 Y NADIA VOSS

## N-01 · Ascenso y control
**Mapa:** `Ascensor_Azul` → `DistritoMedio_Acceso`. **BGM:** `Torres_Ambiente`.
> *[Cambio visual: luz blanca-azulada, calles limpias, silencio.]*
> **Voz ORÁCULO (ascensor):** "\c[1]Licencia Provisional detectada. Ciudadano sin perfil. Bienvenido al Distrito Medio. Se le recomienda no alterar su comportamiento habitual.\c[0]"
> **Guardia (NPC):** "¿Provisional? No la he visto nunca. *(escanea)* Vale. Pase por la puerta de personal."
> *(Múltiples NPC comentan: "Hoy es día de lectura", "Dicen que han perdido el combate previsto en el Estadio Cero", etc.)*
**Estado:** `SW_NODO7_ACCESO` = ON · `VAR_ESCENA` = 100.

## N-02 · Estación Nodo-7 (exterior y recepción)
**Mapa:** `Nodo7_Exterior`, `Nodo7_Hall`. **BGM:** `Nodo7_Racks` (pulsos 120 bpm, pad frío).
> **Recepcionista (holograma):** "Bienvenido a Nodo-7. Las instalaciones están monitorizadas por ORÁCULO. Los comportamientos erráticos serán sancionados."
> **\PN:** *(ELECCIÓN)*
> - **"Vengo a retar a Nadia Voss."** → "Registro: Reto de Licencia Provisional. Probabilidad de éxito: 3,1 %. ¿Desea continuar?" *(Sí/No)*
> - **"Solo curioseo."** → El holograma ríe artificialmente. "Naturalmente."

## N-03 · Puzzle de sigilo: "Cámaras predictoras"
**Mapa:** `Nodo7_Salas` (3 salas conectadas).
**Concepto:** las cámaras ORÁCULO calculan tu ruta. Si repites el mismo patrón de movimiento (ej. derecha-derecha-arriba), te detectan.
**Reglas de diseño (para eventos):**
- Cada sala tiene 2–3 cámaras (evento con cono de visión).
- Las cámaras tienen un **patrón fijo** visible (luz cian que se enciende 1 s antes de moverse).
- Si el jugador cruza el cono → `VAR_NODO7_ALERTAS` += 1 → se activa un combate con **Técnico de Nodo** (Magnemite Lv. 11) y se reinicia la sala.
- Si `VAR_NODO7_ALERTAS` ≥ 3: Nadia manda una advertencia por altavoz, **no hay castigo adicional**.
- **Mecánica de aprendizaje:** el jugador debe esperar, cambiar de ruta y variar. Con `:CHIPRUIDO` en el bolso: botón "Usar Chip" (1 uso/sala) que desactiva una cámara 5 s.
**Texto de pista (Zeta, por auricular):**
> **Zeta:** "Las cámaras aprenden tu ritmo. Haz un ritmo que no se repita."
**Estado al completar:** `SW_NODO7_PUZZLE_OK` = ON.

## N-04 · Técnicos de Nodo-7 (entrenadores)
Todos usan **ORÁCULO Lite**: `SW_BATALLA_ORACULO` = ON, `VAR_CONFIANZA_BASE` = 40–50.

| Entrenador | Equipo | Línea |
|---|---|---|
| **Técnico Aron** | Magnemite Lv. 11 | "Probabilidad de que me ganes: 8 %." |
| **Técnica Iris** | Voltorb Lv. 11, Shinx Lv. 12 | "Esto es una prueba de estrés. Para ti." |
| **Analista Corvo** | Magnemite Lv. 12, Electrike Lv. 12 | "No sé por qué sigo aquí. Me dijeron que sería un sitio estable." |

## N-05 · Antesala y pasillo del Núcleo
> *[Ventana panorámica de Nodo-7: cables, luces, miles de datos cruzando el cielo.]*
> **Nadia (por altavoz):** "Has llegado antes de lo previsto. 62 minutos. Pensé que tardarías hasta mañana."
> **Nadia:** "Pasa. Te estoy esperando desde que Orduña me envió tu licencia."
> *(Puerta de seguridad se abre.)*

## N-06 · Combate: Nadia Voss
**Mapa:** `Nodo7_Nucleo` (sala con pasarela, racks luminosos, un ventanal con el cielo de Neo-Vértex).
**BGM:** `Nadia_Tema` (4/4 perfecto, se "desafina" con cada +25 Entropía).
**Antes del combate**
> **Nadia:** "Nadia Voss. Líder de Circuito, Nodo-7."
> **Nadia:** "No tengo nada contra ti. Te he visto en la Copa. Me gusta cómo... *(busca la palabra)* ...tus Pokémon no parecen cálculos."
> **Nadia:** "Pero soy una Líder. Y mi trabajo es decirte la verdad: no vas a ganar."
> **\PN:** *(ELECCIÓN)*
> - **(S)** "Lo comprobaremos."
> - **(H)** "No quiero ganarte. Quiero que veas algo."
> - **(R)** "Dime el resultado. Así me ahorro el combate."
> **Nadia (S):** "Bien." / **(H):** "…Interesante. Enséñamelo." / **(R):** "Resultado: tú, perdiendo. Confianza 94 %." *(Sonríe.)*

**Reglas**
- `SW_BATALLA_ORACULO` = ON · `VAR_CONFIANZA_BASE` = **70** · Doble DESFASE posible.
- Equipo: **Voltorb Lv. 12** · **Shinx Lv. 13** · **Magnemite Lv. 14** (ace, `:BATERIAESTATICA` equipado).
- Nadia usa *Interferencia* con el ace cuando su Confianza ≥ 60 % (ver nota de diseño: el jugador puede aprender de esto).
- La IA de Nadia: **cambios óptimos tras previsión** (cambia si prevé un movimiento superefectivo).
- Nivel sugerido del jugador: 13–15 con 2–3 Pokémon.

**Diálogo en combate**
- *Turno 1:* **Nadia:** "Siguiente turno: usarás un ataque base. 71 %."
- *Cambio del jugador tras recibir predicción:* **Nadia:** "(arquea una ceja) Cambio. No lo he previsto. ¿Intuición?"
- *Confianza < 40 %:* **Nadia:** "Mi visor tiene retrasos. Cuarenta por ciento… treinta… ¿qué estás haciendo?"
- *Primer DESFASE:*
  > *[FX: glitch; el visor de Nadia chisporrotea.]*
  > **Nadia:** "¿Hmm? Tengo… silencio. Dos turnos de silencio."
  > **Nadia:** "No es dolor. Es… libertad? No, no es libertad. Es —miedo."
- *Magnemite cae:* **Nadia:** "No ha sido un error. Fue una decisión mejor que la mía."
- *Si el jugador pierde:* **Nadia:** "Probabilidad cumplida. Pero no te rindas. La próxima vez, el 3,1 % puede ser 4." *(Reintento con cura gratuita.)*

**Posterior (victoria)**
> **Nadia:** *(se quita el visor un instante)* "Hace tres años que no me sorprendía. No lo recordaba. Es incómodo."
> **Nadia:** "Esto no es una derrota. Es un dato… que no sé cómo guardar."
> **Nadia:** *(se endereza)* "Por el reglamento, te corresponden la **Insignia Nodo** y esta MT: **Cortacircuito**."
**Recompensas:** `SW_NADIA_DERROTADA` = ON · `SW_INSIGNIA_NODO` = ON (Script: `$player.badges[0] = true`) · MT `:CORTACIRCUITO` · 2.500 Cr. · `VAR_NADIA_RESULTADO` según número de DESFASES (1 sin, 2 con, 3 tras derrota previa) · `VAR_DESFASES_TOTAL` += `VAR_DESFASES_COMBATE`.

## N-07 · Decisión: Registro Descarte (D3)
> **Nadia:** "Tengo acceso a datos que no debería: la lista de Pokémon con etiqueta **Descarte**. Nombres, fechas, destino."
> **Nadia:** "Hace cuatro años que sé que no son 'reubicados'. Hice como si no."
> **Nadia:** "Mi hermano murió en Ciudad Brasa. ORÁCULO me prometió que no volvería a pasar. Y no ha vuelto a pasar. Pero…"
> **Nadia:** *(extiende un chip)* "Puedo darte una copia. Me despedirán. Quizás me detengan."
> **ELECCIÓN (D3):**
> - **"Acepto. Hay que mostrarlo."** → `SW_NADIA_DATOS` = ON · `REP_COMISION` += 10 · `REP_SYNAPSE` −10. *Nadia: "Entonces, esto empieza. Dame una hora antes de que lo noten."*
> - **"Guárdalo. Aún no."** → `SW_NADIA_DATOS` = OFF. *Nadia: "…Gracias. No sé si es valentía o cobardía. Te avisaré cuando sepa más."* (Nadia queda como contacto en Acto II; futura escena de ayuda dentro de SYNAPSE).
> - **"No me interesa."** → Cierra el chip. *Nadia: "Lo entiendo."* (Pierde acceso a su ayuda; `REP_SUBSUELO` −5.)

## N-08 · Cierre del Acto I
**Mapa:** `Nodo7_Mirador`. **BGM:** `Epilogo_Acto1` (piano + estática).
> *[Los ventanales muestran las Torres de Neón. Una pantalla gigante repite el combate en diferido.]*
> **Locutor sintético:** "Un entrenador sin perfil ha derrotado a la Líder Nadia Voss. Probabilidad del suceso: 3,1 %. Se recomienda no extrapolar."
> *[Zeta (teléfono): "¡Ya tienes 50.000 visualizaciones!"]*
> *[Sora (llamada): "No estaba segura. Ahora sí. Descansa. Mañana empezarán a mirarte."]*
> *[Kael (mensaje de texto): "He visto el combate. Mina te dice que no te mueras."]*

**Escena final — Elena Moreau (holograma)**
*[El mirador se oscurece. Un holograma aparece sin invitación: Elena, serena, con un colgante.]*
> **Elena:** "Buenas noches, \PN. Soy Elena Moreau."
> **Elena:** "Llevo treinta años intentando eliminar lo impredecible. Ha entrado usted por la puerta que cerré."
> **Elena:** "No he venido a amenazarle. SYNAPSE no necesita amenazar. Necesita entender."
> **Elena:** "Le ofrezco un contrato: tres años, estudio, apoyo sanitario para quien usted indique. A cambio, deje que observemos."
> **\PN:** *(ELECCIÓN — sin consecuencias inmediatas; define tono)*
> - **(S)** "No."
> - **(H)** "¿Quién hay en la foto de su colgante?"
> - **(R)** "Dígame primero qué hace con los Descartes."
> **Elena (S):** "La oferta caduca el día del Estadio. Piénselo." / **(H):** *(breve silencio)* "…Es una pieza de visor. Y es muy tarde." / **(R):** "Eso… —le contestaré cuando nos veamos. En persona."
> **Elena:** "Buena suerte, \PN. Y esto es sincero: espero que me demuestre que me equivoco."
> *[Fin del holograma. FX: estática. Pantalla tintada de cian y ámbar.]*

*(Escena opcional, solo si `SW_NADIA_DATOS` = ON):* **Nadia (voz, por intercomunicador):** "Me han dado diez minutos. Corre. Ve a la Fundición. Mateo Cinder sabe más de lo que cree."

**Pantalla final del Acto I:** "ACTO I COMPLETO. Insignias: 1/8." Mostrar resumen de reputaciones (opcional). Mostrar tarjeta de siguiente objetivo: "Fundición Cinder – Mateo Cinder".
**Estado:** `SW_ACTO1_COMPLETO` = ON · `SW_ELENA_CONTACTO` = ON · `VAR_ACTO` = 2 · `VAR_ESCENA` = 120. Guardado automático.

---

# APÉNDICES TÉCNICOS

## A. Entradas de entrenadores sincronizadas (`PBS/trainers_protocolo_cero.txt`)

> **Canon unificado (sin colisiones):** `Brais` sustituye al genérico `Dante` (reservado al Líder 4 Dante Okoro) y `Clara` sustituye a `Lia` (reservado a Lía Moreau, hija de Elena). `Kael` conserva su línea firma `RIOLU → LUCARIO` y `Sora` usa versión `0` (tutorial) y versión `1` (mentoría con `ABSOL`, sin `RIOLU`).

| Rol / Escena | Llamada exacta Maker Studio (`PBS/trainers_protocolo_cero.txt`) | Equipo canónico (curva Acto I) | ORÁCULO | Confianza base |
|---|---|---|---|---|
| Tutorial — Sora (v0) | `TrainerBattle.start(:VETERANO_LIGA, "Sora", 0)` | Sentret Nv. 5–8 | Simulado (`SW 230` / `SW 120`) | 60 |
| Rival — Kael (v0, Callejón) | `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 0)` | Riolu + Porygon/Magnemite (Nv. 8–9) | Sí (v4) | 55–84 |
| Subsuelo / Conductos — Brais | `TrainerBattle.start(:CORREDOR_ANALOGICO, "Brais")` | Scraggy Nv. 10, Blitzle Nv. 11 | No | — |
| Copa R1 — Tuerca | `TrainerBattle.start(:CORREDOR_ANALOGICO, "Tuerca")` | Rattata/Zubat (Nv. 10–11) | No | — |
| Copa R2 — Lena | `TrainerBattle.start(:CORREDOR_ANALOGICO, "Lena")` | Voltorb/Grimer (Nv. 11–12) | No | — |
| Clasificatorio — Vera / Kira | `TrainerBattle.start(:HACKER_SUBSUELO, "Vera")` / `(:CORREDOR_ANALOGICO, "Kira")` | Joltik/Zorua (Nv. 11–12) · Murkrow/Shinx (Nv. 12–13) | No | — |
| Copa Final — Bruno «Mandíbula» | `TrainerBattle.start(:CORREDOR_ANALOGICO, "Bruno")` | Poochyena, Koffing, Mightyena (Nv. 12–14) | Chip pirata (`SW 230` + `SW 232`) | 45 |
| Mentoría — Sora (v1, Taller) | `TrainerBattle.start(:VETERANO_LIGA, "Sora", 1)` | Rotom + apoyo analógico + Absol (Nv. 15–16) | Simulado (`SW 120`) | 65 |
| Plaza SYNAPSE — Iker / Clara | `TrainerBattle.start(:CORREDOR_DATOS, "Iker")` / `(:ANALISTA_SYNAPSE, "Clara")` | Wattrel/Voltorb (Nv. 16–17) · Bronzor/Porygon (Nv. 17–18) | Lite | 75–78 |
| Rival — Kael (v1, Plaza) | `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 1)` | Porygon2 + Riolu/Lucario + Magneton (Nv. 18–20) | Sí (v4) | 84 |
| Nodo-7 — Marco | `TrainerBattle.start(:OPERADOR_ORACULO, "Marco")` | Helioptile Nv. 19, Klink Nv. 20 | v3 | 80 |
| Líder 1 — Nadia Voss | `TrainerBattle.start(:LIDER_ORACULO, "Nadia")` | Voltorb Nv. 20, Ferroseed Nv. 21, Magneton Nv. 22 | v3 | 88 (o `VAR 204`) |

## B. Ganchos de batalla y sistemas implementados (`Plugins/ProtocoloCero/`)
1. **Motor ORÁCULO (`001_Config.rb`–`005_BattleUI_Telemetry.rb`):** lee `VAR 204` (`VAR_CONFIANZA_BASE`) y `SW 230` (`SW_BATALLA_ORACULO`) / `SW 120` (`FORCE_ORACLE_SWITCH`); escribe `VAR 203` (`VAR_ENTROPIA_FINAL`) y `VAR 205` (`VAR_DESFASES_COMBATE`) y apaga `SW 230` al terminar.
2. **Dificultad y Diario (`007_LostieQOL.rb`):** `ProtocoloCero::Difficulty.choose_difficulty_prompt` (usado en `P-02`) y `ProtocoloCero::QuestLog` (`start`/`advance`/`complete`, usado en [ACT1_SIDEQUESTS.md](ACT1_SIDEQUESTS.md)).
3. **Cinemáticas de Jefes (`008_BossCinematics.rb` — ya programado):** ganchos mid-battle reactivos (`:battle_start`, `:low_confidence` < 40 %, `:desync_start`, `:last_pokemon`) ya activos para **Kael**, **Bruno** (sobrecarga de chip pirata con `SW 232` que fija Confianza a 0 y evita recuperación), **Nadia** (apagón del Campo Eléctrico en DESFASE), **Mateo** (aspersores apagando `:Sun`) y **Elena**, además del wrapper `ProtocoloCero::BossCinematics.with_partner` para combates dobles con aliado.
4. **Cable Enlace y Descartes (`009_LinkCableAndDescarte.rb` — ya programado):** evolución en solitario con `:CABLEENLACE` y salvajes «Descartados» controlados por `SW 234` (`SW_FORZAR_DESCARTE`) y mapas `[80, 82, 86, 87]`.

## C. Mapas necesarios (lista para el agente de mapas)
`Remache_Cubiculo`, `Remache_Puesto`, `Remache_Calle`, `Remache_Callejon`, `Taller_Sora`, `Linea0_01–03`, `ElPozo_Entrada`, `ElPozo_Arena`, `ElPozo_Vestuario`, `Ascensor_Azul`, `DistritoMedio_Acceso`, `Nodo7_Exterior`, `Nodo7_Hall`, `Nodo7_Salas`, `Nodo7_Nucleo`, `Nodo7_Mirador`.

## D. Checklist de QA narrativo (Acto I)
- [ ] El jugador puede perder contra Kael y avanzar.
- [ ] El jugador puede aceptar/rechazar/quitar el ORÁCULO Lite sin bloquear el progreso.
- [ ] Los combates de Copa no activan Confianza.
- [ ] `SW_BATALLA_*` se apagan siempre tras combate (incluso al perder).
- [ ] Si `SW_SEGUNDO_POKEMON` = OFF, Rufino rechaza la inscripción con diálogo explicativo.
- [ ] Todos los textos caben en 3 líneas con la fuente móvil.

---

*Fin de ACT1_SCRIPT.md*
