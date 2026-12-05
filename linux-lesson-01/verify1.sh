#!/bin/bash
D="$HOME/devops/chapter1/week1"
[ -d "$D" ] || { echo "المسار ~/devops/chapter1/week1 مش موجود. استخدم mkdir -p"; exit 1; }
for f in notes.txt todo.txt .hidden; do
  [ -e "$D/$f" ] || { echo "الملف $f مش موجود جوه week1. اعمله بـ touch"; exit 1; }
done
exit 0
