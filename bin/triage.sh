#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <log_file> [min_severity]" >&2
  exit 1
fi

LOG_FILE="$1"
MIN_SEV="${2:-ERROR}"

if [[ ! -f "$LOG_FILE" ]]; then
  echo "Error: file not found: $LOG_FILE" >&2
  exit 2
fi

TOTAL_LINES=$(wc -l < "$LOG_FILE" | tr -d ' ')
ERROR_COUNT=$(grep -cE '\[(ERROR|FATAL)\]' "$LOG_FILE" || true)
WARN_COUNT=$(grep -c '\[WARN\]' "$LOG_FILE" || true)

echo "=== Incident Triage Summary ==="
echo "File: $LOG_FILE"
echo "Total Lines: $TOTAL_LINES"
echo "Warnings: $WARN_COUNT"
echo "Errors/Fatal: $ERROR_COUNT"
echo "--- Matching Entries ($MIN_SEV) ---"

if [[ "$MIN_SEV" == "WARN" ]]; then
  grep -E '\[(WARN|ERROR|FATAL)\]' "$LOG_FILE" || true
else
  grep -E '\[(ERROR|FATAL)\]' "$LOG_FILE" || true
fi
