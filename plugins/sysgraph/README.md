# sysgraph plugin for Claude Code

Gives Claude the sysgraph architecture map: services, events, owners and decisions (ADRs), so it checks a change against the architecture before making it.

> **Early stage.** The plugin layout is ready; the `sysgraph` CLI and MCP server it calls are still being built. Until then the hooks stay silent and the MCP server will not start.

## Install

```text
/plugin marketplace add serrano90/sysgraph
/plugin install sysgraph@sysgraph
```

To try a local checkout: `claude --plugin-dir ./plugins/sysgraph`.

## What's inside

| Part | Name | What it does |
| --- | --- | --- |
| Command | `/sysgraph:scan` | Scan repos and summarise what was found and the main gaps |
| Command | `/sysgraph:map` | Show the service map, event flow or ownership map |
| Command | `/sysgraph:gaps` | Interview the owner to fill gaps, then propose a draft PR |
| Command | `/sysgraph:ask` | Answer an architecture question from the map |
| Skill | `adr` | Write an ADR in the sysgraph format (also `/sysgraph:adr`) |
| Skill | `architecture-guard` | Check impact before changing an API, event, datastore or spec |
| Agent | `gap-interviewer` | Runs the gap interview in its own context |
| Agent | `impact-reviewer` | Checks the current diff and returns a short verdict |
| Hook | SessionStart | Adds a short card about the current repo |
| Hook | PostToolUse | Warns in one line when an edited spec affects other services |
| MCP | `sysgraph` | Runs `sysgraph serve --stdio` |

Everything is kept small so the plugin adds few tokens to each session.
