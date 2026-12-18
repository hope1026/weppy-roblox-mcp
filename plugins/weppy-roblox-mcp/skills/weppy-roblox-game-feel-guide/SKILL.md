---
name: weppy-roblox-game-feel-guide
description: Use when animating characters or objects, building an attack, ability or interaction whose motion and feedback communicate timing or outcome, when creating or tuning gameplay visual effects (VFX), or when tuning Roblox combat impact, reward collection, movement and responsiveness. Match the game's intended pace and controls.
---

# WEPPY Roblox Game Feel Guide

When building motion, [shape its timing](references/game-feel-patterns.md#motion-and-weight) from the first pass. Default to nonlinear acceleration and deceleration for natural movement. Preserve deliberate constant speed and the creator's style. For attacks, make [contact and recovery](references/game-feel-patterns.md#combat-impact) readable within the agreed rules. A combo, hitstop or camera shake needs its own reason.

## Start with the intended experience

Use the request and available project context to understand the desired feeling, pace, visual and audio language, control rules, and relevant accessibility preferences. Preserve explicit user choices over genre conventions. A genre label alone does not establish what this game should feel like.

Ask a focused question only when missing intent would materially change the recommendation. Reuse what the user already told you; conditional suggestions can be enough when the context is incomplete.

Quiet, abrupt, awkward, delayed, restrained, and highly precise responses can all be intentional. More animation, shake, sound, or input forgiveness is not automatically better. Keeping the current behavior or adding nothing is a valid recommendation. Do not introduce combat into a non-combat game or redesign its mechanics to create a use for an effect.

For a new action, build the cue that lets a player read the action at its intended speed. For physical combat, choose the moving weapon, limb or chassis and its contact or muzzle point while building the model. Leave space for the jaw to open or the striking arm to rise during anticipation. Watch one attack at gameplay distance: the pose, direction and effect should read together on firing, missing and hitting. For a dodgeable enemy, see whether the body announces the strike and recovers after impact. Record what was visible separately from the damage and clear result. Use the relevant pattern below for the first playable version. A larger polish pass is a separate choice.

For Studio VFX, use [Build and tune visual effects](references/studio-vfx.md) to choose the effect object, preview the cue and diagnose what players see.

When players should anticipate an enemy attack, make the warning readable in the body itself from the first enemy onward. Translate the root to travel, and animate a feature relative to that root to act: give a soft body a wider, lower outline before takeoff and extend on release, or let a hinged jaw open and snap. Keep feet or contact points grounded during preparation. During a shot, connect a visible cast, throw or strike pose to the hand/tool origin. Inspect the preparation and contact at the same camera angle so a colored warning or a change in health does not conceal a rigid actor.

## Offer fitting options

Read the relevant sections of [game-feel-patterns.md](references/game-feel-patterns.md):

- **Combat impact:** hit confirmation, selective hitstop, anticipation, and recovery.
- **Reward collection:** authoritative rewards and optional presentation timing.
- **Movement:** input buffering, edge grace, and landing feedback.
- **Interaction feedback:** input acknowledgement, pending results, and success feedback.

Connect each useful option to the user's stated goal or an observed problem. Explain the expected benefit, the cost or mismatch to watch for, and how to judge the result. Offer only as many options as the task needs; do not invent problems to reach a quota. Treat durations, strengths, and curves as tunable choices, not universal defaults.

If a technique conflicts with the concept or an explicit preference, omit it. Do not keep promoting a declined effect through a different name. If the user requests an effect despite a tradeoff, help them realize that intent within the authorized scope.

## Match the requested level of action

A request for advice stays advisory. A request to implement or tune already authorizes work within that scope; do not add a separate approval step just because this guide was loaded. Loading this skill does not itself authorize edits to the game.

When implementation is requested, keep presentation changes distinct from damage, rewards, input rules, or other gameplay semantics. Check before changing semantics that the request actually includes those changes. For Studio operations, use the available `weppy-roblox-mcp-guide`; for edits to synced files, follow the available `weppy-roblox-sync-guide`. This guide does not define new tool actions or replace those workflows.

Evaluate the result against the intended experience, preferably with a focused before/after play comparison. Check responsiveness, readability, repeated events, and relevant interruption cases. A still screenshot can show composition but cannot establish timing or control feel. State what was observed and what remains a subjective tuning choice; do not claim universal improvement.
