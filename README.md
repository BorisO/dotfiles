# dotfiles

Personal dotfiles managed with [chezmoi](https://chezmoi.io).

## Install on a new machine

    sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply BorisO/dotfiles-chezmoi

## Daily use

    chezmoi edit ~/.zshrc    # edit the managed source
    chezmoi diff             # preview
    chezmoi apply            # sync

## What's in here

- Zsh config (oh-my-zsh + powerlevel10k, modular configs under `.zsh/configs`)
- Vim config (vim-plug, ftplugins)
- Git config + global ignore + commit template + shared git_template hooks
- Small `bin/` of helper scripts
- tmux, psql, ctags, rspec, asdf, gem defaults
- Homebrew packages (`.chezmoitemplates/Brewfile` + `Brewfile.darwin`)

External dependencies (oh-my-zsh, powerlevel10k, vim-plug) are fetched
automatically via `.chezmoiexternal.toml`. Homebrew + the package list are
installed by `run_once_before_install-homebrew.sh.tmpl` and
`run_onchange_before_install-packages.sh.tmpl` on first apply.

## Machine-specific config

Prompted on first `chezmoi init` and stored in `~/.config/chezmoi/chezmoi.toml`:

- Git name/email
- `isWorkMachine` (gates AD lookup helpers, jira plugin, future work-only content)
- `containerRuntime` (`docker` / `podman` / `none`)

## Migrating from rcup

If this machine was previously managed by rcup, remove its symlinks first:

    env RCRC=$HOME/repos/dotfiles/rcrc rcdn

Then run the install command above.
