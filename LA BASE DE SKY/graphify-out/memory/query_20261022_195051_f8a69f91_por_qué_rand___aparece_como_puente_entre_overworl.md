---
type: "query"
date: "2026-10-22T19:50:51.084311+00:00"
question: "¿Por qué rand() aparece como puente entre Overworld, combate y minijuegos?"
contributor: "graphify"
outcome: "useful"
source_nodes: ["rand()", ".pbDuel()", ".pbStartScreen()", "pbFishing()", "pbRoamPokemon()"]
---

# Q: ¿Por qué rand() aparece como puente entre Overworld, combate y minijuegos?

## Answer

Expanded from original query via graph vocabulary: [rand, random, overworld, battle, minigame, day, care, pokemon]. graphify explain rand() finds a 102-edge hub defined in Data/Scripts/003_Technical/003_RubyUtilities.rb:L570. Incoming inferred calls connect it to Overworld systems (DayCare.update_on_step_taken at L395, pbFishing at L40, pbRoamPokemon at L62, and random dungeon decoration at L873), battle systems (.pbRandom at Data/Scripts/028_Battle/002_Battle.rb:L114 and pbRuledBattle at Data/Scripts/056_Battle Frontier generator/005_ChallengeGenerator_BattleSim.rb:L379), and minigames (.pbDuel at L116, Triple Triad .pbStartScreen at L756, mining .pbDistributeItems at L374, lottery pbSetLotteryNumber at L9). These calls are all marked INFERRED; only the rand-to-RubyUtilities containment edge is EXTRACTED. Treat the cross-system call links as candidate connections, not verified call traces.

## Outcome

- Signal: useful

## Source Nodes

- rand()
- .pbDuel()
- .pbStartScreen()
- pbFishing()
- pbRoamPokemon()