# Sync Conflict Reference

Sync conflict handling follows direction policy. Do not resolve by guessing which side is newer without checking the direction and conflict payload.

In the Studio plugin, `Review Changes` counts local edits awaiting manual application. `Review Conflicts` counts divergent Studio/local edits. Open a conflict's comparison before choosing a side. Repeated reports of unchanged conflict content stay in the review list instead of opening new dialogs.

## An AI task changing a tracked Value

Use this sequence when the user specifies a new value for an existing IntValue, NumberValue, BoolValue or StringValue, and the connected Studio and server support conflict review for the active bidirectional properties scope. A Lua variable inside a script is a different artifact.

1. Check the intended Place and its effective Sync policy. Read the target's `Value` with `manage_properties.get` in Studio Edit mode while establishing the task. Keep the returned value and `studioObservationId` together. This short-lived token belongs to this Studio instance and observation. A value changed and changed back, an ancestor move or a replacement object can invalidate it.
2. Read the same Place and instance with `manage_sync.read_file`, passing `artifact` as `value`. Keep its content and `contentHash`. Preserve its class and scalar type. If the Studio or local version changed while establishing the task, review the latest state before writing.
3. Write the new JSON text with `manage_sync.write_file` for the same Place, instance and artifact. Pass a `resolutionIntent` containing this edit's stable `taskId`, the local hash as `expectedFileHash`, and the live Studio read as `expectedStudioValue` and `studioObservationId`. Use that local write as the task's single writer. Reuse the same intent and target for a retry. A missing or expired observation leaves the choice for review; obtaining a new token on behalf of an older edit would lose its original observation time.
4. Before reporting success, read `manage_sync.status_current_place` for the intended Place and match the task, path and revision to the reported conflict review. A successful write confirms the local file was written. A recent confirmed resolution can be reported with its applied value and recovery availability. With manual application, describe the pending proposal in the Studio Sync tab. An unresolved divergence should name the available outcomes, such as keeping the later 180 coins or applying the requested 120. If disconnected, or if status cannot identify this task's outcome, report that application is unconfirmed.

In a supported review session, a later Studio edit stays independent of the AI's earlier task. For example, once 120 is confirmed on both sides, a Studio-only change to 180 follows normal Sync direction. If both sides edit different simple properties with a known common baseline, use the reported merged proposal and effective apply mode. Recovery and manual decisions belong to the Sync tab. The Overview tab shows important outcomes and current selection.

## Enforcement

Studio to file:
- `forward` and `bidirectional` categories write Studio changes to local files.
- `reverse` categories do not write Studio changes to files; the local state is queued to restore Studio.

File to Studio:
- `reverse` and `bidirectional` categories become reverse pending changes.
- `forward` categories are treated as local dirty files that should be restored from Studio.

Post-play reconciliation:
- `forward` dirty files restore from Studio without a conflict dialog.
- `reverse` dirty files preserve local content and apply it back to Studio.
- Divergent `bidirectional` files follow the available review workflow; ask the user when a result requires their choice.

## Resolution Semantics

`apply-studio` must overwrite disk content with the last Studio payload, not only update hashes. Script conflicts need source text. Props conflicts need the full serialized props payload.
`apply-file` first prepares the current local content. The sync baseline advances only after the plugin applies that content to Studio and confirms success. A failed or stale apply remains unresolved.

## Recover a resolved change

In the Studio Sync tab, open the confirmed item's recovery entry to compare the saved content with the current result. Direct restoration requires an unexpired observation of the same Studio object and artifact after application. A later value change, script editor edit, tracked property, attribute or tag change, or an object replacement can invalidate the receipt even if the visible content returns to its original value. Observations are scoped to the running Studio instance and limited to 100 for up to seven days. When Studio has restarted, monitoring is unavailable for the artifact, or the receipt is stale, compare the current results manually before applying a recovery choice. Report recovery only after both sides confirm the new change.

## Destructive Deletes

Local `instanceRemoved` changes are destructive and enter the manual queue even when structure apply is `auto`. Enable `autoApplyLocalDeletesToStudio` only after explicit user opt-in. When the plugin applies a delete, it uses `Parent = nil` so ChangeHistoryService can restore the instance with Undo; it must not call `Destroy()` for this path.

## Temporary Instances

Instances whose names start with `__MCP_` are temporary WEPPY test/control objects and must not be treated as synced game content.
