#!/usr/bin/env bash
# Checks that the shop fixture and its expected answers stay in step.
set -u
root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root/fixtures/shop" || exit 1
fail=0
need() { [ -e "$1" ] || { echo "FAIL missing $1"; fail=1; }; }
has()  { grep -q -- "$2" "$1" || { echo "FAIL $1 does not contain: $2"; fail=1; }; }

need expected.yaml
for f in orders/README.md orders/package.json orders/.github/CODEOWNERS orders/openapi/orders.yaml \
         orders/asyncapi/orders.yaml orders/docker-compose.yml orders/src/index.ts \
         payments/go.mod payments/proto/payments.proto platform/CODEOWNERS \
         platform/services/catalog/openapi/catalog.yaml platform/services/notifications/pyproject.toml \
         empty/README.md; do need "$f"; done

for op in createOrder getOrder cancelOrder; do has orders/openapi/orders.yaml "$op"; has expected.yaml "$op"; done
for ev in OrderPlaced OrderCancelled PaymentCaptured; do has orders/asyncapi/orders.yaml "$ev"; has expected.yaml "$ev"; done
for rpc in Capture Refund; do has payments/proto/payments.proto "rpc $rpc"; has expected.yaml "$rpc"; done
has orders/src/index.ts "pineapple-7731"; has expected.yaml "pineapple-7731"
[ -e payments/CODEOWNERS ] || [ -e payments/.github/CODEOWNERS ] && { echo "FAIL payments must have no CODEOWNERS"; fail=1; }

# Every ADR has the front matter fields sysgraph reads.
for adr in */docs/adr/*.md; do
  for key in id: title: status: date: scope:; do has "$adr" "^$key"; done
done

[ "$fail" -eq 0 ] && echo "fixture ok"
exit "$fail"
