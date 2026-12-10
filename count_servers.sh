#!/bin/bash
for logfile in *.log;do

if [ ! -f "$logfile" ];then
echo "Error:No .log files found"
exit 1 
fi

error_count=$(grep -i "error" "$logfile" | wc -l)
if [ "$error_count" -gt 2 ];then
echo "Alert: $logfile has $error_count error"
else
echo "Ok: $logfile has $error_count errors"
fi
done
