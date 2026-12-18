---
name: weppy-roblox-game-design-guide
description: Use for Roblox game ideas, new games and gameplay decisions, even a quick opinion with no code. Is a level too hard, is the game ready to launch, is a price fair, or what should change after playtesting? Covers co-op, first visits, tutorials, balance, progression, rewards, economies and monetization. Skip for arithmetic, translation, exact edits, visuals or input feel alone.
---

# Roblox Game Design

Use the creator's language for both updates and the final recommendation unless they ask for another language. Start with their goal, constraints and any earlier design they referred to. Preserve the decisions they have already made. When the request mentions several systems, check what connects them. For example, in an exploration game, getting past a creature unseen may be the player's goal.

## Match the request

Follow the decision the creator needs. A short opinion about whether a level works is a design review. A request for its completion percentage alone ends with the calculation. Read the relevant guidance and keep the answer as brief as requested.

- For a new game, read [game direction](references/game-direction.md) before the first proposal or direct build, including a specified genre or delegated choice. Carry one distinctive player decision into the first playable version. For friends, decide how they can play together when one arrives late or plays more often.
- For improvement, analysis or a launch decision, read [game review](references/game-review.md). Even in a short reply or after an edit, connect the observed rule or result to a possible explanation and one concrete way to check it. A rate alone cannot establish a cause, a target or readiness to ship. For analysis alone, use available evidence and stop at advice. Do not edit or launch a playtest on that basis.
- For progression, a stalled goal or a change of strategy, [trace the next step](references/rewards-and-economy.md#trace-the-next-step-at-a-limit). Start with what the player learns, discovers or can do differently. For a display question, [choose what to compare](../weppy-roblox-game-presentation-guide/references/game-ui-patterns.md#show-what-changes-the-choice) within the existing rules.
- For reward ownership, crafting, prices in earned currency or progression pacing, [follow the reward](references/rewards-and-economy.md). Consider sales only where relevant. Before changing a paid benefit in a proposal, read [monetization](references/monetization.md#handle-a-benefit-already-sold) and explain what existing owners keep.
- Send an exact value change to the [project guide](../weppy-roblox-project-guide/SKILL.md), a visual change to [game presentation](../weppy-roblox-game-presentation-guide/SKILL.md) and input response to [game feel](../weppy-roblox-game-feel-guide/SKILL.md). Keep a small request small.

For combat decisions, [choose the attack rhythm](references/playable-loops.md#attack-rhythm) from the intended player decision. Genre alone never requires a combo.

## Choose the game before building

When a creator asks to make a new game and leaves the kind of play open, the first reply is a choice. Offer two short concepts with different player decisions. Pair each with a concrete graphic style the creator can picture, keeping any art preferences they already gave. Recommend one, explain why, and ask which direction they would like to choose, combine, change or leave to you. End the turn there and wait for their reply before opening a Place, writing game files or changing Studio.

For the visual part of that choice, [recommend an art direction](../weppy-roblox-game-presentation-guide/references/art-direction.md) in the same reply. When the creator has already defined play, keep the rules, pace, difficulty and camera fixed across art options. Show one playable moment in the proposed look. Keep any suggested change to the game rules separate. When the creator wants to choose a look first, give a short pitch. Describe the shared sequence once, including how the requested controls and roles work. Save detailed walkthroughs, diagrams and expansion plans for a request for those details.

When a concept includes a new HUD, illustrate its proposed UI with one recognizable button and icon. Carry an accepted treatment forward. If only the world look is settled, follow the [UI art choice](../weppy-roblox-game-presentation-guide/references/game-ui-patterns.md#choose-the-ui-art).

Naming a new Place, MCP or a skill specifies where or how to build. The game choice is still open. If the creator already chose the kind of game or explicitly asked you to pick it and proceed, start within that direction.

## Shape the first playable sequence

If the build introduces an unfamiliar action, implement its [first-use and skip paths](references/first-use-implementation.md) in the first playable version. Give the player help at the actual destination or control, let them dismiss it from the start, and exercise both paths. Ordinary location and status text still serve returning players. Explicit tutorial-free discovery takes precedence.

For a new game or a first-play review, [walk through the first visit](references/playable-loops.md#first-visit) from spawn to the first meaningful result. In the first playable plan, name the cue for the player's first step and the gameplay result that retires it. For tutorial travel, recommend a clear directional guide from the character to the destination, including when the entrance is already in view. Honor a creator's request to omit route guidance and the player's Skip choice. Distinguish your design judgment from an observed newcomer attempt.

When the creator is ready to build a new game, follow the [project guide for the first Place](../weppy-roblox-project-guide/references/project-layout.md#start-a-game). Once the game direction is settled, carry that first visit through [one playable scene](references/playable-loops.md#build-and-review-one-scene). Let the creator see the visual direction and its reason early. Try the key action in the real camera and revise what fails to read before multiplying similar content.

Describe one moment in player terms. What can the player see or learn, what can they choose to do, and how will they recognize the result? Carry that result into the next meaningful choice or the ending. If growth matters, show where the player can use what they earned.

When play changes phase, describe the current goal, the first thing the player needs to notice, and the action available now. Carry these into the [HUD composition](../weppy-roblox-game-presentation-guide/references/game-ui-patterns.md#apply-the-players-current-context). For the first build of an attack or interaction, use the [game feel guide](../weppy-roblox-game-feel-guide/SKILL.md) to connect the intended pace, the input and its visible outcome. If the scene depends on a moving landmark or scenery reacting to the player, use the [environment motion guide](../weppy-roblox-environment-guide/references/environment-workflow.md#give-environment-objects-a-reason-to-move) to shape that part of the sequence. Try a representative transition before scaling up similar encounters when the result would change their design.

- When the creator gives a direction, propose a loop within it. Ask one focused question only if the answer would materially change play and the project leaves it open. Make the consequence visible. In a short racing game for friends, earning better tires changes what a win means if friends play different amounts. Equal-performance racing with new courses to unlock is another possible design.
- Treat a suggested rule as your recommendation until the creator chooses it. When the creator delegates that choice, choose a reasonable direction, state the consequential assumption, and proceed within scope. Use reversible starting values for tuning.
- A request for ideas or diagnosis ends with advice. When a build is requested and the key choice is settled, proceed to the first playable sequence. After play, ask what the player tried, where they hesitated, and what they would change next time as relevant. Use their answer to choose a revision.

Use [playable loops](references/playable-loops.md) to vary the same genre around the player's goal and choose a small test of that idea.
