# ‏الخطوة 1: اعمل الـ ⁦users⁩ والـ ⁦group⁩

‏اعمل ⁦group⁩ اسمه ⁦`team`⁩:

`groupadd team`{{exec}}

‏اعمل ⁦user⁩ ⁦`dev1`⁩ و ⁦user⁩ ⁦`dev2`⁩، وكل واحد معاه ⁦home⁩ و⁦shell⁩:

`useradd -m -s /bin/bash dev1`{{exec}}

`useradd -m -s /bin/bash dev2`{{exec}}

‏حط الاتنين في الـ ⁦`team`⁩ (الـ ⁦`-aG`⁩ بتضيف من غير ما تمسح الـ ⁦groups⁩ القديمة):

`usermod -aG team dev1`{{exec}}

`usermod -aG team dev2`{{exec}}

‏اتأكد:

`id dev1`{{exec}}

`id dev2`{{exec}}

‏دوس **⁦Check⁩**.
