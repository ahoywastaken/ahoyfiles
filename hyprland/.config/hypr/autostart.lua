----------------
-- AUTOSTART --
----------------
hl.on("hyprland.start", function()
    hl.exec_cmd("noctalia")
    hl.exec_cmd("vesktop", { workspace = "2" })
    
    hl.exec_cmd("kitty --class kew-music -e kew", { workspace = "special:music" })
    -- Special workspace for keepassxc
    hl.exec_cmd("keepassxc", { workspace = "special:keepassxc" })
end)
