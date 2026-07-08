----------------
-- LOOK & FEEL --
----------------
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")


hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 15,

        border_size = 2,
        layout = "dwindle",
    },


    decoration = {
        rounding = 10,
        rounding_power = 2,

        active_opacity = 1,
        inactive_opacity = 0.9,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
        },

        blur = {
            enabled = true,
            size = 3,
            passes = 3,
            vibrancy = 0.169,
            new_optimizations = true,
        },
    },


    animations = {
        enabled = true,
    },
})


-- ============================================
-- BEZIER CURVES
-- ============================================

hl.curve("wind", {
  type = "bezier",
  points = { {0.05, 0.9}, {0.1, 1.05} }
})

hl.curve("winIn", {
  type = "bezier",
  points = { {0.1, 1.0}, {0.1, 1.05} }
})

hl.curve("winOut", {
  type = "bezier",
  points = { {0.3, -0.3}, {0, 1.05} }
})

hl.curve("liner", {
  type = "bezier",
  points = { {1, 1}, {1, 1} }
})

hl.curve("overshot", {
  type = "bezier",
  points = { {0.05, 0.9}, {0.1, 1.05} }
})

hl.curve("smoothOut", {
  type = "bezier",
  points = { {0.5, 0}, {0.99, 0.99} }
})

hl.curve("smoothIn", {
  type = "bezier",
  points = { {0.16, 1}, {0.3, 1} }
})

-- ============================================
-- ANIMATIONS
-- ============================================

hl.animation({
  leaf = "windows",
  enabled = true,
  speed = 6,
  bezier = "wind",
  style = "slide"
})

hl.animation({
  leaf = "windowsIn",
  enabled = true,
  speed = 4,
  bezier = "winIn",
  style = "slide"
})

hl.animation({
  leaf = "windowsOut",
  enabled = true,
  speed = 3,
  bezier = "winOut",
  style = "slide"
})

hl.animation({
  leaf = "windowsMove",
  enabled = true,
  speed = 5,
  bezier = "wind",
  style = "slide"
})

hl.animation({
  leaf = "border",
  enabled = true,
  speed = 3,
  bezier = "liner"
})

hl.animation({
  leaf = "fade",
  enabled = true,
  speed = 1,
  bezier = "smoothOut"
})

hl.animation({
  leaf = "workspaces",
  enabled = true,
  speed = 5,
  bezier = "overshot"
})

hl.animation({
  leaf = "specialWorkspace",
  enabled = true,
  speed = 6,
  bezier = "default",
  style = "slidefadevert -50%"
})