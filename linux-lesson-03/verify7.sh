#!/bin/bash
L="$HOME/lab3"; R="$L/results"; LOG="$L/logs/app.log"; ACC="$L/logs/access.log"
[ -f "$R/report.txt" ] || { echo "report.txt مش موجود. استخدم tee"; exit 1; }
exp=$(grep 'ERROR' "$LOG" | cut -d' ' -f3 | sort | uniq -c | sort -nr | awk '{print $1, $2}' | sort)
got=$(awk '{print $1, $2}' "$R/report.txt" | sort)
[ "$got" == "$exp" ] || { echo "التقرير مش مطابق. هات عمود الـ component (رقم 3) من سطور ERROR وعدّها"; exit 1; }
exit 0
