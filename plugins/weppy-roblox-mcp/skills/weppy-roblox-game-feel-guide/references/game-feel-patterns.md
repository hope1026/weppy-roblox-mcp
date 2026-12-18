# Game Feel Patterns

Read only the sections relevant to the requested experience. The examples are design options to evaluate, not requirements. Preserve deliberate exceptions and user preferences.

## Motion and weight

**Default for natural motion.** Vary speed within the action. Decide where force begins, where speed peaks and what brings the motion to rest. A lid can accelerate off its catch and slow near the hinge stop. A recoil kicks quickly and settles with diminishing movement. Use different curves for different phases. Keep a constant-speed platform linear when players rely on that speed. Preserve intentional stepped poses and reduced-motion preferences.

For a forceful swing, plant the supporting foot and shift weight through the knees and hips. Where the rig allows, start the hip turn first, then stagger the torso, shoulder, hand and blade tip. Maintain the grip and avoid sliding planted feet. Accelerate through contact, carry the blade past it, then damp the return. Blend into the next allowed pose, including another single swing. Keep cosmetic turns out of aim, camera and collision unless the rules couple them.

For procedural motion, sample each phase by elapsed time relative to its duration. For example, a drive can use squared progress and the return can ease out. Keep contact aligned with the actual hit window as speed changes. Watch at play speed for stiff synchronized joints, a drifting grip or a snap on interruption.

## Combat impact

**Feedback per event.** Give immediate input acknowledgement where the rules allow. Make hit and miss distinguishable with cues appropriate to the target, even if it resists movement. One sweep might play a single impact sound with a local spark on each victim. Keep separate strikes distinct. If using [damage numbers](../../weppy-roblox-game-presentation-guide/references/game-ui-patterns.md#damage-numbers), anchor them to the same contact.

**First implementation.** Read the action's timing, hit rule and weapon or character setup. For rapid fire, a short recoil and muzzle cue can acknowledge each shot while the aim stays steady. Show a target reaction at the confirmed contact point on a hit. An unobstructed miss has only the firing cues. For a dodgeable slam, a raised pose and a readable danger area can anticipate the strike, followed by a localized impact when the existing hit window opens and a recovery pose as control returns. Choose movement that reads with the actual rig and gameplay camera. Match the game's visual style and reduce layered effects if repeated use hides the next attack. Try the action at normal speed, including a miss and a repeat or interruption, before copying its timing to other abilities.

**A traveling energy orb.** On local input, show the cast and launch flash immediately if the skill should feel responsive. While the flash is visible, read the firing Attachment after the character pose updates each frame. Start the orb at the launch position and let it follow its own path as the character moves or turns.

If the game predicts contact, show a brief cue only when the orb reaches a target under the local hit rule. When the server confirms a hit, show any missing impact at the confirmed position, even if the firing Attachment has moved. Match the cast and target to cues already shown so the shooter hears the launch and sees each intended impact once. On rejection, let provisional cues end. See [Skills and gameplay effects](../../weppy-roblox-project-guide/references/combat-skills.md) for result handling.

For an unclear attack footprint or a burst that obscures the next attack, see the [boss ground slam](studio-vfx.md#boss-ground-slam).

**When it may help:** The player should recognize a successful hit or feel a particular attack's weight, but the current hit is hard to read or feels disconnected.

**Options:**

- Align the contact pose, hit sound, and a readable reaction with the confirmed hit. One clear cue may be enough; all feedback channels do not need to fire together.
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
