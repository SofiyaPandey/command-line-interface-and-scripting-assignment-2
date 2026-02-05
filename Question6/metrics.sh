#!/bin/bash

words=$(tr -cs 'a-zA-Z' '\n' < input.txt | tr 'A-Z' 'a-z')

echo "Longest word:"
echo "$words" | awk 'length > max { max = length; word = $0 } END { print word }'

echo "Shortest word:"
echo "$words" | awk 'NR==1 { min = length; word = $0 } length < min { min = length; word = $0 } END { print word }'

echo "Average word length:"
echo "$words" | awk '{ total += length; count++ } END { print total/count }'

echo "Total number of unique words:"
echo "$words" | sort | uniq | wc -l
