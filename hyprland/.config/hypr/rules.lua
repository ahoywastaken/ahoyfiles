-- ============================================================
-- Helper: apply multiple properties to a single match in one rule
-- ============================================================
local function rule(match_spec, props)
    local rule_spec = { match = match_spec }
    for k, v in pairs(props) do
        rule_spec[k] = v
    end
    return hl.window_rule(rule_spec)
end

-- ============================================================
-- Noctalia layer rules
-- ============================================================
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

-- ============================================================
-- Misc fixes
-- ============================================================
rule(
    { class = "^$", title = "^$", xwayland = true, float = true },
    { name = "xwayland-fix", no_focus = true }
)

-- Japanese numeral names for workspaces 1-10
local jpNumerals = { "一", "二", "三", "四", "五", "六", "七", "八", "九", "十" }
for i, name in ipairs(jpNumerals) do
    hl.workspace_rule({ workspace = tostring(i), default_name = name })
end

-- ============================================================
-- Apps
-- ============================================================
local primaryWorkspace = 1
local gamingApps = "^(steam_app.*|gamescope)$"
local gamingWorkspace = "special:gaming"

-- Image Viewer
rule(
    { class = "org.gnome.Loupe" },
    { float = true }
)

-- Kitty
rule(
    { class = "kitty" },
    {
        float = true,
        size = "760 480",
        move = { "60", "monitor_h - window_h - 20" },
    }
)

rule(
    { class = "^(.*\\.exe)$" },
    { float = true, workspace = primaryWorkspace, center = true, fullscreen_state = 0 }
)

rule(
    { class = "^(vesktop|discord)$" },
    { workspace = 2 }
)

rule(
    { class = "^(org.kde.keditfiletype)$" },
    { float = true }
)

rule(
    { class = "^(io.bassi.Amberol)$" },
    { float = true }
)

rule(
    { class = "^(io.github.diegopvlk.Cine)$" },
    { float = true }
)

rule(
    { class = "^(org.kde.ark)$" },
    { size = "(monitor_w*0.40) (monitor_h*0.40)" }
)

rule(
    { class = "^(dev\\.)?(noctalia\\.Noctalia)$" },
    { float = true, size = "(monitor_w*0.70) (monitor_h*0.70)" }
)

rule(
    { class = "^(yazi)$" },
    {
        float = true,
        move = {
            "max(0, min(cursor_x - 650, monitor_w - 1320))",
            "max(0, min(cursor_y - 50, monitor_h - 820))",
        },
        size = "1300 800",
    }
)

rule(
    {
        class = "^(thunar)$",
        title = "^.*\\s-\\sThunar$",
    },
    {
        float = true,
        move = {
            "max(0, min(cursor_x - 650, monitor_w - 1320))",
            "max(0, min(cursor_y - 50, monitor_h - 820))",
        },
        size = "1300 800",
    }
)


-- ============================================================
-- Special workspaces
-- ============================================================

-- KeePassXC
rule(
    { class = "org.keepassxc.KeePassXC" },
    { workspace = "special:keepassxc", no_initial_focus = true }
)

-- OBS Studio
rule(
    { class = "com.obsproject.Studio" },
    { workspace = "special:obs", no_initial_focus = true }
)


-- ============================================================
-- Gaming
-- ============================================================

rule(
    { content = "game" },
    { workspace = gamingWorkspace }
)

rule(
    { xdg_tag = "^(.*game.*)$" },
    { workspace = gamingWorkspace, fullscreen_state = 2, content = "game", sync_fullscreen = true }
)

rule(
    { class = gamingApps },
    { workspace = gamingWorkspace, render_unfocused = true }
)

rule(
    { class = "^(steam)$", title = "^(Friends List)$" },
    { float = true }
)

rule(
    { class = "^(steam)$", title = "^(Launching\\.{3})$" },
    { float = true, center = true, workspace = gamingWorkspace }
)

rule(
    {
        class         = gamingApps,
        title         = "^(.+)$",
        initial_title = "negative:^(.*\\\\home\\\\.*)$",
    },
    {
        content          = "game",
        decorate         = false,
        fullscreen_state = 2,
        size             = { "monitor_w", "monitor_h" },
        sync_fullscreen  = true,
    }
)

rule(
    {
        class         = "^(steam_app.*)$",
        initial_title = "^$",
    },
    {
        center           = true,
        float            = true,
        fullscreen       = false,
        fullscreen_state = 0,
        workspace        = gamingWorkspace,
    }
)
-- Mod Organizer 2: keep it out of the gaming workspace and stop its
-- flyout/submenus from being force-fullscreened by the rules above.
rule(
    { class = gamingApps, initial_title = "ModOrganizer" },
    { float = true, fullscreen_state = 0, no_blur = true, no_shadow = true }
)

rule(
    { class = gamingApps, initial_title = "ModOrganizer" },
    { name = "suppress-fullscreen-mo2", suppress_event = "fullscreen" }
)

-- ============================================================
-- Hoyogames
-- ============================================================
rule(
    { class = "The Honkers Railway Launcher" },
    { float = true, center = true }
)
rule(
    { class = "starrail.exe" },
    { workspace = gamingWorkspace, fullscreen_state = 2 }
)

rule(
    { class = "An Anime Game Launcher" },
    { float = true, center = true }
)

rule(
    { class = "Sleepy Launcher" },
    { float = true, center = true }
)
rule(
    { class = "zenlesszonezero.exe" },
    { fullscreen_state = 2 }
)

-- Osu!
rule(
    { class = "osu!.exe" },
    { workspace = gamingWorkspace, fullscreen_state = 2}
)

-- ============================================================
-- Music
-- ============================================================
rule(
    { title = "kew" },
    {
        workspace = "special:music silent",
        no_initial_focus = true,
        float = true,
        size = "404 642",
        move = {
            "80",
            "(monitor_h - (2 * window_h + 20)) / 2",
        },
    }
)

rule(
    { class = "com.github.th-ch.youtube-music" },
    {
        workspace = "special:music",
        no_initial_focus = true,
        float = true,
        size = "1000 642",
        move = {
            "80",
            "(monitor_h - (2 * window_h + 20)) / 2 + window_h + 20",
        },
    }
)

rule(
    { class = "limusic-app"},
    {
        workspace = "special:music",
        no_initial_focus = true,
        float = true,
        size = "1000 642",
        move = {
            "80",
            "(monitor_h - (2 * window_h + 20)) / 2 + window_h + 20",
        },
    }
)

-- ============================================================
-- Dialogues
-- ============================================================
rule(
    { class = "(codium|codium-url-handler|VSCodium)", title = "negative:.*codium.*|.*VSCodium.*" },
    { float = true }
)

rule(
    { class = "^(com.heroicgameslauncher.hgl)$", title = "negative:Heroic Games Launcher" },
    { float = true }
)

-- Float utility windows
local floatApps = {
    { class = "^(kvantummanager|qt[56]ct|nwg-look)$" },
    { class = "^(org.pulseaudio.pavucontrol|blueman-manager|nm-applet|nm-connection-editor)$" },
    { title = "^(Winetricks.*|Protontricks.*)$" },
}
for _, m in ipairs(floatApps) do
    rule(m, { float = true })
end

-- Center all floating windows by default
rule(
    { float = true },
    { move = "50% 50%" }
)

-- Float common modals
local modalMatches = {
    { title = "^(Open|Authentication Required|Add Folder to Workspace|Choose Files|Save As|Confirm to replace files|File Operation Progress)$" },
    { initial_title = "^(Open File)$" },
    { class = "^([Xx]dg-desktop-portal-gtk)$" },
    { title = "^(File Upload|Choose wallpaper|Library)(.*)$" },
    { class = "^(.*dialog.*)$" },
    { title = "^(.*dialog.*)$" },
    { class = "^(hyprland-share-picker)$" },
}
for _, m in ipairs(modalMatches) do
    rule(m, { float = true })
end

-- Picture in picture
rule(
    { title = "Picture-in-Picture" },
    { 
        float = true,
        size = "760 480",
        move = { "monitor_w - window_w + 80", "monitor_h - window_h - 20" },

    }
)


-- ============================================================
-- Global behavior tweaks
-- ============================================================

-- Ignore maximize requests from all apps. You'll probably like this.
local suppressMaximizeRule = rule(
    { class = ".*" },
    { name = "suppress-maximize-events", suppress_event = "maximize" }
)
-- suppressMaximizeRule:set_enabled(false)

-- Fix some dragging issues with XWayland
rule(
    {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    { name = "fix-xwayland-drags", no_focus = true }
)