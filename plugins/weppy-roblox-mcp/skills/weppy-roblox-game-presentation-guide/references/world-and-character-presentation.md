# World and Character Presentation

These options support play and the intended atmosphere. They do not prescribe realism, cartoon styling, a biome, a camera, or a character system.

## Start with the player's view

When building a new space, a small representative scene can reveal more than separately polishing a large map and menu. Put a character or existing avatar in the intended camera, give the space a meaningful destination or interaction, and add the UI that supports it. This is a useful iteration strategy, not a mandatory milestone.

Use movement and camera distance to judge scale: doorways, paths, platforms, interaction distances, sightlines, and empty space. An overhead collection game, close third-person exploration game, and first-person interior require different visual detail and silhouettes. Check traversal and collision separately from appearance when the task includes working gameplay. For props intended to rest on terrain or grow from soil, inspect their actual contact points: tilted leaves, stems, feet, and foundations can leave accidental gaps even when their centers seem well placed. Preserve intentional floating forms.

## Art-direct one game view

When the creator delegates a visually finished scene, recommend the strongest route available for the requested look. Preserve a named style, asset or production constraint. For new original environments, start from concept art when local image generation is available and authorized. Show the view from the intended player camera: ground and route in front, a working landmark in the middle, a distant skyline. Read that image to choose the large masses, values and materials to build. A concept image is a design reference; the deliverable is geometry and characters rendered in Studio.

Prioritize the few forms that carry the shot. For a prominent landmark, costume or prop, use Blender or another suitable modeling route if it can deliver the shape into Studio. Plan the transfer early: retain separate material groups, orientation and pivot, then check the actual import from player height. A local visual study can carry a deliberately block-built asset from Blender as a description of colored cuboids with dimensions and transforms, reconstructing them as native Parts; preserve bevels or curved profiles with an appropriate mesh route. A .blend file by itself does not show what the player sees.

For a delegated environment with an available Blender installation, take the concept into a representative production asset early. Compare the proposed asset at player scale in Studio before filling the map. A hero prop, layered shoulder and helmet assembly, articulated tree or roof with a distinctive profile can carry more of the shot than hundreds of trim Parts. If choosing another method, judge the first asset against the same silhouette and material goals. Keep the parts that express depth: an opening between brim and face, a shoulder overlapping an upper arm, a ridge breaking the roof skyline, stepped stone under timber. Native material, face shading or a restrained stud pattern can distinguish wood, cloth, armor and ground at this distance. A painted rectangle on a flat frontal wall rarely supplies those planes.

One upload-free Blender route for a block-built scene is to model the fitted cuboids and wedges as collections, retaining the .blend as source. Export each piece's dimensions, world-space basis, center and material color from Blender. Reconstruct those shapes in Studio with the same relative transforms, remapping Blender Z-up consistently into Roblox Y-up for position and basis. Use meshes when the authored shape depends on contours that Parts cannot preserve. Re-evaluate the silhouette in the target camera; do not replace a detailed modeled asset with its bounding box.

For a block or voxel world, build clusters with a directional silhouette. A crown of leaves can step outward on one side with light on upper planes, a rock ledge can break into offset strata, and a character silhouette can have a distinctive shoulder, pack, hood or tool. Reuse a crafted family with changes to the outline, height and facing. Keep a round object where roundness is intentional. Compare the two actors at normal camera distance with labels hidden: can their equipment, stance and gaze explain which is the player and what the NPC does? If they merge into the scenery, change the silhouette, value contrast or framing before adding details.

Compare the working Studio shot with the concept while there is still time to reshape it. Look at the fraction of the frame occupied by each actor and the landmark, changes in the roof and terrain skyline, recesses under eaves or armor, and where light separates one plane from the next. If a character's defining piece looks like a colored block, build the clasp, crest, joint or garment edge that identifies it. Frame the interaction close enough to read faces and equipment while keeping a path and background visible. Use the concept to make real color, shape and framing revisions; generating it is only the start.

Check depth in the real camera: can a player see the route continuing beyond the meeting, a contrasting middle-distance form and a separate horizon? If the foreground avatar or a full-width roof hides that relationship, adjust the lens, stage the actors on opposing thirds, or move the landmark off-axis. Retain room for the actor's silhouette and equipment above the hotbar. At this distance, one solid cube for a visible head of hair, one rectangular armor plate or a wall-sized triangular gable can lose the design from the concept. Preserve clumps and overlaps, the recess between head and collar, and projecting roof courses or cut stone where they define the look. For a purposeful pose, angle the head toward the other actor and give the hand a clear contact or gesture. Choose only details that survive in the whole shot. Use the available visual tools to see the revision from that same view.

Finish the same view with the selected UI art. If the HUD needs original pictograms, button faces or a progress frame, use the UI Studio production workflow even when the world is made of Parts. Match palette and lighting across 2D and 3D; a block world does not require constructing the icon illustrations out of rectangles. Review the complete viewport and accurate crops. Verify what was actually rendered. A visual-only request ends with visual evidence.

## Give space a readable purpose

Consider how a new player recognizes where they are, where they can go, and what they can interact with. Shape, light, contrast, framing, repeated landmarks, props, and signage are alternative tools. For a tutorial that asks players to travel to a destination, pair these landmarks with [guidance from the avatar to the destination](game-ui-patterns.md#guide-the-current-action). Preserve any area the creator explicitly wants players to navigate unaided.

Use foreground, activity space, and background to control visual emphasis. Clutter can support a setting while leaving the relevant path and interaction distinguishable. Repeating the same prop uniformly across an area rarely establishes its purpose on its own. Indoor rooms, cities, obstacle courses, and abstract spaces need not begin with terrain generation. For natural landscapes, the environment guide's terrain, mood, and scatter tools may be useful.

### Distinguish facilities on approach

In a hub, a departure gate might lead the eye, usable stations show their distinctive working parts, a sign offer directions and background machinery complete the scene. During a repair task the bench may deserve the strongest emphasis. Use as many distinctions as the place needs. [Compare related silhouettes](visual-meaning-and-hierarchy.md#recognize-related-objects) and materials at a distance. Reserve detailed status and input cues for a useful range. Keep a distant destination marker where guidance calls for one.

For example, a finished hatch can open the shell and light a green lamp. Show the owner's collection prompt only when usable. A neighbor may still have a visit or help action. A shutter and “Under maintenance” can identify an unfinished station without promising an unlock. A real lock can point to a known prerequisite. Preserve actual permissions and intentionally hidden routes.

Check the background directly behind the actor and interaction point. Move competing detail outside that sightline or adjust local light and surface contrast while keeping the setting rich. [VALORANT's environment team](https://playvalorant.com/en-gb/news/dev/the-art-of-valorant-map-environments/) uses player height for its particular view. In a top-down game, inspect the ground behind the actor.

## Shape for the gameplay camera

From the player's approach, identify the large outline first, then the forms that give it a role. A distant warehouse may read from its roofline and loading bay alone. For an enemy pair, compare unlabeled silhouettes at encounter distance. A hunting machine could have a low body and a projecting split jaw, while a furnace guardian carries its firebox high between heavy striking arms. Preserve the specific features that make a supplied reference recognizable. If the two read as the same chassis at different scales, change their proportions and stance before adding small details.

Take the character and a prop on the player's route beyond their blockout in the first scene. On a voxel mount seen from behind, overlap the back plates and leave a gap around the moving shoulder. On a roadside boiler, step the tank into its narrower collar and turn an outlet pipe toward the machinery it feeds. Let geometry carry the outline and openings. Painted seams, rivet rows or changes in face tone can carry surface detail across broad panels. Match the material to the setting: a wooden stall might show layered boards and end grain. Walk past the prop and look at the actor from the usual play angle. Keep the features that still describe their shape, material or use at that distance.

Choose [model parts and articulation](../../weppy-roblox-assets-guide/references/generated-assets.md#shape-and-articulate-a-model) when building the representative model. Use the [model playtest](../../weppy-roblox-mcp-guide/references/playtest.md#representative-models) to judge it in the game before making similar variants.

## World markers

A world marker helps players find a place or target. A quest icon that follows an NPC and faces the camera is a billboard marker. A ring painted at a destination or a fixed 3D arrow also guides players to a world location. Use the gameplay camera to check the distance, direction and occlusion that affect the marker. See the presentation table in `weppy://ui-studio/guide` for Roblox authoring scope.

## Relate characters to the world

At the intended camera distance, silhouettes, proportions, pose, movement, clothing, and a small number of identity features can distinguish roles. Color is one possible channel, not the only one. A character can feel integrated through compatible scale, lighting, materials, and motion without sharing every color or shape with the environment.

An existing Roblox avatar may be the right identity; a game-specific character is another option. Do not replace user avatars or add monsters simply to make a scene look more authored. A static preview of a character is not evidence of rigging, animation, or playability.

Compare allies, opponents and neutral characters at encounter distance. Keep a recognizable stance or emblem across outfit changes and make facing readable when direction matters. An affiliation mark, a grade motif, a temporary status symbol and a ground ring for selection can coexist without recoloring the entire character. Keep intentional disguises intact.

## Connect presentation without flattening it

Choose relationships that fit the game: a quiet world with sharp UI signals, a tactile workshop with illustrated inventory parts, or an almost invisible interface in an atmospheric interior. Coherence does not mean identical materials or a single radius everywhere.

When practical, compare the world, avatar, and UI together. Is the relevant subject visible? Does UI treatment belong to this intended experience? Does lighting preserve the necessary information? A screenshot helps answer composition questions; play and input observations answer different ones. Reduce expensive detail or effects when their contribution is weak on target hardware, rather than treating a large asset count as quality.

For a moving landmark or responsive scenery, see [environment motion](../../weppy-roblox-environment-guide/references/environment-workflow.md#give-environment-objects-a-reason-to-move). For the timing of a new action or a feedback revision, see the [game feel guide](../../weppy-roblox-game-feel-guide/SKILL.md). This presentation guide does not require shake, particles, hitstop, animation quotas, or extra mechanics.
