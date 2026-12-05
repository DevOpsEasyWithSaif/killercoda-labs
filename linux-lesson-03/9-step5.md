# الخطوة 5: اعرف أكتر 3 IP بـ pipe

كل سطر `login failed` فيه الـ IP في العمود الخامس. ابني الأمر مرحلة مرحلة وشغّل بعد كل مرحلة:

`grep "login failed" ~/lab3/logs/app.log | cut -d' ' -f5 | head -n 3`{{exec}}

بعدين رتّب وعدّ المكرر. لازم `sort` قبل `uniq -c`:

`grep "login failed" ~/lab3/logs/app.log | cut -d' ' -f5 | sort | uniq -c | sort -nr`{{exec}}

دلوقتي هات أكتر 3 بس واحفظهم:

`grep "login failed" ~/lab3/logs/app.log | cut -d' ' -f5 | sort | uniq -c | sort -nr | head -n 3 > ~/lab3/results/top-ips.txt`{{exec}}

`cat ~/lab3/results/top-ips.txt`{{exec}}

دوس زرار التأكيد: **Check**
