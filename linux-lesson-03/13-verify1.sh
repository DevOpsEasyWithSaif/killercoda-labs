#!/bin/bash
L="$HOME/lab3"; R="$L/results"; LOG="$L/logs/app.log"; ACC="$L/logs/access.log"
if command -v tree >/dev/null 2>&1; then echo "tree لسه مركّب. امسحه بـ apt purge وبعدين apt autoremove"; exit 1; fi
grep -q " install tree:" /var/log/dpkg.log 2>/dev/null || { echo "مفيش أثر إنك ركّبت tree. ركّبه بـ apt install tree وبعدين امسحه"; exit 1; }
exit 0
