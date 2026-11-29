# dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/) and [just](https://just.systems).

```sh
just bootstrap  # install packages, link everything, run setup hooks
just link       # (re)link config/ and home/
just unlink
just check      # dry run, shows conflicts
```

Adding a config: drop it into `config/` as it would sit in `~/.config`, then `just link`.
