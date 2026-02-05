#!/usr/bin/env bash

tr -cs 'a-zA-Z' '\n' < input.txt | tr 'A-Z' 'a-z' > words.txt

grep -E '^[aeiou]+$' words.txt > vowels.txt
grep -E '^[^aeiou]+$' words.txt > consonants.txt
grep -E '^[^aeiou][a-z]*[aeiou][a-z]*$' words.txt > mixed.txt
