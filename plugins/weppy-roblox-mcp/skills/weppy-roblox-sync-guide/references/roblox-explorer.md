# Roblox Explorer Reference

The WEPPY Roblox Explorer VSCode extension reads the local sync mirror. It does not talk directly to Roblox Studio for tree data.

## Data Source

Explorer reads the selected Place under the [verified mirror root](sync-workflow.md#multi-place).

```text
<mirror-root>/place_<id>/explorer/
```

It uses service `_tree.json` files plus adjacent synced script, props, and value files to render the tree and resolve file opens.

The Explorer tree source and the generated sourcemap have different roles: Explorer renders `_tree.json`, while `luau-lsp` uses the sourcemap for script file resolution.

## What To Check

- Confirm the exact Place folder before interpreting Explorer output. A local Place ID of zero can match multiple documents.
- If Explorer looks stale, verify sync status and whether the active sync root changed.
- Collision suffixes such as `~1` are path identity, not display decoration.
- File watch refresh depends on the mirrored files changing; plugin disconnection or play-mode suppression can make Explorer appear unchanged.

## User Guidance

When using Explorer as evidence, describe the synced path and place ID. If a user expects Studio state but Explorer shows old data, check sync status before editing local files.
