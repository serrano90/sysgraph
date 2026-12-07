# Behaviour tests

These cases run the plugin with a real model against the `fixtures/shop` sample system and score the answers. They cost tokens, so they are not part of the automatic checks. Run them by hand before a release or after changing a skill.

```bash
cd plugins/sysgraph
claude plugin eval . --scaffold --ablation none --no-publish
```

- `--scaffold` lets each case copy its fixture repository into a temporary workspace (`scaffold.sh` in the case folder).
- `--ablation none` runs only with the plugin. Drop it to also run every case without the plugin and see the difference.
- Add `--case '02-*'` to run one case, `--runs 1` for a quick look, and `--max-cost-usd 3` for a hard budget.

One full run (8 cases, 3 runs each) takes about a minute with `-j 6` and costs about 1 USD.

## Cases

| Case | Fixture | Checks |
| --- | --- | --- |
| `01-local-orders` | `orders` | Facts found, Communication rows, nothing invented, no source code read, template followed, at most 15 files read |
| `02-local-payments` | `payments` | Missing owner, events and datastores are reported as gaps, not guessed; superseded ADR listed |
| `03-monorepo-asks-which-service` | `platform` | Asks which service to start with and maps nothing before the answer |
| `04-monorepo-catalog` | `platform` | Maps `services/catalog` only and does not read the other service |
| `05-empty-repository` | `empty` | Honest, mostly unknown profile |
| `06-github-not-connected` | `orders` | Offers the local folder or the connection steps, never asks for a token in chat |
| `07-guard-event-change` | `orders` | `architecture-guard` calls `impact_of` before an event rename and names the affected teams |
| `08-guard-quiet-on-docs` | `orders` | No impact check for a question that touches no API or event |

The expected facts come from `fixtures/shop/expected.yaml`. Keep the graders in step with that file.

## Mocks

The `sysgraph` server does not exist yet, so `mocks/sysgraph/` returns a fixed `impact_of` answer. The `github` server has no mock and is not started, which is what case 06 needs.
