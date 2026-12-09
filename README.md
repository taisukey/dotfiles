# dotfiles

Configuration files for my two Mac minis, kept as a record and a rebuild kit.

- `m1/` — Mac mini (M1, 2020), the main machine. macOS, the Rex terminal, shells, editor and utility settings. This is where the AI tooling lives; the Opencode configuration is here, but API keys are not — they are referenced from separate key files that never enter this repository.
- `mx/` — Mac mini (Mid 2010) running MX Linux, a hand-kept machine. Shell files, systemd user services (VNC, the iPad dashboard server, media playback), autostart tweaks, and a reference copy of `fstab`.

The layout mirrors each home directory, so a file can be copied back into place.

No secrets are included: no keys, tokens, passwords, or SSH material. The one LAN address that appeared in a service file has been scrubbed.
