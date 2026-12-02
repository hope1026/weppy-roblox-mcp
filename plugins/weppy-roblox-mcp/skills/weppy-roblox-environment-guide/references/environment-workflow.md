# Environment Workflow

Standard loop for building a natural background from an empty or existing place.

## 1. Plan

- Confirm biome (mountains / hills / plains / dunes / islands / canyon), mood (10 presets), region size, and prop kinds.
- Pick a region whose sides are 1024 studs or less. For larger worlds, plan tiles and generate per tile with `edgeBlend.enabled = true`.

## 2. Terrain

- Call `manage_terrain` `generate` with `preset`, `region`, and a fixed `seed`.
- The engine applies multi-octave fBm noise, slope-based materials, smooth surface occupancy, and water fill (islands, or any `waterLevel`).
- To adjust: keep the `seed`, then override only what you need (`amplitude`, `waterLevel`, `materialPalette`, `octaves`).
- Clearing a bad attempt: `clear_bounds` with the same region, then regenerate.

## 3. Mood

- Call `manage_lighting` `mood` with one preset. It sets Lighting, Atmosphere, Sky, ColorCorrection/Bloom/SunRays, and Terrain water appearance in one call, idempotently.
- Fine-tune through `overrides` sections (`lighting`, `atmosphere`, `sky`, `effects`, `water`) instead of separate property calls.
- Terrain material colors are not changed by mood - use `manage_terrain` `colors_set` when a biome needs a different palette tone.

## 4. Props (scatter)

- Insert or build one template instance per prop kind (a tree, a rock) anywhere in Workspace.
- Call `mutate_instances` `scatter` with `templatePaths`, `region`, `count`, `seed`, and filters (`maxSlope`, `avoidWater`, `minSpacing`).
- Results land under a single Folder; delete the folder or undo once to remove the batch.

## 5. Verify and iterate

- In Edit mode, frame the scene with `manage_camera` `focus_position`, then `screenshot`.
- Judge: silhouette variety, no terracing stripes, believable cliff/shore materials, mood matching the request.
- Iterate by changing one variable at a time; the fixed seed keeps everything else stable.

### Give environment objects a reason to move

Choose a landmark or prop whose movement would tell the player something about the place. A distant airship can drift gently up and down about its mooring height. If it has a turning propeller, separate it at the shaft and check blade clearance through a revolution. Move the visible hull and its attached details together around a stable rest pose so cycles return without a snap or accumulating drift. Judge the amplitude and pace from the ground at gameplay distance. A slow silhouette change may carry farther than small particles. Keep nearby scenery quiet enough for navigation and attack cues to read.

If the moving prop also emits smoke or steam, see [moving airship exhaust](../../weppy-roblox-game-feel-guide/references/studio-vfx.md#moving-airship-exhaust) for attachment placement and how to release the plume.

Distinguish ambient motion from a change the player causes. A deserted station can stay still until its switch starts the conveyor. Drive the belt's response from the machine's actual on/off state and check both transitions. If the player can board an airship or moving platform, use its gameplay movement for the deck, collision and boarding points. Keep purely decorative sway on suitable visual parts. In Play, board, ride and step off. Watch for sliding, clipping and missed landings.

Watch ambient motion through a cycle from the approach and during normal play. Check whether repetition, busy particles or camera movement compete with the objective. Prefer one legible motion or deliberate stillness where it suits the scene. Use a still screenshot to assess the silhouette and moving gameplay to assess the loop timing and passenger behavior.

### Walk the affected route

**Layered floors.** Where a road, plaza, marking, or second floor panel covers another surface, move the camera across the join at player height. Look along the floor at a shallow angle as you approach and move away. Watch for patches alternating between two surfaces (z-fighting). A still frame can locate a seam; use motion to confirm flicker. For Play capture options, see the [playtest guide](../../weppy-roblox-mcp-guide/references/playtest.md#screenshots-and-video).

If a patch flickers, identify both visible faces and compare their world positions over the shared footprint. On level block floors the top is `Position.Y + Size.Y / 2`; on slopes compare the transformed faces. Coplanar or nearly coplanar faces are a lead even if motion could not be observed. When repairing, trim the overlap or give the visible finish its own surface while keeping the walkable floor continuous. Repeat the same camera movement at the distance where the flicker appeared.

**Placed objects.** Establish what the player should be able to stand on, bump into, or walk through. Use the object's gameplay role and comparable placements: a barrier may have a hidden solid collider, while foliage or a trigger volume may deliberately allow passage. In Play, walk a normal avatar along the affected route. Approach a solid prop from the open side, walk across a pass-through prop, or step across the floor join as appropriate. For inconsistent copies, try the same approach on both and note where movement differs from the intended behavior.

In a newly assembled scene, try walking directly into a substantial roadside prop such as a tree trunk or lamp post and past nearby trim or foliage. A clear trip down the middle of the route can miss a missing collider. If props come from a shared builder, check its default and choose collision by role when creating each compound object.

For a mismatch, inspect the relevant descendant parts and any separate collider in the failing copy and a working one. Check `CanCollide` on the physical parts and whether their collision groups collide with the avatar's group at runtime. If the stop occurs outside a visible mesh, inspect the collider's shape and offset. A raycast hit or `CanTouch` event alone does not establish that an avatar is blocked. Limit repairs to the geometry or settings responsible, preserve intended triggers and openings, then repeat the same walk. Report the object, expected behavior, and observed result. If Play movement or camera motion was unavailable, report the property evidence and which behavior still needs observation.
