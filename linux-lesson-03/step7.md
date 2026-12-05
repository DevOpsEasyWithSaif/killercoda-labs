# الخطوة 7: احفظ التقرير بـ tee

عايزين نعرف كام `ERROR` في كل component (web و db). الأمر بيتبني زي الخطوة اللي فاتت، و`tee` بيعرض النتيجة ويحفظها في نفس الوقت:

`grep "ERROR" ~/lab3/logs/app.log | cut -d' ' -f3 | sort | uniq -c | sort -nr | tee ~/lab3/results/report.txt`{{exec}}

لاحظ إنك شفت النتيجة على الشاشة وبرضه اتحفظت:

`cat ~/lab3/results/report.txt`{{exec}}

دوس زرار التأكيد: **Check**
