# Sync Format Reference

WEPPY uses nested directories for both v2 and v3 mirrors. New empty Places use v3. Keep existing v2 files in their current format. A folder change does not authorize a format conversion.

## Directory Shape

```text
<mirror-root>/
└── place_<id>/
    ├── explorer/
    │   ├── Workspace/
    │   │   ├── _tree.json
    │   │   ├── Part/
    │   │   │   └── Part.props.json
    │   │   └── MyScript/
    │   │       └── MyScript.server.luau
    │   └── ServerScriptService/
    │       └── _tree.json
    ├── .sync-meta.json
    └── .sync-index.json
```

## File Names

- Props: `{Name}/{Name}.props.json`
- Script: `{Name}/{Name}.server.luau`, `{Name}/{Name}.client.luau`, or `{Name}/{Name}.module.luau`
- Value: `{Name}/{Name}.value.json`
- Folder/container: directory plus `_tree.json` from the parent service tree.

## `_tree.json`

`_tree.json` is stored per service root at `explorer/{ServiceName}/_tree.json`. It records the hierarchy. For v3, check `.sync-meta.json` for sync times. Only v2 trees carry `syncedAt`.

## Collision Encoding

Same-name siblings use collision suffixes such as `SpawnLocation~1`. Literal `~` characters are escaped as `~~`.

## Binary Strings

Non-UTF-8 Roblox string values use a `{ "__type": "BinaryString", "encoding": "base64", "data": string, "byteLength": number }` marker. Preserve the marker for round-trip and report only path, scope, key, and byte length in diagnostics; never print raw binary data.
