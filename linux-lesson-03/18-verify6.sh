#!/bin/bash
L="$HOME/lab3"; R="$L/results"; LOG="$L/logs/app.log"; ACC="$L/logs/access.log"
[ -z "$(find "$L/tmp" -name '*.tmp' -size 0)" ] || { echo "لسه فيه ملفات .tmp فاضية"; exit 1; }
[ "$(find "$L/tmp" -name '*.tmp' -size +0 | wc -l)" -eq 3 ] || { echo "مسحت ملفات .tmp فيها بيانات. ابدأ الـ Lab من الأول وراجع بـ ls الأول"; exit 1; }
[ -e "$L/tmp/.keep" ] || { echo "مسحت .keep بالغلط. ابدأ الـ Lab من الأول"; exit 1; }
exit 0
