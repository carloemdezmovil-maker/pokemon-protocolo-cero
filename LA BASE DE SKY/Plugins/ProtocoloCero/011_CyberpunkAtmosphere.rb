#===============================================================================
# Pokémon: Protocolo Cero — Atmósfera Cyberpunk de Paldea 2089 (Map100..Map128)
#===============================================================================
# Aplica clima y tinte ambiental por bioma al cambiar de mapa en la región
# Paldea 2089 (Map IDs 100..128), manteniendo compatibilidad total con:
#   - Pokémon Essentials v21.1 (PC y Android `mkxp-z`)
#   - Modo headless y suite de tests Ruby (tolerante a `$game_screen == nil`,
#     `$game_map == nil`, ausencia de `Tone` o `EventHandlers`).
#
# Biomas soportados (`100..128`):
#   - :port_rain      (100, 104)       — Cabo Remache / Autovía Solar Caída
#   - :metro_neon     (105)            — Neo-Mesagosa
#   - :forge_heat     (110, 111)       — Cañón de Cobre / Fundición Cinder
#   - :canal_neon     (114, 115)       — Viaducto del Levante / Leudal Neón
#   - :cryo_snow      (119, 120)       — Sierra del Silicio / Pico Crio
#   - :bio_sanctuary  (123, 124)       — Senda Desconectada / Enclave Raíz
#   - :crater_quantum (126, 127)       — Acceso y Núcleo del Cráter Cero
#   - :interior_cyber (101..103, 106..109, 112..113, 116..118, 121..122, 125, 128)
#                                      — Interiores sin clima exterior, tono sutil
#                                        diferenciado por tipo de edificio.
#===============================================================================

module ProtocoloCero
  module Atmosphere
    DEFAULT_TONE_DURATION    = 16 # 0.8s (en unidades de 1/20 s de Essentials)
    INTERIOR_TONE_DURATION   = 10 # 0.5s
    DEFAULT_WEATHER_DURATION = 12 # Transición suave de partículas climáticas
    NEUTRAL_TONE             = [0, 0, 0, 0].freeze

    # Configuración base de cada bioma (tonos calibrados para legibilidad en PC
    # y pantallas móviles Android `mkxp-z` sin saturar sprites ni UI).
    BIOMES = {
      port_rain: {
        label:            "Puerto Nocturno con Lluvia",
        outdoor:          true,
        weather:          :Rain,
        weather_power:    3, # Lluvia ligera en exteriores (~24 partículas)
        weather_duration: DEFAULT_WEATHER_DURATION,
        tone:             [-22, -14, 14, 12].freeze,
        tone_duration:    DEFAULT_TONE_DURATION
      }.freeze,
      metro_neon: {
        label:            "Metrópoli Neón bajo Lluvia",
        outdoor:          true,
        weather:          :Rain,
        weather_power:    5, # Lluvia nocturna cyberpunk (~36 partículas)
        weather_duration: DEFAULT_WEATHER_DURATION,
        tone:             [-26, -12, 24, 10].freeze,
        tone_duration:    DEFAULT_TONE_DURATION
      }.freeze,
      forge_heat: {
        label:            "Forja Geotérmica Industrial",
        outdoor:          true,
        weather:          :None,
        weather_power:    0,
        weather_duration: 10,
        tone:             [24, 6, -20, 8].freeze,
        tone_duration:    DEFAULT_TONE_DURATION
      }.freeze,
      canal_neon: {
        label:            "Canales Costeros Neón",
        outdoor:          true,
        weather:          :None,
        weather_power:    0,
        weather_duration: 10,
        tone:             [10, -14, 22, 6].freeze,
        tone_duration:    DEFAULT_TONE_DURATION
      }.freeze,
      cryo_snow: {
        label:            "Sierra Alpina Criogénica",
        outdoor:          true,
        weather:          :Snow,
        weather_power:    5, # Nevada alpina (~36 partículas)
        weather_duration: DEFAULT_WEATHER_DURATION,
        tone:             [-14, 4, 22, 4].freeze,
        tone_duration:    DEFAULT_TONE_DURATION
      }.freeze,
      bio_sanctuary: {
        label:            "Bio-Santuario Esmeralda",
        outdoor:          true,
        weather:          :None,
        weather_power:    0,
        weather_duration: 10,
        tone:             [-18, 12, -4, 8].freeze,
        tone_duration:    DEFAULT_TONE_DURATION
      }.freeze,
      crater_quantum: {
        label:            "Abismo Cuántico — Tormenta de Datos",
        outdoor:          true,
        weather:          :Storm,
        weather_power:    6, # Tormenta de datos con relámpagos (~42 partículas)
        weather_duration: DEFAULT_WEATHER_DURATION,
        tone:             [-34, -18, 28, 18].freeze,
        tone_duration:    DEFAULT_TONE_DURATION
      }.freeze,
      interior_cyber: {
        label:            "Interior Cyberpunk",
        outdoor:          false,
        weather:          :None,
        weather_power:    0,
        weather_duration: 0, # Limpia de inmediato lluvia/nieve al entrar bajo techo
        tone:             [-6, -4, 4, 0].freeze,
        tone_duration:    INTERIOR_TONE_DURATION
      }.freeze
    }.freeze

    # Asignación exacta de Map IDs (100..128) -> bioma
    MAP_BIOMES = {
      # Cabo Remache y Ruta 1
      100 => :port_rain,      # Cabo Remache (exterior)
      101 => :interior_cyber, # Casa de Ari
      102 => :interior_cyber, # Taller Analógico de Sora
      103 => :interior_cyber, # Terminal Portuaria
      104 => :port_rain,      # Ruta 1 — Autovía Solar Caída

      # Neo-Mesagosa
      105 => :metro_neon,     # Neo-Mesagosa (exterior)
      106 => :interior_cyber, # Clínica SYNAPSE
      107 => :interior_cyber, # Torre SYNAPSE — Vestíbulo
      108 => :interior_cyber, # Estadio Oficial de Neo-Mesagosa
      109 => :interior_cyber, # Mercado Negro Subterráneo

      # Ruta 2 y Fundición Cinder
      110 => :forge_heat,     # Ruta 2 — Cañón de Cobre
      111 => :forge_heat,     # Fundición Cinder (exterior)
      112 => :interior_cyber, # Estadio de la Forja
      113 => :interior_cyber, # Clínica Industrial

      # Ruta 3 y Leudal Neón
      114 => :canal_neon,     # Ruta 3 — Viaducto del Levante
      115 => :canal_neon,     # Leudal Neón (exterior)
      116 => :interior_cyber, # Estudio Holográfico
      117 => :interior_cyber, # Cyber-Café & Salón Recreativo
      118 => :interior_cyber, # Clínica Costera

      # Ruta 4 y Pico Crio
      119 => :cryo_snow,      # Ruta 4 — Sierra del Silicio
      120 => :cryo_snow,      # Pico Crio (exterior)
      121 => :interior_cyber, # Cámara Criogénica
      122 => :interior_cyber, # Refugio Analógico del Norte

      # Ruta 5 y Enclave Raíz
      123 => :bio_sanctuary,  # Ruta 5 — Senda Desconectada
      124 => :bio_sanctuary,  # Enclave Raíz (exterior)
      125 => :interior_cyber, # Invernadero del Consejo Analógico

      # Cráter Cero y Estadio Cero
      126 => :crater_quantum, # Acceso al Cráter Cero
      127 => :crater_quantum, # Cráter Cero — Núcleo de ORÁCULO
      128 => :interior_cyber  # Estadio Cero
    }.freeze

    # Tono interior sutil según edificio para los mapas :interior_cyber
    INTERIOR_TONES = {
      101 => [8, 2, -8, 0].freeze,      # Casa de Ari (cálido doméstico)
      102 => [12, 4, -10, 4].freeze,    # Taller Analógico de Sora (ámbar taller)
      103 => [-10, -4, 10, 6].freeze,   # Terminal Portuaria (acero portuario)
      106 => [-4, 4, 10, 0].freeze,     # Clínica SYNAPSE (clínico blanco-cian)
      107 => [-12, -6, 12, 4].freeze,   # Torre SYNAPSE — Vestíbulo (corporativo frío)
      108 => [-10, -4, 16, 2].freeze,   # Estadio Oficial de Neo-Mesagosa (arena neón)
      109 => [-18, -14, 12, 12].freeze, # Mercado Negro Subterráneo (penumbra neón)
      112 => [16, 4, -12, 4].freeze,    # Estadio de la Forja (calor contenido)
      113 => [4, 2, -2, 2].freeze,      # Clínica Industrial (clínico templado)
      116 => [8, -8, 16, 4].freeze,     # Estudio Holográfico (magenta-cian)
      117 => [10, -4, 12, 2].freeze,    # Cyber-Café & Salón Recreativo (arcade)
      118 => [-6, 6, 12, 0].freeze,     # Clínica Costera (cian luminoso)
      121 => [-12, 2, 18, 4].freeze,    # Cámara Criogénica (frío criogénico)
      122 => [10, 4, -8, 2].freeze,     # Refugio Analógico del Norte (cálido refugio)
      125 => [-10, 10, -2, 4].freeze,   # Invernadero del Consejo Analógico (esmeralda)
      128 => [-22, -10, 20, 10].freeze  # Estadio Cero (cuántico monumental limpio)
    }.freeze

    class << self
      attr_reader :last_biome, :last_map_id

      # Normaliza un Map ID a Integer positivo o nil.
      def normalize_map_id(map_id)
        return nil if map_id.nil?
        id = Integer(map_id)
        id > 0 ? id : nil
      rescue ArgumentError, TypeError
        nil
      end

      # Devuelve el símbolo de bioma (:port_rain, :metro_neon, ..., :interior_cyber)
      # para el Map ID indicado, o nil si el mapa no pertenece a Paldea 2089 (100..128).
      def biome_for(map_id)
        id = normalize_map_id(map_id)
        return nil if id.nil?
        MAP_BIOMES[id]
      end

      # Indica si el Map ID está gestionado por la atmósfera de Paldea 2089.
      def managed_map?(map_id)
        !biome_for(map_id).nil?
      end

      # Devuelve la configuración atmosférica resuelta para un Map ID concreto
      # (incluyendo el tono específico de edificio para :interior_cyber), o nil.
      def config_for(map_id)
        id = normalize_map_id(map_id)
        return nil if id.nil?
        biome = MAP_BIOMES[id]
        return nil if biome.nil?
        base = BIOMES[biome]
        return nil if base.nil?

        tone_values = (biome == :interior_cyber && INTERIOR_TONES[id]) ? INTERIOR_TONES[id] : base[:tone]
        {
          map_id:           id,
          biome:            biome,
          label:            base[:label],
          outdoor:          base[:outdoor],
          weather:          base[:weather],
          weather_power:    base[:weather_power],
          weather_duration: base[:weather_duration],
          tone:             tone_values.dup,
          tone_duration:    base[:tone_duration]
        }
      end

      # Devuelve el array [red, green, blue, gray] para el mapa, o nil si no está mapeado.
      def tone_values_for(map_id)
        cfg = config_for(map_id)
        cfg ? cfg[:tone] : nil
      end

      # Construye un objeto `Tone` (si `Tone` está definido) para el mapa indicado.
      def tone_for(map_id)
        values = tone_values_for(map_id)
        return nil if values.nil?
        build_tone(values) || values
      end

      # Convierte [r, g, b, gray] o Tone en una instancia segura de Tone (o nil si no existe Tone).
      def build_tone(values)
        return nil if values.nil? || !defined?(Tone)
        return values.clone if values.is_a?(Tone)
        return nil unless values.is_a?(Array) && values.length >= 3
        Tone.new(values[0].to_i, values[1].to_i, values[2].to_i, (values[3] || 0).to_i)
      end

      # Valida el tipo de clima frente a GameData::Weather si está cargado.
      def resolve_weather_type(weather_sym)
        return :None if weather_sym.nil?
        sym = weather_sym.to_sym
        if defined?(GameData::Weather) && GameData::Weather.respond_to?(:exists?)
          return GameData::Weather.exists?(sym) ? sym : :None
        end
        sym
      end

      # Calcula una duración de tono segura en entornos headless sin reloj/stats.
      def safe_tone_duration(duration, instant: false)
        return 0 if instant || duration.nil? || duration <= 0
        if !defined?(TurboConfig) && (!defined?($stats) || $stats.nil?)
          return 0
        end
        duration.to_i
      end

      # Aplica clima y tono ambiental del mapa indicado sobre `$game_screen`
      # (o sobre un objeto `screen:` inyectado en tests).
      #
      # Devuelve el Hash de configuración aplicada si el mapa pertenece a `100..128`,
      # o `nil` si el mapa no está gestionado (sin lanzar excepciones ante `nil`).
      def apply(map_id, screen: nil, instant: false, reset_unmapped: false)
        target_screen = screen || (defined?($game_screen) ? $game_screen : nil)
        cfg = config_for(map_id)

        if cfg.nil?
          reset_tone!(screen: target_screen, duration: instant ? 0 : DEFAULT_TONE_DURATION) if reset_unmapped
          @last_biome  = nil
          @last_map_id = normalize_map_id(map_id)
          return nil
        end

        weather_type  = resolve_weather_type(cfg[:weather])
        weather_power = (weather_type == :None) ? 0 : cfg[:weather_power].to_i
        weather_dur   = instant ? 0 : cfg[:weather_duration].to_i
        tone_dur      = safe_tone_duration(cfg[:tone_duration], instant: instant)

        if target_screen
          if target_screen.respond_to?(:weather)
            target_screen.weather(weather_type, weather_power, weather_dur)
          end
          if target_screen.respond_to?(:start_tone_change)
            tone = build_tone(cfg[:tone])
            target_screen.start_tone_change(tone, tone_dur) if tone
          end
        end

        @last_biome  = cfg[:biome]
        @last_map_id = cfg[:map_id]
        cfg
      end

      # Restablece el tono de pantalla a neutro (usado al salir de mapas 100..128
      # hacia mapas base o de otros actos no gestionados por este módulo).
      def reset_tone!(screen: nil, duration: DEFAULT_TONE_DURATION)
        target_screen = screen || (defined?($game_screen) ? $game_screen : nil)
        return false if target_screen.nil? || !target_screen.respond_to?(:start_tone_change)
        tone = build_tone(NEUTRAL_TONE)
        return false if tone.nil?
        target_screen.start_tone_change(tone, safe_tone_duration(duration))
        true
      end
    end
  end
end

# Enganche automático en transiciones de mapa de Pokémon Essentials v21.1
if defined?(EventHandlers)
  EventHandlers.add(:on_enter_map, :protocolo_cero_atmosphere,
    proc { |old_map_id|
      next if !defined?($game_map) || $game_map.nil?
      next if !defined?($game_screen) || $game_screen.nil?

      current_map_id = $game_map.map_id
      if ProtocoloCero::Atmosphere.managed_map?(current_map_id)
        # Al cargar partida o iniciar directamente en el mapa (old_map_id == 0),
        # aplica instantáneamente para evitar un destello neutro inicial.
        ProtocoloCero::Atmosphere.apply(current_map_id, instant: (old_map_id.to_i == 0))
      elsif ProtocoloCero::Atmosphere.managed_map?(old_map_id)
        ProtocoloCero::Atmosphere.reset_tone!
      end
    }
  )
end
