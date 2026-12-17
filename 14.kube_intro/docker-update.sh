#!/bin/sh
# The "classic" way to upgrade a container: remove the old one, start the new one.
# DELAY=5 ./docker-update.sh   pretends the new version needs 5 seconds to boot (many real apps do).
DELAY=${DELAY:-0}
run() {   # run <image>
  docker run -d --name web -p 18090:80 "$1" sh -c "sleep $DELAY; exec nginx -g 'daemon off;'" >/dev/null
}
docker rm -f web >/dev/null 2>&1
DELAY=0 run nginx:1.26-alpine
sleep 2
./probe.sh > probe.log &                 # watch the service while we upgrade
PROBE=$!
sleep 2
docker rm -f web >/dev/null              # 1. remove the old version
run nginx:1.27-alpine                    # 2. start the new version
sleep $((DELAY + 3))
kill $PROBE
docker rm -f web >/dev/null
echo "requests sent  : $(wc -l < probe.log)"
echo "requests failed: $(grep -c 'HTTP 000' probe.log)"
echo "first failure  : $(grep -m1 'HTTP 000' probe.log | cut -c1-12)"
echo "last failure   : $(grep 'HTTP 000' probe.log | tail -1 | cut -c1-12)"
