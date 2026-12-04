---
name: weppy-roblox-game-presentation-guide
description: Use when creating or improving Roblox UI, including standalone HUD, inventory, shop and menu requests, or composing a game world and characters. Use for game creation and visual decisions, not ordinary code fixes or MCP setup.
---

# WEPPY Roblox Game Presentation Guide

Help the player understand the game through its world, characters, and interface. These are optional design techniques, not a required look, production checklist, or approval process.

For decisions about the core loop, progression, or economy, use the [game design guide](../weppy-roblox-game-design-guide/SKILL.md).

## Choose a useful first direction

For a finished scene with a HUD, choose the production route for both the world and the 2D artwork before building. Honor the creator’s specified method or assets. When the look is delegated and local image generation is authorized, make two distinct assets early: a concept from the intended game camera, and a transparent production sheet of the actual HUD objects, button art and progress framing. Keep them separate. An atlas of square object icons often leaves out the meter. When the requested screen emphasizes progress, reserve a full-width horizontal strip in the sprite sheet for an empty painted rail (put the objects above it), or generate separate end ornaments that fit the shown value. Give the fill enough vertical space to carry the value or visually anchor the adjacent number against the game world. Render the art on the real button and track, with native text, clipped fill and input. In the full frame, let the illustration carry the action, the fill carry the amount, and a legible numerator/denominator explain it. A handful of tiny rectangles under a text card is still a blockout for an illustrated meter. If a different route produces a closer result, judge it at game size; an unverified fallback or concept alone is unfinished. See [local Studio image preview](../weppy-roblox-assets-guide/references/generated-assets.md#preview-generated-hud-art-locally-in-studio).

For the world, [art-direct the game view](references/world-and-character-presentation.md#art-direct-one-game-view). Where Blender is available and fits the look, build a representative landmark and the defining pieces of the actors there, then carry their shapes into Studio. Keep the concept visible during authoring: pick the identifying forms and materials for each actor and for the landmark, and check if they survived at the player camera. Revise the biggest missing form before delivering the shot.

For a HUD or menu request, use “Build game UI” in `weppy://ui-studio/guide` to turn the chosen direction into production artwork, live controls and a Studio review. If the new screen needs item illustrations, check for actual reusable art. Existing HUD colors settle the palette but do not supply those images. When local generation is available, recommend generating the specific missing pieces. If consent is missing, ask once and wait for that decision before committing to finished artwork. Use public images when generation cannot deliver; a temporary native placeholder stays a draft.

Start from the user's request and existing project: what the player does, what the camera shows, what matters at this moment, and which inputs and displays the game supports. For a new game whose kind is still open, [choose the game before building](../weppy-roblox-game-design-guide/SKILL.md#choose-the-game-before-building): pair each concept with its visual style and wait for the creator’s reply. Once the game is chosen or delegated, choose a revisable presentation direction within that scope. State consequential assumptions briefly; do not ask the user to approve every icon, opacity, image, or placement. Ask only when a missing choice materially changes the requested outcome.

An existing game's visual language and explicit choices take priority over these suggestions. A request to align one icon calls for that adjustment, not a new art direction. Keep advice-only work advisory; creation or repair already authorizes suitable scoped implementation. A declined suggestion need not be offered again.

For a new game, a useful starting point is one small scene seen through the intended camera: a character or existing avatar, a meaningful interaction, and the UI that supports it. Review these together before expanding when that helps. This is not a prerequisite for a small edit. Avoid inventing currencies, combat, rarity, inventories, or quests just to demonstrate a pattern.

For a finished game, carry the creator's established asset preferences into the first scene. When no primitive-only look was chosen, compare a representative landmark and character against existing art or propose a generated concept early. Build the defining silhouette with suitable authored assets, Blender or Roblox model generation where available and authorized. Check the material read at player height: a flat cartoon cliff can still show rock strata, a dirt road grit, and a metal shutter painted seams. Keep deliberate flat colors where they fit. In the first playable HUD, apply style-matched art to the action or choice it explains. For an action with a visible effect, carry that style into its [in-game sprite or texture](../weppy-roblox-game-feel-guide/references/studio-vfx.md#give-the-effect-its-image). Show the goal change at gameplay size in ordinary play and in the boss encounter if present.

Before stamping out a settlement or roster, show the creator what makes one landmark, actor and interface recognizable and how you will make those features. In a full-game build, carry that choice into geometry, materials and movement. A named shop can have a working silhouette visible from the street; a label or a different roof tint alone can be missed. Assign surface roles in the builder (for example ground, walkable path, timber, stone and painted trim), then inspect an actual street-level view. Keep a common flat material if it is intentional and visual surface differences still read. For an original creature, model the feature that changes pose as a separate hinged or deforming piece, even when the rest of the body stays simple. Revisit the first specimen before repeating it.

For a new HUD or UI set, [choose the UI art](references/game-ui-patterns.md#choose-the-ui-art) before authoring buttons and icons. Use the creator’s requested look or established UI directly. When the look is open, offer game-specific options showing the same action and icon, recommend one and wait for their choice. If delegated, choose and build. A world mood alone can support several UI treatments.

For UI, start from the player's decision, camera and input context. Use the [game UI patterns](references/game-ui-patterns.md) for role anatomy, coherent visual direction and relevant state combinations. Preserve suitable project choices; technical sizing and platform evidence come from the UI Studio runtime guide.

If a generated UI concept or external gameplay screenshot search would help choose a direction, first ask whether the user wants that exploration unless it is already authorized. An ordinary UI creation request or an available image tool does not supply that consent. Follow only the chosen method, reuse explicit requests, and do not repeat a declined offer. An unanswered offer does not authorize exploration; continue suitable creation using the supplied references and project. Small edits may need no offer. See the [visual reference workflow](references/visual-reference-workflow.md) for presenting choices and distinguishing concepts from observed Studio results and production assets.

## Read only what the task needs

- [Game UI patterns](references/game-ui-patterns.md): player decisions, role anatomy, item-centered hierarchy, project visual direction, optical alignment and combined control states.
- [World and character presentation](references/world-and-character-presentation.md): camera, scale, movement space, wayfinding, silhouettes, and coherent presentation.
- [Visual reference workflow](references/visual-reference-workflow.md): learning from actual images, optional before-and-after examples for badges, text hierarchy, motion and resizable frames, and retaining project-specific decisions.

For image parts, consider the available `weppy-roblox-assets-guide` and its [generated assets reference](../weppy-roblox-assets-guide/references/generated-assets.md). Native shapes, existing assets, generated images, and intentional restraint are all viable. If useful tools are unavailable, continue with an honest supported alternative. Do not invent asset IDs or claim to have inspected images you could not open.

For Studio operations, use the available `weppy-roblox-mcp-guide`; for natural terrain, the `weppy-roblox-environment-guide`; for the first motion and feedback of a new action or later tuning, the [game feel guide](../weppy-roblox-game-feel-guide/SKILL.md). Loading this guide does not require those workflows or adding effects.

## Observe and adapt

When practical, look at the representative game view and relevant state transitions. Explain what you observed and improve what serves the request. A still image supports composition review, not proof of working interactions. If the user keeps a design, preserve it and report concrete unresolved issues without imposing a restyling loop. No fixed layout, transparency, image count, slice technique, visual score, screenshot quota, or review verdict is a condition for creation or delivery.

Reuse user corrections within their stated scope: one component, one screen, or this project. Existing project notes or tokens can retain those decisions; a new manifest is not required. Do not turn a local preference into a rule for unrelated games.
