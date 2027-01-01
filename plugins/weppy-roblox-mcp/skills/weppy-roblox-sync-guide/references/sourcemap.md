# WEPPY Sourcemap Reference

WEPPY writes a Rojo-style sourcemap for `luau-lsp`. Resolve paths from the [verified mirror root](sync-workflow.md#multi-place).

- A completed full sync refreshes `place_<id>/sourcemap.json`. For a local Place, use its verified folder name.
- `<mirror-root>/sourcemap.json` represents one Place. In the usual `weppy-project-sync/` layout it follows active Place changes. In the integrated layout it changes after a full sync. Reconnecting with Sync Off or transferring a single script does not refresh it.
- `filePaths` are relative to the mirror root and point to script files.

Use the Place file to pin an editor to one Place. Check which Place the root file represents before relying on it. Roblox Explorer reads `_tree.json` and adjacent mirror files for its tree.
