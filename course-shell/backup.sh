#!/bin/bash
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Использование: $0 <файл>" >&2
    exit 1
fi

src="$1"
today="$(date +%Y-%m-%d)"
base="${src%.*}"
ext="${src##*.}"

if [ "$base" = "$src" ]; then
    dst="${src}_${today}"
else
    dst="${base}_${today}.${ext}"
fi

cp -- "$src" "$dst"
echo "Резервная копия создана: $dst"
