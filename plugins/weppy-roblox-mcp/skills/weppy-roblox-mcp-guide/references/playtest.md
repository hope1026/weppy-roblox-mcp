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
- `manage_studio.playtest_source_open`: check the verified registration location. An external definition has no game script to select in Explorer.
- `manage_studio.playtest_adapter_plan` / `playtest_adapter_apply`: preview and apply an external Test Adapter definition. Review the target, role, diff, hash, known uses, and backup first.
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

## External Test Adapters

A runtime change cannot prove that startup-cached game logic changed. Check the behavior separately. Prefer direct bindings. When you need a reviewed game API or a supported Action, use `playtest_adapter_plan` to review an external definition and `playtest_adapter_apply` with the unexpired plan token and matching source hash. Stop first. The definition stays outside the game. No operation accepts arbitrary script source. Studio-only checks are mandatory. Never disable them or add a test Script, RemoteEvent, key listener, or module to the Edit tree.

- Choose `adapterRole` explicitly. Server getters and setters can target an existing ModuleScript under ReplicatedStorage, ServerStorage, or ServerScriptService. A client module must be in ReplicatedStorage. Supply the exact module path, read method, dot or colon style, and a setter only for a control. Review the actual method’s side effects before registration. Watch reads are bounded. Reversible writes require confirmed readback and cleanup.
- An `action` registration uses a fixed operation. Client `show_local_ui` opens an existing PlayerGui target. Server `enter_owned_region` requires a single verified player with a ready disposable profile and a matching owned workshop entrance. It uses the normal entrance so game code handles combat and settlement. These operations do not grant general access to arbitrary game functions.
- After registration, start a fresh Play and check the role and entries in the verified catalog. Run only provides server targets. A virtual key event does not prove that a physical shortcut works. Use the button if the current client cannot receive the key, or the action needs input or confirmation.
- Removing a profile entry only removes that reference. `remove_adapter` removes the external definition for the selected role. `remove_legacy` is a separate, explicitly reviewed operation for a verified prior installation. Check dependencies, ownership and backup first. If a script is modified, ambiguous, or unverified, preserve it.

## Before Publishing

Open **Before publishing** from the Playtest page header for guidance. Basic and Pro can use **Check assets** with a selected Studio Place in Edit mode, or call `system_info.publish_asset_check`. It reports references in that Place. Follow the [asset publishing workflow](../../weppy-roblox-assets-guide/references/generated-assets.md#check-assets-before-publishing) for local art and runtime checks.

- Include normal game assets, scripts, and intended game defaults. Registering an existing Attribute or property does not make its owning object test-only.
- Verify two separate outcomes. The saved Place and the actual deployment inputs must contain no test-only code or objects, and public servers and clients must not run test operations. Check the original and any local copy. A Studio guard alone cannot prove file exclusion.
- Review previous installations under `ServerStorage.WeppyTestAdapters`, custom debug tools, test Remotes and any test hooks inside game code. Do not automatically load or delete a legacy module. Keep the original intact when reviewing an isolated deployment copy. For Rojo projects, verify the mapped build output as well.
- Studio Stop discards Play/Run Instance changes. It does not remove existing Edit scripts. Saving test defaults in WEPPY does not change production defaults. Confirm the Publish target and verify that the game works without WEPPY. The publishing guide and asset check do not certify the deployment.
- Review game code that writes DataStore or external services. Studio Stop does not undo external writes. Places in the same Experience can share DataStore, so a private test Place alone does not isolate production data; use a separate test Experience or a deliberately separate data scope.

## Structured Test Session

For ordinary runtime verification, use `test_session_start`. It defaults to Play mode with one client. The scenario is JSON-compatible data, runs sequential steps, and never carries a Luau function body. Choose Run only for an explicit server-only scenario.

Poll `test_session_status` with the returned `sessionId`. The default page contains at most 20 step entries; `stepLimit` cannot exceed 50. Use the opaque `stepCursor` for the next page. Call `test_session_stop` to cancel a non-terminal session.

For UI interaction checks, wait for the target UI, capture semantic UI structure and geometry, then use VirtualInput. `snapshot_gui` may target `{root:"PlayerGui",segments:[]}` for a bounded UI Studio runtime review and records stable node identity, viewport, text fit, ScreenGui layer/inset, and truncation. Keep input delivery and `GuiButton.Activated` observation as separate evidence, and verify server effects in a separate server step. Semantic UI, interaction, and screenshot evidence are recorded separately.

Use a client `query_descendants` step under `{root:"Character",segments:[]}` with a class or name filter to discover engine-generated objects, then `query_instance` to read specific properties. A lookup that returns `truncated` has only partial coverage. A property error identifies the affected property and preserves the other values. A required query with a property error fails its step.

For a button that triggers a server action, use `input_click` to check input, `wait_for_instance` on an object the server creates as a result, and a required assertion for the expected state. A query records the value that was present. When the feature has visible motion, observe the relevant movement on the Play client and compare it with the expected motion. An interaction, a state assertion, and a captured image each provide different evidence.

For a session paused at `await_input`, use `manage_studio.test_session_query` with the current `sessionId` and `stepId` to inspect the same Play client. Pass `query: {action:"query_descendants",args:{path:{root:"Character",segments:[]},className:"AnimationConstraint"}}` for a joint inventory. Read an individual joint with `query_instance` before continuing. These ad hoc reads are separate from the required steps that determine the test result.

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

Older reports remain readable. The current `manage_studio.run_test` request is rejected before profile changes or execution because both legacy paths would install scripts in Edit. If you see `raw_luau_edit_write_forbidden`, express the check as a `test_session_start` scenario. Never retry via an older client or generate a game script to bypass the restriction.

## Screenshots and Video

`manage_camera.screenshot` is Edit-mode only. If unsure, call `manage_studio.play_status` first and proceed only when the state is edit.
For a structured Play screenshot or short video, set `scenario.visualCapture` to `{ "screenshot": true }`, `{ "video": true }`, or both. WEPPY tries the official Studio MCP first and can fall back to native screenshots. Video defaults to the viewport including game UI. Choose `"videoCoverage": "world"` with `"video": true` only when 3D footage without game UI meets the request. If the requested coverage is unavailable, enable Studio as MCP server under Assistant Settings → MCP Servers. The capture belongs to the test run and opens under **Dashboard → Playtest → Automated Test Results**.

On macOS, requesting a live frame during native world recording ends that recording early and retains the clip as partial. For uninterrupted footage with interactive screenshots, enable the official Studio MCP before starting Play.

Request media when it is needed for visual evidence. Set `requiredEvidence.visual` to `true` when every requested capture is needed to pass. An unavailable optional capture leaves the test assertions to determine the result.

## Sync Interaction

Ordinary edit tools target the Edit DataModel. The Test Agent observes and changes the temporary Play runtime. Runtime-only objects and values are discarded when Play ends; they are not copied into the Edit place or sync mirror.

Play pauses change sending from Edit. Do not start full sync during Play. After the last test connection exits, Sync checks the final Edit state against its last confirmed sent state, applies the existing direction and review policy, and then resumes normal change sending. A Play session with no lasting Edit changes should produce no mirror writes. If a conflict or error prevents completion, resolve the reported reason in the Studio Plugin before treating local files as current.

`manage_sync.status_current_place`, the Studio Plugin Sync tab, and the Dashboard Sync details report change sending separately: off, enabled, paused for Play, checking Edit changes, needs attention, or unknown. “Enabled” means normal sending is available; it does not prove every local file is current. A disconnected or unreported session has unknown status.


### Interactive Play input

Use a client step with `action: "await_input"`, `args: {}` and enough `timeoutSeconds` for the interaction. After `test_session_status` shows the step, call `test_session_frame` with its sessionId and stepId. It returns MCP image content and a frameId. Use `test_session_input` with a unique requestId and inputKind. Mouse actions take frameId and image x/y pixels. Keyboard actions take keyCode, and text takes inputText for an already focused game TextBox. Reuse a requestId only for the identical input. Capture a new frame after resizing. Call `test_session_continue` with the same sessionId and stepId when done. Verify the game effect with another frame or assertion.
