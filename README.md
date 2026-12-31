# dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/) and [just](https://just.systems).

```sh
just bootstrap  # install packages, link everything, run setup hooks
just link       # (re)link config/ and home/
just unlink
just check      # dry run, shows conflicts
```

Adding a config: drop it into `config/` as it would sit in `~/.config`, then `just link`.

Flatpak apps are listed in `setup/flatpaks` (`just flatpaks`), their permission overrides go in
`home/.local/share/flatpak/overrides/<app-id>`.

Scripts go in `home/projects/scripts/` (on PATH, and vicinae reads them as script commands).

Agent skills go in `home/.agents/skills/`.
