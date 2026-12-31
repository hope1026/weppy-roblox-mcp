# Multi-Studio Routing Reference

Choose one connected Studio before any mutation, playtest, screenshot, batch, or verification sequence.

## Optional projects and environments

Keep existing workflows working without registration. If the creator wants named targets, use `manage_project` outside batches. Start with `list`, check the connected client IDs, and use the latest revision for each edit. Register one target at a time, reporting successful and pending targets separately.

1. Use `create_project` with a name and optional projectKey. Use `add_target` with projectKey, placeKey, type (`local` or `roblox`) and the exact clientId. A missing logical Place can be created during registration.
2. Leave environmentId unset unless requested. Recommend separating development and live changes when relevant. A file can be a release target and a published experience can be used for development. Never infer an environment from the storage type. Adding an environment does not isolate data or asset permissions.
3. Use `create_environment` and `update_target` to assign only the chosen targets. Set environmentId to null to remove an assignment. Use `share_project` only if the creator wants to write portable configuration to the repository. Local files inside the project use a relative path in weppy.project.json. External files require a private binding on each computer. Verify the connected Studio before writing.
4. Use `resolve_target` or `validate_target` before editing. Supply `projectTarget` on supported tools, for example `{"projectKey":"rush","placeKey":"village","environmentId":null,"type":"local"}`. Null selects unassigned targets only. Omission searches all environments. All selectors must agree. A batch and its nested projectTarget conditions must identify one Studio.
5. For protected writes include a stable requestId in projectTarget. If approval is required, ask the user to review it in Studio or Dashboard. Retry the same approved operation with unchanged arguments. Never switch targets to bypass a block. Check `activity` after an uncertain result. Distinguish mirror updates and Studio Edit confirmation from a saved file, Git commit or publication.

## Existing Studio selectors

Selector precedence is `clientId > targetAlias > placeId`.

- Use `clientId` when the exact plugin client is known.
- Use `targetAlias` when the user or Dashboard identifies a read-only Studio ID such as `studio-1`.
- Use `placeId` only when one active client for that Place is sufficient. If more than one active client matches, select a more specific selector.
- If an explicit selector has no active match or lower-priority selectors disagree with the selected client, report the routing failure. Do not silently fall back to another Studio.
- When a request returns `sentToStudio=false`, check `system_info` with `action="connection"` and find the intended window in `pluginClients` before resubmitting. After a timeout, check the outcome first because the command may already have run.
- Keep the same selector on readback and verification calls. For a playtest, pin the selected window through Stop. Never retry Stop on another Studio.
- `batch_execute` accepts clientId, targetAlias and placeId only at the top level. For those three keys, nested command selectors are invalid. Nested projectTarget conditions may only narrow the batch.
- For `manage_assets` Asset Library round-trip actions, `placeId` identifies the storage scope rather than the Studio route. Use `clientId` to choose the exact Studio for those calls.

When the user did not choose among multiple plausible targets, ask which Studio to use before mutating it.
