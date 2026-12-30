-- Shared variables and helpers used by the other config files.
local M = {}

M.mainMod = "ALT"

-- Set programs that you use
M.terminal    = "ghostty"
M.fileManager = M.terminal .. " -e yazi"
M.menu        = "rofi -show drun"
M.browser     = "google-chrome-stable"

-- When the workspace has a fullscreen/maximized window, cycle through its windows
-- (the newly focused window takes over the fullscreen, see misc.on_focus_under_fullscreen).
-- Otherwise move focus in `direction`.
function M.cycle_or_focus(step, direction)
    return function()
        local ws = hl.get_active_workspace()
        if not (ws and ws.has_fullscreen) then
            hl.dispatch(hl.dsp.focus({ direction = direction }))
            return
        end
        local wins = {}
        for _, w in ipairs(hl.get_workspace_windows(ws.id)) do
            if w.mapped and not w.hidden then table.insert(wins, w) end
        end
        if #wins < 2 then return end
        local active, idx = hl.get_active_window(), 1
        for i, w in ipairs(wins) do
            if active and w.address == active.address then idx = i end
        end
        local target = wins[(idx - 1 + step) % #wins + 1]
        hl.dispatch(hl.dsp.focus({ window = "address:" .. target.address }))
    end
end

return M
