#!/usr/bin/env bash

# Загружайте через `source pidwait.sh`, чтобы использовать функцию `pidwait <pid>`.

pidwait() {
    if [[ -z "${1:-}" ]]; then
        echo "Использование: pidwait <pid>" >&2
        return 1
    fi

    local pid="$1"
    while kill -0 "$pid" 2>/dev/null; do
        sleep 1
    done
}
