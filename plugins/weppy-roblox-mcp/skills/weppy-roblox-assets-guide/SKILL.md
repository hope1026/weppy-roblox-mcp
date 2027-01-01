---
name: weppy-roblox-assets-guide
description: Use when creating, importing, reviewing, uploading, updating, or reusing Roblox assets through WEPPY Asset Library, Studio-local asset workflows, AI-generated images or models, and Roblox Open Cloud. Also use for resumable upload jobs and package version notes.
---

# WEPPY Roblox Assets Guide

## Workflow

1. Identify whether the source is a Studio selection or path, an Asset Library item, a generated local file, a Creator Store result, or an existing Roblox asset.
2. Read [Asset Library](references/asset-library.md) for local storage, import, review and thumbnail work. Check [library scope](references/asset-library.md#library-scope) before choosing an item for a game. For animation sources, [check the clip on its intended rig](references/asset-library.md#animation-clips).
3. Read `references/creator-store.md` before searching, inspecting, or inserting a Creator Store asset.
4. Use [shape and articulation](references/generated-assets.md#shape-and-articulate-a-model) for creature and prop geometry. For many copies or forms that change during play, check [runtime mesh lifetime](references/generated-assets.md#manage-runtime-mesh-lifetime) when the geometry itself changes and [mesh reuse](references/generated-assets.md#inspect-mesh-reuse) when copies should share content. For a visual revision, assign reference roles, compare two blockouts at gameplay distance, and use the observed difference to guide one edit.
5. Read `references/studio-upload.md` before any Studio-local upload or temporary embedded-resource upload.
6. Read [Open Cloud uploads](references/open-cloud-upload.md) before credential checks, single-asset upload, linking, updates, or operation polling. For remote metadata, use [registered versions and dependencies](references/open-cloud-upload.md#read-registered-asset-versions-and-dependencies) or [package version notes](references/open-cloud-upload.md#read-package-version-notes).
7. For several originals or an interrupted upload job, follow [Asset upload jobs](references/asset-upload-jobs.md) to review sources and costs, obtain approval, and resume the saved job.
8. Confirm explicit approval covers billable or temporary Roblox assets. Reuse approval already granted for the same operation.
9. Verify the returned local asset ID, Roblox asset ID or URI, operation status, and intended Creator before using the result.

When an image, model, or sound affects the first playable moment, use [UI authoring and loading](../weppy-roblox-project-guide/references/ui-authoring-and-loading.md#load-what-the-player-needs-first) to decide when the game needs it and whether preloading helps.

When handing off a game for Roblox publishing, use the [asset check before publishing](references/generated-assets.md#check-assets-before-publishing), including for an existing local Place.

Read `../weppy-roblox-mcp-guide/references/mcp-actions.md` for exact action schemas and parameters.

## Guardrails

- Never invent Roblox asset IDs or Creator IDs.
- Never print or request a raw Open Cloud API key through MCP tool arguments.
- Never set `uploadTemporaryAssets=true` without explicit user approval.
- Do not imply that WEPPY deletes, archives, or restores remote Roblox assets.
- Keep Studio-local upload and Open Cloud upload as separate workflows.
