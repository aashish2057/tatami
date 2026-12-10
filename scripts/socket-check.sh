#!/bin/sh
set -eu

socket="/tmp/tatami-$(id -u).sock"
if [ ! -S "$socket" ]; then
    echo "tatami is not running: start it first" >&2
    exit 2
fi

failed=0
for delay in 0 0.02 0.05 0.2 0.5 1; do
    reply="$( (sleep "$delay"; printf 'query stats') | nc -U "$socket" 2>/dev/null || true)"
    if [ -n "$reply" ]; then
        echo "request sent ${delay}s after connecting: answered"
    else
        echo "request sent ${delay}s after connecting: no reply"
        failed=1
    fi
done
exit "$failed"
