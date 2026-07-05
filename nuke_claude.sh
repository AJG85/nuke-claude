#!/usr/bin/env bash
########################################################################################################################
# Permanently removes Claude Code and Claude Desktop!
# Usage: chmod +x nuke_claude.sh && bash nuke_claude.sh
# Inspired by kordless gist: https://gist.github.com/kordless/39db28a3e9d233bf3e8a6547026fe4c8
# Tested on Ubuntu/Debian/Linux; results may vary ...
########################################################################################################################

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
RESET='\033[0m'

info() { echo -e "${GREEN}[INFO] $1 ${RESET}"; }
warn() { echo -e "${YELLOW}[WARN] $1 ${RESET}"; }
fail() { echo -e "${RED}[FAIL] $1 ${RESET}"; }
########################################################################################################################
usage() {
  echo -e "${YELLOW}☢ ${GREEN} NUKE CLAUDE ${YELLOW} ☢${RESET}"
  echo ""
  echo "Usage: chmod +x nuke_claude.sh && bash nuke_claude.sh"
  echo ""
  warn "Removal CANNOT be undone! Ctrl+C to close with SIGINT."
  echo ""
  read -n 1 -r -s -p "Press any key to continue..."
  echo ""
  echo ""
}
########################################################################################################################
handle_error() {
    local exit_code=$?
    local line_number=$1
    local command="${BASH_COMMAND}"
    fail "${command} failed with exit code ${exit_code} at line ${line_number}:" >&2
    exit $exit_code
}
# UNCOMMENT TO DEBUG!
#trap 'handle_error $LINENO' ERR
########################################################################################################################
usage
info "Nuking Claude ..."
killall -q -r '.*claude.*' -s KILL -u "$USER" -w || true
rm -rf "$HOME/.claude"
rm -f "$HOME/.local/bin/claude"
rm -f "$HOME/.local/share/applications/claude-code-url-handler.desktop"
rm -rf "$HOME/.local/share/claude"
rm -rf "$HOME/.local/state/claude"
rm -rf "$HOME/.cache/claude"
rm -rf "$HOME/.cache/claude-cli-nodejs"
rm -f "$HOME/.claude.json"
info "DONE."
########################################################################################################################
info "Searching for survivors ..."
res=$(find "$HOME" -name "*claude*" 2>/dev/null)
count=$(echo "$res" | wc -l)
if [ "$count" -gt 0 ]; then echo "$res"; fi
info "DONE."
########################################################################################################################
