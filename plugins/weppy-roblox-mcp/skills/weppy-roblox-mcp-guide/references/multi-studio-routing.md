# Multi-Studio Routing Reference

Choose one connected Studio before editing or inspecting a Place, running a playtest, capturing screenshots or sending a batch. Project folder queries work without selecting a Studio.

## Project folders

Keep existing games where they are, including on first registration, Sync import, reconnection or discovery of shared settings. Omit `storage` from `manage_project.create_project` for an existing game. Offer [folder options](../../weppy-roblox-project-guide/references/project-layout.md#start-a-game) once when starting a project for a new game or when the creator specifically asks about organizing or moving files. For a path question, explain the current location and stop there.

- **Find a location.** Use `manage_settings.get_workspace` and `manage_project.list`. Distinguish the working folder from `location.projectFolder`, the verified Sync location, library, history and recovery folders. Check [the actual mirror](../../weppy-roblox-sync-guide/references/sync-workflow.md#multi-place) before editing. If settings conflict or a location is unverified, explain the reason and hold affected writes. Never infer ownership from a directory name.
- **Create a new game project.** If the creator selects the integrated layout and an empty destination, call `manage_project.create_project` with a name and `storage` such as `{"layout":"integrated","location":"child","folders":["game-source","asset-library"]}`. Use `child` for `weppy-project/` or `current` for the working folder itself. Include only selected folders. Let WEPPY create `sync/` when needed. Sharing and environments are separate choices.
- **Switch working folders.** For a requested switch to a registered project, use `manage_settings.preview_workspace_change` with its `projectKey`. Use `manage_settings.request_workspace_change` with the reviewed `planId` and a stable `requestId` only for an authorized switch. This leaves the old files in place.

### Compare or transfer existing files

1. For an explicitly requested comparison or transfer, use `manage_project.preview_storage` with `projectKey` and the current `revision`. Choose `mode: "mirror"` for just the verified previous mirror or `mode: "integrated"` with `location: "child"` or `"current"` for the project layout. Leave `movePlaceFiles` off unless the creator explicitly includes editable Place files in a transfer to `child`. Those documents must be closed and their identities verified.
2. Summarize `storagePlan` with the source, destination, files to copy or preserve, sharing changes, tracked files and blockers. **Stop here for a comparison.** If `canApply` is false, explain what is blocking the transfer. Preserve both locations and pending work. Never move files manually or force active sessions to stop.
3. For an explicitly requested transfer, use `manage_project.apply_storage` with the same project, mode, options and revision, the unexpired `planId` and a stable `requestId`. Check `manage_project.request_status` in the same session before any retry. Recheck paths after completion. If the plan expires or its inputs change, compare again before applying.

## Optional projects and environments

Keep existing workflows working without registration. If the creator wants named targets, use `manage_project` outside batches. Start with `list`, check the connected client IDs, and use the latest revision for each edit. Register one target at a time, reporting successful and pending targets separately.

1. Follow [Project folders](#project-folders) when registering a game. Use `manage_project.add_target` with projectKey, placeKey, type (`local` or `roblox`) and the exact clientId for a connected Studio. A missing logical Place can be created during registration.
2. Leave environmentId unset unless requested. Recommend separating development and live changes when relevant. A file can be a release target and a published experience can be used for development. Never infer an environment from the storage type. Adding an environment does not isolate data or asset permissions.
3. Use `create_environment` and `update_target` to assign only the chosen targets. Set `purpose` to the intended use. Keep each environment’s changes within the requested targets. Set environmentId to null to remove an assignment. Use `share_project` only if the creator wants to write portable configuration to the repository. Local files inside the project use a relative path in weppy.project.json. External files require a private binding on each computer. Verify the connected Studio before writing.
4. Use `resolve_target` or `validate_target` before editing. Supply `projectTarget` on supported tools, for example `{"projectKey":"sample","placeKey":"lobby","environmentId":null,"type":"local"}`. Null selects unassigned targets only. Omission searches all environments. All selectors must agree. A batch and its nested projectTarget conditions must identify one Studio.
5. Include a stable `requestId` in `projectTarget` for supported writes. Use `manage_project.request_status` with the original ID to verify the result before a retry. No project-edit approval is needed. Keep the same project and document through verification. Wait for Edit confirmation before starting Play.

## Recover an interrupted change

Use [Sync recovery](../../weppy-roblox-sync-guide/references/sync-workflow.md#recover-a-failed-transfer) when the requested edit stalls. Recheck pending transfers, connections and file identity before writing. Continue independent placements. Report the file, Studio Edit, saved Place, Git and publication outcomes separately. When two edits conflict and the requested outcome is unclear, preserve both versions and ask which change to keep.

## Prepare another environment

For a requested Staging or Production candidate, call `manage_project.validate_environment` with `projectKey`, `revision`, `fromEnvironmentId`, `toEnvironmentId` and explicit `targets` mapping a `sourceTargetId` to a `destinationTargetId` for each Place. Use `null` for an unassigned source environment. A check-only request ends here. Report unverified inputs or missing inspection support.

Use `manage_project.prepare_environment` with the same scope, current `planId`, selected ready `itemIds` and stable `requestId` to create separate copies. Verify the outputs, excluded test controls, settings, unresolved warnings and hashes. Preserve development files and mappings. Candidate preparation never publishes the game.

## Optional game sources

Keep the creator’s folder layout. Each Place that uses a local source has one editable Place file. Keep settings private unless the creator chooses to share one version 2 `weppy.project.json`. Resolve internal paths relative to the project folder. External paths stay private even inside the same Git repository. Preserve unreadable or conflicting settings. Review actual files and consumers on the first connection or when expanding scope.

Use `manage_sources.preview` with project key, revision and an optional kind of `script`, `asset` or `feature`. Review the current targets, permitted actions and item IDs. For changes, use `planId`, `itemIds` and a stable `requestId`. When editing a connected local script through `manage_sync.write_file`, include `sourceIntent` with `mode`, `planId` and `itemIds`. For a shared source, confirm all affected placements. A change just for one Place needs a separate file. Do not create a second copy in the Sync folder.

Keep Sync Off when only a single transfer is requested. Follow the Sync guide for `manage_sync.preview_once` and `manage_sync.sync_once`. Observe the result for each target and distinguish Studio Edit, file contents, a saved Place, a Git commit and a published version. A shared library snapshot establishes no Roblox permissions. `check_publish` reports the evidence it can read and never publishes. Keep working `WeppyTestAdapters` and existing external test registrations. Sharing an external JSON definition is optional and does not run a test. External Luau execution is unavailable.

## Existing Studio selectors

Selector precedence is `clientId > targetAlias > placeId`.

- Use `clientId` when the exact plugin client is known.
- Use `targetAlias` when the user or Dashboard identifies a read-only Studio ID such as `studio-1`.
- Use `placeId` only when one active client for that Place is sufficient. If more than one active client matches, select a more specific selector.
- If an explicit selector has no active match or lower-priority selectors disagree with the selected client, report the routing failure. Do not silently fall back to another Studio.
- When a request returns `sentToStudio=false`, check `system_info` with `action="connection"` and find the intended window in `pluginClients` before resubmitting. After a timeout, check the outcome first because the command may already have run.
- Keep the same selector on readback and verification calls. For a playtest, pin the selected window through Stop. Never retry Stop on another Studio.
- `batch_execute` accepts clientId, targetAlias and placeId only at the top level. For those three keys, nested command selectors are invalid. Nested projectTarget conditions may only narrow the batch.
- For `manage_assets` Asset Library round-trip actions, `placeId` identifies the storage scope rather than the Studio route. Use `clientId` to choose the exact Studio for those calls.

When the user did not choose among multiple plausible targets, ask which Studio to use before mutating it.
