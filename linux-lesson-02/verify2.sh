#!/bin/bash
[ -d /srv/project ] || { echo "الفولدر /srv/project مش موجود"; exit 1; }
[ "$(stat -c %G /srv/project)" = "team" ] || { echo "الـ group بتاع الفولدر لازم يكون team. استخدم chown root:team /srv/project"; exit 1; }
M=$(stat -c %a /srv/project)
[ "$M" = "2770" ] || { echo "الصلاحيات دلوقتي $M والمطلوب 2770. استخدم chmod 2770 /srv/project"; exit 1; }
exit 0
