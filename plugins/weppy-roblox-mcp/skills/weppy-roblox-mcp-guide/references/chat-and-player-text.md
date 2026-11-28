# Roblox chat and player-written text

Apply Roblox's [chat system guidelines](https://create.roblox.com/docs/chat/guidelines) when creating, editing, or reviewing either kind of feature.

## Player-to-player chat

Route messages through a `TextChannel` in `TextChatService`. This applies to custom chat windows, team chat, whispers, radios, and any other feature that lets players hold a conversation. `TextChatService` handles chat filtering and communication restrictions. Follow Roblox's direct chat requirements for private channels.

## Player-written text outside chat

For editable text that other players can see, such as a sign, pet name, or license plate, apply Roblox text filtering after submission and before display. On the server, enforce at least 60 seconds between submissions per player. Use the filtered result for display and leave the original input undisplayed if filtering fails. One-way static text written by the developer can be displayed without filtering.

See Roblox's [text filtering guide](https://create.roblox.com/docs/ui/text-filtering) and [server-side rate-limit example](https://create.roblox.com/docs/ui/temporary-limits#rate-limit-text-surfaces). Roblox announced that enforcement of temporary text limits starts on December 3, 2026. [Roblox Creator Updates](https://create.roblox.com/updates)

## Test existing custom chat

In a Studio test place, select `TextChatService` in Explorer. In Properties, set `PlatformIntegratedChat` to `Enabled`. Check how messages display and whether custom chat commands still work. Use Roblox's [platform-integrated chat documentation](https://create.roblox.com/docs/chat/platform-integrated-chat) to check which APIs and custom UI patterns need migration.

Roblox announced automatic opt-in with an option to opt out in February 2027 and required migration in May 2027. [Roblox chat rollout announcement](https://devforum.roblox.com/t/4948433)
