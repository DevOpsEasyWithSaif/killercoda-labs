#!/bin/bash
L="$HOME/lab3"; R="$L/results"; LOG="$L/logs/app.log"; ACC="$L/logs/access.log"
[ -f "$R/failed.txt" ] || { echo "failed.txt مش موجود"; exit 1; }
diff -q "$R/failed.txt" <(grep -n 'login failed' "$LOG") >/dev/null || { echo "النتيجة مش مطابقة. استخدم grep -n على app.log ومن غير فلاتر تانية"; exit 1; }
exit 0
