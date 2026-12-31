# Zsh

Clean up `~/.zshrc` and `~/.zsh`. Leave off the trailing slash on `~/.zsh`: if it is already a symlink, this removes only the link.
```
rm -f ~/.zshrc
rm -rf ~/.zsh
```

Create symlinks from your home directory to the files in this repository:

```bash
# Link .zshrc and .zsh/
ln -sf ~/Projects/dotfiles/.zshrc ~/.zshrc
ln -sf ~/Projects/dotfiles/.zsh ~
```

Verify that both are symlinked. Each line should end with `-> .../Projects/dotfiles/...`:
```
ls -ld ~/.zshrc ~/.zsh
```

If `~/.zsh` is missing, `.zshrc` skips it without an error and you get the default zsh prompt.

Source the new configuration (you can also restart your terminal):
```bash
source ~/.zshrc
```

## Prompt

The prompt is [Starship](https://starship.rs), installed through the `Brewfile` and loaded by `.zsh/starship.zsh`.

Symlink its config:

```bash
mkdir -p ~/.config
ln -sf ~/Projects/dotfiles/.config/starship.toml ~/.config/starship.toml
```

Reload the shell:

```bash
exec zsh
```

The config is based on Starship's [pure preset](https://starship.rs/presets/pure-preset), plus the Ruby and Node versions, which only show inside Ruby and Node projects.
