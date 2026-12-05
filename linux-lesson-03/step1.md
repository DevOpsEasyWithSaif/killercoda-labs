# الخطوة 1: ركّب tree وامسحه

حدّث قايمة الباكجز الأول، وبعدين ركّب البرنامج:

`apt update`{{exec}}

`apt install -y tree`{{exec}}

شوف الفولدر بشكل شجرة:

`tree -L 2 ~/lab3`{{exec}}

دلوقتي امسحه. `remove` بيمسح البرنامج، و`purge` بيمسح معاه ملفات الإعدادات. استخدم purge، وبعدين نضّف الـ dependencies اللي محدش محتاجها:

`apt purge -y tree`{{exec}}

`apt autoremove -y`{{exec}}

اتأكد إن الأمر اختفى:

`which tree`{{exec}}

المفروض مفيش ناتج. وفي Killercoda انت شغال root، فمش محتاج sudo هنا. على سيرفر عادي هتكتب sudo قبل الأوامر دي.

دوس زرار التأكيد: **Check**
