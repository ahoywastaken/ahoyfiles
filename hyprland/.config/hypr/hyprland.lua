configDir = os.getenv("HOME") .. "/.config/hypr"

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
fileManager = "kitty -1 zsh -c yazi"
launcher = "noctalia msg panel-toggle launcher"
browser = "zen-browser"
taskManager = "missioncenter"

----------------
--   CURSOR   --
----------------

hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "24")


-- AWWW

hl.env("AWWW_TRANSITION_FPS", "144")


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

hl.device({
    name = "opentabletdriver-virtual-tablet",
    output = "DP-1"
})

----------------
-- MODULES    --
----------------

require("autostart")
require("misc")
require("binds")
require("rules")
require("lookandfeel")
require("noctalia").apply_theme()
