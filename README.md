# dotfiles_zsh

My personal Zsh configuration, in a single `.zshrc` file.

## Requirements

- `zsh` + [Oh My Zsh](https://ohmyz.sh/)
- Plugins: `zsh-autosuggestions`, `zsh-syntax-highlighting`, `z`
- `nvim`, `yazi`, `lazygit`
- Optional: `pokemon-colorscripts`, Homebrew

## Installation

```sh
git clone https://github.com/fonta81/.Backzshrc.git ~/dotfiles_zsh
ln -sf ~/dotfiles_zsh/.zshrc ~/.zshrc
source ~/.zshrc
```

## What's inside

- `nvim` as the default editor and a few handy aliases (`n`, `y`, `gg`, `c`, Docker, etc.)
- Oh My Zsh with `robbyrussell` theme and autosuggestions/syntax highlighting
- A random Pokémon on every new shell (if `pokemon-colorscripts` is installed)

## License

[MIT](LICENSE) © 2026 fonta81
