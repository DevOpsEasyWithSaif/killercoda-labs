#!/bin/bash
F="$HOME/devops/chapter1/week1/notes.txt"
[ -f "$F" ] || { echo "notes.txt مش موجود"; exit 1; }
[ "$(sed -n 1p "$F")" = "line one" ] || { echo "السطر الأول لازم يكون: line one"; exit 1; }
[ "$(sed -n 2p "$F")" = "line two" ] || { echo "السطر التاني مش موجود. استخدمت > بدل >> ؟"; exit 1; }
[ "$(wc -l < "$F")" -eq 2 ] || { echo "الملف لازم يكون فيه سطرين بالظبط"; exit 1; }
exit 0
