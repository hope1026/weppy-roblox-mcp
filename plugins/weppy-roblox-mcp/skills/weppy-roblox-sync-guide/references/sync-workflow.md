# Sync Workflow Reference

Each Studio script has one editable local file. Follow its verified source rule in `game-source/` or the creator’s chosen folder. Unmapped scripts stay in the [verified Place mirror](#multi-place) with hierarchy, properties, values and pending changes. Preserve the creator’s layout. Never treat the entire mirror as disposable cache.

## Lifecycle

1. Check the active document and selected connection. Confirm its environment independently of whether it is a local file or a Roblox Place. For Pro, inspect `manage_sync.status_current_place` and `manage_sync.policy`. For registered files, compare with `manage_sources.preview` using the current project key, revision and `kind: "script"`.
2. For continuous Sync, read the plugin’s active `scriptSource` direction and apply mode. Registered rules can inherit or narrow that direction. A missing, ambiguous or blocked source requires review. Never substitute another folder, a duplicate file, or a different Studio.
3. Use a single writer. For Studio → local, edit Studio and keep local files read-only. For local → Studio, edit the single verified file. With two-way Sync, reconcile both versions before switching sides. Let Sync handle transfer. Check the resulting Edit and file separately.
4. Use **Sync → Changes and conflicts** for registered code, including the current version before applying or restoring an item. Find original-to-library links under **Assets** and test definitions under **Playtest**. The project settings define paths and destinations.
5. A requested [working folder switch](../../weppy-roblox-mcp-guide/references/multi-studio-routing.md#project-folders) requires all Sync and Play sessions to be idle. Check every connected Studio and preserve unresolved work.

## Project Source Apply

Studio Folder Sync watches a Place and its local folder. Source Mapping selects the one editable file for each script. Project Source Apply records whether a change reached the intended Studio Edit. A creator can request a feature change without enabling folder sync.

1. For an existing registered script, use a full `manage_sources.preview` with `kind: "script"` and no target filter. Match the file and its consumers, compare the current source, and check the permitted direction. Preserve unrelated changes. On Pro, use `manage_sources.edit_script` with the project key, revision, plan ID, selected item IDs for one file, full replacement `source`, stable request ID and `sourceIntent.mode` of `place` or `shared`. Only edit a shared file for a shared change. For a local-only request set `localOnly: true` before writing and stop after verification. Never bypass a hold by editing the file a second way.
2. For each requested placement, check the actual transfer state. When active, verify the automatic result first. If a transfer is still needed, take a fresh preview and use `manage_sources.apply` for eligible items. When Off, use the one-time procedure below with `reverse`. Keep different environments, transfer directions and shared versus individual selections in separate requests. A disconnected or waiting Place does not prevent independent work in another Place.
3. When Sync is enabled but waiting or failed, [recover the transfer](#recover-a-failed-transfer). Wait through Play and compare again in Edit. Report the file, Edit and saved Place results separately.

## Recover a failed transfer

During an edit or recovery request, diagnose and repair the affected scope directly. Stop after inspection for a read-only request.

- **Sync failed to start or resume.** Use `manage_sync.diagnose` with one `clientId` or `targetAlias`, including for an unregistered game. Check the stage, cause, actual session and available actions. For a ready plan use `manage_sync.recover`. Keep the selected Sync mode and direction. Respect an explicit stop.
- **Registration or storage changed.** Use `manage_project.preview_repair` with `projectKey`, `revision` and the affected `targetId`. Omit `targetId` only for a whole-project location check. Use `manage_project.repair` for the selected repair.
- **A saved or reopened Place has stale script history.** Use `manage_sources.preview_reconcile` and `manage_sources.reconcile` with the project, latest revision and target. Recheck the actual document after a connection change.

For each matching recovery action supply the unexpired `planId`, selected `itemIds` and a stable `requestId`. Repeat project scope for project and source repairs. Recompare when inputs or connections change. Read `manage_project.request_status` before retrying an uncertain operation. Never replay completed or unverified writes. For a confirmed failed write use a new ID plus `retryOf` referencing the failed request and its `operationIds`.

Refresh the source comparison and apply only outstanding changes. WEPPY can apply an eligible script directly while folder Sync is unavailable. Keep OFF-only transfers separate. Verify each resulting script in Studio and on disk. If a conflict persists, preserve both versions and identify the unresolved choice.

## Selected one-time sync

When Sync is Off, direct edits affect just the chosen location. For a requested transfer, use the standalone actions below. They work with or without project registration. The plugin’s existing full sync still runs its entire configured workflow once.

1. Call `manage_sync.preview_once` for existing scripts in an idle Edit session. Pass `direction: "forward"` for Studio → local or `"reverse"` for local → Studio. Provide a single Studio selector with `instancePaths`, or the registered `projectKey`, `revision` and explicit `targets` with their own paths. Inspect the source, class, direction, consumers, exclusions and review reasons. Basic supports forward. Reverse and shared Studio deployment require Pro.
2. Select only verified items from the unexpired comparison. Send `manage_sync.sync_once` with the original `planId`, selected `itemIds` and a stable `requestId`. Do not resend selectors or override direction. A selection allows at most 200 placements. Leave blocked, conflicting or uncertain items for review.
3. For a shared file, confirm the full consumer list before changing it. Send `sourceIntent.mode` of `shared` in either direction for an explicitly shared request. For `reverse` choose only the intended destinations. For `forward` verify every consumer before changing the common file. A single Studio choice does not authorize propagation. For a Place-specific change, review separation first.
4. Check each result. If the response is lost, query `manage_project.request_status` in the same session with the original request ID before considering another action. A one-time run leaves Sync Off.

## Multiple local Places

When local windows share Place ID zero, select the exact Studio with `clientId` or `targetAlias` on each new `manage_sync` selection. For file reads and writes also pass `placeId: 0`. Check the returned `syncRoot` in `status_current_place` before editing files. WEPPY keeps local registrations outside the game. Different files named Village can use `place_0_Village` and `place_0_Village_2`. The Studio Sync tab and Dashboard Sync details show the source file and working folder. An unverified name alone cannot identify either folder.

If the path is unavailable, continue Studio tasks that don't depend on a mirror. Use [Sync recovery](#recover-a-failed-transfer) for the affected target. When offered, a creator can explicitly choose a new isolated folder. If the same active session later verifies an unregistered path without conflicting evidence, WEPPY retains that folder and its pending work. A read-only window cannot take ownership.

After Save As or a conflicting registration, stop Sync in that window, compare the candidates and choose a folder before restarting. Review pending changes before applying them. Leave other folders intact. A move or rename can require confirmation. Avoid changing the project root while local Sync is active.

## Apply a Git change to an open Place

Reuse the Edit window for the intended Place. Use the verified source file for each mapped script. Preserve an existing Git-to-mirror process only for unmapped scripts, and check the effective direction for each affected scope. An edit to an existing script uses `scriptSource`; a new ModuleScript also needs `structure`. When Studio owns structure, create the Instance under the intended parent in Edit, then align its source through the allowed direction. When local structure changes are allowed, apply the creation through the mirror.

For manual application, open **Review Changes** in the Studio plugin and apply the intended paths. Use **Review Conflicts** if both sides changed the same resource. Inspect the path, class and source in the same Edit window before reporting that the change reached Studio.

## Play And Edit Changes

Ordinary edit tools change the Edit DataModel. The Test Agent works in the temporary Play runtime. Runtime-only changes are not promoted to Edit files or sync history.

During Play, Sync pauses change sending. When the last test connection exits, Sync compares the final Edit state with changes it previously confirmed as sent. It then follows the effective direction and apply policy before normal sending resumes. Forward changes use Edit as the source, reverse scopes preserve the authorized local source, and bidirectional conflicts still require the existing review choice. Play does not grant permission to auto-apply local deletions to Studio.

Check `manage_sync.status_current_place` or the Plugin and Dashboard Sync details for the separate change-sending status: `inactive`, `active`, `paused_play`, `reconciling`, `blocked`, or `unknown`. `blocked` includes a reason to investigate. `active` means sending is enabled, not that every mirrored file is current. A missing report or ended connection is `unknown`; inspect the current Studio session before relying on local files.

## Safe Defaults

Sync starts Off on first use. Start on connection is also Off, and the first-use workflow is Studio First. Saved settings always take precedence after the user saves a value, including explicit Off and false values. Basic resolves to the Studio-to-local capability; Pro can use additional directions without silently changing the stored policy.

Local file deletion does not remove a Studio instance by default. Applying local deletion to Studio requires an additional opt-in, and that setting is separate from UI Studio history cleanup.

## Detector And Project Root Recovery

Reverse detection uses a snapshot scanner. If status shows an inactive or suspended detector after full sync, use the supported manual rescan or restart path before editing local files. After a requested working folder switch, verify the next Sync location. Start a fresh full sync from the plugin only when requested and ready.

## Workflows And Semantic Scopes

The Studio plugin offers these workflows:

- Studio First
- Bidirectional Review
- Local Code, Studio World
- Custom

Custom configures these semantic scope keys:

- `scriptSource`: Script source text.
- `properties`: Instance properties, attributes, tags, and value content.
- `structure`: Instance creation, deletion, reparenting, and ordering.
- `serviceProperties`: supported root service properties.

Direction values:

- `forward`: Studio is authoritative.
- `reverse`: local files are authoritative.
- `bidirectional`: both sides can change; conflicts require resolution.

Content Changes and Structure Changes application modes are reported separately from scope direction. Treat them as application behavior, not additional scopes.

Policy editing belongs to the Studio plugin. Use `manage_sync.policy` to explain the current effective policy and capability, but do not attempt to write it through MCP or the Dashboard.

## Version Boundary

We recommend using the same product release for the WEPPY MCP Server and Studio Plugin. Different product versions can sync when both use the same command protocol (currently v4) and the effective policy permits the change. If their protocol versions differ, the bridge rejects the connection with `PROTOCOL_VERSION_MISMATCH` and Sync cannot start. Update both to the same release, then restart Roblox Studio and reconnect.

## Multi-Place

Use `manage_settings.get_workspace` to check `projectSyncRoot`, the expected mirror root. Confirm the selected Studio's running Sync and its actual path before treating `actualSyncRoot` as active. A last-used folder or `nextProjectRoot` alone cannot identify an active mirror. Check the exact `place_*` directory, especially for [local files with ID zero](#multiple-local-places).

Existing games normally use `weppy-project-sync/`. When the workspace reports `previous_mirror` as the location reason, keep using the verified project mirror in local app data. Its path can differ from the library and history folders. If `mirrorError`, a mismatch or conflicting ownership prevents verification, hold the affected writes and explain the reported paths. Never copy changes into a second folder.

For projects already using the integrated layout, the mirror belongs in `sync/` under the project folder. Connecting with Sync Off can leave that directory absent. A recent Place record does not establish a full sync.
