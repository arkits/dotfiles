# dotfiles

## Alacritty

![terminal](./img/terminal.png)

## Glance

![glance](./img/glance.png)

## Fish

`fish/config.fish` and `fish/fish_plugins` (managed by [Fisher](https://github.com/jorgebucaran/fisher)).

```sh
brew install fish starship zoxide fzf fd bat eza mise
cp fish/config.fish fish/fish_plugins ~/.config/fish/
fish -c 'curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher update'
```
