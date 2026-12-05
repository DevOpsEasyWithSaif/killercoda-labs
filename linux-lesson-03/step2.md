# الخطوة 2: دوّر على الملفات بـ find

دوّر في `~/lab3/logs` وسجّل كل نتيجة في ملف جوه `~/lab3/results`. اكتب المسار كامل زي ما هو.

كل ملفات الـ log (بالاسم `*.log`):

`find ~/lab3/logs -name "*.log" > ~/lab3/results/found-logs.txt`{{exec}}

الملفات (مش الفولدرات) الأكبر من 1 ميجا:

`find ~/lab3/logs -type f -size +1M > ~/lab3/results/found-big.txt`{{exec}}

الملفات اللي اتعدلت من أكتر من 7 أيام:

`find ~/lab3/logs -type f -mtime +7 > ~/lab3/results/found-old.txt`{{exec}}

شوف النتايج:

`cat ~/lab3/results/found-*.txt`{{exec}}

لاحظ إن `-name "*.log"` ما جابش `DEBUG.LOG` لأن الحروف الكبيرة مختلفة. جرّب `-iname` لو عايز تشوف الفرق.

دوس زرار التأكيد: **Check**
