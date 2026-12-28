# La forma regional se conserva al evolucionar.
#
# Estas especies sacan la forma del mapa en el que está el jugador, así que un
# Pokémon que ya tiene una forma regional (porque venía de otra forma regional
# o porque ya evolucionó) debe conservarla. Si no, un Rowlet de Hisui
# evolucionaba a un Dartrix normal y de ahí a un Decidueye normal.

class TestRegionalFormEvolutions < EngineTest
  # La hora real no debe decidir si un test pasa o no: forzamos la medianoche.
  def setup
    super
    @real_pbGetTimeNow = method(:pbGetTimeNow)
    Object.define_method(:pbGetTimeNow) { Time.new(2026, 1, 1, 0, 0, 0) }
  end

  def teardown
    Object.define_method(:pbGetTimeNow, @real_pbGetTimeNow)
    super
  end

  # Crea un Pokémon, le pone la forma y lo deja en el nivel indicado.
  def pkmn(species, form, level)
    ret = Pokemon.new(species, level)
    ret.form = form
    ret
  end

  # Evoluciona una vez y devuelve el Pokémon ya evolucionado.
  def evolve(pkmn)
    target = pkmn.check_evolution_on_level_up
    return nil if target.nil?
    pkmn.species = target
    pkmn.form   # el juego consulta la forma al pintar el sprite
    pkmn
  end

  def test_hisuian_rowlet_evolves_into_hisuian_dartrix
    dartrix = evolve(pkmn(:ROWLET, 1, 20))
    assert_equal :DARTRIX, dartrix.species
    # form (y no form_simple) es la que dispara el handler de la región.
    assert_equal 1, dartrix.form
    assert_equal 1, dartrix.form_simple
    assert_equal :DARTRIX_1, dartrix.species_data.id
  end

  def test_hisuian_rowlet_ends_up_as_hisuian_decidueye
    dartrix = evolve(pkmn(:ROWLET, 1, 20))
    dartrix.level = 40
    decidueye = evolve(dartrix)
    assert_equal :DECIDUEYE, decidueye.species
    assert_equal 1, decidueye.form
    assert_equal :DECIDUEYE_1, decidueye.species_data.id
  end

  def test_plain_rowlet_still_evolves_into_plain_decidueye
    dartrix = evolve(pkmn(:ROWLET, 0, 20))
    assert_equal 0, dartrix.form
    dartrix.level = 40
    decidueye = evolve(dartrix)
    assert_equal :DECIDUEYE, decidueye.species
    assert_equal 0, decidueye.form
    assert_equal :DECIDUEYE, decidueye.species_data.id
  end

  def test_other_regional_lines_keep_their_form_too
    assert_equal :RATICATE_1, evolve(pkmn(:RATTATA, 1, 30)).species_data.id
    assert_equal :MAROWAK_1, evolve(pkmn(:CUBONE, 1, 40)).species_data.id
    assert_equal :WEEZING_1, evolve(pkmn(:KOFFING, 1, 40)).species_data.id
  end
end
