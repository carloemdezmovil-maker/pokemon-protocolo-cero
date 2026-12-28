# Revival Blessing (Plegaria Vital) used by an AI trainer.
#
# The AI has to choose which fainted Pokémon to revive. The move used to call
# Battle::AI.choose_pokemon_to_revive as a class method, which does not exist,
# so any trainer using the move crashed.

class TestBattleRevivalBlessing < BattleTestCase
  def test_ai_revives_a_fainted_team_member
    user  = mon(:CHANSEY, moves: [:REVIVALBLESSING])
    bench = mon(:RATTATA, hp: 0)
    assert bench.fainted?, "el Pokémon de reserva no empezó debilitado"

    battle = run_battle(player: [mon(:PIKACHU, moves: [:SPLASH])],
                        foe: [user, bench],
                        moves: { 0 => [:SPLASH] }, rounds: 1, seed: 42)

    refute bench.fainted?, "el Pokémon debilitado no fue revivido"
    assert_equal (bench.totalhp / 2).floor, bench.hp,
                 "Plegaria Vital no dejó al Pokémon a mitad de PS"
    assert_message_matching(/revivido/i, battle)
  end
end
