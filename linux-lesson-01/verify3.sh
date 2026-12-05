#!/bin/bash
B="$HOME/devops/chapter1"
[ -d "$B/week1_backup" ] || { echo "week1_backup مش موجود. استخدم cp -r"; exit 1; }
[ -f "$B/week1/done.txt" ] || { echo "week1/done.txt مش موجود. استخدم mv"; exit 1; }
[ ! -e "$B/week1/todo.txt" ] || { echo "todo.txt لسه موجود في week1. mv بينقل، مش بينسخ"; exit 1; }
[ -f "$B/week1_backup/todo.txt" ] || { echo "النسخة الاحتياطية لازم تفضل فيها todo.txt"; exit 1; }
exit 0
