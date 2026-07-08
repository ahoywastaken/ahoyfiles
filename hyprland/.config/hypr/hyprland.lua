----------------
-- MONITORS   --
----------------

--- Fallback
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})


hl.monitor({
    output = "DP-1",
    mode = "2560x1440@144",
    position = "auto",
    scale = 1,
})

hl.monitor({
    output = "DP-2",
    mode = "1920x1080@144",
    position = "auto",
    scale = 1,
})


----------------
-- PROGRAMS   --
----------------

terminal = "kitty"
fileManager = "dolphin"
menu = "rofi -show drun"
browser = "zen-browser"
taskManager = "missioncenter"

----------------
--   CURSOR   --
----------------

hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

----------------
--   INPUT   --
----------------

hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "intl",

        follow_mouse = 1,

        sensitivity = 0,

        touchpad = {
            natural_scroll = false,
        },
    },
})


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
-- MODULES    --
----------------

require("autostart")
require("binds")
require("rules")
require("lookandfeel")
require("noctalia").apply_theme()
