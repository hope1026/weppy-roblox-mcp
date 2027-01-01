---
name: weppy-roblox-project-guide
description: Use for Roblox technical direction, architecture, reliability, multiplayer state, networking, saves, performance and scaling. Also use when starting or extending a game, choosing a project folder layout, placing Luau modules, modeling groups or abilities, editing gameplay data, sharing code across Places or choosing how to author UI.
---

# WEPPY Roblox Project Guide

For technical decisions or failures involving shared state, networking, saves, performance or scale, read [technical direction](references/technical-direction.md) before recommending or implementing a change. Give the creator the decision, the tradeoff that matters in play and a way to verify it in their language. For a specified edit, follow its existing owner directly.

For advice based on supplied code or measurements, read those sources directly and stop at advice. Skip Studio discovery and connection checks. Explain what a live measurement could establish. Use the Studio workflow when the task calls for live inspection or Studio changes.

For a bug fix, read [QA direction](../weppy-roblox-mcp-guide/references/qa-direction.md#reproduce-and-protect-the-fix) before editing the behavior. Use the available runner to reproduce the defect, then verify the fix and an adjacent case. Respect a request for tests only.

For an existing game, read its project instructions, one comparable feature and a caller before choosing where a change belongs. A working Studio game connecting to WEPPY for the first time is an existing game. An empty sync folder can belong to an established project.

For a new game, first read [game direction](../weppy-roblox-game-design-guide/references/game-direction.md), including when the creator delegates the build. If the kind of game is still open, [choose the game before building](../weppy-roblox-game-design-guide/SKILL.md#choose-the-game-before-building) before setting up the project. Once chosen or delegated, carry the agreed player decision into [the first playable scene](../weppy-roblox-game-design-guide/references/playable-loops.md#build-and-review-one-scene). A narrow implementation change can go straight to its existing owner.

Once the first playable feature is clear, briefly recommend a [Git workflow and staging plan](references/project-layout.md#git-and-staging) that fits the team and the risk to players. Explain the main reason and continue with the agreed work.

Offer a [project layout](references/project-layout.md#start-a-game) only when creating a project for a new game or when the creator asks for layout advice, reorganization or a move. Keep existing games in place, including on first registration. For current paths or a requested transfer, follow [Project folders](../weppy-roblox-mcp-guide/references/multi-studio-routing.md#project-folders).

When the build includes a new HUD, use the [UI art choice](../weppy-roblox-game-presentation-guide/references/game-ui-patterns.md#choose-the-ui-art) while planning the first scene.

For a playable build, put visible production choices into the first implementation. Make the actor's changing feature independent of its root, give the player a readable action tied to the moving origin, and wire [first-use and skip](../weppy-roblox-game-design-guide/references/first-use-implementation.md) through the real input and profile paths. For the final evidence, keep the view where those choices can be judged (for combat, a normal player view during an exchange as well as any village overview). If you discover that one of them only works in the design description, fix it in the authoring source and replay the affected moment.

Before writing code that depends on engine-generated objects, check the Roblox API and the settings that influence their class or properties. For player avatar joints, distinguish engine-generated R15 characters from rigs authored by the game. Use `query_instances.class_info` with `usageContext: "player_avatar_joints"` to see which properties are readable or writable and how [Avatar Joint Upgrade](https://devforum.roblox.com/t/avatar-joint-upgrade-aju-phase-2-rollout-updated-migration-recommendations/4656414) affects joint lookup. Use `manage_scripts.validate` with the same context for guidance alongside the syntax check. If the chosen Place's effective setup is uncertain, inspect the actual spawned objects in a structured Play session.

Identify where the team authors the affected data. With Studio as the source, edit the intended Place. With separate Git sources, use the project's existing assembly or deployment procedure. WEPPY Sync is opt-in. Consult the [Sync guide](../weppy-roblox-sync-guide/SKILL.md) when the creator asks for synchronization or the affected resource is already synced. In that case, check the effective direction for both script text and structure and use one writer per resource.

For example, a project can author code, gameplay data and upload sources in Git and edit its world in Studio. A Git commit records the source revision. Updating a local Place file updates that file on disk. To bring code into the open Place, follow the project's workflow and verify the change in the Edit window. Saving the Place preserves the edited copy at the chosen destination. Publishing makes that version available on Roblox. A project may keep a separate `.rbxl` with journey or multiplayer test scripts for repeatable checks.

- For a first Place or a new feature, read [Project layout](references/project-layout.md). To extend a Studio game across Places, follow [Add a second Place in Studio](references/project-layout.md#add-a-second-place-in-studio).
- For a new UI, a change to how a screen is built, assets needed at startup, or a loading problem, read [UI authoring and loading](references/ui-authoring-and-loading.md).
- For stutters, server slowdown, rising memory, excessive replication or [many copies of the same content](references/performance.md#compare-the-cost-of-repeated-content), read [Game performance](references/performance.md).
- For a streaming boundary or collision change, follow [the streaming round trip](references/performance.md#check-streaming-on-a-round-trip) or [collision geometry audit](references/performance.md#audit-collision-geometry).
- For character selection, player groups, team assignment or ally and enemy checks, read [Squads, parties, teams and factions](references/groups-and-affiliations.md).
- For attacks or abilities that apply gameplay effects such as healing or shielding, read [Skills and gameplay effects](references/combat-skills.md). Use its sections on timing, reactions and prediction only as needed. For new visible actions, follow [motion and weight](../weppy-roblox-game-feel-guide/references/game-feel-patterns.md#motion-and-weight).
- To choose a module owner, lifetime or name, read [Runtime roles and naming](references/runtime-and-naming.md).
- For reward values, item definitions, or gameplay tuning, read [Content design](references/content-design.md).

Keep the change proportional to the request. When one value controls the requested result, edit it at its definition and verify its existing consumer.

When the rule itself is undecided, use the [game design guide](../weppy-roblox-game-design-guide/SKILL.md) to work out what earns a reward and how spending it affects future play.

## Check the design against the project

Follow the chosen interaction through [technical direction](references/technical-direction.md) and give [QA](../weppy-roblox-mcp-guide/references/playtest.md#test-a-design-decision) the expected result at the boundary that could break it. For example, check whether a party member reconnecting after a win sees the same unlock exactly once.
