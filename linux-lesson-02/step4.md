# ‏الخطوة 4: صلّح مشكلة الـ ⁦umask⁩

‏الملف ⁦`644`⁩ بسبب ⁦`umask 022`⁩: الـ ⁦umask⁩ بيشيل صلاحية الكتابة من الـ ⁦group⁩ والـ ⁦others⁩ وقت ما الملف بيتعمل. الفولدر بيدخّل ⁦`dev2`⁩، بس الملف مش بيسمحله يكتب.

‏الحل الأول: غيّر صلاحيات الملف نفسه:

`chmod 664 /srv/project/app.txt`{{exec}}

‏(الحل الدائم: ⁦`umask 002`⁩ قبل ما تعمل الملفات، أو حطه في ⁦`~/.bashrc`⁩ بتاع الـ ⁦user.⁩)

‏جرّب تاني بـ ⁦`dev2`⁩:

`su dev2 -c 'echo hello >> /srv/project/app.txt'`{{exec}}

`cat /srv/project/app.txt`{{exec}}

‏المفروض تشوف ⁦`hello`⁩.

‏دوس **⁦Check⁩**.
