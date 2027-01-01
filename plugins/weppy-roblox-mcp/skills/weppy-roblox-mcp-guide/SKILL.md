---
name: weppy-roblox-mcp-guide
description: Use for Roblox QA, bug reproduction and fixes, regression tests, reviewing playtest evidence and release risks, including offline checks. Also use for WEPPY project registration, folder locations and transfers, Studio control, MCP actions, multiple Studio targets, UI Studio, playtests, saved performance comparisons, published Roblox analytics, alerts, session and server logs, Test Adapters, Roblox chat and player-written text visible to others.
---

# WEPPY Roblox MCP Guide

## Overview

For a bug, regression, test plan or decision about what the evidence proves, read [QA direction](references/qa-direction.md) first. For attack timing, hit feedback or defeat, select the relevant [combat checks](references/qa-direction.md#combat-checks). Include local fixes even when Studio is off limits. For a plan or review of supplied evidence, stay with that evidence and give advice. Use the Studio workflow below only for work that needs Studio.

Use this skill to operate Roblox Studio through WEPPY Roblox MCP with the right tool/action sequence. Keep exact action and parameter lookup in references so the main workflow stays small. For a technical review based on supplied files or measurements alone, use the [project guide](../weppy-roblox-project-guide/SKILL.md) directly. Skip the Studio workflow, including connection checks, for that review.

For a performance investigation, choose [a live Studio measurement](references/playtest.md#collect-performance-evidence), [a saved comparison](references/playtest.md#compare-saved-runs), or [published Roblox data](references/production-analytics.md) based on the evidence requested. For player and revenue trends, update comparisons, alerts, or a specific published server or play session, start with the published experience and its access method.

For a new game or advice about whether the gameplay works, [match the design request](../weppy-roblox-game-design-guide/SKILL.md#match-the-request) first. A short review can use the creator's evidence without opening Studio. If the game is unspecified, [choose the game before building](../weppy-roblox-game-design-guide/SKILL.md#choose-the-game-before-building). Keep a request to run an agreed test or apply a specified edit on its existing path.

## Workflow

1. Check connection, tier, and connected Studio targets before mutating Studio. Use Basic-safe status actions first when available.
2. For project registration, folders or environments, read [Project folders](references/multi-studio-routing.md#project-folders). For multiple connected Studios, [select one target](references/multi-studio-routing.md#existing-studio-selectors) and keep its selector on related calls. For an existing model, keep the same `clientId` while comparing it in Studio, use the [Asset Library reference](../weppy-roblox-assets-guide/references/asset-library.md) if it needs importing, and finish a comparison-only request with your observations.
3. When creating, editing, or reviewing player-to-player chat or player-written text visible to others, read `references/chat-and-player-text.md` before designing or changing the feature.
4. Choose the narrowest MCP action that matches the request. Read `references/mcp-actions.md` for exact action names, params, tier, route, and aliases.
5. For UI work, consult `references/ui-studio.md` for optional planning/review and authorized creation/repair. Briefs and visual review are design aids, not approval gates. Keep observed facts, official platform guidance, and AI recommendations distinct. For world, character, and UI presentation choices, consider the available `weppy-roblox-game-presentation-guide`.
6. For play mode, test scripts, Studio Output or Dashboard test reports, read [Playtest](references/playtest.md). For a game-specific test, check [project Luau and external Test Adapters](references/playtest.md#project-luau-and-external-test-adapters) before creating or changing an adapter. When preparing a release, [check the actual publication file](references/playtest.md#before-publishing).
7. Prefer purpose-built tools over `execute_luau`. Use arbitrary Luau only when no typed action covers the request.
8. After mutating Studio, verify with a readback action, preview/check, logs, or playtest output depending on the workflow.

## References

- `references/mcp-actions.md`: generated MCP tool/action/parameter reference.
- `references/multi-studio-routing.md`: optional project registration, environment-specific work, recovery and deterministic Studio selection.
- `references/ui-studio.md`: UI Studio design brief, create/update, preview, and Design Check loop.
- `references/playtest.md`: playtest controls, automated test runner, logs, screenshot limits, and [read-only performance evidence](references/playtest.md#collect-performance-evidence).
- `references/production-analytics.md`: published metrics and period comparisons, alerts, play sessions, servers, and logs.
- `references/qa-direction.md`: risk selection, reproducing defects, checking fixes and reporting the limits of the evidence.
- `references/chat-and-player-text.md`: Roblox chat requirements, filtering and rate limits for editable text, and custom chat compatibility testing.

## Guardrails

- Do not invent Roblox asset IDs. Use user-provided IDs or an explicit accepted asset search result.
- Do not call Edit-mode screenshot capture while a playtest is active.
- Do not present Design Check suggestions as mandatory failures.
- Do not expose raw action counts in user-facing marketing copy.
