# Mise

[mise](https://mise.jdx.dev) manages Ruby and Node versions (it replaces rbenv and nvm). It is installed through the `Brewfile` and activated in `.zshrc`.

Remove any existing config, then symlink the `mise` directory:

```bash
mkdir -p ~/.config
rm -rf ~/.config/mise
ln -s ~/Projects/dotfiles/.config/mise ~/.config/mise
```

Install the global Ruby and Node versions:

```bash
mise install
```

Check what is active:

```bash
mise ls --current
```

Notes:
- Projects with a `.ruby-version` or `.nvmrc` use that version instead of the global one. Run `mise install` in the project if that version is missing.
- To change a global version, use `mise use -g ruby@<version>`. This updates `.config/mise/config.toml` in this repo.
