-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Bind workspaces to monitors (see general.lua); defaults are the ones shown at startup
local primaryMonitor = "desc:AOC AG323FWG3R3 0x00000100"
local secondaryMonitor = "desc:Samsung Electric Company C24F390 HX5NB05030"

hl.workspace_rule({ workspace = "1", monitor = primaryMonitor, default = true })
hl.workspace_rule({ workspace = "2", monitor = secondaryMonitor, default = true })
hl.workspace_rule({ workspace = "5", monitor = secondaryMonitor })

hl.window_rule({
	name = "firefox-workspace",
	match = { class = "^(firefox|firefox-bin|org\\.mozilla\\.firefox)$" },
	workspace = "2",
})

-- Don't dim Firefox while it plays media. Global so execs.lua can toggle it through hyprctl.
firefoxPlayingRule = hl.window_rule({
	name = "firefox-playing-no-dim",
	match = { class = "^(firefox|firefox-bin|org\\.mozilla\\.firefox)$" },
	no_dim = true,
	enabled = false,
})

hl.window_rule({
	name = "spotify-workspace",
	match = { class = "^[Ss]potify$" },
	workspace = "5",
})

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})
