#!/bin/sh
# Brave Search MCP server launcher for Opencode (M1)
# Reads the API key from brave-key.txt (placed by taisukey via brave-key.command).
# The key never appears in opencode.jsonc or in this script.
export PATH="$HOME/.nvm/versions/node/v24.12.0/bin:$PATH"
KEY_FILE="$HOME/.config/opencode/brave-key.txt"
if [ -f "$KEY_FILE" ]; then
  BRAVE_API_KEY=$(tr -d '[:space:]' < "$KEY_FILE")
  export BRAVE_API_KEY
fi
exec npx -y @brave/brave-search-mcp-server
