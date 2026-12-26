# Game performance

Start with what the player experiences, the devices the game supports and a scene that reproduces it. Capture a baseline with the current player count, camera, graphics quality and workload. Choose an intervention for the measured cost and repeat that scene under comparable conditions. Use the game's frame-time goal and gameplay requirements to choose distances, update rates and effect budgets. [Roblox performance workflow](https://create.roblox.com/docs/performance-optimization) · [Diagnostic tools](https://create.roblox.com/docs/performance-optimization/identify)

| Symptom | What to measure and try |
|---|---|
| A busy view stutters | Inspect long frames on a target device with the client MicroProfiler. For rendering spikes, check overlapping translucent effects, shadows and repeated meshes. Reuse mesh asset IDs and [scale visual effects](../../weppy-roblox-game-feel-guide/references/studio-vfx.md#scale-effects-by-distance-and-importance) where the scene warrants it. |
| Several players see delayed actions | Inspect server heartbeat and capture the slow step in the server MicroProfiler. Move expensive scans off frame callbacks when a change event will do. Stagger NPC decisions if the game tolerates the delay. Anchor static scenery and use simpler collision geometry where hits and movement remain accurate. |
| Network traffic spikes | Check send/receive data and packet processing. Send the changed inventory entry after a purchase. For an explosion, send the impact position to relevant recipients and let each client create the visuals. Filtering by match or region can reduce traffic. Skipping distant particles after receipt saves local work only. |
| Memory rises with successive rounds | Compare memory and instance counts at the same point after each round. Release references and disconnect listeners that outlive the round. If repeated model creation is expensive, compare reuse against its retained memory cost. |
| The first action takes too long | Measure time to usable input under comparable cache and network conditions. Consider world streaming and selective preloading of first-use assets. Follow [UI authoring and loading](ui-authoring-and-loading.md#load-what-the-player-needs-first). |

Roblox documents the tradeoffs for [scripts, physics, replication, memory and rendering](https://create.roblox.com/docs/performance-optimization/improve). Use the [MicroProfiler](https://create.roblox.com/docs/performance-optimization/microprofiler) to identify work within a slow frame and the [Performance Dashboard](https://create.roblox.com/docs/performance-optimization/monitor) to check trends after publishing.

## Measure animation cost

When many actors repeat a motion, compare [clip playback and live pose calculation](../../weppy-roblox-game-feel-guide/references/game-feel-patterns.md#choose-how-to-play-the-motion) on the same rigs. Keep the same visible actor count, movement and corrections. Note differences such as scanning the scene versus using cached actors.

- Measure first use and retained memory separately. Reuse a loaded track on its Animator when appropriate. Check what remains after actors leave.
- Warm up both versions, vary run order and measure without recording. Compare typical and slow frames. Include engine [animation evaluation](https://create.roblox.com/docs/performance-optimization/microprofiler/tag-table) alongside script work. Elapsed time between callbacks can include unrelated work.
- Report the measured interval and whole-frame time separately. Distinguish a stress test from the expected crowd on a target device. If reducing distant updates, verify that important attack cues remain timely.

## Let clients find candidates and servers decide outcomes

- **Pickup.** The client finds nearby items and highlights the one under the cursor. On interaction it sends the item ID. On the server, bound request frequency and verify that the item exists, is within reach and can be claimed by this player. If two players request it together, claim it once before awarding it. The server can skip continuously scanning each player's view.
- **Attack.** The client can raycast for an aim point or candidate hit and play immediate firing feedback. Check the sender's action state and fire interval on the server before doing more expensive work. Validate the reported origin, range, plausible target position and static obstruction as appropriate for the attack and network latency. The server decides damage. A distant obstacle may be absent from a streaming client's view. [Weapon targeting](https://create.roblox.com/docs/scripting/security/client-server-boundary#weapon-targeting) · [Roblox raycasting](https://create.roblox.com/docs/workspace/raycasting)

For repeated explosions, compare server time spent deciding hits, data sent and long client frames separately. Verify that the same targets take damage and players can still see an incoming threat. Record which metric changed on which device.
