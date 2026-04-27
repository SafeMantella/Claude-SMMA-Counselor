#!/usr/bin/env bash
# Claude SMMA Counselor — Installer
# https://github.com/SafeMantella/Claude-SMMA-Counselor
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

print_step() { echo -e "\n${GREEN}▶ $1${NC}"; }
print_warn() { echo -e "${YELLOW}⚠ $1${NC}"; }
print_error() { echo -e "${RED}✗ $1${NC}"; }
print_ok() { echo -e "${GREEN}✓ $1${NC}"; }

echo ""
echo "╔══════════════════════════════════════════╗"
echo "║    Claude SMMA Counselor — Installer     ║"
echo "╚══════════════════════════════════════════╝"
echo ""

# ── 1. Check prerequisites ───────────────────────────────────────────

print_step "Checking prerequisites..."

MISSING=()

if ! command -v claude &>/dev/null; then
  MISSING+=("claude (Claude Code CLI — install from https://claude.ai/code)")
fi

if ! command -v python3 &>/dev/null; then
  MISSING+=("python3")
fi

if ! command -v pip3 &>/dev/null && ! python3 -m pip --version &>/dev/null 2>&1; then
  MISSING+=("pip3 / python3 -m pip")
fi

if ! command -v npm &>/dev/null; then
  MISSING+=("npm (Node.js — install from https://nodejs.org)")
fi

if [ ${#MISSING[@]} -gt 0 ]; then
  print_error "Missing required tools:"
  for m in "${MISSING[@]}"; do
    echo "  - $m"
  done
  echo ""
  echo "Please install the missing tools and run this script again."
  exit 1
fi

print_ok "All prerequisites found."

# ── 2. Install Python MCP: mcp-server-fetch ─────────────────────────

print_step "Installing mcp-server-fetch (official Anthropic)..."

PIP_CMD="pip3"
if ! command -v pip3 &>/dev/null; then
  PIP_CMD="python3 -m pip"
fi

if $PIP_CMD install --quiet mcp-server-fetch 2>&1; then
  print_ok "mcp-server-fetch installed."
else
  print_error "Failed to install mcp-server-fetch. Try: pip3 install mcp-server-fetch"
  exit 1
fi

# ── 3. Install Node MCP: ddg-mcp-search ─────────────────────────────

print_step "Installing ddg-mcp-search (DuckDuckGo, no API key)..."

if npm install -g --silent ddg-mcp-search 2>&1; then
  print_ok "ddg-mcp-search installed."
else
  print_error "Failed to install ddg-mcp-search. Try: npm install -g ddg-mcp-search"
  exit 1
fi

# ── 4. Register MCPs with Claude Code ───────────────────────────────

print_step "Registering MCP servers with Claude Code..."

PYTHON3_PATH="$(command -v python3)"

# Remove if already exists (idempotent)
claude mcp remove fetch --scope user 2>/dev/null || true
claude mcp remove duckduckgo --scope user 2>/dev/null || true

claude mcp add fetch --scope user -- "$PYTHON3_PATH" -m mcp_server_fetch
print_ok "Registered MCP: fetch"

claude mcp add duckduckgo --scope user -- npx ddg-mcp-search
print_ok "Registered MCP: duckduckgo"

# ── 5. Install skills ────────────────────────────────────────────────

print_step "Installing skills to $SKILLS_DIR ..."

mkdir -p "$SKILLS_DIR"

for skill in profile-analyzer content-strategist seo-web; do
  src="$REPO_DIR/skills/$skill"
  dst="$SKILLS_DIR/$skill"

  if [ -d "$dst" ]; then
    print_warn "Skill '$skill' already exists — overwriting."
    rm -rf "$dst"
  fi

  cp -r "$src" "$dst"
  print_ok "Installed skill: $skill"
done

# ── 6. Verify ────────────────────────────────────────────────────────

print_step "Verifying installation..."

echo ""
claude mcp list 2>&1 | grep -E "fetch|duckduckgo" || print_warn "MCPs may need a Claude Code restart to show as connected."

echo ""
echo "╔══════════════════════════════════════════╗"
echo "║           Installation complete!         ║"
echo "╚══════════════════════════════════════════╝"
echo ""
echo "Restart Claude Code, then use:"
echo "  /profile-analyzer    → Analyze social media profiles"
echo "  /content-strategist  → Captions, hashtags, editorial calendar"
echo "  /seo-web             → On-page SEO audits"
echo ""
