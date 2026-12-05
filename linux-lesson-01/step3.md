‏# الخطوة 3: انسخ الفولدر وغيّر اسم ملف

‏اطلع فولدر واحد لفوق، وانسخ الفولدر كله باسم نسخة احتياطية. لازم الخيار بتاع النسخ المتكرر عشان تنسخ فولدر:

`cd ~/devops/chapter1`{{exec}}

`cp -r week1 week1_backup`{{exec}}

بعد كده غيّر اسم ملف ⁧todo.txt⁩ لـ ⁧done.txt⁩ جوه ⁧week1⁩:

`mv week1/todo.txt week1/done.txt`{{exec}}

`ls week1 week1_backup`{{exec}}

النسخة الاحتياطية لسه فيها ⁧todo.txt⁩، لأنها اتعملت قبل ما نغيّر الاسم.

دوس زرار التأكيد: **⁧Check⁩**
