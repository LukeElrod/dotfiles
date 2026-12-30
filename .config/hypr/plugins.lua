if hl.plugin.scrolloverview then
	hl.config({
		plugin = {
			scrolloverview = {
				gesture_distance = 300,
				scale = 0.5,
				workspace_gap = 100,
				layout = "horizontal",
				wallpaper = 2,
				wallpaper_layer = "auto",
				blur = true,
				shadow = {
					enabled = true,
					range = 50,
				},
			},
		},
	})
end
