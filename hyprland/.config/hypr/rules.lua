-- Apply multiple properties to a single match in one rule
local function rule(match_spec, props)
    local rule_spec = { match = match_spec }
    for k, v in pairs(props) do
        rule_spec[k] = v
    end
    hl.window_rule(rule_spec)
end

----------------
-- WINDOW RULES --
----------------
rule(
    { class = "^$", title = "^$", xwayland = true, float = true },
    { name = "xwayland-fix", no_focus = true }
)

rule(
    { class = "dolphin" },
    { opacity = 0.50 }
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
    { class = "Sleepy Launcher" },
    { float = true, center = true }
)
---

--- Music
rule(
    { class = "kew-music" },
    { workspace = "special:music", no_focus = true,}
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