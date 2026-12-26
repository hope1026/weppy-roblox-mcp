---
name: weppy-roblox-assets-guide
description: Use when creating, importing, reviewing, uploading, updating, or reusing Roblox assets through WEPPY Asset Library, Studio-local asset workflows, AI-generated images or models, and Roblox Open Cloud.
---

# WEPPY Roblox Assets Guide

## Workflow

1. Identify whether the source is a Studio selection or path, an Asset Library item, a generated local file, a Creator Store result, or an existing Roblox asset.
2. Read [Asset Library](references/asset-library.md) for local round-trip, import, review and thumbnail work. For animation sources, [check the clip on its intended rig](references/asset-library.md#animation-clips).
3. Read `references/creator-store.md` before searching, inspecting, or inserting a Creator Store asset.
4. Use [shape and articulation](references/generated-assets.md#shape-and-articulate-a-model) for creature and prop geometry. Read `references/generated-assets.md` for scene-guided 3D modeling, reviewing an imported model, and generating images or models. For a visual revision, assign reference roles, compare two blockouts at gameplay distance, and use the observed difference to guide one edit.
5. Read `references/studio-upload.md` before any Studio-local upload or temporary embedded-resource upload.
6. Read `references/open-cloud-upload.md` before credential checks, Open Cloud upload, existing asset linking, update, and operation polling.
7. Confirm explicit approval covers billable or temporary Roblox assets; reuse approval already granted for the same operation.
8. Verify the returned local asset ID, Roblox asset ID or URI, operation status, and intended Creator before using the result.

When an image, model, or sound affects the first playable moment, use [UI authoring and loading](../weppy-roblox-project-guide/references/ui-authoring-and-loading.md#load-what-the-player-needs-first) to decide when the game needs it and whether preloading helps.

When handing off a game for Roblox publishing, use the [asset check before publishing](references/generated-assets.md#check-assets-before-publishing), including for an existing local Place.

Read `../weppy-roblox-mcp-guide/references/mcp-actions.md` for exact action schemas and parameters.

## Guardrails

- Never invent Roblox asset IDs or Creator IDs.
- Never print or request a raw Open Cloud API key through MCP tool arguments.
- Never set `uploadTemporaryAssets=true` without explicit user approval.
- Do not imply that WEPPY deletes, archives, or restores remote Roblox assets.
- Keep Studio-local upload and Open Cloud upload as separate workflows.
