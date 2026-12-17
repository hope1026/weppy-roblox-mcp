#
# WEPPY — One-line install script (Windows PowerShell)
#
# Usage:
#   irm https://raw.githubusercontent.com/hope1026/weppy-roblox-mcp/main/install.ps1 | iex
#
# Interactive 3 steps:
#   [1/3] Setup — install WEPPY Roblox Studio Plugin via npx
#   [2/3] Register MCP with AI apps (user selection)
#   [3/3] Setup WEPPY AI Agent Plugin for Claude Code / Codex / Antigravity (best effort)
#

$ErrorActionPreference = "Stop"
$script:InstallLogPath = Join-Path ([System.IO.Path]::GetTempPath()) ("weppy-install-{0:yyyyMMdd-HHmmss}.log" -f (Get-Date))
$script:TranscriptStarted = $false
$script:NpmCommandPath = $null

# ── Utilities ──
function Write-Step($step, $msg) { Write-Host "`n[$step] $msg" -ForegroundColor Cyan -NoNewline; Write-Host "" }
function Write-Ok($msg) { Write-Host "  ✓ $msg" -ForegroundColor Green }
function Write-Warn($msg) { Write-Host "  ⚠ $msg" -ForegroundColor Yellow }
function Write-Fail($msg) { Write-Host "  ✗ $msg" -ForegroundColor Red }
function Write-Info($msg) { Write-Host "  [INFO] $msg" -ForegroundColor Blue }
$script:AntigravityCliRequiredMessage = 'Antigravity CLI is required to install the WEPPY AI Agent Plugin'
function Write-AntigravityStatus($Status, $Message) {
    switch ($Status) {
        { $_ -in @('installed', 'updated', 'reinstalled', 'repaired') } { Write-Ok "${Status}: $Message"; break }
        'fallback' { Write-Warn "${Status}: $Message"; break }
        'failed' { Write-Fail "${Status}: $Message"; break }
        'skipped' { Write-Info "${Status}: $Message"; break }
        default { throw "Unknown Antigravity installer status: $Status" }
    }
}
function Stop-InstallTranscript() {
    if ($script:TranscriptStarted) {
        try { Stop-Transcript | Out-Null } catch {}
        $script:TranscriptStarted = $false
    }
}
function Pause-OnFailureIfInteractive() {
    if ($Host.Name -match 'ConsoleHost|Visual Studio Code Host') {
        try { Read-Host "Press Enter to exit" | Out-Null } catch {}
    }
}
function Abort-Install($msg) { throw $msg }

try {
    Start-Transcript -Path $script:InstallLogPath -Force | Out-Null
    $script:TranscriptStarted = $true
} catch {}

trap {
    $message = if ($_.Exception) { $_.Exception.Message } else { $_.ToString() }
    Write-Fail "Installation failed: $message"
    Write-Host "  Log saved to: $script:InstallLogPath" -ForegroundColor Yellow
    Pause-OnFailureIfInteractive
    Stop-InstallTranscript
    exit 1
}

function Confirm-Action($prompt) {
    if ($env:CI -eq 'true') {
        Write-Host "$prompt (Y/n): Y"
        return $true
    }
    $reply = Read-Host "$prompt (Y/n)"
    if ([string]::IsNullOrWhiteSpace($reply)) { $reply = "Y" }
    return $reply -match '^[Yy]'
}

function Resolve-NpmCommand() {
    if ($script:NpmCommandPath) {
        return $script:NpmCommandPath
    }

    $npmCommand = Get-Command npm.cmd -ErrorAction SilentlyContinue
    if (-not $npmCommand) {
        Abort-Install "npm.cmd not found. Check Node.js installation."
    }

    $script:NpmCommandPath = $npmCommand.Source
    return $script:NpmCommandPath
}

function Resolve-OptionalCliCommand($commandName) {
    $nativeCommandNames = @("$commandName.cmd", "$commandName.exe", "$commandName.bat", "$commandName.com")
    $candidatePaths = @()

    if ($env:APPDATA) {
        $appDataNpmDir = Join-Path $env:APPDATA 'npm'
        foreach ($nativeCommandName in $nativeCommandNames) {
            $candidatePaths += (Join-Path $appDataNpmDir $nativeCommandName)
        }
    }

    foreach ($candidatePath in $candidatePaths) {
        if ([string]::IsNullOrWhiteSpace($candidatePath)) {
            continue
        }

        if (Test-Path $candidatePath) {
            return $candidatePath
        }
    }

    foreach ($nativeCommandName in $nativeCommandNames) {
        $resolvedCommand = Get-Command $nativeCommandName -ErrorAction SilentlyContinue
        if ($resolvedCommand -and $resolvedCommand.Source) {
            return $resolvedCommand.Source
        }
    }

    $resolvedCommands = @(Get-Command $commandName -All -ErrorAction SilentlyContinue)
    foreach ($resolvedCommand in $resolvedCommands) {
        if ($resolvedCommand.CommandType -ne 'Application') {
            continue
        }

        $source = $resolvedCommand.Source
        if ([string]::IsNullOrWhiteSpace($source)) {
            continue
        }

        $extension = [System.IO.Path]::GetExtension($source)
        if ($extension -ieq '.ps1') {
            continue
        }

        return $source
    }

    return $null
}

function Install-CodexPlugin($cli, $configPath) {
    $id = 'weppy-roblox-ai-toolkit@hope1026-roblox-mcp'
    $guide = 'https://weppyai.com/en/docs/agents/codex-app/'
    if (-not $cli) {
        Write-Warn "Codex CLI not found. MCP remains registered. See $guide"
        return
    }
    try {
        Invoke-WeppyConfig plugin-codex $configPath
        if ($LASTEXITCODE -eq 4) {
            Write-Info 'WEPPY AI Agent Plugin for Codex remains disabled'
            return
        }
        if ($LASTEXITCODE -ne 0) { throw 'Could not check Codex plugin settings' }
        & $cli plugin marketplace add hope1026/weppy-roblox-mcp
        if ($LASTEXITCODE -ne 0) { throw 'Could not add Codex marketplace' }
        Write-Ok 'Codex marketplace ready'
        $json = & $cli plugin list --marketplace hope1026-roblox-mcp --json
        if ($LASTEXITCODE -ne 0) { throw 'Could not list Codex plugins' }
        $inventory = ($json -join "`n") | ConvertFrom-Json
        if ($inventory.installed -isnot [array]) { throw 'Unknown Codex plugin list format' }
        $existing = $inventory.installed | Where-Object { $_.pluginId -eq $id }
        if ($existing) {
            if ($existing.enabled -eq $true) {
                Write-Ok 'WEPPY AI Agent Plugin for Codex already installed'
            } else {
                Write-Info 'WEPPY AI Agent Plugin for Codex remains disabled'
            }
            return
        }
        & $cli plugin add $id
        if ($LASTEXITCODE -ne 0) { throw 'Could not add Codex plugin' }
        Write-Ok 'WEPPY AI Agent Plugin for Codex installed. Restart Codex.'
    } catch {
        Write-Warn "Codex plugin setup incomplete. MCP remains registered. Restart Codex and install WEPPY AI Agent Plugin from Plugin Directory. See $guide"
    }
}

function Invoke-AiAgentPluginCommand($commandPath, [string[]]$arguments, $stderrPath) {
    try {
        & $commandPath @arguments 2> $stderrPath
        return $LASTEXITCODE
    }
    catch {
        Set-Content -Path $stderrPath -Value $_.ToString() -Encoding UTF8
        return 1
    }
}

function Test-AiAgentPluginAlreadyReady($stderrPath) {
    if (-not (Test-Path $stderrPath)) {
        return $false
    }
    $stderrContent = Get-Content $stderrPath -Raw
    return $stderrContent -match '(?i)already|exists|installed|duplicate'
}

function Write-AiAgentPluginStderr($stderrPath) {
    if (Test-Path $stderrPath) {
        $stderrContent = Get-Content $stderrPath -Raw
        if (-not [string]::IsNullOrWhiteSpace($stderrContent)) {
            $stderrContent.TrimEnd("`r","`n").Split("`n") | ForEach-Object {
                Write-Host "    $($_.TrimEnd())" -ForegroundColor DarkGray
            }
        }
    }
}

# Keep this standalone Node helper identical in install.ps1 and install.sh.
function Invoke-WeppyConfig($action, $configPath, $relatedPath) {
    @'
const fs = require('fs');
const path = require('path');
const [, , action, configPath, relatedPath] = process.argv;
const name = 'weppy-roblox-mcp';
const latest = { command: 'npx', args: ['-y', '@weppy/roblox-mcp@latest'] };

process.on('uncaughtException', error => {
  const message = error instanceof SyntaxError ? 'Invalid configuration syntax' : error.message;
  console.error('WEPPY setup: ' + message);
  process.exit(1);
});

function isManagedCommand(command, args) {
  if (command === 'weppy-roblox-mcp' && args === undefined) return true;
  if (!Array.isArray(args) || !args.every(arg => typeof arg === 'string')) return false;
  if (command === 'weppy-roblox-mcp') return args.length === 0;
  if (command === 'node' && args.length === 1) {
    const script = args[0].replace(/\\+/g, '/');
    return ['server.js', 'legacy.js'].includes(script) || /(?:^|\/)plugins\/weppy-roblox-mcp\/dist\/index\.js$/.test(script);
  }
  if ((command === 'cmd' || command === 'cmd.exe') && args[0]?.toLowerCase() === '/c') {
    return args[1] === 'npx' && isManagedCommand('npx', args.slice(2));
  }
  if (command !== 'npx' && command !== 'npx.cmd') return false;
  const spec = args.length === 2 && ['-y', '--yes'].includes(args[0]) ? args[1] : args.length === 1 ? args[0] : '';
  return /^@weppy\/roblox-mcp(?:@(?:latest|\d+\.\d+\.\d+))?$/.test(spec);
}

function configured(entry) {
  return entry?.command === latest.command && Array.isArray(entry.args) &&
    entry.args.length === 2 && entry.args.every((arg, i) => arg === latest.args[i]);
}

function isDisabled(entry) {
  return entry?.disabled === true || entry?.enabled === false;
}

function read(file) {
  return fs.existsSync(file) ? fs.readFileSync(file, 'utf8') : null;
}

function save(file, source, next) {
  if (next === source) return;
  const target = source === null ? file : fs.realpathSync(file);
  fs.mkdirSync(path.dirname(target), { recursive: true });
  const temp = target + '.weppy-tmp-' + process.pid;
  fs.writeFileSync(temp, next, { mode: 0o600, flag: 'wx' });
  try {
    if (read(file) !== source) throw new Error('Config changed during installation');
    if (source !== null) {
      fs.copyFileSync(target, target + '.weppy-backup-' + Date.now(), fs.constants.COPYFILE_EXCL);
      fs.chmodSync(temp, fs.statSync(target).mode & 0o777);
    }
    fs.renameSync(temp, target);
  } finally {
    fs.rmSync(temp, { force: true });
  }
}

function object(value) {
  return value !== null && typeof value === 'object' && !Array.isArray(value);
}

function readJson(file) {
  const source = read(file);
  const blankAntigravity = action === 'antigravity' && !source?.trim();
  const config = source === null || blankAntigravity ? {} : JSON.parse(source.replace(/^\uFEFF/, ''));
  if (!object(config) || (config.mcpServers !== undefined && !object(config.mcpServers))) {
    throw new Error('Invalid MCP configuration');
  }
  return { source, config };
}

function repairJson() {
  const { source, config } = readJson(configPath);
  const current = config.mcpServers?.[name];
  const project = config.projects?.[process.cwd()] ?? config.projects?.[process.cwd().replace(/\\/g, '/')];
  const local = project?.mcpServers?.[name];
  if (action === 'check-claude') process.exit(configured(local ?? current) ? 0 : 1);
  if (action === 'exists-claude') process.exit(local !== undefined || current !== undefined ? 0 : 1);
  if (action === 'exists') process.exit(current !== undefined ? 0 : 1);
  if (action === 'check-json' || action === 'check-antigravity') {
    process.exit(configured(current) && (action === 'check-json' || !(name in config)) ? 0 : 1);
  }
  const legacy = relatedPath ? readJson(relatedPath) : null;
  const antigravity = action === 'antigravity' || action === 'remove';
  const original = JSON.stringify(config);
  const entries = action === 'claude' ? [current, local] : [current];
  if (antigravity) entries.push(config[name], legacy?.config[name], legacy?.config.mcpServers?.[name]);
  for (const entry of entries) {
    if (entry === undefined) continue;
    if (!object(entry) || 'url' in entry || 'serverUrl' in entry || !isManagedCommand(entry.command, entry.args)) {
      throw new Error('Custom WEPPY command preserved');
    }
  }
  const present = entries.filter(entry => entry !== undefined);
  if (action === 'claude') {
    if (!present.length) process.exit(3);
    for (const entry of present) Object.assign(entry, latest);
  } else if (action === 'remove') {
    if (!present.length) return;
    if (present.some(entry => Object.keys(entry).some(key => !['command', 'args'].includes(key)))) {
      throw new Error('Cannot move custom options to the native plugin');
    }
    delete config[name];
    delete config.mcpServers?.[name];
  } else {
    if (antigravity) delete config[name];
    config.mcpServers ??= {};
    const options = present.reduceRight((merged, entry) => ({ ...merged, ...entry }), {});
    config.mcpServers[name] = { ...options, ...latest };
  }
  if (source === null || original !== JSON.stringify(config)) {
    save(configPath, source, JSON.stringify(config, null, 2) + '\n');
  }
  if (action === 'cursor' && isDisabled(config.mcpServers[name])) process.exit(4);
  if (legacy && (name in legacy.config || legacy.config.mcpServers?.[name] !== undefined)) {
    delete legacy.config[name];
    delete legacy.config.mcpServers?.[name];
    save(relatedPath, legacy.source, JSON.stringify(legacy.config, null, 2) + '\n');
  }
}

const grok = action === 'grok' || action === 'grok-prepare';
if (!action.endsWith('codex') && !grok) {
  repairJson();
  process.exit(0);
}

const headerPattern = /^\s*\[\s*mcp_servers\s*\.\s*(["']?)weppy-roblox-mcp\1\s*\]\s*(?:#.*)?$/;
function stripCommentOutsideStrings(line) {
  let inSingle = false;
  let inDouble = false;
  let escaped = false;

  for (let index = 0; index < line.length; index += 1) {
    const char = line[index];

    if (char === '"' && !inSingle && !escaped) {
      inDouble = !inDouble;
    } else if (char === "'" && !inDouble && !escaped) {
      inSingle = !inSingle;
    } else if (char === "#" && !inSingle && !inDouble) {
      return line.slice(0, index).trimEnd();
    }

    escaped = char === "\\" && !escaped;
    if (char !== "\\") {
      escaped = false;
    }
  }

  return line.trimEnd();
}

function countTripleQuoteToggles(line, quote) {
  let count = 0;
  let inSingle = false;
  let inDouble = false;
  let escaped = false;

  for (let index = 0; index < line.length; index += 1) {
    const char = line[index] ?? "";
    const nextThree = line.slice(index, index + 3);
    const isOutsideStrings = !inSingle && !inDouble;

    if (isOutsideStrings && nextThree === quote.repeat(3)) {
      count += 1;
      index += 2;
      escaped = false;
      continue;
    }

    if (char === '"' && !inSingle && !escaped) {
      inDouble = !inDouble;
    } else if (char === "'" && !inDouble && !escaped) {
      inSingle = !inSingle;
    } else if (char === "#" && !inSingle && !inDouble) {
      break;
    }

    escaped = char === "\\" && !escaped;
    if (char !== "\\") {
      escaped = false;
    }
  }

  return count;
}

function advanceTripleQuoteState(line, state) {
  const next = { ...state };
  const tripleDoubleCount = countTripleQuoteToggles(line, '"');
  const tripleSingleCount = countTripleQuoteToggles(line, "'");

  if (!next.inTripleSingle && tripleDoubleCount % 2 === 1) {
    next.inTripleDouble = !next.inTripleDouble;
  }

  if (!next.inTripleDouble && tripleSingleCount % 2 === 1) {
    next.inTripleSingle = !next.inTripleSingle;
  }

  return next;
}

function isTomlTableHeaderLine(line) {
  const normalized = stripCommentOutsideStrings(line).trim();

  if (normalized.length === 0) {
    return false;
  }

  return /^\[\[.*\]\]$/.test(normalized) || /^\[.*\]$/.test(normalized);
}

function findServerBlocks(source, pattern = headerPattern) {
  const lines = source.split("\n");
  const blocks = [];
  let activeLines = null;
  let start;
  let state = {
    inTripleDouble: false,
    inTripleSingle: false,
  };

  for (const [index, line] of lines.entries()) {
    const isHeaderCandidate = !state.inTripleDouble && !state.inTripleSingle && isTomlTableHeaderLine(line);
    const isServerHeader = isHeaderCandidate && pattern.test(line);

    if (isServerHeader) {
      if (activeLines !== null) {
        blocks.push({ start, lines: activeLines });
      }
      activeLines = [line];
      start = index;
    } else if (activeLines !== null && isHeaderCandidate) {
      blocks.push({ start, lines: activeLines });
      activeLines = null;
    } else if (activeLines !== null) {
      activeLines.push(line);
    }

    state = advanceTripleQuoteState(line, state);
  }

  if (activeLines !== null) {
    blocks.push({ start, lines: activeLines });
  }

  return blocks;
}

function parseStringAssignment(value, key) {
  const match = new RegExp("^\\s*" + key + "\\s*=\\s*([\"'])([^\"']+)\\1\\s*$").exec(value);
  return match ? match[2] : null;
}

function parseTomlStringArray(value) {
  const match = /^\s*args\s*=\s*\[(.*)\]\s*$/ms.exec(value.trim());

  if (match === null) {
    return null;
  }

  const body = match[1] ?? "";
  const values = [];
  let cursor = 0;
  let expectValue = true;

  while (cursor < body.length) {
    while (cursor < body.length && /\s/.test(body[cursor] ?? "")) {
      cursor += 1;
    }

    if (cursor >= body.length) {
      break;
    }

    if (!expectValue) {
      if (body[cursor] !== ",") {
        return null;
      }
      cursor += 1;
      expectValue = true;
      continue;
    }

    const quote = body[cursor];
    if (quote !== '"' && quote !== "'") {
      return null;
    }

    cursor += 1;
    let token = "";
    let escaped = false;

    while (cursor < body.length) {
      const char = body[cursor] ?? "";

      if (char === quote && !escaped) {
        cursor += 1;
        values.push(token);
        break;
      }

      token += char;
      escaped = char === "\\" && !escaped;
      if (char !== "\\") {
        escaped = false;
      }
      cursor += 1;
    }

    if (cursor > body.length) {
      return null;
    }

    expectValue = false;
  }

  const leftover = body.slice(cursor).trim();
  if (leftover === ",") {
    return values;
  }

  return leftover.length === 0 ? values : null;
}

function collectArrayLines(lines, startIndex) {
  const collected = [stripCommentOutsideStrings(lines[startIndex] ?? "")];
  let bracketDepth = 0;
  let inSingle = false;
  let inDouble = false;
  let escaped = false;

  for (let lineIndex = startIndex; lineIndex < lines.length; lineIndex += 1) {
    const sanitized = stripCommentOutsideStrings(lines[lineIndex] ?? "");
    if (lineIndex !== startIndex) {
      collected.push(sanitized);
    }

    for (let index = 0; index < sanitized.length; index += 1) {
      const char = sanitized[index] ?? "";

      if (char === '"' && !inSingle && !escaped) {
        inDouble = !inDouble;
      } else if (char === "'" && !inDouble && !escaped) {
        inSingle = !inSingle;
      } else if (!inSingle && !inDouble) {
        if (char === "[") {
          bracketDepth += 1;
        } else if (char === "]") {
          bracketDepth -= 1;
        }
      }

      escaped = char === "\\" && !escaped;
      if (char !== "\\") {
        escaped = false;
      }
    }

    if (bracketDepth <= 0) {
      return {
        nextIndex: lineIndex,
        text: collected.join("\n"),
      };
    }
  }

  return null;
}

function parseServerBlock(lines) {
  const replaced = new Set();
  let command = null;
  let args = null;
  let hasConflict = false;
  let disabled = false;
  let inTripleDouble = false;
  let inTripleSingle = false;

  for (let index = 1; index < lines.length; index += 1) {
    const line = lines[index] ?? "";
    const sanitized = stripCommentOutsideStrings(line);
    const trimmed = sanitized.trim();

    if (inTripleDouble) {
      if (countTripleQuoteToggles(sanitized, '"') % 2 === 1) {
        inTripleDouble = false;
      }
      continue;
    }

    if (inTripleSingle) {
      if (countTripleQuoteToggles(sanitized, "'") % 2 === 1) {
        inTripleSingle = false;
      }
      continue;
    }

    if (countTripleQuoteToggles(sanitized, '"') % 2 === 1) {
      inTripleDouble = true;
      continue;
    }

    if (countTripleQuoteToggles(sanitized, "'") % 2 === 1) {
      inTripleSingle = true;
      continue;
    }

    if (trimmed.length === 0) {
      continue;
    }

    if (/^(?:["']?enabled["']?\s*=\s*false|["']?disabled["']?\s*=\s*true)$/.test(trimmed)) disabled = true;
    if (/^url\s*=/.test(trimmed) || /^["'](?:command|args|url)["']\s*=/.test(trimmed)) hasConflict = true;
    if (/^command\s*=/.test(trimmed)) {
      const parsedCommand = parseStringAssignment(trimmed, "command");
      if (command !== null || parsedCommand === null) {
        hasConflict = true;
      } else {
        command = parsedCommand;
        replaced.add(index);
      }
      continue;
    }

    if (/^args\s*=/.test(trimmed)) {
      const collected = collectArrayLines(lines, index);
      const parsedArgs = collected === null ? null : parseTomlStringArray(collected.text);

      if (args !== null || parsedArgs === null || collected === null) {
        hasConflict = true;
      } else {
        args = parsedArgs;
        for (let i = index; i <= collected.nextIndex; i++) replaced.add(i);
        index = collected.nextIndex;
      }
    }
  }

  return {
    args,
    command,
    hasConflict,
    disabled,
    replaced,
  };
}

function isStructurallySafe(source) {
  let bracketDepth = 0;
  let braceDepth = 0;
  let inSingle = false;
  let inDouble = false;
  let escaped = false;
  let tripleState = {
    inTripleDouble: false,
    inTripleSingle: false,
  };

  for (const line of source.split("\n")) {
    tripleState = advanceTripleQuoteState(line, tripleState);

    for (let index = 0; index < line.length; index += 1) {
      const char = line[index] ?? "";

      if (!inSingle && !inDouble && char === "#") {
        break;
      }

      if (char === '"' && !inSingle && !escaped) {
        inDouble = !inDouble;
      } else if (char === "'" && !inDouble && !escaped) {
        inSingle = !inSingle;
      } else if (!inSingle && !inDouble) {
        if (char === "[") {
          bracketDepth += 1;
        } else if (char === "]") {
          bracketDepth -= 1;
          if (bracketDepth < 0) {
            return false;
          }
        } else if (char === "{") {
          braceDepth += 1;
        } else if (char === "}") {
          braceDepth -= 1;
          if (braceDepth < 0) {
            return false;
          }
        }
      }

      escaped = char === "\\" && !escaped;
      if (char !== "\\") {
        escaped = false;
      }
    }
  }

  return (
    !tripleState.inTripleDouble &&
    !tripleState.inTripleSingle &&
    bracketDepth === 0 &&
    braceDepth === 0 &&
    !inSingle &&
    !inDouble
  );
}

// Grok CLI 2.0.21 resolves a colliding user key in TOML, Claude, Cursor order.
// Never edit an unselected app or start other MCPs just to discover the source.
function grokCompatibility(text) {
  const enabled = { cursor: true, claude: true };
  const seen = new Set();
  let table = '';
  const lines = text.split('\n');
  for (let index = 0; index < lines.length; index++) {
    const line = stripCommentOutsideStrings(lines[index]).trim();
    if (!line) continue;
    if (isTomlTableHeaderLine(line)) {
      table = line.slice(1, -1).replace(/["'\s]/g, '');
      if (table === 'mcp_servers.' + name && !headerPattern.test(line)) throw new Error('Unsafe Grok server table');
      continue;
    }
    const equal = line.indexOf('=');
    const value = line.slice(equal + 1).trim();
    if (equal <= 0 || !value) throw new Error('Unsafe Grok TOML assignment');
    if (value.startsWith('[')) {
      const array = collectArrayLines(lines, index);
      if (!array) throw new Error('Unsafe Grok TOML array');
      index = array.nextIndex;
    }
    const key = line.slice(0, equal).replace(/["'\s]/g, '');
    const full = table ? table + '.' + key : key;
    if (full === 'mcp_servers' || ((table === '' || table === 'mcp_servers') &&
        (full === 'mcp_servers.' + name || full.startsWith('mcp_servers.' + name + '.')))) {
      throw new Error('Unsupported inline Grok MCP setting');
    }
    if (/^compat(?:\.(?:claude|cursor))?$/.test(full)) throw new Error('Unsupported inline Grok compatibility setting');
    const vendor = /^compat\.(cursor|claude)\.mcps$/.exec(full)?.[1];
    if (!vendor) continue;
    if (seen.has(vendor) || !/^(true|false)$/.test(value)) throw new Error('Unsafe Grok compatibility setting');
    seen.add(vendor);
    enabled[vendor] = value === 'true';
  }
  return enabled;
}

function reuseGrokRegistration(home, enabled) {
  for (const [vendor, file] of [['claude', '.claude.json'], ['cursor', '.cursor/mcp.json']]) {
    const entry = readJson(path.join(home, file)).config.mcpServers?.[name];
    if (entry === undefined) continue;
    if (!enabled[vendor]) return false;
    if (isDisabled(entry)) process.exit(4);
    if (!configured(entry) || 'url' in entry || 'serverUrl' in entry) {
      throw new Error('Existing ' + vendor + ' registration preserved. Check grok inspect or select that app to repair it.');
    }
    console.log('Grok CLI: reusing ~/' + file + ' (no second registration).');
    return true;
  }
  return false;
}

const source = read(configPath);
const text = source ?? '';
if (!isStructurallySafe(text)) throw new Error('Unsafe TOML');
if (grok && /"{3}|'{3}/.test(text)) throw new Error('Review multiline Grok strings manually');
if (action === 'plugin-codex') {
  const plugin = /^\s*\[\s*["']?plugins["']?\s*\.\s*(["'])weppy-roblox-ai-toolkit@hope1026-roblox-mcp\1\s*\]\s*(?:#.*)?$/;
  const disabled = findServerBlocks(text, plugin).some(block => parseServerBlock(block.lines).disabled);
  process.exit(disabled ? 4 : 0);
}
const compatibility = grok && grokCompatibility(text);
const blocks = findServerBlocks(text);
if (blocks.length > 1) throw new Error('Duplicate WEPPY server');
const [block] = blocks;
const parsed = block && parseServerBlock(block.lines);
if (parsed?.hasConflict) throw new Error('Unsafe WEPPY server');
const registrationStatus = grok && parsed?.disabled ? 4 : 0;
if (configured(parsed)) process.exit(registrationStatus);
if (action === 'check-codex') process.exit(1);
if (grok && !block) {
  if (reuseGrokRegistration(relatedPath, compatibility)) process.exit(0);
  if (action === 'grok-prepare' && source === null) process.exit(3);
}

const fields = ['command = "npx"', 'args = ["-y", "@weppy/roblox-mcp@latest"]'];
const newline = text.includes('\r\n') ? '\r\n' : '\n';
if (!block) {
  const separator = text.length ? newline + newline : '';
  save(configPath, source, text + separator + ['[mcp_servers.weppy-roblox-mcp]', ...fields, ''].join(newline));
} else {
  if (!isManagedCommand(parsed.command, parsed.args ?? undefined)) throw new Error(grok ? 'Custom Grok command preserved' : 'Custom Codex command preserved');
  const lines = text.split(/\r?\n/);
  for (const index of [...parsed.replaced].reverse()) lines.splice(block.start + index, 1);
  lines.splice(block.start + 1, 0, ...fields);
  save(configPath, source, lines.join(newline));
}
process.exitCode = registrationStatus;
'@ | node --input-type=commonjs - $action $configPath $relatedPath
}

function Test-McpJsonConfigured($configPath) {
    if (-not (Test-Path -LiteralPath $configPath)) { return $false }
    Invoke-WeppyConfig check-json $configPath 2>$null
    return $LASTEXITCODE -eq 0
}

function Test-McpJsonEntry($configPath) {
    if (-not (Test-Path -LiteralPath $configPath)) { return $false }
    Invoke-WeppyConfig exists $configPath 2>$null
    return $LASTEXITCODE -eq 0
}

function Add-AntigravityMcpConfig($configPath) {
    Invoke-WeppyConfig antigravity $configPath
    if ($LASTEXITCODE -ne 0) { throw 'Antigravity MCP config update failed' }
}

function Test-AntigravityMcpConfigured($configPath) {
    if (-not (Test-Path -LiteralPath $configPath)) { return $false }
    Invoke-WeppyConfig check-antigravity $configPath 2>$null
    return $LASTEXITCODE -eq 0
}

function Test-AntigravityMcpRegistrationComplete($configPaths) {
    $foundExisting = $false

    foreach ($configPath in $configPaths) {
        if (Test-Path $configPath) {
            $foundExisting = $true
            if (-not (Test-AntigravityMcpConfigured $configPath)) {
                return $false
            }
        }
    }

    return $foundExisting
}

function Test-AnyAntigravityConfigCandidate($configPaths, $dirPaths) {
    foreach ($configPath in $configPaths) {
        if (Test-Path $configPath) {
            return $true
        }
    }

    foreach ($dirPath in $dirPaths) {
        if (Test-Path $dirPath) {
            return $true
        }
    }

    return $false
}

function Test-AntigravityIdeSurface($cliCommand) {
    if ($env:WEPPY_ANTIGRAVITY_IDE_PRESENT -eq '1') {
        return $true
    }
    if ($env:WEPPY_ANTIGRAVITY_IDE_PRESENT -eq '0') {
        return $false
    }

    $specificCandidates = @(
        (Join-Path $env:USERPROFILE '.gemini\antigravity-ide\mcp_config.json'),
        (Join-Path $env:USERPROFILE '.gemini\antigravity\mcp_config.json'),
        (Join-Path $env:USERPROFILE '.gemini\antigravity-ide'),
        (Join-Path $env:USERPROFILE '.gemini\antigravity')
    )
    foreach ($candidate in $specificCandidates) {
        if (Test-Path $candidate) {
            return $true
        }
    }

    # CLI 전용 재실행에서 installer가 만든 공용 설정을 IDE 설치 흔적으로 오인하지 않는다.
    if (-not $cliCommand) {
        $sharedConfig = Join-Path $env:USERPROFILE '.gemini\config\mcp_config.json'
        $sharedDir = Join-Path $env:USERPROFILE '.gemini\config'
        if ((Test-Path $sharedConfig) -or (Test-Path $sharedDir)) {
            return $true
        }
    }

    return $false
}

function Migrate-LegacyAntigravityEntry($sharedConfigPath, $legacyConfigPath) {
    Invoke-WeppyConfig antigravity $sharedConfigPath $legacyConfigPath
    if ($LASTEXITCODE -ne 0) { throw 'Antigravity MCP config update failed' }
}

function Test-CodexConfigConfigured($configPath) {
    if (-not (Test-Path -LiteralPath $configPath)) { return $false }
    Invoke-WeppyConfig check-codex $configPath 2>$null
    return $LASTEXITCODE -eq 0
}

function Set-CodexMcpConfig($configPath) {
    Invoke-WeppyConfig codex $configPath
    if ($LASTEXITCODE -ne 0) { throw 'Codex config update failed' }
}

function Add-McpToConfig($configPath) {
    Invoke-WeppyConfig json $configPath
    if ($LASTEXITCODE -ne 0) { throw 'MCP config update failed' }
}

$script:AntigravityPluginSourceTemp = $null
$script:AntigravityPluginReleaseTag = $null
$script:AntigravityPluginPreState = 'absent'

function Get-AntigravityPluginSource {
    if (-not [string]::IsNullOrWhiteSpace($env:WEPPY_ANTIGRAVITY_PLUGIN_SOURCE)) {
        $source = $env:WEPPY_ANTIGRAVITY_PLUGIN_SOURCE
        if (-not (Test-Path (Join-Path $source 'mcp_config.json')) -or -not (Test-AntigravityViewHealthy $source)) {
            throw "Invalid WEPPY AI Agent Plugin source for Antigravity."
        }
        return $source
    }

    $tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("weppy-antigravity-plugin-{0}" -f [Guid]::NewGuid().ToString('N'))
    $archive = Join-Path $tempRoot 'repo.tar.gz'
    New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
    try {
        $release = Invoke-RestMethod 'https://api.github.com/repos/hope1026/weppy-roblox-mcp/releases/latest'
        $releaseTag = [string]$release.tag_name
        if ([string]::IsNullOrWhiteSpace($releaseTag)) {
            throw 'Latest WEPPY AI Agent Plugin release tag is missing for Antigravity'
        }
        $archiveUrl = "https://codeload.github.com/hope1026/weppy-roblox-mcp/tar.gz/refs/tags/$releaseTag"
        Invoke-WebRequest $archiveUrl -OutFile $archive
        & tar -xzf $archive -C $tempRoot
        if ($LASTEXITCODE -ne 0) {
            throw 'WEPPY AI Agent Plugin release archive extraction failed for Antigravity'
        }
        $manifest = Get-ChildItem $tempRoot -Recurse -Filter plugin.json |
            Where-Object { $_.FullName -match 'plugins[\\/]weppy-roblox-mcp[\\/]plugin.json$' } |
            Select-Object -First 1
        if (-not $manifest) {
            throw 'WEPPY AI Agent Plugin payload not found for Antigravity'
        }
        $script:AntigravityPluginSourceTemp = $tempRoot
        $script:AntigravityPluginReleaseTag = $releaseTag
        return $manifest.Directory.FullName
    }
    catch {
        Remove-Item $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
        throw
    }
}

function Test-AntigravityViewHealthy($Root, [switch]$Installed) {
    if (-not (Test-Path -LiteralPath (Join-Path $Root 'plugin.json') -PathType Leaf)) { return $false }
    $inventory = Join-Path $Root 'required-skill-files.txt'
    if (Test-Path -LiteralPath $inventory -PathType Leaf) {
        $files = @(Get-Content -LiteralPath $inventory)
        if ($files.Count -eq 0) { return $false }
        foreach ($file in $files) {
            if ($file -notmatch '^skills/' -or $file.Contains('..') -or $file.Contains('\')) { return $false }
            $installedFile = Get-Item -LiteralPath (Join-Path $Root $file) -ErrorAction SilentlyContinue
            if (-not $installedFile -or $installedFile.PSIsContainer -or $installedFile.Length -eq 0) { return $false }
        }
        return $true
    }
    # 목록 도입 전의 여섯 스킬 설치는 교체 전 상태를 판정할 때만 인정한다.
    if (-not $Installed -or (Test-Path (Join-Path $Root 'skills/weppy-roblox-project-guide'))) { return $false }
    $required = @(
        'plugin.json',
        'skills\weppy-roblox-mcp-guide\SKILL.md',
        'skills\weppy-roblox-sync-guide\SKILL.md',
        'skills\weppy-roblox-assets-guide\SKILL.md',
        'skills\weppy-roblox-environment-guide\SKILL.md',
        'skills\weppy-roblox-game-feel-guide\SKILL.md',
        'skills\weppy-roblox-game-presentation-guide\SKILL.md'
    )
    return @($required | Where-Object { -not (Test-Path (Join-Path $Root $_)) }).Count -eq 0
}

function Get-AntigravityTreeDigest($Root) {
    $rootPath = (Resolve-Path $Root).Path.TrimEnd('\', '/')
    $lines = Get-ChildItem $rootPath -Recurse -File | ForEach-Object {
        $relative = $_.FullName.Substring($rootPath.Length).TrimStart('\', '/').Replace('\', '/')
        '{0}  {1}' -f (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant(), $relative
    } | Sort-Object
    $bytes = [Text.Encoding]::UTF8.GetBytes(($lines -join "`n"))
    $sha256 = [Security.Cryptography.SHA256]::Create()
    try {
        return ([BitConverter]::ToString($sha256.ComputeHash($bytes))).Replace('-', '').ToLowerInvariant()
    }
    finally {
        $sha256.Dispose()
    }
}

function Get-AntigravityPreState($StagedCli, $CliTarget, $StagedIde, $IdeTarget, $RequireIde) {
    $pairs = ,@($StagedCli, $CliTarget)
    if ($RequireIde) {
        $pairs += ,@($StagedIde, $IdeTarget)
    }

    $seen = $false
    $missing = $false
    $damaged = $false
    $outdated = $false
    foreach ($pair in $pairs) {
        if (-not (Test-Path $pair[1])) {
            $missing = $true
            continue
        }
        $seen = $true
        if (-not (Test-AntigravityViewHealthy $pair[1] -Installed)) {
            $damaged = $true
            continue
        }
        if ((Get-AntigravityTreeDigest $pair[0]) -ne (Get-AntigravityTreeDigest $pair[1])) {
            $outdated = $true
        }
    }

    if ($damaged -or ($seen -and $missing)) { return 'damaged' }
    if (-not $seen) { return 'absent' }
    if ($outdated) { return 'outdated' }
    return 'current'
}

function New-AntigravityNativeView($source) {
    $nativeView = Join-Path ([System.IO.Path]::GetTempPath()) ("weppy-antigravity-native-{0}" -f [Guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $nativeView -Force | Out-Null
    try {
        Copy-Item (Join-Path $source '*') $nativeView -Recurse -Force
        $claudeManifest = Join-Path $nativeView '.claude-plugin'
        if (Test-Path $claudeManifest) {
            Remove-Item $claudeManifest -Recurse -Force
        }
        if (-not (Test-AntigravityViewHealthy $nativeView) -or
            -not (Test-Path (Join-Path $nativeView 'mcp_config.json'))) {
            throw 'Invalid Antigravity native plugin view'
        }
        return $nativeView
    }
    catch {
        Remove-Item $nativeView -Recurse -Force -ErrorAction SilentlyContinue
        throw
    }
}

function New-AntigravitySkillOnlyView($source) {
    $skillOnlyView = New-AntigravityNativeView $source
    Remove-Item (Join-Path $skillOnlyView 'mcp_config.json') -Force
    return $skillOnlyView
}

function Remove-WeppyAntigravityMcpEntry($configPath) {
    Invoke-WeppyConfig remove $configPath
    return $LASTEXITCODE -eq 0
}

function Install-AntigravityCliPlugin($source, $agyCommand, $sharedConfigPath, $mode) {
    if (-not $agyCommand) {
        return $false
    }

    $nativeView = $null
    $cliTarget = Join-Path $env:USERPROFILE '.gemini\antigravity-cli\plugins\weppy-roblox-ai-toolkit'
    $cliBackup = $null
    $stderrPath = Join-Path ([System.IO.Path]::GetTempPath()) ("weppy-agy-{0}.err" -f [Guid]::NewGuid().ToString('N'))
    try {
        if ($mode -eq 'hybrid') {
            $nativeView = New-AntigravitySkillOnlyView $source
        }
        else {
            $nativeView = New-AntigravityNativeView $source
        }

        $script:AntigravityPluginPreState = Get-AntigravityPreState $nativeView $cliTarget $null $null $false
        if (Test-Path $cliTarget) {
            $timestamp = Get-Date -Format 'yyyyMMddHHmmss'
            $cliBackup = "$cliTarget.weppy-backup-$timestamp"
            Move-Item $cliTarget $cliBackup -Force
        }

        $null = Invoke-AiAgentPluginCommand $agyCommand @('plugin', 'uninstall', 'weppy-roblox-ai-toolkit') $stderrPath
        $installExit = Invoke-AiAgentPluginCommand $agyCommand @('plugin', 'install', $nativeView) $stderrPath
        $listOutput = & $agyCommand @('plugin', 'list') 2>$null | Out-String
        if ($installExit -ne 0 -or $listOutput -notmatch 'weppy-roblox-ai-toolkit') {
            $null = Invoke-AiAgentPluginCommand $agyCommand @('plugin', 'uninstall', 'weppy-roblox-ai-toolkit') $stderrPath
            Remove-Item $cliTarget -Recurse -Force -ErrorAction SilentlyContinue
            if ($cliBackup) {
                Move-Item $cliBackup $cliTarget -Force
                $cliBackup = $null
            }
            return $false
        }
        if ($mode -eq 'native-only') {
            if (-not (Remove-WeppyAntigravityMcpEntry $sharedConfigPath)) {
                $null = Invoke-AiAgentPluginCommand $agyCommand @('plugin', 'uninstall', 'weppy-roblox-ai-toolkit') $stderrPath
                Remove-Item $cliTarget -Recurse -Force -ErrorAction SilentlyContinue
                if ($cliBackup) {
                    Move-Item $cliBackup $cliTarget -Force
                    $cliBackup = $null
                }
                return $false
            }
        }
        else {
            Add-AntigravityMcpConfig $sharedConfigPath
        }

        if ($cliBackup) {
            Remove-Item $cliBackup -Recurse -Force
            $cliBackup = $null
        }
        return $true
    }
    catch {
        Remove-Item $cliTarget -Recurse -Force -ErrorAction SilentlyContinue
        if ($cliBackup) {
            Move-Item $cliBackup $cliTarget -Force
            $cliBackup = $null
        }
        return $false
    }
    finally {
        if ($nativeView) {
            Remove-Item $nativeView -Recurse -Force -ErrorAction SilentlyContinue
        }
        Remove-Item $stderrPath -Force -ErrorAction SilentlyContinue
    }
}

function Write-AntigravityResult($PreState, $Message) {
    switch ($PreState) {
        'absent' { Write-AntigravityStatus 'installed' $Message }
        'current' { Write-AntigravityStatus 'reinstalled' $Message }
        'outdated' { Write-AntigravityStatus 'updated' $Message }
        'damaged' { Write-AntigravityStatus 'repaired' $Message }
        default { throw "Unknown Antigravity pre-state: $PreState" }
    }
}

function Enable-AntigravityFallback($configPath, $Message, [bool]$PreferRestoredPlugin = $false) {
    $cliTarget = Join-Path $env:USERPROFILE '.gemini\antigravity-cli\plugins\weppy-roblox-ai-toolkit'
    if ($PreferRestoredPlugin -and
        (Test-AntigravityViewHealthy $cliTarget -Installed) -and
        (Test-Path (Join-Path $cliTarget 'mcp_config.json')) -and
        (Remove-WeppyAntigravityMcpEntry $configPath)) {
        Write-AntigravityStatus 'fallback' $Message
        return $true
    }

    try {
        Add-AntigravityMcpConfig $configPath
        Write-AntigravityStatus 'fallback' $Message
        return $true
    }
    catch {
        Write-AntigravityStatus 'failed' 'WEPPY AI Agent Plugin for Antigravity and the shared MCP fallback are unavailable'
        return $false
    }
}

function Install-AntigravityIdePlugin($source) {
    # Windows IDE plugin global path는 아직 실기 검증되지 않아 direct MCP를 유지한다.
    return $false
}

# ── Header ──
Write-Host ""
Write-Host "WEPPY Installer" -ForegroundColor White -BackgroundColor DarkCyan
Write-Host "AI-powered Roblox Studio integration" -ForegroundColor DarkGray
Write-Host ("=" * 40)

# ── Node.js check ──
try {
    $nodeVersion = (node -v) -replace 'v', ''
    $majorVersion = [int]($nodeVersion.Split('.')[0])
    if ($majorVersion -lt 22) {
        Abort-Install "Node.js 22 or higher required (current: v$nodeVersion). Upgrade: https://nodejs.org"
    }
    Write-Ok "Node.js v$nodeVersion detected"
}
catch {
    Abort-Install "Node.js is not installed. Install Node.js 22+: https://nodejs.org"
}

# 호환 최소 버전과 별도로 보안 업데이트를 권장하며 설치는 계속한다.
$nodeSecurityAdvisory = @'
const match = /^v?(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)$/.exec(process.version);
const minimums = { 22: [23, 4], 24: [22, 1], 26: [12, 1] };
let patched = false;
if (match) {
  const major = Number(match[1]);
  const minor = Number(match[2]);
  const patch = Number(match[3]);
  const minimum = minimums[major];
  if (minimum && [major, minor, patch].every(Number.isSafeInteger)) {
    patched = minor > minimum[0] || (minor === minimum[0] && patch >= minimum[1]);
  }
}
if (patched === false) {
  console.log('[WEPPY] Node.js ' + process.version + ' needs a security update or is not a verified supported release. For the October 2026 eMudhra certificate incident, use a patched supported Node.js release: 22.23.4+ (22.x), 24.22.1+ (24.x), or 26.12.1+ (26.x). Updating WEPPY MCP does not update Node.js. Update Node.js manually, then restart running WEPPY MCP processes and your AI app. Download: https://nodejs.org/en/download Security notice: https://nodejs.org/en/blog/vulnerability/october-2026-security-releases');
}
'@ | node --input-type=commonjs

if ($nodeSecurityAdvisory) { Write-Warn $nodeSecurityAdvisory }

# ═══════════════════════════════════
# [1/3] Setup — Roblox Studio Plugin
# ═══════════════════════════════════
Write-Step "1/3" "Setup WEPPY Roblox Studio Plugin"

if (Confirm-Action "  Run npx -y @weppy/roblox-mcp@latest --setup?") {
    try {
        $npmCommandPath = Resolve-NpmCommand
        $npmDir = Split-Path $npmCommandPath -Parent
        $npxPath = Join-Path $npmDir "npx.cmd"
        if (-not (Test-Path $npxPath)) {
            $npxPath = "npx"
        }
        $setupWorkingDir = Join-Path ([System.IO.Path]::GetTempPath()) ("weppy-setup-" + [System.Guid]::NewGuid().ToString("N"))
        $previousLocation = Get-Location

        try {
            New-Item -ItemType Directory -Path $setupWorkingDir -Force | Out-Null
            Set-Location $setupWorkingDir
            # Isolate stdin with an empty pipe so the stdio MCP server does not inherit
            # the interactive pwsh terminal stdin (which would cause it to hang under irm|iex).
            # The @latest tag forces npx to resolve from the registry instead of
            # reusing an older version pinned in the npm cache.
            $null | & $npxPath -y "@weppy/roblox-mcp@latest" --setup
            if ($LASTEXITCODE -ne 0) {
                Write-Warn "Setup encountered a warning (non-blocking)"
            } else {
                Write-Ok "Setup complete"
            }
        }
        finally {
            Set-Location $previousLocation
            Remove-Item $setupWorkingDir -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
    catch {
        Write-Warn "Setup encountered a warning: $_"
    }
}
else {
    Write-Warn "Setup skipped"
}

# ═══════════════════════════════════
# [2/3] Register MCP with AI apps
# ═══════════════════════════════════
Write-Step "2/3" "Register MCP with AI apps"
Write-Host "  Automatic registration: Claude Code, Claude Desktop, Grok Build (Cursor), Grok CLI, Codex CLI/App, Gemini CLI, Antigravity / Antigravity IDE, Antigravity CLI"

$detectedNames = @()
$detectedTypes = @()
$registeredTypes = @()
$antigravityRegistrationFailed = $false
$grokDisabled = $false
$grokFailed = $false
$notDetected = @()
$antigravitySharedConfig = Join-Path $env:USERPROFILE '.gemini\config\mcp_config.json'
$antigravityLegacyCliConfig = Join-Path $env:USERPROFILE '.gemini\antigravity-cli\mcp_config.json'
$antigravityCliCommand = Resolve-OptionalCliCommand 'agy'
$antigravityConfigCandidates = @(
    (Join-Path $env:USERPROFILE '.gemini\config\mcp_config.json'),
    (Join-Path $env:USERPROFILE '.gemini\antigravity-ide\mcp_config.json'),
    (Join-Path $env:USERPROFILE '.gemini\antigravity\mcp_config.json')
)
$antigravityDirCandidates = @(
    (Join-Path $env:USERPROFILE '.gemini\config'),
    (Join-Path $env:USERPROFILE '.gemini\antigravity-ide'),
    (Join-Path $env:USERPROFILE '.gemini\antigravity')
)

$claudeProjectConfig = Join-Path (Get-Location).Path '.mcp.json'
$claudeGlobalConfig = Join-Path $env:USERPROFILE '.claude\mcp.json'
$claudeCodeCliCommand = Resolve-OptionalCliCommand 'claude'

# Read Claude scopes directly so detection does not start unrelated MCPs.
$claudeUserConfig = Join-Path $env:USERPROFILE '.claude.json'
Invoke-WeppyConfig check-claude $claudeUserConfig 2>$null
$claudeCodeConfigured = ($LASTEXITCODE -eq 0) `
    -or (Test-McpJsonConfigured $claudeProjectConfig) `
    -or (Test-McpJsonConfigured $claudeGlobalConfig)

Invoke-WeppyConfig exists-claude $claudeUserConfig 2>$null
$claudeEntryExists = $LASTEXITCODE -eq 0
if ($claudeCodeConfigured) {
    $detectedNames += 'Claude Code (configured)'
    $detectedTypes += 'claude-code'
}
elseif ($claudeCodeCliCommand -or $claudeEntryExists -or (Test-McpJsonEntry $claudeProjectConfig) -or (Test-McpJsonEntry $claudeGlobalConfig)) {
    $detectedNames += 'Claude Code (CLI)'
    $detectedTypes += 'claude-code'
}
else {
    $notDetected += 'Claude Code (not found)'
}

# Claude Desktop
$claudeDesktopConfig = Join-Path $env:APPDATA "Claude\claude_desktop_config.json"
if (Test-Path $claudeDesktopConfig) {
    $detectedNames += "Claude Desktop"
    $detectedTypes += "claude-desktop"
}
else {
    $notDetected += "Claude Desktop (config not found)"
}

# Grok Build Desktop and Cursor share one global MCP file.
$cursorConfig = Join-Path $env:USERPROFILE '.cursor\mcp.json'
$desktopInstalled = (Test-Path -LiteralPath $cursorConfig) -or (Resolve-OptionalCliCommand 'cursor') -or (Resolve-OptionalCliCommand 'grok-build')
foreach ($root in @($env:LOCALAPPDATA, $env:ProgramFiles)) {
    if (-not $root) { continue }
    foreach ($app in @('Grok Build', 'Cursor')) {
        if ((Test-Path -LiteralPath (Join-Path $root "Programs\$app\$app.exe")) -or (Test-Path -LiteralPath (Join-Path $root "$app\$app.exe"))) {
            $desktopInstalled = $true
        }
    }
}
if ($desktopInstalled) {
    $detectedNames += "Grok Build (Cursor)"
    $detectedTypes += "cursor"
}
else {
    $notDetected += "Grok Build (Cursor) (not found)"
}

$codexConfig = if ($env:CODEX_HOME) { Join-Path $env:CODEX_HOME 'config.toml' } else { Join-Path $env:USERPROFILE '.codex\config.toml' }
$codexConfigured = Test-CodexConfigConfigured $codexConfig
$codexCliCommand = Resolve-OptionalCliCommand 'codex'

if ($codexConfigured) {
    $detectedNames += 'Codex CLI/App (configured)'
    $detectedTypes += 'codex-cli'
}
elseif ($codexCliCommand) {
    $detectedNames += 'Codex CLI/App'
    $detectedTypes += 'codex-cli'
}
elseif (Test-Path $codexConfig) {
    $detectedNames += 'Codex CLI/App (config)'
    $detectedTypes += 'codex-cli'
}
else {
    $notDetected += 'Codex CLI/App (not found)'
}

# Gemini CLI
$geminiConfig = Join-Path $env:USERPROFILE '.gemini\settings.json'
$geminiConfigured = Test-McpJsonConfigured $geminiConfig
$geminiCliCommand = Resolve-OptionalCliCommand 'gemini'

if ($geminiConfigured) {
    $detectedNames += 'Gemini CLI (configured)'
    $detectedTypes += "gemini-cli"
}
elseif ($geminiCliCommand -or (Test-McpJsonEntry $geminiConfig)) {
    $detectedNames += "Gemini CLI"
    $detectedTypes += "gemini-cli"
}
else {
    $notDetected += "Gemini CLI (not found)"
}

# Antigravity / Antigravity IDE
$antigravityDetected = Test-AntigravityIdeSurface $antigravityCliCommand
$antigravityConfigured = $antigravityDetected -and (Test-AntigravityMcpRegistrationComplete $antigravityConfigCandidates)

if ($antigravityConfigured) {
    $detectedNames += 'Antigravity / Antigravity IDE (configured)'
    $detectedTypes += 'antigravity'
}
elseif ($antigravityDetected) {
    $detectedNames += 'Antigravity / Antigravity IDE'
    $detectedTypes += 'antigravity'
}
else {
    $notDetected += 'Antigravity / Antigravity IDE (not found)'
}

# Antigravity CLI
if (Test-AntigravityMcpConfigured $antigravityLegacyCliConfig) {
    $detectedNames += 'Antigravity CLI (configured)'
    $detectedTypes += 'antigravity-cli'
}
elseif ((Test-Path $antigravityLegacyCliConfig) -or (Test-Path (Join-Path $env:USERPROFILE '.gemini\antigravity-cli')) -or $antigravityCliCommand) {
    $detectedNames += 'Antigravity CLI'
    $detectedTypes += 'antigravity-cli'
}
else {
    $notDetected += 'Antigravity CLI (not found)'
}

# Keep the existing app numbers stable by appending the CLI last.
$grokHomeDir = if ($env:GROK_HOME) { $env:GROK_HOME } else { Join-Path $env:USERPROFILE '.grok' }
$grokConfig = Join-Path $grokHomeDir 'config.toml'
$grokCommand = Resolve-OptionalCliCommand 'grok'
$grokLocalCommand = Join-Path $grokHomeDir 'bin\grok.exe'
if (-not $grokCommand -and (Test-Path -LiteralPath $grokLocalCommand)) {
    $grokCommand = $grokLocalCommand
}
if ((Test-Path -LiteralPath $grokConfig) -or $grokCommand) {
    $detectedNames += 'Grok CLI'
    $detectedTypes += 'grok-cli'
}
else {
    $notDetected += 'Grok CLI (not found)'
}

if ($detectedNames.Count -eq 0) {
    Write-Warn "No AI apps detected"
    Write-Info "Register MCP server manually: npx -y @weppy/roblox-mcp@latest"
}
else {
    Write-Host ""
    Write-Host "  Detected:" -ForegroundColor White
    for ($i = 0; $i -lt $detectedNames.Count; $i++) {
        Write-Host "    $($i + 1). $($detectedNames[$i])" -ForegroundColor Green
    }

    if ($notDetected.Count -gt 0) {
        Write-Host ""
        Write-Host "  Not detected:" -ForegroundColor DarkGray
        foreach ($item in $notDetected) {
            Write-Host "    - $item" -ForegroundColor DarkGray
        }
    }

    Write-Host ""
    if ($env:CI -eq 'true') {
        Write-Host "  Select apps to register (comma-separated, 'a' for all, 'n' to skip): a"
        $selection = 'a'
    } else {
        $selection = Read-Host "  Select apps to register (comma-separated, 'a' for all, 'n' to skip)"
    }
    if ([string]::IsNullOrWhiteSpace($selection)) { $selection = "n" }

    $selectedIndices = @()
    switch -Regex ($selection) {
        '^[Nn]$' { Write-Warn "MCP registration skipped" }
        '^[Aa]$' { $selectedIndices = 0..($detectedNames.Count - 1) }
        default {
            foreach ($part in ($selection -split ',')) {
                $part = $part.Trim()
                if ($part -match '^\d+$') {
                    $idx = [int]$part - 1
                    if ($idx -ge 0 -and $idx -lt $detectedNames.Count) {
                        $selectedIndices += $idx
                    }
                }
            }
        }
    }

    $grokCliSelected = $false
    foreach ($idx in $selectedIndices) {
        $appType = $detectedTypes[$idx]
        $appName = $detectedNames[$idx]

        try {
            switch ($appType) {
                "claude-code" {
                    Invoke-WeppyConfig claude $claudeUserConfig
                    $claudeUpdated = $LASTEXITCODE -eq 0
                    if (-not $claudeUpdated -and $LASTEXITCODE -ne 3) { throw 'Claude config update failed' }
                    if (Test-McpJsonEntry $claudeProjectConfig) {
                        Add-McpToConfig $claudeProjectConfig
                        $claudeUpdated = $true
                    }
                    if (Test-McpJsonEntry $claudeGlobalConfig) {
                        Add-McpToConfig $claudeGlobalConfig
                        $claudeUpdated = $true
                    }
                    if (-not $claudeUpdated) {
                        if ($claudeCodeCliCommand) {
                            & $claudeCodeCliCommand mcp add weppy-roblox-mcp -- npx -y "@weppy/roblox-mcp@latest"
                            if ($LASTEXITCODE -ne 0) { throw 'Claude CLI registration failed' }
                        } else {
                            Add-McpToConfig $claudeGlobalConfig
                        }
                    }
                    $registeredTypes += $appType
                    Write-Ok "Updated: $appName"
                }
                "claude-desktop" {
                    Add-McpToConfig $claudeDesktopConfig
                    $registeredTypes += $appType
                    Write-Ok "Updated: $appName"
                }
                "grok-cli" { $grokCliSelected = $true }
                "cursor" {
                    Invoke-WeppyConfig cursor $cursorConfig
                    if ($LASTEXITCODE -eq 4) {
                        $grokDisabled = $true
                        Write-Warn "${appName}: WEPPY remains disabled in mcp.json."
                    } elseif ($LASTEXITCODE -ne 0) {
                        throw 'Grok Build config update failed'
                    } else {
                        $registeredTypes += $appType
                        Write-Ok "Updated: $appName"
                    }
                }
                "codex-cli" {
                    Set-CodexMcpConfig $codexConfig
                    $registeredTypes += $appType
                    Write-Ok "Updated: $appName"
                }
                "gemini-cli" {
                    Add-McpToConfig $geminiConfig
                    $registeredTypes += $appType
                    Write-Ok "Updated: $appName"
                }
                "antigravity" {
                    Migrate-LegacyAntigravityEntry $antigravitySharedConfig $antigravityLegacyCliConfig
                    $registeredTypes += $appType
                    Write-Ok "Updated: $appName"
                }
                "antigravity-cli" {
                    Migrate-LegacyAntigravityEntry $antigravitySharedConfig $antigravityLegacyCliConfig
                    $registeredTypes += $appType
                    Write-Ok "Updated: $appName"
                }
            }
        }
        catch {
            if ($appType -in @('antigravity', 'antigravity-cli')) {
                Write-AntigravityStatus 'failed' "Cannot register $appName in the shared MCP config"
                $antigravityRegistrationFailed = $true
            } else {
                if ($appType -eq 'cursor') { $grokFailed = $true }
                Write-Fail "Failed: $appName ($_)"
            }
        }
    }
    # Resolve Grok after all selected sources, even for a reversed selection.
    if ($grokCliSelected) {
        Invoke-WeppyConfig grok-prepare $grokConfig $env:USERPROFILE
        if ($LASTEXITCODE -eq 3) {
            # Only a fresh user profile can go through the CLI without risking existing options.
            if ($grokCommand) {
                try {
                    $null | & $grokCommand mcp add weppy-roblox-mcp -- npx -y "@weppy/roblox-mcp@latest"
                }
                catch { Write-Warn "Checking Grok CLI config directly" }
            }
            Invoke-WeppyConfig grok $grokConfig $env:USERPROFILE
        }
        if ($LASTEXITCODE -eq 4) {
            $grokDisabled = $true
            Write-Warn 'Grok CLI: WEPPY remains disabled. Check grok inspect.'
        } elseif ($LASTEXITCODE -ne 0) {
            $grokFailed = $true
            Write-Fail 'Grok CLI registration failed'
        } else {
            $registeredTypes += 'grok-cli'
            Write-Ok 'Grok CLI registration checked. Run grok inspect to verify the active source.'
        }
    }
}

# ═══════════════════════════════════
# [3/3] Setup WEPPY AI Agent Plugin
# ═══════════════════════════════════
if ($antigravityRegistrationFailed) { Abort-Install 'Antigravity MCP registration failed' }
Write-Step "3/3" "Setup WEPPY AI Agent Plugin"

if ($env:WEPPY_SKIP_AI_AGENT_PLUGIN -eq '1') {
    Write-Warn "WEPPY AI Agent Plugin setup skipped (WEPPY_SKIP_AI_AGENT_PLUGIN=1)"
}
else {
    $aiAgentPluginAny = $false

    if ($claudeCodeCliCommand -and $registeredTypes -contains 'claude-code') {
        $aiAgentPluginAny = $true
        $claudeMarketplaceStderr = Join-Path ([System.IO.Path]::GetTempPath()) ("weppy-claude-plugin-marketplace-{0}.err" -f ([System.Guid]::NewGuid().ToString("N")))
        $claudeMarketplaceExit = Invoke-AiAgentPluginCommand $claudeCodeCliCommand @('plugin', 'marketplace', 'add', 'hope1026/weppy-roblox-mcp', '--scope', 'user') $claudeMarketplaceStderr

        if ($claudeMarketplaceExit -eq 0 -or (Test-AiAgentPluginAlreadyReady $claudeMarketplaceStderr)) {
            Write-Ok "Claude Code marketplace ready"

            $claudePluginStderr = Join-Path ([System.IO.Path]::GetTempPath()) ("weppy-claude-plugin-install-{0}.err" -f ([System.Guid]::NewGuid().ToString("N")))
            $claudePluginExit = Invoke-AiAgentPluginCommand $claudeCodeCliCommand @('plugin', 'install', 'weppy-roblox-ai-toolkit@hope1026-roblox-mcp', '--scope', 'user') $claudePluginStderr

            if ($claudePluginExit -eq 0 -or (Test-AiAgentPluginAlreadyReady $claudePluginStderr)) {
                Write-Ok "WEPPY AI Agent Plugin for Claude Code ready"
            }
            else {
                Write-Warn "WEPPY AI Agent Plugin install for Claude Code skipped or failed (non-blocking)"
                Write-AiAgentPluginStderr $claudePluginStderr
            }
            Remove-Item $claudePluginStderr -ErrorAction SilentlyContinue
        }
        else {
            Write-Warn "Claude Code marketplace setup skipped or failed (non-blocking)"
            Write-AiAgentPluginStderr $claudeMarketplaceStderr
        }
        Remove-Item $claudeMarketplaceStderr -ErrorAction SilentlyContinue
    }
    else {
        Write-Warn "WEPPY AI Agent Plugin for Claude Code skipped (app not registered or claude CLI not found)"
    }

    if ($registeredTypes -contains 'codex-cli') {
        $aiAgentPluginAny = $true
        Install-CodexPlugin $codexCliCommand $codexConfig
    }

    $antigravitySelected = $registeredTypes -contains 'antigravity'
    $antigravityCliSelected = $registeredTypes -contains 'antigravity-cli'
    $antigravityMode = if ($antigravityCliSelected -and $detectedTypes -notcontains 'antigravity') { 'native-only' } else { 'hybrid' }
    if ($antigravitySelected -or $antigravityCliSelected) {
        $aiAgentPluginAny = $true
        try {
            Migrate-LegacyAntigravityEntry $antigravitySharedConfig $antigravityLegacyCliConfig
            if (-not $antigravityCliCommand) {
                if (-not (Enable-AntigravityFallback $antigravitySharedConfig 'Antigravity CLI is required to install the WEPPY AI Agent Plugin. Install it from https://antigravity.google/docs/cli-install')) {
                    Abort-Install 'WEPPY AI Agent Plugin for Antigravity and MCP setup failed'
                }
            }
            else {
                $antigravityPluginSource = Get-AntigravityPluginSource
                if (Install-AntigravityCliPlugin $antigravityPluginSource $antigravityCliCommand $antigravitySharedConfig $antigravityMode) {
                    Write-AntigravityResult $script:AntigravityPluginPreState 'WEPPY AI Agent Plugin installed for Windows Antigravity; restart and verify skills and MCP'
                    if ($antigravitySelected) {
                        Add-AntigravityMcpConfig $antigravitySharedConfig
                        Write-AntigravityStatus 'fallback' 'WEPPY AI Agent Plugin discovery in Windows Antigravity IDE is unverified; MCP fallback preserved'
                    }
                }
                else {
                    if (-not (Enable-AntigravityFallback $antigravitySharedConfig 'WEPPY AI Agent Plugin replacement through Antigravity CLI failed; previous AI agent plugin or MCP fallback preserved' $true)) {
                        Abort-Install 'WEPPY AI Agent Plugin for Antigravity and MCP setup failed'
                    }
                }
            }
        }
        catch {
            if (-not (Enable-AntigravityFallback $antigravitySharedConfig "WEPPY AI Agent Plugin source could not be prepared for Antigravity; MCP fallback preserved ($_)")) {
                throw
            }
        }
        finally {
            if ($script:AntigravityPluginSourceTemp) {
                Remove-Item $script:AntigravityPluginSourceTemp -Recurse -Force -ErrorAction SilentlyContinue
                $script:AntigravityPluginSourceTemp = $null
            }
        }
    }

    if (-not $aiAgentPluginAny) {
        Write-Info "WEPPY AI Agent Plugin can be installed later from Claude Code, Codex, or Antigravity"
    }
}

# ═══════════════════════════════════
# Installation summary
# ═══════════════════════════════════
Write-Host ""
Write-Host ("=" * 40)
if ($grokFailed) { Abort-Install 'Grok registration failed' }
if ($grokDisabled) {
    Write-Warn 'Installation finished with disabled Grok entries.'
} else {
    Write-Host "Installation complete!" -ForegroundColor Green
}
Write-Host ""
Write-Host "  Next steps:"
Write-Host "  1. Restart Roblox Studio"
Write-Host "  2. Look for the WEPPY button in the Plugins tab"
Write-Host "  3. Click Connect and start building with AI!"
Write-Host ""
Write-Host "  Auto registration: Claude Code, Claude Desktop, Grok Build (Cursor), Grok CLI, Codex CLI/App, Gemini CLI, Antigravity / Antigravity IDE, Antigravity CLI"
Write-Host ""
Write-Host "  WEPPY AI Agent Plugin: Claude Code installs automatically; Antigravity installs only when Antigravity CLI is available; Codex automatic setup requires a CLI with plugin list and plugin add."
Write-Host ""
if ($registeredTypes -contains 'cursor') { Write-Info 'Optional Grok Build skills: https://weppyai.com/en/docs/agents/cursor/' }
if ($registeredTypes -contains 'grok-cli') { Write-Info 'Optional Grok CLI skills: https://weppyai.com/en/docs/agents/grok-cli/' }
Write-Host "  Docs: https://weppyai.com/en/install" -ForegroundColor DarkGray
Write-Host ""

Stop-InstallTranscript
