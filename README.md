# dev-env

Development environment configuration and utilities. A collection of gadgetry to make it easier to port my development environment.

## Setup (macOS)

```sh
git clone <this repo> ~/dev-env
cd ~/dev-env
./configure.sh            # add --network to also apply resources/buzzbert/{hosts,config}
```

`configure.sh` installs Homebrew and the `osx/Brewfile`, installs oh-my-zsh, symlinks the
dotfiles in `resources/` into `$HOME` (existing files are moved to `*.bak`), and runs
`bin/git-setup` if this machine has no git identity yet.

The repo is expected at `~/dev-env`: `.zshrc` adds `~/dev-env/bin` to `PATH`.

## Git

- `resources/.gitconfig` holds shared settings and is linked to `~/.gitconfig`.
- `~/.gitconfig.private` holds this machine's name, email and signing key. It is not in the repo.
  Run `bin/git-setup` to create or change it. It can generate an SSH signing key and add it to GitHub with `gh`.
- Don't use `git config --global` for personal values: `~/.gitconfig` is a link into this repo.

## Private files

`resources/buzzbert/` is gitignored. Put machine or work-specific files there:

| File       | Used for                                   |
| ---------- | ------------------------------------------ |
| `.aliases` | linked to `~/.aliases`, sourced by `.zshrc` |
| `hosts`    | merged into `/etc/hosts` with `--network`   |
| `config`   | copied to `~/.ssh/config` with `--network`  |
