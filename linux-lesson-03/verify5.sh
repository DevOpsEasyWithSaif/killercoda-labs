#!/bin/bash
L="$HOME/lab3"; R="$L/results"; LOG="$L/logs/app.log"; ACC="$L/logs/access.log"
[ -f "$R/top-ips.txt" ] || { echo "top-ips.txt مش موجود"; exit 1; }
exp=$(grep 'login failed' "$LOG" | cut -d' ' -f5 | sort | uniq -c | sort -nr | head -n 3 | awk '{print $1, $2}')
got=$(awk '{print $1, $2}' "$R/top-ips.txt")
[ "$got" == "$exp" ] || { echo "النتيجة مش مطابقة. لازم sort قبل uniq -c، وبعدين sort -nr وhead -n 3"; exit 1; }
exit 0
