-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/

-- Default beziers
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
hl.curve("overshoot",      { type = "bezier", points = { {0.5, 0.9}, {0.1, 1.1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })
hl.curve("rubber",         { type = "spring", mass = 1, stiffness = 70,      dampening = 10         })

-- Animations
hl.animation({ leaf = "global",              enabled = true, speed = 3, bezier = "quick"                 })
hl.animation({ leaf = "windows",             enabled = true, speed = 3, spring = "easy",  style = "slide" })
hl.animation({ leaf = "workspaces",          enabled = true, speed = 5, bezier = "overshoot", style = "slide" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 2, bezier = "quick", style = "slide top"})
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2, bezier = "quick", style = "slide bottom"})

-- ====================================================================================================================================================================

-- ============================================================
-- Bezier curves
-- ============================================================
hl.curve("expressiveFastSpatial",    { type = "bezier", points = { { 0.42, 1.67 }, { 0.21, 0.90 } } })
hl.curve("expressiveSlowSpatial",    { type = "bezier", points = { { 0.39, 1.29 }, { 0.35, 0.98 } } })
hl.curve("expressiveDefaultSpatial", { type = "bezier", points = { { 0.38, 1.21 }, { 0.22, 1.00 } } })
hl.curve("emphasizedDecel",          { type = "bezier", points = { { 0.05, 0.7 },  { 0.1, 1 } } })
hl.curve("emphasizedAccel",          { type = "bezier", points = { { 0.3, 0 },     { 0.8, 0.15 } } })
hl.curve("standardDecel",            { type = "bezier", points = { { 0, 0 },       { 0, 1 } } })
hl.curve("menu_decel",               { type = "bezier", points = { { 0.1, 1 },     { 0, 1 } } })
hl.curve("menu_accel",               { type = "bezier", points = { { 0.52, 0.03 }, { 0.72, 0.08 } } })
hl.curve("stall",                    { type = "bezier", points = { { 1, -0.1 },    { 0.7, 0.85 } } })

-- ============================================================
-- Animations
-- ============================================================

-- Windows
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 3,  bezier = "standardDecel", style = "popin 80%" })
hl.animation({ leaf = "fadeIn",      enabled = true, speed = 3,  bezier = "emphasizedDecel" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 3,  bezier = "standardDecel", style = "popin 90%" })
hl.animation({ leaf = "fadeOut",     enabled = true, speed = 2,  bezier = "emphasizedDecel" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3,  bezier = "emphasizedDecel", style = "slide" })
hl.animation({ leaf = "border",      enabled = true, speed = 10, bezier = "emphasizedDecel" })

-- Layers
hl.animation({ leaf = "layersIn",  enabled = true, speed = 2.7, bezier = "emphasizedDecel", style = "popin 93%" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 2.4, bezier = "menu_accel",       style = "popin 94%" })

-- Fade
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 0.5, bezier = "menu_decel" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 2.7, bezier = "stall" })

-- Workspaces
hl.animation({ leaf = "workspaces", enabled = true, speed = 7, bezier = "menu_decel", style = "slide" })

-- Special workspace
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 5, bezier = "expressiveDefaultSpatial", style = "slide -50%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 5, bezier = "expressiveDefaultSpatial",  style = "slide -50%" })

-- Zoom
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 3, bezier = "standardDecel" })


-- ============================================

hl.curve("slow", { type = "bezier", points = { { 0, 0.85 }, { 0.3, 1 } } })
hl.curve("overshot", { type = "bezier", points = { { 0.7, 0.6 }, { 0.1, 1.1 } } })
hl.curve("bounce", { type = "bezier", points = { { 1, 1.6 }, { 0.1, 0.85 } } })
--hl.curve("slingshot", { type = "bezier", points = { { 1, -2 }, { 0.9, 1.25 } } })
--hl.curve("nice", { type = "bezier", points = { { 0, 6.9 }, { 0.5, -4.20 } } })
hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "bounce", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 20, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 5, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "overshot", style = "slide" })



-- ===========================================

-- Animation curves
hl.curve("linear", {
    type = "bezier",
    points = {
        {0, 0},
        {1, 1},
    },
})

hl.curve("md3_standard", {
    type = "bezier",
    points = {
        {0.2, 0},
        {0, 1},
    },
})

hl.curve("md3_decel", {
    type = "bezier",
    points = {
        {0.05, 0.7},
        {0.1, 1},
    },
})

hl.curve("md3_accel", {
    type = "bezier",
    points = {
        {0.3, 0},
        {0.8, 0.15},
    },
})

hl.curve("overshot", {
    type = "bezier",
    points = {
        {0.05, 0.9},
        {0.1, 1.1},
    },
})

hl.curve("crazyshot", {
    type = "bezier",
    points = {
        {0.1, 1.5},
        {0.76, 0.92},
    },
})

hl.curve("hyprnostretch", {
    type = "bezier",
    points = {
        {0.05, 0.9},
        {0.1, 1.0},
    },
})

hl.curve("menu_decel", {
    type = "bezier",
    points = {
        {0.1, 1},
        {0, 1},
    },
})

hl.curve("menu_accel", {
    type = "bezier",
    points = {
        {0.38, 0.04},
        {1, 0.07},
    },
})

hl.curve("easeInOutCirc", {
    type = "bezier",
    points = {
        {0.85, 0},
        {0.15, 1},
    },
})

hl.curve("easeOutCirc", {
    type = "bezier",
    points = {
        {0, 0.55},
        {0.45, 1},
    },
})

hl.curve("easeOutExpo", {
    type = "bezier",
    points = {
        {0.16, 1},
        {0.3, 1},
    },
})

hl.curve("softAcDecel", {
    type = "bezier",
    points = {
        {0.26, 0.26},
        {0.15, 1},
    },
})

hl.curve("md2", {
    type = "bezier",
    points = {
        {0.4, 0},
        {0.2, 1},
    },
})

-- Animation configs
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 4,
    bezier = "md3_decel",
    style = "popin 60%",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 5,
    bezier = "md3_decel",
    style = "popin 60%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 4,
    bezier = "md3_accel",
    style = "popin 60%",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 3,
    bezier = "md3_decel",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 2,
    bezier = "md3_decel",
    style = "slide",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 3,
    bezier = "md3_decel",
    style = "slide",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 3,
    bezier = "md3_accel",
    style = "slide",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 3,
    bezier = "menu_decel",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 3,
    bezier = "menu_accel",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 4,
    bezier = "softAcDecel",
    style = "slidefade 35%",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 3,
    bezier = "md3_decel",
    style = "slide -50%",
})