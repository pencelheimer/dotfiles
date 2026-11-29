set shell := ["bash", "-euo", "pipefail", "-c"]

home := env("STOW_TARGET", home_directory())

# Directories that must exist as real dirs before stowing, so stow links
# the files inside them instead of folding the whole dir into the repo
# (apps/plugins write their own files there).
real_dirs := ".config .config/systemd/user .config/mpv/scripts .config/yazi .config/obs-studio/basic .config/tealdeer pictures .local/state/noctalia"

# config/ -> ~/.config, home/ -> ~
stow_config := "stow --dir=" + justfile_directory() + " --target=" + home / ".config"
stow_home   := "stow --dir=" + justfile_directory() + " --target=" + home

[private]
default:
    @just --list --unsorted

# Install everything: packages, links, setup hooks
bootstrap: install link setup

# Install system packages from setup/packages
install:
    sed -e 's/#.*//' -e '/^\s*$/d' setup/packages | paru -S --needed -

# Link config/ and home/
link:
    for d in {{ real_dirs }}; do mkdir -p "{{ home }}/$d"; done
    {{ stow_config }} --restow config
    {{ stow_home }} --restow home

# Remove all links
unlink:
    {{ stow_config }} --delete config
    {{ stow_home }} --delete home

# Dry run: show what linking would do and report conflicts
check:
    {{ stow_config }} --no --verbose --restow config
    {{ stow_home }} --no --verbose --restow home

# Run all post-link setup steps
setup: services dconf user-dirs mpv yazi tealdeer

# Enable user systemd units
services:
    systemctl --user daemon-reload
    systemctl --user enable --now kdeconnect.service kdeconnect-indicator.service udiskie.service tldr-update.timer

# Load dconf
dconf:
    dconf load / < setup/dconf.ini

# Dump current dconf into the repo
dconf-dump:
    dconf dump / > setup/dconf.ini

# Create XDG user directories
user-dirs:
    . "${XDG_CONFIG_HOME:-$HOME/.config}/user-dirs.dirs"; \
    mkdir -p -- \
      "${XDG_DESKTOP_DIR:-$HOME/Desktop}" "${XDG_DOWNLOAD_DIR:-$HOME/Downloads}" \
      "${XDG_TEMPLATES_DIR:-$HOME/Templates}" "${XDG_PUBLICSHARE_DIR:-$HOME/Public}" \
      "${XDG_DOCUMENTS_DIR:-$HOME/Documents}" "${XDG_MUSIC_DIR:-$HOME/Music}" \
      "${XDG_PICTURES_DIR:-$HOME/Pictures}" "${XDG_VIDEOS_DIR:-$HOME/Videos}" \
      "${XDG_PROJECTS_DIR:-$HOME/Projects}"

# Install mpv plugins (uosc, thumbfast)
mpv:
    bash -c "$(curl -fsSL https://raw.githubusercontent.com/tomasklaen/uosc/HEAD/installers/unix.sh)"
    curl -fsSL https://raw.githubusercontent.com/po5/thumbfast/refs/heads/master/thumbfast.lua -o ~/.config/mpv/scripts/thumbfast.lua

# Install yazi plugins declared in package.toml
yazi:
    ya pkg install --discard

# Update tealdeer cache
tealdeer:
    tldr --update

# One-time migration: remove old dotbot symlinks that point into ~/dotfiles/config
unlink-dotbot:
    find ~ ~/.config ~/.config/systemd/user ~/.config/mpv ~/.config/yazi ~/.config/tealdeer ~/.config/obs-studio/basic \
      -maxdepth 1 -type l -lname "$HOME/dotfiles/config/*" -print -delete 2>/dev/null || true
