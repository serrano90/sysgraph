#!/usr/bin/env bash
# Copies one fixture repository into the eval workspace (the current directory).
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp -R "$here/../../../../fixtures/shop/platform/." .
