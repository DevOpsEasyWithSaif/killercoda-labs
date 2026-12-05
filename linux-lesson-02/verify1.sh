#!/bin/bash
getent group team >/dev/null || { echo "الـ group team مش موجود. استخدم groupadd team"; exit 1; }
for u in dev1 dev2; do
  id "$u" >/dev/null 2>&1 || { echo "الـ user $u مش موجود. استخدم useradd -m"; exit 1; }
  id -nG "$u" | tr ' ' '\n' | grep -qx team || { echo "$u مش في الـ team. استخدم usermod -aG team $u"; exit 1; }
done
exit 0
