# Open Cloud Upload Reference

## Roblox Studio MCP for local file uploads

Use `manage_open_cloud_assets.capabilities` to check the supported category and extension. Then use `manage_open_cloud_assets.upload` with `provider="studio"`, the category, original file path, and the published target `placeId`. Mesh uses the API key method. Before submitting, show the file, Place and its Roblox user or group owner. The login determines upload permissions. The owner of the game open in Studio owns the uploaded asset.

When a creator uses this method for the first time or Studio reports a missing setting, give the relevant steps in the creator's language using the editor's menu labels:

1. In WEPPY Dashboard, open **Assets → Open settings** and turn on **Allow uploads to Roblox**. Then open the published game in Roblox Studio. If the game is still a local file, publish it to Roblox first. It can stay private.
2. Click **MCP** in the bottom-right corner. In **MCP Servers**, turn on **Enable Studio as MCP server**. If the bottom-right button is missing, open **Assistant → … → Manage MCP Servers**.
3. In the same settings window, open **MCP Permissions → Publish & manage assets** and enable **asset:read** and **asset:write**.
4. Under **Open Cloud upload directories** (or **Upload folders**), select **Add directory**, choose the folder containing the original file, and click **Save**.

For assets managed in Asset Library, approve the current Place's `assets` root once for all of its categories. For shared assets, approve the `shared-assets` root. The Dashboard upload window shows the exact folder with a copy button and selects the registered original by default. When uploading with the WEPPY tool, use the actual path of the registered original after Rescan. For an external original, ask the creator to approve the folder that contains it. [Asset Library folders](asset-library.md)

Explain the editor action needed for the specific connection, scope, or folder error. WEPPY connects to the enabled Studio using the user's Roblox login. Keep the original in a folder the user approved. Continue once the user has finished the required setup. [Enable the Studio connection](https://create.roblox.com/docs/studio/mcp#enable-the-mcp-server-in-studio) · [Grant asset permissions and approve folders](https://create.roblox.com/docs/studio/mcp-open-cloud#manage-permissions)

For Decal, once the Decal ID is available, ask the user to continue with the same original file if the texture image is still needed. Use `continueDecal=true` to resume that step.

Use `manage_open_cloud_assets.operation_status` with `libraryAssetId`, `category`, and the original scope and Place to check the same upload. When creation is unconfirmed, use the Asset Library's recovery flow after verifying the existing asset in Roblox. A connection error or missing response can leave a permanent asset, so keep the original attempt and avoid another submission.

## Video upload requirements

Roblox charges 2,000 Robux per video through either upload method. Before calling `manage_open_cloud_assets.upload`, show the file, Creator, upload method, and total Robux charge. Ask for approval covering that file and charge, then pass `expectedPrice: 2000` for the approved request. If the result is unclear, check its saved operation before proposing another paid submission. [Roblox video upload requirements](https://create.roblox.com/docs/ui/video-frames#upload-videos)

Use MP4 or MOV, at most 5 minutes and 4096 × 2160 pixels. Roblox requires uploaders to be at least 13 and identity verified, and the uploader needs permission to use the video. WEPPY allows up to 20 MB through Studio MCP or 20 MiB through its API key upload route. In Dashboard, the Video upload dialog shows the fee and the requirements before submission.

## API key uploads

1. Choose `scope="place"` for the current game or `scope="shared"` for project-wide reuse. Place scope uses the current runtime Place ID unless `placeId` is provided and fails before upload when no Place is available.
2. Call `manage_open_cloud_assets.preflight` to check the upload toggle, credential authentication, Assets Read/Write, Creator target, and optional file readiness without uploading.
3. Call `manage_open_cloud_assets.credential_status` only when credential profile metadata is also needed, without exposing the raw API key.
4. Call `manage_open_cloud_assets.capabilities` and confirm the file extension and category pair.
5. Confirm Creator type and ID, ownership intent, and expected upload fee when required.
6. Use `manage_open_cloud_assets.upload` for a new remote asset. It copies the source into the selected Asset Library scope, tracks upload or processing state, and returns the stable Asset Library ID with Roblox metadata.
7. Use `manage_open_cloud_assets.link` when a non-Decal Roblox asset already exists. It verifies the remote asset and connects the existing ID to the local source without another upload. The link action rejects Decal wrapper IDs because the Asset Library requires the backing Image asset ID. Do not call `upload` to backfill an existing ID.
8. Use `manage_open_cloud_assets.update` only when the user explicitly asks to change an existing asset ID.
9. Use `manage_open_cloud_assets.operation_status` when a standalone operation must be checked. The Dashboard also resumes bounded status refresh for Asset Library items that remain in processing.
10. Verify `assetLibraryAssetId`, Roblox asset ID and URI, operation status, Creator, scope, and the preserved local source.

The Dashboard lists local Asset Library items, not every asset owned by the Roblox user or group. WEPPY does not expose remote Roblox asset deletion, archive, or restore actions. Never pass a raw API key in tool parameters, logs, or skill output.
