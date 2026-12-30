# Project layout

## Start a game

Start with the first playable feature. Recommend this layout for a new project and create directories as files need them. A creator's chosen layout and authoring workflow take priority.

```text
game/
  scripts/                   code used by the game
  assets/                    uploaded source files and Roblox asset IDs
  contents/                  gameplay data, including balance and progression
  places/                    Place setup and Studio presets
dev/
  scripts/                   experimental code
  assets/                    editable originals, drafts and upload candidates
  contents/                  design sheets and playtest variants
  places/                    draft models, effects, sounds and environments
tests/
  fixtures/                  files loaded by repeatable tests
```

### Git and staging

Keep the creator’s existing workflow. For a new project, offer one recommendation using what you already know about the team, update schedule and player data.

- **Solo prototype in one Place.** Start with Studio version history or local backups. A short movement experiment can wait for Git and staging until the first shared build.
- **Ongoing development.** Keep authored scripts, gameplay data and asset references in Git. Make small commits and test each change in Studio. If Studio owns the world, record its saved version alongside the commit. Give each resource one writer and keep secrets and generated mirrors out of Git.
- **Team or multi-Place releases.** Use short feature branches and review changes before merging. Test shared code in every affected Place. Tag the tested commit and record each published Place version so the team can restore a compatible set.

Even a small game may need staging before changing saves, purchases or travel. Recommend a separate private Roblox experience with test data and its own Place IDs. Places within one experience share data stores. For example, test a dungeon reward by returning to the village and rejoining with the reward intact. Check the production targets and recovery plan before release. A recommendation alone does not authorize creating a repository or publishing.

### Place scripts and gameplay data

Use the same scope and service paths under `scripts/` and `contents/` in both roots:

- `shared/explorer/<service>/` for files that multiple Places use from a single source.
- `places/<place-key>/explorer/<service>/` for files used by one Place. Keep its key consistent with `game/places/<place-key>/`.

Put server behavior in `ServerScriptService`, client entry scripts in `StarterPlayer/StarterPlayerScripts`, and modules needed by both in `ReplicatedStorage`. Keep private resources and server-only definitions in server-only services.

For example, a server-side reward schedule belongs in `game/contents/shared/explorer/ServerStorage/QuestRewardTable.luau`. The code that grants the reward belongs under `game/scripts/shared/explorer/ServerScriptService/`. A gameplay table can contain one configuration or many records keyed by ID. Use a name like `SkillTable.luau` for skill values, and `StarterSkillListTable.luau` when the selection or order of skills is itself edited.

### Keep upload sources and Studio presets

Group uploaded resources by kind and stable asset key under `game/assets/<kind>/<asset-key>/`, for example `images/BossIcon/`, `decals/DungeonSign/` or `audio/BossIntro/`. Keep the uploaded source file in that directory and record its Roblox asset ID in a file alongside it, such as `game/assets/audio/BossIntro/asset.json`. Use the same kind and key under `dev/assets/` for the editable original, drafts and the file prepared for upload. The [Asset Library guide](../../weppy-roblox-assets-guide/SKILL.md) covers uploading and checking the returned ID.

Put Studio objects assembled for a Place under `game/places/<place-key>/explorer/<service>/`. Use the corresponding path under `dev/places/` for drafts. For example:

| File | Location |
| --- | --- |
| Uploaded boss intro recording and its audio asset ID | `game/assets/audio/BossIntro/` |
| Sound preset with that ID, volume and looping settings | `game/places/dungeon/explorer/SoundService/BossIntroSound.rbxm` |
| Dungeon backdrop saved as a Studio model | `game/places/dungeon/explorer/Workspace/Environment/DungeonHall.rbxm` |
| Boss health, encounter rules and model reference | `game/contents/places/dungeon/explorer/ServerStorage/BossTable.luau` |
| Code that reads the table and spawns the boss | `game/scripts/places/dungeon/explorer/ServerScriptService/SpawnBoss.server.luau` |

When replacing an uploaded asset with a new ID, update the asset record and the presets or other consumers that should use it. Keep a playtest balance variant under `dev/contents/`. Put files that repeatable tests load under `tests/fixtures/`.

### Apply the layout to Studio

Create the first Place in Studio or reuse its open window and save the editable Place. If Studio owns an environment or preset, edit it in that Place. For a project with a separate assembly workflow, a `game/places/<place-key>/place.json` can record its target Place ID and assembly settings. Use that workflow to apply scripts, gameplay data and Place presets. Studio objects refer to uploaded resources by asset ID, and `game/assets/` keeps the upload sources and IDs. Creating these folders does not upload assets or apply files to Studio. WEPPY Sync keeps its own Place mirrors. Use Rojo for a new game when the creator requests that workflow.

## Add a second Place in Studio

Give the new Place its own setup and entry configuration under `game/places/<place-key>/`. Create or open the intended Place in Studio. Select its [Studio window](../../weppy-roblox-mcp-guide/references/multi-studio-routing.md) before editing. A shop and its spawn point can belong to the village alone. Keep one authoring definition for a reward used by the village and battle Place. Apply the revision through the project's existing sharing workflow and check it in each Place that consumes it.

## Extend an existing game

Trace a similar feature from its authoring location through its caller to the runtime. For example, to add a shop to a game with an inventory, find where the inventory registers item definitions, handles purchases on the server and binds its UI on the client. Follow the names and service boundaries already in use.

Edit the source the project already uses. For a Studio-owned game, work in the intended Place. For an existing Rojo game, edit the files mapped by its project configuration and use the established build or serve command.

## Work with a selected Sync workflow

Use the [Sync guide](../../weppy-roblox-sync-guide/SKILL.md) when the creator requests synchronization or the resource being edited already has an active mirror. Check the intended Place, mirror and effective direction for that resource. With Local Code, Studio World, edit existing script bodies locally and create or move instances in Studio. Creating a module from the mirror also needs a policy and capability that permit local structure changes. In Bidirectional Review, pick one writer for the same resource and reconcile before switching.
