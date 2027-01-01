# Project layout

## Start a game

When the creator starts a project for a new game, offer to group its files in `weppy-project/` directly under the working folder. They can use the working folder itself or keep their usual layout. Offer this once, respect a skip and create only what they select. A first connection, an empty mirror or a new registration can all belong to an [existing game](#extend-an-existing-game).

For a requested layout comparison, explain the options and stop there. Follow [Project folders](../../weppy-roblox-mcp-guide/references/multi-studio-routing.md#project-folders) for creation or a requested transfer. In the integrated layout, these paths are relative to the chosen project folder.

```text
weppy.project.json           project settings only if the creator chooses to share
game-source/
  places/lobby/Lobby.rbxl    editable Place file
  places/lobby/scripts/      code for this Place
  shared/                    code used by multiple Places
  data/                      gameplay and balance data
asset-library/
  shared/                    shared originals and candidates
  places/lobby/              assets and presets for this Place
sync/                        Place mirrors managed by WEPPY when needed
```

Optional folders include `development/` for tools and fixtures, `staging/` and `production/` for selected settings and records, and `build/` for reproducible outputs. A folder name never assigns an environment or starts a build, upload or Sync.

### Git and staging

Keep the creator’s existing workflow. For a new project, offer one recommendation using what you already know about the team, update schedule and player data.

- **Solo prototype in one Place.** Start with Studio version history or local backups. A short movement experiment can wait for Git and staging until the first shared build.
- **Ongoing development.** Keep authored scripts, gameplay data and asset references in Git. Make small commits and test each change in Studio. If Studio owns the world, record its saved version alongside the commit. Keep secrets private. Preserve existing tracking rules and check mirrors for editable originals and pending changes before excluding anything.
- **Team or multi-Place releases.** Use short feature branches and review changes before merging. Test shared code in every affected Place. Tag the tested commit and record each published Place version so the team can restore a compatible set.

Even a small game may need staging before changing saves, purchases or travel. Recommend a separate private Roblox experience with test data and its own Place IDs. Places within one experience share data stores. For example, test a dungeon reward by returning to the village and rejoining with the reward intact. Check the production targets and recovery plan before release. A recommendation alone does not authorize creating a repository or publishing.

### Place scripts and gameplay data

For a Place with a local source, edit and save one `.rbxl` or `.rbxlx` in Studio. Keep a Roblox-only Place without a local source. Use the project's verified mappings to decide which Places and services receive each file. Folder names alone do not establish those mappings.

Put server behavior in `ServerScriptService`, client entry scripts in `StarterPlayer/StarterPlayerScripts`, and modules needed by both in `ReplicatedStorage`. Keep private resources and server-only definitions in server-only services.

For example, map a shared `game-source/data/QuestRewardTable.luau` to the intended server-only location in each Place. A gameplay table can contain one configuration or many records keyed by ID. Use a name like `SkillTable.luau` for skill values, and `StarterSkillListTable.luau` when the selection or order of skills is itself edited.

### Keep upload sources and Studio presets

Use the [Asset Library](../../weppy-roblox-assets-guide/references/asset-library.md#library-scope) to distinguish a stored candidate from a version chosen for a game. A shared boss recording can have a Roblox audio ID while each Place keeps a `.rbxm` sound preset with its own volume and looping settings. Keep boss health in a data module and the code that starts the fight in a server script. Reuse a verified ID when possible. When replacing it, update the source record and the intended presets together. Storing a file or choosing a version grants no Roblox permissions.

## Add a second Place in Studio

Follow the game's existing layout for the new Place. Reuse its [Studio window](../../weppy-roblox-mcp-guide/references/multi-studio-routing.md) or open that Place if needed. A shop and its spawn point can belong to the village alone. Keep one authoring definition for a reward used by the village and battle Place. Apply the revision through the project's existing sharing workflow and check it in each Place that consumes it.

## Extend an existing game

Trace a similar feature from its authoring location through its caller to the runtime. For example, to add a shop to a game with an inventory, find where the inventory registers item definitions, handles purchases on the server and binds its UI on the client. Follow the names and service boundaries already in use.

Edit the source the project already uses. For a Studio-owned game, work in the intended Place. For an existing Rojo game, edit the files mapped by its project configuration and use the established build or serve command.

## Work with a selected Sync workflow

Use the [Sync guide](../../weppy-roblox-sync-guide/SKILL.md) when the creator requests synchronization or the resource being edited already has an active mirror. Check the intended Place, mirror and effective direction for that resource. With Local Code, Studio World, edit existing script bodies locally and create or move instances in Studio. Creating a module from the mirror also needs a policy and capability that permit local structure changes. In Bidirectional Review, pick one writer for the same resource and reconcile before switching.
