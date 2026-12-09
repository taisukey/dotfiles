# Cache helpers (added by Muse, 2026-11-09)
# showcache: how big is the cache, and what are the fattest parts?
showcache() {
    echo "Total: $(du -sh "$HOME/.cache" 2>/dev/null | cut -f1)"
    du -sh "$HOME/.cache"/* 2>/dev/null | sort -rh | head -10
}
# clearcache: empty the cache. Everything in ~/.cache is re-created
# automatically by the apps, so this is safe. While Brave is running,
# its cache is kept; close Brave and run clearcache again to include it.
clearcache() {
    local before after
    before=$(du -sh "$HOME/.cache" 2>/dev/null | cut -f1)
    if pgrep -f brave >/dev/null 2>&1; then
        find "$HOME/.cache" -mindepth 1 -maxdepth 1 ! -name 'BraveSoftware' -exec rm -rf {} + 2>/dev/null
        echo "Brave is running, so its cache was kept this time."
    else
        rm -rf "$HOME/.cache"/* "$HOME/.cache"/.[!.]* 2>/dev/null
    fi
    after=$(du -sh "$HOME/.cache" 2>/dev/null | cut -f1)
    echo "Cache: $before -> $after"
}
