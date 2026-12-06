---
description: Write an Architecture Decision Record (ADR) in the sysgraph format, with the services, events and domains it applies to. Use when the user wants to record or change an architecture decision.
---

Write a new ADR as a Markdown file with this front matter:

```yaml
---
id: ADR-NNNN            # next free number
title: <short decision>
status: proposed        # proposed | accepted | deprecated | superseded
date: <today, YYYY-MM-DD>
deciders: [<team>]
scope:
  domains: []
  services: []
  events: []
supersedes:             # optional, an earlier ADR id
---
```

Then three sections: `## Context`, `## Decision`, `## Consequences`.

Where it goes:

- A decision for this repo only: `docs/adr/NNNN-<slug>.md` in this repo.
- A decision that spans repos, domains or the whole organisation: the catalog repo's `decisions/` folder, through the sysgraph `propose_update` tool.

Fill `scope` with real names from the map: check them with the sysgraph `search` tool. Use `get_decisions` first to find decisions this one may replace. Keep the ADR under one page.
