---
description: Show the architecture map (service map, event flow or ownership map) for a system, domain or service
disable-model-invocation: true
---

Run `sysgraph map $ARGUMENTS --format mermaid` with the Bash tool and show the diagram to the user.

With no argument, show the service map of the current repo's domain. If the diagram has more than 40 nodes, show the domain-level view and tell the user how to expand one domain.
