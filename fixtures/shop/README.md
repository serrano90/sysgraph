# shop fixture

A small made-up system used to test sysgraph. It is not real code and is not meant to run.

| Folder | Stands for | What it tests |
| --- | --- | --- |
| `orders/` | A TypeScript service with HTTP and event APIs, a database and two ADRs | The full happy path |
| `payments/` | A Go gRPC service with no owners file and a superseded ADR | Reporting gaps, ignoring old decisions |
| `platform/` | A monorepo with two services | Finding services inside one repo |
| `empty/` | A repo with only a README | Reporting unknowns instead of guessing |

`expected.yaml` holds the correct answers. `orders/src/index.ts` contains a marker string that must never show up in a discovery result, because the first pass does not read source code.
