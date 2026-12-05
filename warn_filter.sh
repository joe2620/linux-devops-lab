#!/bin/bash
service=$1
logfile=$2
matches=$(grep "WARN" "$logfile" | grep -F "[$service]")

echo "Total $service warnings:"
echo "$matches" | wc -l

echo "---Warning Details---"
echo "$matches"
