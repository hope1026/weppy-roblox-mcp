# Game UI Patterns

This reference owns visual composition decisions. Use the [UI Studio runtime guide](../../weppy-roblox-mcp-guide/references/ui-studio.md) for current execution, platform evidence and responsive guidance, and the [asset reference](../../weppy-roblox-assets-guide/references/generated-assets.md) for image delivery. Choose patterns for the actual game; no pattern is a fixed skin, completion checklist or reason to invent features.

## Read the player's decision

Identify what the player must notice, decide and do. Include the camera and input context, information urgency and frequency, actual data, and existing project art. For a new HUD or set, resolve its art direction below. A missing concept leaves genre and world art unspecified; it does not require a product-dashboard aesthetic or an automatic fantasy/SF preset.

Determine how the current UI should inform this request. An explicit temporary prototype can provide data and working actions while the appearance changes. An established design is a continuity reference when that matches the user's goal. Keep unknown status explicit, distinguish observations from inference, and judge function, layout, style and assets separately. Offer a concise recommendation grounded in the request and ask only about decisions that affect the result. Record the chosen scope through the UI Studio assessment guidance when useful.

If the screen job remains unclear after inspecting the project, a brief choice between concrete screen scopes can help: recommend one, allow a free-form answer and include a “decide for me” path. Ask only unknown decisions that affect the result. Selecting an authorized similar-game reference search can provide contextual examples; matching a genre is not a reason to copy an exact layout. Existing project visuals and explicit user choices take priority.

For first creation, compose from those decisions. For quality improvement, inspect the visible issue and controller before choosing a repair, refinement or recomposition. Preserve behavior, data and state meaning; if hierarchy is the problem, size and content allocation may change within scope. A narrow edit keeps its narrower boundary. Review-only ends at recommendations.

Screen job and presentation are separate: gameplay HUD supports the world view; inventory can be a focused overlay or a fuller screen; an intro supports entry to play. Share visual expression and state meanings across the game without copying one navigation shell, backdrop or layout into every screen. Modal focus does not authorize pausing the simulation or disabling controls.

## Choose the UI art

Use the requested style, creator-supplied reference or established project UI directly. A reference offered as inspiration can inform several options. If only the game or world is defined, offer two or three suitable treatments for the **same** game button and icon before building. Describe the surface, silhouette, artwork and meaningful state in player language. Keep rules, timing and camera fixed across these looks. Show how a press differs from the confirmed result. Recommend one with a reason, ask which to use, adapt or delegate, then wait. A text comparison is sufficient. Carry a selected or explicitly delegated choice through subsequent screens. A small fix to an existing control keeps its established style.

In the first playable UI, use artwork that shows what the player is choosing. For example, two upgrades for the same mount can share its small portrait. Give the main illustration to the difference: horns cutting a wider arc for a charge upgrade, or a pressure gauge filling for a quicker recharge. Use the game's line weight, shading and palette. Check the two choices side by side at their actual card size. Keep names, values and input on the controls so the art can support them as the state changes.

### Offer a screen template with its artwork

From the UI Studio token resource (`weppy://ui-studio/tokens`, `screen_templates`), select candidates by the player's task. The menu includes an open-playfield HUD, illustrated shortcuts, a focused comparison sheet, an equipment catalog and a character-led lobby. A game can combine a quiet field HUD with a fully opaque comparison sheet. With an explicit look, assemble directly within it. For an open request, name the recommended template, which part of the world stays clear, and how the action button and icon will be made. Bundle any missing choice of art source into the same options.

Additional supplied visual references illustrate those differences:

- In the escape scene the runner, parachutist and route occupy the center. Status bars and action chips use their own colored faces near the edges. In the circular menu, by contrast, dark solid wells support pale equipment silhouettes and a colored book. Apply opacity to the local surface that needs it.
- The rebirth comparison puts arrows and paired values on opaque white while touch controls remain visible outside it. The inventory/shop promotional mockup uses smoky glass, a selected outline, object thumbnails and separate prices. Choose between these by the comparison the player needs to make.
- The two illustrated lobby references preserve the central character. One groups prominent colored hexagonal actions to the side; the other uses translucent cut-edge mission panels with emblem art. These are composition references; their provenance as Roblox gameplay is unverified.

If the chosen look depends on drawn objects, recommend an actual production route and identify the part: honor existing project art, then follow the new-art workflow in `weppy://ui-studio/guide` for missing illustrations. Use the [Creator Store workflow](../../weppy-roblox-assets-guide/references/creator-store.md) or [generated image workflow](../../weppy-roblox-assets-guide/references/generated-assets.md) when selected. A style name alone gives no specific source permission. Carry an approved route through to a rendered asset, or state what remains at preview stage. Native controls still own changing values, input and state.

### Read the reference at gameplay size

These observations come from particular frames. Use the relationship between art and action to design original parts; a still shows appearance, not press timing or population-wide preferences.

| Observed screen | Transferable art decision |
| --- | --- |
| [Adopt Me! hotbar](https://www.playadopt.me/news/profile-and-qol-improvements) shows individually pictured objects on white circular slots, small numbered badges at their lower edge and a contrasting backpack glyph. | Keep the object large and the binding secondary. For a cozy collection game, illustrate the same object at the same angle when it becomes a button. |
| [Pet Simulator 99 rank rewards and pinned inventory](https://www.biggames.io/post/pet-simulator-99-update-99) use dark contours around bright rewards and type, lime claim buttons and a pink close control. The bag marks the inventory heading and category rail. | A playful set can share ink weight and a lower shadow across objects and buttons while reserving a distinct color and verb for the available action. |
| [Roblox laser-tag sample](https://create.roblox.com/docs/tutorials/curriculums/user-interface-design/choose-an-art-style) pairs a clipped player strip with a compact white blast silhouette in a hexagonal control. | For a precision action, repeat a cut edge and use a high-contrast silhouette that survives at thumb size. |

The following examples describe creator-supplied gameplay captures. Treat the platform menu separately from game-authored controls.

- **Bright simulator HUD and equipment offer.** A cart and book sit on stud-patterned green and blue buttons; a red badge crosses the corner. In another view the basket itself is the shop button, and a bench preview sits beside its upgrade price. Pick whether the illustrated object or the colored button face leads. Use outlined numerals and keep badges clear of the object.
- **Class cards and combat HUD.** Five fanned class cards share corner fittings and rays; poses, equipment and hues distinguish the classes. Pixel illustrations carry through to the loading gauge. During combat, painted ability icons sit in a compact hotbar, with separate health and skill gauges. Carry class identity into skill art while freeing the center for play.
- **Duel lobby and locked equipment.** Flat white task symbols sit on dark translucent surfaces. A gold key above the scene reappears beside the unlock price; the locked silhouette is crossed by chains. Use an object motif to connect balance, cost and state; reserve stronger surface contrast for the current action.
- **Busy multiplayer lobby.** Large illustrated shop and equipment controls lead a family of smaller illustrated shortcuts. Coin and gem silhouettes repeat beside their balances, while a locked slot shows a padlock and level. Vary backing and label size with priority while retaining a common icon perspective and edge.

### Adapt an observed style to the actual game

| Direction to consider | Button and icon treatment | Meaningful state |
| --- | --- | --- |
| Illustrated arcade controls for quick collection | Give the button a bright face and dark lower edge. Use a large drawn object with the same outline weight. Keep an outlined number or short verb legible over busy scenery. | Move the face toward its lower edge on press. Attach a numbered badge only to the control with new content. |
| Framed fantasy art for choosing a class or ability | Carry a small corner fitting and painted lighting from the portrait frame onto the action button. Crop the ability icon around the recognizable equipment. | Lift the chosen card or add an inset selection mark; preserve the class color when the control is unavailable. |
| Compact equipment display for an active playfield | Use a quiet translucent backing, a clearly cut action edge and a single object silhouette. Reserve a stronger accent for an available action, resource or hazard. | Reuse the resource pictogram at the counter and cost. Indicate a locked action with a padlock, silhouette or visible requirement. |

Select or invent a different treatment when the creator's world calls for it. Borrow what makes a small object and its action recognizable. Decide which edges, highlights and marks survive at the actual size before repeating them across the HUD.

### Carry the choice into controls

For an unbacked HUD caption, use a legible weight or a thin contrasting stroke following the letters; combine them on changing scenery when needed. Give an unbacked icon a clear silhouette with a contrasting outer edge in the artwork if needed. A stroke on the rectangular image container outlines its bounds. For a lower-edge caption, keep editable text above the icon in draw order and straddle the bottom of the painted silhouette. Leave the identifying detail visible, fit the localized name within the shared hit target, and inspect it on bright, dark and busy scenery at play size.

Start ordinary gameplay HUD art on a clear surface. Try object and amount, skill icon and binding, or bag and caption directly over the scene. Add a local translucent backing only where several lines need grouping or the scene defeats readability. Check it against light and dark scenery; use the lightest backing that still works. Reserve panel strokes for a meaningful edge, focus or selection. When removing a plate, give text and quantities enough size, weight, space and contrast over both bright and dark scenery. Use a close text outline where needed. For a multi-slot hotbar, keep each binding, icon and count together inside its own hit area. Start with clear space between slots and add a small slot face where needed for contrast or state. An individual shortcut can float freely. Retain a radial or unboxed arrangement when the creator or input model calls for it. Keep artwork, live values and important gauge fill strong independently.

When a supplied RPG HUD is the minimum finish, compare like roles in the whole play frame. The bag reads from its handle, fastening and bright front plane; the shop from its canopy. The gem and coin sit beside outlined numbers without enclosing the playfield. For a treasure shortcut, make the chest lid and latch recognizable at play size, with a short separate caption if needed. A matching gold palette and two successfully loaded images alone leave scale, modeling, lighting and text contrast untested. Preserve the actual game scope.

For example, a lighthouse repair HUD might use a toy fuse with a dark outline and a chunky switch with a depressed lower lip, or an inspection sheet with a drawn fuse and an ink-stamp repair button. Give each option a recognizable silhouette, a surface/light treatment, type and a state cue beyond hue. Match the actual game and use existing art, approved images or native geometry that renders the chosen shape. A color value or an asset name alone does not draw it.

At normal HUD size, compare the built action and its icon with what the creator picked. Can you see the promised object, edge or material in both? Try the relevant control state. If only the palette matches, change the actual button face and icon artwork. For a promised ink seal, inspect the stamped impression at HUD size: an open paper center, an ink contour and a legible maker’s mark can convey it even with the label covered. A solid red bar with white text can still read as a generic action. Apply those decisions when another screen uses the same action or object.

## Start from the way the game plays

Use these examples to choose roles, relative locations and when each element appears. Pick the applicable pieces for each screen. A mixed game can use different rows at different moments. Check the actual camera, player task, input, Roblox UI, existing HUD and explicit preferences before choosing a position. Leave out roles unsupported by the game. Keep art direction separate from the layout.

| Play pattern | In-play HUD and controls | Screens opened separately |
| --- | --- | --- |
| First-person combat | Reserve the aim area. A central reticle and momentary hit or reload cue can follow the sightline. Try a compact ammo and weapon readout along a lower edge, with match information above the sightline when rounds matter. Show a quick-switch row only for selectable weapons. | A few weapons fit a short list and selected-weapon detail. A larger loadout can open from the lobby or on demand. |
| Collection and upgrades | Put currency near storage capacity when players use both to choose when to sell. Give collect or sell actions a reachable spot when available. Keep slower progression and boost details secondary. | Use a dense storage grid when players scan many items. Use an upgrade list when the decision is current value, new value and cost. |
| Running or obstacle courses | Keep timing, stage or checkpoint progress compact at an upper edge. Reserve the route and next landing area. Place retry or continue near the result only when the run ends or fails. | Cosmetics or level selection fit the start area or results when they exist. Omit a bag if there are no items to manage. |
| Vehicle racing | Preserve road and turn visibility. Try rank, lap and timing together up top, with speed and gear on a lower edge and boost near the appropriate input. Leave touch steering and pedals clear. | A garage or dealer can show the vehicle, compare handling or speed, and put price next to the purchase decision. |
| Action RPG | Put skills and cooldowns near their inputs, with player status and objectives at suitable edges. A small icon can disclose secondary menus while keeping combat clear. | Use a compact item grid for many comparable items, with details and equip state tied to selection. On smaller displays, let details replace or follow the grid. Add price and purchase availability for a shop. |

The [Roblox laser-tag wireframe](https://create.roblox.com/docs/tutorials/curriculums/user-interface-design/wireframe-your-layouts) and [Spellbound RPG example](https://create.roblox.com/docs/production/game-design/ui-ux-design) show why aiming, frequent controls and optional menus need different space and timing. The table applies those principles as examples. For Layout Plan, use the existing roles and preferences with a short reason for each chosen placement or visibility. Prefer real project evidence to an example when they disagree.

## Choose a store component

Choose the component type first. For a button, compare where the icon and label sit relative to the face: a caption outside it needs space in the parent; a caption inside it shares the button's footprint. Confirm and cancel can use the same structure with different glyphs, labels and actions. A theme such as fantasy can narrow the artwork; a named set such as Vesperglass identifies related art. The viewer's green button face and white function glyphs illustrate placement. Apply the game's own materials and state colors to the selected component.

For a reusable quickbar, a frame can own the alignment and spacing of its slot components. A screen can place the quickbar and a standalone menu button together, or arrange the slots directly for a one-off HUD. Use the observed safe area, touch controls and central sightline to choose the positions for each target display. A gauge remains a component that takes a value, including when its border is an elaborate painted image.

### Connect UI Kit examples to the game

These catalog examples illustrate reusable layouts. When the store is available, choose IDs from `manage_ui.store_list` and pass its `releaseId` and the chosen `itemIds` to `manage_ui.store_resolve`. Check the returned tree, slots and ports for that release. If an example is missing, look for the same layout or reuse the project's controls.

| Example | Image slot | Input port | Label ports | What the game supplies |
| --- | --- | --- | --- | --- |
| `action-label` | `face` | `root` | `caption` | Reuse the layout for “Claim” and “Buy”. Show the free reward or the price and currency beside the action. Bind each to its own handler. |
| `control-confirm`, `control-delete`, `control-cancel` | `symbol` | `activate` | `caption` | Use the check for ordinary confirmation. For permanent loss, name the item and consequence above “Delete” and “Keep”. Pair the bin with deletion and the cross with cancellation. |
| `inventory-cell-caption` | `icon` | `activate` | `caption`, `quantity` | Drive the initially hidden `selection` frame from the inspected item. Keep “Equipped” on the worn item and explain a locked upgrade beside its button, even when the selected item is equipped. |
| `status-alert` | `face` | None | `message` | Show “Claiming…” while waiting, then “Claimed” only on confirmed success. On rejection, show the reason and update availability. |

Keep the input area and label spacing when changing artwork. A pressed image acknowledges input. The game owns selection, eligibility and the actual result. Check the localized labels at play size.

## Give each role a readable anatomy

Use these relationships as examples, not required widgets, positions, proportions or imagery:

| Role | Put the decision first | Avoid by habit |
| --- | --- | --- |
| Continuous status | Gauge/track and a prominent current value; a meaningful change or danger cue when that state exists | A small progress line buried in a document-like summary card |
| Resource readout | Recognizable sign or short label next to the value | A separate heading/body card for each number |
| Quick slot | Item identity, actual input cue and persistent equipment state | A row of identical text commands that hides which object is in hand |
| Context action | Target/action meaning, current binding and outcome | A permanent long explanation styled like an unrelated navigation button |
| Inventory | Readable slots for scanning owned items, with selection, equipment and stack count conveyed when relevant | A large card with a full description for every item in a dense bag |
| Shop | Readable merchandise, price, currency, relevant conditions and purchase availability | A generic action button that leaves the cost or purchase conditions unclear |
| Primary action | A verb and a visible, reachable action surface with relevant feedback | Giving navigation, passive data and execution the same emphasis |

Plan the composition alongside suitable parts. A frame's corners, a title banner's proportions and the smallest useful icon size inform spacing and hierarchy. When the user delegates a finished set, carry the visual direction through to the actual panel, button, slot and state treatments. Read the result in player order: object or value, current state, then action. Test whether badges and names remain readable at their intended size, and whether their position preserves the control and playfield. Use the runtime guide for choosing a direction, deciding when to pause for review and reporting unfinished work.

Before settling a new or redesigned screen, present an asset recommendation tied to a visible role. For an FPS HUD, you might recommend the current weapon artwork for the weapon indicator so it matches the equipment on screen. For an inventory, you might recommend the existing item art and a panel surface that fits the collection. If suitable art is unavailable or the user prefers native UI, recommend a concrete treatment within those constraints. The user chooses whether to apply the asset.

If generation is unavailable and no suitable WEPPY store image fits, a few native shapes can distinguish simple objects such as a mushroom cap, acorn shield and lantern. Check their outlines at HUD slot size, reuse the same art in item details and keep selection and equipment cues distinct. Detailed portraits or textured gear may still need illustration. A large rectangular panel, a list/detail split, flatness or repeated cells can serve a game well. Judge their actual content and reading order. Added border art does not repair a weak hierarchy.

A selected object's appearance, name, relevant information and action can form one focused unit. A comparison may keep baseline and change together; equipment may relate slots to the avatar; crafting may link inputs and result. Use these only when the game has those decisions. Mark sample data briefly without filling player-facing descriptions with implementation explanations.

## Show what changes the choice

What should players recognize at a glance? Which differences must they compare together? What consequence matters before they act? Keep identifying cues stable across views. If hiding a value forces players to open every option, bring it back to the comparison. Save repeated explanations for the selected view.

For example, a casting screen can show a player's current selection with an outline and a role already taken with the actor's name. Check the two together at the smallest supported size. In a crafting game, a material picker can show each candidate's contribution. At the action, show what disappears, how much counts and any waste.

### Show progress at the right precision

Use the [actual progression rules](../../weppy-roblox-game-design-guide/references/rewards-and-economy.md#trace-the-next-step-at-a-limit). A discovery can be recognizable through a change in the world alone. A few distinct states may read through shape or position. For close values, keep the unit and enough precision to tell them apart. If the range is unknown, explain when the proposed treatment works and when it would hide a useful difference.

Compare what players see just before and after a change. If an indicator resets, keep the lasting result recognizable after any animation. In a race, the next lap can start at zero while the best time and difference from the previous best remain visible.

**Example from an equipment game.** If upgrades and rarity are separate, keep them distinct from selection. A frame might show a few stages. For many stages, use broad bands for browsing and exact numbers where players compare. If promotion resets the count, show the new grade, what carried over and what opened up. Keep the existing rules.

## Match item density to the screen's job

For a bag the player repeatedly scans, use compact, consistent slots with distinct icons and a stack count or equipment mark where the game has one. Let the chosen slot reveal its name, attributes and equip or use action in one detail area. Size the grid for the supported input and representative item count. A side detail panel can become an on-selection view on narrow screens. Empty cells can explain capacity when the game tracks it. A small equipment comparison can devote more space to each item.

For a shop, choose the presentation according to what the player needs before purchase. Comparable goods can share a card grid. Goods with important descriptions or terms can use rows or larger cards. Group different offers when the distinction helps, and keep the real currency, price, conditions and available action readable together. Preserve owned, locked and insufficient-funds states where the game supports them. Test selection and scrolling with representative items. [Roblox grid and table layouts](https://create.roblox.com/docs/ui/grid-table-layouts) · [Roblox shop guidance](https://create.roblox.com/docs/production/game-design/monetization-foundations#the-shop)

| Published Roblox example | Composition to study |
| --- | --- |
| [BotClash Simulator collection](https://prod.docsiteassets.roblox.com/assets/game-design/ui-ux-design/ui-ux-design-12.png) | Many compact object tiles with state marks and a larger selected-object view. |
| [Winds of Fortune clothing shop](https://prod.docsiteassets.roblox.com/assets/game-design/ui-ux-design/ui-ux-design-13.png) | Rows join the garment, name and currency price for scanning and comparison. |
| [Tower Defense Simulator shop](https://prod.docsiteassets.roblox.com/assets/game-design/ui-ux-design/ui-ux-design-10.png) | Large skin previews and a grouped crate grid coexist. Prices and locked state sit at the action area. |
| [DOORS shop](https://prod.docsiteassets.roblox.com/assets/game-design/monetization-foundations/monetization-foundation-4.png) | Comparable currency amounts form a row, with distinct space for offers whose use and limits require explanation. |

These are published reference captures. Use the layout relationships to reason about the actual task and supported devices, and take capacity, offers and states from the project.

## Apply the player's current context

Follow an actual change in objective through the HUD. Decide what reads first, what stays for continuity and what recedes. For example, a journey can foreground the route. A boss encounter can promote the boss name and health near the normal sightline while retaining a compact stage cue. Clearing it can give that space to the open exit or a usable reward. In a race, lap position and then the finish result may take those roles. Check the play camera, touch controls and any incoming hazards before choosing their positions.

Keep persistent HUD backing close to the text or gauge it supports so the world shows through unused space. Let utility controls recede and give the current action a distinct silhouette or edge that fits the art direction. In an equipment offer, an enabled button says the action is available. An increase in effective power needs its own comparison. Use a verb for the action, a persistent mark for the equipped state, and values or a symbol alongside color for gain or loss. Use the [reward rules](../../weppy-roblox-game-design-guide/references/rewards-and-economy.md) to decide which offer makes sense.

Roblox's [UI/UX guidance](https://create.roblox.com/docs/production/game-design/ui-ux-design) asks what players are doing and what they need for the next decision. In a dense RPG-style inventory, readable object tiles and selected-item details can work together; show selection, equipment and directional focus as independent meanings, including when the selected and equipped items differ. A label, symbol or outline can reinforce the distinction without relying on color alone ([accessibility guidance](https://create.roblox.com/docs/production/publishing/accessibility#color-non-reliance)).

In an FPS-style view, consider the aim, target and normal movement sightline before placing UI. Present ammunition, reload and condition cues only when those states exist, using compact readable elements and brief meaningful feedback without obscuring the target. These examples do not prescribe positions or add mechanics. Adapt hints, focus and grouping to supported inputs and viewports, and label simulated or untested device coverage ([adaptive design](https://create.roblox.com/docs/production/publishing/adaptive-design)).

### Make consequences clear

[Separate outcome, risk, emphasis and state](visual-meaning-and-hierarchy.md#separate-the-action-from-its-appearance). Group controls where the player starts the task. Two equally important activities can both be prominent. For example, a paid upgrade can show the cost, balance and resulting change together. If the player is short, show the gap and a real way forward. Preserve any other values needed for comparison.

Compare Close and Delete at touch size. A return arrow and “Keep” can sit beside “Delete copper gear” with a bin mark. For irreversible loss, make the target and consequences readable before commitment. Suggest review, cancel or undo as appropriate to the actual flow. Never promise unsupported recovery. If holding is used, consider an accessible alternative. See [Xbox guidance on destructive actions](https://learn.microsoft.com/en-us/xbox/accessibility/xbox-accessibility-guidelines/115).

For a menu badge, [follow the signal to its end](visual-meaning-and-hierarchy.md#follow-a-signal-to-its-end). Check a read notice and an unclaimed reward separately.

## Guide the current action

When a tutorial sends the player somewhere, recommend a clear directional guide from the avatar's current position all the way to the interaction point. Even for a shop directly across a visible square, show the way across it. Footprints ahead of the player, a guide character leading the way, or a light ribbon following the walkable path can each do this. Choose the form, color and motion to fit the game. If the creator explicitly wants unguided discovery in a particular area, honor that choice there.

Keep the guidance useful from the character's current position as they move, turn away, respawn or take a detour. At arrival, hand off to the actual interaction. On Skip, retire tutorial cues and keep ordinary entrances and danger signals available.

For example, *if ground chevrons fit the scene*, reuse a short row ahead of the avatar and aim it along walkable ground. A soft highlight can travel toward the next turn independently of position updates. Keep the underlying direction readable when the player prefers reduced motion.

For a menu step, anchor a highlight or pointer to the real control, following its position when the layout changes. Reveal each target in order as its parent menu opens. A short verb or current input hint can clarify the cue on touch, keyboard or controller.

Keep the real control clickable and focusable through any decorative overlay. Keep Skip reachable even while a menu step is active. On success, early completion or dismissal, remove obsolete pointers and release tutorial-owned focus or input locks. Preserve the normal menu controls.

## Connect visual direction and roles

Let project art and explicit user choices set shape, material, typography, icon treatment, surface depth and motion. Reuse a small project vocabulary while allowing roles to differ: a quiet reading surface, a tactile action and a discrete object slot need not have identical borders or radii. Across different concepts, ask what changed beyond hue without forcing a quota or randomizing identical inputs.

Choose the panel silhouette, surfaces, item or value emphasis and controls together in the first composition. Carry over useful relationships from a reference and choose their expression for this game. A coherent item family can share viewpoint, light and visual weight. Using the same illustration in the slot and detail view helps players recognize the selected object. If a reskin reads like the previous result, check which part of the silhouette, material or hierarchy still drives that impression. When the user approves the icons and asks for a new panel, focus the redesign on the panel and preserve the icon and interaction evidence.

For persistent HUDs, local support behind readable content often preserves the scene; focused reading may need a quieter opaque panel. Separate background opacity from text, icons and gauges. Look over bright, dark or busy gameplay when available. No universal opacity or screen-occupancy percentage applies.

Use material and depth to reinforce meaning, not to fill empty space. A native face/outline with a separate emblem can be cleaner than a generated frame over every rectangle. Image parts should match their actual display scale; detailed illustration and tiny text can pull the reading order in different directions.

## Preserve recognition and access

Judge painted icon bounds, optical center, occupied area and label spacing at actual display size; equal file dimensions do not guarantee equal visual weight. Preserve subject aspect ratio. Keep painted size separate from a reachable hit area, and avoid unverified glyphs whose appearance changes across clients.

Use the runtime guide for usable area, `AnchorPoint`, supported text-size behavior and platform controls. Retain suitable grouping during modest same-orientation resizing; adjust size/spacing or reflow where needed. Portrait and landscape can have different compositions. An Edit clone or simulator does not prove runtime adaptation or physical-device comfort.

Disclose detail when it reduces effort. Keep frequent actions, simultaneous comparison information and costs/consequences accessible before decisions. Preserve selection, scroll and relevant focus on return. Recommendation or goal-pinning examples apply only if that feature exists.

## Assemble and polish deliberately

Build controls as a single input target with only the useful visual layers: a face or stretchable background, frame, non-stretching icon, editable label, meaningful state indicators and optional effects. Distinct layers help when a part will resize, change state or be reused; a simple control or fixed image can be appropriate without extra layers. Check clipping, aspect and double outlines. Decorative children must not become competing inputs.

Present basic interaction feedback with the underlying state, not only at the final polish pass. When requested or delegated, use final UI effects to reinforce actual actions: for example a panel transition, a value change or a button response. Keep timing and intensity appropriate to this game, avoid creating mechanics for effects and honor reduced motion. Rapid open/close or interruption must resolve to the most recent intended state without waiting for an animation. Audio uses only approved assets. Verify observed behavior separately from static visual presentation.

## Compose real states together

Separate the state of the thing being shown from the player's selection, input focus and pending actions. Use only states present in the game. Give each a distinct cue that remains clear when they coincide. Color can reinforce a label, symbol, shape or position. For example, an inventory can show selection on an outline, equipment on a labelled badge, grade on a motif and unavailability on the action with a reason.

Tabs switch content, a single-choice group selects a value, and an action executes a verb. Their grouping, shape, wording and persistent/transient states should make the role clear. Shared visuals are fine when the roles remain understandable. Hover alone does not expose an action to touch or directional focus.

For unavailable actions, show the real cause and an accessible next option; pending is not success, and loading/error are not an empty inventory. Do not invent those states for decoration. When comparing stats, show baseline, unit and result; beneficial meaning comes from the stat, not the sign (a shorter cooldown may help). Preserve actual formulas and balance.

## Review the result, not the ingredient count

Inspect a relevant component at actual size and in its full screen context. Ask what reads first for the player's next decision, whether icon scale and viewpoint, type and surfaces belong together, whether edges and text hold up at use size, and whether the UI fits the world and situation. An inventory can foreground the selected object and equipment cue. An ammo HUD can foreground the current count and reload status while leaving the view clear. Compare the same camera, viewport, content and state where possible, and report any differences. Record visual judgment, asset loading and input evidence separately. Record skipped states instead of inferring them from a still image.

If the user keeps a design, preserve it. Keep useful corrections scoped to a component, screen or project using existing notes/tokens; no new manifest, screenshot quota, score or review gate is required. For image-boundary and slice inspection, follow the asset reference rather than duplicating its checklist here.

## Damage numbers

Use numbers when the player benefits from knowing amounts. If shown, keep the target identifiable. A world-space contact point projected into the view can keep a label near the strike as the enemy flies away. Check overlapping targets, rapid hits and the aiming area at gameplay size.

One option is to show a large value at contact, hold its position while it eases down to reading size, then let it rise and fade. With GuiService.ReducedMotionEnabled or an equivalent project setting, remove the bounce and travel while keeping contrast and reading time. Keep critical hits and healing distinguishable without relying solely on motion.

If the game shows estimated damage, keep remaining HP tied to confirmed state. Match [predictions and results](../../weppy-roblox-project-guide/references/combat-skills.md#prediction-and-confirmation) so the same hit never produces a second number through a health update.
