#!/bin/bash

echo "Files only in dirA:"
ls dirA > /tmp/a.txt
ls dirB > /tmp/b.txt
comm -23 <(sort /tmp/a.txt) <(sort /tmp/b.txt)

echo
echo "Files only in dirB:"
comm -13 <(sort /tmp/a.txt) <(sort /tmp/b.txt)

echo
echo "Comparing common files:"
for file in $(comm -12 <(sort /tmp/a.txt) <(sort /tmp/b.txt))
do
    if cmp -s dirA/$file dirB/$file
    then
        echo "$file : SAME"
    else
        echo "$file : DIFFERENT"
    fi
done
