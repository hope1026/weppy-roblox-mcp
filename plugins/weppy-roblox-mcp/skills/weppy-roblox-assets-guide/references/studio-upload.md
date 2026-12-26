# Studio-local Upload Reference

`manage_assets.upload_asset` uploads a selected or path-based Studio object through Studio-local AssetService. It does not use the Open Cloud credential profile.

For RBXM export and review actions, keep `uploadMode="localOnly"` and `uploadTemporaryAssets=false` unless the user explicitly approves a Roblox upload. Set `uploadTemporaryAssets=true` only after explicit user approval, and state whether the approved path is a whole Model upload or an embedded Mesh or Image fallback.

After upload, verify `assetType`, Creator, Roblox asset ID or URI, `studioUploads[]`, and local Asset Library registration separately. If Studio opens its own upload dialog as a fallback, do not assume that WEPPY received a new asset ID.

For an embedded Mesh or Image, WEPPY can register one shared source once. Check each `studioUploads[]` entry for the creation result and the application result. Keep any ID already issued by Roblox.

In the same Studio session, retry applying an existing ID only when WEPPY can verify the same immutable `Opaque` reference and Creator. An `EditableMesh` or `EditableImage` can change without its object reference changing. If the source is mutable, the URI cannot be verified, or the last application changed a property before failing, compare the current content with the existing ID in Creator Dashboard. Resolve an unknown creation there before considering a new upload. Avoid switching to a whole Model upload to get past a pending item.
