#!/bin/bash

wget https://raw.githubusercontent.com/stephaniehicks/jhustatprogramming2025/refs/heads/main/projects/01-project/students.csv
cat students.csv
head -n 5 students.csv
tail -n 3 students.csv
wc -l students.csv
grep "Math" students.csv
grep "F" students.csv
sort -t, -k3,3n students.csv
tail -n +2 students.csv | cut -d, -f6 | sort | uniq | cat
awk -F, 'NR>1 { sum += $5; count++ } END { if (count) printf "%.2f\n", sum/count }' students.csv
sed 's/\<Math\>/Mathematics/g' students.csv