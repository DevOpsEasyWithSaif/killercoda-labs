#!/bin/bash
B="$HOME/devops/chapter1"
[ ! -e "$B/week1_backup" ] || { echo "week1_backup لسه موجود. استخدم rm -r week1_backup"; exit 1; }
[ -f "$B/week1/done.txt" ] && [ -f "$B/week1/notes.txt" ] || { echo "اتأكد إن week1 لسه فيه شغلك. يمكن مسحت الفولدر الغلط؟ ابدأ الـ Lab من الأول"; exit 1; }
exit 0
