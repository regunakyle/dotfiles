#!/bin/bash

# Assumptions:
# 1. Arch Linux on WSL2
# 2. Running as root
#
# Note to self:
# - Need to manually ignore Mise config in Windows side: `mise trust --ignore /mnt/c/Users/eleung/.config/mise/config.toml`
# - Manually mount a second storage drive to WSL if needed; Use a schedule task (on boot) to mount it automatically
#   See https://learn.microsoft.com/en-us/windows/wsl/wsl2-mount-disk#mounting-an-unpartitioned-disk

set -euo pipefail

echo "Updating package database..."
pacman -Syu --noconfirm

echo "Installing packages..."
pacman -S --needed --noconfirm \
    7zip \
    age \
    base-devel \
    bind \
    bubblewrap \
    chafa \
    chezmoi \
    curl \
    deno \
    dive \
    fastfetch \
    fd \
    fzf \
    git \
    git-delta \
    glow \
    htop \
    hugo \
    iperf3 \
    libatomic \
    libvips \
    man-db \
    mise \
    nano \
    nmap \
    openssh \
    python-docutils \
    ripgrep \
    rsync \
    shellcheck \
    socat \
    sshfs \
    starship \
    tldr \
    traceroute \
    tmux \
    unzip \
    uv \
    vim \
    wget \
    which \
    xdg-utils \
    xz \
    yq \
    zip \
    zsh \
    zstd

chsh -s /bin/zsh

# Setup
chezmoi init --apply --force regunakyle
mise install

cat > /etc/wsl.conf << 'EOF'
[boot]
systemd=true

[interop]
appendWindowsPath=false
EOF

# Obsidian sync
git clone https://github.com/vrtmrz/livesync-bridge.git
mkdir -p pi/obsidian
cd livesync-bridge && deno install && cd -

# Generate locales
sed -i 's/^#en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen
locale-gen

# For https://github.com/diegopetrucci/pi-extensions/tree/main/extensions/notify
mkdir -p ~/.local/bin
ln -sf /mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe ~/.local/bin

git clone --depth=1 https://github.com/mattmc3/antidote.git "$HOME"/.antidote

echo ""
echo "Installation complete! Reboot the container and setup Obsidian livesync service manually."
