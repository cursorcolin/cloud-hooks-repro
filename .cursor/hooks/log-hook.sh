#!/bin/bash
# Universal hook logger — logs the hook step, args, and stdin payload.
# Usage: log-hook.sh <step-label> [extra-args...]

STEP="${1:-unknown}"
shift

LOG_FILE="/tmp/cursor-cloud-hooks-repro.log"

{
  printf '=== %s  step=%s  args=%s ===\n' "$(date -u '+%Y-%m-%dT%H:%M:%SZ')" "$STEP" "$*"
  cat
  printf '\n'
} >> "$LOG_FILE"
