#!/usr/bin/env bash
# The portal config has no way to set env vars, so set TERMCMD here and hand off to the
# upstream yazi wrapper. The wrapper appends `-- yazi ...`; `env` swallows the `--`
# (ghostty would not). The fixed title is matched by a Hyprland float rule (rules.lua).
export TERMCMD="ghostty --title=file_chooser -e env"
exec /usr/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh "$@"
