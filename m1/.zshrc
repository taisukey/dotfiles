# ~/.zshrc — M1 (macOS) 対話シェル設定（2026-10-28 整理）
# 方針: PATH は重複しないようガード付きで追加。alias は muse-scripts の共通ファイルへ集約。

# === PATH（重複防止つき追加） ===
path_prepend() {
  case ":$PATH:" in
    *":$1:"*) ;;
    *) export PATH="$1:$PATH" ;;
  esac
}
path_prepend "$HOME/.local/bin"
path_prepend "/opt/homebrew/opt/fzf/bin"
path_prepend "/opt/homebrew/sbin"
path_prepend "/opt/homebrew/bin"
path_prepend "/usr/local/bin"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
path_prepend "$PNPM_HOME"

# npm global
path_prepend "$HOME/.npm-global/bin"

# grok
path_prepend "$HOME/.grok/bin"

# === ツール初期化 ===
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
eval "$(starship init zsh)"

# === 秘密情報（git 対象外・権限 600 のファイルから読む） ===
[ -f ~/.config/secrets.env ] && source ~/.config/secrets.env

# === Aliases（muse-scripts で共通管理） ===
[ -f ~/muse-work/muse-scripts/shell/aliases-common.sh ] && source ~/muse-work/muse-scripts/shell/aliases-common.sh
[ -f ~/muse-work/muse-scripts/shell/aliases-macos.sh ] && source ~/muse-work/muse-scripts/shell/aliases-macos.sh

# grok completions
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C


# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"

# === nvm ===
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# DeepSeek API key for Opencode (added 2026-12-08)
[ -f "$HOME/.config/opencode/deepseek-key.txt" ] && export DEEPSEEK_API_KEY="$(cat "$HOME/.config/opencode/deepseek-key.txt")"
