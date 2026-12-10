#!/usr/bin/env bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <access_log>" >&2
    exit 1
fi
file="$1"
if [ ! -f "$file" ]; then
    echo "File not found: $file" >&2
    exit 1
fi
ip=$(awk '{print $1}' "$file" | sort | uniq -c | sort -rn | head -10)
url=$(awk '{print $7}' "$file" | sort | uniq -c | sort -rn | head -10)

echo -e "Top 10 IP: \n$ip"
echo -e "Top 10 URL: \n$url"
