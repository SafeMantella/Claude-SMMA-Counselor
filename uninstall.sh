#!/usr/bin/env bash
# Claude SMMA Counselor — Uninstaller
set -euo pipefail

SKILLS_DIR="$HOME/.claude/skills"
GREEN='\033[0;32m'
NC='\033[0m'

print_ok() { echo -e "${GREEN}✓ $1${NC}"; }

echo ""
echo "Removing Claude SMMA Counselor..."
echo ""

# Remove MCPs
claude mcp remove fetch --scope user 2>/dev/null && print_ok "Removed MCP: fetch" || true
claude mcp remove duckduckgo --scope user 2>/dev/null && print_ok "Removed MCP: duckduckgo" || true

# Remove skills
for skill in profile-analyzer content-strategist seo-web; do
  if [ -d "$SKILLS_DIR/$skill" ]; then
    rm -rf "$SKILLS_DIR/$skill"
    print_ok "Removed skill: $skill"
  fi
done

echo ""
echo "Done. Python/npm packages (mcp-server-fetch, ddg-mcp-search) were left intact."
echo "To remove them: pip3 uninstall mcp-server-fetch && npm uninstall -g ddg-mcp-search"
echo ""
