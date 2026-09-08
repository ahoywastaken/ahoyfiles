-- Apply multiple properties to a single match in one rule
local function rule(match_spec, props)
    local rule_spec = { match = match_spec }
    for k, v in pairs(props) do
        rule_spec[k] = v
    end
    hl.window_rule(rule_spec)
end

--------------------
-- Noctalia rules --
--------------------

hl.layer_rule({
    name = "noctalia",
    match = {
        namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd)$",
    },
    no_anim = true,
    ignore_alpha = 0.5,
    blur = true,
    blur_popups = true,
})

----------------
-- WINDOW RULES --
----------------
rule(
    { class = "^$", title = "^$", xwayland = true, float = true },
    { name = "xwayland-fix", no_focus = true, }
)

-- Image Viewer
rule(
    { class = "org.gnome.Loupe" },
    { float = true, }
)

-- Kitty
rule(
    { class = "kitty" },
    { float = true, }
)

-- Apps
local primaryWorkspace = 1

hl.window_rule({ match = { class = "^(.*\\.exe)$", float = true }, primaryWorkspace, center = true, fullscreen_state = 0 })
hl.window_rule({ match = { class = "^(vesktop|discord)$" }, 2 })
hl.window_rule({ match = { class = "^(.*[Cc]alculator.*)$" }, float = true, size = "380 616" })
hl.window_rule({ match = { class = "^(org.kde.keditfiletype)$" }, float = true })
hl.window_rule({ match = { class = "^(io.bassi.Amberol)$" }, float = true })
hl.window_rule({ match = { class = "^(io.github.diegopvlk.Cine)$" }, float = true })
hl.window_rule({ match = { class = "^(org.kde.ark)$" }, size = "(monitor_w*0.40) (monitor_h*0.40)" })
hl.window_rule({ match = { class = "^(.*satty.*)$" }, min_size = "850 450", float = true })
hl.window_rule({ match = { class = "^(dev\\.)?(noctalia\\.Noctalia)$" }, float = true, size = "(monitor_w*0.70) (monitor_h*0.70)" })
hl.window_rule({
    match = {
        class = "^(yazi)$",
    },
    float = true,
    move = {
        "max(0, min(cursor_x - 650, monitor_w - 1320))",
        "max(0, min(cursor_y - 50, monitor_h - 820))"
    },
    size = "1300 800",
})
hl.window_rule({
    match = {
        class = "^(thunar)$",
        title = "negative:^(Moving.*|Create New.*|Extract.*|Compress.*|Copying.*|Progress.*|Configure.*|Properties.*|Choose\\sApplication.*)$",
    },
    float = true,
    move = {
        "max(0, min(cursor_x - 650, monitor_w - 1320))",
        "max(0, min(cursor_y - 50, monitor_h - 820))"
    },
    size = "1300 800",
})

--- Keepassxc
rule(
    { class = "org.keepassxc.KeePassXC" },
    { workspace = "special:keepassxc", no_initial_focus = true,} 
)
---

--- OBS
rule(
    { class = "com.obsproject.Studio" },
    { workspace = "special:obs ", no_initial_focus = true,}
)
---

--- Games launchers
rule(
    { class = "The Honkers Railway Launcher" },
    { float = true, center = true }
)

rule(
    { class = "An Anime Game Launcher" },
    { float = true, center = true }
)

rule(
    { class = "Sleepy Launcher" },
    { float = true, center = true }
)

-- Gaming
local gamingApps = "^(steam_app.*|gamescope)$"
local gamingWorkspace = "special:gaming"

hl.window_rule({ match = { class = "^(steam)$", title = "^(Friends List)$" }, float = true })
hl.window_rule({
    match = {
        class = "^(steam)$",
        title = "^(Launching\\.{3})$"
    },
    float     = true,
    center    = true,
    workspace = gamingWorkspace,
})
hl.window_rule({
    match = {
        class         = gamingApps,
        title         = "^(.+)$",
        initial_title = "negative:^(.*\\\\home\\\\.*)$",
    },
    size             = "monitor_w monitor_h",
    fullscreen_state = 2,
    content          = "game",
})
hl.window_rule({
    match = {
        class         = "^(steam_app.*)$",
        initial_title = "^$",
    },
    float            = true,
    center           = true,
    fullscreen       = false,
    fullscreen_state = 0,
})
-- Mod Organizer 2: keep it out of the gaming workspace and stop its
-- flyout/submenus from being force-fullscreened by the rules above.
hl.window_rule({
    match = {
        class         = gamingApps,
        initial_title = "ModOrganizer",
    },
    float            = true,
    fullscreen_state = 0,
    no_blur = true,
    no_shadow = true,
})
hl.window_rule({
    name  = "suppress-fullscreen-mo2",
    match = { class = gamingApps, initial_title = "ModOrganizer" },
    suppress_event = "fullscreen",
})

---

--- Music
rule(
    { title = "kew" },
    { workspace = "special:music silent", no_initial_focus = true, float = true, 
        move = {
            "80",
            "(monitor_h - (2 * 642 + 20)) / 2"
        },
    }
)

rule(
    { class = "com.github.th-ch.youtube-music" },
    { workspace = "special:music", no_initial_focus = true, float = true, 
        move = {
            "80",
            "(monitor_h - (2 * 642 + 20)) / 2 + 642 + 20"
            
        },
        size = "404 642",
    }
)
---

-- ============================================
-- DIALOGUES
-- ============================================

rule(
    { class = "(codium|codium-url-handler|VSCodium)", title = "negative:.*codium.*|.*VSCodium.*" },
    { float = true }
)

rule(
    { class = "^(com.heroicgameslauncher.hgl)$", title = "negative:Heroic Games Launcher" },
    { float = true }
)

-- Float Utility Windows
local floatApps = {
    { class = "^(kvantummanager|qt[56]ct|nwg-look)$" },
    { class = "^(org.pulseaudio.pavucontrol|blueman-manager|nm-applet|nm-connection-editor)$" },
    { title = "^(Winetricks.*|Protontricks.*)$" },
}
for _, m in ipairs(floatApps) do hl.window_rule({ match = m, float = true }) end

hl.window_rule({ match = { float = true }, move = "50% 50%" })

-- Float Common Modals
local modalMatches = {
    { title = "^(Open|Authentication Required|Add Folder to Workspace|Choose Files|Save As|Confirm to replace files|File Operation Progress)$" },
    { initial_title = "^(Open File)$" },
    { class = "^([Xx]dg-desktop-portal-gtk)$" },
    { title = "^(File Upload|Choose wallpaper|Library)(.*)$" },
    { class = "^(.*dialog.*)$" },
    { title = "^(.*dialog.*)$" },
    { class = "^(hyprland-share-picker)$"},
}
for _, m in ipairs(modalMatches) do hl.window_rule({ match = m, float = true }) end

-- Ignore maximize requests from all apps. You'll probably like this.
local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

-- Fix some dragging issues with XWayland
hl.window_rule({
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
