#!/usr/bin/env bash
#
# WEPPY — One-line install script (macOS/Linux)
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/hope1026/weppy-roblox-mcp/main/install.sh | bash
#
# Interactive 3 steps:
#   [1/3] Setup — install WEPPY Roblox Studio Plugin via npx
#   [2/3] Register MCP with AI apps (user selection)
#   [3/3] Setup WEPPY AI Agent Plugin for Claude Code / Codex / Antigravity (best effort)
#

set -euo pipefail

# ── Color definitions ──
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
DIM='\033[2m'
BOLD='\033[1m'
NC='\033[0m'

INSTALL_LOG_FILE="$(mktemp "${TMPDIR:-/tmp}/weppy-install-XXXXXX.log" 2>/dev/null || true)"
if [ -z "${INSTALL_LOG_FILE:-}" ]; then
  INSTALL_LOG_FILE="${HOME}/weppy-install-error.log"
  : > "$INSTALL_LOG_FILE"
fi

if command -v tee >/dev/null 2>&1; then
  exec > >(tee -a "$INSTALL_LOG_FILE") 2>&1
fi

# ── Utilities ──
# shellcheck disable=SC2059
info()    { printf "${BLUE}[INFO]${NC} %s\n" "$1"; }
# shellcheck disable=SC2059
success() { printf "${GREEN}  ✓${NC} %s\n" "$1"; }
# shellcheck disable=SC2059
warn()    { printf "${YELLOW}  ⚠${NC} %s\n" "$1"; }
# shellcheck disable=SC2059
fail()    { printf "${RED}  ✗${NC} %s\n" "$1"; }
# shellcheck disable=SC2059
step()    { printf "\n${BOLD}${CYAN}[%s]${NC} ${BOLD}%s${NC}\n" "$1" "$2"; }

ANTIGRAVITY_CLI_REQUIRED_MESSAGE='Antigravity CLI is required to install the WEPPY AI Agent Plugin'

report_antigravity_status() {
  local status="$1"
  local message="$2"

  case "$status" in
    installed|updated|reinstalled|repaired) success "$status: $message" ;;
    fallback) warn "$status: $message" ;;
    failed) fail "$status: $message" ;;
    skipped) info "$status: $message" ;;
    *) fail "failed: unknown Antigravity installer status: $status"; return 1 ;;
  esac
}

pause_on_failure_if_interactive() {
  if [ -t 1 ] && [ -r /dev/tty ]; then
    printf "\nPress Enter to exit..." >/dev/tty
    read -r _ </dev/tty || true
  fi
}

handle_install_error() {
  local exit_code=$?
  local line_no="$1"
  local failed_command="$2"

  trap - ERR

  printf "\n${RED}Installation failed.${NC}\n"
  printf "  Command: %s\n" "$failed_command"
  printf "  Line   : %s\n" "$line_no"
  printf "  Log    : %s\n" "$INSTALL_LOG_FILE"

  pause_on_failure_if_interactive
  exit "$exit_code"
}

trap 'handle_install_error "${LINENO}" "$BASH_COMMAND"' ERR

# Y/n prompt (default Y)
confirm() {
  local prompt="$1"
  local reply
  if [ "${CI:-}" = "true" ]; then
    printf "%s (Y/n): Y\n" "$prompt"
    return 0
  fi
  printf "%s (Y/n): " "$prompt"
  read -r reply </dev/tty
  reply="${reply:-Y}"
  case "$reply" in
    [Yy]*) return 0 ;;
    *) return 1 ;;
  esac
}

# Keep this standalone Node helper identical in install.ps1 and install.sh.
weppy_config() {
  node --input-type=commonjs - "$@" <<'NODE'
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
NODE
}

add_mcp_to_config() {
  weppy_config json "$1"
}

is_json_mcp_configured() {
  [ -f "$1" ] && weppy_config check-json "$1" >/dev/null 2>&1
}

has_json_mcp_entry() {
  [ -f "$1" ] && weppy_config exists "$1" >/dev/null 2>&1
}

add_antigravity_mcp_config() {
  weppy_config antigravity "$1"
}

is_antigravity_mcp_configured() {
  [ -f "$1" ] && weppy_config check-antigravity "$1" >/dev/null 2>&1
}

is_antigravity_mcp_registration_complete() {
  local config_path
  local found_existing=0

  for config_path in "${ANTIGRAVITY_CONFIG_CANDIDATES[@]}"; do
    if [ -f "$config_path" ]; then
      found_existing=1
      is_antigravity_mcp_configured "$config_path" || return 1
    fi
  done

  [ "$found_existing" -eq 1 ]
}

has_any_antigravity_config_candidate() {
  local candidate_path

  for candidate_path in "${ANTIGRAVITY_CONFIG_CANDIDATES[@]}"; do
    [ -f "$candidate_path" ] && return 0
  done

  for candidate_path in "${ANTIGRAVITY_DIR_CANDIDATES[@]}"; do
    [ -d "$candidate_path" ] && return 0
  done

  return 1
}

has_antigravity_ide_surface() {
  local candidate_path

  if [ "${WEPPY_ANTIGRAVITY_IDE_PRESENT:-}" = "1" ]; then
    return 0
  fi
  if [ "${WEPPY_ANTIGRAVITY_IDE_PRESENT:-}" = "0" ]; then
    return 1
  fi

  if [ -d "/Applications/Antigravity.app" ] || [ -d "$HOME/Applications/Antigravity.app" ]; then
    return 0
  fi

  for candidate_path in \
    "$HOME/.gemini/antigravity-ide/mcp_config.json" \
    "$HOME/.gemini/antigravity/mcp_config.json" \
    "$HOME/.gemini/antigravity-ide" \
    "$HOME/.gemini/antigravity"; do
    [ -e "$candidate_path" ] && return 0
  done

  if [ -z "${ANTIGRAVITY_CLI_COMMAND:-}" ] \
    && { [ -f "$HOME/.gemini/config/mcp_config.json" ] || [ -d "$HOME/.gemini/config" ]; }; then
    return 0
  fi

  return 1
}

add_antigravity_mcp_configs() {
  migrate_legacy_antigravity_entry "$ANTIGRAVITY_SHARED_CONFIG" "$ANTIGRAVITY_LEGACY_CLI_CONFIG"
}

is_codex_config_configured() {
  [ -f "$1" ] && weppy_config check-codex "$1" >/dev/null 2>&1
}

set_codex_mcp_config() {
  weppy_config codex "$1"
}

resolve_optional_cli_command() {
  local command_name="$1"
  local npm_prefix=""

  if command -v "$command_name" >/dev/null 2>&1; then
    command -v "$command_name"
    return 0
  fi

  npm_prefix=$(npm prefix -g 2>/dev/null || true)
  if [ -n "$npm_prefix" ] && [ -x "$npm_prefix/bin/$command_name" ]; then
    printf "%s\n" "$npm_prefix/bin/$command_name"
    return 0
  fi

  return 1
}

is_already_ai_agent_plugin_result() {
  local stderr_file="$1"
  [ -f "$stderr_file" ] || return 1
  grep -Eqi "already|exists|installed|duplicate" "$stderr_file"
}

ANTIGRAVITY_PLUGIN_SOURCE_PATH=""
ANTIGRAVITY_PLUGIN_SOURCE_TEMP=""
ANTIGRAVITY_PLUGIN_RELEASE_TAG=""
ANTIGRAVITY_NATIVE_VIEW_PATH=""
ANTIGRAVITY_IDE_VIEW_PATH=""
ANTIGRAVITY_PLUGIN_PRE_STATE="absent"

prepare_antigravity_plugin_source() {
  local tmp archive marker release_json release_tag

  if [ -n "${WEPPY_ANTIGRAVITY_PLUGIN_SOURCE:-}" ]; then
    [ -f "$WEPPY_ANTIGRAVITY_PLUGIN_SOURCE/mcp_config.json" ] || return 1
    antigravity_view_healthy "$WEPPY_ANTIGRAVITY_PLUGIN_SOURCE" || return 1
    ANTIGRAVITY_PLUGIN_SOURCE_PATH="$WEPPY_ANTIGRAVITY_PLUGIN_SOURCE"
    return 0
  fi

  tmp=$(mktemp -d "${TMPDIR:-/tmp}/weppy-antigravity-plugin-XXXXXX") || return 1
  archive="$tmp/repo.tar.gz"
  release_json=$(curl -fsSL "https://api.github.com/repos/hope1026/weppy-roblox-mcp/releases/latest") || {
    rm -rf "$tmp"
    return 1
  }
  release_tag=$(printf '%s' "$release_json" | node -e "let source='';process.stdin.on('data',chunk=>source+=chunk).on('end',()=>{const tag=JSON.parse(source).tag_name;if(!tag)process.exit(1);process.stdout.write(tag)})") || {
    rm -rf "$tmp"
    return 1
  }
  curl -fsSL "https://codeload.github.com/hope1026/weppy-roblox-mcp/tar.gz/refs/tags/$release_tag" -o "$archive" || {
    rm -rf "$tmp"
    return 1
  }
  tar -xzf "$archive" -C "$tmp" || {
    rm -rf "$tmp"
    return 1
  }
  marker=$(find "$tmp" -path '*/plugins/weppy-roblox-mcp/plugin.json' -print -quit)
  [ -n "$marker" ] || {
    rm -rf "$tmp"
    return 1
  }
  ANTIGRAVITY_PLUGIN_SOURCE_PATH=$(dirname "$marker")
  ANTIGRAVITY_PLUGIN_SOURCE_TEMP="$tmp"
  ANTIGRAVITY_PLUGIN_RELEASE_TAG="$release_tag"
}

antigravity_view_healthy() {
  local root="$1"
  local mode="${2:-current}" file skill
  local inventory="$root/required-skill-files.txt"

  [ -f "$root/plugin.json" ] || return 1
  if [ -s "$inventory" ]; then
    while IFS= read -r file || [ -n "$file" ]; do
      file="${file%$'\r'}"
      case "$file" in
        *..*|*\\*) return 1 ;;
        skills/*) ;;
        *) return 1 ;;
      esac
      [ -f "$root/$file" ] && [ -s "$root/$file" ] || return 1
    done < "$inventory"
    return 0
  fi
  # 목록 도입 전의 여섯 스킬 설치는 교체 전 상태를 판정할 때만 인정한다.
  [ "$mode" = installed ] && [ ! -e "$inventory" ] && [ ! -e "$root/skills/weppy-roblox-project-guide" ] || return 1
  for skill in weppy-roblox-mcp-guide weppy-roblox-sync-guide weppy-roblox-assets-guide weppy-roblox-environment-guide weppy-roblox-game-feel-guide weppy-roblox-game-presentation-guide; do
    [ -s "$root/skills/$skill/SKILL.md" ] || return 1
  done
}

antigravity_tree_digest() {
  local root="$1"

  ANTIGRAVITY_DIGEST_ROOT="$root" node --input-type=commonjs <<'NODE'
const crypto = require('crypto');
const fs = require('fs');
const path = require('path');

const root = process.env.ANTIGRAVITY_DIGEST_ROOT;
const files = [];

function visit(relativeDir) {
  const absoluteDir = path.join(root, relativeDir);
  for (const entry of fs.readdirSync(absoluteDir, { withFileTypes: true })) {
    const relativePath = path.join(relativeDir, entry.name);
    if (entry.isDirectory()) visit(relativePath);
    if (entry.isFile()) files.push(relativePath.split(path.sep).join('/'));
  }
}

visit('');
const digest = crypto.createHash('sha256');
for (const relativePath of files.sort()) {
  digest.update(relativePath);
  digest.update('\0');
  digest.update(fs.readFileSync(path.join(root, relativePath)));
  digest.update('\0');
}
process.stdout.write(digest.digest('hex'));
NODE
}

classify_antigravity_pre_state() {
  local staged_cli="$1"
  local cli_target="$2"
  local staged_ide="$3"
  local ide_target="$4"
  local require_ide="$5"
  local seen=false missing=false damaged=false outdated=false

  if [ -e "$cli_target" ]; then
    seen=true
    if ! antigravity_view_healthy "$cli_target" installed; then
      damaged=true
    elif [ "$(antigravity_tree_digest "$cli_target")" != "$(antigravity_tree_digest "$staged_cli")" ]; then
      outdated=true
    fi
  else
    missing=true
  fi

  if [ "$require_ide" = true ]; then
    if [ -e "$ide_target" ]; then
      seen=true
      if ! antigravity_view_healthy "$ide_target" installed; then
        damaged=true
      elif [ "$(antigravity_tree_digest "$ide_target")" != "$(antigravity_tree_digest "$staged_ide")" ]; then
        outdated=true
      fi
    else
      missing=true
    fi
  fi

  if [ "$damaged" = true ] || { [ "$seen" = true ] && [ "$missing" = true ]; }; then
    printf 'damaged'
  elif [ "$seen" = false ]; then
    printf 'absent'
  elif [ "$outdated" = true ]; then
    printf 'outdated'
  else
    printf 'current'
  fi
}

stage_antigravity_native_view() {
  local source="$1" native_view
  native_view=$(mktemp -d "${TMPDIR:-/tmp}/weppy-antigravity-native-XXXXXX") || return 1
  cp -R "$source/." "$native_view/" || {
    rm -rf "$native_view"
    return 1
  }
  # agy 1.0.0은 이 manifest가 있으면 Claude import로 오분류한다.
  rm -rf "$native_view/.claude-plugin"
  antigravity_view_healthy "$native_view" && [ -f "$native_view/mcp_config.json" ] || {
    rm -rf "$native_view"
    return 1
  }
  ANTIGRAVITY_NATIVE_VIEW_PATH="$native_view"
}

stage_antigravity_skill_only_view() {
  stage_antigravity_native_view "$1" || return 1
  rm -f "$ANTIGRAVITY_NATIVE_VIEW_PATH/mcp_config.json"
}

stage_antigravity_ide_view() {
  local source="$1"
  local staged

  staged=$(mktemp -d "${TMPDIR:-/tmp}/weppy-antigravity-ide-XXXXXX") || return 1
  cp -R "$source/." "$staged/" || {
    rm -rf "$staged"
    return 1
  }
  rm -rf "$staged/.claude-plugin" "$staged/.codex-plugin"
  rm -f "$staged/.mcp.json" "$staged/mcp_config.json"
  antigravity_view_healthy "$staged" || {
    rm -rf "$staged"
    return 1
  }
  ANTIGRAVITY_IDE_VIEW_PATH="$staged"
}

ensure_weppy_antigravity_mcp_entry() {
  local config_path="$1"
  add_antigravity_mcp_config "$config_path"
}

remove_weppy_antigravity_mcp_entry() {
  weppy_config remove "$1"
}

migrate_legacy_antigravity_entry() {
  weppy_config antigravity "$1" "$2"
}

install_antigravity_cli_plugin() {
  local mode="${1:-native-only}"
  local cli_target="$HOME/.gemini/antigravity-cli/plugins/weppy-roblox-ai-toolkit"
  local cli_backup=""

  [ -n "${ANTIGRAVITY_CLI_COMMAND:-}" ] || return 1
  [ -n "$ANTIGRAVITY_NATIVE_VIEW_PATH" ] || return 1

  if [ -e "$cli_target" ]; then
    cli_backup="${cli_target}.weppy-backup-$(date +%Y%m%d%H%M%S)"
    mv "$cli_target" "$cli_backup" || return 1
  fi

  "$ANTIGRAVITY_CLI_COMMAND" plugin uninstall weppy-roblox-ai-toolkit >/dev/null 2>&1 || true
  if ! "$ANTIGRAVITY_CLI_COMMAND" plugin install "$ANTIGRAVITY_NATIVE_VIEW_PATH" >/dev/null 2>&1 \
    || ! "$ANTIGRAVITY_CLI_COMMAND" plugin list 2>/dev/null | grep -q 'weppy-roblox-ai-toolkit'; then
    "$ANTIGRAVITY_CLI_COMMAND" plugin uninstall weppy-roblox-ai-toolkit >/dev/null 2>&1 || true
    rm -rf "$cli_target"
    [ -n "$cli_backup" ] && mv "$cli_backup" "$cli_target"
    return 1
  fi

  if [ "$mode" = "native-only" ]; then
    remove_weppy_antigravity_mcp_entry "$ANTIGRAVITY_SHARED_CONFIG" || {
      "$ANTIGRAVITY_CLI_COMMAND" plugin uninstall weppy-roblox-ai-toolkit >/dev/null 2>&1 || true
      rm -rf "$cli_target"
      [ -n "$cli_backup" ] && mv "$cli_backup" "$cli_target"
      return 1
    }
  else
    ensure_weppy_antigravity_mcp_entry "$ANTIGRAVITY_SHARED_CONFIG" || {
      "$ANTIGRAVITY_CLI_COMMAND" plugin uninstall weppy-roblox-ai-toolkit >/dev/null 2>&1 || true
      rm -rf "$cli_target"
      [ -n "$cli_backup" ] && mv "$cli_backup" "$cli_target"
      return 1
    }
  fi

  [ -n "$cli_backup" ] && rm -rf "$cli_backup"
  rm -rf "$ANTIGRAVITY_NATIVE_VIEW_PATH"
  ANTIGRAVITY_NATIVE_VIEW_PATH=""
  return 0
}

publish_antigravity_ide_plugin() {
  local target="$HOME/.gemini/config/plugins/weppy-roblox-ai-toolkit"
  local staged="$ANTIGRAVITY_IDE_VIEW_PATH"
  local backup=""

  [ -n "$staged" ] || return 1
  antigravity_view_healthy "$staged" || return 1

  mkdir -p "$(dirname "$target")" || return 1
  if [ -e "$target" ]; then
    backup="${target}.weppy-backup-$(date +%Y%m%d%H%M%S)"
    mv "$target" "$backup" || return 1
  fi
  if ! mv "$staged" "$target"; then
    [ -n "$backup" ] && mv "$backup" "$target" || true
    return 1
  fi
  [ -n "$backup" ] && rm -rf "$backup"
  ANTIGRAVITY_IDE_VIEW_PATH=""
  return 0
}

report_antigravity_result() {
  local pre_state="$1"
  local message="${2:-WEPPY AI Agent Plugin for Antigravity}"

  case "$pre_state" in
    absent) report_antigravity_status installed "$message" ;;
    current) report_antigravity_status reinstalled "$message" ;;
    outdated) report_antigravity_status updated "$message" ;;
    damaged) report_antigravity_status repaired "$message" ;;
    *) report_antigravity_status failed "unknown Antigravity pre-state: $pre_state"; return 1 ;;
  esac
}

activate_antigravity_fallback() {
  local message="$1"
  local prefer_restored_plugin="${2:-false}"
  local cli_target="$HOME/.gemini/antigravity-cli/plugins/weppy-roblox-ai-toolkit"

  if [ "$prefer_restored_plugin" = true ]; then
    if antigravity_view_healthy "$cli_target" installed; then
      if [ -f "$cli_target/mcp_config.json" ]; then
        if remove_weppy_antigravity_mcp_entry "$ANTIGRAVITY_SHARED_CONFIG"; then
          report_antigravity_status fallback "$message"
          return 0
        fi
      fi
    fi
  fi

  if ensure_weppy_antigravity_mcp_entry "$ANTIGRAVITY_SHARED_CONFIG"; then
    report_antigravity_status fallback "$message"
    return 0
  fi

  report_antigravity_status failed "WEPPY AI Agent Plugin for Antigravity and the shared MCP fallback are unavailable"
  return 1
}

# ── Header ──
# shellcheck disable=SC2059
printf "\n${BOLD}WEPPY Installer${NC}\n"
# shellcheck disable=SC2059
printf "${DIM}AI-powered Roblox Studio integration${NC}\n"
printf "%s\n" "════════════════════════════════════"

# ── Node.js check ──
if ! command -v node &>/dev/null; then
  fail "Node.js is not installed"
  printf "  Install Node.js 22+: https://nodejs.org\n"
  exit 1
fi

NODE_VERSION=$(node -v | sed 's/v//' | cut -d. -f1)
if [ "$NODE_VERSION" -lt 22 ]; then
  fail "Node.js 22 or higher required (current: $(node -v))"
  printf "  Upgrade: https://nodejs.org\n"
  exit 1
fi
success "Node.js $(node -v) detected"

# 호환 최소 버전과 별도로 보안 업데이트를 권장하며 설치는 계속한다.
node <<'WEPPY_NODE_SECURITY_ADVISORY'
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
  console.error('[WEPPY] Node.js ' + process.version + ' needs a security update or is not a verified supported release. For the October 2026 eMudhra certificate incident, use a patched supported Node.js release: 22.23.4+ (22.x), 24.22.1+ (24.x), or 26.12.1+ (26.x). Updating WEPPY MCP does not update Node.js. Update Node.js manually, then restart running WEPPY MCP processes and your AI app. Download: https://nodejs.org/en/download Security notice: https://nodejs.org/en/blog/vulnerability/october-2026-security-releases');
}
WEPPY_NODE_SECURITY_ADVISORY

# ═══════════════════════════════════
# [1/3] Setup — Roblox Studio Plugin
# ═══════════════════════════════════
step "1/3" "Setup WEPPY Roblox Studio Plugin"

if confirm "  Run npx -y @weppy/roblox-mcp@latest --setup?"; then
  setup_tmp_dir=""
  if setup_tmp_dir=$(mktemp -d "${TMPDIR:-/tmp}/weppy-setup-XXXXXX" 2>/dev/null); then
    :
  elif setup_tmp_dir=$(mktemp -d 2>/dev/null); then
    :
  fi

  if [ -n "${setup_tmp_dir:-}" ] && [ -d "$setup_tmp_dir" ]; then
    # stdin을 /dev/null로 격리: curl|bash 파이프 모드에서 stdio MCP 서버가
    # bash의 남은 스크립트 바이트를 소비해버리는 문제를 방지한다
    # The @latest tag forces npx to resolve from the registry instead of
    # reusing an older version pinned in the npm cache.
    if (cd "$setup_tmp_dir" && npx -y "@weppy/roblox-mcp@latest" --setup </dev/null); then
      success "Setup complete"
    else
      warn "Setup encountered a warning (non-blocking)"
    fi

    rm -rf "$setup_tmp_dir"
  else
    warn "Setup encountered a warning (failed to create temp working directory)"
  fi
else
  warn "Setup skipped"
fi

# ═══════════════════════════════════
# [2/3] Register MCP with AI apps
# ═══════════════════════════════════
step "2/3" "Register MCP with AI apps"
printf "  Automatic registration: Claude Code, Claude Desktop, Grok Build (Cursor), Grok CLI, Codex CLI/App, Gemini CLI, Antigravity / Antigravity IDE, Antigravity CLI\n"

MCP_COMMAND='npx -y @weppy/roblox-mcp@latest'
ANTIGRAVITY_REGISTRATION_FAILED=false
GROK_DISABLED=false
GROK_FAILED=false
ANTIGRAVITY_SHARED_CONFIG="$HOME/.gemini/config/mcp_config.json"
ANTIGRAVITY_LEGACY_CLI_CONFIG="$HOME/.gemini/antigravity-cli/mcp_config.json"
ANTIGRAVITY_CLI_COMMAND="$(resolve_optional_cli_command agy 2>/dev/null || true)"
ANTIGRAVITY_CONFIG_CANDIDATES=(
  "$HOME/.gemini/config/mcp_config.json"
  "$HOME/.gemini/antigravity-ide/mcp_config.json"
  "$HOME/.gemini/antigravity/mcp_config.json"
)
ANTIGRAVITY_DIR_CANDIDATES=(
  "$HOME/.gemini/config"
  "$HOME/.gemini/antigravity-ide"
  "$HOME/.gemini/antigravity"
)

# AI app detection
declare -a DETECTED_NAMES=()
declare -a DETECTED_TYPES=()
declare -a REGISTERED_TYPES=()
declare -a NOT_DETECTED=()

# Claude Code
# Read Claude scopes directly so detection does not start unrelated MCPs.
CLAUDE_PROJECT_MCP_CONFIG="$PWD/.mcp.json"
CLAUDE_GLOBAL_MCP_CONFIG="$HOME/.claude/mcp.json"
CLAUDE_CLI_COMMAND="$(resolve_optional_cli_command claude 2>/dev/null || true)"

if weppy_config check-claude "$HOME/.claude.json" >/dev/null 2>&1 \
   || is_json_mcp_configured "$CLAUDE_PROJECT_MCP_CONFIG" \
   || is_json_mcp_configured "$CLAUDE_GLOBAL_MCP_CONFIG"; then
  DETECTED_NAMES+=("Claude Code (configured)")
  DETECTED_TYPES+=("claude-code")
elif [ -n "$CLAUDE_CLI_COMMAND" ] || weppy_config exists-claude "$HOME/.claude.json" >/dev/null 2>&1 || has_json_mcp_entry "$CLAUDE_PROJECT_MCP_CONFIG" || has_json_mcp_entry "$CLAUDE_GLOBAL_MCP_CONFIG"; then
  DETECTED_NAMES+=("Claude Code (CLI)")
  DETECTED_TYPES+=("claude-code")
else
  NOT_DETECTED+=("Claude Code (not found)")
fi

# Claude Desktop (macOS)
CLAUDE_DESKTOP_CONFIG="$HOME/Library/Application Support/Claude/claude_desktop_config.json"
if [ -f "$CLAUDE_DESKTOP_CONFIG" ]; then
  DETECTED_NAMES+=("Claude Desktop")
  DETECTED_TYPES+=("claude-desktop")
elif [ "$(uname)" = "Darwin" ]; then
  NOT_DETECTED+=("Claude Desktop (config not found)")
fi

# Grok Build Desktop and Cursor share one global MCP file.
CURSOR_MCP_CONFIG="$HOME/.cursor/mcp.json"
if [ -f "$CURSOR_MCP_CONFIG" ] || command -v cursor &>/dev/null || command -v grok-build &>/dev/null \
   || [ -d "/Applications/Grok Build.app" ] || [ -d "$HOME/Applications/Grok Build.app" ] \
   || [ -d "/Applications/Cursor.app" ] || [ -d "$HOME/Applications/Cursor.app" ]; then
  DETECTED_NAMES+=("Grok Build (Cursor)")
  DETECTED_TYPES+=("cursor")
else
  NOT_DETECTED+=("Grok Build (Cursor) (not found)")
fi

# Codex CLI / Codex App (share the same ~/.codex/config.toml)
CODEX_CONFIG="${CODEX_HOME:-$HOME/.codex}/config.toml"
CODEX_CLI_COMMAND="$(resolve_optional_cli_command codex 2>/dev/null || true)"
if is_codex_config_configured "$CODEX_CONFIG"; then
  DETECTED_NAMES+=("Codex CLI/App (configured)")
  DETECTED_TYPES+=("codex-cli")
elif [ -n "$CODEX_CLI_COMMAND" ]; then
  DETECTED_NAMES+=("Codex CLI/App")
  DETECTED_TYPES+=("codex-cli")
elif [ -f "$CODEX_CONFIG" ]; then
  DETECTED_NAMES+=("Codex CLI/App (config)")
  DETECTED_TYPES+=("codex-cli")
else
  NOT_DETECTED+=("Codex CLI/App (not found)")
fi

# Gemini CLI
GEMINI_CONFIG="$HOME/.gemini/settings.json"
GEMINI_CLI_COMMAND="$(resolve_optional_cli_command gemini 2>/dev/null || true)"
if is_json_mcp_configured "$GEMINI_CONFIG"; then
  DETECTED_NAMES+=("Gemini CLI (configured)")
  DETECTED_TYPES+=("gemini-cli")
elif [ -n "$GEMINI_CLI_COMMAND" ] || has_json_mcp_entry "$GEMINI_CONFIG"; then
  DETECTED_NAMES+=("Gemini CLI")
  DETECTED_TYPES+=("gemini-cli")
else
  NOT_DETECTED+=("Gemini CLI (not found)")
fi

# Antigravity / Antigravity IDE
if has_antigravity_ide_surface; then
  if is_antigravity_mcp_registration_complete; then
    DETECTED_NAMES+=("Antigravity / Antigravity IDE (configured)")
  else
    DETECTED_NAMES+=("Antigravity / Antigravity IDE")
  fi
  DETECTED_TYPES+=("antigravity")
else
  NOT_DETECTED+=("Antigravity / Antigravity IDE (not found)")
fi

# Antigravity CLI
if is_antigravity_mcp_configured "$ANTIGRAVITY_LEGACY_CLI_CONFIG"; then
  DETECTED_NAMES+=("Antigravity CLI (configured)")
  DETECTED_TYPES+=("antigravity-cli")
elif [ -f "$ANTIGRAVITY_LEGACY_CLI_CONFIG" ] || [ -d "$HOME/.gemini/antigravity-cli" ]; then
  DETECTED_NAMES+=("Antigravity CLI")
  DETECTED_TYPES+=("antigravity-cli")
elif [ -n "$ANTIGRAVITY_CLI_COMMAND" ]; then
  DETECTED_NAMES+=("Antigravity CLI")
  DETECTED_TYPES+=("antigravity-cli")
else
  NOT_DETECTED+=("Antigravity CLI (not found)")
fi

# Keep the existing app numbers stable by appending the CLI last.
GROK_CONFIG="${GROK_HOME:-$HOME/.grok}/config.toml"
GROK_COMMAND="$(resolve_optional_cli_command grok 2>/dev/null || true)"
if [ -z "$GROK_COMMAND" ] && [ -x "${GROK_HOME:-$HOME/.grok}/bin/grok" ]; then
  GROK_COMMAND="${GROK_HOME:-$HOME/.grok}/bin/grok"
fi
if [ -f "$GROK_CONFIG" ] || [ -n "$GROK_COMMAND" ]; then
  DETECTED_NAMES+=("Grok CLI")
  DETECTED_TYPES+=("grok-cli")
else
  NOT_DETECTED+=("Grok CLI (not found)")
fi

if [ ${#DETECTED_NAMES[@]} -eq 0 ]; then
  warn "No AI apps detected"
  info "Register MCP server manually: $MCP_COMMAND"
else
  # shellcheck disable=SC2059
  printf "\n  ${BOLD}Detected:${NC}\n"
  for i in "${!DETECTED_NAMES[@]}"; do
    # shellcheck disable=SC2059
    printf "    ${GREEN}%d.${NC} %s\n" "$((i + 1))" "${DETECTED_NAMES[$i]}"
  done

  if [ ${#NOT_DETECTED[@]} -gt 0 ]; then
    # shellcheck disable=SC2059
    printf "\n  ${DIM}Not detected:${NC}\n"
    for item in "${NOT_DETECTED[@]}"; do
      # shellcheck disable=SC2059
      printf "    ${DIM}- %s${NC}\n" "$item"
    done
  fi

  # shellcheck disable=SC2059
  printf "\n  Select apps to register ${DIM}(comma-separated, 'a' for all, 'n' to skip)${NC}\n"
  printf "  → "
  if [ "${CI:-}" = "true" ]; then
    selection="a"
    printf "a\n"
  else
    read -r selection </dev/tty
  fi
  selection="${selection:-n}"

  # Parse selection
  declare -a SELECTED_INDICES=()
  case "$selection" in
    [Nn])
      warn "MCP registration skipped"
      ;;
    [Aa])
      for i in "${!DETECTED_NAMES[@]}"; do
        SELECTED_INDICES+=("$i")
      done
      ;;
    *)
      IFS=',' read -ra PARTS <<< "$selection"
      for part in "${PARTS[@]}"; do
        part=$(echo "$part" | tr -d ' ')
        if [[ "$part" =~ ^[0-9]+$ ]]; then
          idx=$((part - 1))
          if [ "$idx" -ge 0 ] && [ "$idx" -lt ${#DETECTED_NAMES[@]} ]; then
            SELECTED_INDICES+=("$idx")
          fi
        fi
      done
      ;;
  esac

  grok_cli_selected=false
  # Register selected apps
  for idx in "${SELECTED_INDICES[@]}"; do
    app_type="${DETECTED_TYPES[$idx]}"
    app_name="${DETECTED_NAMES[$idx]}"

    case "$app_type" in
      claude-code)
        claude_updated=false
        if weppy_config claude "$HOME/.claude.json"; then
          claude_updated=true
        elif [ "$?" -ne 3 ]; then
          fail "Failed: $app_name"
          continue
        fi
        if has_json_mcp_entry "$CLAUDE_PROJECT_MCP_CONFIG"; then
          add_mcp_to_config "$CLAUDE_PROJECT_MCP_CONFIG" || { fail "Failed: $app_name"; continue; }
          claude_updated=true
        fi
        if has_json_mcp_entry "$CLAUDE_GLOBAL_MCP_CONFIG"; then
          add_mcp_to_config "$CLAUDE_GLOBAL_MCP_CONFIG" || { fail "Failed: $app_name"; continue; }
          claude_updated=true
        fi
        if [ "$claude_updated" = false ]; then
          if [ -n "$CLAUDE_CLI_COMMAND" ]; then
            "$CLAUDE_CLI_COMMAND" mcp add weppy-roblox-mcp -- npx -y "@weppy/roblox-mcp@latest" || {
              fail "Failed: $app_name"
              continue
            }
          else
            add_mcp_to_config "$CLAUDE_GLOBAL_MCP_CONFIG" || { fail "Failed: $app_name"; continue; }
          fi
        fi
        REGISTERED_TYPES+=("$app_type")
        success "Updated: $app_name"
        ;;
      claude-desktop)
        if add_mcp_to_config "$CLAUDE_DESKTOP_CONFIG"; then
          REGISTERED_TYPES+=("$app_type")
          success "Updated: $app_name"
        else
          fail "Failed: $app_name"
        fi
        ;;
      grok-cli) grok_cli_selected=true ;;
      cursor)
        if weppy_config cursor "$CURSOR_MCP_CONFIG"; then
          REGISTERED_TYPES+=("$app_type")
          success "Updated: $app_name"
        elif [ "$?" -eq 4 ]; then
          GROK_DISABLED=true
          warn "$app_name: WEPPY remains disabled in mcp.json."
        else
          GROK_FAILED=true
          fail "Failed: $app_name"
        fi
        ;;
      codex-cli)
        if set_codex_mcp_config "$CODEX_CONFIG"; then
          REGISTERED_TYPES+=("$app_type")
          success "Updated: $app_name"
        else
          fail "Failed: $app_name"
        fi
        ;;
      gemini-cli)
        if add_mcp_to_config "$GEMINI_CONFIG"; then
          REGISTERED_TYPES+=("$app_type")
          success "Updated: $app_name"
        else
          fail "Failed: $app_name"
        fi
        ;;
      antigravity)
        if add_antigravity_mcp_configs; then
          REGISTERED_TYPES+=("$app_type")
          success "Updated: $app_name"
        else
          report_antigravity_status failed "Cannot register $app_name in the shared MCP config"
          ANTIGRAVITY_REGISTRATION_FAILED=true
        fi
        ;;
      antigravity-cli)
        if migrate_legacy_antigravity_entry "$ANTIGRAVITY_SHARED_CONFIG" "$ANTIGRAVITY_LEGACY_CLI_CONFIG"; then
          REGISTERED_TYPES+=("$app_type")
          success "Updated: $app_name"
        else
          report_antigravity_status failed "Cannot register $app_name in the shared MCP config"
          ANTIGRAVITY_REGISTRATION_FAILED=true
        fi
        ;;
    esac
  done
  # Resolve Grok after all selected sources, even for a reversed selection.
  if [ "$grok_cli_selected" = true ]; then
    grok_status=0
    weppy_config grok-prepare "$GROK_CONFIG" "$HOME" || grok_status=$?
    if [ "$grok_status" -eq 3 ]; then
      # Only a fresh user profile can go through the CLI without risking existing options.
      if [ -n "$GROK_COMMAND" ]; then
        "$GROK_COMMAND" mcp add weppy-roblox-mcp -- npx -y "@weppy/roblox-mcp@latest" </dev/null || warn "Checking Grok CLI config directly"
      fi
      grok_status=0
      weppy_config grok "$GROK_CONFIG" "$HOME" || grok_status=$?
    fi
    case "$grok_status" in
      0) REGISTERED_TYPES+=("grok-cli"); success "Grok CLI registration checked. Run grok inspect to verify the active source." ;;
      4) GROK_DISABLED=true; warn "Grok CLI: WEPPY remains disabled. Check grok inspect." ;;
      *) GROK_FAILED=true; fail "Failed: Grok CLI" ;;
    esac
  fi
fi

# ═══════════════════════════════════
# [3/3] Setup WEPPY AI Agent Plugin
# ═══════════════════════════════════
if [ "$ANTIGRAVITY_REGISTRATION_FAILED" = true ]; then exit 1; fi
step "3/3" "Setup WEPPY AI Agent Plugin"

setup_codex_plugin() {
  local cli="$1" id="weppy-roblox-ai-toolkit@hope1026-roblox-mcp" state
  if [ -z "$cli" ]; then
    warn "Codex CLI not found. MCP remains registered. See https://weppyai.com/en/docs/agents/codex-app/"
    return
  fi
  local status=0
  weppy_config plugin-codex "$CODEX_CONFIG" || status=$?
  if [ "$status" = 4 ]; then
    info "WEPPY AI Agent Plugin for Codex remains disabled"
    return
  elif [ "$status" != 0 ]; then
    warn "Could not check Codex plugin settings. MCP remains registered."
    return
  fi
  if ! "$cli" plugin marketplace add hope1026/weppy-roblox-mcp </dev/null; then
    warn "Codex marketplace setup failed. MCP remains registered. See https://weppyai.com/en/docs/agents/codex-app/"
    return
  fi
  success "Codex marketplace ready"
  if state=$("$cli" plugin list --marketplace hope1026-roblox-mcp --json </dev/null | node -e '
    let installed;
    try { installed = JSON.parse(require("fs").readFileSync(0, "utf8")).installed; }
    catch { process.exit(1); }
    if (!Array.isArray(installed)) process.exit(1);
    const item = installed.find(p => p.pluginId === process.argv[1]);
    console.log(!item ? "missing" : item.enabled === true ? "enabled" : "disabled");
  ' "$id"); then
    case "$state" in
      enabled) success "WEPPY AI Agent Plugin for Codex already installed"; return ;;
      disabled) info "WEPPY AI Agent Plugin for Codex remains disabled"; return ;;
      missing)
        if "$cli" plugin add "$id" </dev/null; then
          success "WEPPY AI Agent Plugin for Codex installed. Restart Codex."
          return
        fi ;;
    esac
  fi
  warn "Codex plugin setup incomplete. MCP remains registered. Restart Codex and install WEPPY AI Agent Plugin from Plugin Directory."
}

registered_app() {
  local registered
  for registered in "${REGISTERED_TYPES[@]:-}"; do
    if [ "$registered" = "$1" ]; then return 0; fi
  done
  return 1
}

if [ "${WEPPY_SKIP_AI_AGENT_PLUGIN:-}" = "1" ]; then
  warn "WEPPY AI Agent Plugin setup skipped (WEPPY_SKIP_AI_AGENT_PLUGIN=1)"
else
  ai_agent_plugin_any=false

  if registered_app claude-code && [ -n "${CLAUDE_CLI_COMMAND:-}" ]; then
    ai_agent_plugin_any=true
    claude_marketplace_stderr=$(mktemp "${TMPDIR:-/tmp}/weppy-claude-plugin-marketplace-XXXXXX.err" 2>/dev/null || echo "${HOME}/weppy-claude-plugin-marketplace.err")
    claude_marketplace_exit=0
    "$CLAUDE_CLI_COMMAND" plugin marketplace add hope1026/weppy-roblox-mcp --scope user 2>"$claude_marketplace_stderr" || claude_marketplace_exit=$?
    if [ "$claude_marketplace_exit" -eq 0 ] || is_already_ai_agent_plugin_result "$claude_marketplace_stderr"; then
      success "Claude Code marketplace ready"

      claude_plugin_stderr=$(mktemp "${TMPDIR:-/tmp}/weppy-claude-plugin-install-XXXXXX.err" 2>/dev/null || echo "${HOME}/weppy-claude-plugin-install.err")
      claude_plugin_exit=0
      "$CLAUDE_CLI_COMMAND" plugin install weppy-roblox-ai-toolkit@hope1026-roblox-mcp --scope user 2>"$claude_plugin_stderr" || claude_plugin_exit=$?
      if [ "$claude_plugin_exit" -eq 0 ] || is_already_ai_agent_plugin_result "$claude_plugin_stderr"; then
        success "WEPPY AI Agent Plugin for Claude Code ready"
      else
        warn "WEPPY AI Agent Plugin install for Claude Code skipped or failed (non-blocking)"
        sed 's/^/    /' "$claude_plugin_stderr" || true
      fi
      rm -f "$claude_plugin_stderr"
    else
      warn "Claude Code marketplace setup skipped or failed (non-blocking)"
      sed 's/^/    /' "$claude_marketplace_stderr" || true
    fi
    rm -f "$claude_marketplace_stderr"
  else
    warn "WEPPY AI Agent Plugin for Claude Code skipped (app not registered or claude CLI not found)"
  fi

  if registered_app codex-cli; then
    ai_agent_plugin_any=true
    setup_codex_plugin "$CODEX_CLI_COMMAND"
  fi

  antigravity_detected=false
  antigravity_cli_detected=false
  if registered_app antigravity; then
    antigravity_detected=true
  fi
  if registered_app antigravity-cli; then
    antigravity_cli_detected=true
  fi

  ANTIGRAVITY_MODE="fallback"
  if [ "$antigravity_cli_detected" = true ] && [ "$antigravity_detected" = false ] && ! printf '%s\n' "${DETECTED_TYPES[@]}" | grep -qx 'antigravity'; then
    ANTIGRAVITY_MODE="native-only"
  elif [ "$antigravity_detected" = true ] || [ "$antigravity_cli_detected" = true ]; then
    ANTIGRAVITY_MODE="hybrid"
  fi

  if [ "$antigravity_detected" = true ] || [ "$antigravity_cli_detected" = true ]; then
    ai_agent_plugin_any=true
    if ! migrate_legacy_antigravity_entry "$ANTIGRAVITY_SHARED_CONFIG" "$ANTIGRAVITY_LEGACY_CLI_CONFIG"; then
      if ! activate_antigravity_fallback "Antigravity config migration failed; MCP fallback preserved"; then
        exit 1
      fi
    elif [ -z "${ANTIGRAVITY_CLI_COMMAND:-}" ]; then
      if ! activate_antigravity_fallback "Antigravity CLI is required to install the WEPPY AI Agent Plugin. Install it from https://antigravity.google/docs/cli-install"; then
        exit 1
      fi
    elif prepare_antigravity_plugin_source; then
      if [ "$ANTIGRAVITY_MODE" = "hybrid" ]; then
        stage_antigravity_skill_only_view "$ANTIGRAVITY_PLUGIN_SOURCE_PATH" || ANTIGRAVITY_NATIVE_VIEW_PATH=""
      else
        stage_antigravity_native_view "$ANTIGRAVITY_PLUGIN_SOURCE_PATH" || ANTIGRAVITY_NATIVE_VIEW_PATH=""
      fi

      if [ "$antigravity_detected" = true ]; then
        stage_antigravity_ide_view "$ANTIGRAVITY_PLUGIN_SOURCE_PATH" || ANTIGRAVITY_IDE_VIEW_PATH=""
      fi

      if [ -z "$ANTIGRAVITY_NATIVE_VIEW_PATH" ] \
        || { [ "$antigravity_detected" = true ] && [ -z "$ANTIGRAVITY_IDE_VIEW_PATH" ]; }; then
        if ! activate_antigravity_fallback "WEPPY AI Agent Plugin payload staging failed for Antigravity; MCP fallback preserved"; then
          exit 1
        fi
      else
        ANTIGRAVITY_PLUGIN_PRE_STATE=$(classify_antigravity_pre_state \
          "$ANTIGRAVITY_NATIVE_VIEW_PATH" \
          "$HOME/.gemini/antigravity-cli/plugins/weppy-roblox-ai-toolkit" \
          "$ANTIGRAVITY_IDE_VIEW_PATH" \
          "$HOME/.gemini/config/plugins/weppy-roblox-ai-toolkit" \
          "$antigravity_detected")

        if install_antigravity_cli_plugin "$ANTIGRAVITY_MODE"; then
          if [ "$antigravity_detected" = true ] && ! publish_antigravity_ide_plugin; then
            if ! activate_antigravity_fallback "WEPPY AI Agent Plugin replacement failed for Antigravity IDE; MCP fallback preserved"; then
              exit 1
            fi
          else
            report_antigravity_result "$ANTIGRAVITY_PLUGIN_PRE_STATE" "WEPPY AI Agent Plugin for Antigravity; restart and verify"
          fi
        elif ! activate_antigravity_fallback "WEPPY AI Agent Plugin replacement through Antigravity CLI failed; previous AI agent plugin or MCP fallback preserved" true; then
          exit 1
        fi
      fi
    else
      if ! activate_antigravity_fallback "WEPPY AI Agent Plugin source could not be prepared for Antigravity; MCP fallback preserved"; then
        exit 1
      fi
    fi
  fi

  [ -n "$ANTIGRAVITY_NATIVE_VIEW_PATH" ] && rm -rf "$ANTIGRAVITY_NATIVE_VIEW_PATH"
  [ -n "$ANTIGRAVITY_IDE_VIEW_PATH" ] && rm -rf "$ANTIGRAVITY_IDE_VIEW_PATH"
  [ -n "$ANTIGRAVITY_PLUGIN_SOURCE_TEMP" ] && rm -rf "$ANTIGRAVITY_PLUGIN_SOURCE_TEMP"

  if [ "$ai_agent_plugin_any" = false ]; then
    info "WEPPY AI Agent Plugin can be installed later from Claude Code, Codex, or Antigravity"
  fi
fi

# ═══════════════════════════════════
# Installation summary
# ═══════════════════════════════════
if [ "$GROK_FAILED" = true ]; then exit 1; fi
printf "\n%s\n" "════════════════════════════════════"
if [ "$GROK_DISABLED" = true ]; then
  warn "Installation finished with disabled Grok entries."
else
  # shellcheck disable=SC2059
  printf "${BOLD}Installation complete!${NC}\n\n"
fi
# shellcheck disable=SC2059
printf "  ${BOLD}Next steps:${NC}\n"
printf "  1. Restart Roblox Studio\n"
# shellcheck disable=SC2059
printf "  2. Look for the ${BOLD}WEPPY${NC} button in the Plugins tab\n"
printf "  3. Click Connect and start building with AI!\n\n"
printf "  Auto registration: Claude Code, Claude Desktop, Grok Build (Cursor), Grok CLI, Codex CLI/App, Gemini CLI, Antigravity / Antigravity IDE, Antigravity CLI\n\n"
printf "  WEPPY AI Agent Plugin: Claude Code installs automatically; Antigravity installs only when Antigravity CLI is available; Codex automatic setup requires a CLI with plugin list and plugin add.\n\n"
if registered_app cursor; then info "Optional Grok Build skills: https://weppyai.com/en/docs/agents/cursor/"; fi
if registered_app grok-cli; then info "Optional Grok CLI skills: https://weppyai.com/en/docs/agents/grok-cli/"; fi
# shellcheck disable=SC2059
printf "  ${DIM}Docs: https://weppyai.com/en/install${NC}\n\n"
