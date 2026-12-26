# Playtest Reference

Use [QA direction](qa-direction.md) to choose the question and the evidence needed. Use playtest actions when verifying runtime behavior, collecting logs, or creating dashboard-linked test reports.

## Control Flow

- `manage_studio.play_status`: check whether Studio is in edit, running, or paused state.
- `manage_studio.play_start`: start a playtest. `mode="play"` maps to F5 and `mode="run"` maps to F8.
- `manage_studio.play_pause`: pause a running playtest.
- `manage_studio.play_resume`: resume a paused playtest.
- `manage_studio.play_stop`: stop a playtest.
- `manage_studio.test_session_start`: start a structured test session. It defaults to Play mode and one client.
- `manage_studio.test_session_status`: read bounded progress and step evidence without copying the full result.
- `manage_studio.test_session_stop`: cancel a structured session and request teardown.
- `manage_studio.playtest_control_get`: read Place-scoped control profiles or an active control lease.
- `manage_studio.playtest_control_apply`: apply typed values to an active lease with revision checking and runtime readback.
- `manage_studio.playtest_control_reset`: restore every value owned by an active lease.
- `manage_studio.playtest_action_execute`: run one profile Action with complete final arguments and semantic request identity. Include configured fixed input values when making the request; the Test Agent validates the actual method schema without injecting Profile defaults or comparing fixed values. Fixed inputs control the Dashboard form, not runtime authorization. Reusing the same request returns its existing result, while a new request runs the Action again.
- `manage_studio.playtest_prepare`: inspect the current Place scope, profiles, persisted catalog, capabilities, and next actions without opening a lease.
- `manage_studio.playtest_binding_candidates`: read actual direct candidates from the Edit selection or a bounded Play runtime path.
- `manage_studio.playtest_profile_save`: create, update, delete, or explicitly copy a Place-scoped profile with optimistic revision checks.
- `manage_studio.playtest_source_open`: open the verified module in Edit using its role and source. External definitions have no game script to select in Explorer.
- `manage_studio.playtest_adapter_plan` / `playtest_adapter_apply`: review and apply a change to the selected definition. Read [registration and source selection](#register-or-change-a-definition) first.
- `manage_studio.run_test`: Raw Luau is unavailable because the legacy runner would write to the Edit place. Use a structured session.

## Locale Test Environment

Player Emulator settings and the in-experience language are separate capabilities.

- `manage_studio.test_profile_get`: inspect whether the selected Studio target exposes a public Player Emulator profile provider and, when available, read its effective profile.
- `manage_studio.test_profile_set`: request a persistent Player Emulator profile patch.
- `manage_studio.test_profile_reset`: restore the WEPPY baseline saved before the first successful profile mutation.
- `manage_studio.experience_language_get`: observe the active player's Translator locale. The response keeps Player, CoreGui, system, and country-region values in separate fields.
- `manage_studio.experience_language_set`: request an Experience Language change through an explicitly enabled desktop adapter and verify it through the player Translator.

The stable plugin does not use private Player Emulator services or CoreGui input automation. When no public profile provider or opted-in language adapter is available, set operations return structured `test_profile_manual_required` or `experience_language_manual_required` failures. Do not treat requested values as applied values.

`manage_studio.play_start` and `manage_studio.test_session_start` accept an optional `testProfile` patch and `restoreAfterTest`. Profile application must succeed before play starts. With restoration enabled, the selected Studio target's snapshot is restored on success, error, timeout, or cancellation. Use `manage_studio.play_status` to inspect `activeTestProfileResult` and `lastTestProfileResult` for a manually started play session.

Read `mcp-actions.md` for exact params and tiers.

## Test in the selected Studio

Use the current Place for a normal F5 check. For an isolated copy, choose a local Place file and confirm the source version and the specific Studio window. An exported file can be older than unsaved edits. Sync is optional. Never send test-copy changes back to the original or share a writable mirror. Two unpublished Places can both have `placeId=0`. Pin the exact `clientId`, including during readback and Stop.

The Play widget uses the Edit plugin’s existing Bridge connection. **Connection** distinguishes the Bridge link from the Play agents. On Basic and Pro, open **Test** in Edit to create or rename a profile, select it, and save local defaults. Use **Manage profile** next to the profile picker for profile changes. To add a Watch, select one object in Explorer, choose **+ Add** in the **Watch** section, select the field and role, then confirm with **Add Watch**. Use **Remove** in that section to remove a watch. Register a unique path. If the selection changes, check the new candidates before saving. Edit reads direct values. Check player state and adapters in Play. **Overview** shows up to three observations with pinned entries first.

**Test** and **Dashboard → Playtest → Test Values** share one active profile per session. Basic users can switch profiles and watch current values during manual Play and Run. Pro adds automatic application of saved defaults at the start of a new session, live changes, reset, and Action execution from buttons and shortcuts. Saving a default changes only the local profile. Switching profiles preserves existing runtime changes. Read the latest state before making changes after reconnecting. If an Action outcome is unknown, verify its effect before requesting another run.

## Test Values and Watch Values

The Dashboard Playtest page has two workspaces. **Test Values** manages Place-scoped profiles and separates compact read-only observations, values you can change, and Actions you run explicitly. Reorder the sections and move or pin individual entries to keep the most useful tests visible. Action forms validate declared arguments and each click creates a new execution request. Search, value-type filters, and 25, 50, or 100-row pages remain available for larger profiles. The Dashboard remembers the profile and layout for each Place. Start and stop Play or Run in Studio Editor. The session bar shows the current state and automatically attaches the selected profile to the active runtime. **Automated Test Results** provides search, result filters, pagination, and the structured or Raw Luau report viewer. Open **Before publishing** from the page header when you need the read-only publishing reference. The last selected workspace returns after reopening the page or reloading the Dashboard.

Use **Add value** and start with **Studio selection**. Choose a real Attribute, `ValueBase.Value`, supported property, or detected Humanoid and add it as an observation, control, increment Action, or kill Action without creating test code. **Test Adapter** shows detected adapters and selectable entries, including game-specific Actions with declared parameters. An adapter with no selectable entry remains visible with its method summary and **Configure values** action. Expand **Connect a value** in the same workspace when an internal value or domain operation needs a reviewed getter, setter, or Action that an Instance cannot represent. If no profile exists, the first entry and profile name are saved in the same flow. Basic includes profile creation and runtime observation. Pro adds typed value changes, explicit Action execution, rollback, Reset all, and managed Adapter authoring. Reset all restores control values; it does not undo deaths, rewards, drops, saved data, or external requests created by an Action.

Each control keeps three values distinct: **Current value** is the latest runtime observation, **Input value** is the pending edit, and **Default value** is stored in the profile for later use. Applying an input changes the current Play; saving a default changes the profile. Neither action performs the other one. Manual apply is the default. **Apply changes automatically** is optional and applies only after a valid edit is committed, rather than after every keystroke. **Apply defaults when Play starts** is a separate option for new manual Play sessions. Both options are off until the user enables them.

Dashboard runtime controls are available on Pro while Studio reports Running or Paused. Verify each change through runtime readback. During Edit, disconnection or setup, and on Basic, these controls show why a runtime change is unavailable. Read-only observations remain visible, including the last observed value when the live value becomes stale or unavailable.

Prefer direct bindings to an Attribute, `ValueBase.Value`, or an explicitly supported writable property. A direct binding is applied only after the fixed server or client Test Agent registers. Each Pro transaction validates every requested value, snapshots the original state, writes the values, reads them back, and commits only when all readbacks match. A failure restores the applied prefix in reverse order. Reset, timeout, cancellation, disconnect, and Studio Play ending run cleanup; values disappear naturally when the Play DataModel is disposed. Closing the Dashboard observation does not stop Studio Play.

Every active direct control also becomes a Watch Value. Additional read-only watches can show runtime state that is not visible in the game UI. Direct watches in Play use Roblox change signals. The Dashboard distinguishes a fresh current value from a stale or unavailable last observation after a disconnect, sequence gap, or read failure.

## Project Luau and external Test Adapters

Start with the creator’s existing setup. A server module from an earlier WEPPY version can keep its file, manifest name, methods, arguments, and profile. A module with no Dashboard entries can still expose methods to a structured scenario. Preserve custom Luau behavior when an external definition cannot express it. If a field already exposes the needed value, use a direct binding and verify the game behavior separately.

| Source | Server | Client |
|---|---|---|
| Project Luau (`luau`) | A direct ModuleScript child of `ServerStorage.WeppyTestAdapters` | A direct ModuleScript child of `ReplicatedStorage.WeppyTestAdapters` |
| External definition (`external`) | Existing game methods or a supported server Action | Existing replicated game methods or a supported client Action |

The two Luau folders belong to the **development Place**. Clients receive the replicated folder during testing. Keep secrets, server authority and server-only code out of it. WEPPY stores external definitions and profiles locally, outside the game files. A local test copy can contain every module already in its source file. Copying a profile does not transfer approval.

### Review project code in Edit

1. Pin the exact Studio window. In **Dashboard → Playtest → Test Values → Add value → Test Adapter**, check **Project modules**, the role, path, version and review status. A verified WEPPY module with matching records can be reused automatically.
2. For a hand-written, changed or unrecognized module, have the creator review its source and dependencies before choosing **Allow this version**. Loading runs top-level Luau before WEPPY can validate the returned manifest. Never approve code on the creator’s behalf. Approval covers this version in this development copy. It does not grant permission to edit or delete the file.
3. Resolve unsaved changes, missing dependencies or an ambiguous source in Edit. Studio-only checks are mandatory. Preserve an older installation whose protection was disabled and explain why it is blocked. Do not load it to inspect its name or retry with a different source.
4. Start a fresh Play or Run. Confirm the role, source, manifest name and available methods in the current catalog. Check the actual result and any reversible cleanup. A failed entry or a stale observation is not evidence that the intended operation ran.

### Select and call an adapter

For F5 Play, use the server for authoritative state and the single Play client for its own UI or camera. An F8 Run supports server methods and server Actions that do not require a player. Keep client steps, player-dependent requests and game shortcuts in Play. A virtual key event cannot verify a physical shortcut. Use a button when the client cannot receive the key or the Action needs confirmation or input.

In the step’s `args` object, set `adapter` to the verified manifest name, even if the filename differs. Keep a verified existing source selection. If there are multiple candidates, choose the role and `adapterSource` explicitly and resolve duplicates within that source before running. Never substitute a similarly named method if a registration disappears.

For example, if the reviewed client manifest exposes `WorkshopUI.openPanel`, use this step inside the `steps` array of a `test_session_start` scenario. Replace the example names with verified names from the game.

```json
{
  "id": "open-workshop-panel",
  "target": { "role": "client", "clientId": "client-1" },
  "action": "call_test_adapter",
  "args": {
    "adapter": "WorkshopUI",
    "adapterSource": "luau",
    "method": "openPanel",
    "arguments": {}
  }
}
```

Existing server steps keep `"target": { "role": "server" }`. Within `args`, put only the method inputs in `arguments`. Keep `adapterSource` alongside it. The step’s `client-1` identifies the player inside the session. The top-level Studio `clientId` selects the Studio window. Verify any server outcome separately from a client UI response.

### Register or change a definition

- Stop the test before changing a registration. On Pro, preview the change with `playtest_adapter_plan`. Check the development target, role, source, dependencies, known uses, diff and backup plan. Apply only the reviewed change with `playtest_adapter_apply`, its unexpired `planToken` and matching `expectedSourceHash`. If the target, source, Sync direction or dependencies change, review a new plan.
- New registrations default to `external`. For a managed Luau Watch or Control, explicitly select the development Studio window, `adapterSource="luau"` and `adapterRole="server"` or `"client"`. This writes a ModuleScript into the development Place. Without a source selection, an update or removal must resolve to one existing registration. Never add a test script just to work around a failed test. Hand-written project code requires its own review.
- Confirm the existing game module path, getter, dot or colon style, and a setter only for a reversible control. Server modules can use ReplicatedStorage, ServerStorage or ServerScriptService. Client modules can use ReplicatedStorage only. A client registration must never copy a server module. Check that reading has no unintended side effects and that writing supports readback and cleanup.
- External Action registrations use fixed operations. Client `show_local_ui` opens an existing PlayerGui target. Server `enter_owned_region` requires a single verified player, a ready disposable profile and a matching owned workshop entrance. The game handles combat and settlement through its normal entry path.
- Removing a profile entry leaves the source intact. `remove_entry` and `remove_adapter` act on the verified role and source. `remove_legacy` is a separate, explicitly reviewed cleanup of a verified server Luau installation. Keep edited, unowned or unresolved modules intact. After an interrupted write, compare the Studio source, saved record and backup before any retry.

## Before Publishing

Open **Before publishing** from the Playtest page header for guidance. On Basic and Pro, **Check assets** in Edit or `system_info.publish_asset_check` reports references in the selected Place. Follow the [asset publishing workflow](../../weppy-roblox-assets-guide/references/generated-assets.md#check-assets-before-publishing) for local art and runtime checks.

1. Preserve the development Place. Prepare a separate release file or production build. Exclude both `ServerStorage.WeppyTestAdapters` and `ReplicatedStorage.WeppyTestAdapters`, their test-only dependencies, temporary UI, key listeners, Remotes and debug hooks. Keep normal game modules and assets, including ones observed by a test. Do not delete code from the development Place as a publishing shortcut.
2. Inspect the exact file to be published. A local test copy or Sync mirror can still include development modules. For Rojo, check parent mappings, nested projects, packages and models as well as exclusion patterns. Reopen the built file and compare paths, classes, source hashes and references. Include renamed modules and unused entries. If a file changes, repeat the check. Report anything you cannot inspect.
3. Verify the game works without WEPPY. Check separately that public servers and clients cannot load test modules, bind test inputs or execute test methods. Studio guards, Stop, profile removal and **Check assets** cannot prove file exclusion. WEPPY does not intercept Studio’s Publish command.
4. Use a separate test Experience or isolated data scope for operations that can save progress or call external services. Places in one Experience can share data. Stop and **Reset all** cannot undo external writes.

## Structured Test Session

For ordinary runtime verification, use `test_session_start`. It defaults to Play mode with one client. The scenario is JSON-compatible data, runs sequential steps, and never carries a Luau function body. Choose Run only for an explicit server-only scenario.

Poll `test_session_status` with the returned `sessionId`. The default page contains at most 20 step entries; `stepLimit` cannot exceed 50. Use the opaque `stepCursor` for the next page. Call `test_session_stop` to cancel a non-terminal session.

If a completed session returns `session_not_found` after a Bridge restart, check the saved report in Dashboard → Playtest → Automated Test Results for the same Place before starting another run.

For UI interaction checks, wait for the target UI, capture semantic UI structure and geometry, then use VirtualInput. `snapshot_gui` may target `{root:"PlayerGui",segments:[]}` for a bounded UI Studio runtime review and records stable node identity, viewport, text fit, ScreenGui layer/inset, and truncation. Keep input delivery and `GuiButton.Activated` observation as separate evidence, and verify server effects in a separate server step. Semantic UI, interaction, and screenshot evidence are recorded separately.

For a round trip that tests streaming, follow [Check streaming on a round trip](../../weppy-roblox-project-guide/references/performance.md#check-streaming-on-a-round-trip).

Use a client `query_descendants` step under `{root:"Character",segments:[]}` with a class or name filter to discover engine-generated objects, then `query_instance` to read specific properties. A lookup that returns `truncated` has only partial coverage. A property error identifies the affected property and preserves the other values. A required query with a property error fails its step.

For a button that triggers a server action, use `input_click` to check input, `wait_for_instance` on an object the server creates as a result, and a required assertion for the expected state. A query records the value that was present. For visible motion, [compare the pose and timing](qa-direction.md#compare-motion) on the Play client. An interaction, a state assertion, and a captured image each provide different evidence.

For a session paused at `await_input`, use `manage_studio.test_session_query` with the current `sessionId` and `stepId` to inspect the same Play client. Pass `query: {action:"query_descendants",args:{path:{root:"Character",segments:[]},className:"AnimationConstraint"}}` for a joint inventory. Read an individual joint with `query_instance` before continuing. These ad hoc reads are separate from the required steps that determine the test result.

## Collect performance evidence

Use Basic `manage_performance.capabilities` to check support. For an active structured Playtest, pass its `sessionId` and `role` to check the specific agent. Play can observe its server and registered client (`client-1`). Run can observe its server.

Use the same `sessionId` and `role` for these Pro measurements. Add a short `phase` label to save the summary in that run's report.

| Question | Action |
|---|---|
| What is happening now? | `manage_performance.stats` reads role-specific timing, network rates, memory and instance counts. Keep each metric in its reported unit. |
| What contributes to the scene? | `manage_performance.scene` reads one supported `view`. The client defaults to `triangles` for render passes and draw calls. The server defaults to `instances`. Both can check available script, unparented instance, animation and audio views. |
| How variable was this interval? | `manage_performance.sample` summarizes Stats over `durationMs` from 100 to 3500 (default 1000) at a requested `intervalMs` from 16 to 1000 (default 50). Check how many samples were valid for each metric. A p95 requires at least 20 values. |
| What stayed allocated after cleanup? | `manage_performance.memory` reads total memory and available engine tags. Compare the same point after several cleanup cycles. If tag tracking is unavailable, keep that status with the total. |
| Were new frames slow during a profiler capture? | `manage_performance.profile` reads new Studio process frames while MicroProfiler is already capturing. The agent reports the observed process scope and leaves capture settings alone. For event detail, inspect the capture in Studio. |

Check support, completed sample counts, and any truncation or early end before using a measurement. An unavailable measurement is missing evidence. It leaves the test's behavioral assertions intact. In a batch, keep up to four performance requests in one session. When mixing them with other actions, use the same Studio target at the top level. Collection can affect the frames being measured, so ask for the views needed for the question.

### Measure a scenario phase

In `manage_studio.test_session_start`, set `scenario.performance.conditions` to the device, screen, quality, camera, load, frame cap, window focus and streaming conditions for the test. Use the exact keys `device`, `screen`, `quality`, `camera`, `load`, `frameCap`, `focus` and `streaming`. These are test annotations. Record whether the device was emulated and verify hardware performance on a representative actual device.

Add up to six `scenario.performance.windows`. Each entry takes `phase`, `role`, `startStepId`, `endStepId` and optional `intervalMs`. For an interaction, start the window at the input step and end it at the response check. Name real step IDs in order and keep windows for the same role from overlapping. Sampling is requested before the first step. Check `status`, `startedAtMs` and `actionStartedAtMs`. If the first sample came after the action started, `window_started_late` identifies a partial interval. Keep it out of whole-interval comparisons. For an input wait, the reference time is the first input or the end of the wait if no input was sent. [Choose comparable measurement conditions](../../weppy-roblox-project-guide/references/performance.md)

### Compare saved runs

Use the same project and published `placeId` or verified `localCopyId` for both runs. For a connected Studio, use its specific `clientId` or `targetAlias`. A display name or Place ID zero cannot identify a local test copy.

- `manage_performance.list_runs` lists saved reports. Pass `limit` to bound the page and use the returned `nextCursor` as `cursor` within the same scope.
- `manage_performance.analyze_run` reads one `runId` from that list or the structured test's `recordId`. The `sessionId` refers to the active Studio test.
- `manage_performance.compare_runs` compares `runId` with `baselineRunId`. Review any mismatch or missing data before considering deltas. Match the scenario, phase, role, measurement method, and the recorded conditions. Older reports can contain test results with no performance measurements.

These summaries are also available in **Dashboard → Playtest → Automated Test Results**.

### Investigate a published session

For a report from a published experience, follow the [published play session workflow](production-analytics.md#inspect-a-published-play-session). It explains how to read reported FPS and memory, confirm the session and access method, and find server or client logs.

## Representative models

Use the ordinary camera and encounter distance. Compare the rest silhouettes without relying on labels, then watch one movement cycle and one meaningful action when applicable. Can you tell which machine bites and which one slams before the hit cue? For a prop, approach its working side and try the intended interaction or physical contact. Record what the pose and geometry actually communicated separately from whether damage, rewards or triggers worked.

If the role disappears at a distance, change the silhouette or proportions first. If the close view feels empty, consider an intermediate form such as a cheek, shoulder or entrance canopy. If the motion looks rigid or clips, revisit the pivot, gap and independently moving pieces. A static distant landmark needs only the checks relevant to its role.

## Check what the player understood

For a [signal that leads to an action](../../weppy-roblox-game-presentation-guide/references/visual-meaning-and-hierarchy.md#follow-a-signal-to-its-end), separate three observations:

- At normal play size, compare similar icons side by side and facilities from the approach with labels hidden. Try grayscale, relevant color-vision simulations and reduced motion where available. Compare a quiet moment with a busy one.
- Exercise the real route and record input, permission, pending state, rejection and confirmed result where applicable. Check which notices clear and which persist. A recording can show timing. A snapshot can document UI state.
- With a first-time player, give the goal without pointing out the route. Observe the first choice, wrong approaches and time to find it. Before commitment, ask what will change. Afterward, ask what happened. Compare equivalent tasks and conditions. Report missing observations explicitly. Simulation and scripted success cannot establish player comprehension.

## Test a design decision

For a [technical decision](../../weppy-roblox-project-guide/references/technical-direction.md#verify-the-tradeoff), reproduce the failure at the relevant boundary. Check who sees which result, what persists on retry and whether the next round starts cleanly. Use a controlled test profile for persistence checks.

Start from the [design question](../../weppy-roblox-game-design-guide/references/game-review.md#compare-the-same-moment). In an authorized test, record the starting state, expected change, action and observed result. Repeat the affected path under comparable conditions after a revision. Include the adjacent failure or retry that could break existing behavior. For a review alone, describe the check using available evidence.

For a shared crossing, test whether each role can start and finish the combination. Compare a new and a progressed account, then swap roles on the same route. Check the temporary effects and saved unlock after a loss and rejoin against the [project's state rules](../../weppy-roblox-project-guide/SKILL.md#check-the-design-against-the-project). Separate server results from what each player could see. Watch whether both people had time to contribute and ask what they thought their partner did. If only scripted clients were available, leave understanding, enjoyment and perceived fairness open.

## Check party entry and restarts

For a [co-op decision](../../weppy-roblox-game-design-guide/references/game-direction.md#make-room-for-both-players), compare friends arriving together with one arriving after play starts. Check when the second player gets control, what they can contribute, and what happens if one leaves and returns. A connected character can still be missing from the active roster.

Follow victory and loss through the next playable action. Include the results screen, waiting for players and any countdown when describing the restart. Distinguish configured delays from elapsed time observed in play. If the start depends on readiness, explain that condition. When only code is available, describe the expected path and leave live behavior unverified.

## First-visit guidance

Use a fresh test profile or isolated test state and verify three routes for a guided first visit:

- Try a visible destination on a direct approach as well as an obscured turn when applicable. From the default spawn camera, check that the guidance shows the way from the current avatar position to the interaction point. Respect explicitly unguided areas. Step sideways, turn away, leave the route, then rejoin. Check the chosen cue from each new position, including around obstacles or across a bridge where relevant. On arrival, use the indicated control and confirm that success retires the prompt.
- If movement helps convey direction, watch it while stationary and on a detour. Verify that the reduced-motion presentation still communicates the route, and that arrival or Skip stops tutorial effects.
- Perform the action before its prompt appears. Confirm that the step recognizes the existing result and play continues without repeating the action or receiving the starter grant twice.
- Skip midway and rejoin with the same test profile. Confirm immediate return of control, removal of guidance, a usable starter loadout where applicable, and the saved dismissal on return. Check that ordinary progression prerequisites still apply. If replay is offered, exercise it without resetting game progress.

Report the routes actually observed. A successful scripted traversal verifies behavior. To assess whether the cue makes sense to a first-time player, watch someone try it without directions.

## Legacy Raw Luau reports

Existing server and client Test Adapters run reviewed methods in structured sessions. A Raw Luau request supplies an entire script to the older test API. Older reports remain readable. The current `manage_studio.run_test` request is rejected before profile changes or execution because both legacy paths would install scripts in Edit. If you see `raw_luau_edit_write_forbidden`, express the check as a `test_session_start` scenario. Never retry via an older client or generate a game script to bypass the restriction.

## Screenshots and Video

`manage_camera.screenshot` is Edit-mode only. If unsure, call `manage_studio.play_status` first and proceed only when the state is edit.
For a structured Play screenshot or short video, set `scenario.visualCapture` to `{ "screenshot": true }`, `{ "video": true }`, or both. WEPPY tries the official Studio MCP first and can fall back to native screenshots. Video defaults to the viewport including game UI. Choose `"videoCoverage": "world"` with `"video": true` only when 3D footage without game UI meets the request. If the requested coverage is unavailable, enable Studio as MCP server under Assistant Settings → MCP Servers. The capture belongs to the test run and opens under **Dashboard → Playtest → Automated Test Results**.

On macOS, requesting a live frame during native world recording ends that recording early and retains the clip as partial. For uninterrupted footage with interactive screenshots, enable the official Studio MCP before starting Play.

Request media when it is needed for visual evidence. Set `requiredEvidence.visual` to `true` when every requested capture is needed to pass. Keep a partial recording marked `partial`. Use only complete intervals for observations and identify what is missing. A partial or unavailable required recording prevents a pass. Optional capture gaps leave the other evidence to determine the result.

## Sync Interaction

Ordinary edit tools target the Edit DataModel. The Test Agent observes and changes the temporary Play runtime. Runtime-only objects and values are discarded when Play ends; they are not copied into the Edit place or sync mirror.

Play pauses change sending from Edit. Do not start full sync during Play. After the last test connection exits, Sync checks the final Edit state against its last confirmed sent state, applies the existing direction and review policy, and then resumes normal change sending. A Play session with no lasting Edit changes should produce no mirror writes. If a conflict or error prevents completion, resolve the reported reason in the Studio Plugin before treating local files as current.

`manage_sync.status_current_place`, the Studio Plugin Sync tab, and the Dashboard Sync details report change sending separately: off, enabled, paused for Play, checking Edit changes, needs attention, or unknown. “Enabled” means normal sending is available; it does not prove every local file is current. A disconnected or unreported session has unknown status.


### Interactive Play input

Use a client step with `action: "await_input"`, `args: {}` and enough `timeoutSeconds` for the interaction. Poll `test_session_status` with the returned `sessionId`. Wait for `state="running"` and `activeInputStepId` matching your intended step before issuing frame, input, query or continue requests. If the session is terminal, inspect its outcome and stop polling. For `interaction_not_active`, check `reason` and `nextAction`. Verify an unknown ID against the start response.

Capture the viewport with `test_session_frame` using that sessionId and stepId. It returns MCP image content and a frameId. Use `test_session_input` with a unique requestId and inputKind. Mouse actions take frameId and image x/y pixels. Keyboard actions take keyCode, and text takes inputText for an already focused game TextBox. If the viewport is unavailable, restore the same Play Client view. Capture a new frame after resizing or a stale frame error. If delivery is uncertain, inspect the game and session state before taking another action. Reuse a requestId only for identical input. Verify the game effect with another frame or assertion, then call `test_session_continue` once for that wait.

### Device Simulator

Use `manage_studio.device_list` to discover actual Studio device IDs, then `device_set` to select a desktop, phone, tablet or console preset. `device_get` reads the effective configuration. Optional device settings include mobile orientation, landscape-basis resolution, scaling mode and pixel density. `device_reset` stops simulation. These Pro actions retain the chosen device until another change. `manage_ui.preview` and `manage_ui.check` use the current device by default; selected profile reviews temporarily switch and restore the prior device configuration. Check returned capability and readback before relying on the viewport for playtest evidence.
