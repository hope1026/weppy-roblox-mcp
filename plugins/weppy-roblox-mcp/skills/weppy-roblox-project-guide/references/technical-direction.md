# Choose a technical direction

Start with one promise to the player. What must still work if two people act together, a request arrives late or the game grows? Trace that action from the real caller to the state that decides the outcome, then to what each player sees. Check the [project's authoring source](../SKILL.md) and existing interfaces. When only a description is available, state the assumption that matters. Keep a design request advisory and an exact edit local.

Recommend the smallest design that protects that promise. Explain the cost of the choice and what observation would justify another approach. Use only the sections that affect this decision. A short answer can give a recommendation, a reason and a check in a few sentences.

## Choose the owner and lifetime

- Keep a rule with the code that can decide it. Separate [content definitions](content-design.md) from changing player or match state. Keep the public call shape when fixing internals. Use [runtime roles](runtime-and-naming.md) to decide whether an independent owner or lifetime warrants another module. A small game can keep the same boundaries in one script.
- For several Places, share a definition or calculation when it must agree everywhere. Let each Place supply its presentation and local conditions. Sharing source does not coordinate writes from two live servers. Find the existing owner of persistent data before adding a second writer. Try the change in one consumer and verify the other still understands its output.
- Define when work stops. Disconnect subscriptions, remove stale references and invalidate delayed callbacks when a character, round or session is replaced. After a wait, check that the caller and operation still belong to the current lifetime before applying a result.

**Example: spectators at a tournament.** Server population, [party membership](groups-and-affiliations.md) and the current roster answer different questions. Apply capacity to eligible entrants in the agreed order. Build the new roster separately, then publish it once. Validate actions against that roster. Show everyone else when they can enter. Preserve the agreed rules for departures, replacements and rejoining. When a countdown finishes, check the round and eligibility again. Try a restart with different entrants while an old callback is pending.

## Follow a request across the network

The client can show input and pending feedback immediately. Send intent and the minimum identifiers needed. On the server, derive the actor from the connection and check eligibility, ownership, phase, target and cost against current state. Decide the shared outcome there. Return confirmed state or a reason for rejection so the client can reconcile its display. If updates can arrive out of order, use the project's revision or refresh path.

Distinguish two people competing for the same resource from one operation delivered twice. Serialize conflicting changes at the resource owner or make a conditional claim before yielding. Reuse a stable operation identity scoped to the right actor and outcome across retries. Reject reuse for a different intent. A client debounce cannot coordinate independent callers. If the response is lost, recover the recorded outcome before charging or granting again.

## Protect saved progress

Check which state is temporary, which survives a server change and which write acknowledges success. Keep the grant and its completion record together under the same consistency guarantee. Separate notification failure from grant failure. For multiple stores, identify the partial state and how to resume or reconcile it. Be explicit about what a local guard cannot guarantee across servers, crashes or a failed save.

For example, retrying a completed delivery should find that player's recorded delivery ID even if a newer delivery finished first. Keep records for as long as valid retries can arrive. Explain the storage cost if that window is unbounded. Only compact history when the ordering or replay contract makes it safe.

When changing a live profile:

1. Distinguish a confirmed new profile from load failure. Keep writes gated during an unresolved load. Prevent a late load or stale session from overwriting newer progress.
2. Preserve unknown fields and stable IDs. Use a repeatable conversion for older shapes and check how an older server will handle a newer save. Reuse the existing session and save mechanism.
3. Try an isolated old profile, a failed read and a retry. Check a rapid rejoin and an interrupted write. For a rollout, identify what can be reverted safely and how to recover affected data if a reader cannot handle the new shape. A code rollback alone cannot restore overwritten data.

## Estimate growth before changing architecture

Use the [performance guide](performance.md) to separate client frame time, server work, network traffic, memory and loading. Identify what grows per player, per object, per recipient or per update. Estimate the relevant work at current and target load, stating what stays fixed. Treat the estimate as a hypothesis about cost.

For example, sending a full collection to everyone scales with entries times recipients times updates. Batching can cut message count while the same entries still travel. Compare changed entries and interested recipients before moving shared decisions to clients. Plan how a new or returning client obtains an initial view and repairs a missed change. Measure bytes and time separately. Keep local decoration independent of shared outcomes.

For a shared object that pushes players or blocks a passage, keep the physical assembly or collider the game needs and verify contact and ownership in multiplayer. If attachments only show state, consider a compact authoritative record such as an object ID, variant and phase. The server keeps the hit and interaction rules. Each client can clone the matching visual template and keep it aligned with the object. Decide which visual feedback must be present even if this client skips cosmetic details.

Send enough current state for joins and refreshes, and apply it when a streamed target appears or reenters. Release local copies and pending work when the target leaves. Check that a late load cannot replace a newer variant and that the visual returns in the right state when the target streams back. Compare network, server and client cost at [each stage of the object's lifetime](performance.md#compare-the-cost-of-repeated-content).

When two effects were disabled together, test each separately before choosing one. Keep the same device, scene and player task. Compare again at target load and verify the original interaction still works. Report unmeasured capacity as an open question.

## Verify the tradeoff

Use [QA direction](../../weppy-roblox-mcp-guide/references/qa-direction.md#reproduce-and-protect-the-fix) to test the most consequential failure. Name the starting state, the competing action or interruption, the expected authoritative state and what players should see on the next attempt. Carry any live check into the [playtest plan](../../weppy-roblox-mcp-guide/references/playtest.md#test-a-design-decision). Distinguish source inspection, isolated execution, Studio observations and actual device measurements.
