# WEPPY Roblox AI Toolkit — AI Game Development for Roblox Studio

> **WEPPY Roblox AI Toolkit** is a Roblox Studio AI development product. It includes the **WEPPY MCP Server** for AI app connections and the **WEPPY Roblox Studio Plugin** for live Studio control. Claude Code, Codex, Antigravity, and Grok can also install the optional **WEPPY AI Agent Plugin** for client-native setup and workflow guidance.

**Multi-Place Studio work · Generated assets to Roblox · Bidirectional sync · Automated playtest · UI Studio**

**English** | [한국어](https://weppyai.com/ko) | [日本語](https://weppyai.com/ja) | [Español](https://weppyai.com/es) | [Português](https://weppyai.com/pt-br) | [Bahasa Indonesia](https://weppyai.com/id) | [Deutsch](https://weppyai.com/de)

[![Demo - AI building a Roblox game in real time](https://img.youtube.com/vi/j14LZHYzLg8/maxresdefault.jpg)](https://www.youtube.com/watch?v=j14LZHYzLg8)

## Why WEPPY Roblox AI Toolkit?

AI coding agents like Claude, Codex, and Gemini are powerful, but they cannot see or modify anything inside Roblox Studio. The DataModel, scripts, terrain, and lighting are invisible to external tools. Without a bridge, AI can only generate code snippets that you must paste manually.

The **WEPPY MCP Server** connects AI agents to the **WEPPY Roblox Studio Plugin**. AI directly creates and modifies instances, scripts, properties, terrain, and more inside Studio, and the changes are reflected immediately in Studio and the dashboard so you can see exactly what changed.

WEPPY is also built for Roblox experiences that are split across several Places. Open up to five Studio windows for Lobby, Game, Shop, Tutorial, or other Places, then tell the agent which Studio ID to use. One request can update several Places without re-explaining context or copying changes by hand.

For assets, an agent can create or prepare an image, save it to the Asset Library, upload it through Roblox Open Cloud, and apply the returned asset URI to a Place. The result is a shorter path from "make this icon/decal" to "it is visible in Studio."

No copy-pasting code or asset IDs. AI does the work, you review the results.

## Quick Install

Start from the web install page. It shows the recommended one-line script for your platform first.

👉 **[Web Install Page](https://weppyai.com/en/install)**

### Recommended One-Line Install

On the install page, copy the one-line script and run it in Terminal or PowerShell.

**macOS / Linux**

```bash
curl -fsSL https://raw.githubusercontent.com/hope1026/weppy-roblox-mcp/main/install.sh | bash
```

**Windows (PowerShell)**

```powershell
irm https://raw.githubusercontent.com/hope1026/weppy-roblox-mcp/main/install.ps1 | iex
```

Then reopen your AI app and restart Roblox Studio.

Automatic **WEPPY MCP Server** registration supports Claude Code, Claude Desktop, Grok Build (Cursor), Grok CLI, Codex CLI/App, Gemini CLI, and Antigravity / Antigravity IDE / Antigravity CLI.
For Claude Code, the installer also installs the **WEPPY AI Agent Plugin**. For Codex, it registers MCP first, then uses the Codex CLI to add the marketplace and automatically install **WEPPY AI Agent Plugin**. Existing installations are skipped and disabled plugins stay off. For Antigravity, the AI agent plugin is installed only when Antigravity CLI and `agy plugin` are available; otherwise the installer preserves the direct MCP connection.

### Browser Web Install

If terminal or PowerShell is uncomfortable, use the terminal-free web installer on the same install page.

### Manual Install

If the one-line install or terminal-free web installer does not work, register the **WEPPY MCP Server** manually with your AI app.

Use this server command:

```bash
npx -y @weppy/roblox-mcp@latest
```

Automatic registration supports Claude Code, Claude Desktop, Grok Build (Cursor), Grok CLI, Codex CLI, Codex App, Gemini CLI, and Antigravity / Antigravity IDE / Antigravity CLI.

> Any MCP-compatible AI client works. The server command is `npx -y @weppy/roblox-mcp@latest`.

**Dola Desktop** connects through a local STDIO Custom Connector. It requires Dola's Pro mode and Local computer. Follow the [Dola manual setup guide](https://weppyai.com/en/docs/agents/dola/); the one-line installer and GitHub marketplace plugin do not configure Dola.

### Optional WEPPY AI Agent Plugin

The **WEPPY Roblox AI Toolkit** connects to every supported AI app through the **WEPPY MCP Server**. Claude Code, Codex, Antigravity, and Grok can additionally install the **WEPPY AI Agent Plugin** for client-native setup and workflow guidance for Studio control, sync, and assets.

**Claude Code**

```bash
claude plugin marketplace add hope1026/weppy-roblox-mcp --scope user
claude plugin install weppy-roblox-ai-toolkit@hope1026-roblox-mcp --scope user
```

**Codex**

```bash
codex plugin marketplace add hope1026/weppy-roblox-mcp
codex plugin add weppy-roblox-ai-toolkit@hope1026-roblox-mcp
```

The one-line installer tries these steps automatically after registering MCP for Codex. Restart Codex after installation. If the CLI is missing, outdated or fails, the MCP registration stays in place. Use Plugin Directory to install WEPPY AI Agent Plugin manually. Browser setup only registers MCP.

**Antigravity**

Antigravity CLI is required to install the **WEPPY AI Agent Plugin**. The one-line installer uses `agy plugin install` with the latest public GitHub release, verifies it with `agy plugin list`, and publishes the verified skill-only payload to supported IDE surfaces. Existing installs are replaced on every run so they can converge on the latest release.

The installer reports results as installed, updated, reinstalled, repaired, fallback, failed, or skipped. A missing CLI keeps the shared MCP connection at `~/.gemini/config/mcp_config.json` working and reports fallback; an existing plugin is never treated as a skip. In a CLI-only profile, verified native plugin MCP replaces the shared direct WEPPY entry. When Antigravity IDE and CLI coexist, both plugin views stay skill-only and one shared direct `weppy-roblox-mcp` definition serves both. Outside the verified OS and version matrix, native discovery uses the MCP fallback.

On Windows Antigravity, CLI installation has been verified to expose skills and MCP. Windows Antigravity IDE plugin discovery is unverified because the verified environment has no plugin or skills inspection UI, so the shared MCP fallback is preserved. GitHub URLs are not passed directly to `agy plugin install`; the installer downloads the latest public release and installs from a prepared local path.

**Grok Build (Cursor) and Grok CLI**

The installer registers the MCP server. If the eight WEPPY guides are already available through another plugin, skip this step. Otherwise, extract the source ZIP of this repository and run `node prepare-grok-plugin.mjs` from its root. The generated folder contains the guides without a second MCP server.

- [Grok Build (Cursor)](https://weppyai.com/en/docs/agents/cursor/) — If local plugin imports are allowed, copy the generated `weppy-roblox-ai-toolkit` folder into `~/.cursor/plugins/local/`, reload the editor and check **Customize → Skills**.
- [Grok CLI](https://weppyai.com/en/docs/agents/grok-cli/) — Run `grok plugin validate ./weppy-roblox-ai-toolkit` followed by `grok plugin install ./weppy-roblox-ai-toolkit`. Check the guides with `/skills`.

## Compatibility

| Claude Code | Claude Desktop | Grok Build (Cursor) / Grok CLI | Codex CLI | Gemini CLI | Antigravity / Antigravity IDE / Antigravity CLI | Dola Desktop |
|:-----------:|:--------------:|:------:|:---------:|:----------:|:-----------------------------:|:------------:|
| ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | [Manual setup](https://weppyai.com/en/docs/agents/dola/) |

**Requirements:** Node.js 22+, Roblox Studio, Windows 10+ or macOS 12+

## What It Does

### 1) MCP Tools: Direct execution in Studio from natural language

In the development source, the Basic `manage_documents` tool reads and writes project Markdown documents, including game design notes and playtest reports. The Documents page displays each source or its linked HTML view. Markdown edits appear in the project changelog. These tools work with Studio disconnected.

The development source also includes `manage_community` for WEPPY community posts, comments, and Play participation. It requires a compatible community backend with native access enabled and a signed-in, enrolled WEPPY account. It does not require Studio to be connected. Game publication costs and participation rewards are confirmed by the server; opening a game link does not verify gameplay completion. This addition is not evidence that the backend or an installed release has been deployed.

The development feedback flow supports separate bug, feature, and installation or usage forms, editable environment details, and reviewed PNG, JPEG, or ZIP attachments. Dashboard community menus explain how to ask the connected AI or register directly on the website; preparing a diagnostic file does not upload it.

The AI request flow uses the existing conversation to classify an issue and prepares a local diagnostics file only when needed. Uploading an attachment requires review, and publishing still requires an explicit request. Dashboard community guidance opens as full pages; manual diagnostics guidance is part of the web-writing option.

AI can directly handle scripts, instances, properties, terrain, lighting, assets, audio, and animation inside Studio.

- "Add particles + sound + cooldown when the player jumps."
- "Build a boss arena at map center and place collision-safe spawn points."
- "Change this module interface and update every dependent script."
- "Generate terrain with mountains and rivers, then place spawn points on flat areas."
- "Search the Creator Store for a sword model and insert it into StarterPack."

With Pro, you can inspect or configure collision groups in Workspace or an independent preview world. For a preview world that shares Workspace groups, the inspection identifies Workspace as the source.

### 2) Multi-Place work: Split one request across several Studio windows

Many Roblox experiences are not a single Place. WEPPY lets you keep up to five Studio windows connected to one MCP server, then route work by Studio ID.

- Open up to five Roblox Studio windows, such as Lobby, Game, Shop, or Tutorial
- Ask once: "In studio-1, add the event portal to Lobby. In studio-2, add the arrival point and guide UI to Game."
- Use Dashboard Connection to see every AI agent, Studio Target, copyable Studio ID, and routing state
- Work with the multi-Studio flow also documented by [Roblox's official Studio MCP guide](https://create.roblox.com/docs/studio/mcp), with WEPPY's dashboard visibility on top

![WEPPY Dashboard Connection - multiple AI agents and Studio Targets connected to one MCP server](https://raw.githubusercontent.com/hope1026/weppy-roblox-mcp/main/docs/assets/screenshots/dashboard/dashboard_connection.png)

### 3) Assets: Generate, upload, and apply images in Studio

If your AI app can create PNG or JPG files, it can make a new image for this workflow. Otherwise, start with an image you already have and register it in Asset Library before uploading it.

WEPPY Assets turns a natural-language asset request into a Studio-ready result.

- "Create a gem icon for the shop button, upload it to Roblox, then apply it to the ShopButton image in the Lobby Place."
- Save generated images, Decals, and RBXM files to the local Asset Library
- Upload images through Roblox Open Cloud and reuse place-specific or shared assets
- Apply the returned asset URI to ImageLabel, Decal, Texture, or other Studio properties
- With Pro, inspect an Edit-mode model or selection to see which copies share mesh and texture references and where their surface settings differ.
- With Pro and an authorized Open Cloud API key, check a registered asset’s version history and the dependencies Roblox reports for a chosen version. [Asset version and dependency guide](plugins/weppy-roblox-mcp/skills/weppy-roblox-assets-guide/references/open-cloud-upload.md#read-registered-asset-versions-and-dependencies)
- With Pro, review an upload job's files, Creator and costs before submitting. Resume from saved progress and save the confirmed IDs as a local map. [Asset upload jobs](plugins/weppy-roblox-mcp/skills/weppy-roblox-assets-guide/references/asset-upload-jobs.md)
- With Pro and an authorized Open Cloud API key, read the notes Roblox returns for package versions. [Package version notes](plugins/weppy-roblox-mcp/skills/weppy-roblox-assets-guide/references/open-cloud-upload.md#read-package-version-notes)

![WEPPY Dashboard Assets - local Asset Library items and Roblox upload status](https://raw.githubusercontent.com/hope1026/weppy-roblox-mcp/main/docs/assets/screenshots/dashboard/dashboard_assets.png)

### 4) Sync: Keep full project context stable for AI

Existing games keep their folders and Sync settings. Each Studio script has one editable local file. A linked script uses its chosen source file. Other scripts use the Place’s local mirror. Review pending local changes before applying them to Studio.

- Sync starts Off on first use. Start on connection is also Off. Saved settings always take precedence, including a saved Off value. The first-use workflow is Studio First, so the first synchronization treats Studio as the source.
- Choose Studio First, Bidirectional Review, Local Code, Studio World, or Custom. Custom groups changes into four semantic scopes: Script Source, Properties, Structure, and Service Properties.
- Content Changes and Structure Changes application modes are shown separately from scope direction. Local file deletion does not delete a Studio instance by default; applying a deletion to Studio requires an additional opt-in and is separate from UI Studio history cleanup.
- **Review Changes** lists local edits waiting for manual application. **Review Conflicts** lists files changed differently in Studio and locally; compare both versions before choosing one.
- Studio Folder Sync watches changes between a Place and its local folder. Source Mapping links each registered script to one editable file. With Pro, Project Source Apply can send a requested change to the selected Studio windows even when folder sync is off.
- Environments group Places, settings and test controls. Edit the selected targets directly. If Sync stalls, your AI can check the connection, repair project and script mappings, and verify which changes reached Studio.
- Prepare separate Staging or Production copies from saved Place files. Inspect the excluded test code, warnings and results before publishing.
- With Sync Off, compare selected scripts and save them from Studio to local files once. This works on Basic without registering a project. Pro adds local-to-Studio transfers, bidirectional Sync, history and support for up to five Places.
- The WEPPY MCP Server and WEPPY Roblox Studio Plugin must come from the same release. Update both together, then restart Roblox Studio before reconnecting if their versions do not match.

![Sync workflow - Studio and local files synchronized in real time](https://raw.githubusercontent.com/hope1026/weppy-roblox-mcp/main/docs/assets/screenshots/plugin/sync/sync-overview.png)

### 5) Luau Syntax Validation: Catch broken scripts before Playtest

AI can check raw Luau source or an existing Script for syntax errors without starting the game. Standalone validation is available on Basic and Pro.

- Ask the AI to validate source or a Script path to receive all syntax diagnostics in one response
- Turn on **Controls → Luau Syntax Validation** to check the actual saved source after supported script writes; the default is Off
- The Dashboard setting is enforced. If a tool call requests a different `validate` value, the write follows the Dashboard policy and returns a warning with the setting path
- Automatic valid checks keep the normal write response unchanged. Invalid or unavailable checks add details, while an explicit matching `validate=true` also returns full valid details
- A syntax error or unavailable parser never rolls back a successful script write

The first validation that needs the companion parser downloads the exact `luau-parser-v1.0.0` WASM release and caches it locally. A compatible local `luau-compile` can be used as a fallback. Script source is parsed on your computer and is not sent to a remote validation service; the download request fetches only the parser artifact. Very large scripts can add some readback and parsing time.

### 6) Playtest: Let AI run and verify tests automatically

Ordinary runtime checks use a structured Play session. AI can wait for game UI, inspect its semantic structure and geometry, deliver virtual input, observe the UI response, and verify the resulting server state in separate evidence steps. The local Dashboard groups the saved result by server, client UI, interaction, and visual evidence so you can review what passed and why.

Basic shows which performance measurements are available in a structured Playtest. Pro can measure a short client or server interval, save a test phase, and compare it with a previous run in **Automated Test Results**. Use matching device, camera and workload conditions. Pro can also inspect streaming readiness and check collision geometry before you run a test. [Playtest performance guide](plugins/weppy-roblox-mcp/skills/weppy-roblox-mcp-guide/references/playtest.md#collect-performance-evidence)

For a published experience, Basic lists the Roblox metrics and the dimensions you can use. Pro can compare periods, read alert incidents, and investigate a specific server or play session. Use a configured Open Cloud key or choose official Studio MCP for supported reads in the same published experience. Alerts and incidents require a key. [Published analytics and logs](plugins/weppy-roblox-mcp/skills/weppy-roblox-mcp-guide/references/production-analytics.md)

In the WEPPY plugin, **Overview** shows up to three Watch Values, with pinned entries first. **Connection** shows which links are ready. Open **Test** in Edit on Basic or Pro to create a profile, choose one active profile and save local defaults. Use **Manage profile** next to the profile picker to rename it. Select an object in Explorer, choose **+ Add** in the **Watch** section, then confirm the field and role with **Add Watch**. Saving a default leaves the Place unchanged.

Press F5 to see live values. The plugin and **Dashboard → Playtest → Test Values** share the session through the existing Edit connection. You can open the Dashboard later and switch profiles without restarting Play. Basic includes live observation. Pro also lets you apply defaults on startup, change or reset live values, and trigger Actions with buttons and shortcuts. Use the current Place or a separate local copy. Both work with Sync off.

Switching profiles preserves current game values and changes which controls, Watch Values, Actions and shortcuts are available. Use **Add value** to choose a Studio selection, runtime path or Test Adapter entry. When a value goes stale, check the time of its last observation before relying on it.

On Pro, profile **Actions** can run a prepared game operation during Play, such as changing a value or calling a reviewed Test Adapter. Actions report their result separately from value changes. **Reset all** restores reversible value changes. It cannot undo saved game data, deaths, rewards or external requests caused by an Action.

In the Dashboard, Basic includes profile creation and live runtime observation. Pro adds typed value changes during Play, rollback, **Reset all**, and actual saved **Automated Test Results**. The Playtest page explains the Pro additions and links directly to available plans and purchase options.

**Choose how to connect game-specific tests**

- **Project Luau** keeps your existing server Test Adapters in `ServerStorage.WeppyTestAdapters`. You can also use client modules in `ReplicatedStorage.WeppyTestAdapters` for checks such as opening a player’s inventory. Clients receive those modules, so keep secrets and server logic out of them.
- **External definitions** stay on your computer, outside both Place files. They connect existing game methods or supported Actions. New registrations use this option by default. Creating a managed Luau module requires an explicit choice of development window and role.

In Edit, open **Dashboard → Playtest → Test Values → Add value → Test Adapter**. Check the role and source, especially if names match. WEPPY reuses verified managed modules. For other modules, review the code and its dependencies before selecting **Allow this version**. Loading a module runs its top-level code. Approval applies to that version in that development copy. Press F5 to test server and client behavior together. F8 supports server checks and Actions that do not require a player.

**Before publishing**, preserve the development Place and prepare a separate release file. Exclude both Test Adapter folders and test-only dependencies, including debug UI, shortcuts and Remotes. Reopen the exact file or Rojo build output you intend to publish. A local test copy can still include test code. Stopping Play, removing a profile entry or checking assets does not remove it. If local records show that Studio-only protection was disabled in the past, the Dashboard adds a note for that Place. Check that the game works without WEPPY and that test operations cannot run on public servers or clients.

In Edit, use **Check assets** or `system_info.publish_asset_check` to find temporary or local references and scripts to review. Verify permissions and asset loading in the published experience. Studio Stop discards Play/Run Instance changes. Progress or currency saved by game code can persist across Places in the same Experience. Use isolated test data for operations that save progress.

- "Start a Playtest, press the Start button, and verify the round begins on the server."
- "Check that the HUD appears and the selected card activates after input."
- "Validate that the script I just changed runs without errors in Playtest."

Use Run mode for an explicit server-only check. Reviewed Luau adapter methods work in structured tests. Raw Luau execution is unavailable because the legacy runner would add a script to Edit. WEPPY prefers the official Studio MCP for Play captures. With it turned off, WEPPY can take Play screenshots and, on supported systems, record world-only footage. For video that includes game UI, turn on **Enable Studio as MCP server** in Studio under **Assistant Settings → MCP Servers**. Request the capture as part of the structured run and open it from **Dashboard → Playtest → Automated Test Results**. Reports and captures stay local, and existing Raw Luau reports remain readable.

![WEPPY Playtest Dashboard - Live test controls and runtime values](https://raw.githubusercontent.com/hope1026/weppy-roblox-mcp/main/docs/assets/screenshots/dashboard/dashboard_playtest.png)

### 7) UI Studio: Build and inspect in-game UI

UI Studio lets AI agents create in-game UI that matches your game's style, or analyze the UI you already have and suggest improvements. Design briefs and visual reviews are optional; unreviewed results stay marked as unreviewed.

The [Roblox game design guide](plugins/weppy-roblox-mcp/skills/weppy-roblox-game-design-guide/SKILL.md) helps you choose what players do, what they earn, and how the next attempt changes. Use it to develop a game idea or tune progression in an existing game.

The [Roblox project guide](plugins/weppy-roblox-mcp/skills/weppy-roblox-project-guide/SKILL.md) follows your existing folders and Studio or Git workflow. It offers layout options only when you start a project for a new game or ask for help organizing files. You can keep your current layout or group game sources, assets and Sync files in separate folders under `weppy-project/` or directly in your working folder.

The WEPPY AI Agent Plugin also provides game presentation guidance for worlds, characters, and UI. It helps agents choose a direction from a short game request, with suggestions for icon alignment, HUD readability, item tiers, stat comparisons, button states, and image parts. These are adaptable choices, including image-free designs, rather than fixed layouts or mandatory styles.

UI reviews distinguish observed overlap, Roblox guidance, and AI suggestions. Unavailable control geometry stays unverified. Recommendations respect your chosen design; changes follow the scope you requested.

For UI created by LocalScripts, UI Studio distinguishes Edit `StarterGui` from a structured Play Client `PlayerGui` observation. If runtime UI has not been reviewed, it reports that missing evidence instead of assuming the game has no UI. Semantic runtime checks and visual screenshots provide separate evidence. For Play screenshots, open the result of a structured Playtest that requested capture.

- Start from your request and existing game, with optional guidance for purpose, target devices, and visual direction
- Create or refine game-style menus, HUDs, buttons, labels, image panels, and other Roblox UI elements directly in Studio
- Optionally capture the result, compare changes, and use dashboard suggestions for layout, readability, touch targets, and safe areas

![WEPPY UI Studio - Roblox Studio showing AI-generated in-game UI](https://raw.githubusercontent.com/hope1026/weppy-roblox-mcp/main/docs/assets/screenshots/dashboard/dashboard_ui_roblox_studio.png)

### 8) WEPPY Dashboard: Monitor AI work in real time

The MCP server provides a web dashboard where you can check connection status, tool execution history, sync state, UI Studio history, and game change logs in real time.

- Connection topology for AI agents, the MCP server, and connected Roblox Studio windows
- Studio Targets with copyable Studio IDs, Priority/Pinned badges, and a link to routing controls
- Published Place names and quick links to Place settings, Experience management, and the Roblox page
- Place folders available in Tools, Playtest, Changelog, and Assets before the first Sync; duplicate folders are identified for review
- Multi-agent and multi-Studio workflows: keep several agents and up to five Studio windows visible, then tell the agent which Studio ID to use
- Assets page for local library items, shared assets, and Roblox upload status
- Controls page for enforcing post-write Luau syntax validation, including clear On and Off behavior
- Compare every change the AI made via Before & After in Changelog
- Analyze workflow with tool execution history, UI Studio captures, and statistics

![WEPPY Dashboard Overview - Server status, recent changes, and session summary](https://raw.githubusercontent.com/hope1026/weppy-roblox-mcp/main/docs/assets/screenshots/dashboard/dashboard_overview.png)

### 9) WEPPY Roblox Explorer: Browse Studio hierarchy in VSCode

View the full instance tree of your Roblox Studio place directly inside VSCode. Navigate services, open synced scripts and property files, and track sync status - all without switching to Studio.
WEPPY Roblox Explorer is a companion VSCode extension for sync data generated by WEPPY. Tree browsing works from synced files, and live sync state or direction indicators are enhanced when the local MCP server is running.
Install from [VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=weppy.weppy-roblox-explorer) or [Open VSX](https://open-vsx.org/extension/weppy/weppy-roblox-explorer).

- Class icons matching Studio for instant recognition
- Click to open synced scripts and property files
- Multi-place support with sync status indicators for up to five Places

![WEPPY Roblox Explorer - Studio instance tree displayed in VSCode sidebar](https://raw.githubusercontent.com/hope1026/weppy-roblox-mcp/main/docs/assets/screenshots/roblox-explorer/roblox-explorer-screen.png)

## Use Cases

- **Rapid prototyping**: Describe a game mechanic in natural language and watch AI build it in Studio
- **Multi-Place production**: Keep Lobby and Game open in separate Studio windows and update both from one request
- **Bulk refactoring**: Rename a module interface and update every dependent script in one request
- **Terrain & environment**: Generate procedural terrain, set lighting/atmosphere, place assets - all from a single prompt
- **UI design**: Generate in-game UI, capture previews, and iterate on Design Check suggestions
- **Multi-file consistency**: AI reads the full project via Sync and applies changes across related scripts together
- **Generated asset integration**: Create an icon or decal, upload it to Roblox, apply it to a UI or Decal property, and keep the asset for reuse

## Why It Matters

- Compress repetitive work: turn many manual edits into one request
- Work across up to five Places without re-explaining context or copying changes between Studio windows
- Turn generated images into applied Roblox assets without manually moving files and asset IDs
- Change related files together: not just one target file
- Lower risk: rely on sync state and history before applying changes
- Better token efficiency (Pro): reduce round trips with bulk actions

## Docs

Detailed guides and app-specific setup now live on the web.

- [Web Docs Hub](https://weppyai.com/ko/docs)
- [Install Guide](https://weppyai.com/en/install)
- [Pro Upgrade](https://weppyai.com/plans/)

For app setup details, open the web docs hub and choose the relevant AI client guide.

## Privacy & Telemetry

WEPPY uses Google Analytics 4 Measurement Protocol telemetry to understand product usage, reliability, platform coverage, and feature adoption. Telemetry can be disabled by setting `ENABLE_TELEMETRY=false` or `ENABLE_TELEMETRY=0` in the MCP server environment.

WEPPY does not collect your name, email address, raw license key, local file paths, script source, or Roblox project contents through telemetry.

See [PRIVACY.md](PRIVACY.md) for the full telemetry notice.

## FAQ

### How do I connect Claude Code to Roblox Studio?
Install from the web install page to register the **WEPPY MCP Server** and install the **WEPPY Roblox Studio Plugin**. You can also add the **WEPPY AI Agent Plugin** for Claude Code with the commands above. Its MCP command remains `npx -y @weppy/roblox-mcp@latest`.

### How do I use Codex CLI with Roblox Studio?
Select Codex in the one-line installer. It registers **WEPPY MCP Server** and tries to install **WEPPY AI Agent Plugin** through the Codex CLI. Restart Codex and connect the **WEPPY Roblox Studio Plugin**.

### Does Roblox MCP work with Cursor and Grok CLI?

[Grok Build (Cursor)](https://weppyai.com/en/docs/agents/cursor/) uses `~/.cursor/mcp.json`. [Grok CLI](https://weppyai.com/en/docs/agents/grok-cli/) can import that entry or the one in `~/.claude.json`. Run `grok inspect` in your project before adding anything. The CLI prefers `~/.grok/config.toml` over imports, and a matching project TOML entry overrides the user entry. Check the connection with `grok mcp doctor weppy-roblox-mcp`.

Grok Build Desktop can identify itself as `cursor-vscode`. In the WEPPY Dashboard, **Grok Build (Cursor)** shows the MCP client version separately from the WEPPY MCP Adapter version. To check the desktop app version, use the app’s About menu.

### Can AI build Roblox games with this?
Yes. AI can create instances, write scripts, generate terrain, set up lighting, insert assets, configure physics, and more - all inside a live Roblox Studio session. It goes beyond code generation to executable actions.

### What is the difference between Basic and Pro?
Basic (Free) includes MCP tool execution and one-way sync (Studio -> Local). Pro adds multi-place work across up to five Places, Asset Library with Roblox upload, bidirectional sync, UI Studio, bulk operations, terrain generation, spatial analysis, and audio/animation control. See the Pro upgrade page.

### How is Weppy different from other Roblox MCP servers?
Weppy uses action-based dispatching instead of separate tools for each function. This reduces AI token consumption significantly. It also combines Studio ID based multi-place work, generated asset upload/apply, bidirectional project sync, and Playtest control.

### Is it safe? Can AI break my game?
The server runs on localhost only (127.0.0.1:3002). Forbidden paths (CoreGui, CorePackages) are blocked. Rate limiting (450 req/min) and 30-second timeouts prevent runaway operations. All changes are trackable via sync history.

## Pro Upgrade

Multi-Place work, generated assets to Roblox, bidirectional Sync, UI Studio, Playtest control, and AI token efficiency - all in one upgrade.

[Pro Upgrade Guide](https://weppyai.com/plans/)

## License

WEPPY-owned software is provided under the [WEPPY Software License](LICENSE). Basic is free for personal and commercial project use; Pro features require a valid license. Your games and project outputs can be used and sold without WEPPY royalties.

The npm package includes `THIRD_PARTY_NOTICES.txt` for bundled JavaScript libraries and `WEPPY_SDK_NOTICES.txt` for the included WEPPY SDKs. Those notices preserve the applicable component licenses.

For a short summary or additional permissions, see [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md).

Use of the Weppy name and logos is governed by [TRADEMARKS.md](TRADEMARKS.md).

---

[![npm version](https://img.shields.io/npm/v/@weppy/roblox-mcp)](https://www.npmjs.com/package/@weppy/roblox-mcp) [![Node.js](https://img.shields.io/badge/node-%3E%3D22-brightgreen)](https://nodejs.org/)

[GitHub Issues](https://github.com/hope1026/weppy-roblox-mcp/issues) · [npm](https://www.npmjs.com/package/@weppy/roblox-mcp)
