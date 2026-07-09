----------------
-- AUTOSTART --
----------------
hl.on("hyprland.start", function()
    hl.exec_cmd("noctalia")
    hl.exec_cmd("vesktop", { workspace = "2" })
    
    -- Special workspace for keepassxc
    hl.exec_cmd("keepassxc", { workspace = "special:keepassxc" })
end)
