-- ============================================================
-- LOOK & FEEL
-- ============================================================

hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 10,
        border_size = 0,
    },

    decoration = {
        rounding = 15,
        rounding_power = 5,

        active_opacity = 1,
        inactive_opacity = 0.95,
        fullscreen_opacity = 1,

        blur = {
            enabled = true,
            xray = false,
            size = 5,
            passes = 3,
            special = true,
            popups = false,
            popups_ignorealpha = 0.6,
            input_methods = true,
            input_methods_ignorealpha = 0.8,
            new_optimizations = true,
        },

        shadow = {
            enabled = true,
            range = 20,
            offset = { 0, 2 },
            render_power = 4,
            color = "rgba(00000020)",
        },

        -- Dim
        dim_inactive = true,
        dim_strength = 0.05,
        dim_special = 0.2,
    },

    animations = {
        enabled = true,
    },
})

-- Floating window styling
hl.window_rule({
    name = "floating-styling",
    match = { float = true },
    rounding = 10,
    border_size = 1,
})

-- ============================================================
-- ANIMATIONS
-- ============================================================


-- ============================================================
-- Smooth bezier curves
-- ============================================================

-- Ease-out family (fast start, very soft landing) -> best for things appearing / moving
hl.curve("silk",         { type = "bezier", points = { { 0.22, 1.00 }, { 0.36, 1.00 } } }) -- easeOutQuint
hl.curve("glide",        { type = "bezier", points = { { 0.16, 1.00 }, { 0.30, 1.00 } } }) -- easeOutExpo
hl.curve("velvet",       { type = "bezier", points = { { 0.05, 0.70 }, { 0.10, 1.00 } } }) -- md3 emphasized decel

-- Ease-in family (slow start, quick exit) -> best for things disappearing
hl.curve("fadeAway",     { type = "bezier", points = { { 0.32, 0.00 }, { 0.67, 0.00 } } }) -- easeInCubic
hl.curve("quietExit",    { type = "bezier", points = { { 0.30, 0.00 }, { 0.80, 0.15 } } }) -- md3 emphasized accel

-- Ease-in-out (symmetrical, calm) -> borders, dim, color shifts
hl.curve("calm",         { type = "bezier", points = { { 0.40, 0.00 }, { 0.20, 1.00 } } }) -- md2 standard
hl.curve("dreamy",       { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1.00 } } }) -- easeInOutCubic

-- Gentle overshoot (tiny bounce, never cartoonish) -> windows & workspaces
hl.curve("softSpring",   { type = "bezier", points = { { 0.34, 1.25 }, { 0.64, 1.00 } } })
hl.curve("barelyBounce", { type = "bezier", points = { { 0.30, 1.10 }, { 0.50, 1.00 } } })

-- Real spring physics (alternative to bezier, feels very natural for windows)
hl.curve("float",        { type = "spring", mass = 1, stiffness = 80, dampening = 14 })

-- Misc
hl.curve("linear",       { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

-- ============================================================
-- Animations (speed is in ds: 1 = 100ms-ish, higher = slower)
-- ============================================================

hl.animation({ leaf = "global", enabled = true, speed = 5, bezier = "silk" })

-- Windows
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 4,   bezier = "softSpring", style = "slide bottom 25%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 2,   bezier = "quietExit",  style = "slide bottom 25%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4, bezier = "glide",      style = "slide" })

-- Borders
hl.animation({ leaf = "border",      enabled = true, speed = 2,  bezier = "calm" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 2, bezier = "linear", style = "loop" })

-- Fade
hl.animation({ leaf = "fadeIn",     enabled = true, speed = 4,   bezier = "velvet" })
hl.animation({ leaf = "fadeOut",    enabled = true, speed = 3,   bezier = "fadeAway" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 5,   bezier = "calm" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 5,   bezier = "calm" })
hl.animation({ leaf = "fadeDim",    enabled = true, speed = 6,   bezier = "dreamy" })

-- Layers (bars, launchers, notifications, menus)
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,   bezier = "glide",    style = "popin 92%" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 3.5, bezier = "fadeAway", style = "popin 92%" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 3,   bezier = "glide" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 3,   bezier = "fadeAway" })

-- Workspaces
hl.animation({ leaf = "workspaces",   enabled = true, speed = 4, bezier = "silk", style = "slidefade 20%" })

-- Special workspace (scratchpad)
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 4, bezier = "softSpring", style = "slidefade -20%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2, bezier = "quietExit",    style = "slidefade -20%" })

-- Zoom
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 4, bezier = "glide" })