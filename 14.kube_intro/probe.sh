#!/bin/sh
# Ask a URL 10 times per second and print one line per result. Stop with Ctrl+C.
# usage: ./probe.sh http://localhost:18090/
URL=${1:-http://localhost:18090/}
while true; do
  CODE=$(curl -s -o /dev/null -m 1 -w '%{http_code}' -D /tmp/probe.headers "$URL")
  SERVER=$(grep -i '^server:' /tmp/probe.headers 2>/dev/null | tr -d '\r')
  echo "$(date +%H:%M:%S.%N | cut -c1-12) HTTP $CODE ${SERVER}"
  sleep 0.1
done
