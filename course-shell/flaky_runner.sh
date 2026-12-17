#!/bin/bash
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Использование: $0 <команда> [аргументы...]" >&2
    exit 1
fi

# Запуск фоновой нагрузки на CPU (если установлена утилита stress)
STRESS_PID=""
if command -v stress >/dev/null 2>&1; then
    stress --cpu 8 >/dev/null 2>&1 &
    STRESS_PID=$!
    trap '[ -n "$STRESS_PID" ] && kill "$STRESS_PID" 2>/dev/null || true' EXIT
fi

LOGFILE="/tmp/test_runs_$(date +%s).log"
echo "Logging to $LOGFILE"

RUN=1
while "$@" > "$LOGFILE" 2>&1; do
    echo "Run $RUN passed"
    ((RUN++))
done

echo "Test failed on run $RUN"
echo "Last 20 lines of output:"
tail -n 20 "$LOGFILE"
echo "Full log: $LOGFILE"
