# Asset Library Reference

Use Asset Library for local, inspectable asset round-trips.

1. Choose `scope="place"` unless the user explicitly needs a shared asset. Verify the [library scope](#library-scope) and select the exact Studio with `clientId` for Studio work.
2. Export a selection or Studio path with `manage_assets.export_selection_rbxm` or `manage_assets.export_path_rbxm`.
3. Use `manage_assets.review_model` before registration when model structure or bounds matter.
4. Use `manage_assets.generate_thumbnail` for an existing Asset Library RBXM item. For [supported clips](#animation-clips) and ParticleEmitter or Trail presets, look for a short moving preview in the item details.
5. Use `manage_assets.import_rbxm` to place the reviewed item back into Studio.
6. Verify `assetLibraryAssetId`, scope, intended Place, source path and imported Studio path.

`manage_open_cloud_assets.upload` automatically copies its local source into the selected Asset Library scope and records the Roblox upload lifecycle on that item. For an existing ID, follow the [API key workflow](open-cloud-upload.md#api-key-uploads) to link the source without uploading again or to update the asset when explicitly requested.

## Animation clips

Keep the editable rig and [motion source](../../weppy-roblox-game-feel-guide/references/game-feel-patterns.md#bake-a-repeatable-motion). For a local clip, put the source in the `animations` inbox and rescan the animation category. A model preset can share the same file extension. Check the category before using the item.

- **Preview.** The library accepts `.rbxm` and `.rbxmx` animation sources. The moving thumbnail requires a binary `.rbxm` with one `KeyframeSequence` for a standard R6 or R15 rig. For custom rigs or precise timing, play the clip on the intended rig in a development copy. A temporary Studio clip ID is local to the test.
- **Register.** For an authorized new upload use `manage_open_cloud_assets.upload` with `category="animation"` via the [official Studio MCP or API key](open-cloud-upload.md). The separate Studio-local `manage_assets.upload_asset` handles models, meshes and images. For a managed upload, pass the returned `assetLibraryAssetId` as `libraryAssetId` when checking status.
- **Verify.** Check the final operation, owner and Roblox animation ID. Load the Roblox ID on the target rig in the intended experience. For a Studio check, `manage_animation.load` returns a temporary `trackId` for `manage_animation.play` and `manage_animation.stop`. Separately test playback through the game's own code and check which players see it.

## Library scope

Use the location reported by `manage_settings.get_workspace`. Existing games keep their libraries and IDs. In an integrated project the default library is `asset-library/`, separate from Sync. Use its `projectKey` and the registered `placeKey` or matching `targetId` for Place scope. A filename or Place ID of zero cannot distinguish local files. If the selection disappears or no longer matches, stop and verify it again.

For an integrated library, call `manage_sources.preview` with `projectKey`, current `revision`, `kind: "asset"` and `libraryScope: "place"` with a Place selector, or `libraryScope: "shared"` without a `placeKey`. This works with Sync Off. Omit `libraryScope` to inspect configured game sources. A shared listing can include one item still stored under a Place. Use the item's returned scope, ID and version.

On a new checkout with `sourceReviewRequired`, specify `libraryScope` to browse stored items. The `source_review_required` warning means that adoption and usage are unverified. Do not confirm shared source rules on the user's behalf. Keep edits, uploads and Studio actions on hold until those rules are reviewed.

When the creator chooses a library version for the game, review the exact targets and hash. Read `manage_project.get` first. Send the complete `sources` section with its current revision to `manage_project.configure_sources`, preserving other rules. The asset rule uses `key`, `category`, `targets` and a `libraryRef` containing `scope`, `libraryId`, `sha256` and, for Place storage, `placeKey`. Omit `root` and `path` on that rule. If the chosen version is missing, hold the change. Do not substitute the latest file.

Report storage, selection for the game, observed usage, Roblox ID and permissions separately. A stored candidate may already be in use. Missing scans or failed lookups leave usage or permissions unknown. Only report a denial when confirmed. Choosing or sharing a local version neither uploads it nor grants Roblox access.

The Dashboard lists local items. Removing a game reference keeps the library item and its ID. Deleting a local item does not delete the Roblox asset.
