# shellcheck shell=bash

# Generated with `pnpm setup`
export PNPM_HOME="/home/chin/.local/share/pnpm"
case ":$PATH:" in
*":$PNPM_HOME:"*) ;;
*) export PATH="$PNPM_HOME:$PATH" ;;
esac
