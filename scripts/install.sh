#!/usr/bin/bash

sudo pacman -Syu --needed yay qt5-wayland qt6-wayland fisher umbriel luciole \
  file-roller 7zip syncthing gvfs ddcutil vk-hdr-layer-kwin6-git         \
  gvfs-smb gvfs-dnssd gvfs-wsdd swayimg \
  ttf-jetbrains-mono-nerd inter-font tela-circle-icon-theme-standard
  
# Apps
sudo pacman -S --needed helium-browser-bin marknote ghostty goverlay     \
  proton-mail-bin proton-pass vscodium zapzap

# AUR
yay -S --needed qt6ct-kde qt5ct-kde darkly-bin fastpotify-bin
