----------------------
---- WINDOW RULES ----
----------------------

-- See https://wiki.hypr.land/configuring/core/rules/

-- App fullscreen requests (F11, video players, windows opening fullscreen): turn real
-- fullscreen (2) into maximize (1) so gaps, borders and the bar stay visible, while the
-- client still believes it is fullscreen. Same window size as mainMod+F.
hl.on("window.fullscreen", function(w)
    if w and w.fullscreen == 2 then
        hl.dispatch(hl.dsp.window.fullscreen_state({
            internal = 1, client = w.fullscreen_client or 0, action = "set", window = w,
        }))
    end
end)

hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- Terminal file chooser (yazi via xdg-desktop-portal-termfilechooser)
hl.window_rule({
    name  = "float-file-chooser",
    match = { title = "^file_chooser$" },

    float  = true,
    size   = "monitor_w*0.6 monitor_h*0.6",
    center = true,
})
