#!/bin/bash
[ -d "$1" ] || exit 1
dir="${1%/}"
mkdir -p "$dir/backups"
for f in "$dir"/*.log; do
    [ -f "$f" ] || continue
    if [ "$(stat -c %s "$f")" -gt 1024 ]; then
        gzip "$f" && mv "$f.gz" "$dir/backups/"
    else
        echo "Skipping small file: ${f##*/}"
    fi
done
