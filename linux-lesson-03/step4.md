# الخطوة 4: دوّر على login failed بأرقام السطور

هات كل سطر فيه `login failed` ومعاه رقم السطر (`-n`)، واحفظه:

`grep -n "login failed" ~/lab3/logs/app.log > ~/lab3/results/failed.txt`{{exec}}

شوف أول 5 سطور:

`head -n 5 ~/lab3/results/failed.txt`{{exec}}

وشوف الخطأ اللي حواليه بـ `-C 2` (سطرين قبل وسطرين بعد) على أول نتيجة:

`grep -C 2 -m 1 "login failed" ~/lab3/logs/app.log`{{exec}}

دوس زرار التأكيد: **Check**
