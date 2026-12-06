---
description: Interview the service owner one question at a time to fill the gaps sysgraph found, then propose the answers as a draft PR
disable-model-invocation: true
---

Hand this task to the `gap-interviewer` agent, passing the service name in `$ARGUMENTS` (or the current repo's service when empty).

When the agent returns, show the user the facts it collected and ask whether to open the draft PR. Only on a yes, call the sysgraph `propose_update` tool with those facts.
