#!/bin/bash
L="$HOME/lab3"; R="$L/results"; LOG="$L/logs/app.log"; ACC="$L/logs/access.log"
chk(){ # file, label, expected
  [ -f "$1" ] || { echo "الملف $1 مش موجود. اعمل الأمر واحفظ النتيجة بـ >"; return 1; }
  [ "$(sort "$1")" == "$(printf '%s\n' "$3" | sort)" ] || { echo "نتيجة $2 مش مطابقة. اتأكد من الشرط والمسار (~/lab3/logs) وإنك كتبت -type f لو مطلوب"; return 1; }
}
chk "$R/found-logs.txt" "ملفات log" "$(find "$L/logs" -name '*.log')" || exit 1
chk "$R/found-big.txt" "الملفات الكبيرة" "$(find "$L/logs" -type f -size +1M)" || exit 1
chk "$R/found-old.txt" "الملفات القديمة" "$(find "$L/logs" -type f -mtime +7)" || exit 1
exit 0
