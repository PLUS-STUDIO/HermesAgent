#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=scripts/env.sh
source "$SCRIPT_DIR/env.sh"

if tmux has-session -t hermes-dashboard 2>/dev/null; then
  tmux kill-session -t hermes-dashboard
fi

"$HERMES_BIN" dashboard --stop >/dev/null 2>&1 || true
echo "Hermes dashboard stopped."
