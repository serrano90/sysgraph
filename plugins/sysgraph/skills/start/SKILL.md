---
description: Start sysgraph discovery. Uses GitHub when connected, otherwise asks to connect it or use the local folder, then asks which service to discover first and maps it.
disable-model-invocation: true
---

Follow these three steps in order. Stop at the first step that fails.

## 1. Find a source: GitHub or the local folder

sysgraph can read a service from two sources. Pick one before anything else.

- **GitHub** (`github` MCP server in this plugin, read-only, repositories only). Check it with one cheap read call, for example a repository search limited to 5 results.
- **Local folder**: the project folder Claude Code is open in, read with the Read, Glob and Grep tools. No token or network is needed.

Choose like this:

1. If the user named a source in `$ARGUMENTS` (`local`, a path, or `owner/repo`), use it.
2. If the `github` tools work, use GitHub. If the current folder is also a git repository, mention that it can be mapped locally instead.
3. If the `github` tools are missing or fail with an auth error, do not stop. Ask the user one question with two choices:
   - **Use the local folder**: map the repository that is open now. Recommend this when the current folder has a README, build file or `architecture.yaml`.
   - **Connect GitHub**: show these steps, then stop until they run `/sysgraph:start` again:
     1. Create a fine-grained personal access token at https://github.com/settings/personal-access-tokens/new with **Repository access** set to the repositories to map, and permissions **Contents: Read-only** and **Metadata: Read-only**. Nothing else.
     2. Set it in the shell that starts Claude Code: `export GITHUB_PERSONAL_ACCESS_TOKEN=<token>`.
     3. Restart Claude Code and check `/mcp` shows `plugin:sysgraph:github` as connected.
4. Never ask the user to paste a token into the chat.

Say in one line which source you are using.

## 2. Ask which service to start with

If `$ARGUMENTS` names a repository (`owner/repo`) or a service, use it and skip the question.

Otherwise ask one question: "Which service do you want to discover first?" With GitHub, offer up to 4 repositories from the step 1 result as choices, and accept any `owner/repo` or a path inside a monorepo (`owner/repo:services/orders`). With the local folder, offer the current repository, or its service folders if it is a monorepo (look for `services/`, `apps/`, `packages/` or several build files). Suggest starting with a service that many others call or that publishes key events. Wait for the answer.

## 3. Discover that one service

Read only what is needed, with `get_file_contents` on GitHub or Read and Glob in the local folder, and never more than 15 files:

1. The root listing, `README.md`, `CODEOWNERS` (root, `.github/` or `docs/`), and `architecture.yaml` if present.
2. Build files that name the stack: `package.json`, `pom.xml`, `build.gradle*`, `go.mod`, `pyproject.toml`, `requirements.txt`.
3. Specs: `openapi*`, `asyncapi*`, `*.proto` (list first, open at most 3).
4. Deploy files: `Dockerfile`, `docker-compose*`, `k8s/`, `helm/`, `charts/` (list first, open at most 2).
5. Decisions: list `docs/adr/` (or `doc/adr`, `docs/decisions`) and read only the front matter of each ADR.

Do not read source code in this pass, and do not open other repositories or folders outside the chosen one.

Then write a draft repo profile, at most 40 lines, with the fields: purpose, shape, stack, interfaces (APIs, events published and consumed), dependencies (services, datastores), deploy, owners, decisions, and gaps. Mark every fact as `found` (with the file it came from) or `inferred`, and list unknowns as gaps.

Show the profile to the user, then ask one question: map the services this one depends on next, fill the gaps now (`/sysgraph:gaps`), or stop here.
