#!/usr/bin/env bash
set -e

# Resolve directories relative to where install.sh is located (Debian/)
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname -- "$SCRIPT_DIR")"

echo "▶ Installing i3 Nord theme dependencies..."

PACKAGES=(
  curl
  unzip
  fontconfig
  git
  i3
  i3-wm
  xorg
  xinit
  polybar
  picom
  feh
  alacritty
  dmenu
)

MISSING_PKGS=()

for pkg in "${PACKAGES[@]}"; do
  if ! dpkg -s "$pkg" >/dev/null 2>&1; then
    MISSING_PKGS+=("$pkg")
  else
    echo "✔ $pkg already installed"
  fi
done

if [ "${#MISSING_PKGS[@]}" -gt 0 ]; then
  echo "▶ Installing missing packages: ${MISSING_PKGS[*]}"
  sudo apt update
  sudo apt install -y "${MISSING_PKGS[@]}"
else
  echo "✔ All required packages are already installed"
fi

#==================================#

echo "▶ Installing Hack Nerd Font..."

FONT_DIR="$HOME/.local/share/fonts/HackNerdFont"
if [ ! -d "$FONT_DIR" ] || [ -z "$(ls -A "$FONT_DIR" 2>/dev/null)" ]; then
  mkdir -p "$FONT_DIR"
  TMP_ZIP="$(mktemp /tmp/HackNerdFont.XXXXXX.zip)"
  curl -fsSL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Hack.zip" -o "$TMP_ZIP"
  unzip -qo "$TMP_ZIP" -d "$FONT_DIR"
  rm -f "$TMP_ZIP"
  fc-cache -fv >/dev/null 2>&1
  echo "✔ Hack Nerd Font installed and font cache updated"
else
  echo "✔ Hack Nerd Font already installed"
fi

#==================================#

echo "▶ Preparing config, scripts, and Pictures directories..."

mkdir -p "$HOME/.config"
mkdir -p "$HOME/.local/bin"
mkdir -p "$HOME/Pictures"

# Copy configs from Debian/config
if [ -d "$SCRIPT_DIR/config" ] && [ "$(ls -A "$SCRIPT_DIR/config" 2>/dev/null)" ]; then
  cp -r "$SCRIPT_DIR/config/"* "$HOME/.config/"
fi

SCRIPT_TARGET_DIR="$HOME/script"
mkdir -p "$SCRIPT_TARGET_DIR"

# Copy scripts from Debian/bin to ~/script
if [ -d "$SCRIPT_DIR/bin" ] && [ "$(ls -A "$SCRIPT_DIR/bin" 2>/dev/null)" ]; then
  cp -r "$SCRIPT_DIR/bin/"* "$SCRIPT_TARGET_DIR/"
  chmod +x "$SCRIPT_TARGET_DIR/"*
fi


# Copy wallpapers from repo root Pictures/ to ~/Pictures
if [ -d "$REPO_ROOT/Pictures" ] && [ "$(ls -A "$REPO_ROOT/Pictures" 2>/dev/null)" ]; then
  cp -r "$REPO_ROOT/Pictures/"* "$HOME/Pictures/"
  echo "✔ Wallpapers copied to ~/Pictures"
fi

echo "✔ Configs and scripts installed"

#==================================#

echo "▶ Configuring shell and aliases..."

# Ensure ~/.local/bin is in PATH and add wallpaper alias to ~/.bashrc (idempotent)
touch "$HOME/.bashrc"

touch "$HOME/.bashrc"

if ! grep -Fq 'alias wallpaper=' "$HOME/.bashrc"; then
  echo 'alias wallpaper="$HOME/script/wallpaper.sh"' >> "$HOME/.bashrc"
  echo "✔ Added 'wallpaper' alias to ~/.bashrc"
else
  sed -i 's|^alias wallpaper=.*|alias wallpaper="$HOME/script/wallpaper.sh"|' "$HOME/.bashrc"
  echo "✔ Updated 'wallpaper' alias in ~/.bashrc"
fi

# Fish shell (optional)
if command -v fish >/dev/null 2>&1; then
  echo "▶ Fish detected, adding ~/.local/bin to PATH"
  fish -c "fish_add_path ~/.local/bin"
fi

# Oh My Bash / Oh My Zsh setup
current_shell="$(basename -- "${SHELL:-}")"

if [[ "$current_shell" == "bash" ]]; then
  if [[ ! -d "${HOME}/.oh-my-bash" ]]; then
    echo "▶ Installing Oh My Bash..."
    bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)" --unattended
  else
    echo "✔ Oh My Bash already installed"
  fi
elif [[ "$current_shell" == "zsh" ]]; then
  if command -v zsh >/dev/null 2>&1 && [[ ! -d "${HOME}/.oh-my-zsh" ]]; then
    echo "▶ Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
  elif [[ -d "${HOME}/.oh-my-zsh" ]]; then
    echo "✔ Oh My Zsh already installed"
  else
    echo "⚠ Zsh shell configured in \$SHELL, but zsh binary was not found"
  fi
fi

echo "✔ Installation complete!"
echo "Run 'source ~/.bashrc' (or open a new terminal) and log out/in to start i3."
