# Generated Assets Reference

For the production workflow and image-source priority, see “Build game UI” in `weppy://ui-studio/guide`.

When a finished set's visual direction is unresolved or a user reports that native blockout surfaces still look unlike their intended game UI, inspect candidate panel/button/slot parts as well as icons. Consider reviewed project skins, [free Creator Store assets](creator-store.md), and external free packs with confirmed usage terms. Inspect the actual visual fit for the role. Show real inspected examples with a recommendation if the user wants to choose. When the user delegates direction, choose a suitable candidate within existing authorization. Distinguish a functioning blockout from the requested visual result and report an unresolved gap honestly. Explicit native/text-only requests remain valid.

For new UI art, check generation before constructing controls. Keep existing project art where it already serves the role. For local AI images, confirm a callable image tool and a local output channel; do not infer capability from a model or client name. If generation is unavailable, follow the per-equipment preview and original-image workflow in “Build game UI”. Reuse the same accepted original for repeated views of an item. A native fallback for one missing image still leaves the other items eligible for store art.

## Preview generated HUD art locally in Studio

To render a cropped generated PNG in a Studio client without uploading, use the bundled [local image preview converter](local-image-preview.py) with Python and Pillow. For example, run `python3 local-image-preview.py pouch.png PouchPreview.client.luau --max-edge 96` from its directory. Use a larger edge for a wide painted progress rail. Create an ImageButton or ImageLabel in the sample GUI and add the emitted source as a LocalScript child of that image control with `manage_scripts`. Keep the real button hit area and the editable fill separate. Use the target Studio client frame for the visual review; Edit mode does not run LocalScripts. This preview is local; reusable live assets need an authorized published image. If editable images are unavailable, report that evidence and use a supported route. Keep a working image as an image rather than expanding its pixels into hundreds of GuiObjects.

For a visual study without a remote upload, preserve the original PNG and test one small icon on a dedicated ImageLabel first. One verified Edit-mode route uses a local Studio Run Script and an EditableImage. Decode the PNG **outside Studio** into RGBA pixels, size the preview for its target control, and package those pixels in a loader file alongside the sample. In the loader, verify the decoded buffer has exactly width × height × 4 bytes, then use `AssetService:CreateEditableImage({Size = size})`, `image:WritePixelsBuffer(Vector2.zero, size, pixels)` and `label.ImageContent = Content.fromObject(image)`. PNG file bytes themselves are not an RGBA buffer. Load the file through Studio's Run Script action; keep large pixel payloads out of the command bar. Check one real viewport render before loading the rest. Preserve the loader for reopening: an object-backed preview is session-local. Report it as such. If the API is unavailable, use a supported image source in scope.

For a local scene with multiple images, an isolated client-side preview can rebuild the same EditableImages from embedded RGBA data in a sample LocalScript during Studio Play. Set the sample camera to the authored view, render the UI into PlayerGui and capture that client with the WEPPY playtest frame tools. Entering the client for a rendered frame does not require implementing or exercising game mechanics. Keep packed image data separate from the UI layout and write it in bounded chunks when the tool limits payload size. Check real pixels from one small icon, then load the remaining images. Keep the original PNG files. An Edit screenshot alone will not execute this preview script.

## Check assets before publishing

On a publishing request, confirm the intended Experience and Place, then run `system_info.publish_asset_check` on the intended Edit Studio connection. The report covers assets and script hints in that DataModel. Run it on the actual assembled Place if a build tool supplies game files. Dashboard → Playtest → Before publishing offers the same check.

Use a local or temporary finding's instance path and property to identify the source artwork. Reuse a Roblox asset if it belongs to the correct creator or is shared with the Experience. If a new upload is needed, identify the original file and creator, reuse the user's authorization or ask for the missing scope, then follow the existing upload workflow. Replace the reference with the returned backing asset ID where the property expects the backing image, including in asset catalogs used by scripts. Recheck before publishing. Local preview scripts and in-game procedural images have different requirements. For authored art, a registered image can replace the preview path without enabling extra game settings. For a deliberately dynamic effect, verify the required image/mesh APIs and the runtime fallback.

For an implicated registered model, follow [Read registered asset versions and dependencies](open-cloud-upload.md#read-registered-asset-versions-and-dependencies). Registered IDs and script hints need separate evidence. Confirm moderation and permission for the target Experience with Roblox. After publishing, open that version in Roblox and reproduce the relevant HUD, animation, sound or effect. Pay particular attention to authored images used by particles and effects that only appear in combat. Report skipped scripts and other scan limits.

## Source and authorization

Local image generation and Roblox upload have separate approval scopes. Reuse authorization already granted for the relevant operation. Before remote mutation, run the relevant preflight and obtain only missing authorization covering the actual files, count and Creator. Generation authorization alone does not grant upload authority. Use the [Studio upload](studio-upload.md) or [Open Cloud reference](open-cloud-upload.md) for the selected path; never ask for a raw credential in chat.

A whole-screen concept is not a production part or a working Studio interface. For optional UI concepts, use the [visual reference workflow](../../weppy-roblox-game-presentation-guide/references/visual-reference-workflow.md); a general UI request does not authorize concept generation. Honor an existing explicit request and do not repeat declined offers.

Save supported local outputs and preserve the input/source when useful. `manage_open_cloud_assets.upload` registers a stable local copy in the selected Asset Library scope; `manage_open_cloud_assets.link` reuses an existing Roblox ID. Do not upload again merely to use the same approved part in another UI.

## Choose a UI part before generating

A control may combine one input target with a native or stretchable image face, a separate icon, editable label, state cues and optional effects. Choose only useful layers; one fixed image or a simple native control can be enough. Keep changing names, values, state and behavior in editable native UI. A simple face, outline, gauge or state marker can be native; item imagery, a project-specific emblem or distinctive framing may benefit from an image. Do not replace every existing surface with the same generated border.

| Part | Composition and delivery |
| --- | --- |
| Fixed icon or portrait | Design for the smallest real use. Favor a clear silhouette, meaningful large features and sufficient line weight; added detail or upscale does not repair poor small-size recognition. |
| Stretchable border or panel image | Keep distinctive ornament in fixed corners; use plain or even edge bands and center. Keep a non-stretching emblem separate and leave dynamic labels to the engine. |
| Existing approved set | Extend with the actual approved image as an editing reference when supported. Match perspective, lighting, material, edge treatment and visual weight; a style name alone does not establish that match. |

Use the image tool's real alpha support when available. A contrasting flat background plus removal is an alternative only when that removal path exists and its output can be inspected; it is not a universal provider rule. Do not ship a painted checkerboard as transparency.

## Inspect the delivered file and assembly

For an authorized generated frame that must resize, include the slice behavior in the production prompt. A full illustration with edge-to-edge motifs will distort when stretched. Ask for a single frame part whose corner ornaments remain outside the stretch zone. For example:

> Make one transparent game UI frame in the project's material and silhouette. Leave clean alpha around its outside. Fit each corner ornament entirely inside a fixed corner block. Between corners, use straight top and bottom bands that extend horizontally and straight side bands that extend vertically. Use an even, quiet center that can resize on both axes. Supply only the frame artwork. Put any large emblem on a separate part and leave all text, icons and dynamic states to native UI.

Before applying it, compare the same source as a full stretch and as a slice at the narrowest and widest relevant sizes. Use the output pixels to place slice lines, and adjust or reject art if a line cuts an ornament or produces seams. [Roblox 9-slice guide](https://create.roblox.com/docs/ui/9-slice)

The requested canvas size is not evidence of the actual file dimensions. Check the output's real size, painted bounds, transparent margin, subject aspect and optical alignment. Fit or intentional crop should preserve what the player needs to recognize. Normalize a set's apparent weight without stretching its subjects.

Inspect alpha boundaries on light/dark backgrounds and at real display size when practical: halo, color spill, residual pixels, inner contamination and broken contours are asset issues. Intentional wear belongs to the chosen surface treatment; it does not excuse unrelated pixels outside the silhouette. Preserve the original when producing a cleanup variant.

For 9-slice, choose `SliceCenter` and `SliceScale` from the actual usable image and target geometry after upload. Preserve fixed corners and verify all four edges at small and large uses. The imported source can differ from the generation output; do not copy source-pixel assumptions or another frame's coordinates. Tile repetition and stretching are different rendering choices. Atlas crop (`ImageRectOffset`/`ImageRectSize`) selects a region and is separate from slicing.

Check the composed native background, existing `UIStroke`, new image and state overlays together. An uncovered square background or doubled outline can remain outside a cut-corner frame. Decide which layer draws each boundary. Check that the new art keeps the player's selection and any other relevant states distinguishable. Reuse a native tint/badge when it serves the state; do not generate one image for every state by default.

Upload completion and `IsLoaded` establish delivery/loading, not clean borders, readability or visual quality. Inspect relevant rendering separately and report what was not checked. Keep reusable approved IDs and known crop/slice choices in existing project/asset records where supported; no new manifest or compulsory review gate is needed. See [game UI patterns](../../weppy-roblox-game-presentation-guide/references/game-ui-patterns.md) for composition rather than asset-only fixes.

## Shape and articulate a model

Start with the major masses and look for an approved project template to reuse. Break up the silhouette where it changes thickness or direction, needs a visible gap, or moves independently. Taper a tail in sections, separate a jaw at its hinge, or step down from a broad thigh to a narrow shin. Keep a continuous plate or distant wall simple. Place small details where players will see or use them. [Shape for the gameplay camera](../../weppy-roblox-game-presentation-guide/references/world-and-character-presentation.md#shape-for-the-gameplay-camera)

Choose editable Studio parts for modular forms when spacing and angles carry the silhouette. A mesh authored in Blender or generated and reviewed in Studio can capture a distinctive curve or taper. Use runtime geometry when play needs to change the shape itself. A shaped hull can use a separate rotor and a simple boarding collider.

Keep pieces separate when they move, appear, disappear or accept interaction independently. Preserve spatial boundaries when areas need to stream independently. Combine surfaces that always share a transform, visibility and lifetime when it makes the model simpler. Repeat the approved mesh and compatible appearance where copies should look alike.

Check the actual mount, local offset, scale, pivot and motion clearance on a representative assembly. Use a `WeldConstraint` or attachment-based `RigidConstraint` for a fixed connection, or the joint that lets the piece move as intended. Set `Anchored`, `Massless`, `CanCollide`, `CanTouch`, `CanQuery` and `CastShadow` by function. For example, moving trim can follow its assembly with no collision, while a fixed platform can remain anchored and collidable. Try the full motion, the actual approach and any needed collision or raycast. [Representative model playtest](../../weppy-roblox-mcp-guide/references/playtest.md#representative-models)

## Manage runtime mesh lifetime

Use a variable-size `EditableMesh` while adding or removing vertices or faces. If topology is stable, consider a fixed-size copy with `CreateEditableMeshAsync(Content.fromObject(source), {FixedSize = true})`. Link multiple MeshParts to one source when they should all show the same edits. Allocate independent editable copies only for independent changes. Check both returned `nil` and errors on allocation, and keep a usable current or fallback appearance when loading fails. A copy still needs memory while the source is live, so try reuse or a reviewed registered mesh if the copy cannot fit.

For a finished runtime shape, check availability and the returned `Enum.CreateContentResult.Success` before using `CreateDataModelContentAsync` output. The resulting opaque content is temporary and scoped to that DataModel. Use the authorization and upload workflow above when you need a registered Roblox asset. Before destroying an editable source, make sure every consumer that needs it has switched to a ready reference. After a yielding load, check that the owner is still present and the request still current. Dispose of an unused result from a superseded request and release owned geometry when its last consumer leaves. Confirm the fallback and budget on the target client. [EditableMesh](https://create.roblox.com/docs/reference/engine/classes/EditableMesh) · [AssetService](https://create.roblox.com/docs/reference/engine/classes/AssetService#CreateDataModelContentAsync)

When a custom Studio mesh needs a Luau operation, `execute_luau` provides `Content.fromObject` and `Content.fromUri`. Keep the load and its checks in the main body so the caller receives the final result. Return a short summary of the created instances and inspect their paths afterward. If execution times out, check which objects already exist before retrying. Launching a detached task does not establish that a mesh is ready.

## Inspect mesh reuse

Use the read-only Pro action `manage_assets.inspect_mesh_usage` in Edit mode. Set `sourcePath` to one unique Studio path or omit it to use the current selection. Select the target in Studio if siblings share a name. Use `maxDescendants` and `maxDepth` to bound the scan and check the returned scope before comparing counts.

Compare mesh references and the reported appearance within each group. An asset ID and version identify a registered reference. Object-backed identity is valid within the same scan. Treat opaque or unreadable references as unconfirmed. Check representative paths for unexpected textures or duplicate asset IDs on visually similar copies. The report can also show part flags such as `CastShadow` and `CanCollide`. Use [playtime render evidence](../../weppy-roblox-project-guide/references/performance.md#compare-the-cost-of-repeated-content) for draw calls, frame time and memory. To locate a known asset ID in local synced files, use the Asset Library usage scan.

## Review a model after creation or import

Use `manage_assets.review_model` with its actual `sourcePath`. Supply `modelExpectations` for measured requirements such as height, an exact part base color or spacing between uniquely named parts. An empty expectations object requests observed appearance. Separate missing or ambiguous measurements from measured mismatches.

For visible design issues, pass `visualReview.goal` and the real names of the affected parts. After inspecting the screenshot, name the part to edit exactly as it appears in Studio in your `observation`. This example assumes a screenshot showed the stated issue and the installation calls for 3.2 studs between the mount centers.

```json
{
  "action": "review_model",
  "category": "model",
  "sourcePath": "Workspace.Console",
  "expectedUse": "interactive",
  "modelExpectations": {
    "distances": [{ "from": "LeftMount", "to": "RightMount", "axis": "x", "distance": 3.2 }]
  },
  "visualReview": {
    "goal": "Make the lever tip recognizable from the player's approach.",
    "focusParts": ["LeverTip", "Faceplate"],
    "observation": "From the approach, the top edge of Faceplate overlaps the lever tip and hides its outline.",
    "preserve": ["Keep the two mount centers 3.2 studs apart along world X.", "Keep the lever pivot in place."]
  }
}
```

`data.visualReview` reports the current view and projected bounds of the named parts, or why a projection is unavailable. Inspect the screenshot for overlap, texture appearance and readability. If a repair is within scope, change the geometry implicated by that observation, such as lowering the faceplate edge directly behind the tip. Use the same part instances for both photos. If working on a copy, create it before the first capture and edit it in place. Keep other parts and their material patterns fixed. Capture the revised model from the recorded view, check the fit again, and describe the observed result. When no image has been inspected, omit `observation` and leave the visual result unverified.

## Roblox model generation

1. Call `manage_assets.generate_model` with the requested prompt, schema mode, parent and review policy. To condition the generation on a reference image, also pass `referenceImageAssetId` as the decimal string ID of a Roblox Image that Studio can access. For a local image, use the existing authorized image-upload workflow first and pass the returned backing Image ID. Preserve any image-conditioned error for the user.
2. Treat the result as a Studio model path, not a remote Roblox asset or Asset Library item.
3. Use `manage_assets.review_model` when inspection or local registration is needed.
4. Confirm authorization covers temporary embedded-resource or remote upload before executing it.
5. Verify the model path, review/bounds, textures and returned Roblox IDs; never invent them.
