local wallpaper = "/home/raz/Pictures/wallpapers/animated/rainy-day-by-abi-toads-wallsflow-com.mp4"

hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")
	hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd(string.format('sh -c \'rm -f /tmp/mpvsocket; mpvpaper ALL -f -o "--loop-file --panscan=1.0 --no-audio --input-ipc-server=/tmp/mpvsocket" "%s"; mpvpaper-stop\'', wallpaper))
    hl.exec_cmd("~/development/scripts/bkp.sh")
    hl.exec_cmd("gio trash --empty")
end)
