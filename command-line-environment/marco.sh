#!/usr/bin/env bash

# Загружайте этот файл через `source marco.sh`, чтобы функции
# выполнялись в текущей оболочке и могли менять её рабочий каталог.

marco() {
    export MARCO_DIR="$PWD"
}

polo() {
    if [[ -z "${MARCO_DIR:-}" ]]; then
        echo "Сначала выполните marco, чтобы сохранить каталог." >&2
        return 1
    fi

    cd "$MARCO_DIR" || return 1
}
