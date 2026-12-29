# POKÉMON: PROTOCOLO CERO — GUIÓN JUGABLE INTEGRAL
## PRÓLOGO («CABO REMACHE») Y ACTO I («ANALÓGICO»)

> **Región y época:** Paldea 2089 (`Map100`–`Map109`) · **Público objetivo:** Adulto (+16)  
> **Idioma y registro:** Español de España natural, seco, literario y emocionalmente maduro. Cero infantilismo, cero maniqueísmo: nadie se cree el villano; cada personaje sostiene una razón defendible, paga un coste y arrastra una herida.  
> **Canon verificado:** `ACT1_CANON_ALIGNMENT.md`, `CHARACTERS_AND_FACTIONS.md`, `PALDEA_2089_MASTER_ATLAS.md`, `008_BossCinematics.rb`, `PBS/trainers_protocolo_cero.txt`, `PBS/items_protocolo_cero.txt`.  
> **Integridad de nombres:** `Brais` (Corredor Analógico), `Clara` (Analista SYNAPSE), `Inspector Ismael Orduña` (Comisión de Regulación), `Kael Vance` (`Porygon` / `Riolu`), `Sora Kuroda` (`Sentret` «Chispa» en tutorial; `Scraggy` / `Rotom` / `Absol` en graduación), `Nadia Voss` (`Voltorb` / `Ferroseed` / `Magneton`).

---

## CONVENCIONES DE DIRECCIÓN Y MOTOR (ESSENTIALS v21.1 / `mkxp-z`)

- **`\PN`**: Nombre elegido por el jugador (por defecto, **Ari**).
- **Códigos de color:** `\c[1]` Cian (ORÁCULO / telemetría SYNAPSE) · `\c[2]` Rojo (alerta / sobrecarga / DESFASE) · `\c[6]` Ámbar (Subsuelo / Liga Analógica) · `\c[0]` Blanco estándar.
- **Registros de elección de Ari:** Todas las elecciones conversacionales `[A] / [B] / [C]` corresponden a los tres registros del protagonista:
  - **`[A]` Seco (`VAR_TONO_S += 1`)**: Lacónico, práctico, emocionalmente contenido.
  - **`[B]` Humano (`VAR_TONO_H += 1`)**: Empático, atento a la herida del otro.
  - **`[C]` Ruido (`VAR_TONO_R += 1`)**: Mordaz, incómodo, provocador.
- **Decisiones estructurales del Prólogo y Acto I:**
  - **`D1a`** (`SW_RECHAZO_LITE` / `SW_LITE_CONSERVADO`): Aceptar o rechazar **ORÁCULO Lite** ante el agente comercial SYNAPSE (si se acepta y no se extrae en el Taller de Sora, abre la ruta *Cicatriz*).
  - **`D1b`** (`SW_ROSARIO_PROTEGIDA` / `SW_ROSARIO_DELATADA`): Proteger o delatar la clínica clandestina de **Tía Rosario** ante la patrulla de drones municipales.
  - **`D2`** (`SW_BRUNO_PERDONADO`): Perdonar o delatar a **Bruno «Mandíbula» Kessler** tras descubrir y freír su chip pirata en la final de la Copa Cortocircuito.
  - **`D3`** (`SW_NADIA_DATOS` / `SW_NADIA_TOPO`): Aceptar la copia parcial del *Registro Descarte* que ofrece **Nadia Voss** (exponiéndola al despido inmediato) o rechazarla dejándola infiltrada como topo en SYNAPSE.
- **Interruptores de sistema clave:** `SW_BATALLA_ORACULO` (`230`), `SW_BATALLA_TUTORIAL` (`231`), `SW_BATALLA_CHIP_PIRATA` (`232`), `SW_DESFASE_LOGRADO_1` (`233`), `SW_FORZAR_DESCARTE` (`234`), `VAR_CONFIANZA_BASE` (`204`), `VAR_ENTROPIA_FINAL` (`203`), `VAR_DESFASES_COMBATE` (`205`).

---

# PRÓLOGO — CABO REMACHE (`Map100`–`Map103`)

---

## ESCENA 0.0 — PANTALLA NEGRA: «LA PREDICCIÓN» (CINEMÁTICA DE APERTURA)

- **Mapa:** Cinemática inicial (sin mapa activo) · **Condición:** `SW_PROLOGO_COMPLETO = OFF` (*Autorun*).
- **Clima / Tono:** Negro absoluto `#000000` → fundido a pantalla agrietada azulada.
- **Audio:** `[BGM: silencio → pulso electrónico de metrónomo 4/4 exacto, sin variación dinámica]` · `[SFX: zumbido de tubo CRT, lluvia lejana sobre chapa]`.

*[ACOTACIÓN: Pantalla en negro durante dos segundos. Solo se escucha el golpe seco de la lluvia contra un tejado de aluminio y, debajo, un pitido regular de electrocardiograma convertido en compás musical. Poco a poco aparece una transmisión holográfica recortada dentro de un cristal fisurado: el colosal **Estadio Cero** de Neo-Mesagosa. Las gradas están llenas hasta la última fila, pero si uno se fija bien, varias siluetas del público parpadean al unísono con un leve barrido azul: audiencia sintética. Nadie grita. Nadie sostiene una pancarta. Sobre la cancha de vidrio blanco flota un rótulo cian de diez metros.]*

**LOCUTOR SINTÉTICO (voz neutra, sin inflexión humana):**  
«Circuito Oficial SYNAPSE. Gran Final de temporada, turno uno. Campeón invicto Julian Aster frente al aspirante Park. Enlace cortical v3 validado.»

*[FX: Un destello cian barre la pista. El marcador superior ajusta sus decimales.]*

**\c[1]ORÁCULO (interfaz pública):\c[0]**  
«Probabilidad de victoria del Campeón: 99,8 %. Secuencia óptima estimada: cambio defensivo rechazado; ejecución directa de *Cabeza de Hierro* en 1,4 segundos.»

*[ACOTACIÓN: En la pantalla, el Pokémon del Campeón da exactamente dos pasos y golpea. El Pokémon del aspirante Park ni siquiera llega a levantar la guardia: retrocede, cae al suelo de cristal y el marcador pasa de 99,8 % a 100,0 % sin un solo pico de volumen. El silencio del estadio es casi obsceno. Dos segundos después, el sistema de megafonía dispara un aplauso pregrabado, limpio, exacto durante tres segundos, y lo corta de golpe.]*

**LOCUTOR SINTÉTICO:**  
«Cero lesiones registradas. Duración total: treinta y nueve segundos. Como estaba previsto, Julian Aster conserva el título por vigésimo primer año consecutivo. Confía en el cálculo.»

*[FX: La emisión parpadea. El brillo blanco de la pantalla se apaga un instante y devuelve, sobre el cristal rayado, el reflejo difuso de unos ojos cansados que miran sin pestañear.]*

**ARI (voz en off, seca, casi un susurro):**  
«Lo vi ocurrir antes de que ocurriera. Otra vez.»

*[SFX: Corte eléctrico seco. Fundido a negro total.]*

> **RÓTULO EN PANTALLA:**  
> **POKÉMON: PROTOCOLO CERO**  
> *Paldea, 2089.*

*[Fundido lento a `Map101` — Casa de Ari.]*

---

## ESCENA 0.1 — `Map101` CASA DE ARI: «LLUVIA ÁCIDA Y DEUDA DE ASTILLERO»

- **Mapa:** `Map101` — Casa de Ari (`18×14`, `TS 36 PC2089_Interiors`).
- **Bioma / Tono (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber` · Tono tungsteno doméstico `[8, 2, -8, 0]`, sin partículas interiores.
- **Audio:** `[BGM: lluvia constante golpeando el cristal del ventanal + zumbido bajo de nevera vieja]` · `[SFX: gotas ácidas siseando sobre la barandilla oxidada exterior]`.
- **Variables:** `VAR_ESCENA = 10` · `VAR_ACTO = 1`.

*[ACOTACIÓN: Habitación-loft estrecha sobre el puesto de fideos de Tía Rosario, en Cabo Remache. Son las 06:48 de una mañana plomiza que parece noche. En la ventana norte, la lluvia ácida del Estrecho resbala dejando regueros grises sobre el cristal doble. El televisor CRT viejo `(12, 03)` repite en silencio la misma jugada de treinta y nueve segundos del Estadio Cero. Ari está sentado en el borde de la cama `(03, 04)`, ya vestido con la chaqueta técnica carbón.]*

**NARRADOR (cuadro ambiental):**  
*Lluvia ácida contra el aluminio. La pantalla del cuarto repite por cuarta vez el mismo turno perfecto de anoche. Noventa y nueve coma ocho por ciento.*

*[SECUENCIA DE CONFIGURACIÓN — INTEGRADA EN EL ESPEJO / TERMINAL DEL ESCRITORIO:]*
1. **Selección de aspecto:** `pbChangePlayer(n)` — *"Reflejo empañado en el cristal de la ventana. ¿Quién devuelve la mirada?"*
2. **Nombre del protagonista:** `pbTrainerName` (por defecto: **Ari**). Fija `SW_NOMBRE_ELEGIDO = ON`.
3. **Selector de Dificultad (`ProtocoloCero::Difficulty.choose_difficulty_prompt`):**
   - **Modo Historia (`:STORY`)**: *«Centrado en la narrativa. Confianza ORÁCULO −15 %, Entropía ×1.25, sin límite de nivel.»*
   - **Modo Estándar (`:STANDARD`)**: *«Equilibrio táctico de campaña. Curva de nivel canónica.»*
   - **Modo Experto (`:EXPERT`)**: *«Reto Analógico. Confianza +10 %, Entropía ×0.85, límite de nivel estricto por Insignia y sin curación de Mochila en combates de entrenador.»*
   - *(Aviso breve: «Puedes cambiar la dificultad en cualquier momento desde Opciones o en la terminal del Taller de Sora.»)*

*[ACOTACIÓN: En cuanto Ari se pone en pie, un pitido corto y rasposo vibra sobre el escritorio `(06..08, 03)`. Es su comunicador analógico de segunda mano: pantalla con una raya verde muerta y un nombre conocido parpadeando en texto plano — **KAEL V.** —. Antes de contestar o justo después, el jugador puede inspeccionar la habitación, aunque la llamada entra automáticamente al acercarse al escritorio.]*

### Llamada entrante: Kael Vance

*[SFX: Vibración seca contra la madera del escritorio. Ari descuelga en modo solo audio; la cámara del viejo terminal está tapada con cinta aislante negra.]*

**KAEL (por línea, voz limpia, con un leve eco de tren de alta velocidad de fondo):**  
«¿\PN? Sabía que ya estarías despierto. Cuando llueve así en Remache no duerme ni el hierro.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Llevas siete meses sin llamar, Kael. Qué casualidad que te acuerdes justo hoy.»
- **`[B]` (Humano):** «¿Cómo está Mina? Dime primero eso.»
- **`[C]` (Ruido):** «Me sorprende que la red de SYNAPSE llegue hasta este vertedero sin cobrarte recargo.»

*[RESPUESTAS DIFERENCIADAS DE KAEL:]*

- **Si `[A]`:**  
  **KAEL:** *(pausa breve, se oye su respiración controlada)* «No he llamado porque no tenía nada limpio que decirte. Y porque cada llamada desde la Academia queda registrada. Pero hoy bajo al puerto. Quería que lo supieras por mí antes de verme en un cartel mojado.»
- **Si `[B]`:**  
  **KAEL:** *(su tono se suaviza medio grado, casi humano por un segundo)* «Mejor. La semana pasada bajó las escaleras sin inhalador. Los médicos dicen que el ciclo de broncodilatadores de SYNAPSE ha estabilizado el tejido. Si vieras lo que ha crecido… todavía pregunta cuándo vas a enseñarle a soldar radios.»
- **Si `[C]`:**  
  **KAEL:** *(bufido seco, apenas una sonrisa cansada)* «Igual que siempre. Te cuesta menos soltar una pedrada que decir “hola”. Para ser exactos, esta línea me la descuentan de la asignación, así que disfruta del lujo.»

*[CONTINUACIÓN COMÚN:]*

**KAEL:**  
«Me han dado el traslado temporal como Embajador de Circuito en la zona sur. Llego al muelle a mediodía. Sé lo que estarán diciendo por el astillero… que me vendí barato.»

*(Silencio de dos segundos. Se oye el aviso metálico de un tren frenando al fondo de su línea.)*

**KAEL:**  
«No te pido que lo entiendas, \PN. Pero antes de que te cruces conmigo delante de los drones… recuérdalo: el seguro del Subsuelo le dio a Mina catorce meses. SYNAPSE le ha dado una vida entera. Yo firmé con las dos manos.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Nadie te está pidiendo explicaciones, Kael. Haz tu trabajo.»
- **`[B]` (Humano):** «Yo también habría firmado por ella. No es eso lo que me preocupa.»
- **`[C]` (Ruido):** «Pues espero que te dejen conservar algún pensamiento propio entre factura y factura.»

- **Si `[A]`:**  
  **KAEL:** «Bien. Así nos ahorramos el teatro. Nos vemos en el callejón de siempre cuando termines tus recados.»
- **Si `[B]`:**  
  **KAEL:** *(silencio largo)* «…Nunca has sabido mentir bien, \PN. Quédate donde puedas ver venir las cosas. Hablamos luego.»
- **Si `[C]`:**  
  **KAEL:** «Para ser exactos, ahora pienso más claro que nunca. Cuando me veas hoy lo comprobarás tú mismo.»

*[SFX: Fin de llamada. Pitido seco. La habitación vuelve a quedarse solo con el ruido de la lluvia.]*

### Interacciones opcionales del cuarto (`Map101`)

- **Escritorio — Carta amarillenta y Aviso de Deuda `(07, 03)`:**  
  *«AVISO DE EMBARGO — CONCESIÓN DE ASTILLERO Y LICENCIA DE REPARTO. Titular: Familia \PN. Saldo pendiente: 48.200 Cr. (Interés trimestral por perfil no verificado: +4,8 %).»*  
  *Debajo, doblada en cuatro, una nota escrita a bolígrafo con la letra torcida de tu padre, fechada en noviembre de 2086, dos días después de que cerraran el Estadio Municipal:*  
  *«\PN: si no vuelvo antes del viernes, dile a Rosario que no pague ni un crédito mío a SYNAPSE. Los de arriba no cerraron el estadio porque perdiera dinero. Lo cerraron porque allí dentro todavía pasaban cosas que no sabían medir. Cuida el visor viejo. No sirve para mirar a los demás; guárdalo igual.»*
- **Cajón lateral — Visor ORÁCULO v1 roto `(05, 04)`:**  
  *«Un visor ORÁCULO v1 de carcasa gris, sin lente. Era de tu padre cuando trabajaba en mantenimiento de pistas. No enciende. En el interior de la patilla hay tres muescas hechas con navaja.»*
- **Pared norte — Póster viejo de la Liga Clásica 2065 `(10, 02)`:**  
  *«Un cartel comido por la humedad. En el centro, una entrenadora joven de mirada dura junto a un Absol sin cicatrices: “SORA KURODA — CAMPEONA DE PALDEA”. La fecha del estadio está tachada con rotulador negro.»*
- **Televisor CRT `(12, 03)`:**  
  *«Repetición en bucle del Estadio Cero. Abajo corre un faldón de noticias: “La audiencia en directo cae otro 9 % este trimestre. SYNAPSE destaca el récord histórico de seguridad en pista: 0,0 % de incidentes no modelados.”»*
- **Mesa de cocina `(12, 09)` — Tía Rosario (si está subiendo el desayuno antes de bajar al puesto):**  
  *[ACOTACIÓN: Si Tía Rosario aparece en `(12, 09)` o deja un mensaje de voz en el interfono junto a la puerta `(09, 12)`:]*  
  **TÍA ROSARIO (por el interfono de la cocina, voz cálida y ronca de madrugar):**  
  «\PN, criatura, deja de pelearte con la tele que esa caja no da de comer. Ya son las siete y tengo el caldo hirviendo. Baja de una vez: ha llegado el paquete de condensadores para el taller del fondo y el puerto hoy está que muerde. Ah… y han pegado carteles de tu amigo Kael hasta en mi persiana.»

*[ACOTACIÓN: Ari coge las llaves del cuarto. Al cruzar la alfombra sur `(08..09, 13)`, sale a `Map100` — Cabo Remache. `VAR_ESCENA = 15`.]*

---

## ESCENA 0.2 — `Map100` CABO REMACHE & `Map103` TERMINAL PORTUARIA: «SALITRE, CENSO Y CONTRABANDO»

- **Mapa:** `Map100` — Cabo Remache (`48×38`, `TS 30 PC2089_Urban`) y `Map103` — Terminal Portuaria (`22×16`, `TS 36 PC2089_Interiors`).
- **Bioma / Tono:** `Map100` `:port_rain` (`:Rain`, power 3, `[-22, -14, 14, 12]`) · `Map103` `:interior_cyber` (`[-10, -4, 10, 6]`).
- **Audio:** `[BGM: NV_Subsuelo_Analogico.opus — guitarra eléctrica húmeda, lluvia y oleaje contra el dique]` · `[SFX: sirena lejana de mercante, zumbido de drones censales]`.

*[ACOTACIÓN: Ari sale por el portal de la casa `(11, 25)`. Cabo Remache huele a salitre viejo, aceite hidráulico y caldo de fideos. Las grúas pórtico del muelle recortan sus esqueletos contra una niebla baja teñida de ámbar. En las columnas de hormigón hay carteles recién pegados y ya mojados por la lluvia: el rostro serio de **Kael Vance** en chaqueta gris perla con el lema cian **«DE REMACHE AL CIRCUITO: EL TALENTO NECESITA PRECISIÓN»**. Dos drones hexagonales blancos con lente cian patrullan despacio a media altura.]*

### Subescena 0.2A — El puesto de fideos de Tía Rosario (`Map100` `(17, 25)`)

*[ACOTACIÓN: A pocos pasos de la puerta, bajo un toldo ámbar que gotea por los bordes, humean tres ollas grandes. **Tía Rosario** (60 años, pañuelo oscuro recogido, delantal manchado de grasa y especias) remueve el caldo mientras seca un cuenco. Detrás de la cortina de plástico semitransparente que separa la cocina del almacén, se intuye el brillo tenue de un viejo bio-regenerador sin sello SYNAPSE.]*

**TÍA ROSARIO:**  
«Mira qué cara traes. Te he oído hablar por el comunicador de arriba, no hace falta que pongas gesto de estatua. Era Kael, ¿verdad?»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Baja hoy al puerto. Solo quería avisar antes de que me lo encontrara de frente.»
- **`[B]` (Humano):** «Dice que Mina está mucho mejor. Al menos para algo ha servido todo esto.»
- **`[C]` (Ruido):** «Sí, el hijo pródigo de SYNAPSE. Ya solo le falta repartir folletos desde un dron.»

- **Si `[A]`:**  
  **TÍA ROSARIO:** «Pues bien hecho por su parte, mira. Otros se marchan a Neo-Mesagosa y olvidan hasta cómo se pronuncia el nombre del muelle donde nacieron.»
- **Si `[B]`:**  
  **TÍA ROSARIO:** *(sonríe con tristeza, limpiándose las manos en el delantal)* «Bendita sea esa cría. Qué pena que en este país haya que vender los ojos para pagar un inhalador, hijo mío.»
- **Si `[C]`:**  
  **TÍA ROSARIO:** «No hables tan duro, \PN, que te conozco. Cuando se subió al tren hace siete meses tú no soltaste palabra, pero te pasaste dos horas mirando la vía vacía. No muerdas donde todavía duele.»

**TÍA ROSARIO:**  
«Anda, hazme un favor antes de que empiece el turno del mediodía. Tienes que llevar este paquete de bobinas al **Taller de Sora** —el portón de chapa del norte, pasado el dique— y de paso recoger el albarán de descarga en la **Terminal Portuaria**, que el capitán me tiene retenidas dos cajas de hierbas secas. Y si ves un dron de Seguridad Cívica, no le mires a la lente. Hoy andan nerviosos.»

*[Acción: Ari recibe **Paquete de Bobinas** (objeto temporal).]*

### Subescena 0.2B — El Muelle y la Terminal Portuaria (`Map100` → `Map103`)

*[ACOTACIÓN: Al recorrer el muelle oxidado hacia el este (`Map100` → `Map103` `(36, 31)`), Ari pasa junto a contenedores apilados y vecinos del puerto:]*
- **Estibador `(38, 33)`:** *«Tres barcos menos esta semana. Dicen que el algoritmo de rutas prefiere descargar en Leudal porque aquí “el viento introduce varianza”. Manda narices: ahora hasta el levante es ilegal.»*
- **Corredor Analógico «Brais» `(09, 17)` (encuentro previo opcional):** *«¿Tú eres el chaval del puesto de Rosario? Si alguna vez consigues un Pokémon y bajas al Relé, pregunta por Brais. Aquí abajo todavía peleamos mirando al bicho, no a una gráfica.»*
- **Vecino «Limpio» `(22, 28)` (con lentilla cian parpadeando):** *«¿Que si me molesta el Lite? Qué va. Me ahorra un veinte por ciento en el abono transporte y me dice qué cola del súper va más rápida. ¿Para qué quiero privacidad si no tengo nada que esconder?»*

*[ACOTACIÓN: Al entrar en **`Map103` — Terminal Portuaria** (`22×16`), el cambio de sonido es seco: la lluvia se amortigua y entra un zumbido fluorescente frío. Dos **Arcos Escáner SYNAPSE** (`(06..07, 09)` y `(15..16, 09)`) emiten un haz cian continuo. Al cruzar Ari el umbral, el arco pita en ámbar en lugar de azul.]*

*[SFX: Pitido doble de advertencia — tono grave.]*

**\c[1]ARCO ESCÁNER:\c[0]**  
«Ciudadano sin registro biométrico activo. Nivel de prioridad: Baja. Circule por carril auxiliar.»

*[ACOTACIÓN: Junto al arco izquierdo `(06, 10)` se acerca un **Agente Comercial de SYNAPSE** (uniforme gris perla impecable, sonrisa ensayada, acompañado por un dron censal flotante que graba en silencio).]*

### DECISIÓN `D1a` — EL CENSO Y ORÁCULO LITE (`Map103` / Explanada del Muelle)

**AGENTE COMERCIAL SYNAPSE:**  
«Buenos días. No se preocupe por el pitido del arco; es una alerta meramente administrativa. Según el padrón del Distrito Sur, figura usted como ciudadano analógico no verificado. ¿\PN, verdad? Con concesión de reparto en Cabo Remache.»

**DRON CENSAL (voz sintética):**  
«\c[1]Censo Voluntario de Optimización.\c[0] Riesgo estimado de impago en domicilio asociado: 61,3 %. Elegible para programa de inclusión gratuita.»

**AGENTE COMERCIAL SYNAPSE:** *(saca un estuche blanco sellado al vacío; dentro brilla una lentilla translúcida con un filamento azul casi invisible)*  
«Le ofrezco **ORÁCULO Lite** a coste cero. Sin cuotas, sin permanencia. Cuatro segundos de calibración ocular y pasa automáticamente a Prioridad Estándar: treinta por ciento de descuento en transporte interurbano, seguro veterinario básico y desbloqueo de licencias de acceso a Neo-Mesagosa. ¿Qué me dice? No tiene sentido seguir pagando recargos por nostalgia.»

**ELECCIÓN — DECISIÓN `D1a`:**
- **`[A]` Aceptar el implante ORÁCULO Lite.** *(Abre ruta **Cicatriz** si no se extrae en el Taller de Sora.)*
- **`[B]` Rechazarlo.** *(Mantiene perfil analógico limpio.)*
- **`[C]` «¿Cuál es el precio real? Nadie regala tecnología de diez mil créditos.»** *(Informativa; vuelve a `[A]` / `[B]`.)*

*[DESARROLLO DE RAMAS `D1a`:]*

- **Si elige `[C]` (Pregunta el precio real):**  
  **AGENTE COMERCIAL SYNAPSE:** *(no parpadea; su sonrisa ni siquiera vacila)* «El precio es cero créditos, se lo aseguro. SYNAPSE se financia únicamente mediante la telemetría agregada de movilidad, hábitos de consumo y decisiones de combate. Datos anónimos de mejora urbana. Usted gana liquidez; la ciudad gana previsión. ¿Le ajusto la lentilla?»  
  *(Vuelve a mostrar `[A]` Aceptar / `[B]` Rechazar.)*

- **Si elige `[A]` (Aceptar ORÁCULO Lite):**  
  - *Sistema:* `SW_RECHAZO_LITE = OFF` · `VAR_PERFIL_RIESGO += 30` · `REP_SYNAPSE += 10`.  
  *[FX: Destello cian seco. Sonido breve de succión neumática y calibración aguda.]*  
  **NARRADOR:** *Una lámina helada se acopla a tu iris derecho. Durante dos segundos el ojo lagrimea; al tercero, la sala entera se llena de líneas limpias y pequeñas cifras flotando sobre cada persona.*  
  **\c[1]ORÁCULO LITE (HUD superpuesta):\c[0]**  
  *«Agente Comercial — Ritmo cardíaco: 68 ppm. Probabilidad de comisión por alta: 99,1 %.»*  
  *«Viajero del muelle — Probabilidad de retraso de ferry: 84,0 %.»*  
  **AGENTE COMERCIAL SYNAPSE:** «Perfecto. En veinticuatro horas notará la rebaja en su factura de aduana. Bienvenido al mundo legible, \PN.»

- **Si elige `[B]` (Rechazar ORÁCULO Lite):**  
  - *Sistema:* `SW_RECHAZO_LITE = ON` · `REP_SUBSUELO += 5`.  
  **ARI:** «Quédese la lentilla. Prefiero pagar el recargo a mirar el mundo con publicidad en el ojo.»  
  **AGENTE COMERCIAL SYNAPSE:** *(cierra el estuche con un clic limpio, sin enfado alguno)* «Es su derecho legal, por supuesto. Aunque los números rara vez recompensan la terquedad.»  
  **DRON CENSAL:** «\c[1]Rechazo registrado.\c[0] Se mantiene clasificación: Prioridad Baja. Que tenga un día productivo.»

*[ACOTACIÓN: El Capitán del Ferry `(11, 05)` entrega el albarán de hierbas para Rosario con una mirada de reojo hacia el agente ("Si alguna vez consigues pase para el Levante, pregunta por mí; los barcos no dejan rastro en satélite"). Al salir de `Map103` de vuelta a `Map100`, un alboroto seco rompe la rutina frente al puesto de fideos de Tía Rosario.]*

### Subescena 0.2C — Redada en el puesto de Tía Rosario · DECISIÓN `D1b` (`Map100` `(17, 25)`)

*[ACOTACIÓN: Dos **Drones Municipales de Seguridad Cívica** flotan delante del toldo ámbar con la lente en rojo intermitente, acompañados por un **Inspector de Patrulla SYNAPSE**. Tía Rosario está de pie delante de la cortina del almacén, con las manos quietas a los costados para no provocar un protocolo de contención. En el suelo, una caja de viales de suero analógico sin código de barras ha quedado a la vista tras un resbalón.]*

**DRON MUNICIPAL 1:**  
«\c[2]Infracción de Activos y Bienestar detectada.\c[0] Emisión electromagnética compatible con unidad de recuperación Pokémon no homologada. Ausencia de enlace de telemetría obligatorio.»

**INSPECTOR DE PATRULLA:**  
«Señora Rosario, el registro dice que esto es un puesto de alimentación, no una clínica. Sin perfilado de Índice de Eficiencia no puede tratar Pokémon aquí. Si está ocultando ejemplares con etiqueta *Descarte*, le precintamos el local hoy mismo.»

**TÍA ROSARIO (serena, pero con la mandíbula tensa):**  
«Aquí solo se sirven fideos y se da agua caliente a los perros del muelle, agente. Lo de detrás es una placa vieja para mantener la sopa tibia.»

**INSPECTOR DE PATRULLA:** *(se gira hacia Ari al verle llegar con el albarán y el paquete de bobinas)*  
«Un momento. Tú vives encima de este local. El paquete que llevas trae componentes de taller y acabas de bajar de la terminal con un albarán a su nombre. Vamos a ahorrarnos el registro completo: ¿hay una clínica clandestina detrás de esa cortina, sí o no?»

**ELECCIÓN — DECISIÓN `D1b`:**
- **`[A]` Proteger a Tía Rosario (asumir la carga / desviar la lectura con las bobinas).**  
  *«Eso que ha pitado es mi paquete de bobinas de cobre. La señora no tiene ninguna clínica ahí atrás.»*
- **`[B]` Delatar la clínica clandestina ante la patrulla.**  
  *«Hay un bio-regenerador viejo detrás de la cortina. Cura Pokémon sin registro.»*
- **`[C]` Negociar con frialdad técnica (cuestionar la calibración del dron bajo lluvia salina).**  
  *«Su dron está leyendo ruido de salitre en un muelle de acero. Sin orden de la Comisión no puede levantar esa cortina.»*

*[DESARROLLO DE RAMAS `D1b`:]*

- **Si elige `[A]` (Protegerla asumiendo el golpe):**  
  - *Sistema:* `SW_ROSARIO_PROTEGIDA = ON` · `SW_ROSARIO_DELATADA = OFF` · `SW_ROSARIO_CLINICA = ON` · `REP_SUBSUELO += 10` · `REP_SYNAPSE -= 5` · `VAR_PERFIL_RIESGO += 15`.  
  *[ACOTACIÓN: Ari da un paso al frente y levanta el paquete de bobinas directamente frente al sensor del dron. El escáner chirría con estática blanca y la lectura oscila.]*  
  **ARI:** «Tienen un módulo de cobre mal apantallado a dos palmos de la lente. Si quieren multar a alguien por llevar repuestos sin etiquetar, apunten mi nombre. Ella solo vende caldo.»  
  **INSPECTOR DE PATRULLA:** *(entrecierra los ojos; escanea la ficha de Ari)* «Anotado: obstrucción menor de inspección y transporte de material sin declarar. Te cae recargo en la deuda de reparto, chaval. Vámonos; aquí no merece la pena abrir diligencia por un condensador oxidado.»  
  *(La patrulla se retira hacia el norte. Rosario suelta el aire despacio y apoya una mano firme en el hombro de Ari.)*  
  **TÍA ROSARIO:** «Qué cabeza más dura tienes, hijo mío… igual que tu padre. Gracias. Mientras yo siga en pie, esta mesa y lo que hay detrás de la cortina son tuyos gratis. Ahora corre al Taller de Sora antes de que se enfríe el día.»

- **Si elige `[B]` (Delatarla):**  
  - *Sistema:* `SW_ROSARIO_PROTEGIDA = OFF` · `SW_ROSARIO_DELATADA = ON` · `SW_ROSARIO_CLINICA = OFF` · `REP_SYNAPSE += 15` · `REP_SUBSUELO -= 15` · `VAR_PERFIL_RIESGO -= 10` *(Recompensa administrativa: +400 Cr. de bonificación cívica)*.  
  *[ACOTACIÓN: Silencio helado bajo el toldo. Solo suena el borboteo de la olla. Tía Rosario no grita ni se revuelve; únicamente baja los ojos hacia el suelo mojado.]*  
  **INSPECTOR DE PATRULLA:** «Colaboración cívica registrada. Se ha abonado su bonificación estándar. Retiren el bio-regenerador y precinten el almacén trasero. El puesto de comida puede seguir abierto bajo supervisión.»  
  *(Los drones entran, desconectan el aparato con un zumbido muerto y colocan un sello láser azul en la cortina. Cuando se marchan, Rosario ni siquiera levanta la cabeza.)*  
  **TÍA ROSARIO (voz muy baja, quebrada pero digna):** «No hace falta que te disculpes, \PN. Tienes diecisiete años y una deuda que no es tuya encima de la espalda. Sé el miedo que da este sitio. Pero no me pidas hoy que te sirva un cuenco. Lleva ese paquete a Sora y déjame recoger.»  
  *(Consecuencia jugable: el almacén clínico de Rosario queda precintado en Cabo Remache; Ari deberá curar en el Taller de Sora o Clínicas oficiales.)*

- **Si elige `[C]` (Frenar el registro invocando protocolo y salitre):**  
  - *Sistema:* `SW_ROSARIO_PROTEGIDA = ON` · `SW_ROSARIO_DELATADA = OFF` · `SW_ROSARIO_CLINICA = ON` · `REP_COMISION += 5` · `REP_SUBSUELO += 5`.  
  **ARI:** «Mire la humedad del muelle. Ese sensor de frecuencia lleva media hora dando falsos positivos con las grúas. Si levanta una cortina privada sin orden de la Comisión de Regulación, el informe me lo firma usted con su número de placa.»  
  **INSPECTOR DE PATRULLA:** *(duda dos segundos; mira la lectura oscilante del dron y chasquea la lengua)* «Un listo de barrio… De acuerdo. Queda registrada alerta de revisión para el próximo trimestre. Que no vuelva a pitar nada aquí dentro.»  
  *(La patrulla se aleja. Rosario mira a Ari con una mezcla de alivio y asombro.)*  
  **TÍA ROSARIO:** «Madre mía… ¿de dónde has sacado ese temple? Me has quitado diez años de encima, criatura. Ya sabes que cuando tengas Pokémon, detrás de esa cortina siempre habrá cama limpia para ellos. Vete al taller de Sora antes de que se haga tarde.»

*[ACOTACIÓN: Al caminar hacia el norte del puerto `(27, 21)`, frente a la nave de chapa con malla de cobre en el tejado y el rótulo medio fundido **«TALLER KURODA»**, una puerta pesada con mirilla espera cerrada. Ari llama. El cerrojo corre desde dentro.]*

---

## ESCENA 0.3 — `Map102` TALLER ANALÓGICO DE SORA: «LA LENTE INVERTIDA»

- **Mapa:** `Map102` — Taller Analógico de Sora (`20×16`, `TS 36 PC2089_Interiors`).
- **Bioma / Tono:** `:interior_cyber` · Tono ámbar cálido de taller `[12, 4, -10, 4]`.
- **Audio:** `[BGM: NV_Taller_Sora.opus — bajo analógico lento, tictac de reloj de pared, chispazo ocasional de soldador]` · `[SFX: puerta metálica cerrándose con peso]`.
- **Estado:** `SW_TALLER_VISITADO = ON` · `VAR_ESCENA = 30`.

*[ACOTACIÓN: El interior es un refugio fuera de siglo: paredes revestidas de malla de cobre (jaula Faraday), osciloscopios de fósforo verde, estanterías repletas de carcasas de visores ORÁCULO v1 desmontados, herramientas colgadas con orden militar y un tatami gris gastado al fondo. En el banco central `(10, 07)`, de espaldas a la puerta, **Sora Kuroda** (54 años, pelo gris recogido, parche negro sobre el ojo izquierdo, cazadora de cuero llena de parches de estadios cerrados) suelda una patilla minúscula con pulso firme. A su lado descansa una taza metálica humeante.]*

### Subescena 0.3A — Primer encuentro con Sora Kuroda

**SORA (sin girarse):**  
«Cierra bien el pestillo. La jaula Faraday no sirve de nada si dejas entrar el aire del muelle… ni los micrófonos de los drones.»

*[SFX: El soldador se apaga. Sora deja las gafas de aumento sobre el banco y se vuelve despacio hacia Ari.]*

**SORA:**  
«Deja las bobinas en la esquina. Mm. Tienes el paso de alguien que no camina siguiendo flechas en el ojo. Últimamente eso es más raro que un día sin lluvia.»

**SORA:**  
«Soy Sora Kuroda. Si vienes a pedirme un autógrafo por lo del 65, llegas dieciocho años tarde y además rompí el bolígrafo.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Solo vengo a traer el encargo de Rosario. No colecciono firmas.»
- **`[B]` (Humano):** «Mi padre tenía un cartel suyo en casa. Decía que sus combates sonaban distinto.»
- **`[C]` (Ruido):** «¿Por qué iba a pedirle un autógrafo a la campeona que abandonó el tablero?»

*[RESPUESTAS DIFERENCIADAS DE SORA:]*

- **Si `[A]`:**  
  **SORA:** «Mejor. Los mitos engordan a los que los miran y estorban a los que trabajan.»
- **Si `[B]`:**  
  **SORA:** *(su expresión se detiene un segundo; mira la taza metálica antes de volver a Ari)* «…Ya sé quién era tu padre. Técnico de pista en el Municipal. Buen ojo, mala suerte con los tiempos. Y tenía razón: antes los estadios hacían ruido de verdad. Gracias por acordarte.»
- **Si `[C]`:**  
  **SORA:** *(esboza una sonrisa breve, ácida, casi aprobatoria)* «Directo a la cicatriz. O acabas muy bien o te barren antes del verano. No hay término medio con gente así.»

### Subescena 0.3B — Rama condicional de `D1a` (solo si `SW_RECHAZO_LITE = OFF`)

*[ACOTACIÓN: Sora se acerca dos pasos y entrecierra su único ojo bueno. Señala con la punta de unas pinzas el iris derecho de Ari, donde parpadea un reflejo azul microscópico.]*

**SORA:**  
«Quieto. Ah… lo llevas puesto.»

**SORA:**  
«ORÁCULO Lite. “Gratis”. Siempre sale gratis lo que te cuesta decidir quién eres. Siéntate en ese taburete. Puedo sacártelo ahora mismo con pinza térmica antes de que el adhesivo cure del todo. Te dejará una pequeña marca en la córnea —nada grave—, pero volverás a ver solo lo que hay delante.»

**SORA:**  
«O puedes quedártelo y conservar tus descuentos. Es tu ojo. Pero en este taller no se miente: el equipo que yo fabrico funcionará a medias mientras esa cosa siga leyendo tu pulso.»

**ELECCIÓN (RESOLUCIÓN DE RUTA CICATRIZ):**
- **`[A]` «Quítemela ahora.»**  
  - *Sistema:* `SW_RECHAZO_LITE = ON` · `SW_LITE_CONSERVADO = OFF` · `VAR_PERFIL_RIESGO -= 20`.  
  *[SFX: Clic metálico limpio. Breve flash blanco.]*  
  **SORA:** «Aguanta sin parpadear… Ya está. Escuece diez minutos, luego se pasa. Quédate con la cicatriz; así recordarás lo fácil que es decir que sí cuando estás cansado.»
- **`[B]` «Voy a conservarla, al menos por ahora.»** *(ACTIVA RUTA CICATRIZ)*  
  - *Sistema:* `SW_LITE_CONSERVADO = ON` *(Efecto mecánico: −50 % de acumulación de Entropía mientras se conserve; reversible volviendo al taller).*  
  **SORA:** *(deja las pinzas con un golpe seco sobre el acero)* «Tu cuerpo, tu factura. Pero que conste que te he avisado: cuando necesites que un rival no te lea, esa lentilla le estará soplando tus cartas por la espalda.»

### Subescena 0.3C — Cómo se acaba un deporte

*[ACOTACIÓN: Sora toma un sorbo de café recalentado y apoya la cadera contra la mesa central, donde descansan tres cápsulas metálicas sin logotipo de SYNAPSE.]*

**SORA:**  
«Escucha un minuto, que esto no te lo cuentan en la tele. ORÁCULO empezó en el 52 como una pizarra de apoyo. Un consejo en una esquina. Y funcionó: dejó de haber fracturas absurdas, bajaron los ingresos en urgencias. Yo misma… *(duda una fracción de segundo)* …yo misma creí al principio que tenía sentido.»

**SORA:**  
«Luego llegó Ciudad Brasa en el 57. Y después la validación obligatoria. Y un buen día miré la pista y entendí que ya nadie estaba combatiendo: dos máquinas intercambiaban la misma jugada óptima mientras dos personas con uniforme asentían detrás. Un combate sin sorpresa no es un deporte, \PN. Es un trámite con luces.»

**SORA:**  
«Rosario me dijo que tienes deudas hasta las cejas y que hoy vuelve Kael con la chaqueta nueva. Así que no te preguntaré qué piensas del mundo. Te preguntaré otra cosa: si te pongo un Pokémon en la mano hoy, ¿para qué lo quieres?»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Para salir de Remache y pagar lo que debo. Lo demás me sobra.»
- **`[B]` (Humano):** «Para saber qué se siente cuando una decisión es de verdad mía.»
- **`[C]` (Ruido):** «Para ver qué cara ponen cuando les rompa el porcentaje.»

*[RESPUESTAS DIFERENCIADAS DE SORA:]*

- **Si `[A]`:**  
  **SORA:** «Honesto. Prefiero a alguien que busca dinero y lo dice a la cara que a un iluminado con discursos bonitos. Empieza por ahí.»
- **Si `[B]`:**  
  **SORA:** «Eso no te lo enseña nadie, ni yo ni un manual. Se descubre el primer día que eliges mal y te toca aguantar el golpe sin echarle la culpa a una pantalla.»
- **Si `[C]`:**  
  **SORA:** «Romper cosas es fácil, \PN. Lo difícil es romper lo que hace daño sin llevarte por delante a quien está intentando sobrevivir dentro.»

### Subescena 0.3D — Elección del Inicial Analógico (`(08..12, 05)`)

*[ACOTACIÓN: Sora retira la lona gris que cubre las tres cápsulas sobre la mesa. Todas tienen la pintura arañada y una pequeña pegatina borrada a cuchilla donde antes figuraba un código de barras de Activos y Bienestar.]*

**SORA:**  
«No son “iniciales de academia”. Son **Descartes**. Pokémon a los que ORÁCULO les puso un Índice de Eficiencia por debajo de treinta y SYNAPSE mandó retirar del circuito porque sus datos ensuciaban las curvas. Yo los recojo antes de que acaben en un camión de “reubicación”, los curo y espero a alguien que no los trate como una hoja de cálculo.»

**SORA:**  
«Míralos bien. No hay elección óptima. Solo un compañero que no sabrás lo que vale hasta que hayáis pasado juntos una noche mala.»

#### Cápsula Izquierda — **HOUNDOUR** (Nv. 5 · Siniestro/Fuego · Habilidad oculta posible: `:ANTITELEMETRIA`)
*[Al abrir la cápsula, un Houndour flaco de pelaje azabache asoma el hocico con un gruñido bajo. Tiene un mechón quemado junto a la base de la cola y una marca vieja de correa en el cuello. No se acerca; observa fijamente tus manos para comprobar si sostienes algún aparato.]*
- **Sora:** «Perro de vigilancia en los diques de carga. Lo descartaron por “comportamiento agresivo no modelable”. Traducción: mordió al supervisor que intentó calmarlo con un collar de pulso. No soporta a la gente con prisas, pero si confía en ti, no suelta nunca.»
- **Si Ari lo elige (`VAR_INICIAL = 1`):**  
  *[Houndour olfatea tu manga mojada de lluvia ácida. Durante un segundo duda; luego apoya la frente seca contra tu rodilla con un resoplido caliente, dejando escapar una chispa diminuta sobre el suelo gris.]*  
  **SORA:** «Mm. No ha retrocedido. Ya te ha elegido él más de lo que tú a él.»

#### Cápsula Central — **TIMBURR** (Nv. 5 · Lucha)
*[Al abrir la cápsula, un Timburr compacto agarra con las dos manos un tablón de madera reforzada lleno de astillas y clavos doblados. Tiene una vieja cicatriz pálida en el antebrazo izquierdo. Se planta firme entre tú y la mesa, serio, midiéndote sin parpadear.]*
- **Sora:** «Operario de obra en la ampliación norte de Neo-Mesagosa. Se partió el radio cargando una viga que no correspondía a su peso y ORÁCULO calculó que rehabilitarlo costaba un cuatro por ciento más que sustituirlo. Lleva vigas ajenas desde que nació. Si te lo llevas, dale una pelea que sea suya.»
- **Si Ari lo elige (`VAR_INICIAL = 2`):**  
  *[Timburr golpea dos veces el suelo con la base de su tablón —toc, toc—, prueba el equilibrio y te mira directamente a los ojos, sin bajar la guardia pero dando un paso a tu lado como quien acepta un turno compartido.]*  
  **SORA:** «Terco como un muelle de hierro. Contra el acero del circuito te va a venir de perlas, siempre que no le pidas cosas que no sientas.»

#### Cápsula Derecha — **ZORUA** (Nv. 5 · Siniestro · Habilidad oculta posible: `:IMPREDECIBLE`)
*[Al abrir la cápsula, no sale nada durante dos segundos. De pronto, la sombra de una lámpara del taller se despega de la pared y cae sobre el banco convertida en un Zorua de ojos verdes desconfiados, orejas tensas y sonrisa ladeada. Te estudia inclinando la cabeza como si ya supiera qué vas a decir.]*
- **Sora:** «Zorua de caravana itinerante. Era el número estrella de una feria vieja hasta que los inspectores lo marcaron “ineficiente” porque se negaba a repetir dos noches el mismo truco. Miente por instinto y aprende rápido. Si te dice que está bien, desconfía; si te dice que está mal, vigila tus bolsillos.»
- **Si Ari lo elige (`VAR_INICIAL = 3`):**  
  *[Zorua da un salto ligero hasta tu hombro, roza con la cola fría tu mejilla y durante medio segundo su reflejo en el osciloscopio verde parece distorsionarse como una interferencia de radio.]*  
  **SORA:** «Vaya pareja. No sé quién va a engañar a quién primero, pero aburrido no va a ser.»

*[CONTINUACIÓN COMÚN TRAS LA ELECCIÓN:]*  
- *Sistema:* `pbAddPokemon` (Nv. 5) · `SW_INICIAL_ELEGIDO = ON` · `VAR_ESCENA = 40`.

**SORA:**  
«Ponle nombre si quieres. Un nombre de verdad, no un número de serie. Es lo primero que ORÁCULO todavía no sabe predecir.»  
*(Llama a `pbNicknamePokemon`.)*  
*[SFX: Grito del Pokémon elegido. Destello ámbar cálido.]*

### Subescena 0.3E — Entrega del Visor Analógico Nv.1, Pokévial y Módulo Vuelo

*[ACOTACIÓN: Sora se dirige al banco de calibración `(15..17, 10)`, abre un cajón metálico y saca tres piezas artesanales envueltas en un paño de lona aceitada.]*

**SORA:**  
«Esto es en lo que gasto el insomnio. Cógelo con cuidado.»

*[Sora tiende un visor de una sola lente montado sobre un chasis oscuro, remendado con cinta térmica y un cable trenzado corto.]*

**SORA:**  
«**Visor Analógico, versión uno.** Una lente ORÁCULO vieja… montada del revés. ORÁCULO te mira y calcula qué vas a hacer tú. Mi visor hace lo contrario: escucha la telemetría del rival y mide **cuánto se está equivocando ORÁCULO sobre ti**.»

*[Sora coloca el visor junto al rostro de Ari. FX: La pantalla superpone por primera vez dos medidores sobrios: **CONFIANZA** (barra cian) y **ENTROPÍA** (barra magenta).]*

**SORA:**  
«No te dice qué jugada hacer; si quisieras que alguien te llevara de la mano, te habrías quedado con el folleto del puerto. Solo mide tu **Entropía**: lo imprevisible que estás siendo. Si repites lo evidente, la **Confianza** rival sube y te leerán antes de que abras la boca. Si cambias de ritmo, metes estado, arriesgas lo inesperado… la Entropía sube hasta cien. Y entonces el modelo rival salta por los aires durante dos turnos. Eso es un **DESFASE**.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Dos turnos no ganan un combate solos. ¿Y si me predicen igual?»
- **`[B]` (Humano):** «¿Funciona siempre, incluso contra los de la Torre?»
- **`[C]` (Ruido):** «¿No es esto hacer trampas con otra carcasa?»

- **Si `[A]`:**  
  **SORA:** «Entonces pierdes. Y cuando pierdes, miras por qué te han leído y cambias. Dos turnos de silencio bastan si sabes qué hacer con ellos.»
- **Si `[B]`:**  
  **SORA:** «Cuanto más caro es el implante del de enfrente, más le duele quedarse a ciegas dos turnos. Con humanos funciona a veces. Con Pokémon que confían en ti… más de lo que SYNAPSE admite.»
- **Si `[C]`:**  
  **SORA:** «Trampa es jugar con las cartas marcadas y llamar seguridad al monopolio. Esto solo te deja ver la línea de meta que ellos te estaban tapando.»

*[Sora entrega además un cilindro metálico tibio y una pequeña baliza de cobre con interruptor mecánico.]*

**SORA:**  
«Y llévate esto también, que no te quiero tirado en mitad de la autovía: un **Pokévial** analógico —dos cargas limpias de suero para curar a tu equipo fuera de las clínicas de SYNAPSE, recargable en cualquier mesa segura— y un **Módulo Vuelo** calibrado a la red de repetidores viejos. En cuanto pises otra ciudad, te servirá para volver volando sin pasar por los arcos de aduana.»

- *Sistema:* Entrega `:VISORANALOGICO`, `:POKEVIAL` (botiquín portátil) y `:MODULOVUELO` (o activación de vuelo rápido de talleres) · `SW_VISOR_ENTREGADO = ON`.

### Subescena 0.3F — Combate Tutorial de Entropía: Sora y «Chispa»

*[ACOTACIÓN: Sora camina hacia el tatami gris del fondo y chasquea los dedos. De encima de un osciloscopio salta un **Sentret** despeinado con una cinta aislante ámbar anudada en la cola.]*

**SORA:**  
«Ven aquí, Chispa. Vamos a probar esa lente antes de que salgas a la lluvia. Voy a simular un terminal ORÁCULO básico: no voy a pensar por ti, voy a leer tus hábitos. Saca al tuyo.»

- **Combate:** `setBattleRule("canLose")` · `SW_BATALLA_ORACULO = ON` · `SW_BATALLA_TUTORIAL = ON` · `VAR_CONFIANZA_BASE = 60`.  
- **Llamada PBS:** `TrainerBattle.start(:VETERANO_LIGA, "Sora", 0)`  
- **Equipo:** `SENTRET` Nv. 6 (mote: **«Chispa»** · *Arañazo, Gruñido, Ataque Rápido*).

#### Diálogos en combate (Tutorial de Entropía y DESFASE)
- **Turno 1 (`:battle_start`):**  
  **SORA:** «Simulación activa. ORÁCULO calcula un 82 % de probabilidad de que uses tu ataque directo más fuerte. Hazme caso una sola vez: dale algo que no espere.»
- **Al usar un movimiento de estado o no evidente:**  
  **\c[6][VISOR ANALÓGICO]:\c[0]** *«+8 Entropía. Las jugadas de estado rompen la lectura lineal del modelo.»*  
  **SORA:** «Eso es. Ya no caminas en línea recta.»
- **Al usar un movimiento distinto por primera vez (Novedad):**  
  **\c[6][VISOR ANALÓGICO]:\c[0]** *«+6 Entropía. Patrón no registrado previamente.»*
- **Si el jugador repite dos turnos seguidos el mismo ataque:**  
  **\c[1][SIMULACIÓN ORÁCULO]:\c[0]** *«Contramedida aplicada. Confianza al alza; −10 Entropía.»*  
  **SORA:** «¿Ves? Me has dado el mismo golpe dos veces. Hasta Chispa te ha visto venir.»
- **Al alcanzar Entropía ≥ 70:**  
  **SORA:** «Estás rozando el límite. Un giro más y el modelo pierde el pie.»
- **Al provocar el primer DESFASE (`:desync_start`):**  
  *[FX: Barrido magenta, distorsión de audio de medio segundo; la barra cian cae en picado.]*  
  **\c[2][¡DESFASE!]:\c[0]** *«Modelo rival descalibrado durante 2 turnos.»*  
  **SORA:** «¡Ahí lo tienes! Dos turnos en los que no sabe ni dónde estás pisando. Ahora pega con todo lo que tengas.»
- **Derrota de Sora (`LoseText` PBS):**  
  **SORA:** «Buen inicio. Cuando la Entropía rompe el guion, hasta un combate sencillo cambia de cara.»
- *(Si el jugador cae: Sora cura al instante en el bio-regenerador artesanal: «No pasa nada. Perder en el tatami es barato; fuera es cuando duele. Vuelve a intentarlo.»)*

#### Post-combate (`SW_TUTORIAL_ENTROPIA_OK = ON`, `VAR_ESCENA = 50`)

*[ACOTACIÓN: Chispa se sacude el polvo y vuelve de un brinco al hombro de Sora. Ella seca el sudor del dorso de la mano y saca una pequeña bolsa de tela junto a una tarjeta de papel grueso sellada con tinta roja.]*

**SORA:**  
«Has jugado limpio. Quiero decir: has jugado sucio para sus reglas. Aquí abajo es la misma palabra.»

**SORA:**  
«Toma esto: cinco Poké Balls sin chip de trazabilidad, tres Pociones, un **Chip de Ruido** artesanal y este **Pase Analógico** de papel. Si alguna vez llegas a Neo-Mesagosa y te cierran todas las puertas blancas, busca la escotilla magenta detrás de la estación vieja. Enséñale este papel a Don Rufino.»

- *Sistema:* Entrega 5 Poké Balls, 3 Pociones, `:CHIPRUIDO` ×1, `:PASEANALOGICO` · `SW_TUTORIAL_ENTROPIA_OK = ON` · `SW_KAEL1_PENDIENTE = ON`.

**SORA:**  
«Una última cosa antes de que salgas, \PN. He visto un dron de escolta aparcado en el callejón de salida al norte. Gris perla. Eso significa que Kael no ha esperado al mediodía. Si vas a hablar con él, no le tengas lástima… ni le tengas asco. Ninguna de las dos cosas te sirve en un combate.»

*[Ari sale del taller hacia `Map100` — Cabo Remache.]*

---

## ESCENA 0.4 — `Map100` CALLEJÓN DEL MUELLE (SALIDA NORTE): «EL PRECIO DE UN PULMÓN»

- **Mapa:** `Map100` — Cabo Remache, callejón norte hacia Ruta 1 `(23, 05)`.
- **Bioma / Tono:** `:port_rain` (`:Rain`, power 3, `[-22, -14, 14, 12]`).
- **Audio:** `[BGM: NV_Rival_Kael.opus — piano sobrio en menor sobre pulso electrónico frío]` · `[SFX: lluvia sobre charcos de aceite, zumbido bajo de visor v4]`.
- **Estado:** `VAR_ESCENA = 60` · Activador: *Autorun* al acercarse a la salida norte con `SW_KAEL1_PENDIENTE = ON`.

*[ACOTACIÓN: El callejón estrecho entre los contenedores y la rampa hacia la Autovía Solar está iluminado por una sola farola ámbar que parpadea. Apoyado contra el muro de hormigón mojado, sin paraguas pero con el tejido hidrofóbico de su chaqueta SYNAPSE gris perla repeliendo cada gota, espera **Kael Vance** (18 años). Su pelo corto teñido de cian oscuro cae sobre la frente; en la sien derecha lleva acoplado un **visor ORÁCULO v4** delgado como una cicatriz luminosa. Un dron de escolta pequeño flota dos metros detrás de él, en modo espera.]*

**KAEL (sin apartar la vista del asfalto hasta que Ari se detiene):**  
«No me ha costado encontrarte. Siempre eliges el pasillo con menos focos cuando tienes algo en la cabeza.»

*[Kael levanta la mirada. El filamento cian de su visor se contrae ligeramente al escanear a Ari.]*

**KAEL:**  
*(Si `SW_RECHAZO_LITE = ON`):* «Vaya. Sin implante. Ni siquiera el Lite de la terminal. Sigues siendo igual de cabezota.»  
*(Si `SW_LITE_CONSERVADO = ON`):* «¿Aceptaste el Lite? Qué ironía… aunque llevas algo encima tapándolo. Qué mal te sienta mentir a medias, \PN.»

**KAEL:** *(señala con un gesto mínimo el Visor Analógico colgado del cuello de Ari)*  
«Y esa lente invertida tiene la soldadura de Sora por todas partes. Qué predecible es todo en Remache.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Hola, Kael. Llevas siete meses fuera y lo primero que haces es escanearme.»
- **`[B]` (Humano):** «Tienes mala cara. ¿Te dejan dormir en esa Academia?»
- **`[C]` (Ruido):** «Bonita chaqueta. ¿El contrato incluye correa o te la ponen aparte?»

*[RESPUESTAS DIFERENCIADAS DE KAEL:]*

- **Si `[A]`:**  
  **KAEL:** «El visor no se apaga en horario de servicio. Para ser exactos, tampoco me molesta ya; prefiero ver las cifras claras a adivinar en qué humor estás.»
- **Si `[B]`:**  
  **KAEL:** *(se pasa los dedos por el puente de la nariz; por medio segundo parece tener dieciocho años otra vez)* «Duermo lo suficiente. El ajuste de v4 da migraña las primeras semanas, nada más. Gracias por preguntar… aunque ya no hace falta que me vigiles las ojeras.»
- **Si `[C]`:**  
  **KAEL:** *(sonrisa mínima, casi agradecida)* «Es la primera vez en cuatro meses que alguien me habla sin un tono aprobado por Relaciones Públicas. Qué alivio.»

*[CONTINUACIÓN COMÚN:]*

**KAEL:** *(da un paso adelante; su voz pierde la ironía y se vuelve dura, pero sin rabia)*  
«Sé lo que piensas cuando ves este uniforme. Que he traicionado al barrio, a tu padre, a todo lo que jugábamos de críos en el espigón. Pero tú no estabas en urgencias la noche que Mina se quedó sin aire y el médico del Subsuelo nos dijo que la lista de espera era de dos años.»

**KAEL:**  
«SYNAPSE puso un contrato encima de la mesa. Medicación de última generación, seguimiento semanal, una habitación limpia en Neo-Mesagosa. Todo a cambio de una sola cosa: que yo gane. Que mantenga mi ranking en el Circuito. Si bajo del umbral, el convenio se revisa. Si fallo… Mina paga.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «No te juzgo por salvar a tu hermana. Pero eso no convierte a SYNAPSE en buena gente.»
- **`[B]` (Humano):** «Kael… ¿y cuándo fue la última vez que decidiste algo sin que esa cosa de tu sien te lo sugiriera?»
- **`[C]` (Ruido):** «Entonces no vengas a buscar mi bendición. Saca tu Poké Ball y haz tu trabajo.»

- **Si `[A]`:**  
  **KAEL:** «Nunca he dicho que sean buenos. He dicho que funcionan. A diferencia de las promesas de este puerto.»
- **Si `[B]`:**  
  **KAEL:** *(su mandíbula se tensa un instante; el LED del visor parpadea dos veces rápido)* «…Todo lo que elijo es mío. El modelo solo quita el ruido. No repitas las tonterías de Sora.»
- **Si `[C]`:**  
  **KAEL:** «Por fin hablamos el mismo idioma.»

**KAEL:** *(saca una Poké Ball blanca impoluta; hace un gesto al dron para que retroceda y apague la cámara)*  
«Sin transmisión, sin público. Solo quiero que compruebes ahora, antes de subir a la Autovía, qué hay al otro lado de esa lente vieja que te ha dado Sora. Si de verdad vas a meterte en esto, mejor que sepas contra qué te estás estrellando.»

### Combate: Kael Vance (v0 — Callejón del Muelle)

- **Reglas:** `setBattleRule("canLose")` · `SW_BATALLA_ORACULO = ON` · `SW_BATALLA_TUTORIAL = OFF` · `VAR_CONFIANZA_BASE = 55` (+ `VAR_PERFIL_RIESGO / 10`, máx. +10).
- **Llamada PBS:** `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 0)`
- **Equipo canónico:**
  1. **Porygon** Nv. 8 (*Placaje, Conversión, Impactrueno, Agilidad* · Hab. Cálculo Final).
  2. **Riolu** Nv. 9 (*Ataque Rápido, Aguante, Amago, Garra Metal* · Obj. `ORANBERRY` · Hab. Foco Interno).
- **Objeto del entrenador:** 1 Poción.

#### Diálogos en combate (sincronizados con `008_BossCinematics.rb`)
- **Turno 1 (`:battle_start`):**  
  **KAEL:** «Probabilidad de que elijas tu ataque más fuerte: 74 %. Te leo desde que teníamos doce años.»
- **Cuando Confianza < 40 % (`:low_confidence`):**  
  **KAEL:** «¿Por qué parpadea el margen…? Algo falla. No lo estoy viendo.»
- **Al provocar DESFASE (`:desync_start`):**  
  *[FX: Destello magenta; Kael se lleva dos dedos a la sien derecha con un gesto involuntario de dolor seco.]*  
  **KAEL:** «¡Ghh—! Mi visor va con retraso… Dos turnos en blanco.»
- **Al quedar su último Pokémon — `Riolu` Nv. 9 (`:last_pokemon`):**  
  *[Riolu sale al asfalto mojado; no mira el visor de Kael, mira directamente al Pokémon de Ari con el aura vibrante.]*  
  **KAEL:** «Su ritmo ya no coincide con los números de v4. Vamos, Riolu… enséñame qué estoy olvidando.»
- **Derrota de Kael (`LoseText` PBS):**  
  **KAEL:** «El algoritmo de ORÁCULO no proyectaba un desvío tan alto… Anotaré tu patrón para la próxima lectura.»

#### Post-combate diferenciado

- **Rama 1 — Si Ari GANA (`VAR_KAEL1_RESULTADO = 1`, `SW_KAEL1_GANADO = ON`, `REP_SUBSUELO += 5`):**  
  *[Kael recoge a Riolu despacio. Respira hondo una vez bajo la lluvia, sin quitarse la mano de la sien.]*  
  **KAEL:** «Dos turnos. Dos turnos sin oír la línea en la cabeza. No parece mucho… pero hacía meses que no sentía ese hueco.»  
  **KAEL:** «Es como cuando escuchas tu propia voz grabada en un audio viejo y durante un segundo no sabes quién está hablando. No voy a informar de esto a la Academia. Pero no vuelvas a hacerme esa jugada delante de una cámara, \PN.»  
  **KAEL:** *(mira un instante al Pokémon de Ari)* «Los del circuito pelean sobre datos. El tuyo… te mira a ti antes de moverse. Cuídalo.»

- **Rama 2 — Si Ari PIERDE (`VAR_KAEL1_RESULTADO = 2`):**  
  *[Kael recoge a Riolu sin rastro de satisfacción. Baja los ojos hacia el charco donde se refleja la luz cian de su visor.]*  
  **KAEL:** «Lo siento. No quería ganarte así.»  
  **KAEL:** «El modelo leyó tu movimiento medio segundo antes de que abrieras la boca. Y lo peor es que tú sabías que iba a leerte… y lo hiciste igual. A esto es a lo que te enfrentas ahí arriba. Si de verdad vas a subir a Neo-Mesagosa, entrena hasta que ni siquiera tú sepas cuál va a ser tu siguiente paso.»  
  *(Sora cura automáticamente al equipo al terminar la escena.)*

#### Cierre del Prólogo (común)

*[SFX: Tono cálido distinto al de SYNAPSE. En la muñeca de Kael se abre una proyección holográfica pequeña y algo granulada: aparece **Mina Vance** (11 años), en pijama, con una manta sobre los hombros y una sonrisa real que ilumina el callejón entero.]*

**MINA (holograma):**  
«¿Kael? Me ha saltado el aviso de que estás en Remache… *(suelta una tos suave y se tapa la boca un segundo)* ¡Eh, si ese de ahí detrás es \PN! ¡Hola, \PN! ¡Dile que no se olvide de guardarme un dibujo de un Pokémon raro!»

**KAEL (su voz cambia por completo; baja el tono hasta volverse tierna):**  
«Luego te llamo, Mina. Tómate el vapor de las ocho y no abras la ventana, ¿vale?»

**MINA:**  
«Valeee… ¡Cuídate, \PN!»

*[SFX: El holograma se apaga. El callejón vuelve a ser frío y oscuro. Kael se ajusta el cuello de la chaqueta gris perla.]*

**KAEL:**  
«Si llegas al Circuito Oficial, no esperes que me contenga. Tengo un contrato que sostener. Solo… no desaparezcas como tu padre, ¿de acuerdo?»

*[Kael da media vuelta y se aleja hacia el transporte corporativo con el dron siguiéndole en silencio. Dos segundos después, **Sora Kuroda** sale de la sombra junto al contenedor del taller, con las manos metidas en los bolsillos de su cazadora de cuero.]*

**SORA:**  
«Ya has visto cómo mira el otro lado. Y ya has visto por qué la gente acepta la jaula: no porque les guste el hierro, sino porque fuera hace frío.»

**SORA:**  
«La **Autovía Solar** sale por esta rampa hacia el norte. Si sigues hasta **Neo-Mesagosa**, no intentes entrar por la puerta grande del Estadio: sin licencia no pasarás del vestíbulo. Busca el subsuelo, busca a **Zeta** y encuentra una manera de obligarles a mirarte. Yo te alcanzaré cuando haga falta.»

- *Sistema:* `SW_PROLOGO_COMPLETO = ON` · `SW_KAEL1_COMPLETO = ON` · `SW_KAEL1_PENDIENTE = OFF` · `VAR_ESCENA = 65`.

> **FIN DEL PRÓLOGO — CABO REMACHE**  
> *Acceso desbloqueado: `Map104` — Ruta 1: Autovía Solar Caída.*

---

# ACTO I — RUTA 1 Y NEO-MESAGOSA (`Map104`–`Map109`)

---

## ESCENA 1.1 — `Map104` RUTA 1 (AUTOVÍA SOLAR CAÍDA): «CHATARRA Y RUIDO BLANCO»

- **Mapa:** `Map104` — Ruta 1: Autovía Solar Caída (`36×46`, `TS 37 PC2089_Routes`).
- **Bioma / Tono (`011_CyberpunkAtmosphere.rb`):** `:port_rain` (`:Rain`, power 3, `[-22, -14, 14, 12]`).
- **Audio:** `[BGM: NV_Ruta_Autovia.opus — sinte grave de carretera húmeda, viento entre torres metálicas y chasquidos eléctricos]` · `[SFX: chispazo de panel fotovoltaico, graznido eléctrico]`.
- **Estado:** `VAR_ESCENA = 70`.

*[ACOTACIÓN: Al cruzar el paso norte de Cabo Remache `(16..19, 44)`, la antigua autovía de peaje solar se despliega como el espinazo partido de un gigante. Placas fotovoltaicas de los años cincuenta yacen tumbadas entre maleza eléctrica; algunas todavía sueltan arcos azules cuando la lluvia ácida resbala por sus celdas agrietadas. Muy al norte, rasgando la niebla nocturna, se alza el resplandor azul y magenta de **Neo-Mesagosa**.]*

### Subescena 1.1A — El primer Pokémon Descartado herido (`(10, 32)`)

*[ACOTACIÓN: Junto a un panel solar partido en el margen oeste, Ari oye un chasquido irregular, mezcla de gemido animal y cortocircuito. Escondido bajo el vidrio astillado se acurruca un Pokémon herido: en el ciclo nocturno o sombrío, un **Murkrow Neo-Vértex** (`MURKROW_1`, Siniestro/Eléctrico — «Cuervo de Repetidor», plumaje azul petróleo recorrido por filamentos de cobre estático); si se explora el montón de chatarra a ras de suelo, un **Trubbish Neo-Vértex** (`TRUBBISH_2`, Veneno/Acero — «E-Waste Faraday», hecho de cables blindados y carcasas de servidores). Lleva atada a la pata una anilla metálica de SYNAPSE medio arrancada con un código parpadeante en rojo tenue.]*

**NARRADOR (al inspeccionar):**  
*Un Pokémon salvaje malherido se resguarda de la lluvia bajo el cristal roto. En la anilla de metal corroído aún puede leerse el sello de Activos y Bienestar:*  
*\c[2]«IE: 18/100 — ETIQUETA: DESCARTE. REASIGNACIÓN COMPLETADA.»\c[0]*  
*No está en ningún santuario. Lo soltaron aquí, en el arcén de una autovía muerta, con la antena de rastreo todavía clavada en la carne.*

*[El Pokémon retrocede al ver la silueta de Ari. Su cuerpo desprende un zumbido de estática blanca que hace temblar la barra del Visor Analógico: **Antitelemetría**.]*

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** *(Arrancar con cuidado la anilla metálica y aplicar suero del Pokévial en silencio.)* «Estate quieto. Si te mueves te haces más daño.»
- **`[B]` (Humano):** *(Agacharse a su altura, guardar el visor y hablarle despacio.)* «No vengo de los camiones blancos. Déjame quitarte eso de encima.»
- **`[C]` (Ruido):** *(Mirar la etiqueta con rabia contenida y partir el transmisor contra el asfalto.)* «“Reasignación completada”. Qué poca vergüenza tienen.»

*[RESPUESTAS Y DESENLACE:]*
- **Si `[A]`:** *El Pokémon sisea al sentir los dedos sobre el cierre metálico, pero al caer la anilla al suelo deja de temblar. Te observa un instante con recelo seco.*
- **Si `[B]`:** *Al ver que guardas el visor, el Pokémon baja las plumas/brazos de cable y se deja limpiar la herida sin apartarse. Suelta un sonido breve y cálido.*
- **Si `[C]`:** *El transmisor cruje bajo tu bota con una chispa azul. El Pokémon ladea la cabeza, sorprendido, y da un paso hacia ti desafiándote con una mirada ardiente.*

*[En las tres ramas, el Pokémon Descartado se incorpora recuperado y adopta postura de combate por decisión propia, midiendo si Ari es digno de llevarlo consigo.]*
- *Sistema:* `SW_FORZAR_DESCARTE = ON` *(garantiza encuentro especial «Descartado» con habilidad oculta `:ANTITELEMETRIA` y ≥ 2 IVs en 31; puede capturarse o dejarse marchar con libertad)*.
- *(Tras el encuentro, si Ari captura a su segundo Pokémon: `SW_SEGUNDO_POKEMON = ON`.)*

### Subescena 1.1B — El Arco de Peaje: Aparición de Zeta (`(18, 23)`)

*[ACOTACIÓN: Al llegar al **Arco de Peaje Abandonado** `(10..25, 22..24)`, una enorme valla publicitaria holográfica de SYNAPSE domina la autovía. Su mensaje original brilla en cian quirúrgico: **«ORÁCULO v4 — CONFÍA EN EL CÁLCULO. CERO INCIDENTES.»** De pronto, el audio corporativo se corta con un latigazo de estática. Las letras cian se fracturan en ruido blanco y magenta, y en dos segundos la pantalla de diez metros reza:*  
***«99,8 % DE SILENCIO · ¿CUÁNTO VALE TU PRÓXIMO ERROR?»***  
*Dos drones de carretera giran locos sobre su eje emitiendo pitidos de error. Desde la pasarela superior del peaje salta ágilmente una chica de dieciséis años con sudadera oscura oversize, gafas holográficas magenta subidas a la frente y una mochila llena de antenas caseras: **Zeta (Zelia Torres)**.]*

*[SFX: Aterrizaje sobre asfalto mojado; zumbido de portátil cerrándose.]*

**ZETA (sonriendo de oreja a oreja, hablando rápido):**  
«¡Vale, vale, vale! Tres minutos de emisión antes de que reseteen el nodo de carretera. Nuevo récord personal. Y además… ¡mira quién acaba de subir de Remache!»

*[Zeta baja un par de pasos, señala el Visor Analógico de Ari y silba por lo bajo.]*

**ZETA:**  
«Tú eres \PN, ¿no? El del callejón de Sora. Te vi el paquete en el muelle ayer y esta mañana me saltó una anomalía de telemetría justo donde estaba aparcado el dron de Kael Vance. O sea: has salido vivo de tu primer contacto con un v4. Qué maravilla.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «¿Me estás siguiendo desde el puerto? Quítate de en medio si no quieres problemas con los drones.»
- **`[B]` (Humano):** «Gracias por dejar ciegos a esos dos cacharros. ¿Quién eres exactamente?»
- **`[C]` (Ruido):** «Bonito grafiti. ¿Cuánto tarda SYNAPSE en borrarlo y mandarte una factura?»

*[RESPUESTAS DIFERENCIADAS DE ZETA:]*

- **Si `[A]`:**  
  **ZETA:** «Eh, tranquilo, piedra de río. No te sigo a ti, sigo las frecuencias muertas de la costa. Y ahora mismo tú brillas como un faro apagado en mitad de un mapa azul. Eso me interesa.»
- **Si `[B]`:**  
  **ZETA:** «Zeta. O Zelia, si algún día me firma algo un juez —espero que no—. Soy enlace de **Ruido Blanco**. Hacemos lo único que a SYNAPSE le da urticaria de verdad: meter estática en su escaparate perfecto.»
- **Si `[C]`:**  
  **ZETA:** *(ríe con ganas)* «Cuatro minutos en borrarlo, cero en facturármelo porque mi IP está rebotando ahora mismo en una boya meteorológica del Estrecho. Te veo espabilado.»

*[CONTINUACIÓN COMÚN:]*

**ZETA:**  
«Escucha, porque esto te va a ahorrar un portazo en la cara cuando llegues a **Neo-Mesagosa**. Los de la Torre no te van a dejar acercarte al Estadio Oficial ni a cien metros sin una licencia de Circuito. Y para la licencia te piden implante.»

**ZETA:**  
«Pero bajo el callejón suroeste de la capital —busca la escotilla con luz magenta detrás de la estación vieja— está **El Relé**, el mercado negro subterráneo. Hoy abren inscripciones para la **Copa Cortocircuito**. Tres combates, sin ORÁCULO, emitidos en pirata por nuestra **Frecuencia 7.3**. Si ganas ahí delante de dos mil ojos… hasta los estirados de arriba tendrán que preguntar quién narices eres.»

**ZETA:** *(se vuelve a poner las gafas magenta y da dos pasos hacia la barandilla del viaducto)*  
«Ah, y una cosa más: necesitas al menos **dos Pokémon** en el equipo para inscribirte; Don Rufino no deja pelear a novatos con un solo bicho. Y si te cruzas con mi colega **Vera** más adelante en la autovía, no te confíes: le encanta usar estados para volver locos a los visores. ¡Nos vemos abajo, \PN!»

*[Zeta lanza un pequeño señuelo sónico que distrae a los drones y desaparece por las escaleras de mantenimiento del peaje. `SW_ZETA_ALIADA = ON` (contacto inicial registrado).]*

### Encuentros tácticos de Ruta 1 (`Map104`)

- **Hacker de Ruta «Vera» `(24, 26)`** — `TrainerBattle.start(:HACKER_SUBSUELO, "Vera")` (`Joltik` Nv. 11, `Zorua` Nv. 12 con `:JUGADACIEGA` · Sin ORÁCULO):
  - *Pre-combate:* «¿Zeta te ha dado el chivatazo de El Relé? Vamos a ver si sabes sobrevivir sin que un visor te sople los turnos.»
  - *Post-combate (`LoseText` PBS):* «Has reventado mi firewall antes de que pudiera cerrar el puerto. No está mal para alguien sin implante.»
- **Corredor Analógico «Brais»** *(si Ari no combatió con él en Cabo Remache o en el tramo sur de la autovía)* — `TrainerBattle.start(:CORREDOR_ANALOGICO, "Brais")` (`Scraggy` Nv. 10, `Blitzle` Nv. 11 · Sin ORÁCULO):
  - *Pre-combate:* «¿Subes a la capital por tu cuenta? Enseña qué llevas antes de que te coman los de arriba.»
  - *Post-combate (`LoseText` PBS):* «Buen combate. En el Relé no valen las excusas ni los visores prestados.»
- **Operador SYNAPSE de Peaje `(18, 21)`** — Primer combate ORÁCULO de ruta (`SW_BATALLA_ORACULO = ON`, Confianza base 50):
  - *Pre-combate:* «Tramo monitorizado de acceso a la Meseta. Ciudadano sin perfil detectado: sométase a evaluación estándar.»
  - *Al provocar DESFASE:* «¡Eh! ¿Qué le pasa a la lectura del casco? ¡Me está dando error de fase!»
  - *Post-combate:* «Anomalía registrada… Pase, pero en la plaza no durará diez minutos.»

### Subescena 1.1C — El Mirador Norte (`Map104` `(17, 07)`)

*[ACOTACIÓN: Al coronar la última rampa de la Autovía Solar, el horizonte se abre de golpe: **Neo-Mesagosa** brilla abajo como un circuito impreso descomunal de vidrio, acero y lluvia azulada. En el centro exacto de la ciudad se clava contra las nubes la **Torre SYNAPSE**. Junto al quitamiedos mojado está **Kael Vance**, mirando las luces sin sacar ninguna Poké Ball.]*

**KAEL (sin girarse del todo):**  
«Bonita desde lejos, ¿verdad? Cuando vives aquí arriba dejas de oír la lluvia. Todo tiene doble cristal.»

**KAEL:**  
«No vengo a pelear. Solo paso a decirte que si bajas a ese agujero del suroeste del que habla todo el mundo, ten cuidado con quién te graba. En Neo-Mesagosa nadie hace nada gratis. Ni SYNAPSE… ni Ruido Blanco.»

*(Kael se ajusta el visor v4. Un leve tic le cruza el párpado derecho antes de marcharse hacia las puertas sur de la capital.)*

*[Ari avanza hacia el norte `(16..19, 00)` y entra en `Map105` — Neo-Mesagosa.]*

---

## ESCENA 1.2 — `Map105` NEO-MESAGOSA, `Map106` CLÍNICA SYNAPSE Y `Map107` TORRE SYNAPSE: «EL VIDRIO Y EL PAPEL»

- **Mapas:** `Map105` Neo-Mesagosa (`64×54`, `:metro_neon` `:Rain` power 5, `[-26, -12, 24, 10]`) · `Map106` Clínica SYNAPSE (`20×15`, `:interior_cyber` `[-4, 4, 10, 0]`) · `Map107` Torre SYNAPSE — Vestíbulo (`26×20`, `:interior_cyber` `[-12, -6, 12, 4]`).
- **Audio:** `[BGM exterior: NV_Plaza_Synapse.opus — synthwave frío, lluvia intensa y zumbido de monorraíl]` · `[BGM interior: silencio climatizado con nota ambiental minimalista cian]`.

*[ACOTACIÓN: El contraste con Cabo Remache es una bofetada. En `Map105` no hay chapa oxidada ni olor a caldo: el suelo de granito oscuro pulido refleja ríos de LEDs cian, un monorraíl silencioso cruza por el viaducto elevado y la gente camina en filas casi paralelas siguiendo indicaciones discretas en sus lentillas. En la fuente holográfica central `(31, 29)`, una proyección repite con voz serena el 99,8 % de Julian Aster. Nadie levanta la vista. Al fondo norte, la escalinata imperial sube hasta el vidrio blanco quirúrgico de la **Torre SYNAPSE** `(32, 14)`, y al este reluce el **Estadio Oficial de Neo-Mesagosa** `(48, 30)`.]*

### Subescena 1.2A — Contraste quirúrgico en `Map106` Clínica SYNAPSE (`(18, 36)`)

*[ACOTACIÓN: Al cruzar las puertas automáticas de `Map106`, la lluvia desaparece de golpe. Huele a ozono y desinfectante caro. El suelo es blanco espejo. Tras el mostrador curvo `(10, 03)`, la **Enfermera SYNAPSE** sonríe con calidez reglamentaria mientras recibe las Poké Balls de Ari.]*

**ENFERMERA SYNAPSE:**  
«Bienvenido al Centro de Activos y Bienestar de Neo-Mesagosa. Permítame sus unidades para diagnóstico y recuperación inmediata.»

*[SFX: Melodía de curación clínica, fría y sintética. Al terminar, una luz ámbar parpadea en la pantalla del mostrador.]*

**ENFERMERA SYNAPSE:** *(su sonrisa no desaparece, pero su voz baja un matiz administrativo)*  
«Sus Pokémon están al cien por cien. Debo informarle, no obstante, de que el sistema ha detectado ausencia de perfil biométrico del titular y varios índices de eficiencia no calibrados. Si desea conservar acceso prioritario en la red clínica, le sugiero tramitar ORÁCULO Lite en recepción. Que tenga un día eficiente.»

*[ACOTACIÓN: En la sala de espera `(15, 10)`, un entrenador de mediana edad con abrigo gris aprieta contra el pecho una Poké Ball temblándole las manos.]*

**ENTRENADOR DE LA SALA DE ESPERA (murmurando a Ari al verle sin lentilla):**  
«Tú no llevas visor, ¿verdad? Qué suerte tienes… o qué locura. Mi Growlithe acaba de bajar a IE veintinueve tras una lesión en el tendón. Si mañana el algoritmo lo marca como *Descarte*, el seguro me exige entregarlo para “reubicación”. Llevo seis años con él…»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «No lo entregues. Si bajas al sur, en Cabo Remache o en el callejón suroeste hay sitios donde no miran ese número.»
- **`[B]` (Humano):** «Lo siento de verdad. Si de verdad lleva seis años contigo, ninguna pantalla tiene derecho a ponerle fecha de caducidad.»
- **`[C]` (Ruido):** «“Reubicación” es la palabra bonita que usan para tirarlos a la autovía. Mándalos a la mierda y sal de aquí con él.»

- **Si `[A]`:** **ENTRENADOR:** *(abre los ojos, aferrando la cápsula)* «…El callejón suroeste. Gracias. No le digas a nadie que hemos hablado.»
- **Si `[B]`:** **ENTRENADOR:** *(traga saliva)* «Eso es lo que me repito desde anoche. Gracias por no decirme que “es por su bien”. Ya no aguantaba oírlo una vez más.»
- **Si `[C]`:** **ENTRENADOR:** *(mira nervioso hacia la cámara del techo, pero asiente despacio)* «Tienes razón… Voy a sacar el coche esta noche. Gracias, chaval.»

### Subescena 1.2B — `Map107` Torre SYNAPSE y el Inspector Ismael Orduña (`(32, 14)`)

*[ACOTACIÓN: Ari sube la escalinata imperial y entra en el hall monumental de **`Map107` — Torre SYNAPSE**. Columnas de vidrio cian de veinte metros, un globo holográfico gigante de Paldea 2089 girando en el centro `(11..15, 08..10)` —con un extraño punto muerto sin señal en el noroeste, sobre Enclave Raíz— y, en el ala oeste `(02..06, 05..10)`, una vitrina iluminada con el expediente oficial de **Ciudad Brasa 2057 — Combate 000**.]*

- *(Interacción opcional en `(04, 08)` — **Dr. Aurelio Quint**, analista de bata blanca observando una tablet):*  
  **DR. QUINT:** «¿Un visitante sin lentilla en el vestíbulo central? Curioso… Dígame una cosa, joven: cuando decide girar a la izquierda en una esquina, ¿cuánto tarda en dudar? Nuestros últimos modelos v4 reducen la duda a cero milisegundos. A veces me pregunto si eso sigue llamándose decidir… Olvide que he hablado.»

*[ACOTACIÓN: Al acercarse Ari al mostrador de la **Recepcionista Holográfica** `(13, 12)` para solicitar inscripción al Estadio Oficial de Neo-Mesagosa:]*

**RECEPCIONISTA HOLOGRÁFICA:**  
«Bienvenido a la sede central del Circuito Oficial SYNAPSE. Escaneando credencial de aspirante… *(pausa de un segundo; destello rojo suave)* Acceso denegado. No consta implante ORÁCULO homologado ni licencia de Circuito activa. Sin validación predictiva no está autorizado a retar a la Líder Nadia Voss.»

*[ACOTACIÓN: Antes de que Ari dé media vuelta, una voz cansada pero firme interviene desde junto a la columna este. Es un hombre de unos cincuenta años con un traje beige ligeramente arrugado, corbata verde oliva apagada y un portafolios de cuero lleno de carpetas de papel real —algo casi fósil en 2089—. Es el **Inspector Ismael Orduña**, de la Comisión de Regulación.]*

**INSPECTOR ISMAEL ORDUÑA:**  
«Perdone que interrumpa, joven. ¿Es usted el aspirante sin perfil que ha subido desde Cabo Remache? Permítame… Ismael Orduña, Inspector Técnico de la **Comisión de Regulación del Circuito**.»

*[Orduña saca una tarjeta acreditativa física, plastificada y gastada por los bordes, y la acerca brevemente a la vista de Ari antes de bajar la voz para que los micrófonos del mostrador no capten con claridad.]*

**INSPECTOR ORDUÑA:**  
«El holograma le ha dicho la mitad de la verdad, que es la forma más rentable de mentir. Es cierto que SYNAPSE exige implante para expedir licencias ordinarias. Pero cuando se redactó la Ley de Seguridad Predictiva en 2064, un viejo jurista —al que luego jubilaron deprisa— dejó escrito el **Artículo 14: la Cláusula de Exención Analógica**.»

**INSPECTOR ORDUÑA:**  
«Según esa cláusula, cualquier ciudadano sin implante que demuestre competencia táctica real ganando una competición pública verificada ante un funcionario de la Comisión tiene derecho legal a una **Licencia Provisional** para retar a los Líderes del Circuito Oficial.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Si esa ley existe desde hace veinticinco años, ¿por qué no la ha usado nadie?»
- **`[B]` (Humano):** «¿Por qué me cuenta esto a mí, Inspector? Si le oyen aquí dentro le van a buscar la ruina.»
- **`[C]` (Ruido):** «¿Una competición pública? Supongo que no se refiere al bingo de la cafetería.»

*[RESPUESTAS DIFERENCIADAS DEL INSPECTOR ORDUÑA:]*

- **Si `[A]`:**  
  **INSPECTOR ORDUÑA:** «Porque lleva nueve años sin invocarse. Primero, porque nadie ganaba un torneo público sin implante. Y segundo, porque la Comisión apenas tiene presupuesto para imprimir sellos; SYNAPSE financia la mitad de nuestra partida anual y mis superiores prefieren que el Artículo 14 duerma en un cajón.»
- **Si `[B]`:**  
  **INSPECTOR ORDUÑA:** *(sonríe con cansancio honrado y se ajusta los puños de la chaqueta beige)* «Llevo dieciocho años firmando actas de cierre de estadios que nadie lee. Mi superior dice que buscar anomalías es perder el tiempo. Yo creo que cumplir la ley tal como se escribió es lo último serio que me queda antes de jubilarme.»
- **Si `[C]`:**  
  **INSPECTOR ORDUÑA:** *(suelta una risa breve y seca por la nariz)* «Me temo que no bastaría con el bingo, no. Pero hay un torneo clandestino esta noche en el subsuelo del callejón suroeste: la **Copa Cortocircuito**, en un lugar llamado *El Relé*. Mientras haya registro audiovisual y un testigo público de la Comisión presente, el Artículo 14 me obliga a validar el resultado.»

*[CONTINUACIÓN COMÚN:]*

**INSPECTOR ORDUÑA:**  
«Estaré al fondo de la sala, de paisano y sin llamar la atención. Si consigue inscribirse y ganar las tres rondas sin implante, yo mismo le sellaré la **Licencia Provisional** allí mismo. Y ni siquiera SYNAPSE podrá cerrarle las puertas del Estadio de Nadia Voss sin saltarse su propia ley en directo.»

**INSPECTOR ORDUÑA:**  
«Una advertencia de funcionario viejo, \PN: si va a bajar a *El Relé*, asegúrese de llevar al menos dos Pokémon entrenados… y vigile a los tramposos. Si detecto fraude por su parte, no habrá sello.»

*[Orduña asiente con educación seca y se retira hacia las puertas del vestíbulo. `VAR_ESCENA = 75`.]*

---

## ESCENA 1.3 — `Map109` MERCADO NEGRO SUBTERRÁNEO («EL RELÉ») Y LA COPA CORTOCIRCUITO: «TRES RONDAS SIN RED»

- **Mapa:** `Map109` — Mercado Negro Subterráneo («El Relé») (`26×18`, `TS 36 PC2089_Interiors`).
- **Bioma / Tono:** `:interior_cyber` · Penumbra verde-magenta `[-18, -14, 12, 12]`.
- **Audio:** `[BGM: NV_Mercado_Silicio.opus — bajo electrónico crudo, murmullo humano real, zumbido de monitores CRT]` · `[SFX: cerrojo pesado, aplausos de verdad sin eco sintético]`.
- **Acceso:** Escotilla iluminada en magenta del callejón suroeste de `Map105` `(10, 44)` enseñando `:PASEANALOGICO`.

*[ACOTACIÓN: Al bajar las escaleras metálicas de la escotilla, el aire cambia por completo: huele a cobre caliente, humedad de túnel de metro y tabaco de liar. Azulejos viejos de la antigua Línea 0 cubiertos de grafiti, bombillas de filamento ámbar colgadas de cables trenzados y un espacio central despejado con cinta amarilla en el suelo que sirve de pista de combate. A diferencia del Estadio Cero, aquí la gente habla, discute, ríe y huele a lluvia. En la esquina noreste `(19, 06)`, **Zeta** ajusta tres portátiles rodeados de antenas emitiendo por **Frecuencia 7.3**. Tras el mostrador de hardware clandestino `(06, 06)`, un hombre corpulento de gafas de soldadura subidas a la frente y bufanda ámbar limpia un módulo de cobre: **Don Rufino**.]*

### Subescena 1.3A — Don Rufino e Inscripción en la Copa Cortocircuito

**DON RUFINO (levantando la vista por encima de las gafas):**  
«Vaya, el papel sellado de Sora Kuroda. Hacía meses que la vieja no mandaba sangre nueva por esta escalera. Siéntate si quieres, pero no toques las cajas de la izquierda: son inhibidores sin calibrar.»

**DON RUFINO:**  
«Soy Rufino. Esto es **El Relé**, y lo que tienes detrás es la **Copa Cortocircuito**. Tres rondas seguidas, eliminación directa. Sin ORÁCULO, sin arbitraje de SYNAPSE y sin garantías de que salgas con las mismas ganas con las que entraste. Inscripción: quinientos créditos. Premio para el que quede en pie: tres mil créditos y un nombre que mañana repetirá toda la red pirata.»

**DON RUFINO:** *(baja un punto el volumen y echa una ojeada rápida hacia la esquina donde un hombre alto y ancho de espaldas espera con los brazos cruzados)*  
«Y un consejo de la casa antes de que pongas tu nombre en la pizarra: el ganador de las tres últimas ediciones no falla un turno. Nunca. Si durante el torneo ves a alguien peleando como una máquina… no montes un escándalo a voces. Me miras a mí y me dejas parar la ronda.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Me inscribo. Aquí tienes los quinientos.» *(Si no tiene 500 Cr., Rufino los fía contra el premio: «Te los apunto a deuda; me cobro si ganas o me debes un recado.»)*
- **`[B]` (Humano):** «Si sospechas que ese tipo hace trampas, ¿por qué le dejas inscribirse otra vez?»
- **`[C]` (Ruido):** «¿El hombre del traje beige del fondo viene a apostar o a tomar apuntes?»

- **Si `[B]`:**  
  **DON RUFINO:** «Porque en el Subsuelo no se acusa sin pruebas delante de todo el barrio, chaval. Bruno tiene boca que alimentar y manos grandes; si lo echo por sospechas, pierdo la mitad del público. Si alguien le rompe la racha en pista… entonces hablaremos claro.»
- **Si `[C]`:**  
  **DON RUFINO:** *(sonríe de medio lado)* «Buen ojo. El de la Comisión lleva media hora fingiendo que lee un periódico de papel. Mientras no traiga drones detrás, aquí entra cualquiera que pague su entrada.»
- **Si `[A]` (y tras `[B]`/`[C]`):**  
  - *(Verificación obligatoria: si `SW_SEGUNDO_POKEMON = OFF` / equipo < 2 Pokémon, Rufino niega la inscripción: «Necesitas al menos dos Pokémon en activo para la Copa, chaval. Sube a la Autovía o date una vuelta por el muelle y vuelve cuando no vengas cojo.»)*
  - *(Con ≥ 2 Pokémon:)* `SW_TORNEO_INSCRITO = ON` · `VAR_TORNEO_RONDA = 0` · `VAR_ESCENA = 80`.  
  **DON RUFINO:** «Apuntado: **\PN**. Pasa a la marca amarilla. ¡Silencio en la galería, que arrancamos la Ronda Uno!»

*(Nota: Entre rondas, Ari puede hablar con **Kira** o comprar en el puesto de Rufino; Rufino cura al equipo en el regenerador analógico tras cada combate.)*

---

### Subescena 1.3B — Ronda 1: Tuerca (`CORREDOR_ANALOGICO,Tuerca`)

*[ACOTACIÓN: Salta a la pista un mecánico de unos veintidós años con el mono manchado de grasa hidráulica, guantes sin dedos y una sonrisa nerviosa pero sincera. Es **Tuerca**, al que Ari vio cacharreando piezas en el Taller de Sora.]*

**TUERCA:**  
«¡Anda, si eres tú, \PN! ¡Vaya suerte me ha tocado en el sorteo! Llevo seis meses ahorrando la inscripción para mi primera Copa de verdad. Escucha: sé que vienes apadrinado por Sora, pero hoy no me quites el titular, ¿vale?»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Nada personal, Tuerca. Vamos al grano.»
- **`[B]` (Humano):** «Si has ahorrado seis meses, no pienso regalarte el combate. Te mereces que pelee en serio.»
- **`[C]` (Ruido):** «Relájate. Si ganas tú, prometo decirle a Sora que me diste una paliza.»

- **Si `[A]`:** **TUERCA:** «Así me gusta, sin rodeos. ¡Vamos allá!»
- **Si `[B]`:** **TUERCA:** *(asiente con respeto genuino)* «Eso es lo que quería oír. ¡A por todas!»
- **Si `[C]`:** **TUERCA:** *(suelta una carcajada corta)* «¡Trato hecho! Que se entere todo Remache.»

- **Reglas:** `SW_BATALLA_ORACULO = OFF` (combate puramente analógico, sin barra de Confianza; sistema Impulso).
- **Llamada PBS:** `TrainerBattle.start(:CORREDOR_ANALOGICO, "Tuerca")`
- **Equipo:** `RATTATA` Nv. 10 (*Placaje, Ataque Rápido, Mordisco, Látigo*) · `ZUBAT` Nv. 11 (*Absorber, Supersónico, Impresionar, Mal de Ojo*).

#### Diálogos en combate y cierre
- **Al sacar a su segundo Pokémon (`Zubat` Nv. 11):**  
  **TUERCA:** «¡Eh, qué reflejos! Pero todavía no has visto cómo vuela este en un túnel sin luz.»
- **Derrota de Tuerca (`LoseText` PBS):**  
  **TUERCA:** «Ya me lo temía. Aun así, ¡vaya combate sin visor! Habla bien de mí por Remache.»
- **Post-combate (`SW_TORNEO_R1 = ON`, `VAR_TORNEO_RONDA = 1`, `REP_SUBSUELO += 3`):**  
  *[Tuerca choca el puño contra el antebrazo de Ari, jadeando pero sin rencor.]*  
  **TUERCA:** «Me has leído el giro sin una sola pantalla delante. Escucha: la siguiente es **Lena**. Antes corría en el circuito oficial y tiene mala leche con el ritmo, así que no te duermas.»

---

### Subescena 1.3C — Ronda 2: Lena «Lente Roto» (`CORREDOR_ANALOGICO,Lena`)

*[ACOTACIÓN: La galería baja el murmullo. Avanza hasta la marca amarilla una mujer de unos veintiocho años con chaqueta oscura gastada y el armazón vacío de un viejo visor ORÁCULO todavía atornillado sobre la ceja derecha, sin lente, como una reliquia que no se ha atrevido a quitarse. Es **Lena «Lente Roto»**.]*

**LENA:**  
«He visto tu primera ronda. No miras hacia arriba a la derecha antes de dar una orden. Eso me dice que nunca llevaste un v2.»

**LENA:**  
«Yo tuve ORÁCULO cinco años. Me pagaba el alquiler ganando clasificatorios menores en Neo-Mesagosa… hasta que me lesioné la rodilla, bajé del percentil sesenta y SYNAPSE me cortó la licencia y me reclamó la deuda del implante. Me lo arrancaron en una clínica en doce minutos. Al salir a la calle casi vomito: el mundo sin números encima de cada persona parece… demasiado grande. Y demasiado silencioso.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Entonces ya sabes que aquí dentro nadie te va a soplar el turno.»
- **`[B]` (Humano):** «¿Por qué sigues llevando la montura rota en la frente?»
- **`[C]` (Ruido):** «¿Y ahora te desquitas machacando novatos en un túnel del metro?»

- **Si `[A]`:**  
  **LENA:** «Exacto. Por primera vez en cinco años, si meto la pata, la pata es mía.»
- **Si `[B]`:**  
  **LENA:** *(se toca el metal frío de la sien con dos dedos)* «Para no olvidar lo cómodo que era no pensar. Si me la quito, igual un día vuelvo a firmar.»
- **Si `[C]`:**  
  **LENA:** *(sonríe sin malicia)* «No te vengas arriba, novato. Todavía no has aguantado dos turnos contra un Voltorb de galería.»

**LENA:**  
«No te voy a regalar un centímetro, ¿vale? Pero… me gusta cómo te mira tu Pokémon. No te mira como si fueras un mapa. Vamos.»

- **Reglas:** `SW_BATALLA_ORACULO = OFF`.
- **Llamada PBS:** `TrainerBattle.start(:CORREDOR_ANALOGICO, "Lena")`
- **Equipo:** `VOLTORB` Nv. 11 (*Carga, Impactrueno, Chispa, Rodar*) · `GRIMER` Nv. 12 (*Destructor, Gas Venenoso, Fortaleza, Anulación* · Obj. `ORANBERRY`).

#### Diálogos en combate y cierre
- **Al sacar a `Grimer` Nv. 12:**  
  **LENA:** «¡Ahí está ese hueco en el estómago! No sé qué vas a hacer ahora… y qué bien sienta.»
- **Derrota de Lena (`LoseText` PBS):**  
  **LENA:** «Me gusta perder así. Sin porcentajes en la sien, solo dos entrenadores leyendo el aire.»
- **Post-combate (`SW_TORNEO_R2 = ON`, `VAR_TORNEO_RONDA = 2`):**  
  **LENA:** «Eres bueno, \PN. Pero escucha una cosa antes de la final: **Bruno** lleva dos horas sin parpadear igual con el ojo izquierdo. Yo conozco ese tic. No te fíes del silencio de ese hombre.»

---

### Subescena 1.3D — Intermedio en el vestuario con Zeta

*[ACOTACIÓN: Don Rufino anuncia diez minutos de descanso antes de la final y cura al equipo de Ari. En el pasillo lateral tras las cortinas de lona, **Zeta** entra casi corriendo con el portátil abierto bajo el brazo, iluminando su cara en magenta.]*

**ZETA:**  
«¡Vale, vale, vale, respira! Dos mil cien conexiones simultáneas en Frecuencia 7.3. Y no son solo ratas del subsuelo: la mitad son IPs “limpias” de pisos de Neo-Mesagosa que se han saltado el filtro parental de SYNAPSE porque se mueren de asco viendo el 99,8 %. Tu nombre ya está rodando por tres servidores.»

**ZETA:**  
«Y agárrate: el señor beige del fondo no ha dejado de teclear en un bloc físico desde tu Ronda Uno. Ah, y una cuenta corporativa de la Academia ha reproducido tu combate contra Lena cuatro veces seguidas. Dirección de terminal: **Kael Vance**.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Me da igual quién mire. Dime qué sabes del tipo de la final.»
- **`[B]` (Humano):** «¿Kael lo ha visto cuatro veces? …No me sorprende.»
- **`[C]` (Ruido):** «Pásale el enlace en alta definición, a ver si su visor echa humo.»

- **Si `[A]`:** **ZETA:** «Directo al grano, vale, me gusta.»
- **Si `[B]`:** **ZETA:** *(baja la velocidad un segundo)* «Oye… no sé qué historia tenéis ese chico y tú, pero nadie revisa cuatro veces un combate de galería si solo está cumpliendo un informe.»
- **Si `[C]`:** **ZETA:** «¡Ja! No me tientes, que tengo su correo de la Academia en favoritos.»

**ZETA:** *(se pone seria de verdad y acerca la pantalla del portátil a Ari, mostrando una gráfica de picos irregulares en rojo)*  
«Escucha. He escaneado la sala mientras peleaba **Bruno “Mandíbula” Kessler**. Ese tío lleva un **chip pirata ORÁCULO-Lite** soldado bajo la piel de la sien. Una copia barata de mercado negro, sin disipador térmico ni limitador de retorno. Si lo llevas al límite —si le metes un **DESFASE** real— esa porquería se va a sobrecargar.»

**ZETA:** *(coloca un módulo pequeño y pesado en la palma de Ari)*  
«Toma esto: una **Batería Estática** y un **Inhibidor de Señal** que tenía de repuesto. Si la cosa se pone fea contra él, métele ruido hasta que el chip pierda el norte. Y ten cuidado: Bruno no es un villano de película… pero está desesperado. Y los desesperados muerden fuerte.»

- *Sistema:* Entrega `:INHIBIDORSENAL` ×1 y `:BATERIAESTATICA` ×1.

---

### Subescena 1.3E — Final de la Copa Cortocircuito: Bruno «Mandíbula» Kessler (`CORREDOR_ANALOGICO,Bruno`)

*[ACOTACIÓN: El público se apiña alrededor de la cinta amarilla. En el fondo, el Inspector Orduña observa en silencio junto a una columna. En el extremo opuesto de la pista espera **Bruno «Mandíbula» Kessler** (39 años, chaqueta biker raída, cicatriz en la quijada, manos grandes llenas de callos de estibador). Bajo el pelo corto de la sien izquierda, apenas visible cuando gira la cabeza hacia la bombilla, asoma una pequeña inflamación azulada.]*

**DON RUFINO (desde el borde de la pista):**  
«¡Final de la Copa Cortocircuito! Tricampeón **Bruno Kessler** contra el aspirante de Cabo Remache, **\PN**. Tres contra tres. ¡A pista!»

**BRUNO (voz ronca, baja, solo para que Ari la oiga al cruzar miradas):**  
«No hay nada personal, chaval. Te has ganado llegar aquí. Pero yo no puedo permitirme perder esta bolsa.»

**BRUNO:**  
«Tengo una cría de siete años con una prótesis que hay que ajustar cada diez meses y el muelle me echó cuando automatizaron las grúas. Gano porque esta cosa me dice cuándo golpear. Si pierdo esta noche, mañana volvemos al barro.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Eso que llevas en la sien es un chip pirata. Sabes que te va a freír si lo fuerzas.»
- **`[B]` (Humano):** «Todos aquí abajo tenemos algo que perder, Bruno. No te juzgo… pero tampoco voy a dejarme ganar.»
- **`[C]` (Ruido):** «Pues vamos a ver cuánto aguanta la batería de tu chatarra contra alguien que no repite patrones.»

*[RESPUESTAS DIFERENCIADAS DE BRUNO:]*

- **Si `[A]`:**  
  **BRUNO:** *(baja la mirada un instante; su voz suena a resignación vieja)* «…No lo digas tan alto. Y créeme, sé exactamente lo que quema. Me da igual mientras pague la factura de junio.»
- **Si `[B]`:**  
  **BRUNO:** *(asiente despacio, apretando la Poké Ball hasta blanquear los nudillos)* «No te he pedido que te dejes ganar. Solo quería que supieras por qué no voy a tener piedad. Saca al primero.»
- **Si `[C]`:**  
  **BRUNO:** «Hablas como alguien que todavía no ha visto una carta de desahucio con el nombre de su hija arriba. Ven y pruébalo.»

- **Reglas:** `SW_BATALLA_ORACULO = ON` · `SW_BATALLA_CHIP_PIRATA = ON` (`232`) · `VAR_CONFIANZA_BASE = 50` (45–50).
- **Llamada PBS:** `TrainerBattle.start(:CORREDOR_ANALOGICO, "Bruno")`
- **Equipo canónico:**
  1. **Poochyena** Nv. 12 (*Placaje, Aullido, Ataque Arena, Mordisco* · Hab. Pies Rápidos).
  2. **Koffing** Nv. 13 (*Gas Venenoso, Polución, Pantallahumo, Niebla Clara* · Hab. Levitación).
  3. **Mightyena** Nv. 14 (*Mordisco, Aullido, Contoneo, Alarido* · Obj. `ORANBERRY` · Hab. Intimidación).

#### Diálogos en combate (sincronizados con `008_BossCinematics.rb`)
- **Turno 1 (`:battle_start`):**  
  **BRUNO:** «No hay nada personal. Gano porque el visor me dice cuándo. Si pierdo, vuelvo al barro.»
- **Cuando Confianza < 40 % (`:low_confidence`):**  
  *[FX: Pequeño chispazo azul-blanco en la sien de Bruno; el público murmura alarmado.]*  
  **BRUNO:** «Oye… no, no, no… ¿por qué chispea esta cosa en la sien?»
- **Al provocar DESFASE (`:desync_start` — Sobrecarga de Chip Pirata):**  
  *[SFX: Latigazo eléctrico seco y olor a ozono quemado. Bruno cae sobre una rodilla agarrándose la sien izquierda.]*  
  **BRUNO:** «¡Arde! ¡Quema en la sien! ¡Quitádmelo!»  
  **DON RUFINO (levantando la mano):** «¡Alto un segundo! ¡Eh, ese cabrón lleva un chip pirata y se le acaba de freír el retorno!»  
  **\c[2][CHIP PIRATA]:\c[0]** *«Sobrecarga por feedback: el implante se ha frito y la Confianza cae al 0 % para el resto del combate.»*  
  *[Bruno se arranca la carcasa humeante de la sien con un gemido seco, la tira al hormigón y se pone en pie tambaleándose.]*  
  **BRUNO:** «No pares el combate, Rufino… ¡No he caído todavía! ¡Mightyena, sin cables!»
- **Al quedar su último Pokémon — `Mightyena` Nv. 14 (`:last_pokemon`):**  
  **BRUNO:** «Sin chip y contra las cuerdas… pero todavía no me has tumbado.»
- **Derrota de Bruno (`LoseText` PBS):**  
  **BRUNO:** «El feedback del chip me ha quemado la sien… Mi hija come gracias a estos premios, no a tus lecciones.»

---

### Subescena 1.3F — Post-combate y DECISIÓN `D2` (El destino de Bruno Kessler)

*[ACOTACIÓN: El silencio en la galería subterránea es espeso. Bruno está sentado en una caja de madera junto al borde de la pista, sujetándose una gasa fría contra la quemadura limpia pero dolorosa de la sien. A dos pasos, Don Rufino sostiene el chip pirata carbonizado entre dos dedos. Detrás, el **Inspector Ismael Orduña** se ha acercado con el cuaderno de actas abierto.]*

**DON RUFINO (mirando a Ari):**  
«El feedback le ha fundido el circuito, pero ha tenido suerte: quemadura superficial, vivirá. El problema es otro, \PN. Las reglas de El Relé son claras y además tenemos a la Comisión delante. Si levanto acta de implante ilegal, Bruno no vuelve a pisar una pista y le cae una multa que no paga en diez años. Tú le has ganado. Tú decides cómo se cierra esta noche.»

**BRUNO (sin levantar los ojos del suelo, voz rota y seca):**  
«Esa luz de tu visor… me lo ha reventado entero. Haz lo que tengas que hacer, chaval. Solo te pido una cosa: si me denuncias, no me des un sermón.»

**ELECCIÓN — DECISIÓN `D2`:**
- **`[A]` Perdonarlo y pagarle la clínica analógica (−300 Cr. del premio).**  
  *«Ha terminado el combate sin el chip. Quédate trescientos créditos para que te curen esa quemadura y no vuelvas a meterte basura en la cabeza.»*
- **`[B]` Delatarlo oficialmente ante el Inspector Orduña y la Comisión.**  
  *«Llevaba tres años robando bolsas con un chip pirata. Levante acta, Inspector. Si queremos que las reglas valgan algo, valen para todos.»*
- **`[C]` No decir nada y apartarse.** *(Neutral.)*  
  *«El combate ya ha terminado. Arregladlo entre vosotros.»*

*[DESARROLLO DE RAMAS `D2`:]*

- **Si elige `[A]` (Perdonar y pagar la clínica):**  
  - *Sistema:* `SW_BRUNO_PERDONADO = ON` · `REP_SUBSUELO += 10` · −300 Cr. (se descuentan del premio).  
  *[Bruno levanta la cabeza despacio, incrédulo. Mira el dinero y luego a Ari.]*  
  **BRUNO:** «…¿Por qué? Te acabo de intentar tumbar haciendo trampa.»  
  **ARI:** «Porque ya has pagado bastante por hoy. Cuida a tu hija.»  
  **BRUNO:** *(traga saliva y aprieta los dientes)* «No me voy a olvidar de esto, \PN. Cuando necesites entrenar de verdad —sin chips, sin trucos— búscame aquí abajo. Te debo una.»  
  **DON RUFINO:** «Bien jugado, chaval. Tienes más estómago que la mitad de esta galería.»  
  *(El Inspector Orduña cierra el bolígrafo con un suspiro comprensivo: «No constará infracción penal; el combate finalizó en igualdad analógica.»)*

- **Si elige `[B]` (Delatarlo a la Comisión):**  
  - *Sistema:* `SW_BRUNO_PERDONADO = OFF` · `REP_COMISION += 8` · `REP_SUBSUELO -= 5`.  
  *[Un murmullo incómodo recorre las gradas del subsuelo. Orduña asiente con seriedad institucional y anota el número de serie del chip carbonizado.]*  
  **INSPECTOR ORDUÑA:** «Consta en acta: uso de hardware ORÁCULO no homologado en competición pública. Señor Kessler, recibirá notificación administrativa. No habrá detención hoy, pero queda inhabilitado.»  
  **BRUNO:** *(se levanta despacio sin mirar a Ari)* «Me lo merezco. Pero no me mires cuando salga por la escalera.»  
  **DON RUFINO:** *(murmurando a Ari)* «Tienes razón según el libro, \PN. Pero recuerda dónde estás: los libros aquí abajo no siempre calientan la cena.»

- **Si elige `[C]` (Silencio neutral):**  
  - *Sistema:* `SW_BRUNO_PERDONADO = OFF` (sin bonificaciones ni penalizaciones).  
  **DON RUFINO:** «Justo y seco. Bruno, recoge tus cosas y lárgate un mes hasta que se enfríe el ambiente.»  
  **BRUNO:** *(asiente una sola vez y desaparece entre las sombras de la galería).*

---

### Subescena 1.3G — Entrega del Premio y la Licencia Provisional

*[ACOTACIÓN: Don Rufino alza el brazo de Ari. La galería estalla en aplausos de verdad —desordenados, ruidosos, humanos—. Zeta levanta el puño junto a su cámara pirata.]*

**DON RUFINO:**  
«¡Campeón de la Copa Cortocircuito: **\PN**, sin implante y sin red! Aquí tienes tus tres mil créditos *(o 2.700 si pagaste la clínica de Bruno)*. Esta puerta y mi puesto de hardware están abiertos para ti cuando los necesites.»

- *Sistema:* +3.000 Cr. (o ajuste D2) · `SW_TORNEO_FINAL = ON` · `SW_TORNEO_CAMPEON = ON` · `VAR_TORNEO_RONDA = 3` · `REP_SUBSUELO += 10`.

*[ACOTACIÓN: El **Inspector Ismael Orduña** se adelanta con una carpeta verde de la Comisión de Regulación, apoya un sello físico entintado sobre una tarjeta laminada y la golpea con un sonido seco y solemne.]*

**INSPECTOR ORDUÑA:**  
«En virtud del **Artículo 14 de la Ley de Seguridad Predictiva** —Cláusula de Exención Analógica—, y habiendo presenciado personalmente la victoria íntegra del ciudadano **\PN** sin asistencia de telemetría predictiva, expido esta **Licencia Provisional del Circuito Oficial**.»

*[Orduña entrega la tarjeta a Ari.]*

- *Sistema:* Entrega `:LICENCIAPROVISIONAL` · `SW_LICENCIA_PROVISIONAL = ON` · `REP_COMISION += 10` · `VAR_ESCENA = 90`.

**INSPECTOR ORDUÑA:**  
«Es válida en toda Paldea mientras dure su evaluación. Si SYNAPSE le niega el paso ahora, incumple la ley federal delante de dos mil testigos digitales. Su primer reto oficial le espera ahí arriba, en el **Estadio Oficial de Neo-Mesagosa**: la Líder **Nadia Voss**.»

**INSPECTOR ORDUÑA (en voz baja, cerrando el portafolios):**  
«No la subestime ni la juzgue antes de escucharla, \PN. Nadia no es una burócrata de despacho. Es brillante, cree sinceramente en lo que hace… y su visor v3 no perdona medio error. Buena suerte ahí arriba.»

*[Ari sube las escaleras de vuelta a la lluvia de `Map105` — Neo-Mesagosa.]*

---

## ESCENA 1.4 — `Map105` PLAZA SYNAPSE: «EXAMEN DE OFICIO Y SEGUNDO CHOQUE»

- **Mapa:** `Map105` — Neo-Mesagosa, Plaza del Algoritmo y escalinata frente al Estadio Oficial (`(32, 21)` y pasarela sur del Estadio).
- **Bioma / Tono (`011_CyberpunkAtmosphere.rb`):** `:metro_neon` (`:Rain`, power 5, `[-26, -12, 24, 10]`).
- **Audio:** `[BGM: NV_Plaza_Synapse.opus → NV_Mentoria_Sora.opus → NV_Rival_Kael.opus]`.
- **Estado:** `VAR_ESCENA = 95`.

*[ACOTACIÓN: Al emerger Ari por la trampilla del callejón suroeste con la **Licencia Provisional** en el bolsillo, el ambiente de Neo-Mesagosa ha cambiado de forma sutil pero perceptible. Dos ciudadanos «limpios» se detienen a mirarle pasar mientras sus lentillas parpadean buscando un perfil que no existe; un streamer en `(44, 36)` gira su cámara flotante hacia él murmurando «¡Es el de Frecuencia 7.3!». Junto al muro lateral resguardado bajo el viaducto del monorraíl, apoyada con los brazos cruzados y la taza metálica humeando bajo la lluvia, espera **Sora Kuroda**.]*

### Subescena 1.4A — Combate de Graduación / Mentoría con Sora Kuroda (`VETERANO_LIGA,Sora,1`)

**SORA (con una media sonrisa seca bajo la lluvia):**  
«Vaya escándalo has montado ahí abajo. Dos mil espectadores, un chip pirata carbonizado y un funcionario de la Comisión desempolvando un artículo de 2064. Para alguien que solo quería salir de Remache, tienes mala mano para pasar desapercibido.»

**SORA:** *(se aparta de la columna y mira de reojo hacia las cristaleras iluminadas del Estadio Oficial de Nadia Voss)*  
«Antes de que cruces esa puerta de vidrio, para un segundo. En El Relé has peleado contra gente rota y contra un cacharro mal soldado. Dentro de ese estadio te espera un **ORÁCULO v3** real en manos de alguien que sabe combatir incluso cuando se apaga la luz.»

**SORA:**  
«Quiero comprobar con mis propios ojos si sabes aguantar el peso de ser imprevisible… o si solo estás tirando monedas al aire. Porque una jugada impredecible sin control no es valentía, \PN. *(Su voz baja un tono, súbitamente grave, rozando una herida antigua.)* Yo vi lo que pasa cuando alguien improvisa sin medir el precio. Y no voy a mandar a otro crío a cometer mi error.»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Haz la prueba ahora, Sora. Si no doy la talla, prefiero enterarme aquí fuera.»
- **`[B]` (Humano):** «¿Qué pasó de verdad en 2057, Sora? Hablas como si todavía cargaras con alguien a la espalda.»
- **`[C]` (Ruido):** «¿Una ex-campeona pidiendo examen en mitad de una acera mojada? Suena a nostalgia.»

*[RESPUESTAS DIFERENCIADAS DE SORA:]*

- **Si `[A]`:**  
  **SORA:** «Buena respuesta. Seca y sin adornos. Saca el equipo.»
- **Si `[B]`:**  
  **SORA:** *(sus ojos se endurecen un segundo, luego niega despacio con la cabeza)* «Hoy no, \PN. Esa historia tiene nombres que no merecen contarse bajo un anuncio de SYNAPSE. Pero quédate con esto: la libertad en pista cuesta lo mismo que el miedo. Se paga con atención. Demuéstrame que prestas atención.»
- **Si `[C]`:**  
  **SORA:** *(desengancha tres Poké Balls gastadas del cinturón)* «Llámale nostalgia si te consuela mientras te barro el suelo. Vamos a ver cuánto has aprendido desde Remache.»

*(Nota de flujo: Si el jugador prefiere curar antes, puede elegir «Dame un minuto para prepararme» y volver a hablar con Sora en el mismo punto; aceptar lanza el combate de graduación.)*

- **Reglas:** `SW_BATALLA_ORACULO = ON` (simulación avanzada de presión) · `VAR_CONFIANZA_BASE = 65`.
- **Llamada PBS:** `TrainerBattle.start(:VETERANO_LIGA, "Sora", 1)`
- **Equipo canónico (sin `Riolu`):**
  1. **Scraggy** Nv. 15 (*Patada Baja, Vendetta, Golpe Cabeza, Ataque Arena* · Hab. Intimidación).
  2. **Rotom** Nv. 15 (*Impactrueno, Rayo Confuso, Interferencia, Alboroto* · Obj. `INHIBIDORSENAL` · Hab. Levitación).
  3. **Absol** Nv. 16 (*Ataque Rápido, Jugada Ciega, Mofa, Mordisco* · Obj. `SITRUSBERRY` · Hab. `IMPREDECIBLE`).

#### Diálogos en combate
- **Turno 1 (`:battle_start`):**  
  **SORA:** «Nada de simulaciones blandas. Scraggy, córtale el paso. Enséñame cómo lees una pista sin que nadie te sople nada.»
- **Al sacar a `Rotom` Nv. 15 (`:INHIBIDORSENAL`):**  
  **SORA:** «No eres el único que sabe meter estática en el aire. Vamos a ver si sabes pelear cuando tu propio visor pierde el compás.»
- **Al provocar DESFASE (`:desync_start`):**  
  **SORA:** *(sonríe abiertamente por primera vez desde que empezó el juego)* «¡Ahí! Ese cambio de ritmo no estaba en ningún manual de la Academia. Así se rompe un tablero.»
- **Al quedar su último Pokémon — `Absol` Nv. 16 envejecido y con cicatrices (`:last_pokemon`):**  
  *[El Absol viejo pisa el granito mojado con calma felina; tiene una cicatriz pálida cruzándole el lomo y la mirada afilada de mil estadios.]*  
  **SORA:** «Llevamos veinte años juntos, viejo amigo. No le regales ni un milímetro. *Jugada Ciega*, cuando quieras.»
- **Derrota de Sora (`LoseText` PBS):**  
  **SORA:** «Eso es. No dejes que nadie convierta un combate en una hoja de cálculo. Estás listo para el circuito superior.»

#### Post-combate (`SW_SORA_GRADUACION_OK = ON`)

*[ACOTACIÓN: Sora recoge a Absol apoyando un segundo la frente sobre la esfera metálica antes de guardarla. Mira a Ari con un respeto silencioso que pesa más que cualquier aplauso.]*

**SORA:**  
«No tengo nada más que enseñarte sobre lo básico, \PN. Lo que viene ahora ya no es oficio: es criterio. Y eso solo se afila cuando duele.»

**SORA:** *(saca un pequeño estuche de tela del bolsillo interior)*  
«Quédate estas dos Superpociones y cura en condiciones antes de subir la escalinata del Estadio. Ah… y mira al frente. Me parece que tu viejo amigo no ha digerido bien la retransmisión de El Relé.»

*[Sora señala con la barbilla hacia la escalinata principal de Plaza SYNAPSE `(32, 21)`, se da media vuelta y se pierde hacia la galería subterránea.]*

---

### Subescena 1.4B — Segundo Choque con Kael Vance frente a las puertas del Estadio (`RIVAL_ORACULO,Kael,1`)

*[ACOTACIÓN: Justo ante el acceso que divide la escalinata de Torre SYNAPSE y la avenida acristalada del Estadio Oficial `(32, 21)`, **Kael Vance** espera de pie bajo la lluvia más densa de la noche. Ya no lleva dron escolta detrás. Su postura es milimétricamente recta, casi rígida, y el filamento cian de su implante **ORÁCULO v4** brilla con un pulso más intenso que en Cabo Remache.]*

**KAEL (antes de que Ari diga nada):**  
«He visto los vídeos de El Relé. Cuatro veces. Y he leído el acta que ha colgado el Inspector Orduña en el registro de la Comisión.»

**KAEL:**  
«Un truco de subsuelo, un chip mal soldado que revienta solo y una cláusula muerta de hace veinticinco años. ¿De verdad crees que con eso vas a entrar ahí dentro y aguantarle tres turnos a Nadia Voss?»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «Si tan claro tienes que voy a perder, apártate y déjame entrar.»
- **`[B]` (Humano):** «Kael, estás apretando la mandíbula desde que he llegado. ¿Ha pasado algo con Mina?»
- **`[C]` (Ruido):** «¿Cuatro veces el mismo vídeo? Para alguien que presume de predecirlo todo, parece que te costó entenderlo.»

*[RESPUESTAS DIFERENCIADAS DE KAEL:]*

- **Si `[A]`:**  
  **KAEL:** «No puedo apartarme. Si entras ahí dentro y haces el ridículo, la Junta cerrará el Artículo 14 mañana. Y si por algún milagro desfasas a una Líder en directo… entonces los de arriba empezarán a preguntar por qué yo no te frené cuando tuve la ocasión.»
- **Si `[B]`:**  
  **KAEL:** *(parpadea demasiado rápido; durante un segundo entero se queda en blanco mirando el suelo mojado)* «Mina está… bien. Le prometí anoche que le llevaría… *(frunce el ceño, incomodísimo; se lleva dos dedos al implante v4, que emite un leve pitido de corrección)* …que le llevaría su cuaderno de dibujo. Sí. Claro. No cambies de tema, \PN.»  
  *(Primer indicio claro de los huecos de memoria que provoca el nudging de ORÁCULO v4.)*
- **Si `[C]`:**  
  **KAEL:** «Lo vi cuatro veces porque el modelo marcaba tres anomalías en tu secuencia contra Lena que no encajaban con tu perfil de Remache. Para ser exactos, quería saber si era suerte… o si de verdad has aprendido a esconder tus intenciones.»

*[CONTINUACIÓN COMÚN:]*

**KAEL:** *(saca una Ultra Ball blanca con líneas cian; su mirada es fría pero cansada)*  
«No hay cámaras aquí fuera —he pedido cinco minutos de ventana privada en esta plaza—. Si no eres capaz de romper mi v4 ahora que está calibrado al ochenta y cuatro por ciento, ni te molestes en cruzar las puertas de Nadia. Muéstrame qué traes.»

- **Reglas:** `SW_BATALLA_ORACULO = ON` · `VAR_CONFIANZA_BASE = 84`.
- **Llamada PBS:** `TrainerBattle.start(:RIVAL_ORACULO, "Kael", 1)`
- **Equipo canónico:**
  1. **Porygon2** Nv. 18 (*Psicorrayo, Chispazo, Triataque, Recuperación* · Obj. `EVIOLITE` · Hab. Cálculo Final).
  2. **Magneton** Nv. 19 (*Cortacircuito, Onda Voltio, Disparo Espejo, Supersónico* · Obj. `CHIPRUIDO` · Hab. Robustez).
  3. **Riolu** Nv. 20 (*Palmeo, Ataque Rápido, Garra Metal, Contraataque* · Obj. `SITRUSBERRY` · Hab. Foco Interno).
- **Objeto del entrenador:** 1 Superpoción.

#### Diálogos en combate
- **Turno 1 (`:battle_start`):**  
  **KAEL:** «Calibración v4 completa al 84 %. Esta vez no es un callejón oxidado, \PN. Porygon2, fija la secuencia.»
- **Cuando Confianza < 40 % (`:low_confidence`):**  
  **KAEL:** «¿Otra vez…? No. El visor dice que es ruido estadístico, pero tú lo estás provocando a propósito.»
- **Al provocar DESFASE (`:desync_start`):**  
  *[FX: Distorsión magenta; Kael cierra un ojo por la punzada de la desconexión repentina.]*  
  **KAEL:** «¡Maldita sea! El impulso de v4 se ha cortado en seco… ¡Me ha dejado la cabeza completamente vacía!»
- **Al quedar su último Pokémon — `Riolu` Nv. 20 (`:last_pokemon`):**  
  *[Riolu entra en guardia tensa; mira un instante a Kael con preocupación sincera antes de centrarse en el combate.]*  
  **KAEL:** «Riolu, olvida la telemetría un segundo… ¡muévete conmigo!»
- **Derrota de Kael (`LoseText` PBS):**  
  **KAEL:** «¿Cómo has roto la sincronización de ORÁCULO v4? No importa… en el siguiente circuito no habrá margen para el azar.»

#### Post-combate (`SW_KAEL2_SYNAPSE_OK = ON`, `VAR_ESCENA = 100`)

*[ACOTACIÓN: La lluvia cae en silencio entre los dos durante tres segundos largos. Kael guarda a Riolu. No hay arrogancia en sus hombros ahora: solo un cansancio hondo que intenta disimular limpiándose el agua de la frente.]*

**KAEL:**  
«Cuando v4 se desconectó esos dos turnos… tuve que decidir solo si Riolu atacaba o cubría. Y durante medio segundo no sabía cuál era mi voz y cuál era la suya.»

**KAEL:** *(da un paso a un lado, despejando el camino hacia las puertas acristaladas del Estadio Oficial)*  
«Pasa. Te lo has ganado. Nadia está arriba desde que Orduña registró tu licencia. Y \PN… *(duda una fracción de segundo)* …si consigues ganarle ahí dentro, prepara la espalda. En cuanto salgas de ese estadio dejarás de ser una anécdota de subsuelo para Elena Moreau.»

*[Kael se marcha despacio hacia la escalinata de la Torre SYNAPSE sin volver la vista atrás. Ari avanza hacia el este `(48, 30)` y entra en **`Map108` — Estadio Oficial de Neo-Mesagosa**.]*

---

## ESCENA 1.5 — `Map108` ESTADIO OFICIAL DE NEO-MESAGOSA (GIMNASIO 1: NADIA VOSS): «EL SILENCIO DEL 3,1 %»

- **Mapa:** `Map108` — Estadio Oficial de Neo-Mesagosa (`24×24`, `TS 36 PC2089_Interiors`).
- **Bioma / Tono (`011_CyberpunkAtmosphere.rb`):** `:interior_cyber` · Tono eléctrico oscuro `[-10, -4, 16, 2]`.
- **Audio:** `[BGM sala y pasarela: NV_Nodo7_Racks.opus — pulso electrónico 120 bpm, frío y matemático]` · `[BGM combate de Líder: NV_Boss_NadiaVoss.opus — compás 4/4 perfecto que introduce micro-desafinaciones analógicas cada +25 de Entropía]`.
- **Estado:** `SW_NODO7_ACCESO = ON` · `VAR_ESCENA = 105`.

*[ACOTACIÓN: El interior del primer gimnasio de Paldea 2089 es un templo de vidrio conductor y circuitos LED cian incrustados bajo el suelo transparente. A izquierda `(01..03)` y derecha `(21..23)` se elevan gradas cubiertas de espectadores holográficos proyectados: cientos de figuras translúcidas que permanecen en absoluto reposo hasta que reciben orden de aplaudir. Tres barreras láser cian (`L1`, `L2`, `L3`) bloquean el acceso a la plataforma norte `(07..17, 04..09)`, controladas por tres consolas de enrutamiento (`(05, 16)`, `(19, 16)` y `(12, 11)`).]*

### Subescena 1.5A — Recepción y el Comisario de Pista (`(10, 21)`)

**ALTAVOZ ORÁCULO (al escanear `:LICENCIAPROVISIONAL` en la entrada):**  
«\c[1]Licencia Provisional verificada — Exención Analógica, Artículo 14. Reto oficial contra la Líder Nadia Voss registrado. Probabilidad estimada de victoria del aspirante: 3,1 %. Se recuerda que los comportamientos erráticos serán monitorizados.\c[0]»

**COMISARIO DE PISTA `(10, 21)`:**  
«¿Un analógico con sello de la Comisión? Llevo seis años aquí y eres el primero. Toma una botella de Agua Fresca, que aquí el aire seco quema la garganta. Para apagar las barreras hasta la plataforma de la Líder Nadia tienes que puentear las **tres consolas de enrutamiento** (Alfa, Beta y Gamma) y superar a sus tres especialistas. Todos usan telemetría activa: si repites ataques directos, te leerán en dos turnos. Mézclales el ritmo.»

### Subescena 1.5B — Los tres analistas del Estadio (`Iker`, `Clara`, `Marco`)

*(Cada analista custodia el acceso a una de las tres consolas de barrera: `SW_NODO7_NODO_ALFA`, `SW_NODO7_NODO_BETA`, `SW_NODO7_NODO_GAMMA`.)*

#### 1. Corredor de Datos Iker (`CORREDOR_DATOS,Iker` — Consola Alfa `(05, 16)`)
- **Reglas:** `SW_BATALLA_ORACULO = ON` · `VAR_CONFIANZA_BASE = 75` (ORÁCULO Lite).
- **Equipo:** `WATTREL` Nv. 16 (*Chispa, Picoteo, Ataque Rápido, Respiro*) · `VOLTORB` Nv. 17 (*Rayo Carga, Bomba Sónica, Onda Trueno, Rapidez*).
- **Pre-combate:**  
  **IKER:** «¿El tres coma uno por ciento en persona? Mi visor me da un noventa y dos de victoria en menos de cinco turnos. Vamos a confirmar el modelo para poder irme a cenar a mi hora.»
- **Reacción al DESFASE (mid-battle):**  
  **IKER:** «¿Qué demonios…? ¡Me ha saltado el aviso de pérdida de paquete! ¡Esto no entra en mi turno!»
- **Post-combate (`LoseText` PBS):**  
  **IKER:** «Telemetría perdida. Tendré que enviar un informe de anomalía al nodo central.»  
  *(Al derrotarlo, se libera la Consola Alfa → `SW_NODO7_NODO_ALFA = ON`, cae la barrera `L1`.)*

#### 2. Analista SYNAPSE Clara (`ANALISTA_SYNAPSE,Clara` — Consola Beta `(19, 16)`)
*(Canon verificado: Clara, nunca Lia.)*
- **Reglas:** `SW_BATALLA_ORACULO = ON` · `VAR_CONFIANZA_BASE = 78` (ORÁCULO Lite).
- **Equipo:** `BRONZOR` Nv. 17 (*Confusión, Eco Metálico, Hipnosis, Giro Bola*) · `PORYGON` Nv. 18 (*Psicorrayo, Rayo Carga, Triataque, Recuperación* · Obj. `EVIOLITE`).
- **Pre-combate:**  
  **CLARA:** «Analista Clara, división de calibración de Nodo-7. He revisado tu curva de la Copa Cortocircuito: demasiados cambios de tempo sin justificación estadística. Eso funciona en un túnel húmedo, no bajo un campo controlado. Empecemos.»
- **Reacción al DESFASE (mid-battle):**  
  **CLARA:** «Desviación crítica en el modelo… ¡Bronzor, ignora la proyección, defiende a ciegas!»
- **Post-combate (`LoseText` PBS):**  
  **CLARA:** «Margen de error del 14 %. Inaceptable. Reiniciando modelo de combate.»  
  **CLARA (en voz baja, mirando su tablet apagada):** «…Nadia tenía razón. Tus Pokémon no esperan el pitido de confirmación para moverse.»  
  *(Se libera la Consola Beta → `SW_NODO7_NODO_BETA = ON`, cae la barrera `L2`.)*

#### 3. Operador ORÁCULO Marco (`OPERADOR_ORACULO,Marco` — Consola Gamma `(12, 11)`)
- **Reglas:** `SW_BATALLA_ORACULO = ON` · `VAR_CONFIANZA_BASE = 80` (ORÁCULO v3).
- **Equipo:** `HELIOPTILE` Nv. 19 (*Impactrueno, Bofetón Lodo, Ataque Rápido, Carga Parábola*) · `KLINK` Nv. 20 (*Rueda Doble, Rayo Carga, Eco Metálico, Aligerar*).
- **Pre-combate:**  
  **MARCO:** «Has tumbado a Iker y a Clara. Bien. Yo ya no llevo Lite; trabajo con enlace v3 directo al núcleo del Estadio. No tengo nada personal contra los analógicos —me pagan por mantener la red estable—, pero hasta aquí llega tu margen de error.»
- **Reacción al DESFASE (mid-battle):**  
  **MARCO:** «¡Estática en el canal tres! ¡El enlace v3 ha perdido dos fotogramas enteros!»
- **Post-combate (`LoseText` PBS):**  
  **MARCO:** «Acceso al núcleo de Nadia concedido. La simulación recomienda cautela extrema.»  
  *(Se libera la Consola Gamma → `SW_NODO7_NODO_GAMMA = ON`, `SW_NODO7_PUZZLE_OK = ON`; cae la última barrera `L3` hacia la tarima norte.)*

---

### Subescena 1.5C — Conversación filosófica con Nadia Voss (`(12, 05)`)

*[ACOTACIÓN: Al apagarse la tercera barrera, dos drones cámara descienden suavemente a los flancos de la pista `(07, 07)` y `(17, 07)` para iniciar la retransmisión oficial. En el centro de la plataforma elevada espera **Nadia Voss** (32 años, ingeniera de redes y 1ª Líder del Circuito): traje técnico negro con finas costuras luminosas cian, trenzas cortas plateadas y su **implante ORÁCULO v3** visible en la sien, sin taparlo ni esconderlo. No hay desprecio en su mirada; hay lucidez, respeto sobrio y una fatiga casi imperceptible.]*

**NADIA VOSS:**  
«Has llegado en cuarenta y ocho minutos desde la recepción. El modelo estimaba que caerías en la consola de Marco o que tardarías más de una hora. Me alegro de que el cálculo fallara al menos en el reloj.»

**NADIA VOSS:**  
«Soy **Nadia Voss**, Líder de Circuito de Neo-Mesagosa. Antes de que empiece la emisión oficial y los drones abran el audio público… quería hablar un minuto contigo sin cifras por medio.»

**NADIA VOSS:** *(mira hacia las gradas holográficas vacías de cuerpos reales)*  
«He visto tu combate en El Relé. Y sé lo que piensan abajo de la gente que lleva esto en la sien *(se toca brevemente el implante v3)*. Que somos piezas de una corporación fría, o cobardes que no saben decidir solos. Lo entiendo. A veces, cuando veo estos asientos llenos de hologramas, casi les doy la razón.»

**NADIA VOSS:** *(su voz se vuelve serena, profunda, cargada de verdad vivida)*  
«Pero yo tenía once años en **2057**, el día del accidente de **Ciudad Brasa**. Mi hermano mayor estaba en la tercera fila de la grada sur. Sobrevivió —fue uno de los once heridos que sacaron de entre los escombros—, pero perdió la mitad de la audición y pasó tres años despertándose cada noche pensando que un ataque desviado iba a atravesar la pared del dormitorio.»

**NADIA VOSS:**  
«Cuando SYNAPSE implantó ORÁCULO, las lesiones graves en pista cayeron un ochenta y siete por ciento. En los seis años que llevo dirigiendo este estadio, **ni un solo Pokémon** ha salido de aquí hacia cirugía de urgencia. Ni uno. Por eso llevo este visor a la vista, \PN: porque cuanto más precisa soy, menos Pokémon y menos personas sufren.»

*(Silencio breve. Nadia baja la vista una fracción de segundo hacia sus manos.)*

**NADIA VOSS:**  
«Y sin embargo… hace tres años exactos que no siento sorpresa dentro de una pista. Tres años sabiendo el resultado en el turno uno. A veces me pregunto si para salvar el deporte hemos vaciado todo lo que hacía que mereciera la pena salvarlo. Así que dime tú, que has cruzado toda la ciudad sin cables: ¿qué buscas ahí dentro?»

**ARI:** *(ELECCIÓN)*
- **`[A]` (Seco):** «No vengo a discutir si la seguridad es buena o mala. Vengo a comprobar si tu cálculo aguanta a alguien que no firma.»
- **`[B]` (Humano):** «Lo siento por tu hermano, Nadia. Pero proteger a alguien quitándole el derecho a elegir no es cuidar de él… es encerrarlo en vidrio.»
- **`[C]` (Ruido):** «Un ochenta y siete por ciento menos de lesiones… a cambio de tirar a la cuneta a cada Pokémon que baja de eficiencia. Bonita estadística.»

*[RESPUESTAS FILOSÓFICAS DIFERENCIADAS DE NADIA VOSS:]*

- **Si `[A]`:**  
  **NADIA VOSS:** *(asiente con respeto profesional)* «Honesto y sin sermones. Un experimento limpio: tu entropía contra mi modelo. Veamos qué sobrevive al tercer turno.»
- **Si `[B]`:**  
  **NADIA VOSS:** *(se queda inmóvil un instante; algo genuino se quiebra detrás de su compostura)* «…“Encerrarlo en vidrio”. Mi hermano me dijo casi las mismas palabras el año pasado, cuando dejé de ir a verle sin el visor puesto. Quizá tengas razón. O quizá estés a punto de descubrir por qué el vidrio existe. Enséñamelo en pista.»
- **Si `[C]`:**  
  **NADIA VOSS:** *(sus ojos brillan con una tensión contenida —has tocado exactamente su mayor herida ética—)* «…No hables de los Descartes con los micrófonos abiertos si no tienes pruebas delante. Pero escucha bien lo que te digo: si eres capaz de ganarme aquí, dentro de diez minutos tendremos una conversación muy distinta.»

*[SFX: Los dos drones cámara encienden sus anillos cian. El suelo de vidrio del Estadio ilumina sus circuitos internos con un pulso eléctrico.]*

**NADIA VOSS:**  
«Emisión oficial en directo. Reto por la **Insignia Nodo**. Mi trabajo hoy es demostrarte que la eficiencia es compasiva… y tu trabajo es demostrarme que el 3,1 % todavía respira. ¡A pista!»

---

### Subescena 1.5D — Combate de Gimnasio 1: Nadia Voss (`LIDER_ORACULO,Nadia`)

- **Reglas:** `SW_BATALLA_ORACULO = ON` · `VAR_CONFIANZA_BASE = 88` · Doble DESFASE posible · Efecto especial de arena en `008_BossCinematics.rb`: `:nadia_blackout` (si el Campo Eléctrico está activo, al provocar DESFASE los racks se sobrecargan y apagan el terreno eléctrico).
- **Llamada PBS:** `TrainerBattle.start(:LIDER_ORACULO, "Nadia")`
- **Equipo canónico:**
  1. **Voltorb** Nv. 20 (*Pantalla de Luz, Voltiocambio, Interferencia, Bola Voltio* · Obj. `LIGHTCLAY` · Hab. Elec. Estática).
  2. **Ferroseed** Nv. 21 (*Trampa Rocas, Giro Bola, Bomba Germen, Onda Trueno* · Obj. `ROCKYHELMET` · Hab. Punta Acero).
  3. **Magneton** Nv. 22 (*Cortacircuito, Rayo, Foco Resplandor, Voltiocambio* · Obj. `SITRUSBERRY` · Hab. Cálculo Final).
- **Objetos de la Líder:** 1 Hiperpoción, 1 Superpoción.

#### Diálogos en combate (sincronizados con `008_BossCinematics.rb`)

- **Turno 1 (`:battle_start`):**  
  **NADIA VOSS:** «Siguiente turno: usarás un ataque directo. Probabilidad del 71 %. Voltorb, despliega cobertura.»
- **Cuando el jugador fuerza un cambio inesperado o baja la Confianza < 40 % (`:low_confidence`):**  
  **NADIA VOSS:** «El modelo diverge… 38 %… 31 %. ¿Qué clase de datos estás metiendo? No estás siguiendo ninguna rama óptima.»
- **Primer DESFASE (`:desync_start` + Apagón de Nodo `:nadia_blackout`):**  
  *[FX: Barrido magenta brutal; los circuitos LED del suelo parpadean y las gradas holográficas se rompen en estática blanca durante un instante. El visor v3 de Nadia chisporrotea y se apaga dos turnos.]*  
  **\c[2][NODO-7]:\c[0]** *«Sobrecarga en los racks: el Campo Eléctrico se ha apagado.»*  
  **NADIA VOSS:** «…Silencio. Dos turnos de silencio. No recordaba cuánto asusta no saber el siguiente paso.»  
  **NADIA VOSS (en voz más baja, casi para sí):** «No es dolor. Es… ¿libertad? No. Es miedo. Y me hace sentir viva por primera vez en tres años.»
- **Último Pokémon — `Magneton` Nv. 22 (`:last_pokemon`):**  
  *[Magneton desciende zumbando con fuerza magnética; Nadia se aparta un mechón plateado de la frente, sonriendo por primera vez sin cálculo.]*  
  **NADIA VOSS:** «Bien. Si los números no bastan, te enseñaré por qué llegué a Líder antes de que existiera v3. ¡Magneton, a toda potencia!»
- **Derrota de Nadia (`LoseText` PBS):**  
  **NADIA VOSS:** «Impresionante… Has provocado un desfase real en un modelo calibrado al 99,4 %. Aquí tienes tu credencial del Primer Circuito.»
- *(Si el jugador pierde: **NADIA VOSS:** «Probabilidad cumplida… aunque has estado mucho más cerca de lo que marcaba la pantalla. Cura a tu equipo y vuelve cuando quieras; la próxima vez ese tres por ciento podría ser cinco.»)*

#### Entrega de la Insignia Nodo (`SW_NADIA_DERROTADA = ON`, `SW_INSIGNIA_NODO = ON`)

*[ACOTACIÓN: Las luces del Estadio vuelven despacio a un blanco tibio. Los drones cámara flotan inmóviles esperando la declaración protocolaria. Nadia camina hasta el centro de la pista de vidrio, se quita el visor v3 un segundo —solo un segundo— y respira hondo como quien sale del agua.]*

**NADIA VOSS:**  
«Esto no ha sido un error del sistema, \PN. Ha sido una decisión humana mejor que mi cálculo. Y confieso que no tengo ni idea de en qué carpeta archivar esa sensación.»

**NADIA VOSS:** *(se endereza y entrega el estuche metálico oficial y un disco táctico)*  
«Por el reglamento del Circuito Oficial, te corresponden la **Insignia Nodo** —tu primera credencial de Paldea— y la MT **Cortacircuito**, diseñada precisamente para desestabilizar entornos sobrecargados. Guárdala bien.»

- *Sistema:* `$player.badges[0] = true` · Entrega MT `:CORTACIRCUITO` · +2.500 Cr. · Actualiza `VAR_NADIA_RESULTADO` (1 sin DESFASE / 2 con DESFASE / 3 tras derrota previa) y `VAR_DESFASES_TOTAL += VAR_DESFASES_COMBATE` · `VAR_ESCENA = 110`.

---

## ESCENA 1.6 — CLÍMAX DEL ACTO I: «EL REGISTRO Y LA ARQUITECTA» (`Map108` → `Map105` → `Map107`)

### Subescena 1.6A — `Map108` Estadio Oficial: DECISIÓN `D3` (El Registro Descarte)

*[ACOTACIÓN: Nadia hace un gesto seco hacia los dos drones cámara: «Emisión finalizada. Modo mantenimiento de pista durante noventa segundos.» Las luces de grabación de los drones se apagan y ambos regresan a sus nichos del techo. El estadio queda en un silencio casi absoluto. Nadia se acerca a Ari un paso más y habla en voz tan baja que apenas resuena sobre el vidrio.]*

**NADIA VOSS:**  
«Tenemos poco más de un minuto antes de que el audio ambiental vuelva a sincronizarse con la Torre. Escúchame sin interrumpir.»

**NADIA VOSS:** *(saca del bolsillo interior de su traje un micro-chip de almacenamiento cifrado sin logotipo)*  
«Como ingeniera jefe de Nodo-7, tengo acceso a directorios de respaldo que no figuran en los informes públicos. Hace cuatro años tropecé por accidente con una tabla llamada **Registro Descarte**. Nombres de entrenadores, fechas de retirada, códigos de Índice de Eficiencia por debajo de treinta… y el destino real de esos Pokémon.»

**NADIA VOSS:** *(su voz se quiebra apenas un milímetro, sostenida por una culpa antigua)*  
«No los llevan a santuarios de reubicación, \PN. Los que tienen baja varianza acaban vendidos a laboratorios de pruebas o centros de aprovechamiento; los que tienen Antitelemetría simplemente los sueltan heridos fuera del perímetro para que no ensucien las métricas. Hace cuatro años que lo sé… y durante cuatro años miré hacia otro lado porque me repetía que el ochenta y siete por ciento de seguridad justificaba el precio.»

**NADIA VOSS:** *(tiende el micro-chip hacia la mano de Ari)*  
«Aquí dentro hay una **copia parcial del Registro Descarte** —los últimos dieciocho meses del sector sur y Neo-Mesagosa—. Si te la doy ahora, el registro de auditoría de Nodo-7 detectará la extracción en menos de una hora. Me despedirán hoy mismo. Quizá me abran expediente penal por robo de datos corporativos.»

**NADIA VOSS:**  
«Si no la coges, borro el volcado ahora mismo antes de que cierre la ventana de mantenimiento y sigo dentro. Sin pruebas inmediatas en tu bolsillo… pero con ojos y oídos dentro de SYNAPSE cuando subas al siguiente tramo del Circuito. Tú acabas de romperme la certeza, \PN. Así que dime tú qué hago con esto.»

**ELECCIÓN — DECISIÓN `D3`:**
- **`[A]` Aceptar la copia parcial del Registro Descarte.** *(Expone a Nadia al despido inmediato; entrega evidencia real para Acto II.)*  
  *«Dámelo. Si seguimos esperando el momento seguro, nadie va a ver nunca esa lista.»*
- **`[B]` Rechazarla y pedirle que se quede dentro como topo.** *(Nadia conserva su puesto e informa en secreto durante Acto II.)*  
  *«Bórralo ahora, Nadia. No te sacrifiques en el primer asalto. Necesitamos a alguien despierto dentro de la Torre.»*
- **`[C]` Rechazarla con frialdad («No es mi guerra»).** *(Cierra alianza; neutral-seco.)*  
  *«Guárdate tu conciencia y tu chip. Yo he venido a ganar combates, no a cargar con tus expedientes.»*

*[DESARROLLO DE RAMAS `D3`:]*

- **Si elige `[A]` (Aceptar el Registro Descarte):**  
  - *Sistema:* `SW_NADIA_DATOS = ON` · `SW_NADIA_TOPO = OFF` · `REP_COMISION += 10` · `REP_SYNAPSE -= 10` · Entrega objeto clave/registro en Diario (`Registro Descarte — Copia Parcial`).  
  *[Ari cierra la mano sobre el micro-chip todavía tibio. Nadia exhala despacio; en su rostro no hay pánico, sino un extraño alivio que llevaba cuatro años esperando.]*  
  **NADIA VOSS:** «Entonces esto empieza de verdad. Hazme caso: sal de Neo-Mesagosa en cuanto valides la insignia. Tengo menos de una hora antes de que salte la alerta de auditoría… y si intentan retenerte, llévale esa copia al Inspector Orduña o a alguien de confianza en **Fundición Cinder**. Gracias, \PN. Por dejarme de mentir.»

- **Si elige `[B]` (Dejarla dentro como topo silencioso):**  
  - *Sistema:* `SW_NADIA_DATOS = OFF` · `SW_NADIA_TOPO = ON` · `REP_SUBSUELO += 5`.  
  *[Nadia introduce el micro-chip en su consola de muñeca y ejecuta el borrado en tres segundos. Mira a Ari con una mezcla de gratitud y duda.]*  
  **NADIA VOSS:** «…Borrado. No sé si lo que acabo de hacer es estrategia o cobardía, pero te prometo algo: ya no voy a mirar hacia otro lado. Sigue hacia el oeste, hacia **Fundición Cinder**. Cuando encuentre el registro completo —y quién firma las órdenes desde arriba—, sabrás cómo localizarme.»

- **Si elige `[C]` (Desentenderse):**  
  - *Sistema:* `SW_NADIA_DATOS = OFF` · `SW_NADIA_TOPO = OFF` · `REP_SUBSUELO -= 5`.  
  *[Nadia cierra la mano alrededor del chip. Su postura profesional vuelve a levantarse como un muro de vidrio.]*  
  **NADIA VOSS:** «Lo entiendo. Nadie te pidió que arreglaras lo que nosotros rompimos. Buena suerte en la Fundición, aspirante. La puerta está al sur.»

*[Las luces de los drones vuelven a encenderse. Ari sale de `Map108` a la lluvia nocturna de `Map105` — Neo-Mesagosa.]*

---

### Subescena 1.6B — Ecos en Plaza SYNAPSE (`Map105`)

*[ACOTACIÓN: Al pisar la plaza mojada, el gran obelisco holográfico central `(31, 29)` interrumpe la repetición del Estadio Cero por primera vez en años. Las letras cian corren sobre la lluvia con sobriedad institucional:]*

**\c[1]BOLETÍN DEL CIRCUITO OFICIAL:\c[0]**  
*«Incidencia estadística en Neo-Mesagosa: un aspirante con Licencia Provisional sin implante ha derrotado a la Líder Nadia Voss. Probabilidad previa del suceso: 3,1 %. El Comité Técnico recuerda a los ciudadanos que no debe extrapolarse una anomalía aislada.»*

*[SFX: Tres avisos seguidos vibran en el comunicador viejo de Ari.]*
- **Mensaje de Zeta (Frecuencia 7.3):** *«¡CINCUENTA MIL CONEXIONES! ¡Cincuenta mil, \PN! Se han caído dos repetidores del centro solo por la gente reenviando el clip del apagón de Nadia. Eres oficialmente el peor dolor de cabeza de SYNAPSE esta semana.»*
- **Llamada breve de Sora Kuroda:** *«Al principio no estaba segura de si aguantarías la presión de esa pista. Ahora sí. Descansa esta noche si puedes. A partir de mañana dejarán de ignorarte… y empezarán a estudiarte.»*
- **Mensaje de texto de Kael Vance:** *«He visto el combate entero. Mina te dice que no te mueras. Yo te digo que no subas solo a la Torre si te llaman.»*
- **Mensaje de Tía Rosario (condicionado a `D1b`):**
  - *Si `SW_ROSARIO_PROTEGIDA = ON`:* *«¡Te hemos visto en la pantalla de la terminal, hijo mío! Todo el muelle ha aplaudido hasta que los drones han mandado callar. Cuando vuelvas por Remache tienes el caldo pagado de por vida.»*
  - *Si `SW_ROSARIO_DELATADA = ON`:* *«He visto que has ganado en la capital. Me alegro de que hayas encontrado lo que buscabas arriba, \PN. Cuídate.»*

*[ACOTACIÓN: Un dron de protocolo plateado —distinto a los drones censales comunes— desciende suavemente ante Ari en Plaza SYNAPSE.]*

**DRON DE PROTOCOLO:**  
«\c[1]Aspirante \PN. Su credencial de Primer Circuito requiere validación presencial en el vestíbulo de la **Torre SYNAPSE**. Dirección de Operaciones solicita dos minutos de su tiempo. No existe carácter obligatorio, pero las puertas permanecerán abiertas.\c[0]»

*[Ari sube la escalinata imperial y cruza de nuevo las puertas de vidrio de **`Map107` — Torre SYNAPSE — Vestíbulo**.]*

---

### Subescena 1.6C — `Map107` Torre SYNAPSE: Primera Intervención Holográfica de Elena Moreau

- **Mapa:** `Map107` — Torre SYNAPSE — Vestíbulo (`26×20`, `TS 36 PC2089_Interiors`).
- **Bioma / Tono:** `:interior_cyber` · Tono corporativo frío `[-12, -6, 12, 4]`, atenuado un grado al entrar.
- **Audio:** `[BGM: NV_Elena_Silencio.opus — nota grave sostenida de violonchelo sintético + silencio casi clínico; sin percusión]`.

*[ACOTACIÓN: El vestíbulo monumental está completamente vacío. Ni recepcionista, ni visitantes, ni guardias a la vista. Solo el inmenso globo holográfico de Paldea 2089 girando en silencio en el centro `(11..15, 08..10)`. Cuando Ari da tres pasos hacia el centro de la sala, el mapa de la península se pliega suavemente y desaparece. En su lugar, sin estridencias ni destellos teatrales, se proyecta a tamaño real la figura impecable de una mujer de cincuenta y ocho años: traje sastre gris perla de corte perfecto, cabello recogido con sobriedad, unas gafas finas **sin cristal** —mero hábito antiguo—, una cicatriz delgada cruzándole el dorso de la mano izquierda y, colgando de una cadena discreta sobre el pecho, una **pequeña pieza metálica de un visor antiguo**. Es **Elena Moreau**, Directora de Operaciones de SYNAPSE y arquitecta del Proyecto ORÁCULO.]*

**ELENA MOREAU (voz serena, educada, sin el menor rastro de enfado ni teatralidad — una calma quirúrgica que hiela la sangre):**  
«Buenas noches, \PN. Disculpe la hora y la ausencia de escolta; prefiero hablar sin testigos cuando alguien hace algo genuinamente interesante. Soy **Elena Moreau**.»

**ELENA MOREAU:**  
«Acabo de revisar las trazas completas de su combate contra la Líder Voss. Dos desfases completos frente a un enlace v3 estabilizado y un resultado contra una previsión del noventa y seis coma nueve por ciento. Le confesaré algo que no consta en los boletines públicos: llevo treinta años intentando eliminar lo impredecible de este mundo… y usted acaba de entrar por la única puerta que creía haber cerrado.»

*[Elena da un paso lento dentro del halo de proyección, observando a Ari no como un enemigo, sino con la fascinación seria y helada de una cirujana ante una variable imposible.]*

**ELENA MOREAU:**  
«Entendamos nuestra posición con claridad. No le he pedido que suba para amenazarle. SYNAPSE no necesita amenazar a un joven de diecisiete años; necesita comprenderle. Sé que arrastra usted una deuda familiar en Cabo Remache. Sé que su padre trabajaba en el Estadio Municipal antes de marcharse. Y sé que Sora Kuroda le ha entregado una lente invertida que diseñó usando ecuaciones que, hace mucho tiempo, escribimos juntas.»

**ELENA MOREAU:**  
«Le hago una oferta formal, sin letra pequeña y ante registro notarial: un contrato de tres años con Oráculo Labs. Cancelación íntegra de su deuda de astillero, financiación completa de su equipo y cobertura sanitaria de primer nivel para cualquier persona de su entorno que usted designe. No le pido que deje de combatir ni que se ponga un implante si no lo desea. Solo le pido que nos permita **observar** cómo decide. Si entendemos su entropía, nadie volverá a morir por un error humano en una pista.»

**ARI:** *(ELECCIÓN — define el tono del cierre del Acto I)*
- **`[A]` (Seco):** «No.»
- **`[B]` (Humano):** «¿Qué es esa pieza de metal que lleva en el colgante, señora Moreau?»
- **`[C]` (Ruido):** «Antes de hablar de contratos, dígame qué hace su empresa con los Pokémon del Registro Descarte.»

*[RESPUESTAS QUIRÚRGICAS DE ELENA MOREAU:]*

- **Si `[A]` («No.»):**  
  **ELENA MOREAU:** *(inclina ligeramente la cabeza, casi con respeto)* «Qué economía de palabras. Tan distinto al ruido de esta época. La oferta no caduca hoy, \PN; permanecerá abierta hasta el día en que pise el Estadio Cero. Piénselo cuando vea el precio real de caminar sin red.»

- **Si `[B]` («¿Qué es esa pieza de metal…?»):**  
  *[ACOTACIÓN: Por primera y única vez en toda la escena, hay un silencio exacto de dos segundos. Los dedos con la cicatriz fina de Elena suben sin querer hasta rozar la pieza metálica del colgante. Su voz no tiembla, pero suena de pronto infinitamente vieja.]*  
  **ELENA MOREAU:** «…Es el fragmento del marco de un visor de 2057. El único recuerdo de por qué lo impredecible tiene un nombre distinto cuando ocurre fuera de un juego: **tragedia**. Yo le puse un número para poder impedirla. Y es muy tarde para explicárselo a alguien que aún no ha perdido a nadie por culpa del azar.»

- **Si `[C]` («…el Registro Descarte.»):**  
  *[ACOTACIÓN: Elena no se altera. Ni un músculo de su cara se contrae. Solo sus ojos se vuelven medio grado más fríos.]*  
  **ELENA MOREAU:** «Ah. Veo que ya ha mirado debajo del escaparate. Entendamos una cosa, \PN: toda infraestructura que salva cientos de miles de vidas genera residuos administrativos que nadie quiere firmar. No me enorgullece, pero tampoco fingiré que el mundo era más piadoso antes de nosotros. Cuando nos veamos en persona —sin hologramas por medio— le mostraré el archivo entero y dejaré que juzgue usted mismo.»

*[CIERRE COMÚN DE ELENA MOREAU:]*

**ELENA MOREAU:**  
«Continúe hacia el oeste si decide seguir con el Circuito. **Mateo Cinder** le espera en la Fundición; es un hombre práctico, le costará más convencerle que a Nadia. Mientras tanto, la puerta oeste de Neo-Mesagosa quedará despejada para su Licencia Provisional.»

**ELENA MOREAU:** *(una mirada fija, tan serena y honesta que resulta escalofriante)*  
«Buena suerte, \PN. Y créame cuando le digo que esto es completamente sincero: espero que sea usted capaz de demostrarme que me equivoco.»

*[SFX: Corte limpio de estática cian. El holograma de Elena Moreau se disuelve en el aire sin ruido. El vestíbulo entero de Torre SYNAPSE queda sumido en un silencio helado, teñido únicamente por el reflejo lejano de la lluvia en los cristales.]*

---

### Subescena 1.6D — Epílogo Condicional (`solo si SW_NADIA_DATOS = ON`)

*[SFX: A los dos segundos de apagarse el holograma, el comunicador viejo de Ari vibra con urgencia en una línea cifrada con interferencias de voz.]*

**NADIA VOSS (por línea entrecortada, sonido de pasos rápidos sobre metal de fondo):**  
«¿\PN? No contestes, esta línea aguanta veinte segundos. Acaban de bloquear mi tarjeta de acceso en Nodo-7 y dos auditores vienen en el ascensor. Me han dado diez minutos para entregar las llaves. Sal de Neo-Mesagosa esta noche. Toma la **Ruta 2 hacia el oeste**, hacia **Fundición Cinder**. Mateo Cinder sabe mucho más sobre los traslados de Descartes de lo que él mismo quiere admitir. Nos veremos cuando… *(estática seca; llamada cortada)*»

---

### TARJETA DE CIERRE DEL ACTO I

*[FX: Fundido lento a negro con doble trazo cian y ámbar.]*

> **ACTO I COMPLETO — «ANALÓGICO»**  
> **Insignias del Circuito:** `1 / 8` (*Insignia Nodo — Nadia Voss*)  
> **Siguiente objetivo:** *Ruta 2: Cañón de Cobre (`Map110`) → Fundición Cinder (`Map111`) — Mateo Cinder*

- **Estado final de campaña del Acto I:** `SW_ACTO1_COMPLETO = ON` · `SW_ELENA_CONTACTO = ON` · `VAR_ACTO = 2` · `VAR_ESCENA = 120` · Se desbloquea el paso oeste de `Map105` `(00, 24..27)` hacia `Map110` Ruta 2 — Cañón de Cobre. Guardado automático.

---

## APÉNDICE DE VERIFICACIÓN DE CONTINUIDAD Y CANON (PRÓLOGO + ACTO I)

| Verificación | Estado en este Guion | Referencia exacta |
| :--- | :---: | :--- |
| **Mapas `Map100`–`Map109` (Paldea 2089)** | Integrados 10/10 | `Map100` Cabo Remache · `Map101` Casa de Ari · `Map102` Taller Sora · `Map103` Terminal Portuaria · `Map104` Ruta 1 · `Map105` Neo-Mesagosa · `Map106` Clínica SYNAPSE · `Map107` Torre SYNAPSE · `Map108` Estadio Oficial · `Map109` Mercado Negro («El Relé») |
| **Sin colisiones de canon** | Verificado | `Brais` (Corredor), `Clara` (Analista Estadio), `Inspector Ismael Orduña` (masculino, Art. 14) |
| **Equipos y niveles PBS** | Verificado | Sora v0 (`Sentret` «Chispa» Nv. 6) · Kael v0 (`Porygon` 8, `Riolu` 9) · Tuerca (`Rattata` 10, `Zubat` 11) · Lena (`Voltorb` 11, `Grimer` 12) · Bruno (`Poochyena` 12, `Koffing` 13, `Mightyena` 14 + `SW 232`) · Sora v1 (`Scraggy` 15, `Rotom` 15, `Absol` 16) · Kael v1 (`Porygon2` 18, `Magneton` 19, `Riolu` 20) · Iker (`Wattrel` 16, `Voltorb` 17) · Clara (`Bronzor` 17, `Porygon` 18) · Marco (`Helioptile` 19, `Klink` 20) · Nadia (`Voltorb` 20, `Ferroseed` 21, `Magneton` 22) |
| **Decisiones mayores** | 4/4 con ramas completas | `D1a` (ORÁCULO Lite / ruta *Cicatriz*) · `D1b` (Proteger o delatar a Tía Rosario) · `D2` (Perdonar o delatar a Bruno) · `D3` (Aceptar Registro Descarte vs dejar a Nadia de topo) |
| **Formas Neo-Vértex y Objetos Clave** | Integrados | `Murkrow NV` (`MURKROW_1`), `Trubbish NV` (`TRUBBISH_2`), `:VISORANALOGICO`, Pokévial, Módulo Vuelo, `:PASEANALOGICO`, `:LICENCIAPROVISIONAL`, `:CHIPRUIDO`, `:INHIBIDORSENAL`, `:BATERIAESTATICA`, MT `:CORTACIRCUITO` |
| **Ganchos mid-battle `008_BossCinematics.rb`** | Sincronizados | `:battle_start`, `:low_confidence`, `:desync_start` (`:nadia_blackout` y sobrecarga chip pirata `SW 232`), `:last_pokemon` |

*Fin del Guion Jugable Integral — Prólogo y Acto I (`01_PROLOGO_Y_ACTO1.md`).*
