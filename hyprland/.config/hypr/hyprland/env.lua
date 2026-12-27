-- Themes
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "catppuccin-mocha-lavender-cursors")
hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "catppuccin-mocha-lavender-cursors")

-- The display manager starts Hyprland without reading the bashrc, so programs launched
-- from keybinds or rofi need these set here. Keep in sync with bash/.config/bash/bashrc.
local home = os.getenv("HOME")
local cache = home .. "/.cache"
local config = home .. "/.config"
local data = home .. "/.local/share"
local state = home .. "/.local/state"

hl.env("EDITOR", "nvim")

hl.env("CARGO_HOME", data .. "/cargo")
hl.env("GNUPGHOME", data .. "/gnupg")
hl.env("GTK2_RC_FILES", config .. "/gtk-2.0/gtkrc")
hl.env("NPM_CONFIG_CACHE", cache .. "/npm")
hl.env("NPM_CONFIG_INIT_MODULE", config .. "/npm/config/npm-init.js")
hl.env("PASSWORD_STORE_DIR", data .. "/pass")
hl.env("PYTHON_HISTORY", state .. "/python_history")
