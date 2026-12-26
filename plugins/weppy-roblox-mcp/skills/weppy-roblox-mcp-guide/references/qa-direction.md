# Choose what to verify

Start from the experience the player should be able to rely on. Name the failure that would change the decision, then choose the smallest check that distinguishes it from a plausible alternative. Use the creator's language. A brief question can often be answered with one finding and the next decisive check.

## Match the scope

- **Plan or evidence review.** Work from the supplied record. Do not edit files, check Studio connections or start a session for advice alone. State the proposed check in future terms.
- **Tests only.** Keep production behavior intact. Add the requested checks using the project's conventions. Run them when available. Report an exposed defect even if the new test fails.
- **Fix or implementation.** Follow the [project's existing source](../../weppy-roblox-project-guide/SKILL.md). For a defect, try the failing path before editing the behavior. For a new feature, check the promised outcome and one nearby interruption or rejection. Keep an exact change focused on its consumer.
- **Live playtest.** Follow the [playtest reference](playtest.md) on the selected Place, using isolated test state. Use test accounts or simulated purchase outcomes. Avoid real charges and writes to live player data. When live testing is outside scope, run appropriate local checks and identify what they cannot prove.
- **Published experience investigation.** Use the [production evidence guide](production-analytics.md) for an update comparison, an alert, or an error reported from a specific session. Start with the requested Universe, time range, and source. Collect only the relevant observations.

## Prioritize the player's risk

Start with a risk to progress, access, purchases or fair play, then consider blocked goals, comprehension, responsiveness and polish. Weigh reach, recoverability and confidence separately. A rare loss may deserve the first check even when a harmless visual issue happens every time. Use the actual release scope and time available. If only one comparison fits, explain what to defer.

For example, if a reward disappears after reconnect, compare the server grant, saved record, loaded profile and visible inventory for the same player and event. A missing icon alone cannot establish a lost grant. For a release decision, explain which outcome warrants holding the change and what evidence would allow it to proceed.

## Reproduce and protect the fix

1. Record a minimal starting state, action sequence, expected outcome from the rule, and actual result. Include build, device, role or timing where they matter. Check an existing runner and real caller first. A passing basic test may miss the reported path.
2. When practical, add a focused regression case and run it against the original behavior. Confirm that it fails for the reported reason. If one assertion masks another symptom, isolate them. Keep the normal case and check a boundary or neighboring action. For a threshold, compare just below, equal and just above, including unchanged state on rejection.
3. After the fix, run the same case under the same conditions and the relevant neighboring checks. Assert the effect and its count, not just a return value. Preserve a reusable regression in the existing suite for a recurring problem. If no runner is available, say which checks were only inspected. Never weaken an expectation to get a pass.
4. For an intermittent issue, vary one condition at a time and keep the attempt count. Try an interruption at the [technical boundary](../../weppy-roblox-project-guide/references/technical-direction.md#verify-the-tradeoff), such as an earlier result arriving after a reset. If it does not recur, report the tested conditions and the smallest missing observation. Do not claim a fix from a clean run alone.

## Match evidence to the claim

Pick the row that can change the answer. Skip unrelated checks.

| Question | What to compare |
| --- | --- |
| Did a control work? | A still shows layout. Check input delivery, activation, server acceptance, actual effect and feedback separately. For a lasting benefit check reload, duplicate delivery and cancellation. |
| Can a newcomer understand it? | A script proves a path can run. Watch a [first attempt](playtest.md#check-what-the-player-understood) without coaching. Ask what the player expected and recognized. Check early action, skip and return when guidance exists. |
| Can both friends participate? | Compare both views with the server roster. Try [late entry and the next round](playtest.md#check-party-entry-and-restarts). Let the first player act immediately and see whether the second still has a meaningful choice. |
| Is feedback usable? | Compare the same action on the requested inputs and screen sizes. Check touch targets, legibility and a cue beyond color or motion when relevant. A desktop capture cannot verify touch behavior. |
| Did performance recover? | Match the affected device, camera, player count and workload. Compare the original [performance symptom](../../weppy-roblox-project-guide/references/performance.md), including stalls hidden by an average. Check that the player can still recognize the important cue. |
| Is a rule fair or rewarding? | Compare relevant play styles, paid and free paths, attempts and non-completions. Use the [game review](../../weppy-roblox-game-design-guide/references/game-review.md#read-play-data-in-context) to separate the rule's effect from a hypothesis about player behavior. |

Lead with the decision or player impact. For a fix, say which behavior failed before and what the same check showed afterward. If the original failure was never observed, make that clear. Separate a confirmed failure from a blocked check and an unconfirmed report. In a short verdict, identify the strongest supported claim and the next missing piece of evidence. A local test can establish a rule without proving replication, durable storage or player understanding.

## Compare motion

For a before/after check, use the same rig, scale, equipment, camera and initial pose. Replay the same inputs and reproduce any prediction, confirmation or rejection at matching times. A prediction expiring on just one side can look like a faster recovery. Use the project's existing test harness or an isolated [Play session](playtest.md) with a development-only adapter. Restore the camera and controls and remove test copies on completion or cancellation.

- **Pose at the same time.** Sample both versions at matching action times, including just before and after contact and recovery. Check the actual contact surface or a known point on it. A bounding box can span empty space. Check equipment relative to its real attachment or weld, including when the character turns. For a blade, compare tip travel with the intended cutting edge and broad face.
- **Timing in play.** Let playback advance at normal speed. Check for drift or a snap after a late start, pause, speed change or interruption. For server-timed attacks, compare visible contact with the hit window and keep damage on the server schedule. Use slow replay to locate a second impact, sliding foot or abrupt return. Changing track speed alone leaves independent game clocks running.

`manage_animation.get_tracks` reports playing tracks. For poses driven or corrected by code, observe the final parts and attachments after the rig updates, including on rigs using `Motor6D` or `AnimationConstraint`. An empty track list cannot establish that the character is still.

## Combat checks

Choose the failure that matters for the changed feature. Skip mechanics the game does not use.

- **Motion.** Try a hit and a miss. When [comparing versions](#compare-motion), repeat each case on both sides. Check weight transfer, grip and the next input. Try changed attack speed and reduced motion where supported.
- **Timing.** Compare actual next contact times with and without an allowed cancel. Try cancellation just before contact and continuation after chain expiry. Cross multiple scheduled actions in one long frame. Compare different frame rates for missed or repeated actions and hitstop drifting past the original deadline.
- **Targets and reactions.** Exceed the cap with tied distances. Compare predicted and confirmed selections from equivalent inputs. Try impact below, at and above a threshold and against immunity. Check movement and ability to act separately.
- **Delivery and defeat.** Delay requests and replies independently, reject a predicted step and repeat a result. Check the next accepted step, cue counts and HP. Try simultaneous lethal hits and any allowed post-death contact. Verify one defeat and one grant per intended reward.
- **Shared movement.** Compare server position and participant views after knockback. Report simulated delays, isolated timing calculations, solo Studio observations, multiplayer runs and device measurements separately. Leave untested conditions open.
