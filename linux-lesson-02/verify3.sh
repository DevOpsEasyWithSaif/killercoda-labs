#!/bin/bash
F=/srv/project/app.txt
[ -f "$F" ] || { echo "الملف app.txt مش موجود. خلّي dev1 يعمله بالأمر اللي في الخطوة"; exit 1; }
[ "$(stat -c %U "$F")" = "dev1" ] || { echo "الملف لازم يكون بتاع dev1. استخدم su dev1 -c ... مش root"; exit 1; }
[ "$(stat -c %G "$F")" = "team" ] || { echo "الـ group بتاع الملف مش team. اتأكد من الخطوة 2 (chmod 2770)"; exit 1; }
exit 0
