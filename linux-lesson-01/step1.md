# ‏الخطوة 1: اعمل المسار والملفات

‏اعمل المسار كله بأمر واحد، وادخل جواه، واتأكد إنك في المكان الصح:

`mkdir -p ~/devops/chapter1/week1`{{exec}}

`cd ~/devops/chapter1/week1`{{exec}}

`pwd`{{exec}}

‏بعد كده اعمل 3 ملفات: ⁦`notes.txt`⁩ و ⁦`todo.txt`⁩ وملف مخفي اسمه ⁦`.hidden`⁩:

`touch notes.txt todo.txt .hidden`{{exec}}

`ls`{{exec}}

‏لاحظ إن ⁦`.hidden`⁩ مش ظاهر، لأن اسمه بيبدأ بنقطة. جرّب ⁦`ls -a`⁩ تشوفه.

‏دوس **⁦Check⁩** لما تخلص.
