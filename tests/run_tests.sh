#!/usr/bin/env bash
set -euo pipefail

OUT_ERR=$(./bin/triage.sh tests/sample.log ERROR)
echo "$OUT_ERR" | grep -q "Total Lines: 4"
echo "$OUT_ERR" | grep -q "Warnings: 1"
echo "$OUT_ERR" | grep -q "Errors/Fatal: 2"
echo "$OUT_ERR" | grep -q "idempotency lease lock timeout"
! echo "$OUT_ERR" | grep -q "retry budget at 75%"

OUT_WARN=$(./bin/triage.sh tests/sample.log WARN)
echo "$OUT_WARN" | grep -q "retry budget at 75%"

echo "All Bash & Docker log triage tests passed."
