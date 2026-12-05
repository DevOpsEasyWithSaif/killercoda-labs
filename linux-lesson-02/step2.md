# ‏الخطوة 2: فولدر مشترك بـ 2770

‏اعمل الفولدر وخلّي الـ ⁦group⁩ بتاعه ⁦`team`⁩:

`mkdir /srv/project`{{exec}}

`chown root:team /srv/project`{{exec}}

‏اديله ⁦`2770`⁩. الرقم 2 في الأول هو الـ ⁦setgid⁩:

`chmod 2770 /srv/project`{{exec}}

`ls -ld /srv/project`{{exec}}

‏المفروض تشوف ⁦`drwxrws---`⁩. الـ ⁦`s`⁩ مكان الـ ⁦`x`⁩ بتاع الـ ⁦group⁩ معناها إن أي ملف يتعمل جوه الفولدر هياخد ⁦group⁩ الفولدر (⁦`team`⁩) تلقائي.

‏دوس **⁦Check⁩**.
