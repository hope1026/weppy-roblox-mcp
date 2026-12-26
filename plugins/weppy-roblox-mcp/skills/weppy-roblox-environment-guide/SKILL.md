---
name: weppy-roblox-environment-guide
description: Use when building natural Roblox backgrounds with terrain and mood presets or scattering props through WEPPY Roblox MCP. Use for ambient motion and responsive scenery, or when reviewing map floors and props for flicker or inconsistent player collisions.
---

# WEPPY Roblox Environment Guide

For camera, space, character, and UI relationships, consider the available `weppy-roblox-game-presentation-guide`. The natural-landscape workflow below is useful when it fits the request; interiors, cities, and obstacle courses need not begin with terrain. Preserve the user's chosen style and scope.

For layered floors or props along a player route, follow [Walk the affected route](references/environment-workflow.md#walk-the-affected-route). This also applies to existing and hand-built maps.

For a hand-built world, choose the material and collision role of a road, wall or post when placing it. Check the player-height approach and one plausible obstruction before repeating a prop family. For dense scenery, [compare loading and steady play](../weppy-roblox-project-guide/references/performance.md#compare-the-cost-of-repeated-content) along the same approach before scattering the full set.

When a space should feel active, choose motion that suits its role using [environment motion](references/environment-workflow.md#give-environment-objects-a-reason-to-move). For smoke, steam or another environmental effect, use the [Studio VFX guide](../weppy-roblox-game-feel-guide/references/studio-vfx.md#moving-airship-exhaust).

For a finished stylized scene, use [the concept-to-Studio workflow](../weppy-roblox-game-presentation-guide/references/world-and-character-presentation.md#art-direct-one-game-view) before choosing terrain and prop tools. A biome preset supplies ground; the landmark and the foreground silhouette often need their own modeled assets. For voxel foliage, test one stepped canopy in the real camera before scattering the family.

## Suggested Workflow

1. Identify the requested background: biome (terrain shape), mood (time of day and weather), and props.
2. Read `references/environment-workflow.md` for the full generate -> mood -> scatter -> verify loop.
3. Read `references/preset-catalog.md` before choosing biome or mood presets or customizing them.
4. Generate terrain first with `manage_terrain` action `generate` using a biome preset. Terrain and mood are independent - either can be used alone.
5. Apply `manage_lighting` action `mood` for the scene atmosphere. Use `overrides` for fine-tuning instead of manual property calls.
6. Scatter props with `mutate_instances` action `scatter` after inserting one template instance per prop kind.
7. Verify visually with `manage_camera` action `screenshot` and iterate by changing seed or preset parameters.

Read `../weppy-roblox-mcp-guide/references/mcp-actions.md` for exact action schemas and parameters.

## Guardrails

- Regions longer than 1024 studs per side are rejected - split into tiles and enable `edgeBlend` so tiles connect seamlessly.
- Reuse the same `seed` to reproduce a result you liked; change only the parameter you want to move.
- Never invent skybox texture asset IDs. Only pass verified IDs through the `sky` section of `overrides`.
- All environment actions are Pro tier.
