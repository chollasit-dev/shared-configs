# shellcheck shell=bash

if command -v starship &>/dev/null; then
  eval "$(starship init zsh)"
fi

if command -v opencode &>/dev/null; then
  eval "$(opencode --completions zsh)"
fi

if command -v codex &>/dev/null; then
  eval "$(codex completion zsh)"
fi

if command -v workmux &>/dev/null; then
  eval "$(workmux completions zsh)"
fi

if command -v atuin &>/dev/null; then
  eval "$(atuin init zsh)"
fi
