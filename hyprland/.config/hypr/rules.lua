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

hl.window_rule({
    match = {
        class = "^(org.kde.dolphin)$",
        title = "negative:^(&Information.*|&Places.*|Create New.*|Extract.*|Compress.*|Copying.*|Progress.*|Configure.*|Properties.*|Choose\\sApplication.*)$",
    },
    float = true,
    move = {
        "max(0, min(cursor_x - 650, monitor_w - 1320))",
        "max(0, min(cursor_y - 50, monitor_h - 820))"
    },
    size = "1300 800",
})

-- Image Viewer
rule(
    { class = "org.gnome.Loupe" },
    { float = true, }
)

--- Keepassxc
rule(
    { class = "keepassxc" },
    { workspace = "special:keepassxc"} 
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
---

--- Music
rule(
    { class = "kew-music" },
    { workspace = "special:music", no_initial_focus = true,}
)

rule(
    { class = "com.github.th-ch.youtube-music" },
    { workspace = "special:music"} 
)
---

-- ============================================
-- DIALOGUES
-- ============================================

rule(
    { title = "^(Authentication Required)$" },
    { float = true, center = true }
)

rule(
    { class = "(codium|codium-url-handler|VSCodium)", title = "negative:.*codium.*|.*VSCodium.*" },
    { float = true }
)

rule(
    { class = "^(com.heroicgameslauncher.hgl)$", title = "negative:Heroic Games Launcher" },
    { float = true }
)

rule(
    { class = "^([Ss]team)$", title = "negative:^([Ss]team)$" },
    { float = true }
)

rule(
    { title = "^(Add Folder to Workspace)$" },
    { float = true, center = true, size = "70% 60%" }
)

rule(
    { title = "^(Save As)$" },
    { float = true, center = true, size = "70% 60%" }
)

rule(
    { initial_title = "Open Files" },
    { float = true, size = "70% 60%" }
)