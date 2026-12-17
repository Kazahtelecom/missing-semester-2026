#!/usr/bin/env bash
set -euo pipefail

script="${1:-./buggy.sh}"
out_file="/tmp/run_until_fail_stdout.log"
err_file="/tmp/run_until_fail_stderr.log"

if [[ ! -x "$script" ]]; then
    echo "Ошибка: файл '$script' не найден или не имеет прав на выполнение." >&2
    exit 1
fi

count=0
while true; do
    count=$((count + 1))
    if ! "$script" > "$out_file" 2> "$err_file"; then
        break
    fi
done

echo "Скрипт завершился с ошибкой на запуске №$count."
echo "--- stdout ---"
cat "$out_file"
echo "--- stderr ---"
cat "$err_file"
