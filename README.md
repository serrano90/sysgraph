# sysgraph

**A living architecture map of your distributed system, shared with every AI agent.**

sysgraph discovers your services, events and team ownership, keeps the map up to date as code changes, and publishes it as a shared source of truth that any AI agent can query to make changes that respect your architecture.

> **Status: early stage.** sysgraph is being designed in the open. Nothing is released yet, and everything below is planned.

## Why

In a distributed system, the architecture is spread across code, specs, wikis and people's heads. AI coding agents only see the repository in front of them, so they can make changes that compile but break a boundary or a contract.

sysgraph gives every agent and every team the same, current view of the system.

## What it will do

- **Discover** services, APIs, events and owners from your code and specs.
- **Map** dependencies, event flows and team ownership as diagrams.
- **Share** the map with any AI agent (Claude, Cursor, Copilot and others) through an MCP server.
- **Check** changes against the architecture rules your team agreed on.

## Planned usage

```bash
sysgraph scan    # discover services, events and owners
sysgraph map     # draw the diagrams and team map
sysgraph serve   # share the map with AI agents over MCP
sysgraph check   # check a change against your rules
```

## Claude Code plugin

sysgraph ships as a Claude Code plugin from this repo:

```text
/plugin marketplace add serrano90/sysgraph
/plugin install sysgraph@sysgraph
```

See [plugins/sysgraph](plugins/sysgraph/README.md) for what it includes.

## Contributing

Ideas, use cases and feedback are welcome. Open an issue, and see [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[Apache License 2.0](LICENSE)
