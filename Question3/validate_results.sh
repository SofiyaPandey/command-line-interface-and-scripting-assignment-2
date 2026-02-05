#!/bin/bash

failed_one=0
passed_all=0

while IFS=',' read -r roll name m1 m2 m3
do
    fail_count=0

    if [ "$m1" -lt 33 ]; then
        fail_count=$((fail_count+1))
    fi
    if [ "$m2" -lt 33 ]; then
        fail_count=$((fail_count+1))
    fi
    if [ "$m3" -lt 33 ]; then
        fail_count=$((fail_count+1))
    fi

    if [ "$fail_count" -eq 1 ]; then
        echo "Failed in exactly one subject: $name"
        failed_one=$((failed_one+1))
    elif [ "$fail_count" -eq 0 ]; then
        echo "Passed all subjects: $name"
        passed_all=$((passed_all+1))
    fi

done < marks.txt

echo
echo "Total students failed in exactly one subject: $failed_one"
echo "Total students passed all subjects: $passed_all"
