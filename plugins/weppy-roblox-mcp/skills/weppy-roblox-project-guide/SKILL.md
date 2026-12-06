---
name: weppy-roblox-project-guide
description: Use when starting or extending a Roblox game, placing a feature or ModuleScript, modeling squads and affiliations, implementing skills, editing gameplay data, sharing code across Places, choosing how to author UI, or diagnosing performance or improving load times. Follow the game's authoring source and conventions.
---

# WEPPY Roblox Project Guide

For an existing game, read its project instructions, one comparable feature and a caller before choosing where a change belongs. A working Studio game connecting to WEPPY for the first time is an existing game. An empty sync folder can belong to an established project.

If the kind of game is still open, [choose the game before building](../weppy-roblox-game-design-guide/SKILL.md#choose-the-game-before-building) before setting up the project. Once the creator has chosen or delegated that decision, use [the first playable scene](../weppy-roblox-game-design-guide/references/playable-loops.md#build-and-review-one-scene) alongside project layout. A narrow implementation change can go straight to its existing owner.

For a new game, start with the [recommended project layout](references/project-layout.md#start-a-game). Use matching `game/` and `dev/` folders for scripts, upload sources, gameplay data and Place presets. Create or reuse the intended Studio Place. Existing games keep their established authoring sources, including Rojo projects with a build workflow.

When the build includes a new HUD, use the [UI art choice](../weppy-roblox-game-presentation-guide/references/game-ui-patterns.md#choose-the-ui-art) while planning the first scene.

For a playable build, put visible production choices into the first implementation. Make the actor's changing feature independent of its root, give the player a readable action tied to the moving origin, and wire [first-use and skip](../weppy-roblox-game-design-guide/references/first-use-implementation.md) through the real input and profile paths. For the final evidence, keep the view where those choices can be judged (for combat, a normal player view during an exchange as well as any village overview). If you discover that one of them only works in the design description, fix it in the authoring source and replay the affected moment.

Before writing code that depends on engine-generated objects, check the Roblox API and the settings that influence their class or properties. For player avatar joints, distinguish engine-generated R15 characters from rigs authored by the game. Use `query_instances.class_info` with `usageContext: "player_avatar_joints"` to see which properties are readable or writable and how [Avatar Joint Upgrade](https://devforum.roblox.com/t/avatar-joint-upgrade-aju-phase-2-rollout-updated-migration-recommendations/4656414) affects joint lookup. Use `manage_scripts.validate` with the same context for guidance alongside the syntax check. If the chosen Place's effective setup is uncertain, inspect the actual spawned objects in a structured Play session.

Identify where the team authors the affected data. With Studio as the source, edit the intended Place. With separate Git sources, use the project's existing assembly or deployment procedure. WEPPY Sync is opt-in. Consult the [Sync guide](../weppy-roblox-sync-guide/SKILL.md) when the creator asks for synchronization or the affected resource is already synced. In that case, check the effective direction for both script text and structure and use one writer per resource.

For example, a project can author code, gameplay data and upload sources in Git and edit its world in Studio. A Git commit records the source revision. Updating a local Place file updates that file on disk. To bring code into the open Place, follow the project's workflow and verify the change in the Edit window. Saving the Place preserves the edited copy at the chosen destination. Publishing makes that version available on Roblox. A project may keep a separate `.rbxl` with journey or multiplayer test scripts for repeatable checks.

- For a first Place or a new feature, read [Project layout](references/project-layout.md). To extend a Studio game across Places, follow [Add a second Place in Studio](references/project-layout.md#add-a-second-place-in-studio).
- For a new UI, a change to how a screen is built, assets needed at startup, or a loading problem, read [UI authoring and loading](references/ui-authoring-and-loading.md).
- For stutters, server slowdown, rising memory or excessive replication, read [Game performance](references/performance.md).
- For character selection, player groups, team assignment or ally and enemy checks, read [Squads, parties, teams and factions](references/groups-and-affiliations.md).
- For attacks or abilities that apply gameplay effects such as healing or shielding, read [Skills and gameplay effects](references/combat-skills.md).
- To choose a module owner, lifetime or name, read [Runtime roles and naming](references/runtime-and-naming.md).
- For reward values, item definitions, or gameplay tuning, read [Content design](references/content-design.md).

Keep the change proportional to the request. When one value controls the requested result, edit it at its definition and verify its existing consumer.

When the rule itself is undecided, use the [game design guide](../weppy-roblox-game-design-guide/SKILL.md) to work out what earns a reward and how spending it affects future play.
