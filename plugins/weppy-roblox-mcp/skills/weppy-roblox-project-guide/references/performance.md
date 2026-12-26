# Game performance

Start with the player-visible symptom, the supported devices and a scene that reproduces it. Capture a baseline with the same camera, player and object counts, action, graphics quality, streaming state, and window focus. Choose a change for the measured cost and repeat that scene. Use the game's frame-time goal and gameplay requirements to choose distances, update rates and effect budgets. Keep small edits focused on the affected behavior. [Roblox performance workflow](https://create.roblox.com/docs/performance-optimization) · [Diagnostic tools](https://create.roblox.com/docs/performance-optimization/identify)

| Symptom | What to measure and try |
|---|---|
| A busy view stutters | Inspect long frames on a target device with the client MicroProfiler. For rendering spikes, inspect repeated meshes, overlapping translucent effects and shadow-casting lights in that view. [Scale visual effects](../../weppy-roblox-game-feel-guide/references/studio-vfx.md#scale-effects-by-distance-and-importance) while preserving readable attack cues and landmarks. |
| The HUD stutters on updates | Check the cost of rebuilding lists, layout and text. Reuse existing UI rows or cache stable lookups when that helps, and update changed values when state arrives. Check initial display and cache invalidation after a screen or player state changes. |
| Several players see delayed actions | Inspect server heartbeat and capture the slow step in the server MicroProfiler. Move expensive scans off frame callbacks when a change event will do. Stagger NPC path requests and decisions if the game tolerates the delay. Anchor fixed scenery and use simpler collision geometry where hits and movement remain accurate. [Check the player's route](../../weppy-roblox-environment-guide/references/environment-workflow.md#walk-the-affected-route). |
| Network traffic spikes | Check send/receive data and packet processing. Send the changed inventory entry after a purchase. For an explosion, send the impact position to relevant recipients and let each client create the visuals. Filtering by match or region can reduce traffic. Skipping distant particles after receipt saves local work only. |
| Memory rises with successive rounds | Compare memory and instance counts at the same point after each round. Release references, listeners and owned effects that outlive the round. Check whether loops, lights, emitters or sounds from an earlier scene are still active. If repeated creation is expensive, compare reuse against its retained memory cost. |
| The first action takes too long | Measure time to usable input under comparable cache and network conditions. Consider world streaming and selective preloading of first-use assets. Follow [UI authoring and loading](ui-authoring-and-loading.md#load-what-the-player-needs-first). |

Roblox documents the tradeoffs for [scripts, physics, replication, memory and rendering](https://create.roblox.com/docs/performance-optimization/improve). Use the [MicroProfiler](https://create.roblox.com/docs/performance-optimization/microprofiler) to identify work within a slow frame. For trends after publishing, compare equivalent periods and device groups. Investigate specific sessions when the aggregate leaves a question about which players were affected. [Performance Dashboard](https://create.roblox.com/docs/performance-optimization/monitor) · [Published Roblox data](../../weppy-roblox-mcp-guide/references/production-analytics.md)

## Compare the cost of repeated content

1. **Creation and first use.** Measure server construction and time until the client can see or use the content. Record data received, local construction and the first load separately where the profiler exposes them. Compare a cold start and a repeat visit when asset loading could explain the difference.
2. **Steady play.** Record instance counts, memory, draw calls, triangles and frame times as separate observations. Compare typical and slow frames. Many MeshParts can share a mesh and appearance while each still has its own instance and lifecycle. Compare `MeshContent` and the effective appearance from `SurfaceAppearance`, texture or material, then check actual client render stats. [Inspect mesh reuse](../../weppy-roblox-assets-guide/references/generated-assets.md#inspect-mesh-reuse) · [Roblox draw calls](https://create.roblox.com/docs/performance-optimization/improve#draw-calls)
3. **Transition.** Measure a representative burst of swaps. Preparing variants ahead trades retained instances and memory for faster switching. Creating only the active variant can lower retained cost and make transitions slower. Consider prewarming a likely next variant when the transition matters and the budget allows.
4. **Cleanup.** Count what remains after the content is removed, hidden, streamed out or replaced. Check that delayed loads and callbacks cannot restore an old appearance. Repeat the transition enough times to detect retained memory or instances.

Use equivalent finished appearances when comparing approaches. Record whether meshes are registered, temporary or editable. Any change in content identity or appearance can affect batching, so repeat the render comparison with the registered assets intended for play. Record frame caps and background throttling separately. Studio device emulation uses the host machine and is useful for reproducing layout and workload. Verify frame time, memory and loading in the Roblox client on a representative supported device before making a hardware claim. [Test on hardware](https://create.roblox.com/docs/performance-optimization/test-on-hardware) · [Collect Studio playtest metrics](../../weppy-roblox-mcp-guide/references/playtest.md#collect-performance-evidence)

## Check collision groups in the right world

Use Pro `manage_physics.get_groups` to look up the groups in the selected Studio. For a `WorldModel`, pass its unique path in `worldRoot`, for example `{"path":"game.StarterGui.Preview.Viewport.PreviewWorld"}`. Omitting `worldRoot` uses `Workspace`. Read `collisionGroupSourcePath` to see whether a `WorldModel` uses its own groups or shares Workspace groups.

When group changes are in scope, pass the same world to `manage_physics.register_group` or `manage_physics.set_collidable`. A shared `WorldModel` delegates reads to Workspace. Direct a change to Workspace only when the shared change is intended. Exercise the actual collision or raycast under the gameplay conditions afterward.

## Audit collision geometry

Use Pro `manage_physics.audit_geometry` in Edit mode on the relevant MeshPart or PartOperation selection or a unique `sourcePath`. Use `worldRoot` for a WorldModel. Compare `CollisionFidelity` and Tunable's `CollisionPrecision` with `comparisonPath` when checking a copy or a mesh replacement. A property read establishes the recorded setting.

For a gap, doorway or actual contact surface, pass up to eight `geometryProbes` with the audited part `path`, world-space `origin`, finite-length `direction` and `expected` hit or miss. Read the probe's collision and query eligibility and treat a hit or miss as evidence for that segment. To inspect the shape visually, enable **Collision fidelity** from the Studio viewport's Visualization Options and check the target yourself. Record the capture separately from the engine ray result. [Roblox collision fidelity](https://create.roblox.com/docs/reference/engine/enums/CollisionFidelity)

## Check streaming on a round trip

Use Pro `workspace_state.streaming_readiness` in Edit mode to read Workspace streaming settings and inspect relevant models and client source hints. Choose the affected `sourcePath` to narrow the scan. Review large Atomic or Persistent models and scripts that access Workspace before a target arrives. Look at truncation, and check the scripts' actual runtime behavior before treating a hint as a defect.

Use [a structured Play session](../../weppy-roblox-mcp-guide/references/playtest.md#structured-test-session) in a verified test copy. Use normal player movement along the affected route. Add an `observe_streaming_zone` step at each checkpoint with `target.role="client"` and `target.clientId="client-1"`. Set `markerPath` to a structured path to a unique Workspace BasePart, and supply the zone's `center` in world coordinates and the player's proximity `radius`. That radius defines the test's observation zone. Record the engine streaming radius separately.

In one run, check `expected: present` on the first visit, `absent` outside the zone, and `present` on return. Confirm separately that the server kept the marker. If the client retains it outside the zone, report the observed location, marker state, and time limit. Stream-out timing can vary. Use the same path and conditions in the next run. [Roblox Instance Streaming](https://create.roblox.com/docs/workspace/streaming)

## Measure animation cost

When many actors repeat a motion, compare [clip playback and live pose calculation](../../weppy-roblox-game-feel-guide/references/game-feel-patterns.md#choose-how-to-play-the-motion) on the same rigs. Keep the same visible actor count, movement and corrections. Note differences such as scanning the scene versus using cached actors.

- Measure first use and retained memory separately. Reuse a loaded track on its Animator when appropriate. Check what remains after actors leave.
- Warm up both versions, vary run order and measure without recording. Compare typical and slow frames. Include engine [animation evaluation](https://create.roblox.com/docs/performance-optimization/microprofiler/tag-table) alongside script work. Elapsed time between callbacks can include unrelated work.
- Report the measured interval and whole-frame time separately. Distinguish a stress test from the expected crowd on a target device. If reducing distant updates, verify that important attack cues remain timely.

## Let clients find candidates and servers decide outcomes

- **Pickup.** The client finds nearby items and highlights the one under the cursor. On interaction it sends the item ID. On the server, bound request frequency and verify that the item exists, is within reach and can be claimed by this player. If two players request it together, claim it once before awarding it. The server can skip continuously scanning each player's view.
- **Attack.** The client can raycast for an aim point or candidate hit and play immediate firing feedback. Check the sender's action state and fire interval on the server before doing more expensive work. Validate the reported origin, range, plausible target position and static obstruction as appropriate for the attack and network latency. The server decides damage. A distant obstacle may be absent from a streaming client's view. [Weapon targeting](https://create.roblox.com/docs/scripting/security/client-server-boundary#weapon-targeting) · [Roblox raycasting](https://create.roblox.com/docs/workspace/raycasting)

For repeated explosions, compare server time spent deciding hits, data sent and long client frames separately. Verify that the same targets take damage and players can still see an incoming threat. Record which metric changed on which device.
