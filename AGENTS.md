# AGENTS.md

This config uses Hyprland's Lua API (`hl.*`), not hyprlang `hyprland.conf` syntax.

- Check `hl.*` functions and option keys in `/usr/share/hypr/stubs/hl.meta.lua` before you use them. Hyprlang names from memory are often wrong here. `/usr/share/hypr/hyprland.lua` is the stock example.
- Hyprland reloads automatically on save, so every edit hits the user's running session. After each edit, run `Hyprland --verify-config -c hyprland.lua`. It prints `config ok` or exits 1 with `file:line: error`. Fix any failure before doing anything else.
- Format with `stylua hyprland.lua`. It uses stylua's defaults, and the repo has no stylua config.
- `require("hypremoji")` loads `~/.config/hypremoji/hypremoji.lua`, which binds `SUPER + period` and adds a window rule. Check that file too before you call a key free.
