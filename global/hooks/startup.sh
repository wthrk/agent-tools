#!/bin/bash
set -euo pipefail

_AT_HOME="${AGENT_TOOLS_HOME:-${HOME}/.agent-tools}"
_AT_LOG_DIR="${_AT_HOME}/logs"
mkdir -p "${_AT_LOG_DIR}"

# SessionStart: keep managed settings synchronized.
if command -v agent-tools &>/dev/null; then
    agent-tools sync >/dev/null 2>>"${_AT_LOG_DIR}/sync-hook.log" || true
fi
