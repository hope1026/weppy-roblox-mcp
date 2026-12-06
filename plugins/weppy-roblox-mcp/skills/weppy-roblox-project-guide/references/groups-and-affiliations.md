# Squads, parties, teams and factions

Start with the game's own terms. If it calls a character lineup a party, keep that name and check what its callers store in each slot. When choosing new names, use the concepts the game's rules need.

| When the game needs to know… | Suggested concept |
|---|---|
| Which characters has one owner selected to deploy? | A **squad** holds the selected character IDs or slots. Choosing one of ten characters is a lineup decision even with one slot. A game that always spawns the player's avatar can use `player.Character` directly. |
| Which users want to play together? | A **party** groups users for entry or matchmaking. For a Roblox platform party, use `Player.PartyId` and the [SocialService party APIs](https://create.roblox.com/docs/reference/engine/classes/SocialService#GetPlayersByPartyId). |
| Which side is a player on in this game? | Roblox [Team](https://create.roblox.com/docs/reference/engine/classes/Team) and `player.Team` supply membership for rules such as team scoring. Friends in one party can play on opposing teams if the game assigns them that way. |
| How should two participants treat each other? | With two assigned teams, comparing team membership may cover friendly and hostile targets. Add **faction** rules when distinct teams can ally, a neutral NPC needs its own affiliation, or a summon inherits its owner's side. Reuse the team's membership wherever it already determines affiliation. |

A solo player can field a squad. Friends can join together with one avatar each. For an editable lineup, the client shows the confirmed slots and holds the pending selection. The server checks ownership and confirms the change. If the game runs matches, record the characters that actually entered each match when it starts.
