# Tmux VS Code Theme

VS Code-inspired tmux theme with `dark` and `light` variants.

## Installation

### Install using [Tmux Plugin Manager](https://github.com/tmux-plugins/tpm)

1. Add the plugin to the list of TPM plugins in `.tmux.conf`:

```tmux
set -g @plugin 'flrnd/tmux-vscode-theme'
```

2. Hit `prefix + I` to fetch the plugin and source it.

### Install manually

1. Clone the repo locally:

```bash
git clone https://github.com/flrnd/tmux-vscode-theme ~/.tmux/plugins/tmux-vscode-theme
```

2. Add this line to the bottom of your `~/.tmux.conf`:

```tmux
run-shell "~/.tmux/plugins/tmux-vscode-theme/vscode.tmux"
```

3. Reload `~/.tmux.conf`:

```bash
tmux source-file ~/.tmux.conf
```

## Configuration

The default theme is `dark`.

```tmux
set -g @vscode_theme 'dark'
```

Use the Light+ variant with:

```tmux
set -g @vscode_theme 'light'
```

## Requirements

- A Nerd Font is expected. The theme uses powerline glyphs in the status bar.

## Preview

Dark variant:

<p align="center"><img src="./screenshots/dark.png"/></p>

Light variant:

<p align="center"><img src="./screenshots/light.png"/></p>

## Plugin support

### [tmux-prefix-highlight](https://github.com/tmux-plugins/tmux-prefix-highlight)

Highlights tmux prefix status and integrates with the theme colors.

## License

MIT
