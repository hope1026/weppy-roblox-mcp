# Content design

Trace a gameplay value from its stable ID through its definition to the code that uses it. For a quest reward change from 100 to 120 coins, find the table or instance that the server reads to award currency. Update that definition. Inspect the UI consumer to verify whether it reads the same definition or needs the project's existing regeneration step.

Keep an item's identifier stable when its display name or balance changes. Store balance values with the content definitions that own them. Put checks for eligibility and the actual grant in server-owned code. Use the client's existing presentation code to display the confirmed result.

If a lobby and a dungeon share the reward schedule, reuse its source and put distinct encounter or spawn configuration in each Place's setup. For a request that changes only a number, preserve existing module boundaries and script names. When Studio and local changes disagree, follow the effective sync policy and the Sync guide for the particular Place.
