# AGENTS.md

## Overview

This is a minimal bug reproduction repository for a Cursor IDE hooks issue. It contains shell scripts and a `.cursor/hooks.json` configuration — no build system, package manager, or application server.

The repo tests whether Cursor cloud agents fire lifecycle hooks (e.g. `sessionStart`, `stop`, `afterAgentResponse`) in addition to tool-level hooks (e.g. `beforeShellExecution`, `postToolUse`).

## Cursor Cloud specific instructions

- **No dependencies to install.** The repo has no `package.json`, `requirements.txt`, or any package manager config.
- **No build or lint steps.** There is no compilation, linting, or build process.
- **Testing the hooks:** Run hook scripts directly from the workspace root. For example:
  ```bash
  echo '{}' | .cursor/hooks/log-hook.sh beforeShellExecution
  echo '{}' | .cursor/hooks/stop-hook.sh
  ```
  Then inspect `/tmp/cursor-cloud-hooks-repro.log` for output.
- **The hook scripts must remain executable** (`chmod +x`). They are already committed with execute permissions.
- **The stop hook outputs JSON to stdout** (`{"decision":"stop"}`), which is intentional — Cursor reads this to decide whether to stop the agent.
- **Cloud agent hooks fire automatically** via `.cursor/hooks.json`. During a cloud agent session, tool-level hooks will append entries to `/tmp/cursor-cloud-hooks-repro.log` without manual action.
