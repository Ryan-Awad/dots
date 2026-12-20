#!/bin/bash

# TODO:
# * Configure Ly as desktop manager

confirm_proceed() {
  if [ "$1" != "" ]; then
    echo $1
  fi
  read -p "Do you want to proceed? (y/N): " yn
  case $yn in
  y) echo "proceeding..." ;;
  *)
    echo "bye!"
    exit
    ;;
  esac
}

install_pkgs() {
  sudo pacman -Syu \
    git \
    base-devel \
    zsh \
    waybar \
    hyprlock \
    hyprpaper \
    hyprsunset \
    hyprshot \
    rofi \
    kitty \
    ttf-font-awesome \
    noto-fonts-emoji \
    nwg-displays \
    ly \
    brightnessctl \
    playerctl \
    xdg-desktop-portal-hyprland

  sudo pacman -Syu \
    btop \
    neovim \
    htop \
    nvtop \
    eza

  sudo pacman -Syu \
    yazi \
    zellij \
    fastfetch \
    imagemagick \
    cava \
    grim \
    bat \
    unzip

  sudo pacman -Syu \
    firefox \
    go

  git clone https://aur.archlinux.org/yay.git
  cd yay && makepkg -si && cd ..

  # installing packages for system-wide dark theme
  sudo pacman -Syu \
    gnome-themes-extra
  yay -Syu \
    gnome-themes-extra-gtk2 \
    adwaita-qt5-git \
    adwaita-qt6-git

  go install golang.org/x/tools/gopls@latest
  go install github.com/nametake/golangci-lint-langserver@latest
  go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest

  # installing oh-my-zsh
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
}

configure_symlinks() {
  rm -rf ~/.zshrc ~/.local/share/fonts
  ln -s ~/.config/.zshrc ~/.zshrc
  ln -s ~/.config/fonts ~/.local/share/fonts
}

main() {
  confirm_proceed "Configuring the following user: $(whoami)"

  echo "[!] Installing the following packages: "
  declare -f install_pkgs
  confirm_proceed
  install_pkgs

  echo "[!] Creating the following symlinks:"
  declare -f configure_symlinks
  confirm_proceed
  configure_symlinks
}

main
