#!/bin/bash
# IDE preset restore (VS Code / RSCode / Xcode) — captured 2026-12-14 on M1.
# Run on the target Mac. Existing settings are backed up with a date suffix.
set -euo pipefail
cd "$(dirname "$0")"
STAMP=$(date +%Y%m%d)

echo "== VS Code =="
mkdir -p ~/Library/"Application Support"/Code/User
[ -f ~/Library/"Application Support"/Code/User/settings.json ] && \
  cp ~/Library/"Application Support"/Code/User/settings.json \
     ~/Library/"Application Support"/Code/User/settings.json.bak-$STAMP
cp vscode/settings.json ~/Library/"Application Support"/Code/User/settings.json
while IFS=@ read -r ext _ver; do
  [ -n "$ext" ] && code --install-extension "$ext" || true
done < vscode/extensions.txt

echo "== RSCode =="
mkdir -p ~/.rscode/User
[ -f ~/.rscode/User/settings.json ] && cp ~/.rscode/User/settings.json ~/.rscode/User/settings.json.bak-$STAMP
cp rscode/settings.json ~/.rscode/User/settings.json
echo "NOTE: rscode/settings.json has the MCP token redacted."
echo "      Generate a fresh static token and fill vscode-mcp-server.auth.staticToken."
while IFS=@ read -r ext _ver; do
  [ -n "$ext" ] && ~/Applications/RSCode.app/Contents/Resources/app/bin/code --install-extension "$ext" || true
done < rscode/extensions.txt

echo "== Xcode =="
defaults write com.apple.dt.Xcode ShowBuildOperationDuration -bool YES
defaults write com.apple.dt.Xcode DVTTextShowLineNumbers -bool YES
defaults write com.apple.dt.Xcode DVTTextShowFoldingSidebar -bool YES
defaults write com.apple.dt.Xcode DVTTextShowMinimap -bool YES
defaults write com.apple.dt.Xcode IDETrimTrailingWhitespace -bool YES
defaults write com.apple.iphonesimulator ConnectHardwareKeyboard -bool YES
echo "Xcode Intelligence > MCP: set 'Allow External Agents to Use Xcode Tools'"
echo "to 'While Xcode is Open' by hand (no defaults key captured)."
echo "Done. Restart VS Code / RSCode / Xcode."
