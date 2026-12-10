#!/bin/bash
firstcommand=$1
if [ ! -f "$firstcommand" ]; then
echo "Error: File not found"
exit 1
fi

error_count=$(grep -i "error" "$firstcommand" | wc -l)
if [ "$error_count" -gt 2 ]; then
echo "Alert: $firstcommand has $error_count error"
else
echo "Ok: $firstcommand has $error_count errors"
fi
