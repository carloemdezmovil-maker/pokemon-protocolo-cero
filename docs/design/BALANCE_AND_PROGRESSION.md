# POKÉMON: PROTOCOLO CERO — Balanceo Competitivo y Progresión

> Documento de diseño numérico y datos PBS · Base técnica: **La Base de Sky (Pokémon Essentials v21.1)**
> Archivos PBS propietarios:
> - `LA BASE DE SKY/PBS/trainer_types_protocolo_cero.txt`
> - `LA BASE DE SKY/PBS/trainers_protocolo_cero.txt`
> - `LA BASE DE SKY/PBS/items_protocolo_cero.txt`
> - `LA BASE DE SKY/PBS/abilities_protocolo_cero.txt`
> - `LA BASE DE SKY/PBS/moves_protocolo_cero.txt`

---

## 1. Curva de Niveles (Acto I – Acto III y Endgame)

El ritmo de **Protocolo Cero** evita el *grindeo* innecesario: los saltos de nivel entre combates de historia se cubren de forma orgánica enfrentando a los entrenadores de ruta/subsuelo y explorando los distritos. Todos los entrenadores definidos en `trainers_protocolo_cero.txt` siguen una progresión controlada de IVs, EVs, naturalezas y objetos equipados.

| Tramo / Acto | Escenario | Entrenadores clave (PBS ID) | Rango de Nivel | Level Cap sugerido | Rol en la curva |
|---|---|---|---:|---:|---|
| **Acto I — Inicio** | Barrio Remache / Afueras del Taller | `[RIVAL_ORACULO,Kael]` (v0) | 8–9 | 12 | Tutorial en vivo de Confianza ORÁCULO vs. Entropía |
| **Acto I — Subsuelo** | Arena Clandestina «El Relé» / Red de Cables | `[CORREDOR_ANALOGICO,Dante]`, `[HACKER_SUBSUELO,Vera]`, `[CORREDOR_ANALOGICO,Kira]` | 10–13 | 15 | Copa Cortocircuito: enseña disrupción, estados e `IMPREDECIBLE` |
| **Acto I — Mentoría** | Taller de Sora Kuroda | `[VETERANO_LIGA,Sora]` | 15–16 | 18 | Prueba de graduación analógica antes de subir a Nodo-7 |
| **Acto I — Ascenso** | Monorraíl / Distrito Financiero / Nodo-7 | `[CORREDOR_DATOS,Iker]`, `[ANALISTA_SYNAPSE,Lia]`, `[RIVAL_ORACULO,Kael,1]`, `[OPERADOR_ORACULO,Marco]` | 16–20 | 22 | Primer contacto serio con equipos de control SYNAPSE y `CHIPRUIDO` |
| **Acto I — Clímax (Insignia 1)** | Estadio Nodo-7 | `[LIDER_ORACULO,Nadia]` (**Nadia Voss**) | **20–22** | **22** | 1ª Líder de Circuito (Eléctrico/Acero): control de velocidad, pantallas y *hazards* |
| **Acto II — Subsuelo Profundo** | Subsuelo Profundo / Controles SYNAPSE | `[HACKER_SUBSUELO,Nox]`, `[AUDITOR_CIRCUITO,Soren]`, `[ANALISTA_SYNAPSE,Vega]` | 25–30 | 32 | Introducción de `ANTITELEMETRIA` y evolución de amenazas ORÁCULO |
| **Acto II — Fundición Cinder** | Estadio 2º Circuito / Pre-clímax | `[OPERADOR_ORACULO,Tessa]`, `[RIVAL_ORACULO,Kael,2]` | 31–33 | 35 | Combates con EVs reales (252/252/4) y cobertura completa |
| **Acto II — Clímax (Insignia 2)** | Fundición Cinder | `[LIDER_ORACULO,Mateo]` (**Mateo Cinder**) | **33–35** | **35** | 2º Líder de Circuito (Fuego/Tierra): hiper-ofensiva solar optimizada |
| **Acto II — Medio/Final** *(proyección)* | Distritos 3–5 (Glaciar, Tribunal, Teatro) | Ilse Havel (I3), Dante Okoro (I4), Yui Amano (I5) | 36–47 | 48 | Transición hacia equipos de 5 Pokémon y estrategias climáticas/Trick Room |
| **Acto III — Ascenso Torre** *(proyección)* | Mercado Gris, Invernadero, Torre Cénit | Viktor Strand (I6), Camila Reyes-Ortega (I7), Idris Kane (I8) | 48–56 | 58 | Preparación endgame con 5–6 Pokémon competitivos |
| **Acto III — Seguridad SYNAPSE** | Torre SYNAPSE — Piso de Seguridad | `[AUDITOR_CIRCUITO,Valen]` | 56–58 | 62 | Filtro previo de alto nivel (Porygon-Z, Magnezone, Kingambit) |
| **Acto III / Endgame — Jefa SYNAPSE** | Sala de Servidores de SYNAPSE Corp. | `[DIRECTOR_SYNAPSE,Elena]` (**Elena Moreau**) | **60–64** | **65** | Equipo completo de 6 Pokémon competitivos (31 IVs, 510 EVs, objetos tier S) |
| **Clímax Final** *(proyección)* | Estadio Cero | **Julian Aster** (Campeón Algorítmico) | 64–68 | 68 | Jefatura final multi-fase (3 DESFASES necesarios para romper *Fase Axioma*) |

> **Nota sobre calibración respecto al GDD:** En `GDD.md` §8 se planteaba una guía tentativa temprana (I1: 11–15, I2: 16–21). Para respetar la curva especificada para los PBS jugables (Acto 1: 8–22, Acto 2: 25–35, Elena: 55–65), se ha consolidado el Acto I hasta Nv. 22 en Nadia y el Acto II hasta Nv. 35 en Mateo, lo que además permite que los iniciales y capturas del Subsuelo alcancen su primera/segunda etapa evolutiva de forma natural antes de los jefes de circuito.

---

## 2. Filosofía de Diseño: Equipos ORÁCULO vs. Counterplay del Jugador

### 2.1 El "Meta Rígido" de ORÁCULO
Los entrenadores corporativos (`:ANALISTA_SYNAPSE`, `:OPERADOR_ORACULO`, `:AUDITOR_CIRCUITO`, `:CORREDOR_DATOS`, `:LIDER_ORACULO`, `:DIRECTOR_SYNAPSE`, `:RIVAL_ORACULO`) tienen todos `SkillLevel` entre **80 y 100** (máxima lectura táctica de IA en La Base de Sky: evalúa fallo de movimiento, tablas de tipos, cambios favorables, daño esperado y reserva al último Pokémon con `SkillLevel >= 100`).

Sus equipos encarnan la filosofía de optimización fría de SYNAPSE Corp.:
1. **Aperturas de guion (*Leads* deterministas):**
   - **Nadia Voss** abre con `VOLTORB` (`LIGHTCLAY` + `LIGHTSCREEN` + `VOLTSWITCH` + `INTERFERENCIA`) para fijar pantallas y ceder turno a `FERROSEED` (`STEALTHROCK` + `IRONBARBS` + `ROCKYHELMET`) o a su as `MAGNETON` (`ANALYTIC` + `CORTACIRCUITO`).
   - **Mateo Cinder** abre con `TORKOAL` (`DROUGHT` + `HEATROCK` + `STEALTHROCK` + `YAWN`) para maximizar la presión ofensiva inmediata de `ARCANINE` (`LIFEORB` + `FLAREBLITZ` + `EXTREMESPEED`) y sus atacantes de Tierra (`KROOKODILE`, `EXCADRILL` con `FOCUSSASH`).
   - **Elena Moreau** combina pantallas con prioridad (`GRIMMSNARL` `PRANKSTER` + `LIGHTCLAY`), pivotes (`MAGNEZONE` con `CHIPRUIDO`), *wallbreaking* especial (`PORYGONZ` `ADAPTABILITY` + `LIFEORB`), control de *hazards* (`EXCADRILL` con `AIRBALLOON`), resistencia física (`METAGROSS` `ASSAULTVEST`) y un as sintético mixto (`IRONVALIANT` con `FOCUSSASH`).
2. **Previsibilidad como debilidad:**
   - Precisamente porque la IA de ORÁCULO optimiza la jugada esperada (contramedidas si el jugador repite categoría, prioridad de *sweepers* bajo sol o pantallas), **su dependencia del modelo matemático es su talón de Aquiles**.

### 2.2 Counterplay del Jugador: Entropía, Disrupción y Herramientas PBS
El jugador (equipado con `:VISORANALOGICO` en el bolsillo de Objetos Clave) derrota a ORÁCULO rompiendo su guion óptimo:

| Elemento PBS | Tipo | Rol de balanceo y counterplay |
|---|---|---|
| `:VISORANALOGICO` | Objeto Clave (Pocket 8) | Activa el HUD de Confianza/Entropía y revela la telegrafía de ORÁCULO. |
| `:BATERIAESTATICA` | Objeto de Batalla (Pocket 7, `Direct`) | Inyección directa de Entropía en combate para forzar el **DESFASE** en el turno crítico antes de que un *sweeper* rival (como `ARCANINE` o `IRONVALIANT`) cierre la partida. |
| `:INHIBIDORSENAL` | Objeto Equipado (Pocket 1) | Reduce la ganancia/estabilidad de Confianza de ORÁCULO mientras el portador está activo; ideal en *pivots* defensivos que absorben golpes. |
| `:CHIPRUIDO` | Objeto Equipado (Pocket 1) | Potencia los ataques disruptivos y acelera la acumulación de Entropía; también lo equipan Kael y Elena para forzar duelos de desgaste tecnológico. |
| `:INTERFERENCIA` | Mov. Eléctrico (Estado, PP 15) | `OracleInterference`: baja Precisión y At. Esp. del objetivo y genera alta disrupción contra usuarios de ORÁCULO. |
| `:JUGADACIEGA` | Mov. Siniestro (Físico, 70 Pot., PP 15) | `BlindPlayPowerUp`: castiga a los rivales con implante ORÁCULO aumentando su potencia y disparando la Entropía; clave en Pokémon del Subsuelo (`ZORUA`, `ABSOL`, `MORPEKO`). |
| `:CORTACIRCUITO` | Mov. Acero (Especial, 75 Pot., PP 10) | `ShortCircuitOracle`: pulso EM que sobrecarga el visor rival y acelera el DESFASE, siendo la firma tecnológica de Magneton/Magnezone. |
| `:IMPREDECIBLE` | Habilidad | Multiplica la Entropía generada por el portador y dificulta la lectura de efectos/orden. |
| `:ANTITELEMETRIA` | Habilidad | Bloquea el rastreo de Perfil de Riesgo, rebaja la Confianza inicial de ORÁCULO y protege frente a reducciones de estadísticas inducidas por análisis. |

---

## 3. Análisis de Iniciales Recomendados

Los tres iniciales sugeridos en `GDD.md` §6 (`HOUNDOUR`, `TIMBURR` y `ZORUA`) están calibrados para el tono cyberpunk del Subsuelo y ofrecen rutas tácticas distintas frente a los dos primeros Líderes de Circuito y Kael Vance:

| Inicial | Tipos | Evolución y hitos | Matchup Acto I (Kael / Nadia Voss) | Matchup Acto II (Mateo Cinder) | Sinergia con Entropía / ORÁCULO |
|---|---|---|---|---|---|
| **Houndour** | Siniestro / Fuego | **Houndoom** al Nv. 24 (justo al entrar al Acto II) | Excelente contra el núcleo Acero de Nadia (`FERROSEED`, `MAGNETON`) y frente al `BRONZOR` de Lia. Débil ante `VOLTSWITCH`/Eléctrico rápido si no limpia pantallas. | Neutro/ofensivo bajo el sol de `TORKOAL` (puede absorber `LAVAPLUME` si tiene `FLASHFIRE`), pero vulnerable a `EARTHQUAKE` / `ROCKSLIDE` de Krookodile y Excadrill. | Acceso natural a movimientos Siniestro (`BITE`, `FOULPLAY`, `JUGADACIEGA` por tutor/evento) y estados (`WILLOWISP`, `TAUNT`), ideal para quemar atacantes físicos y romper pantallas. |
| **Timburr** | Lucha | **Gurdurr** al Nv. 25 (intercambio/objeto enlace en Taller de Sora → **Conkeldurr** en Acto II–III) | Neutro frente a `PORYGON`/`PORYGON2` y letal contra `MAGNEMITE`, `FERROSEED` y `MAGNETON` de Kael y Nadia, aunque debe vigilar `THUNDERWAVE` y `IRONBARBS`. | Gran *check* contra `KROOKODILE` y `EXCADRILL` por STAB Lucha y alto PS/Defensa; soporta un golpe y responde con fuerza bruta. | Fomenta el juego de cambio táctico (*bulky pivot*) y movimientos disruptivos (`KNOCKOFF`, `BULKUP`, `TAUNT`), acumulando Entropía por aguante y *counter-switches*. |
| **Zorua** | Siniestro | **Zoroark** al Nv. 30 (antes de Mateo) | Ilusión engaña a la lectura inicial y castiga el tipo Psíquico/Fantasma del Subsuelo (`ROTOM`, `BRONZOR`). Menos directo contra Acero de Nadia, por lo que exige apoyo de equipo y disrupción. | Con `FOULPLAY`, `KNOCKOFF` o `UTURN` al Nv. 30 como Zoroark, explota la hiper-ofensiva de Mateo castigando el Ataque alto de `EXCADRILL`/`ARCANINE`. | **El mejor generador puro de Entropía temprana**: acceso temático a `JUGADACIEGA`, `TAUNT`, `FAKEOUT`/`UTURN` e `ILLUSION` para confundir el cálculo de cambio de la IA. |

**Recomendación de balance para el jugador:** Ninguno de los tres resuelve por sí solo los dos primeros gimnasios; el diseño incentiva capturar 2–3 piezas complementarias en el Subsuelo (por ejemplo `DRILBUR`/`BLITZLE`/`JOLTIK`/`ROTOM` o un Pokémon *Descarte* con `:IMPREDECIBLE`) antes de desafiar a Nadia Voss.

---

## 4. Tablas de Recompensas y Economía

### 4.1 Recompensas por Tipo de Entrenador (`BaseMoney` × Nivel Máximo del Rival)

| TrainerType (`ID`) | Facción | SkillLevel | BaseMoney | Nivel típico | Recompensa aprox. (Cr.) |
|---|---|---:|---:|---:|---:|
| `:CORREDOR_ANALOGICO` | Subsuelo | 65 | 48 | 11–13 | 528 – 624 Cr. |
| `:HACKER_SUBSUELO` | Subsuelo / Ruido Blanco | 72 | 56 | 12–26 | 672 – 1.456 Cr. |
| `:CORREDOR_DATOS` | SYNAPSE | 80 | 60 | 17 | 1.020 Cr. |
| `:ANALISTA_SYNAPSE` | SYNAPSE | 82 | 64 | 18–30 | 1.152 – 1.920 Cr. |
| `:OPERADOR_ORACULO` | SYNAPSE | 85 | 72 | 20–32 | 1.440 – 2.304 Cr. |
| `:AUDITOR_CIRCUITO` | SYNAPSE | 88 | 80 | 28–58 | 2.240 – 4.640 Cr. |
| `:RIVAL_ORACULO` | SYNAPSE (Kael) | 90 | 80 | 9 / 20 / 33 | 720 / 1.600 / 2.640 Cr. |
| `:VETERANO_LIGA` | Subsuelo (Sora) | 95 | 100 | 16 | 1.600 Cr. |
| `:LIDER_ORACULO` | Circuito Oficial | 100 | 120 | 22 / 35 | 2.640 / 4.200 Cr. |
| `:DIRECTOR_SYNAPSE` | SYNAPSE (Elena) | 100 | 160 | 64 | 10.240 Cr. |

### 4.2 Recompensas de Hito, Tiendas y Desbloqueos

| Hito | Recompensa de objetos / movimientos | Desbloqueo sistémico |
|---|---|---|
| **Taller de Sora (Inicio)** | Inicial (`HOUNDOUR` / `TIMBURR` / `ZORUA`), 5× `POKEBALL`, `:VISORANALOGICO` | Activa medidores de Confianza/Entropía en combate |
| **Copa Cortocircuito (Subsuelo)** | 1× `:BATERIAESTATICA`, 1.500 Cr., acceso a tutor de `:JUGADACIEGA` | Mercado Negro de Barrio Remache (vende `:BATERIAESTATICA` a 1.600 Cr.) |
| **Mentoría de Sora** | 1× `:INHIBIDORSENAL` (premio por superar su prueba) | Licencia Provisional para subir a Nodo-7 |
| **Insignia 1 — Nadia Voss** | Credencial Nodo, MT/tutor `:INTERFERENCIA`, 2× `:BATERIAESTATICA` | Pase de Distrito Financiero y mejora Nv. 2 del Visor disponible en taller |
| **Acto II — Auditor Soren** | 1× `:CHIPRUIDO` (o plano de fabricación con Datos) | Desbloqueo de contratos/piezas `ANTITELEMETRIA` |
| **Insignia 2 — Mateo Cinder** | Credencial Fundición, MT ofensiva Tierra/Fuego, 3× `HYPERPOTION` | Pase de Torres Superiores (Acto II–III) |
| **Victoria ante Elena Moreau** | Acceso al núcleo de Estadio Cero, 1× `:CHIPRUIDO` adicional, 10.240 Cr. | Apertura del tramo final contra Julian Aster |

---

## 5. Notas Técnicas PBS y Mapeo Provisional de Sprites

### 5.1 Compilación modular en La Base de Sky
Según `LA BASE DE SKY/Data/Scripts/065_Compiler/002_Compiler.rb` (`get_all_pbs_files_to_compile`), el compilador ordena alfabéticamente los archivos dentro de `PBS/` y agrupa automáticamente cualquier `<base>_<sufijo>.txt` tras `<base>.txt`, ordenando las claves por longitud decreciente (`trainer_types` antes que `trainers`). Por tanto:
- `abilities_protocolo_cero.txt` se compila tras `abilities.txt`.
- `moves_protocolo_cero.txt` se compila tras `moves.txt`.
- `items_protocolo_cero.txt` se compila tras `items.txt`.
- `trainer_types_protocolo_cero.txt` se compila tras `trainer_types.txt`.
- `trainers_protocolo_cero.txt` se compila tras `trainers.txt`.

> **Importante:** Todas las referencias de `trainers_protocolo_cero.txt` han sido validadas contra los IDs reales de `pokemon.txt`, `moves.txt`, `abilities.txt`, `items.txt` y `trainer_types.txt`. El orden de `IV` y `EV` en Essentials v21.1 (`009_Stat.rb`) es `PS, Ataque, Defensa, Velocidad, At. Esp., Def. Esp.`.

### 5.2 Mapeo provisional de sprites para `trainer_types_protocolo_cero.txt`
En `031_Scene/003_Scene_Initialize.rb` (`pbCreateTrainerFrontSprite`), si no existe `Graphics/Trainers/<TRAINER_TYPE>.png`, el motor omite el sprite sin lanzar excepción (`return if !trainer.bitmap`), pero el entrenador aparecerá invisible hasta añadir sus gráficos. Mientras se crean los sprites cyberpunk definitivos, copia los siguientes archivos existentes de `LA BASE DE SKY/Graphics/Trainers/` y `LA BASE DE SKY/Graphics/Characters/`:

| TrainerType nuevo | Sprite de combate provisional (`Graphics/Trainers/`) | Sprite overworld provisional (`Graphics/Characters/`) |
|---|---|---|
| `ANALISTA_SYNAPSE` | `SCIENTIST.png` | `trainer_SCIENTIST.png` |
| `OPERADOR_ORACULO` | `PSYCHIC_M.png` | `trainer_PSYCHIC_M.png` |
| `AUDITOR_CIRCUITO` | `GENTLEMAN.png` | `trainer_GENTLEMAN.png` |
| `CORREDOR_DATOS` | `ENGINEER.png` | `trainer_ENGINEER.png` |
| `LIDER_ORACULO` | `LEADER_Surge.png` *(o `LEADER_Sabrina.png`)* | `trainer_LEADER_Surge.png` |
| `DIRECTOR_SYNAPSE` | `ELITEFOUR_Lorelei.png` *(o `ROCKETBOSS.png`)* | `trainer_ELITEFOUR_Lorelei.png` |
| `RIVAL_ORACULO` | `RIVAL1.png` | `trainer_RIVAL1.png` |
| `CORREDOR_ANALOGICO` | `BIKER.png` | `trainer_BIKER.png` |
| `HACKER_SUBSUELO` | `BURGLAR.png` | `trainer_BURGLAR.png` |
| `VETERANO_LIGA` | `COOLTRAINER_F.png` | `trainer_COOLTRAINER_F.png` |

*(También es recomendable copiar `Graphics/Items/000.png` o iconos dedicados como `INHIBIDORSENAL.png`, `CHIPRUIDO.png`, `VISORANALOGICO.png`, `BATERIAESTATICA.png` en `LA BASE DE SKY/Graphics/Items/` para que no muestren el icono genérico `000.png`.)*
