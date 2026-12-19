#!/usr/bin/env bash
set -euo pipefail

# Рекурсивно выводит файлы в порядке убывания времени изменения (свежие сверху).
# При передаче --latest выводит только один последний изменённый файл.

latest_only=false
if [[ "${1:-}" == "--latest" ]]; then
    latest_only=true
    shift
fi

target_dir="${1:-.}"

if [[ ! -d "$target_dir" ]]; then
    echo "Ошибка: каталог '$target_dir' не найден." >&2
    exit 1
fi

if [[ "$latest_only" == true ]]; then
    find "$target_dir" -type f -printf '%T@\t%p\n' | sort -nr | head -n 1 | cut -f2-
else
    find "$target_dir" -type f -printf '%T@\t%p\n' | sort -nr | cut -f2-
fi
