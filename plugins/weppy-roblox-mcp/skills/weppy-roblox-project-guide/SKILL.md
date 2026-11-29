---
name: weppy-roblox-project-guide
description: Use when starting or extending a Roblox game, placing a new feature or ModuleScript, editing a gameplay table, or sharing game code across Places. Identify the game's authoring source and follow its Luau and content conventions.
---

# WEPPY Roblox Project Guide

For an existing game, read its project instructions, one comparable feature and a caller before choosing where a change belongs. A working Studio game connecting to WEPPY for the first time is an existing game. An empty sync folder can belong to an established project.

Identify where the team authors the affected data. With Studio as the source, edit the intended Place. With separate Git sources, use the project's existing assembly or deployment procedure. With active WEPPY Sync, check the effective direction of both script text and structure before choosing a writer. A new module requires an instance creation as well as source text. Use one writer per resource for this task. The [Sync guide](../weppy-roblox-sync-guide/SKILL.md) covers status, first sync, directions, pending changes and conflicts.

- For a first Place, a new feature, or a second Place, read [Project layout](references/project-layout.md).
- For a new module, type or event handler, read [Runtime roles and naming](references/runtime-and-naming.md).
- For reward values, item definitions, or gameplay tuning, read [Content design](references/content-design.md).

Keep the change proportional to the request. When one value controls the requested result, edit it at its definition and verify its existing consumer.
