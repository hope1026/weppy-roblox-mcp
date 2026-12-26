# Game Feel Patterns

Read only the sections relevant to the requested experience. The examples are design options to evaluate, not requirements. Preserve deliberate exceptions and user preferences.

## Motion and weight

**Default for natural motion.** Vary speed within the action. Decide where force begins, where speed peaks and what brings the motion to rest. A lid can accelerate off its catch and slow near the hinge stop. A recoil kicks quickly and settles with diminishing movement. Use different curves for different phases. Keep a constant-speed platform linear when players rely on that speed. Preserve intentional stepped poses and reduced-motion preferences.

For a forceful swing, plant the supporting foot and shift weight through the knees and hips. Where the rig allows, start the hip turn first, then stagger the torso, shoulder, hand and blade tip. Maintain the grip and avoid sliding planted feet. Accelerate through contact, carry the blade past it, then damp the return. Blend into the next allowed pose, including another single swing. Keep cosmetic turns out of aim, camera and collision unless the rules couple them.

For procedural motion, sample each phase by elapsed time relative to its duration. For example, a drive can use squared progress and the return can ease out. Keep contact aligned with the actual hit window as speed changes. Watch at play speed for stiff synchronized joints, a drifting grip or a snap on interruption.

### Choose how to play the motion

Follow the creator's workflow. For a repeatable motion, first look for a compatible clip to play through an `AnimationTrack`, including on custom rigs. If none fits, author a clip or [bake a scripted sequence](#bake-a-repeatable-motion). If the same gait just gets faster, try adjusting playback speed. If stride length, support or posture changes, compare a distinct run cycle or blend. Check foot slip against actual travel through starts, turns, stops and loop boundaries.

Calculate adjustments for aim, terrain height, residual recoil or impact direction at runtime. A common flinch can use the incoming direction relative to the target, scaled by strength and resistance. A simple spinning shaft may need only a script.

When mixing layers, identify who moves the root and who writes each joint. For a grip adjustment on a `Motor6D`, apply it in [PreSimulation](https://create.roblox.com/docs/performance-optimization/microprofiler/task-scheduler) to the fresh pose from the Animator. If the joint has no fresh pose, use an unmodified baseline so the previous correction cannot accumulate. On interruption, remove only the correction you still own.

### Bake a repeatable motion

Baking saves poses as keyframes so a track can replay them. Use the project's authoring tools and keep the editable source. Try one representative action on the actual rig before converting a set.

1. Sample the fixed motion at known times. For a `KeyframeSequence`, build each keyframe's poses in the target rig's joint hierarchy. Preserve preparation, contact, recovery and any loop seam. Leave live corrections out. For a stationary strike, separate the body's motion from travel controlled by the game.
2. To reduce keys, interpolate between retained poses and restore samples where a foot or tool tip drifts most. A small shoulder error can move a long tool far. Check both the joint rotations and the tool tip at the scales used in play.
3. [Compare playback](../../weppy-roblox-mcp-guide/references/qa-direction.md#compare-motion) on the target rig, including between keys. When the track takes over, disable the original calculation for the baked layer. Check [repeated playback cost](../../weppy-roblox-project-guide/references/performance.md#measure-animation-cost) if performance motivates the change. Follow the [animation asset workflow](../../weppy-roblox-assets-guide/references/asset-library.md#animation-clips) for local previews and authorized uploads.

## Combat impact

**Feedback per event.** Give immediate input acknowledgement where the rules allow. Make hit and miss distinguishable with cues appropriate to the target, even if it resists movement. One sweep might play a single impact sound with a local spark on each victim. Keep separate strikes distinct. If using [damage numbers](../../weppy-roblox-game-presentation-guide/references/game-ui-patterns.md#damage-numbers), anchor them to the same contact.

**First implementation.** Read the action's timing and hit rule, then [choose the motion](#choose-how-to-play-the-motion) for the weapon or character. For rapid fire, a short recoil and muzzle cue can acknowledge each shot while the aim stays steady. Show a target reaction at the confirmed contact point on a hit. An unobstructed miss has only the firing cues. For a dodgeable slam, a raised pose and a readable danger area can anticipate the strike, followed by a localized impact when the existing hit window opens and a recovery pose as control returns. Choose movement that reads with the actual rig and gameplay camera. Match the game's visual style and reduce layered effects if repeated use hides the next attack. Try the action at normal speed, including a miss and a repeat or interruption, before copying its timing to other abilities.

**A traveling energy orb.** When local feedback fits, acknowledge input with the cast pose. At launch, read the firing Attachment after the pose updates and start the flash and orb there. An instant shot can do both on input. Cancelling during wind-up should leave no shot. The flash can follow the muzzle while the orb moves independently.

If the game predicts contact, show a brief cue only when the orb reaches a target under the local hit rule. When the server confirms a hit, show any missing impact at the confirmed position, even if the firing Attachment has moved. Use [prediction and confirmation](../../weppy-roblox-project-guide/references/combat-skills.md#prediction-and-confirmation) to distinguish successive hits on one target from a repeat of the same result.

For an unclear attack footprint or a burst that obscures the next attack, see the [boss ground slam](studio-vfx.md#boss-ground-slam).

**When it may help:** The player should recognize a successful hit or feel a particular attack's weight, but the current hit is hard to read or feels disconnected.

**Options:**

- Time the contact pose to the strike. If confirmation arrives later, add the missing hit cue without replaying the swing.
- Consider a brief, selective pause of the attacker's or target's visible animation at contact when a punctuated, stylized impact fits. Hitstop is distinct from gameplay stun: pausing presentation need not change movement, collision, damage timing, or input acceptance.
- Use anticipation, contact, and recovery to distinguish a heavy attack from a quick one when that rhythm is part of the design. Changing gameplay wind-up or recovery also changes balance and needs to be within the requested scope.
- Small camera or controller feedback can complement the hit when wanted. Respect camera stability and reduced-motion preferences; a clear pose, sound, or localized effect may already communicate enough.

**Reduce or omit:** Continuous-flow combat, strict timing, understated realism, rapid multi-hit attacks, or an explicit dislike of freezes or shake may favor uninterrupted animation. Do not suggest hitstop solely because the game contains combat. Avoid pausing the whole simulation or other players to sell one player's hit.

**If implemented:** Choose attacker and victim holds independently. When a pose must meet an unchanged gameplay deadline, cap the hold to leave time to finish and sample the remaining motion over that shorter interval. Skip the hold if contact arrives too late. Keep authoritative damage independent of cosmetic callbacks. Preserve and restore previous animation speed and state, including interruptions, death, and overlapping hits; do not blindly restore every track to a fixed speed. Decide how repeated effects combine so rapid attacks cannot accumulate an unintended long freeze. Keep unconfirmed local feedback distinct from confirmed-hit feedback.

**Judge it by:** Can the player read the hit while still controlling the character as intended? Compare isolated, rapid, and simultaneous hits. Check misses and delayed confirmation as well as successful hits. A stronger-looking hit is not a success if the requested flow is lost.

## Reward collection

**When it may help:** The user wants collecting something to feel satisfying, or wants the connection between an object and its destination in the HUD to be clearer.

**Options:**

- Confirm and grant the reward at the game's authoritative collection point. In a networked game, keep any early local collection cue provisional until the server confirms it.
- For a traveling-icon effect, animate a representation toward the relevant HUD destination. Optionally update an animated display total or emphasize the destination when the icon arrives.
- If the current balance matters immediately, update the number at confirmation and let the arriving icon provide only a pulse or sound. Delayed numbers are not required for a satisfying reward.
- For frequent small rewards, consider combining decorative particles or brief count transitions if that fits the pace. Preserve individually meaningful pickups when grouping would hide useful information.

**Reduce or omit:** Precise economy interfaces, immediate spending, restrained games, or rapid collection may benefit from an immediate number with minimal decoration. Do not obscure affordability or delay access to a granted reward to make the animation finish.

**If implemented:** Separate authoritative balance from presentation state. Grant a confirmed reward exactly once through the existing reward logic; an animation-completion callback must never grant it again or be required for payment. Purchases and other gameplay decisions use authoritative state, not the displayed number.

For example, a confirmed pickup may change the real balance from 100 to 110 while a decorative display still shows 100. If the player spends 30 before the icon arrives, the eventual display must settle on the current balance of 80, not an old captured target of 110. Queue or coalesce presentation events only if needed for the chosen effect. Handle consecutive pickups, out-of-order arrivals, UI closure, skipped effects, and respawn by reconciling with current authoritative state. Do not replay the reward transaction during reconciliation.

**Judge it by:** Is collection acknowledged promptly? Does the animation clarify where the reward went? Verify repeated pickups, spending during flight, and interrupted or skipped animation. The reward must remain correct and the visible value must converge to the current balance.

If collection starts from a notification, [trace the same signal through the UI and world](../../weppy-roblox-game-presentation-guide/references/visual-meaning-and-hierarchy.md#follow-a-signal-to-its-end). Try opening the notice without claiming, then a delayed or rejected claim. Verify which cues persist and that only confirmed grants change the displayed amount.

## Movement

**When it may help:** The user wants forgiving traversal or reports that intended inputs are being missed. First distinguish a bug or latency issue from intentionally strict control rules.

**Options:**

- A short jump-input buffer can retain an early press until the character becomes eligible to jump.
- A small edge-grace window can allow a jump just after leaving a ledge when forgiving traversal is intended.
- Landing pose, sound, or a localized visual cue can make contact readable without changing the movement rules.

**Reduce or omit:** Precision challenges, rhythm-based timing, established competitive rules, and deliberately unforgiving traversal may depend on the exact input boundaries. Buffering and edge grace are gameplay changes, not automatic polish. Preserve strict controls when requested; presentation-only feedback may be the fitting option.

**If implemented:** Tune any window to the game's pace rather than prescribing a fixed number. Consume a buffered input once, expire it predictably, and preserve existing jump eligibility and restrictions. Keep cosmetic landing effects separate from movement locks unless a lock is explicitly part of the intended feel.

**Judge it by:** Compare successful inputs, near misses, repeated presses, ledge departures, and landings at different frame rates where relevant. Check that the chosen assistance does not create extra jumps or erase an intended challenge.

## Interaction feedback

**When it may help:** A press, pickup prompt, or interaction feels unresponsive, or the player cannot tell whether an action is pending or complete.

**Options:**

- A small pressed state or sound can acknowledge input promptly, before a remote result is known.
- Use a pending indication when waiting matters, then a distinct result cue when success or failure is confirmed.
- Match the intensity to the action's importance: a routine click and a milestone need not receive the same celebration.

**Reduce or omit:** Deliberate suspense, sparse interfaces, or repetitive interactions may call for subtle or silent acknowledgement. Avoid bouncing every control, blocking continued play with celebration, or adding sounds against the user's preferences.

**If implemented:** Keep input acknowledgement separate from a promise of success. Handle rejection, cancellation, repeated input, and late responses without displaying contradictory results. Do not change whether repeat actions are allowed merely to simplify an animation.

**Judge it by:** Can the player distinguish accepted input, pending work, success, and failure at the intended pace? Check rapid input and delayed responses. Keep only cues that help the experience the user asked for.
