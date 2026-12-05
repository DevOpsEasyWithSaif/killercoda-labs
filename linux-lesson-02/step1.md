# ‏الخطوة 1: اعمل الـ ⁧users⁩ والـ ⁧group

‏⁧اعمل جروب اسمه ⁧team⁩:⁩

`groupadd team`{{exec}}

‏⁧اعمل حسابين، ⁧dev1⁩ و ⁧dev2⁩، وكل واحد معاه ⁧home⁩ و ⁧shell⁩:⁩

`useradd -m -s /bin/bash dev1`{{exec}}

`useradd -m -s /bin/bash dev2`{{exec}}

‏⁧حط الاتنين في الـ ⁧team⁩. الخيار ⁧-aG⁩ بيضيف من غير ما يمسح الجروبات القديمة:⁩

`usermod -aG team dev1`{{exec}}

`usermod -aG team dev2`{{exec}}

‏⁧اتأكد:⁩

`id dev1`{{exec}}

`id dev2`{{exec}}

‏⁧دوس زرار التأكيد: **⁧Check⁩**⁩
