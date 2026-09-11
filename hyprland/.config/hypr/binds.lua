local scriptsDir = configDir .. "/scripts"

local mod = "SUPER"

-- ============================================================
-- KEYBINDS
-- ============================================================

-- Power menu
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher /session"))
hl.bind(mod .. " + L",         hl.dsp.exec_cmd("noctalia msg session lock"))
hl.bind("XF86PowerOff",        hl.dsp.exec_cmd("noctalia msg panel-toggle session"), { locked = true })

-- Apps
hl.bind("CTRL + ALT + T", hl.dsp.exec_cmd(terminal))
hl.bind("ALT + SPACE",    hl.dsp.exec_cmd(launcher))
hl.bind("CTRL + ALT + Z", hl.dsp.exec_cmd(browser))
hl.bind(mod .. " + E",    hl.dsp.exec_cmd(fileManager))

-- Task manager
hl.bind("CTRL + SHIFT + Escape", hl.dsp.exec_cmd(taskManager))

-- Window actions
hl.bind(mod .. " + Q",         hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + Q", hl.dsp.window.kill({ force = true }), { desc = "Force kill active window" })
hl.bind(mod .. " + V",         hl.dsp.window.float({ action = "toggle" }))

-- Screenshot
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd("noctalia msg screenshot-region"))

-- Noctalia panels
hl.bind(mod .. " + W", hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"))
hl.bind(mod .. " + S", hl.dsp.exec_cmd("noctalia msg settings-toggle"))

-- Reload config
hl.bind(mod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))

-- OBS save replay
hl.bind("F8", hl.dsp.pass({ window = "class:^(com\\.obsproject\\.Studio)$" }))

-- Microphone mute
hl.bind("XF86Tools", hl.dsp.exec_cmd("noctalia msg mic-mute && paplay ~/.local/share/noctalia/assets/sounds/notification.wav"))

-- ============================================================
-- MOVEMENT
-- ============================================================

-- Focus (keyboard)
hl.bind(mod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Mouse drag / resize
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Move windows
hl.bind(mod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "l" }))
hl.bind(mod .. " + SHIFT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "u" }))
hl.bind(mod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "d" }))

-- Window cycling
hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end, { desc = "Cycle windows (alt-tab)" })

-- Maximize / fullscreen
hl.bind(mod .. " + D",       hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }),               { desc = "Window: Maximize" })
hl.bind(mod .. " + F",       hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }),               { desc = "Window: Fullscreen" })
hl.bind(mod .. " + ALT + F", hl.dsp.window.fullscreen_state({ internal = 0, client = 3, action = "toggle" }),    { desc = "Window: Fullscreen spoof" })

-- ============================================================
-- WORKSPACES
-- ============================================================

-- Workspace navigation
hl.bind(mod .. " + Tab",         hl.dsp.focus({ workspace = "m+1" }), { desc = "Next workspace" })
hl.bind(mod .. " + SHIFT + Tab", hl.dsp.focus({ workspace = "m-1" }), { desc = "Previous workspace" })

-- Special workspaces
hl.bind(mod .. " + SHIFT + U", hl.dsp.window.move({ workspace = "special" }), { desc = "Move to scratchpad" })
hl.bind(mod .. " + U",         hl.dsp.workspace.toggle_special(),             { desc = "Toggle scratchpad" })

hl.bind(mod .. " + SHIFT + O", hl.dsp.window.move({ workspace = "special:obs" }), { desc = "Move to obs" })
hl.bind(mod .. " + O",         hl.dsp.workspace.toggle_special("obs"),            { desc = "Toggle obs" })

hl.bind(mod .. " + SHIFT + M", hl.dsp.window.move({ workspace = "special:music" }), { desc = "Move to music" })
hl.bind(mod .. " + M",         hl.dsp.workspace.toggle_special("music"),            { desc = "Toggle music" })

hl.bind(mod .. " + K", hl.dsp.workspace.toggle_special("keepassxc"), { desc = "Toggle KeePassXC" })

hl.bind(mod .. " + SHIFT + G", hl.dsp.window.move({ workspace = "special:gaming" }), { desc = "Move to gaming workspace" })
hl.bind(mod .. " + G",         hl.dsp.workspace.toggle_special("gaming"),            { desc = "Toggle gaming workspace" })

-- Workspace binds 1-9 (via loop)
for i = 1, 9 do
    local key = tostring(i)
    hl.bind(mod .. " + code:" .. tostring(9 + i),         hl.dsp.focus({ workspace = i }),                      { desc = "Go to workspace " .. key })
    hl.bind(mod .. " + SHIFT + code:" .. tostring(9 + i), hl.dsp.window.move({ workspace = i }),                { desc = "Move window to workspace " .. key })
    hl.bind(mod .. " + CTRL + code:" .. tostring(9 + i),  hl.dsp.window.move({ workspace = i, silent = true }), { desc = "Silently move to workspace " .. key })
end

-- Workspace 10
hl.bind(mod .. " + code:19",         hl.dsp.focus({ workspace = 10 }),                      { desc = "Go to workspace 10" })
hl.bind(mod .. " + SHIFT + code:19", hl.dsp.window.move({ workspace = 10 }),                { desc = "Move window to workspace 10" })
hl.bind(mod .. " + CTRL + code:19",  hl.dsp.window.move({ workspace = 10, silent = true }), { desc = "Silently move to workspace 10" })

-- Move to adjacent workspace with bracket keys
hl.bind(mod .. " + SHIFT + bracketleft",  hl.dsp.window.move({ workspace = "-1" }),               { desc = "Move window to previous workspace" })
hl.bind(mod .. " + SHIFT + bracketright", hl.dsp.window.move({ workspace = "+1" }),               { desc = "Move window to next workspace" })
hl.bind(mod .. " + CTRL + bracketleft",   hl.dsp.window.move({ workspace = "-1", silent = true }), { desc = "Silently move window to previous workspace" })
hl.bind(mod .. " + CTRL + bracketright",  hl.dsp.window.move({ workspace = "+1", silent = true }), { desc = "Silently move window to next workspace" })

-- Scroll through workspaces
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { desc = "Next workspace (scroll)" })
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }), { desc = "Previous workspace (scroll)" })
hl.bind(mod .. " + period",     hl.dsp.focus({ workspace = "e+1" }), { desc = "Next workspace" })
hl.bind(mod .. " + comma",      hl.dsp.focus({ workspace = "e-1" }), { desc = "Previous workspace" })