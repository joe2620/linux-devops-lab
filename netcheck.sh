#!/bin/bash
LOGFILE="/home/userjoy/linux-devops-lab/netcheck.log"
SITES="/home/userjoy/linux-devops-lab/sites.txt"

if [ ! -f "$SITES" ]; then
  echo "sites.txt not found" >> "$LOGFILE"
  exit 1
fi

while read -r TARGET; do
  [ -z "$TARGET" ] && continue

  TIME=$(date "+%Y-%m-%d %H-%M-%S")
  echo "---Checking $TARGET---"

if nslookup "$TARGET" >/dev/null 2>&1; then
  echo "DNS passed"
else
  echo "DNS failed"
  echo "$TIME | $TARGET | Failed (DNS)" >> "$LOGFILE"
  continue
fi

if ping -c 1 -W 2 "$TARGET" >/dev/null 2>&1; then
  echo "Ping passed"
else
  echo "Ping blocked/failed (checking HTTP anyway...)"
fi

if curl -I -L -f --max-time 5 "$TARGET" >/dev/null 2>&1; then
  echo "Website is up (HTTP passed)"
  echo "$TIME | $TARGET | Up (HTTP)" >> "$LOGFILE"
else
  echo "Website failed to respond"
  echo "$TIME | $TARGET | Failed (HTTP)" >> "$LOGFILE"
  
fi

done < "$SITES"
