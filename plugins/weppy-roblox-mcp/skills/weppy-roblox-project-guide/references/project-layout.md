# Project layout

## Extend an existing game

Trace a similar feature from its authoring location through its caller to the runtime. For example, to add a shop to a game with an inventory, find where the inventory registers item definitions, handles purchases on the server and binds its UI on the client. Follow the names and service boundaries already in use.

An existing WEPPY project may have Sync switched off or a custom workflow saved. Check the connected Place and current policy when sync matters. When adopting WEPPY with an existing Studio or Git project, identify the editable source before creating a local mirror. If a mirror is needed, the user starts Sync in the Studio plugin in Edit mode. First use with no saved settings starts with Sync off, start-on-connect off and Studio First. Git-owned sources, a generated staging directory and a WEPPY mirror can contain the same script for different reasons. Edit the authoring source and follow the project's established direction of delivery.

With Local Code, Studio World, edit existing script bodies locally and create or move instances in Studio. Creating a module from the mirror also needs a policy and capability that permit local structure changes. In Bidirectional Review, pick one writer for the same resource and reconcile before switching. See the [Sync guide](../../weppy-roblox-sync-guide/SKILL.md) for current capabilities and application modes.

## Start a game

For a single Place, start with the first playable feature. Server-owned behaviour fits under ServerScriptService, client entry scripts under StarterPlayerScripts, and code required by both sides under ReplicatedStorage. Put private assets and server-only definitions in server-only services. A shared code location also makes its contents available to the client.

If several Places will share an authoring repository, one possible source layout is:

```text
game/scripts/explorer/       shared source tree, partitioned by Roblox service
game/content/explorer/       reusable authored content, partitioned by service
game/places/<place-key>/     that Place's setup, overrides and entry configuration
tests/                       development-only checks
```

For example, a server-owned reward schedule is authored in `game/content/explorer/ServerStorage/QuestRewards/` even if the definition is represented by a ModuleScript. Its server-side grant code belongs under `game/scripts/explorer/ServerScriptService/`. A Place configuration selects the reward by ID.

Create directories as their contents become necessary. When adding the second Place, point its assembly at the same shared sources and supply its own configuration. Place-specific ambience and spawn points belong with that Place. Keep one authoring definition for shared rewards even when the build produces a runtime copy in each Place. These example directories are project-owned; WEPPY separately maintains each Place's mirror under its resolved project sync root. Reuse the existing build method or choose a sharing mechanism that fits the requested deployment.
