# Cloud Agent Hooks Repro

Reproduces that cloud agents only fire **tool-level** hooks but skip
**lifecycle** hooks (`afterAgentResponse`, `stop`, `afterAgentThought`,
`sessionStart`, `sessionEnd`, `beforeSubmitPrompt`, `preCompact`).

Hook configuration and scripts are in [`.cursor/hooks.json`](.cursor/hooks.json) and [`.cursor/hooks/`](.cursor/hooks/).

## How to test

1. Open this repo in Cursor and run a cloud agent with any prompt that
   triggers tool use (e.g. "read README.md and create a file called hello.txt").
2. After the agent finishes, check the log:

```bash
cat /tmp/cursor-cloud-hooks-repro.log
```

### Expected (local IDE)

All hook steps appear in the log.

### Actual (cloud agent)

Only tool-level hooks fire (`beforeShellExecution`, `afterShellExecution`,
`afterFileEdit`, `preToolUse`, `postToolUse`, etc.).
Lifecycle hooks are missing: `afterAgentResponse`, `stop`, `sessionStart`,
`sessionEnd`, `beforeSubmitPrompt`, `afterAgentThought`, `preCompact`.
