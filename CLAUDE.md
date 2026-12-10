# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

These dotfiles target Linux only.

## Git

Commit and push straight to `main`; no feature branches or pull requests. This overrides the "branch before committing on the default branch" rule in the personal `claude/CLAUDE.md`. Committing and pushing still happen only when asked.

## Deployment

Run `./install.sh` from the repo root. It symlinks each config directory into place (not individual files) and backs up anything already at the target path with a `.bak` suffix. The script aborts on non-Linux systems.

Links created:

- `kitty` → `~/.config/kitty`
- `.zshrc` → `~/.zshrc`
- `sway` → `~/.config/sway`
- `waybar` → `~/.config/waybar`
- `colors` → `~/.config/colors`
- `starship/starship.toml` → `~/.config/starship.toml` (single file, not a directory)
- `claude/CLAUDE.md` → `~/.claude/CLAUDE.md` (single file; never link the whole `~/.claude`, it holds credentials and session data)

## Structure

```
kitty/      # terminal
sway/       # Wayland window manager
waybar/     # sway status bar
starship/   # shell prompt
colors/     # shared palette + build.sh template renderer
claude/     # personal Claude Code CLAUDE.md
.zshrc      # shell
install.sh
```

## Reload without logging out

- **sway**: `$mod+Shift+c` (reload config; also restarts waybar). Sway has no in-place restart
- **kitty**: changes apply to new windows immediately

## Architecture

### Color theme

Everforest Dark (medium). `colors/everforest.ini` (`[palette]` section, official Everforest names like `bg0`, `fg`, `green`, `grey1`) is the single source of truth, linked to `~/.config/colors/everforest.ini`.

How each program gets its colours:

- **waybar** — `waybar/style.css.tmpl` renders to `waybar/style.css`
- **sway** — `sway/theme.conf.tmpl` uses `{{name}}` placeholders; `colors/build.sh` renders it to `theme.conf` (gitignored), which `sway/config` includes
- **kitty** — `kitty/everforest-dark-medium.conf.tmpl` renders to the theme file that `kitty.conf` includes
- **starship** — the whole config is `starship/starship.toml.tmpl`; edit the template (prompt layout included), not the rendered `starship.toml`

To add a program: write `<file>.tmpl` with `{{name}}` placeholders and add the rendered file to `.gitignore`. `build.sh` renders every `*.tmpl` in the repo and fails on unknown names. `install.sh` runs it before linking.

### Sway

Used instead of i3 because the modesetting Xorg driver tears on the rotated monitor; sway rotates on the GPU (`transform 90`). Outputs are `DP-3` and `HDMI-A-1`. It starts swaybg (wallpaper), waybar (via `bar { swaybar_command waybar }`), swayidle (locks with swaylock after 10 minutes and before sleep), ckb-next, wl-gammarelay-rs (per-output brightness for the `make-dark` aliases in `.zshrc`; `xrandr` can't dim outputs under sway) and xembedsniproxy (AUR `xembedsniproxy`), which bridges Wine's XEmbed tray icons (Battle.net) to the StatusNotifierItems waybar's `tray` module shows; without it Wine draws a floating `explorer.exe` tray window. The tray needs the same `padding` as the other modules in `style.css.tmpl` or waybar clips its rightmost icon, and Discord's fixed 24px icon image is swapped for the installed `discord` theme icon in the tray's `icons` setting so it scales cleanly. nm-applet isn't started since the network module covers wifi. The lock command is `$lock` in `sway/config`.

World of Warcraft runs through Bottles (`~/code/scripts/launchwow.sh`, `$mod+Shift+p`). Sway sets no X11 primary output, so the script runs `xrandr --output DP-3 --primary`; otherwise Wine treats the rotated HDMI-A-1 as the main display and WoW starts at 1080x1920. `wow.exe` is assigned to workspace 1 fullscreen; Battle.net and the addon tools land on workspace 3, which is pinned to DP-3.

### Key layout conventions

**Modifier: Super (Mod4)**
- Focus/move: `hjkl`
- Gaps: fixed at 25 inner / 5 outer. The adjustment bindings are commented out in `sway/config`, and `$mod+Shift+s` now launches Steam
- Reset gaps: `$mod+Shift+t`
- Split toggle: `$mod+t`
