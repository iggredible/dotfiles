# Dotfiles

My macOS setup (Apple silicon). Each section symlinks files from this repo into the home directory.

The `rm` commands delete whatever config is already there, so back up anything you want to keep.

## Install

### Homebrew

Install [Homebrew](https://brew.sh), then follow the "Next steps" it prints so that `brew` works in your terminal:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### Clone the repo

The rest of this README expects the repo at `~/Projects/dotfiles`:

```bash
git clone https://github.com/iggredible/dotfiles.git ~/Projects/dotfiles
```

### Dependencies

Install everything in the `Brewfile`:

```bash
cd ~/Projects/dotfiles
brew bundle
```

## Zsh

```bash
rm -f ~/.zshrc
rm -rf ~/.zsh
ln -sfn ~/Projects/dotfiles/.zshrc ~/.zshrc
ln -sfn ~/Projects/dotfiles/.zsh ~/.zsh
```

Keep the trailing slash off `~/.zsh`, or `rm` can follow the symlink and delete the files in this repo.

The prompt is [Starship](https://starship.rs), loaded by `.zsh/starship.zsh`. Link its config:

```bash
mkdir -p ~/.config
ln -sfn ~/Projects/dotfiles/.config/starship.toml ~/.config/starship.toml
```

Reload the shell and check the links:

```bash
exec zsh
```

```bash
ls -ld ~/.zshrc ~/.zsh ~/.config/starship.toml
```

Each line should end with `-> .../Projects/dotfiles/...`. If `~/.zsh` is missing, `.zshrc` skips it without an error and you get the default zsh prompt.

## Mise

[mise](https://mise.jdx.dev) manages Ruby and Node versions. It is activated in `.zshrc`.

```bash
mkdir -p ~/.config
rm -rf ~/.config/mise
ln -sfn ~/Projects/dotfiles/.config/mise ~/.config/mise
```

Install the global Ruby and Node versions, then check them:

```bash
mise install
mise ls --current
```

- Projects with a `.ruby-version` or `.nvmrc` use that version instead of the global one. Run `mise install` in the project if that version is missing.
- To change a global version, run `mise use -g ruby@<version>`. This updates `.config/mise/config.toml` in this repo.

## Tmux

```bash
rm -f ~/.tmux.conf
rm -rf ~/.tmux
ln -sfn ~/Projects/dotfiles/.tmux.conf ~/.tmux.conf
ln -sfn ~/Projects/dotfiles/.tmux ~/.tmux
```

Install [TPM](https://github.com/tmux-plugins/tpm), the plugin manager. Skip this if `~/.tmux/plugins/tpm` already exists:

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Start `tmux`. The prefix is `Ctrl-Space`:

- `Prefix + I` installs the plugins.
- `Prefix + r` reloads the config.

## Vim

```bash
rm -f ~/.vimrc
rm -rf ~/.vim
ln -sfn ~/Projects/dotfiles/.vim ~/.vim
```

Open `vim`. The first launch installs [vim-plug](https://github.com/junegunn/vim-plug), then shows some errors because the plugins are not there yet. Press `Enter` to install them, then restart Vim.

- For the file icons, set the terminal font to `Hack Nerd Font` (installed by the `Brewfile`). In iTerm: Settings → Profiles → Text → Font.
- The `gx`, `H` and `<c-x><c-v>` vim-plug helpers need Homebrew's Ruby, which is not in the `Brewfile` (mise's Ruby does not count). To use them, run `brew install ruby`. Check with `:echo has('ruby')`.

## Git

```bash
rm -f ~/.gitconfig
rm -rf ~/.gitconfig.d
ln -sfn ~/Projects/dotfiles/.gitconfig ~/.gitconfig
ln -sfn ~/Projects/dotfiles/.gitconfig.d ~/.gitconfig.d
```

Add your name and email in `~/.gitconfig.d/self`, which git ignores:

```ini
[user]
  name = Your Name
  email = you@example.com
```

This config makes git use SSH for every `https://github.com/` URL, so [add an SSH key to GitHub](https://docs.github.com/en/authentication/connecting-to-github-with-ssh) or clones will fail.

## Claude Code

Install [Claude Code](https://code.claude.com/docs/en/setup).

`~/.claude` also holds your sessions and history. If it is already a real folder, move it instead of deleting it:

```bash
mv ~/.claude ~/.claude.backup
```

Then link it:

```bash
ln -sfn ~/Projects/dotfiles/.claude ~/.claude
```

This makes it the user-level default. A project's own `.claude/settings.json` overrides it. See [.claude/README.md](.claude/README.md) for the commands and subagents.

## macOS settings

This changes system settings and asks for your password. Read [.macos](.macos) first.

```bash
ln -sfn ~/Projects/dotfiles/.macos ~/.macos
~/.macos
```

Log out and back in for all the changes to show.
