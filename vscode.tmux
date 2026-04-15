#!/usr/bin/env bash

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME_BASE_CONFIG_FILE="theme_base.conf"
STATUS_BAR_CONFIG_FILE="status_bar.conf"
THEME_VARIANT_OPTION="@vscode_theme"
DEFAULT_THEME_VARIANT="dark"

get_tmux_option() {
  local option="$1"
  local default_value="$2"
  local option_value

  option_value="$(tmux show-option -gqv "$option")"

  if [ -n "$option_value" ]; then
    printf '%s\n' "$option_value"
    return
  fi

  printf '%s\n' "$default_value"
}

resolve_theme_file() {
  local theme_variant="$1"

  case "$theme_variant" in
    light)
      printf '%s\n' "themes/light.conf"
      ;;
    dark|*)
      printf '%s\n' "themes/dark.conf"
      ;;
  esac
}

main() {
  local theme_variant
  local theme_file

  theme_variant="$(get_tmux_option "$THEME_VARIANT_OPTION" "$DEFAULT_THEME_VARIANT")"
  theme_file="$(resolve_theme_file "$theme_variant")"

  tmux source-file "$CURRENT_DIR/$theme_file"
  tmux source-file "$CURRENT_DIR/$THEME_BASE_CONFIG_FILE"
  tmux source-file "$CURRENT_DIR/$STATUS_BAR_CONFIG_FILE"
  tmux set-environment -gru vscode_primary
  tmux set-environment -gru vscode_text
  tmux set-environment -gru vscode_muted
  tmux set-environment -gru vscode_status_bg
  tmux set-environment -gru vscode_border
  tmux set-environment -gru vscode_border_active
}

main
