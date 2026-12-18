# Player choices across genres

Separate the moment of action, the sequence the player repeats, and what changes across attempts. A player can grow more skilled with the same starting conditions. A game can also carry discoveries, relationships, equipment, or unlocks forward.

| Game direction | Decision in play | What a small playable sequence can show |
| --- | --- | --- |
| Racing | Brake early for a reliable exit or take the tighter line. | Repeat a corner and compare split times. If building a garage is central, spend the first prize on grip or acceleration and drive the corner again. |
| Casual puzzle | Use a piece now or leave space for a chain. | Let the player discover a rule, then apply it to a new arrangement. A finite puzzle can end when that insight solves the last board. |
| RPG | Equip a skill that breaks a guard or one that lets an ally act sooner. | Let the player unlock one option and face an encounter where it changes their tactics. In an exploration RPG the unlock might open an unfamiliar route instead. |
| Action | Dodge at the warning or wait to counter. | Make both outcomes readable. Replay the exchange to see what the player learns. Add persistent power only if it fits the intended challenge. |
| Short rounds with account growth | Aim at a gate for an immediate result. | Reset the round state, unlock a different ability, then give the player a reason to choose another gate on the next run. |
| Survival with a new build each run | Take a safe option now or complete a combination that needs one more level. | Offer different early abilities against the same wave. Check whether the later choice changes. Let an account unlock expand future options without deciding the run in advance. |
| Management simulation | Spend a limited budget on capacity or reliability. | Run a busy day and a quiet day. Watch whether the preferred investment changes with demand. |
| Tycoon | Expand a production line or automate a task. | Make the bottleneck visible in play. For a relaxed idle game, visible growth and collection may be enough without a complex market. |
| Competitive FPS | Take a team role based on the round objective. | Switch roles on the same map. Let account mastery and equipment collections persist while preserving the agreed match conditions. |
| Social or life simulation | Arrange a shared space for guests or finish a personal collection. | Invite a friend back to use something the player made. Self-expression can sustain play without a win condition. |
| Horror or exploration | Follow a familiar route or investigate an uncertain sound. | Return through a familiar room with new knowledge. A final discovery can end the experience without a replay reward. |

Use genre examples to propose trade-offs. If the creator wants exploration without time pressure, a choice between routes to different discoveries may fit better than a timer. If most resources arrive while one co-op partner is offline, design a moment where the returning player gets a meaningful decision.

When attempts feel identical, compare choices at the moment they appear. Can a late offer still help this build? Would changing strategy cost more than the remaining round allows? If one choice always wins, compare its alternatives in another situation before adding more options. If viable choices go unused, check visibility and the [cost of experimenting](rewards-and-economy.md#compare-progress-over-time).

Test the design question behind the first sequence. For a shortcut, watch whether players recognize the risk before entry and try a different line on their next attempt. A successful scripted traversal verifies access. Ask a player what made the risk worth taking to learn whether the design served its purpose.

## Build and review one scene

With the game chosen or delegated, make an early, reversible recommendation the creator can react to: the landmark seen from spawn, a silhouette that makes an actor recognizable, and a HUD element tied to the next decision. Explain the choice of authored geometry, generated or existing art, or native shapes in this scene. Carry any stated asset preferences forward. Ask only when an unresolved decision materially changes play.

Build the chosen art into that first trip. Put [UI artwork](../../weppy-roblox-game-presentation-guide/references/game-ui-patterns.md#choose-the-ui-art) on the control or choice the player uses and play the [effect artwork](../../weppy-roblox-game-feel-guide/references/studio-vfx.md#give-the-effect-its-image) when its action fires. Shape the [character and a nearby prop](../../weppy-roblox-game-presentation-guide/references/world-and-character-presentation.md#shape-for-the-gameplay-camera) through their outline, working parts and visible surfaces. Walk the route at normal camera distance before reusing the designs. Honor an explicitly requested blockout or image-free style.

Implement the first trip from spawn to a meaningful action. For an unfamiliar action, offer dismissible help at the point of use and retire it on the accepted action. For travel to a named destination, lead from the player's current position along the walkable route even on a straight approach. Keep ordinary objectives usable after skipping. Preserve deliberately unaided discovery.

For physical combat, build one exchange before duplicating actors. Pose the player or held tool on input, use its moving contact point or muzzle as the visible origin, and turn the casting pose toward a chosen auto-target or limit acquisition to the intended arc. If the target telegraphs a counterattack, show its preparation and recovery through a body change appropriate to it (for instance, compression and release for a soft creature). Follow the [model geometry and articulation advice](../../weppy-roblox-assets-guide/references/generated-assets.md#shape-and-articulate-a-model) and [action timing](../../weppy-roblox-game-feel-guide/references/game-feel-patterns.md#combat-impact) when building those pieces.

Watch that exchange at normal speed with ordinary input, including a miss where the rules allow one. Inspect the default spawn view and an action view with HUD. Check whether the first action can be found, whether the actor's body participates, and whether the effect and HUD tell the player what happened. Fix the specific miss and repeat the same action. Retain a comparable frame or short clip when it helps explain the result. Distinguish an observed play path, an observed visual cue, and first-time comprehension that would need another player.

## First visit

Start at the actual spawn and camera. How does a newcomer find a goal, try the game's unfamiliar action, and recognize success? Keep a tutorial-free puzzle's intended discovery. If a cue is missing, identify the specific hesitation and the smallest change worth trying. Include that help in a requested build, or recommend it in a review.

For a first visit that directs the player to a location, include [guidance from the player to the destination](../../weppy-roblox-game-presentation-guide/references/game-ui-patterns.md#guide-the-current-action) in the first playable sequence. For example, follow the mine tracks, enter the gate, then dismiss the fire hint on the first accepted shot. For an unfamiliar tool or control in a new game, default to a short contextual first-use sequence unless discovery is already taught by the scene or deliberately unguided. A permanent area label helps navigation but cannot remember a learned action. Bind guidance to the actual player state: first step visible at spawn, relevant input at the destination, retire on accepted use, and a reachable dismissal. Store learned or skipped state using the project's available player progress and check its scope on return.

For guided play, teach one action where it becomes useful. Advance when gameplay confirms the result (for example, the item is equipped). Read current state when entering each step so someone who acted early can continue. Give players a reachable Skip at entry and during guidance. Clear the cues and return input immediately. Remember completion or dismissal on later visits using the game's progress system. A Help entry can let players replay the instructions without replaying grants.

Give dismissal a recognizable verb and a usable input on the supported device. Share the same learned/dismissed state between the prompt, its world guidance and the next visit. Use the existing server-owned player profile where available. If it is a player's first saved preference, load and save it at the same ownership boundary. Make a real rejoin check with a test profile when that storage is available. State the limits of a session-only fallback. Hiding one label until its LocalScript restarts is only a session dismissal.

Keep starter essentials available on both paths. Skipping directions to the dock should leave the normal sailing-permit requirement in force. Use [world and UI cues](../../weppy-roblox-game-presentation-guide/references/game-ui-patterns.md#guide-the-current-action) for presentation and the [first-visit playtest](../../weppy-roblox-mcp-guide/references/playtest.md#first-visit-guidance) to check the paths.

[Roblox Creator Hub on core loops](https://create.roblox.com/docs/production/game-design/core-loops)

## Attack rhythm

Start with the creator's controls and what the player should decide between attacks. A single repeatable strike can reward spacing and timing even in fast action. Make its recovery flow into another strike or movement. Consider a chain when continuing versus disengaging adds a meaningful choice, such as trading a narrow opener for a wider finisher. Choose step count, input mode and reset conditions for that game.

Movement cancellation changes commitment and potentially damage per second. Recommend it when early repositioning serves play. Decide separately whether moving ends recovery and whether the next step remains available. Preserve existing rules during animation work. For different enemy roles, decide whether weight should change only the visible response or also displacement and ability to act. See [skill timing](../../weppy-roblox-project-guide/references/combat-skills.md#steps-and-actions).
