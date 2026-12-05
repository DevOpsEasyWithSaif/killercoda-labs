#!/bin/bash
F=/srv/project/app.txt
[ -f "$F" ] || { echo "الملف app.txt اتمسح. ارجع للخطوة 3"; exit 1; }
M=$(stat -c %a "$F")
if [ "$M" = "644" ]; then
  echo "الملف لسه 644. ده بسبب umask 022: الـ group بيقرا بس. الحل: chmod 664 أو umask 002 قبل ما تعمل الملف"
  exit 1
fi
G=${M:1:1}
[ $((G & 2)) -ne 0 ] || { echo "الصلاحيات $M والـ group لسه مش بيكتب. المطلوب 664"; exit 1; }
su dev2 -c "echo hello >> $F" 2>/dev/null || { echo "dev2 لسه مش قادر يكتب. جرّب chmod 664 $F"; exit 1; }
exit 0
