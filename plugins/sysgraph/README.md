# sysgraph plugin for Claude Code

Gives Claude the sysgraph architecture map: services, events, owners and decisions (ADRs), so it checks a change against the architecture before making it.

> **Early stage.** The plugin layout is ready; the `sysgraph` CLI and MCP server it calls are still being built. Until then the hooks stay silent and the MCP server will not start.

## Install

```text
/plugin marketplace add serrano90/sysgraph
/plugin install sysgraph@sysgraph
```

To try a local checkout: `claude --plugin-dir ./plugins/sysgraph`.

## Connect GitHub

sysgraph reads your repositories through GitHub's MCP server, read-only and limited to repositories. Create a [fine-grained token](https://github.com/settings/personal-access-tokens/new) with access to the repositories you want to map and only **Contents: Read-only** and **Metadata: Read-only**, then start Claude Code with it set:

```bash
export GITHUB_PERSONAL_ACCESS_TOKEN=<token>
claude
```

Then run `/sysgraph:start`. It asks which service to discover first and maps that service. A local folder with a single service is mapped without the question.

GitHub is optional. Without a token, `/sysgraph:start` offers to map the repository in the folder Claude Code is open in, or shows these steps.

## What's inside

| Part | Name | What it does |
| --- | --- | --- |
| Command | `/sysgraph:start` | Use GitHub or the local folder, ask which service to start with, and map it |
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
| MCP | `github` | GitHub's MCP server, read-only, repositories toolset only |

## Service template

`/sysgraph:start` always describes a service with the same template, so results can be compared and checked:

| Section | Fields |
| --- | --- |
| Header | Purpose, Type, Owner, Lifecycle, Stack |
| Interfaces | APIs, Events |
| Communication | One row per link: direction (inbound or outbound), the other service, sync or async, protocol, the API or event used, and the evidence. Then Datastores |
| Run and deploy | Run, Test, Deploy |
| Decisions | The ADRs that apply |
| Gaps | Every field that is unknown, and where sysgraph looked |

Each value is marked `found` (with the file it came from) or `inferred`, and the profile ends with a completeness score out of 13. When the other side of a link cannot be seen from the repository, it is written as `unknown` and listed as a gap, never guessed.

Everything is kept small so the plugin adds few tokens to each session.
