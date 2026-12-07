-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function () 
	hl.exec_cmd("swayosd-server")
	
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("wl-paste --type text --watch $HOME/.local/bin/lucien clipboard-listener")
	
    hl.exec_cmd("sh ~/scripts/virtual_audio.sh")
	hl.exec_cmd("sh ~/scripts/asus_thermal_policy.sh")
    
    hl.exec_cmd("uwsm app -- obs")
    
    hl.timer(function()
        hl.dispatch(hl.dsp.cursor.move({ x = 2880, y = 540 }))
    end, { timeout = 1000, type = "oneshot"})
end)
