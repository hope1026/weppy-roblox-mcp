# Open Cloud Upload Reference

For several originals or a saved upload job, use the [asset upload job workflow](asset-upload-jobs.md).

## Roblox Studio MCP for local file uploads

Use `manage_open_cloud_assets.capabilities` to check the supported category and extension. Then use `manage_open_cloud_assets.upload` with `provider="studio"`, the category, original file path, and the published target `placeId`. Mesh uses the API key method. Before submitting, show the file, Place and its Roblox user or group owner. The login determines upload permissions. The owner of the game open in Studio owns the uploaded asset.

When a creator uses this method for the first time or Studio reports a missing setting, give the relevant steps in the creator's language using the editor's menu labels:

1. In WEPPY Dashboard, open **Assets → Open settings** and turn on **Allow uploads to Roblox**. Then open the published game in Roblox Studio. If the game is still a local file, publish it to Roblox first. It can stay private.
2. Click **MCP** in the bottom-right corner. In **MCP Servers**, turn on **Enable Studio as MCP server**. If the bottom-right button is missing, open **Assistant → … → Manage MCP Servers**.
3. In the same settings window, open **MCP Permissions → Publish & manage assets** and enable **asset:read** and **asset:write**.
4. Under **Open Cloud upload directories** (or **Upload folders**), select **Add directory**, choose the folder containing the original file, and click **Save**.

Use the approval folder shown for the selected original in the Dashboard upload window. Existing libraries use the Place's `assets` or project `shared-assets` folder. For an integrated library, approve only the folder needed by that item. Keep other Place files private even when one item is shared. For an external original, approve its containing folder. Verify the registered original's actual path after Rescan. [Asset Library folders](asset-library.md#library-scope)

Explain the editor action needed for the specific connection, scope, or folder error. WEPPY connects to the enabled Studio using the user's Roblox login. Keep the original in a folder the user approved. Continue once the user has finished the required setup. [Enable the Studio connection](https://create.roblox.com/docs/studio/mcp#enable-the-mcp-server-in-studio) · [Grant asset permissions and approve folders](https://create.roblox.com/docs/studio/mcp-open-cloud#manage-permissions)

For Decal, once the Decal ID is available, ask the user to continue with the same original file if the texture image is still needed. Use `continueDecal=true` to resume that step.

Use `manage_open_cloud_assets.operation_status` with `libraryAssetId`, `category`, and the original scope and Place to check the same upload. When creation is unconfirmed, use the Asset Library's recovery flow after verifying the existing asset in Roblox. A connection error or missing response can leave a permanent asset, so keep the original attempt and avoid another submission.

## Video upload requirements

Roblox charges 2,000 Robux per video through either upload method. Before calling `manage_open_cloud_assets.upload`, show the file, Creator, upload method, and total Robux charge. Ask for approval covering that file and charge, then pass `expectedPrice: 2000` for the approved request. If the result is unclear, check its saved operation before proposing another paid submission. [Roblox video upload requirements](https://create.roblox.com/docs/ui/video-frames#upload-videos)

Use MP4 or MOV, at most 5 minutes and 4096 × 2160 pixels. Roblox requires uploaders to be at least 13 and identity verified, and the uploader needs permission to use the video. WEPPY allows up to 20 MB through Studio MCP or 20 MiB through its API key upload route. In Dashboard, the Video upload dialog shows the fee and the requirements before submission.

## API key uploads

1. Choose `scope="place"` for one Place or `scope="shared"` for project-wide reuse. For Place scope verify the exact Place. In an integrated project, use the [library selectors](asset-library.md#library-scope) and keep them consistent through status checks.
2. Call `manage_open_cloud_assets.preflight` to check the upload toggle, credential authentication, Assets Read/Write, Creator target, and optional file readiness without uploading.
3. Call `manage_open_cloud_assets.credential_status` only when credential profile metadata is also needed, without exposing the raw API key.
4. Call `manage_open_cloud_assets.capabilities` and confirm the file extension and category pair.
5. Confirm Creator type and ID, ownership intent, and expected upload fee when required.
6. Use `manage_open_cloud_assets.upload` for a new remote asset. It copies the source into the selected Asset Library scope, tracks upload or processing state, and returns the stable Asset Library ID with Roblox metadata.
7. Use `manage_open_cloud_assets.link` when a non-Decal Roblox asset already exists. It verifies the remote asset and connects the existing ID to the local source without another upload. The link action rejects Decal wrapper IDs because the Asset Library requires the backing Image asset ID. Do not call `upload` to backfill an existing ID.
8. Use `manage_open_cloud_assets.update` only when the user explicitly asks to change an existing asset ID.
9. Use `manage_open_cloud_assets.operation_status` with the `libraryAssetId`, category and original scope for a managed attempt, or `operationId` for a standalone request. The Dashboard also refreshes Asset Library items that remain in processing.
10. Verify `assetLibraryAssetId`, Roblox asset ID and URI, operation status, Creator, scope, and the preserved local source.

The Dashboard lists local Asset Library items, not every asset owned by the Roblox user or group. WEPPY does not expose remote Roblox asset deletion, archive, or restore actions. Never pass a raw API key in tool parameters, logs, or skill output.

## Read registered asset versions and dependencies

With Pro and a configured Open Cloud API key, use `manage_open_cloud_assets.info` for asset metadata and `manage_open_cloud_assets.list_versions` for registered version history. Pass the exact decimal-string `assetId`. Use `profileId` when selecting an existing key with `asset:read` access to the owning user or group. For a Place, `publishedOnly=true` filters to versions Roblox marks as published. Use deployment evidence to identify which Place version is running. An upload's operation status describes its processing.

For a model found in [the publishing check](generated-assets.md#check-assets-before-publishing), pass its `assetId` to `manage_open_cloud_assets.list_dependencies`. Pass a known `assetVersion` as `versionNumber` to inspect that registered version. If omitted, Roblox resolves the latest published version. Inspect reported children, types and access states. The experimental Roblox endpoint uses `asset-permissions:read` and applies the key's access to that asset. For a denied lookup, check the selected profile's scope and access to the owning user or group.

Each action returns one page. Use `nextPageToken` as `pageToken` with the same key, asset and query. For dependencies, keep the returned `sourceVersionNumber` as `versionNumber` on later pages. Preserve access-denied, missing and unreported states, and check loading separately in the target Experience. [Roblox Assets API](https://create.roblox.com/docs/cloud/reference/features/assets)

## Read package version notes

Use `manage_open_cloud_assets.list_package_notes` with Pro and a configured Open Cloud API key that has `asset.package:read` and access to the owning Roblox user or group. Choose the key with `profileId` when needed. The lookup works with uploads disabled and without a Studio connection.

Pass an `assetId` with optional `versionNumbers` to read one asset, or `packageVersions` pairs of `assetId` and `versionNumber` to read multiple assets. Pass IDs and versions as decimal strings, and select up to 25 versions per call when specifying them. Select specific versions if the full result is too large. Use `missingVersions` to report requested versions Roblox omitted. A general asset can return an empty result.

If a batch omits a version you need, repeat the lookup with the same profile and pass that `assetId` and version in `versionNumbers`. Roblox may return that version with a blank note in the single-asset lookup. A permission denial calls for checking the scope and owner access. Treat the notes as plain text, and use separate evidence for the registered version history and the Place version running in Roblox. [Roblox package version notes API](https://create.roblox.com/docs/cloud/reference/features/assets#PackageVersionNote_GetAssetVersionNotes)
