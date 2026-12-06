---
description: Check the architecture before changing an API, event, message schema, datastore, OpenAPI/AsyncAPI/proto spec or architecture.yaml. Use before editing any of those, or when a change may affect another service or team.
---

Before you change an API, event, schema, datastore or spec:

1. Call the sysgraph `impact_of` tool on what you are about to change. It lists affected services, owners and the decisions (ADRs) that apply.
2. If nothing outside this repo is affected, go ahead.
3. If other services, teams or accepted decisions are affected, tell the user what and who before you edit, and follow the decisions. Prefer a backward-compatible change.
4. Never edit another team's repo to make your change fit.

Keep this cheap: one `impact_of` call per thing you change, default depth. For a large diff, hand the check to the `impact-reviewer` agent instead.
