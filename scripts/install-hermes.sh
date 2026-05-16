#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=scripts/env.sh
source "$SCRIPT_DIR/env.sh"

mkdir -p "$PROJECT_ROOT/.vendor" "$HERMES_HOME"

INSTALLER="$(mktemp -t hermes-agent-install.XXXXXX.sh)"
trap 'rm -f "$INSTALLER"' EXIT

curl -fsSL "$HERMES_INSTALL_SCRIPT_URL" -o "$INSTALLER"

bash "$INSTALLER" \
  --dir "$HERMES_SRC_DIR" \
  --hermes-home "$HERMES_HOME" \
  --skip-setup

echo "Hermes installed at: $HERMES_SRC_DIR"
echo "Hermes home: $HERMES_HOME"
