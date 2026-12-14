# IDE preset — 2026-12-14 (M1)

Snapshot of taisukey's IDE configuration after the RSCode trial and
VS Code restoration of 2026-12-13/14.

## Contents

- `vscode/settings.json` — user settings (12 keys)
- `vscode/extensions.txt` — 10 extensions with versions (incl. Pylance)
- `rscode/settings.json` — user settings; MCP static token REDACTED,
  regenerate on restore. Includes basedpyright basic mode, severity
  overrides, MCP server constraints (diagnostics+symbol only)
- `rscode/extensions.txt` — 12 extensions (incl. basedpyright,
  Romixo MCP server, GitHub Pull Requests, github-authentication)
- `xcode/defaults.txt` — captured defaults values
- `xcode/userdata-listing.txt` — themes/keybindings/snippets present
- `restore.sh` — reapplies everything on a Mac, backing up current
  settings first

## Not captured (by design)

- Secrets: RSCode MCP token (redacted), GitHub sessions, API keys
- Xcode Intelligence agent/chat-provider registrations (Antigravity
  login etc.) — re-register by hand
- Opencode configuration (provider keys live in separate files;
  the rscode MCP fence is documented in MEMORY.md)
- Project-level settings: Partline `.vscode/settings.json`,
  PartlineField `COMPILATION_CACHE_ENABLE_CACHING = YES` in pbxproj

## Restore

```bash
bash restore.sh
```

Then restart the three apps and fill in the RSCode MCP token.
