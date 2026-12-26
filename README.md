# configs

System-wide and user-specific configuration files for my Arch Linux laptops.

![Screenshot](assets/screenshot.png)

# Quick Links

- [Layout](#layout)
- [Packages](#packages)
- [Enabled services](#enabled-services)
- [Setup commands](#setup-commands)
- [Manual setup](#manual-setup)

# Layout

- `laptops/` - shared by both laptops
- `hosts/personal/`, `hosts/work/` - only on that laptop, or its own version of a shared file

In each of them, `home/` is the home directory, and `etc/` and `boot/` are the
system directories. A file in `hosts/` wins over the same path in `laptops/`.

`sync.sh` compares a machine with the repo. It needs the machine's name once:

```bash
echo personal > ~/.config/configs-host   # or: work
./sync.sh          # show what differs, and which side changed
./sync.sh pull     # copy live changes into the repo
./sync.sh apply    # copy repo changes to this machine, asking for each file
```

Run it with `sudo` to include root-only files. `apply` writes `/etc` only with
`sudo` and the home directory only without it. It never writes `/boot`,
`/etc/fstab` or `/etc/sudoers.d`: change those by hand.

# Packages

Packages marked *(AUR)* are not in the official repositories.

## System Core

- **Kernel & Firmware**: linux, linux-firmware, sof-firmware, wireless-regdb, fwupd
- **Base System**: base, base-devel, polkit, zram-generator

## Hardware Support

- **Bluetooth**: bluez, bluez-utils
- **Audio**: pipewire, pipewire-alsa, pipewire-pulse, wireplumber
- **Graphics**: mesa, lib32-mesa
- **Utilities**: brightnessctl

## Networking

- **Core**: iwd
- **Tools**: openssh, sshpass

## Display & UI

- **Compositor**: sway, autotiling
- **Compatibility**: xorg-xwayland, qt6-wayland, xdg-desktop-portal, xdg-desktop-portal-wlr, xdg-utils
- **Fonts**: ttf-hack-nerd, noto-fonts-emoji
- **Visuals**: swaybg, yambar *(AUR)*

## Terminal

- **Emulator**: foot
- **Shell Enhancements**: bash-completion, fzf, zoxide
- **System Monitoring**: btop, fastfetch
- **pacman Utilities**: pacutils, pacman-contrib, reflector
- **Multiplexer**: tmux

## Core Applications

- **Browser**: firefox
- **File Management**: atool, unrar, zip, unzip, ntfs-3g, e2fsprogs, exfatprogs, dosfstools
- **Screenshots/Clipboard**: grim, slurp, wl-clipboard

## Gaming

- **Launchers**: steam, prismlauncher
- **Compatibility**: wine, wine-mono, wine-gecko
- **Optimization**: gamemode

## Development Tools

- **Version Control**: git
- **Debugging/Profiling**: valgrind, gdb, perf
- **Containerization**: docker, docker-compose
- **Editor**: neovim, tree-sitter-cli
- **AI Assistants**: claude-code *(AUR)*
- **Utilities**: man-db, man-pages, ripgrep, sqlite

## Language Support

- **C/C++**: clang
- **Java**: jdk-openjdk
- **JavaScript**: nodejs
- **Lua**: lua, stylua
- **Python**: python, uv, pyright, jupyter-notebook

## Only on personal

- **Hardware**: amd-ucode, vulkan-radeon, power-profiles-daemon
- **System Monitoring**: hyfetch
- **Security**: firejail
- **Version Control**: github-cli
- **Haskell**: ghcup-hs-bin *(AUR)*
- **OCaml**: opam
- **Rust**: rustup, cargo-llvm-cov, cargo-msrv
- **LaTeX**: texlive (group), texlive-langeuropean, biber, texlab

### Other package managers

Installed outside pacman, into the user's home directory. Only explicitly
installed packages are listed.

- **opam**: ocaml-base-compiler 5.5.0, dune, ocaml-lsp-server, ocamlformat, utop
- **ghcup**: ghc 9.10.3, cabal, hls
- **rustup toolchains**: stable, nightly
- **rustup components**: cargo, clippy, llvm-tools, rust-analyzer, rust-docs, rust-src, rust-std, rustc, rustfmt
- **cargo install**: cargo-hack, cargo-minimal-versions, rust-code-analysis-cli
- **cabal install**: hlint, ormolu

## Only on work

- **Hardware**: asusctl, intel-ucode, intel-media-driver, vulkan-intel, lib32-vulkan-intel, upower
- **NVIDIA**: nvidia-open, nvidia-utils, lib32-nvidia-utils, cuda
- **Audio**: rtkit
- **Gaming**: heroic-games-launcher-bin *(AUR)*
- **Utilities**: texinfo

# Enabled services

## System Services (system level)

### Core System

- **getty@.service** - Terminal getty (login prompts)
- **systemd-boot-update.service** - Update systemd-boot in the ESP on boot

### Network

- **iptables.service** / **ip6tables.service** - Firewall rules
- **iwd.service** - Wireless daemon
- **systemd-resolved.service** - DNS resolver

### Time & Scheduling

- **systemd-timesyncd.service** - NTP time synchronization
- **fstrim.timer** - SSD TRIM optimization
- **paccache.timer** - Pacman cache cleaning
- **reflector.timer** - Mirror list updating
- **fwupd-refresh.timer** - Firmware metadata refresh

### Systemd Infrastructure

- **systemd-resolved-monitor.socket** / **systemd-resolved-varlink.socket** - DNS resolver sockets
- **systemd-userdbd.socket** - User database service socket

### Only on personal

- **power-profiles-daemon.service** - Power profile switching (set on AC plug/unplug by udev)

### Only on work

- **nvidia-suspend.service** / **nvidia-hibernate.service** / **nvidia-resume.service** - NVIDIA suspend support
- **upower.service** - Battery and power status

## User Services (--user level)

### Audio

- **pipewire.service** / **pipewire.socket** - Multimedia framework
- **pipewire-pulse.socket** - PulseAudio compatibility
- **wireplumber.service** - Session/policy manager for PipeWire

### Desktop Integration

- **xdg-user-dirs.service** - User directory management

# Setup commands

```bash
ln -sf /usr/share/zoneinfo/Europe/Budapest /etc/localtime
hwclock --systohc
locale-gen
passwd --lock root
xdg-user-dirs-update
useradd -m -G wheel,gamemode sofie
passwd sofie
ln -s ~/.config/mimeapps.list ~/.local/share/applications/mimeapps.list
```

# Manual setup

## Firefox

- Search engines
- Extensions
