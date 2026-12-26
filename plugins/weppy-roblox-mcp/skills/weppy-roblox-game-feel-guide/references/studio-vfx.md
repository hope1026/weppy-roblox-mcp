# Build and tune visual effects in Studio

Start in the gameplay camera. Decide what players should recognize from the effect's shape, direction and timing. Let the strongest contrast draw attention to the most urgent cue. Preview one change at a time in the same scene, then trigger the action through normal play. [GDC artistic principles of VFX](https://www.gdcvault.com/play/1023943/Visual-Effects-Bootcamp-Artistic-Principles) · [Riot Games on clarity and visual style](https://www.riotgames.com/en/artedu/visual-effects)

[Compare competing events](../../weppy-roblox-game-presentation-guide/references/visual-meaning-and-hierarchy.md#choose-what-stands-out) at normal speed. Trigger a common cosmetic effect during a time-sensitive cue. Check whether the source, direction, affected area and last moment to respond remain clear. Keep any boundary aligned with the actual effect. Try reducing the decorative burst before making every signal brighter.

## Give the effect its image

In the first playable action, use a project sprite or a texture made for the chosen style where the player needs to see the action start or resolve. For an inked steam cannon, draw a tapered flash aligned with the barrel and a broken ring of vapor at the impact point. Trigger the flash on firing and the ring on contact. A quiet gardening game might use a small watercolor bloom where a drop reaches the soil. Choose the image for the event the game actually has.

Apply the art to the effect in Studio and trigger the action against the game background. At normal speed, can the player see where it came from and what it touched? If the texture is missing or a fallback renders, identify what actually appeared before adjusting timing or adding particles.

## Choose the object by what moves

- A slash following a blade can use a `Trail` between two attachments on the moving blade. Enable it for the swing and tune its lifetime to leave the next swing readable.
- An electric arc joining two endpoints can use a `Beam`. Move its attachments with the intended endpoints.
- Sparks, dust and steam can use a `ParticleEmitter`. Parent it to an oriented `Attachment` on a part for a precise origin. Use a burst for a single impact and continuous emission for a working exhaust. For a Studio burst preview, `manage_effects.emit` acts on an existing emitter. Wire the in-game effect to the actual action or machine state so you can test its timing, location and cleanup. [Roblox effect objects](https://create.roblox.com/docs/effects) · [Particle emitters](https://create.roblox.com/docs/effects/particle-emitters)

## Boss ground slam

1. Read the attack's existing footprint, origin, direction and active window. Match the ground warning to that geometry (a forward cone reads differently from a circle). At gameplay distance, check positions just inside and outside the boundary during the active window. If the warning and hit disagree, identify the discrepancy before changing the visual. Preserve the intended combat rules.
2. Put the impact at ground contact when the strike lands. A dodge still produces the ground impact. Show a target's hit reaction only on a confirmed hit. Decorative dust can extend beyond the damage area if players can still tell where the danger ends.
3. Fire ordinary attacks through the warning at normal speed. If every flash competes with the edge, first reduce the screen area, brightness or duration of the overlapping flashes. If sparks hang like confetti, try a short burst with higher initial speed, drag and a shorter lifetime. Replay from the same position and see whether both the strike and the next warning remain legible. [Roblox burst example](https://create.roblox.com/docs/tutorials/use-case-tutorials/vfx/use-particles-for-explosions)

## Moving airship exhaust

Watch the outlet as the hull turns, then watch particles that have already left it. If steam starts beside the pipe, correct the attachment position and orientation. If old puffs turn with the hull, inspect `LockedToPart`. For a plume that lingers in the air, release the emitted particles from the moving part. Tune `VelocityInheritance` separately if they should carry some of the ship's velocity at release. [ParticleEmitter properties](https://create.roblox.com/docs/reference/engine/classes/ParticleEmitter)

If the exhaust looks like identical white beads, try a soft-edged texture and vary size and transparency over each particle's lifetime. Start small at the outlet, expand, then fade. View a pass from the ground to check the plume against the ship's silhouette. A distant moored ship may already read clearly from hull motion alone.

## Scale effects by distance and importance

When many effects overlap, [compare the first burst, sustained fire and cleanup](../../weppy-roblox-project-guide/references/performance.md#compare-the-cost-of-repeated-content) at the same camera distance. Check that emitters and their event connections are released or returned to a bounded pool.

Choose the local presentation when an impact arrives. At close range, keep the flash and direction readable. If the blast fills the screen, thin overlapping smoke first. At medium range, reduce the particle count passed to `ParticleEmitter:Emit()` for a burst or lower `Rate` for continuous exhaust. Skip creating a distant or offscreen one-shot decoration when it conveys no useful information. A persistent plume can resume when the camera approaches. [Roblox particle emitters](https://create.roblox.com/docs/effects/particle-emitters)

Give a distant attack that can still reach the player a clear direction or danger boundary even when decorative debris is omitted. Keep the timing and footprint of the actual hit unchanged. Choose the cutoffs using the game's camera, screen coverage, simultaneous effects and target hardware. Replay the busiest exchange at multiple distances and compare frame times and warning readability. For server or network costs, use [Game performance](../../weppy-roblox-project-guide/references/performance.md).

## Check a busy view and a reduced-quality view

Compare a single event with the busiest relevant view at normal speed. Large, overlapping translucent sprites make the renderer draw the same pixels repeatedly. If smoke fills the camera, try smaller sprites, a shorter lifetime or a lower emission rate. Compare frame time on a target device before claiming a performance improvement. [Roblox performance guidance](https://create.roblox.com/docs/performance-optimization/improve)

Compare low and high Studio graphics quality at the same camera. Low-memory clients can also disable flipbook animation. Give an essential warning a readable shape even without the animated texture. Check that the danger boundary, direction and confirmed hit still read while secondary detail falls away. Report separately what was seen in preview, observed in Play and measured on hardware. [Roblox artist guidance](https://create.roblox.com/docs/onboarding/artists) · [Particle quality in Studio](https://create.roblox.com/docs/effects/particle-emitters)
