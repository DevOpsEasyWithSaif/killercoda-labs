#!/bin/bash
L="$HOME/lab3"; R="$L/results"; LOG="$L/logs/app.log"; ACC="$L/logs/access.log"
[ -s "$L/commands.md" ] || { echo "commands.md مش موجود أو فاضي"; exit 1; }
[ "$(grep -cE 'apt|find|grep' "$L/commands.md")" -ge 5 ] || { echo "الملف محتاج 5 أوامر على الأقل من apt و find و grep"; exit 1; }
exit 0
