# Yazi as the system file picker

Browser and app "Open / Save file" dialogs open **yazi** in a floating Ghostty window,
via [xdg-desktop-portal-termfilechooser](https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser)
(boydaihungst fork, which ships a yazi wrapper).

## Files

| File | Purpose |
|------|---------|
| `.config/xdg-desktop-portal-termfilechooser/config` | Portal backend config: which picker script to run, default save dir. |
| `.config/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh` | Sets `TERMCMD` (Ghostty, title `file_chooser`) and calls the upstream yazi wrapper. Must be executable. |
| `.config/xdg-desktop-portal/hyprland-portals.conf` | Routes only the FileChooser portal to termfilechooser; everything else stays `hyprland;gtk`. |
| `../hypr/.config/hypr/rules.lua` (`float-file-chooser`) | Floats + centers windows titled `file_chooser`. |

## Setup on a new machine

Requires `yazi`, `ghostty`, `xdg-desktop-portal`, `xdg-desktop-portal-hyprland`, `xdg-desktop-portal-gtk`.

```bash
yay -S xdg-desktop-portal-termfilechooser-boydaihungst-git
cd ~/dotfiles && stow xdg-desktop-portal-termfilechooser hypr
systemctl --user restart xdg-desktop-portal-termfilechooser xdg-desktop-portal
```

Firefox only: set `widget.use-xdg-desktop-portal.file-picker = 1` in `about:config`.
Chrome/Chromium use the portal automatically (fully quit and restart the browser after setup).

## Usage

- **Open:** navigate to the file and press `Enter`. Quit (`q`) to cancel.
- **Save:** yazi opens with a placeholder file selected. Move/rename it if needed, then open it
  (`Enter`) to confirm. Quitting without opening aborts the save.

## Test / debug

```bash
# Trigger an "Open file" dialog without a browser:
gdbus call --session --dest org.freedesktop.portal.Desktop \
  --object-path /org/freedesktop/portal/desktop \
  --method org.freedesktop.portal.FileChooser.OpenFile "" "Test" "{}"

journalctl --user -u xdg-desktop-portal -u xdg-desktop-portal-termfilechooser -e
```

## Gotchas

- The portal config only supports `cmd` and `default_dir` (`$HOME` is expanded); there is no
  `env=` key, hence the small wrapper script for `TERMCMD`.
- The upstream wrapper runs `$TERMCMD -- yazi ...`. Ghostty doesn't accept `-e --`, so
  `TERMCMD` ends with `-e env`, and `env` consumes the `--`.
- If you switch desktop, the portals file name must match `$XDG_CURRENT_DESKTOP` in lowercase
  (`<desktop>-portals.conf`).
