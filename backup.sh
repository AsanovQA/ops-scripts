#!/usr/bin/env bash

set -euo pipefail

cleanup() {
    echo "Backup failed on line $1" >&2
    rm -f "${archive:-}"
}
trap 'cleanup $LINENO' ERR

if [ $# -ne 2 ]; then
    echo "Usage: $0 <source_dir> <dest_dir>" >&2
    exit 1
fi
src="$1"
if [ ! -d "$src" ]; then
    echo "Source not found: $src" >&2
    exit 1
fi
dest="$2"
mkdir -p "$dest"
name="$(basename "$src")"
tmstmp="$(date +%F_%H%M%S)"
archive="${dest}/${name}_${tmstmp}.tar.gz"
dir="$(dirname "$src")"
tar -czf "$archive" -C "$dir" "$name"
find "$dest" -name "*.tar.gz" -mtime +7 -type f -delete
echo "Backup created:: $archive" 
exit 0

