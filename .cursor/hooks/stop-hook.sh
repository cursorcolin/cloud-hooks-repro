#!/bin/bash
# Stop hook — logs and returns {"decision":"stop"} so the agent doesn't loop.

LOG_FILE="/tmp/cursor-cloud-hooks-repro.log"

{
  printf '=== %s  step=stop ===\n' "$(date -u '+%Y-%m-%dT%H:%M:%SZ')"
  cat
  printf '\n'
} >> "$LOG_FILE"

printf '{"decision":"stop"}\n'
