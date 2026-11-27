# Ops Log Triage CLI (`Bash` + `Linux` + `Docker`)

Zero-dependency POSIX/Bash incident triage utility and multi-stage Alpine Docker container for rapid root-cause log filtering in brownfield Linux services.

## Features
- Strict `set -euo pipefail` Bash stream filtering with deterministic exit codes.
- Severity threshold filtering (`WARN`, `ERROR`, `FATAL`) and incident count summaries.
- Minimal Alpine-based container image (`Dockerfile`) for portable CI/CD and production execution.

## Quickstart
```bash
./tests/run_tests.sh
docker build -t ops-log-triage . && docker run --rm -v "\$PWD/tests:/data" ops-log-triage /data/sample.log
```
