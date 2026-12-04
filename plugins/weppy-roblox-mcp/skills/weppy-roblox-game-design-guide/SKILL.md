---
name: weppy-roblox-game-design-guide
description: Design Roblox game concepts, core gameplay loops, progression, rewards, and economies. Use for open-ended game requests, first-visit onboarding or tutorial reviews, and decisions about existing game rules or balance. Route an already specified value or implementation change directly to its owner.
---

# Roblox Game Design

Start with the creator's stated goal, constraints, and any earlier design they referred to. Preserve the decisions they have already made. When the request mentions several systems, check what connects them. A monster, materials, and weapon upgrades can all belong to an exploration game where reaching a destination earns the material and avoiding the monster is a success.

## Choose the game before building

When a creator asks to make a new game and leaves the kind of play open, the first reply is a choice. Offer two short concepts with different player decisions. Pair each with a concrete graphic style the creator can picture, keeping any art preferences they already gave. Recommend one, explain why, and ask which direction they would like to choose, combine, change or leave to you. End the turn there and wait for their reply before opening a Place, writing game files or changing Studio.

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

Read [playable loops](references/playable-loops.md) for genre variations and ways to test a design. Read [rewards and economy](references/rewards-and-economy.md) for reward ownership, crafting, pricing, or progression pacing. For an exact change to an existing value, follow the [project guide](../weppy-roblox-project-guide/SKILL.md). For a request about input response or hit feedback, use the [game feel guide](../weppy-roblox-game-feel-guide/SKILL.md).
