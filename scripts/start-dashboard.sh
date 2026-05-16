#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=scripts/env.sh
source "$SCRIPT_DIR/env.sh"

if [ ! -x "$HERMES_BIN" ]; then
  echo "Hermes binary not found: $HERMES_BIN" >&2
  echo "Run: bash scripts/install-hermes.sh" >&2
  exit 1
fi

exec "$HERMES_BIN" dashboard \
  --host "$HERMES_DASHBOARD_HOST" \
  --port "$HERMES_DASHBOARD_PORT" \
  --no-open \
  --tui
