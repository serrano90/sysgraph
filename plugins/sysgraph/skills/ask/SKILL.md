---
description: Answer a question about the architecture (who owns X, who consumes an event, what breaks if Y changes) from the sysgraph map
disable-model-invocation: true
---

Answer the question in `$ARGUMENTS` using the sysgraph MCP tools, not by reading other repositories.

- Start with the narrowest tool: `find_owner`, `get_event`, `get_service` or `impact_of`.
- Use `search` only when you do not know the exact name.
- Keep the default depth and page size; ask for `detail=true` only when the short answer is not enough.

Answer in a few sentences and name the source and scan time sysgraph returned. If a fact is marked inferred or unknown, say so.
