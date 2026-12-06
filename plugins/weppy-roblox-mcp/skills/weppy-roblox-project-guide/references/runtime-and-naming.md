# Runtime roles and naming

Read neighbouring modules and their call sites together. Use familiar terminology from the project. When a role is new, choose a name that explains what its callers can ask it to do.

| Example | What it owns |
|---|---|
| `GameplayRuntime.luau` | The lifetime of a match. It prepares dependencies, passes them to their callers and starts input or event listeners once their dependencies are ready. On shutdown it disconnects listeners before releasing what they use. A small game can do this in its existing entry script. |
| `EnemyManager.luau` | Membership of the active enemy collection. Callers register, find and remove enemies through one owner. If only the simulation uses the collection, keep it there. |
| `DamageService.luau` | The command to apply damage and the rules for changing HP. Put it on the server that decides combat outcomes. A client-side `AudioSettingsService` can own local volume commands and queries. |
| `DamageFormula.luau` | A calculation that returns damage from explicit inputs. The service can call it and apply the result. Extract the function when callers need it independently. |

Once the runtime has wired the modules, callers use them directly. For example, the combat simulation calls the damage service for a confirmed hit.

An individual projectile has its own position, velocity and lifetime. An Instance or Luau table can represent it. Projectiles of one kind share definition values such as initial speed. A module called `ProjectileSimulation` can advance all live projectiles each step.

Name input code for the lifetime it follows. The client entry script or runtime can start one `PlayerInput` for the local player. It can keep player-level bindings across respawns and route movement, basic attack and skill requests to the current character. On a character change, release bindings specific to the old character and clear held input. Use `CharacterInput` when each spawned character owns a fresh set of bindings. Keep existing movement controls where they already handle movement. Split out `CombatInput` if combat bindings start and stop independently.

Keep an established `Feature` or controller contract when extending a game. For a new module, a concrete name such as `PlayerInput` tells callers what starts and stops. Add files as independent callers, ownership or lifetimes warrant them.

For a new definition, names such as SkillTable, skillId and onPurchaseCompleted distinguish a definition table, an identifier and an event receiver. Use a Luau type for a closed set of variants when code needs to branch on them. An underscore on an internal field or an EventOn prefix on receivers can fit an established convention; check the actual Luau callers before bringing Unity-style names into a game.
