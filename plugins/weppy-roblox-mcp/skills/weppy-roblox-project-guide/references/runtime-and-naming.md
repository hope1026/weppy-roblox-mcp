# Runtime roles and naming

Read neighbouring modules and their call sites together. Use familiar terminology from the project. When a role is new, choose a name that explains what its callers can ask it to do.

| Example module | Responsibility |
|---|---|
| CombatRuntime | Connect dependencies and start or stop combat for this Place. |
| DamageFormula | Compute damage from explicit inputs without changing instances. |
| DamageService | Validate and apply damage to authoritative server state. |
| ShopFeature | Bind client input and purchase-result events for the shop. |
| EnemyManager | Maintain and query the collection of active enemies. |

A small feature can fit in one module. Split computation from authoritative mutation when callers need to test or reuse it independently. Route startup through the game's existing entry point.

For a new definition, names such as SkillTable, skillId and onPurchaseCompleted distinguish a definition table, an identifier and an event receiver. Use a Luau type for a closed set of variants when code needs to branch on them. An underscore on an internal field or an EventOn prefix on receivers can fit an established convention; check the actual Luau callers before bringing Unity-style names into a game.
