---
description: Scan the current repo (or the repos configured for sysgraph) and report services, events, owners, decisions and gaps
disable-model-invocation: true
---

Run `sysgraph scan $ARGUMENTS` in the project root with the Bash tool.

Then summarise the result for the user in a few lines:

- how many services, APIs, events, datastores and decisions were found
- the completeness score
- the three most important gaps

Do not paste the full report. If `sysgraph` is not installed, tell the user to install it with `npm install -g sysgraph` and stop.
