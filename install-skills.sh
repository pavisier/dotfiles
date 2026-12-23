#!/usr/bin/env bash
set -euo pipefail

npx skills add vercel-labs/agent-browser -g -a pi -y -q
pi install npm:pi-context-view
pi install npm:pi-web-search
pi install npm:@gotgenes/pi-permission-system
pi install npm:@narumitw/pi-usage
pi install npm:@ff-labs/pi-fff

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TARGET_PATH="$DOTFILES_DIR/pi-packages/packages"
pi install "$TARGET_PATH/pi-ticket"
