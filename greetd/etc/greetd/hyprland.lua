-- Hyprland session for the login screen (regreet), started by greetd.
-- Monitor and input settings mirror ~/.config/hypr/hyprland/general.lua.

local primaryMonitor = "desc:AOC AG323FWG3R3 0x00000100"

hl.monitor({
	output = primaryMonitor,
	mode = "1920x1080@165",
	position = "0x0",
	scale = "auto",
})
hl.monitor({
	output = "desc:Samsung Electric Company C24F390 HX5NB05030",
	mode = "preferred",
	position = "1920x0",
	scale = "auto",
})
hl.monitor({
	output = "desc:Samsung Electric Company SAMSUNG 0x00000001",
	mode = "preferred",
	position = "auto",
	scale = "auto",
	mirror = "DP-1",
})

hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "catppuccin-mocha-lavender-cursors")
hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "catppuccin-mocha-lavender-cursors")

hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 0,
	},
	decoration = {
		rounding = 0,
	},
	animations = {
		enabled = false,
	},
	cursor = {
		default_monitor = primaryMonitor,
	},
	input = {
		kb_layout = "br",
		kb_options = "ctrl:nocaps",
	},
	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
	},
})

hl.on("hyprland.start", function()
	hl.exec_cmd("regreet; hyprctl dispatch 'hl.dsp.exit()'")
end)
