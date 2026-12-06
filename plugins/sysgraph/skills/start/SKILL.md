---
description: Start sysgraph discovery. Checks the GitHub connection, asks which service to discover first, then maps that one service.
disable-model-invocation: true
---

Follow these three steps in order. Stop at the first step that fails.

## 1. Check the GitHub connection

sysgraph reads repositories through the GitHub MCP server (`github` in this plugin), read-only and limited to repositories.

- Call one cheap read tool from the `github` server, for example a repository search limited to 5 results for the user's own repositories.
- If the `github` tools are missing or the call fails with an auth error, stop and tell the user, in this order:
  1. Create a fine-grained personal access token at https://github.com/settings/personal-access-tokens/new with **Repository access** set to the repositories to map, and permissions **Contents: Read-only** and **Metadata: Read-only**. Nothing else.
  2. Set it in the shell that starts Claude Code: `export GITHUB_PERSONAL_ACCESS_TOKEN=<token>`.
  3. Restart Claude Code, check `/mcp` shows `plugin:sysgraph:github` as connected, and run `/sysgraph:start` again.
- Never ask the user to paste the token into the chat.

## 2. Ask which service to start with

If `$ARGUMENTS` names a repository (`owner/repo`) or a service, use it and skip the question.

Otherwise ask one question: "Which service do you want to discover first?" Offer up to 4 repositories from the step 1 result as choices, and accept any `owner/repo` or a path inside a monorepo (`owner/repo:services/orders`). Suggest starting with a service that many others call or that publishes key events. Wait for the answer.

## 3. Discover that one service

Read only what is needed, with `get_file_contents`, and never more than 15 files:

1. The root listing, `README.md`, `CODEOWNERS` (root, `.github/` or `docs/`), and `architecture.yaml` if present.
2. Build files that name the stack: `package.json`, `pom.xml`, `build.gradle*`, `go.mod`, `pyproject.toml`, `requirements.txt`.
3. Specs: `openapi*`, `asyncapi*`, `*.proto` (list first, open at most 3).
4. Deploy files: `Dockerfile`, `docker-compose*`, `k8s/`, `helm/`, `charts/` (list first, open at most 2).
5. Decisions: list `docs/adr/` (or `doc/adr`, `docs/decisions`) and read only the front matter of each ADR.

Do not read source code in this pass, and do not open other repositories.

Then write a draft repo profile, at most 40 lines, with the fields: purpose, shape, stack, interfaces (APIs, events published and consumed), dependencies (services, datastores), deploy, owners, decisions, and gaps. Mark every fact as `found` (with the file it came from) or `inferred`, and list unknowns as gaps.

Show the profile to the user, then ask one question: map the services this one depends on next, fill the gaps now (`/sysgraph:gaps`), or stop here.
