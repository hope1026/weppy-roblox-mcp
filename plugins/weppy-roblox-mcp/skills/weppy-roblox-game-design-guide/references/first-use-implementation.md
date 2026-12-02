# Connect first-use guidance to real play

For a new game's unfamiliar action, build the first-use path alongside that action. Adapt this example to the game's actual vocabulary and input. A discovery game can teach through the scene itself.

## One owner for completion and dismissal

A versioned preference in the game's player profile can represent new, learned and skipped. Give a named Skip control to the player from the first cue. The server can accept that player's own dismissal. Only the accepted gameplay action marks it learned. Both settle guidance without changing the underlying game rules. Once settled, a late or repeated request should do nothing. A respawn should reconstruct the current state.

For example, if no existing onboarding controller owns this decision, a small pure function can select which cue is visible:

```luau
local function firstCue(progress, inInteractionArea)
    if progress == "learned" or progress == "skipped" then
        return nil
    end
    return if inInteractionArea then "use" else "travel"
end
```

For a travel step, offer a scene-appropriate route guide from the character to the destination by default, including for an entrance in plain sight. Refresh the direction from the current position as the player travels. Honor an explicit request for an unguided route. Switch to the target interaction on arrival. Bind the use cue to the actual touch control or current keyboard/controller input. Retire the guide and its world marks together on completion or skip. Keep ordinary danger signals and map access available. The HUD can still show region or health while no tutorial cue is active.

Use the existing persistent profile when one exists. For a standalone game that should remember this preference, load its versioned key at join and save the first terminal value server-side using the project's storage error handling. Keep the current session playable if storage is unavailable. Keep tutorial state separate from inventory or rewards, and guard loading so a late read cannot replace a newly accepted action with “new.” Never enable live Studio API access on someone's production game solely for this test.

## Exercise both routes on the delivered build

Start at spawn and use normal input to reach and perform the taught action. Check the changed game state and disappearance of the first-use cue. Start in a fresh test state and use Skip before performing the action. Confirm the player can still perform it, and that arrival, respawn or another action does not bring the guide back. Rejoin with the same test profile when persistent storage is available. When local Studio cannot exercise persistence, separately test a previously settled profile against the same initialization code and identify the live rejoin as unverified.
