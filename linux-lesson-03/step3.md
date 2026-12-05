# الخطوة 3: عدّ الأخطاء بـ grep

كام سطر فيه `ERROR` (بحروف كبيرة) في `app.log`؟ استخدم `-c` وسجّل الرقم:

`grep -c "ERROR" ~/lab3/logs/app.log > ~/lab3/results/error-count.txt`{{exec}}

`cat ~/lab3/results/error-count.txt`{{exec}}

وكام مرة السيرفر رجّع status 500 في `access.log`؟ لاحظ المسافة قبل وبعد الرقم:

`grep -c " 500 " ~/lab3/logs/access.log > ~/lab3/results/http500-count.txt`{{exec}}

`cat ~/lab3/results/http500-count.txt`{{exec}}

فيه سطور في `app.log` فيها كلمة `error` بحروف صغيرة، وهي مش `ERROR`. جرّب `grep -ci "error"` وشوف الفرق في الرقم. إحنا عايزين الـ `ERROR` بس.

دوس زرار التأكيد: **Check**
