# dotfiles

My Linux dotfiles, managed with [GNU Stow](https://www.gnu.org/software/stow/) and themed with
[Catppuccin Mocha](https://catppuccin.com/).

## Packages

Each top-level directory is a Stow package that mirrors paths relative to `$HOME`.

| Package    | Configures                                                 |
| ---------- | ---------------------------------------------------------- |
| `bash`     | Shell, aliases, and XDG environment                        |
| `bat`      | [bat](https://github.com/sharkdp/bat)                      |
| `btop`     | [btop](https://github.com/aristocratos/btop)               |
| `git`      | [Git](https://git-scm.com/)                                |
| `gtk`      | [GTK](https://www.gtk.org/) 2, 3, and 4 theme, font, and cursor |
| `hyprland` | [Hyprland](https://hypr.land/), using its Lua config       |
| `kitty`    | [kitty](https://sw.kovidgoyal.net/kitty/)                  |
| `lazygit`  | [lazygit](https://github.com/jesseduffield/lazygit)        |
| `mako`     | [mako](https://github.com/emersion/mako) notifications     |
| `neovim`   | [Neovim](https://neovim.io/), based on [LazyVim](https://www.lazyvim.org/) |
| `rofi`     | [rofi](https://github.com/davatorium/rofi) launcher        |
| `starship` | [Starship](https://starship.rs/) prompt                    |
| `waybar`   | [Waybar](https://github.com/Alexays/Waybar) status bar     |

The exception is `greetd`, the login screen config. It belongs in `/etc`, so Stow skips it.
Copy it into place instead:

```sh
sudo install -m 644 greetd/etc/greetd/hyprland.lua /etc/greetd/hyprland.lua
sudo install -m 644 greetd/etc/greetd/regreet.toml /etc/greetd/regreet.toml
```

The `bash` package keeps its bashrc in `~/.config/bash`, where Bash doesn't look by default. On Gentoo,
copy the file that loads it into `/etc`:

```sh
sudo install -m 644 bash/etc/bash/bashrc.d/zz-user.bash /etc/bash/bashrc.d/zz-user.bash
```

On distros without `/etc/bash/bashrc.d`, source `~/.config/bash/bashrc` from `~/.bashrc` instead.

## Requirements

Install Git, GNU Stow, and the programs for the packages you want. Some configs also need:

- **Fonts:** JetBrains Mono, and Symbols Nerd Font for Waybar and the Starship prompt
- **Cursors:** Catppuccin cursors (`hyprland`)
- **`bat`:** a version that includes the Catppuccin themes (0.26.1 does)
- **`git`:** GitHub CLI at `/usr/bin/gh`, used as the credential helper for GitHub, and
  [delta](https://github.com/dandavison/delta), used as the pager
- **`gtk`:** Noto Sans, and the Catppuccin GTK theme (Mocha, lavender) in `/usr/share/themes`
- **`hyprland`:** kitty, rofi, mako, Waybar, WirePlumber (`wpctl`), playerctl, hyprshot, cliphist, and
  wl-clipboard
- **`waybar`:** btop, kitty, mako (`makoctl`), pavucontrol, WirePlumber (`wpctl`), and `nvidia-smi`

## Installation

Clone the repository:

```sh
git clone https://github.com/Dfxjnl/dotfiles ~/.dotfiles
cd ~/.dotfiles
```

Make sure `~/.config` exists, or Stow may link the whole directory into the repository. Then preview the
links and create them:

```sh
mkdir -p ~/.config
stow -t ~ -n -v bash git neovim
stow -t ~ -v bash git neovim
```

To install everything, use `*/` in place of the package names. Stow won't overwrite existing files, so
move any conflicting ones out of the way first.

If you installed `gtk`, also set the theme in GSettings, which GTK apps read first on Wayland:

```sh
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.interface cursor-theme catppuccin-mocha-lavender-cursors
gsettings set org.gnome.desktop.interface font-name "Noto Sans 10"
gsettings set org.gnome.desktop.interface gtk-theme "catppuccin-mocha-lavender-standard+default"
```

## Make it yours

Some settings are specific to me or my hardware:

- **Git identity:** `user.name` and `user.email` in `git/.config/git/config`
- **Monitors and keyboard layout:** `hyprland/.config/hypr/hyprland/general.lua`
- **GPU usage:** the `custom/gpu-nvidia` module in `waybar/.config/waybar/modules.jsonc`
- **Secondary monitor:** the `output` entries in `waybar/.config/waybar/config.jsonc`

Git settings that apply to only one machine go in `~/.config/git/config.local`, which is not tracked. For
example, to register a repository for background maintenance:

```sh
git maintenance register --config-file ~/.config/git/config.local
```

## Maintenance

```sh
# Update the repository
git pull

# Check whether the copied Catppuccin themes have changed upstream (-d shows the changes)
./check-theme-updates.sh

# Update the ones that have
./check-theme-updates.sh -u

# Remove a package's links
stow -t ~ -D <package>
```

When changing configs, install the [pre-commit](https://pre-commit.com/) hooks. They check syntax and
formatting, and look for secrets, absolute symlinks, and hardcoded home paths.

```sh
pre-commit install
pre-commit run --all-files
```

## License

[MIT](LICENSE)
