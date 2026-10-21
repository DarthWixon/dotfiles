# dotfiles

Personal Linux dotfiles: sway, waybar, kitty, zsh, starship.

## Install

```sh
./install.sh
```

Renders colour templates (`colors/build.sh`), then symlinks each config into place (`colors`, `kitty`, `sway`, `waybar` → `~/.config/`, `.zshrc` → `~/`, `starship/starship.toml` → `~/.config/starship.toml`, `claude/CLAUDE.md` → `~/.claude/CLAUDE.md`), backing up any existing target to `*.bak`. Re-run it after pulling if paths have moved. Linux only — it aborts elsewhere.

## Required but not in git

These need to exist on the machine; the configs reference them:

- **Packages**: `sway`, `xorg-xwayland`, `swaybg`, `swaylock`, `swayidle`, `waybar`, `grim`, `slurp`, `wl-clipboard`, `xdg-desktop-portal-wlr` (screen sharing; needs `pipewire-pulse` and `wireplumber`), `qt5-wayland`, `qt6-wayland`, `wl-gammarelay-rs` (AUR; brightness aliases), `kitty`, `starship`, `rofi`, `ckb-next`, `pavucontrol`, and PulseAudio/PipeWire (`pactl`).
- **oh-my-zsh** at `~/.oh-my-zsh` (`.zshrc` sources it; plugins: `git`, `python`, `ssh-agent`).
- **Fonts**: `VictorMono Nerd Font Mono` (kitty), `Roboto Condensed`, `Font Awesome 7` (Free/Solid/Brands), `UbuntuMono Nerd Font` (waybar).
- **Wallpapers**: `~/pictures/wallpapers/wallpaper_big.jpg` and `~/pictures/wallpapers/vertical_wallpaper.jpg`.
- **Scripts/apps** launched by sway keybinds: `~/code/scripts/launchwow.sh`, plus `firefox`, `discord`, `steam`.

## Machine-specific

- Wifi device (`ip link`): `interface` in `waybar/config.jsonc` (`network`).
- Monitor layout: the `output` lines in `sway/config` (`swaymsg -t get_outputs` lists names and modes) are hardcoded to specific outputs — edit for your setup. The output paths in `set-brightness` in `.zshrc` (`HDMI_A_1`, `DP_3`) follow the same names.
