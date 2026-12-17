#!/bin/bash
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Использование: $0 <путь_к_файлу>" >&2
    exit 1
fi

target="$1"

if [ -f "$target" ]; then
    echo "Файл '$target' существует."
else
    echo "Файл '$target' не найден."
fi
