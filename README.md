# i3 Nord Dotfiles

Minimal **i3** desktop configs, setup scripts, and wallpapers with a Nord theme for **Debian** and **Arch**

## Structure

.
├── Arch/        # Arch installer and configs
├── Debian/      # Debian installer, bin/, and config/
├── Pictures/    # Wallpapers copied to ~/Pictures
├── dotFiles/    # Shared dotfiles (.vimrc, .bashrc, etc.)
└── mini/        # Minimal setup variants

## Quick Start

git clone <your-repo-url>
cd <your-repo-directory>
Debian
Bash
chmod +x Debian/install.sh
./Debian/install.sh
source ~/.bashrc
Installs i3, polybar, picom, feh, alacritty, dmenu, xorg, xinit, and core utilities via apt.

Installs Hack Nerd Font into ~/.local/share/fonts/HackNerdFont and updates the font cache.

Copies Debian/config/* to ~/.config/, Pictures/* to ~/Pictures/, and wallpaper.sh to ~/script/ with a wallpaper alias in ~/.bashrc.

Installs Oh My Bash or Oh My Zsh automatically based on $SHELL.

Log out and log back in (or run startx from a TTY) to enter i3.

Arch
Bash
chmod +x Arch/install.sh   # or your Arch script filename
./Arch/install.sh
Installs curl, vim, feh, alacritty, i3blocks, nerd-fonts, picom, ranger, fastfetch, and xorg-xrandr via pacman.

Copies i3, i3blocks, alacritty, and fastfetch configs into ~/.config/, wallpapers to ~/Pictures/, and .vimrc to ~/.

Copies background scripts (bg.sh, toggle_bg.sh, index_bg.txt) to ~/Scripts/, reloads i3, and optionally copies .bashrc and installs Oh My Bash.

Wallpapers
Debian: Run wallpaper <index> (for example, wallpaper 0) to set an image from ~/Pictures.

Arch: Use the scripts in ~/Scripts/ (bg.sh / toggle_bg.sh) to manage backgrounds.
