#!/usr/bin/env bash

log_file="${LOG_FILE:-$HOME/ops-scripts/healthcheck.log}"

if [ $# -ne 1 ]; then
    echo "Usage: $0 <url>"
    exit 1
fi
url="$1"
code=$(curl "$url" -s -w "%{http_code}" -o /dev/null --max-time 10)
if [ "$code" != "200" ]; then
    echo "$(date '+%F %T') FAIL $url $code" | tee -a "$log_file"
    exit 1
else
    echo "$(date '+%F %T') OK $url $code" | tee -a "$log_file"
    exit 0
fi
