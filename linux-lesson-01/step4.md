# ‏الخطوة 4: امسح النسخة الاحتياطية بأمان

‏قبل أي ⁦`rm -r`⁩ اتأكد إنك في المكان الصح. مفيش ⁦Recycle Bin⁩ في ⁦Linux⁩:

`pwd`{{exec}}

`ls`{{exec}}

‏المفروض تكون في ⁦`~/devops/chapter1`⁩ وتشوف ⁦`week1`⁩ و ⁦`week1_backup`⁩. دلوقتي امسح النسخة الاحتياطية:

`rm -r week1_backup`{{exec}}

`ls`{{exec}}

‏المفروض تلاقي ⁦`week1`⁩ بس.

‏دوس **⁦Check⁩**.
