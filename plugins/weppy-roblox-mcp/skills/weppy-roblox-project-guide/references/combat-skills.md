# Skills and gameplay effects

Follow the project's existing names and trace a comparable ability from input or AI to its outcome. Use a skill system for combat actions or abilities that apply gameplay effects. Collection, purchases and production belong to their respective systems. A purchase sound or animation can run when the transaction succeeds.

A basic attack, heal or shield can share the same steps: request use, validate the action, then apply its effect. A heal can update an eligible target directly. Use hit detection, projectiles, [group or faction rules](groups-and-affiliations.md) and match state only when the ability depends on them.

A row in `SkillTable` can define a cooldown duration and when to perform an action. Keep the next ready time on the character if each character has its own cooldown. If charges belong to a tool, keep them on that tool. Track a current cast when a later action needs to resume or cancel it. Keep simple actions in the skill row and extract shared definitions when several casts or impacts use them.

| | Melee basic attack | Splitting shell |
|---|---|---|
| Definition values | Swing timing, forward arc, damage multiplier | Launch timing, shell type, blast radius, fragment count |
| On cast | At the swing time, check the arc and resolve a hit for each eligible target. | At the launch time, spawn the shell. The combat simulation owns its flight after the cast ends. |
| Follow-up | The attack ends after resolving the swing. | At the impact point, resolve the blast and spawn fragments. Fragments inherit the original attacker for damage and kill credit. |

Player input requests a basic attack or equipped slot. The server checks the controlled character, resolves the skill and validates the action and cooldown. AI can request a cast through the same character logic. In this example, cancelling before launch removes the pending action. After launch, the shell continues independently.

A cast timing or projectile event determines **when** to act. A skill action such as `ResolveAreaHits` or `SpawnProjectile` describes **what** to do. An impact on empty ground can spawn fragments with zero hits. Each confirmed hit identifies a target for the damage service, which computes damage and applies shields or HP changes. Handle arrival or expiry separately when either has its own follow-up. Match animation, sound and effects to cast, launch, impact or confirmed hit according to what the player should perceive.

For a player-fired energy orb, input requests the equipped skill. The server checks the character's equipped slot, combat state and cooldown. Once launched, the projectile follows its own path and the server resolves collisions during flight. For an instant-hit skill, the server resolves contact at firing time, even when a visible tracer takes time to fade. In both cases the server commits HP and status changes. If the shooter predicts contact, correlate the server result with the shooter, cast and target so the client can show any missing hit. See [Combat impact](../../weppy-roblox-game-feel-guide/references/game-feel-patterns.md#combat-impact) for the launch and contact cues.
