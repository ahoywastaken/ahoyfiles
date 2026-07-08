----------------
-- AUTOSTART --
----------------
hl.on("hyprland.start", function()
    hl.exec_cmd("noctalia")
    hl.exec_cmd("vesktop")
    hl.exec_cmd("kitty --class kew-music -e kew")
    
    -- Special workspace for keepassxc
    hl.exec_cmd("keepassxc", { workspace = "special:keepassxc" })
end)
