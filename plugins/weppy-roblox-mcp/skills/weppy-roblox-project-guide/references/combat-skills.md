# Skills and gameplay effects

Follow the project's existing names and trace a comparable ability from input or AI to its outcome. For combat actions or abilities that apply gameplay effects, reuse the existing skill system or start with a single action and its settings. Collection, purchases and production belong to their respective systems. A purchase sound or animation can run when the transaction succeeds.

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

## Steps and actions

**Start small.** Keep a single repeatable strike simple. Follow the game's [attack rhythm](../../weppy-roblox-game-design-guide/references/playable-loops.md#attack-rhythm) and use the same terms in design and code. Split definitions when reuse, independent tuning or planned expansion warrants it. Several weapons might share a motion but use different targeting, impact effects or reactions. Keep current step, next action and ready times with their runtime owner.

**Example chain.** One sword skill can link Sweep, RisingCut and Spin. Each step selects a motion and schedules one or more actions. An instant strike checks targets at contact, a projectile starts independent flight at launch, and a shield can apply once after startup without any motion. When a long frame crosses several scheduled times, process each due action once in order, rechecking cancellation. Clear unexecuted work on interruption or round end.

**If cancellation is allowed**, distinguish startup before the action, recovery restricting the next action, the window for continuing a chain and the skill cooldown. Define what advances the step. For example, cancel before contact to discard the pending strike and retry that step. Moving after contact might end recovery while preserving the chain until expiry. Validate the movement and cast on the server, consume that cancellation once and update actual eligibility. Stopping the animation alone leaves the next hit just as late.

For capped targets, define eligibility, whether the primary counts and how ties break. With prediction, share the selection rule. One option is primary first, then distance, then stable target ID for equal distances. The server checks the actual candidates.

## Reactions and defeat

Keep visible impact separate from displacement and loss of control. When attacks and enemies vary independently, consider matching the attack's requested reactions and ImpactLevel against a target profile selected by ReactionProfileId. These names and thresholds are examples. Damage need not determine impact strength.

For example, check Knockback (movement), HitStun (action lock) and Knockdown (fall) independently against resistance or immunity. Apply distance scaling only to allowed movement and schedule GetUp only after a fall. A heavy enemy might slide without falling. An anchored boss can signal contact without either. Neither requires [hitstop](../../weppy-roblox-game-feel-guide/references/game-feel-patterns.md#combat-impact).

Commit each defeat and its rewards once on the server, independent of animation completion. Remove defeated actors from ordinary live targeting and AI as the rules require. If a finisher should still connect, a cosmetic model can wait in PendingDeath. Limit AdditionalHit to the intended sequence with no further damage or credit. Finish with a normal or launched death (NormalDeath or LaunchDeath). Clean up on expiry, cancellation and round end too.

## Prediction and confirmation

If predicting hits, match the attacker, cast, action or strike index and target so repeated hits on one victim stay distinct. Show missing confirmed cues once. On rejection, discard provisional feedback and reconcile step, cooldown and pending actions with the accepted state. Never replay damage, sound or displacement on duplicate delivery.

In a private encounter, a local visual offset can make knockback feel immediate if it leaves authoritative targeting intact. For a shared enemy, have the server resolve movement and reconcile participant views to that position. Check with multiple participants before claiming agreement.
