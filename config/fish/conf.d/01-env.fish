# update the PATH
fish_add_path -g ~/.local/bin ~/projects/scripts

set -gx EDITOR nvim
set -gx MANPAGER nvim +Man!
set -gx PAGER bat

set -gx BITWARDEN_SSH_AUTH_SOCK ~/.var/app/com.bitwarden.desktop/data/.bitwarden-ssh-agent.sock
# clients use the systemd socket, which starts Bitwarden on demand (bitwarden-ssh-agent.socket)
set -gx SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/bitwarden-ssh-agent.sock"

set -gx TMUX_TMPDIR "$XDG_RUNTIME_DIR"

# persistent podman registry credentials (survives reboots, unlike the default XDG_RUNTIME_DIR path)
set -gx REGISTRY_AUTH_FILE ~/.config/containers/auth.json

set -gx PI_CODING_AGENT_DIR "$HOME/.pi/agent"
