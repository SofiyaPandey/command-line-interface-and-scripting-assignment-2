#!/bin/bash

# Check argument count
if [ $# -ne 1 ]; then
    echo "Error: Please provide a log file name."
    exit 1
fi

logfile=$1

# Check file existence and readability
if [ ! -r "$logfile" ]; then
    echo "Error: File does not exist or is not readable."
    exit 1
fi

total=$(wc -l < "$logfile")
info=$(grep -c " INFO " "$logfile")
warning=$(grep -c " WARNING " "$logfile")
error=$(grep -c " ERROR " "$logfile")
latest_error=$(grep " ERROR " "$logfile" | tail -n 1)

date=$(date +%Y-%m-%d)
report="logsummary_$date.txt"

{
echo "Log Summary Report"
echo "------------------"
echo "Total log entries: $total"
echo "INFO messages: $info"
echo "WARNING messages: $warning"
echo "ERROR messages: $error"
echo
echo "Most recent ERROR:"
echo "$latest_error"
} > "$report"

cat "$report"
