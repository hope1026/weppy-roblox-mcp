# Asset Library Reference

Use Asset Library for local, inspectable asset round-trips.

1. Choose `scope="place"` unless the user explicitly needs a shared asset.
2. Export a selection or Studio path with `manage_assets.export_selection_rbxm` or `manage_assets.export_path_rbxm`.
3. Use `manage_assets.review_model` before registration when model structure or bounds matter.
4. Use `manage_assets.generate_thumbnail` for an existing Asset Library RBXM item. For [supported clips](#animation-clips) and ParticleEmitter or Trail presets, look for a short moving preview in the item details.
5. Use `manage_assets.import_rbxm` to place the reviewed item back into Studio.
6. Verify `assetLibraryAssetId`, scope, Place ID, source path, and imported Studio path.

`manage_open_cloud_assets.upload` automatically copies its local source into the selected Asset Library scope and records the Roblox upload lifecycle on that item. For an existing ID, follow the [API key workflow](open-cloud-upload.md#api-key-uploads) to link the source without uploading again or to update the asset when explicitly requested.

## Animation clips

Keep the editable rig and [motion source](../../weppy-roblox-game-feel-guide/references/game-feel-patterns.md#bake-a-repeatable-motion). For a local clip, put the source in the `animations` inbox and rescan the animation category. A model preset can share the same file extension. Check the category before using the item.

- **Preview.** The library accepts `.rbxm` and `.rbxmx` animation sources. The moving thumbnail requires a binary `.rbxm` with one `KeyframeSequence` for a standard R6 or R15 rig. For custom rigs or precise timing, play the clip on the intended rig in a development copy. A temporary Studio clip ID is local to the test.
- **Register.** For an authorized new upload use `manage_open_cloud_assets.upload` with `category="animation"` via the [official Studio MCP or API key](open-cloud-upload.md). The separate Studio-local `manage_assets.upload_asset` handles models, meshes and images. For a managed upload, pass the returned `assetLibraryAssetId` as `libraryAssetId` when checking status.
- **Verify.** Check the final operation, owner and Roblox animation ID. Load the Roblox ID on the target rig in the intended experience. For a Studio check, `manage_animation.load` returns a temporary `trackId` for `manage_animation.play` and `manage_animation.stop`. Separately test playback through the game's own code and check which players see it.

## Library scope

The Dashboard lists these local Asset Library items. It does not query the complete Roblox inventory for a user or group.

Local Asset Library deletion removes only the Asset Library-owned local item. It never means remote Roblox asset deletion.
