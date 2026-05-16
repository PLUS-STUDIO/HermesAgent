#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

export PROJECT_ROOT
export HERMES_HOME="${HERMES_HOME:-$PROJECT_ROOT/.hermes-home}"
export HERMES_SRC_DIR="${HERMES_SRC_DIR:-$PROJECT_ROOT/.vendor/hermes-agent}"
export HERMES_INSTALL_SCRIPT_URL="${HERMES_INSTALL_SCRIPT_URL:-https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh}"
export HERMES_DASHBOARD_HOST="${HERMES_DASHBOARD_HOST:-127.0.0.1}"
export HERMES_DASHBOARD_PORT="${HERMES_DASHBOARD_PORT:-9129}"
export HERMES_BIN="${HERMES_BIN:-$HERMES_SRC_DIR/venv/bin/hermes}"
