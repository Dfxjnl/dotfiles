-- Enable firefoxPlayingRule (see rules.lua) while Firefox plays media. Reads playback statuses, one per line.
local updateFirefoxRule = [[while read -r status; do
	[ "$status" = Playing ] && playing=true || playing=false
	hyprctl eval "firefoxPlayingRule:set_enabled($playing)"
done]]

hl.on("hyprland.start", function()
	hl.exec_cmd("mako")
	hl.exec_cmd("waybar")
	hl.exec_cmd("wl-paste --watch cliphist store")
	hl.exec_cmd("playerctl --player=firefox --follow status | " .. updateFirefoxRule)
end)

-- Reloading recreates the rule disabled, so set it again from the current status
hl.on("config.reloaded", function()
	hl.exec_cmd("playerctl --player=firefox status | " .. updateFirefoxRule)
end)
