----------------
-- AUTOSTART --
----------------
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpm reload")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("vesktop", { workspace = 2 })
    hl.exec_cmd("obs --startreplaybuffer", { workspace = "special:obs" })
    
    hl.exec_cmd("~/.local/bin/kew-launch", { workspace = "special:music silent" })
    -- Special workspace for keepassxc
    hl.exec_cmd("keepassxc", { workspace = "special:keepassxc silent" })
end)
