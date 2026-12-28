# How the AI rates the Pokémon it could send in.
#
# One round is played with a low-skill opponent (it never switches, so the
# active Pokémon stays put and the foe's last move is recorded). Then the
# opponent is promoted to a skill-100 trainer and asked which reserve it would
# send in. Replacement choice is deterministic, unlike move choice.
#
# The last party slot is a filler: ReserveLastPokemon keeps the ace out of the
# rating while other reserves exist.

class TestAISwitching < BattleTestCase
  HIGH_SKILL_TRAINER = :LEADER_Brock

  def test_does_not_send_in_a_dragon_weak_reserve_after_a_resisted_dragon_move
    # The reported case: Dragon Claw into a Steel type, then the AI brought in
    # a Pokémon weak to Dragon because its many Dragon moves outscored the risk.
    garchomp = mon(:GARCHOMP, moves: [:DRAGONCLAW, :DRAGONPULSE, :OUTRAGE, :DRACOMETEOR])
    skarmory = mon(:SKARMORY, moves: [:STEELWING])
    battle = play_round(player: mon(:DRAGONITE, moves: [:DRAGONCLAW]),
                        foe: [mon(:STEELIX, moves: [:SPLASH]), garchomp, skarmory, filler],
                        player_move: :DRAGONCLAW)

    assert_equal :DRAGONCLAW, battler(battle, 0).lastMoveUsed, "Dragonite no usó Garra Dragón"
    assert_equal :SKARMORY, best_replacement(battle).species,
                "la IA eligió a un Pokémon débil a Dragón tras ver Garra Dragón"
  end

  def test_reserve_that_would_be_knocked_out_loses_to_one_that_survives
    # Dragapult hits back harder, but a level 100 Dragonite KOs it on entry.
    dragapult = mon(:DRAGAPULT, moves: [:DRAGONCLAW, :DRAGONPULSE, :OUTRAGE, :DRACOMETEOR])
    skarmory = mon(:SKARMORY, moves: [:STEELWING])
    battle = play_round(player: mon(:DRAGONITE, level: 100, moves: [:DRAGONCLAW]),
                        foe: [mon(:STEELIX, moves: [:SPLASH]), dragapult, skarmory, filler],
                        player_move: :DRAGONCLAW)

    assert_equal :SKARMORY, best_replacement(battle).species,
                "la IA eligió a un Pokémon que recibe KO seguro al entrar"
  end

  def test_unrevealed_foe_still_threatens_with_its_own_types
    # Dragonite has not attacked yet, so there is no last move to go by: its
    # Dragon typing alone must count against a Dragon-weak reserve.
    garchomp = mon(:GARCHOMP, moves: [:DRAGONCLAW])
    snorlax = mon(:SNORLAX, moves: [:BODYSLAM])
    battle = play_round(player: mon(:DRAGONITE, moves: [:SPLASH]),
                        foe: [mon(:STEELIX, moves: [:SPLASH]), garchomp, snorlax, filler],
                        player_move: :SPLASH)

    assert_equal :SNORLAX, best_replacement(battle).species,
                "la IA ignoró el tipo Dragón de un rival que aún no atacó"
  end

  private

  def filler = mon(:RATTATA, moves: [:SPLASH])

  def play_round(player:, foe:, player_move:)
    run_battle(player: [player], foe: foe, moves: { 0 => [player_move] }, rounds: 1, seed: 42)
  end

  # Party index -> Pokémon the skill-100 AI would send in for the foe's lead.
  def best_replacement(battle)
    battle.opponent[0].trainer_type = HIGH_SKILL_TRAINER
    ai = battle.instance_variable_get(:@battleAI)   # Battle exposes no reader
    ai.create_ai_objects
    ai.set_up(1)
    assert_operator ai.trainer.skill, :>=, 100, "#{HIGH_SKILL_TRAINER} no tiene skill 100"
    idx = ai.choose_best_replacement_pokemon(1, true)
    assert_operator idx, :>=, 0, "la IA no encontró ningún relevo"
    return battle.pbParty(1)[idx]
  end
end
