# Especificación de Encuentros Salvajes — Acto I (Neo-Vértex)

> **Proyecto**: *Pokémon: Protocolo Cero* (sobre **La Base de Sky v1.3.2** / Pokémon Essentials v21.1)  
> **Archivo PBS activo**: [`LA BASE DE SKY/PBS/encounters_protocolo_cero.txt`](../../LA%20BASE%20DE%20SKY/PBS/encounters_protocolo_cero.txt)  
> **Documentos relacionados**: [`MAP_BLUEPRINTS_ACT1.md`](MAP_BLUEPRINTS_ACT1.md) · [`BALANCE_AND_PROGRESSION.md`](../design/BALANCE_AND_PROGRESSION.md) · [`WORLD_LORE.md`](../design/WORLD_LORE.md) · [`ACT1_SCRIPT.md`](../design/ACT1_SCRIPT.md)

---

## 1. Verificación Técnica de Compilación (`Compiler` + `test_pbs_integrity.rb`)

Antes de crear `PBS/encounters_protocolo_cero.txt` se inspeccionó el pipeline real del motor para confirmar que añadir tablas de los mapas futuros (`[080]`–`[087]`) **no rompe** los mapas actuales (`[001]`–`[075]`) ni los tests mientras no existan los `.rxdata` de Maker Studio:

1. **Compilador de encuentros (`065_Compiler/003_Compiler_CompilePBS.rb`, líneas 740–851)**:
   - `Compiler.compile_encounters(*paths)` **no consulta `Data/MapInfos.rxdata`**.
   - Únicamente valida: sintaxis `[map_id]` / `[map_id,version]`, existencia del método en `GameData::EncounterType`, existencia de la especie en `GameData::Species` y rango de niveles (`1 <= min <= max <= max_level`).
   - *(Diferencia importante frente a `map_metadata`: `compile_map_metadata` en la línea 1308 sí llama a `pbLoadMapInfos[hash[:id]].name` si `RealName` está vacío; por eso `map_metadata_protocolo_cero.txt` permanece en `MAP_BLUEPRINTS_ACT1.md` §3 hasta crear los mapas en Maker Studio, mientras que `encounters_protocolo_cero.txt` sí puede vivir ya en `PBS/`).*
2. **Escritura y herramientas (`065_Compiler/004_Compiler_WritePBS.rb:417`, `wiki/lib/locations.rb:86`, `048_UI/005_UI_Pokedex_Entry.rb:398`)**:
   - `write_encounters` comprueba `(map_infos[element.map]) ? ... : ""` sin fallar si el mapa aún no está en `MapInfos.rxdata`.
   - La Pokédex ignora con seguridad los mapas sin `GameData::MapMetadata` (`next if !map_metadata`) y el generador de wiki usa `"Mapa #{id}"` como respaldo.
3. **Suite de integridad (`tests/cases/test_pbs_integrity.rb`, líneas 104–123)**:
   - `TestPBSIntegrity#test_encounter_tables_are_valid` comprueba que cada especie exista en `GameData::Species` y que los niveles estén en `1..Settings::MAXIMUM_LEVEL` con `min_level <= max_level`. No exige `MapInfos.rxdata`.

**Resultado**: `LA BASE DE SKY/PBS/encounters_protocolo_cero.txt` ya está creado, compilado en `Data/encounters.dat` y validado con `TestPBSIntegrity`, `TestBoot` y `TestWikiGenerator`.

---

## 2. Mapa de Zonas Salvajes del Acto I y Curva de Progresión

El Acto I escala desde **Nv. 5** (elección de inicial en `[081]` Taller de Sora) hasta **Nv. 20–22** en la 1ª Líder de Circuito (**Nadia Voss**, `[085]` Estadio Circuito 01). Las 5 tablas cubren toda la progresión sin *grindeo* artificial y dan al jugador herramientas reales para romper **ORÁCULO** (Eléctrico, Siniestro, Acero, Veneno, Tierra y Pokémon con estados/disrupción):

| Map ID | Zona (Nombre en Neo-Vértex) | Archivo / Subzona | Tipos de encuentro | Rango de Nivel | Momento de la campaña |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **`[080]`** | **Distrito Bajo — Callejones de Remache** | `NV_01_DistritoBajo` (rejillas `▓` y callejones) | `Land`, `LandNight` | **5 – 9** | Tras salir del Taller de Sora; primer refuerzo antes/después de Kael v0 (Nv. 8–9). |
| **`[082]`** | **Callejón del Silicio — Conductos Térmicos** | `NV_03_MercadoNegro` (conductos traseros `▓`) | `Cave` | **7 – 11** | Antes de la Copa del Relé (`Dante`, `Vera`, `Kira` Nv. 10–13); introduce `ROTOM` raro (5 %). |
| **`[086]`** | **Línea 0 — Metro Abandonado** | `NV_07_Linea0` (túneles entre Remache y El Pozo) | `Cave`, `CaveNight` | **7 – 11** | Subsuelo profundo (`ACT1_SCRIPT.md` U-02); ideal para capturar 2º–3er compañero y farmear «Descartes». |
| **`[084]`** | **Plaza SYNAPSE & Techos de Nodo-7** | `NV_05_Monorrail_DistritoSynapse` (terrazas y pasarelas) | `Land`, `LandNight` | **12 – 16** | Tras graduarse con Sora (Nv. 15–16); prepara al equipo para `Iker`, `Lia`, Kael v1 (Nv. 18–20) y `Marco`. |
| **`[087]`** | **Canales de Refrigeración** | `NV_08_CanalesRefrigeracion` (drenajes bajo Nodo-7) | `Cave`, `Water`, `OldRod`, `GoodRod` | **10 – 18** | Ruta opcional/técnica previa a Nadia Voss (Nv. 20–22) con tipos Tierra, Hielo, Acero y Agua. |

> **Nota para Maker Studio (3 de enero en Madrid)**: cuando levantes los mapas en `La Base de Sky.makerstudio`:
> - `[080]`, `[082]` y `[084]` ya tienen su ID asignado en [`MAP_BLUEPRINTS_ACT1.md`](MAP_BLUEPRINTS_ACT1.md).
> - Crea **Línea 0** en el ID **`[086]`** y **Canales de Refrigeración** en el ID **`[087]`** (justo tras `[085]` Estadio Circuito 01) para que hereden estas tablas automáticamente sin cambiar ni una línea de PBS. Si prefieres otro ID, basta renombrar `[086]`/`[087]` en `PBS/encounters_protocolo_cero.txt` y pulsar `F6`.

---

## 3. Tablas Detalladas de Encuentros Salvajes

### 3.1 `[080]` Distrito Bajo — Callejones de Remache
*Rol táctico*: fauna urbana y chatarrera adaptada a la lluvia ácida; ofrece acceso temprano a movimientos de estado/prioridad (`Quick Attack`, `Bite`, `Thunder Wave` por nivel en Shinx/Joltik, `Poison Gas`/`Toxic Spikes` en Trubbish).

| Método (`step_chance`) | Especie (`PBS ID`) | Nivel | Prob. | Rol frente a ORÁCULO (Acto I) |
| :--- | :--- | :---: | :---: | :--- |
| `Land` (`21`) | `RATTATA` | 5–8 | 25 % | Presión rápida temprana / *Quick Attack* + *Endeavor* potencial. |
| `Land` (`21`) | `ZIGZAGOON` | 5–8 | 20 % | Recogida (*Pickup*) y soporte utilitario. |
| `Land` (`21`) | `POOCHYENA` | 5–8 | 15 % | Intimidación / cobertura Siniestro temprana frente a Porygon/Bronzor. |
| `Land` (`21`) | `TRUBBISH` | 6–9 | 15 % | Veneno urbano; desgaste con estado y *Toxic Spikes* en niveles medios. |
| `Land` (`21`) | `MEOWTH` | 6–8 | 10 % | *Fake Out* / economía (*Pay Day*) en el Subsuelo. |
| `Land` (`21`) | `SHINX` | 6–9 | 10 % | *Intimidate* temprano + cobertura Eléctrica sólida. |
| `Land` (`21`) | `JOLTIK` | 7–9 | 5 % | *Electroweb* (control de velocidad) + *Compound Eyes*. |
| `LandNight` (`21`) | `POOCHYENA` | 5–8 | 25 % | Nocturno dominante en callejones. |
| `LandNight` (`21`) | `MEOWTH` | 6–8 | 20 % | Patrulla de callejones nocturnos. |
| `LandNight` (`21`) | `TRUBBISH` | 6–9 | 20 % | Zonas de contenedores y chatarra. |
| `LandNight` (`21`) | `RATTATA` | 5–8 | 15 % | Común nocturno. |
| `LandNight` (`21`) | `MURKROW` | 7–9 | 10 % | Siniestro/Volador nocturno; candidato ideal para `:IMPREDECIBLE` / *Prankster*. |
| `LandNight` (`21`) | `ZIGZAGOON` | 6–8 | 5 % | Raro nocturno. |
| `LandNight` (`21`) | `GRIMER` | 7–9 | 5 % | Drenajes contaminados nocturnos. |

### 3.2 `[082]` Callejón del Silicio — Conductos Térmicos
*Rol táctico*: conductos de ventilación de servidores clandestinos tras el Mercado Negro. Permite completar un equipo de 3–4 piezas antes de la Copa del Relé.

| Método (`step_chance`) | Especie (`PBS ID`) | Nivel | Prob. | Rol frente a ORÁCULO (Acto I) |
| :--- | :--- | :---: | :---: | :--- |
| `Cave` (`6`) | `MAGNEMITE` | 7–10 | 20 % | Acero/Eléctrico resistente; excelente muro temprano y *Thunder Wave*. |
| `Cave` (`6`) | `VOLTORB` | 7–10 | 20 % | Velocidad alta; *Sonic Boom* / *Charge Beam* / pivote eléctrico. |
| `Cave` (`6`) | `JOLTIK` | 7–10 | 15 % | *Struggle Bug* (baja At. Esp. y genera Entropía de disrupción). |
| `Cave` (`6`) | `KOFFING` | 8–10 | 15 % | *Levitate* (inmune a Tierra) + *Smokescreen* / *Poison Gas*. |
| `Cave` (`6`) | `BLITZLE` | 8–11 | 10 % | *Motor Drive* (absorbe ataques Eléctricos de Kael/Nadia). |
| `Cave` (`6`) | `SHINX` | 8–10 | 10 % | *Intimidate* físico para frenar a Scraggy/Absol. |
| `Cave` (`6`) | `MURKROW` | 9–11 | 5 % | Disrupción con *Taunt* / *Haze*. |
| `Cave` (`6`) | `ROTOM` | 9–11 | 5 % | Encuentro estrella raro del Subsuelo; *Confuse Ray* + inmunidad Tierra/Normal. |

### 3.3 `[086]` Línea 0 — Metro Abandonado
*Rol táctico*: red ferroviaria sin mantenimiento bajo Barrio Remache (`WORLD_LORE.md` §6.4 y `ACT1_SCRIPT.md` U-02). Introduce `DRILBUR` (clave para quienes no eligieron a Timburr frente al núcleo Eléctrico/Acero de Nadia Voss).

| Método (`step_chance`) | Especie (`PBS ID`) | Nivel | Prob. | Rol frente a ORÁCULO (Acto I) |
| :--- | :--- | :---: | :---: | :--- |
| `Cave` (`8`) | `ZUBAT` | 7–10 | 25 % | *Confuse Ray* / *Supersonic*; velocidad y estado para subir Entropía. |
| `Cave` (`8`) | `RATTATA` | 7–10 | 20 % | Fauna común de túneles. |
| `Cave` (`8`) | `GRIMER` | 8–10 | 20 % | Aguante especial + *Poison Gas* / *Minimize*. |
| `Cave` (`8`) | `VOLTORB` | 8–11 | 15 % | Subestaciones abandonadas de la línea. |
| `Cave` (`8`) | `MAGNEMITE` | 8–11 | 15 % | Atraído por el tendido eléctrico residual. |
| `Cave` (`8`) | `DRILBUR` | 9–11 | 5 % | **Counter estratégico raro** de tipo Tierra contra Kael v1 y Nadia Voss. |
| `CaveNight` (`8`) | `ZUBAT` | 7–10 | 25 % | Mayor actividad nocturna en túneles. |
| `CaveNight` (`8`) | `GRIMER` | 8–11 | 20 % | Lodos de drenaje subterráneo. |
| `CaveNight` (`8`) | `KOFFING` | 8–10 | 20 % | Bolsas de gas acumulado. |
| `CaveNight` (`8`) | `MAGNEMITE` | 8–11 | 15 % | Tendido eléctrico nocturno. |
| `CaveNight` (`8`) | `VOLTORB` | 8–11 | 15 % | Cortocircuitos en vías muertas. |
| `CaveNight` (`8`) | `ROTOM` | 10–11 | 5 % | Anomalía electromagnética nocturna. |

### 3.4 `[084]` Plaza SYNAPSE & Techos de Nodo-7
*Rol táctico*: azoteas técnicas, antenas de microondas y jardines sintéticos del Distrito Medio (`WORLD_LORE.md` §6.4).

| Método (`step_chance`) | Especie (`PBS ID`) | Nivel | Prob. | Rol frente a ORÁCULO (Acto I) |
| :--- | :--- | :---: | :---: | :--- |
| `Land` (`18`) | `STARLY` | 12–15 | 25 % | *Intimidate* al evolucionar a Staravia (Nv. 14) + *Quick Attack*. |
| `Land` (`18`) | `PIDGEY` | 12–15 | 20 % | Volador clásico de azoteas urbanas. |
| `Land` (`18`) | `SHINX` | 13–15 | 20 % | Evoluciona a Luxio (Nv. 15) justo para igualar a Kael v1. |
| `Land` (`18`) | `ELECTRIKE` | 13–15 | 15 % | *Lightning Rod* (redirige/anula Eléctrico de Nadia) + velocidad alta. |
| `Land` (`18`) | `WATTREL` | 13–16 | 15 % | *Volt Absorb* (inmunidad Eléctrica + curación contra Voltorb/Magneton). |
| `Land` (`18`) | `HELIOPTILE` | 14–16 | 5 % | Cobertura especial rápida y *Mud-Slap* / *Parabolic Charge*. |
| `LandNight` (`18`) | `SHINX` | 13–15 | 25 % | Patrulla eléctrica en azoteas. |
| `LandNight` (`18`) | `ELECTRIKE` | 13–15 | 20 % | Caza estática nocturna. |
| `LandNight` (`18`) | `MURKROW` | 13–16 | 20 % | Siniestro nocturno sobre antenas. |
| `LandNight` (`18`) | `WATTREL` | 14–16 | 15 % | Corrientes térmicas nocturnas entre torres. |
| `LandNight` (`18`) | `MAGNEMITE` | 14–16 | 15 % | Atraído por repetidores de Nodo-7. |
| `LandNight` (`18`) | `PORYGON` | 14–16 | 5 % | Activo fugado de laboratorio SYNAPSE (solo de noche en `[084]`). |

### 3.5 `[087]` Canales de Refrigeración (Bajo Nodo-7)
*Rol táctico*: conductos de agua fría industrial que refrigeran los servidores de Nodo-7 y anticipan el distrito frigorífico de Ilse Havel en el Acto II.

| Método (`step_chance`) | Especie (`PBS ID`) | Nivel | Prob. | Rol frente a ORÁCULO (Acto I -> II) |
| :--- | :--- | :---: | :---: | :--- |
| `Cave` (`6`) | `SLOWPOKE` | 14–17 | 25 % | Muro mixto con *Yawn* / *Slack Off* / estado. |
| `Cave` (`6`) | `SWINUB` | 14–17 | 25 % | **Segundo check de tipo Tierra** (`Mud Bomb` / `Ice Shard` prioridad). |
| `Cave` (`6`) | `MAGNEMITE` | 15–17 | 20 % | Refuerzo Acero/Eléctrico de alto nivel. |
| `Cave` (`6`) | `BRONZOR` | 15–18 | 15 % | *Levitate* + soporte de pantallas/estados. |
| `Cave` (`6`) | `KLINK` | 15–18 | 10 % | Acero puro industrial. |
| `Cave` (`6`) | `PAWNIARD` | 16–18 | 5 % | *Defiant* (castiga bajadas de stats) + Siniestro/Acero hacia Acto II. |
| `Water` (`4`) | `SLOWPOKE` | 14–17 | 35 % | Canales de agua estancada fría. |
| `Water` (`4`) | `SHELLDER` | 14–17 | 30 % | Defensa física alta + *Icicle Spear*. |
| `Water` (`4`) | `KRABBY` | 14–17 | 25 % | Atacante físico de Agua. |
| `Water` (`4`) | `CHINCHOU` | 15–18 | 10 % | *Volt Absorb* + Agua/Eléctrico (excelente pivote frente a Nadia Voss). |
| `OldRod` | `KRABBY` | 12–15 | 60 % | Pesca básica en rejillas. |
| `OldRod` | `MAGIKARP` | 10–14 | 40 % | Clásico de pesca (evoluciona a Gyarados al Nv. 20). |
| `GoodRod` | `SHELLDER` | 14–17 | 45 % | Pesca intermedia. |
| `GoodRod` | `CHINCHOU` | 15–18 | 35 % | Pesca intermedia con iluminación en canal. |
| `GoodRod` | `CORPHISH` | 15–18 | 20 % | Agua/Siniestro al evolucionar (Crawdaunt) en Acto II. |

---

## 4. Mecánica de Pokémon «Descartados» (Habilidad Oculta y `:ANTITELEMETRIA`)

Según [`WORLD_LORE.md`](../design/WORLD_LORE.md) §5.2 y [`GDD.md`](../design/GDD.md) §6, SYNAPSE Corp. etiqueta con **«Descarte»** a los Pokémon cuyo **Índice de Eficiencia (IE < 30)** o cuya firma eléctrica/conductual irregular dificulta el modelado estadístico de ORÁCULO.

### 4.1 Reglas de diseño en encuentros salvajes
- **Dónde aparecen**: principalmente en las zonas del Subsuelo (`[080]` Remache, `[082]` Conductos del Silicio, `[086]` Línea 0) con una probabilidad sugerida del **12 %**, y residualmente en zonas técnicas de SYNAPSE (`[084]`, `[087]`) al **8 %**.
- **Qué distingue a un Pokémon «Descarte»**:
  1. **Habilidad temática o Habilidad Oculta garantizada**:
     - Especies de circuito/telemetría/absorción (`MAGNEMITE`, `BRONZOR`, `PORYGON`, `ROTOM`, `TRUBBISH`, `GRIMER`, `KOFFING`, `KLINK`, `VOLTORB`) reciben **`:ANTITELEMETRIA`** (anula el +10 % de daño y +10 % de precisión de ORÁCULO en Alta Confianza y reduce un 15 % el daño recibido mientras la Confianza rival sea ≥ 60 %).
     - Especies callejeras/erráticas (`RATTATA`, `POOCHYENA`, `ZUBAT`, `MURKROW`, `JOLTIK`, `BLITZLE`, `SHINX`, `SCRAGGY`, `DRILBUR`, `PAWNIARD`) reciben **`:IMPREDECIBLE`** (+20 Entropía y −10 Confianza al entrar al campo contra ORÁCULO) o su **Habilidad Oculta estándar** (`ability_index = 2` en `PBS/pokemon.txt`).
  2. **Firma de campo**: lleva la marca visual en la caja (`pkmn.markings[0] = 1`) y un 15 % de probabilidad de equipar un objeto de chatarra táctica (`:CHIPRUIDO` en Conductos/Línea 0 o `:ORANBERRY` en Remache).
  3. **Aviso en combate**: cuando aparece en estado salvaje, un mensaje de diagnóstico del `:VISORANALOGICO` informa al jugador (p. ej. `"[VISOR] Firma irregular detectada: espécimen marcado como DESCARTE de SYNAPSE."`) para que sepa que vale la pena capturarlo (y enlaza con el comentario de Zeta en `ACT1_SCRIPT.md` U-02: *"Si capturas uno con Antitelemetría, te lo compro"*).

### 4.2 Implementación verificada para Essentials v21.1 / La Base de Sky
En `LA BASE DE SKY/Data/Scripts/043_Pokemon/002_Pokemon.rb` (líneas 587–639) y `039_Battle triggering/005_Overworld_EncounterModifiers.rb` (línea 9), el motor expone `:on_wild_pokemon_created`:

- `pkmn.ability = :ANTITELEMETRIA` o `pkmn.ability = :IMPREDECIBLE` asigna directamente `@ability` sin alterar `PBS/pokemon.txt`.
- `pkmn.ability_index = 2` asigna la Habilidad Oculta nativa de la especie definida en `PBS/pokemon.txt`.
- *(Nota técnica sobre evolución)*: en `002_Pokemon.rb:604-623`, `@ability` persiste mientras no se llame a `reset_ability` o se reasigne `@ability = nil`. Conviene añadir un pequeño hook en `:on_pokemon_evolve` (o preservar `pkmn.ability_id` si era `:ANTITELEMETRIA`/`:IMPREDECIBLE`) para que un «Descarte» conserve su habilidad de Protocolo Cero tras evolucionar.

Snippet de referencia listo para añadir a un futuro módulo `007_WildDescartes.rb` en `Plugins/ProtocoloCero/` cuando se activen los mapas `[080]`–`[087]`:

```ruby
module ProtocoloCero
  DISCARD_SUBSUELO_MAPS = [80, 82, 86].freeze
  DISCARD_TECH_MAPS     = [84, 87].freeze

  ANTITELEMETRIA_SPECIES = %i[
    MAGNEMITE VOLTORB TRUBBISH GRIMER KOFFING BRONZOR PORYGON ROTOM KLINK
  ].freeze

  IMPREDECIBLE_SPECIES = %i[
    RATTATA POOCHYENA ZUBAT MURKROW JOLTIK BLITZLE SHINX DRILBUR PAWNIARD
  ].freeze
end

EventHandlers.add(:on_wild_pokemon_created, :protocolo_cero_descartados,
  proc { |pkmn|
    next if !$game_map
    map_id = $game_map.map_id
    chance =
      if ProtocoloCero::DISCARD_SUBSUELO_MAPS.include?(map_id) then 12
      elsif ProtocoloCero::DISCARD_TECH_MAPS.include?(map_id) then 8
      else 0
      end
    next if chance == 0 || rand(100) >= chance

    if ProtocoloCero::ANTITELEMETRIA_SPECIES.include?(pkmn.species)
      pkmn.ability = :ANTITELEMETRIA
    elsif ProtocoloCero::IMPREDECIBLE_SPECIES.include?(pkmn.species)
      pkmn.ability = :IMPREDECIBLE
    else
      pkmn.ability_index = 2   # Habilidad Oculta estándar de PBS/pokemon.txt
    end
    pkmn.markings[0] = 1 if pkmn.markings.is_a?(Array)
    pkmn.item = :CHIPRUIDO if map_id == 82 && rand(100) < 15 && GameData::Item.exists?(:CHIPRUIDO)
  }
)
```

---

## 5. Verificación y Recompilación tras Editar Encuentros

Cada vez que modifiques `LA BASE DE SKY/PBS/encounters_protocolo_cero.txt`:

1. **En partida (Maker Studio / Debug)**: pulsa **`F6`** (o arranca manteniendo **`Ctrl`**) para recompilar `Data/encounters.dat` al instante.
2. **En terminal (headless)**:
   ```bash
   rm -f "LA BASE DE SKY/Data/"*.dat
   ruby -e 'root = Dir.pwd; require File.join(root, "tests/harness"); require File.join(root, "tests/battle_helper"); require File.join(root, "tests/cases/test_pbs_integrity"); TestGame.boot; exit(TestRunner.run(verbose: true) ? 0 : 1)'
   ```
   *(En Ruby 3.3+ también funciona directamente `ruby tests/run.rb -n TestPBSIntegrity -v`.)*
