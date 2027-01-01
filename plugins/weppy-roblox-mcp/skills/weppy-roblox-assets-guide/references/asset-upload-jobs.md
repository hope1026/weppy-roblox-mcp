# Asset upload jobs

Use a Pro upload job when the creator wants to review several originals together or resume a saved submission. Resume where the job was created, with the same project, [library selectors](asset-library.md#library-scope), `scope` and `jobId`. For Place scope, pass the same explicit published `placeId`. A local `placeKey` alone cannot authorize a Studio upload. Use Shared for project-wide reuse.

## Prepare and review

1. Call `manage_open_cloud_assets.prepare_upload_job` for a dry run. Set the user or group `creator` in the manifest. Give each item a unique `key`, a `category`, and either the original absolute `filePath` or its `libraryAssetId` from the same scope. Supply a known `expectedPrice` for every item or use the manifest default. Show the file list, Creator, access method, review issues, and maximum total fee. Preparation saves the draft locally without registering assets, uploading files, or writing the ID map.
2. Choose the [API key or official Studio MCP upload method](open-cloud-upload.md) and enable uploads in WEPPY Dashboard before submitting. The API key needs Assets Read and Write for the chosen Creator. Studio needs the published `studioPlaceId`, the appropriate login, `asset:read` and `asset:write`, and an approved source folder. Keep raw keys out of tool arguments and chat. Confirm the [video fee](open-cloud-upload.md#video-upload-requirements) when applicable.
3. Resolve blocking validation issues and review the actual originals. For models, follow the [Asset Library model review](asset-library.md) where a Studio review is available. Obtain the creator's confirmation for every item requiring review. Call `manage_open_cloud_assets.check_upload_job` again after changing the draft, files, or access method, or after restarting WEPPY. Use the latest `approvalToken` from validation to bind the reviewed job to the next operation.

## Submit and resume

1. After the creator approves the exact files, owner, review and maximum fee, call `manage_open_cloud_assets.run_upload_job` with the current `approvalToken`, `confirmUpload: true`, `expectedTotalPrice`, and `reviewedKeys`. An approval token records the validated plan and still requires the creator's confirmation. Use `reviewedKeys: []` when no items need review.
2. Use `manage_open_cloud_assets.list_upload_jobs` and `manage_open_cloud_assets.get_upload_job` to find the original job and inspect saved progress. Call `manage_open_cloud_assets.refresh_upload_job` to check recorded Roblox operations. Keep successful items and their IDs. Use `retryKeys` only for eligible failed items and honor Roblox's `Retry-After` when supplied. In Dashboard, open **Upload jobs** for the same Place or Shared scope and match the Asset Library ID. Keep retries inside that job. Each output must have its own verified Roblox ID.
3. If an item is processing or its outcome is unknown, keep the recorded attempt and check it before continuing. A timeout can still leave an asset in Roblox. When the creator independently verifies the matching original and existing Roblox ID, call `manage_open_cloud_assets.recover_upload_job` with that item's `key`, `robloxAssetId`, and `confirmRecovery: true`. Keep the original Creator and upload method. When the job confirms a Decal that still needs its Image, obtain approval to continue that step with the same source through the original job.

## Save the ID map

Once all items have verified IDs, obtain confirmation and call `manage_open_cloud_assets.write_upload_job` with the current `approvalToken` and `confirmWriteback: true`. WEPPY saves the complete map in one `asset-ids.json` file in the job folder. Map names come from `writeback` or the item `key`. IDs are strings, and a Decal entry uses the Image ID for Studio. Leave the creator's source files, scripts, and Studio instances as they are. Report the saved map, failures or pending items, and original scope. Check moderation and in-game loading separately before using the assets.

See the [MCP action reference](../../weppy-roblox-mcp-guide/references/mcp-actions.md) for exact parameters.
