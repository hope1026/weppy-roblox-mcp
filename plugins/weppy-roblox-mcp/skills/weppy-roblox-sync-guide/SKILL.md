---
name: weppy-roblox-sync-guide
description: Use when working with WEPPY Roblox MCP Studio-local sync, effective policy, single-source scripts, selected one-time sync, bidirectional file mirrors, multi-place project folders, conflicts, reverse apply and delete safety, sourcemaps, detector recovery, or Roblox Explorer context.
---

# WEPPY Roblox Sync Guide

## Overview

Use this skill when local files and Roblox Studio state must stay aligned through WEPPY sync. Load only the reference that matches the sync problem.

## Workflow

1. Identify the exact Studio, Place and local file in [Sync workflow](references/sync-workflow.md). A project or named environment is optional. For registered scripts use the verified game source. Other scripts keep their Place mirror.
2. When Sync is Off, keep it off for direct edits. Use `manage_sync.preview_once` and `manage_sync.sync_once` for a one-time transfer, including [applying a requested change to a mapped source](references/sync-workflow.md#project-source-apply). Start continuous Sync in Edit mode. Sync policy editing stays in the Studio plugin.
3. Check the effective direction and apply mode before writing. On Pro use `manage_sync.status_current_place` and `manage_sync.policy`. On Basic inspect the plugin or Dashboard and use Studio → local for selected transfers.
4. Edit one side once. Use Studio for `forward`, the verified local file for `reverse`, and choose one side for `bidirectional`. Do not copy registered code into the mirror.
5. Wait for Edit mode and reconciliation after play. Report pending items separately from verified changes.
6. For a requested scalar Value edit or a conflict, read [Conflict review](references/conflicts.md) before choosing a writer. Link the live Studio observation and the local version to this task, then check the confirmed result.
7. Confirm destructive local deletes before applying them to Studio unless delete auto-apply was explicitly enabled.
8. Verify by checking sync status, changed files, sourcemaps, and Roblox Explorer when relevant.

## References

- `references/sync-workflow.md`: status, effective policy, workflow scopes, apply modes, and runtime lifecycle.
- `references/sync-format.md`: nested directories and file names in v2 and v3 mirrors.
- `references/conflicts.md`: direction enforcement and conflict resolution.
- `references/sourcemap.md`: Place sourcemaps and `luau-lsp` integration.
- `references/roblox-explorer.md`: VSCode Explorer view over the sync mirror.

## Guardrails

- Do not start sync while Studio is in play mode.
- Do not claim that MCP or the Dashboard can edit Sync policy.
- Do not migrate or delete old sync roots automatically.
- Check the [verified mirror root](references/sync-workflow.md#multi-place) and the selected Place's `place_*` folder before editing.
- Do not treat `__MCP_*` temporary test instances as synced game content.
