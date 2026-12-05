#!/bin/bash
L="$HOME/lab3"; R="$L/results"; LOG="$L/logs/app.log"; ACC="$L/logs/access.log"
[ -f "$R/error-count.txt" ] || { echo "error-count.txt مش موجود"; exit 1; }
[ "$(tr -d '[:space:]' < "$R/error-count.txt")" == "$(grep -c 'ERROR' "$LOG")" ] || { echo "رقم الـ ERROR غلط. عايز ERROR بحروف كبيرة بس مع -c"; exit 1; }
[ -f "$R/http500-count.txt" ] || { echo "http500-count.txt مش موجود"; exit 1; }
[ "$(tr -d '[:space:]' < "$R/http500-count.txt")" == "$(grep -c ' 500 ' "$ACC")" ] || { echo "رقم الـ 500 غلط. حط مسافة قبل وبعد 500"; exit 1; }
exit 0
