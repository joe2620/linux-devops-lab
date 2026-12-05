#!/bin/bash

if [ $# -lt 2 ]; then
  echo "Usage: ./warn_filter.sh <service> <logfile>"
  exit 1
fi

service=$1
logfile=$2

if [ ! -f "$logfile" ]; then
  echo "Error: Log file '$logfile' not found."
  exit 1
fi

matches=$(grep "WARN" "$logfile" | grep -F "[$service]")

echo "Total $service warnings:"
echo "$matches" | wc -l

echo "---Warning Details---"
echo "$matches"
