# الخطوة 3: dev1 يعمل ملف وdev2 يحاول يكتب

خلّي `dev1` يعمل ملف جوه الفولدر. هنا بنستخدم `umask 022`، وده الـ default على سيرفرات كتير:

`su dev1 -c 'umask 022 && touch /srv/project/app.txt'`{{exec}}

بص على الملف:

`ls -l /srv/project/app.txt`{{exec}}

لاحظ إن الـ group بتاعه `team` (بسبب الـ `s`)، بس الصلاحيات `-rw-r--r--` يعني `644`. الـ group يقدر يقرا بس.

دلوقتي خلّي `dev2` يحاول يكتب:

`su dev2 -c 'echo hello >> /srv/project/app.txt'`{{exec}}

المفروض تشوف `Permission denied`. الفولدر 2770، و`dev2` في الـ team، وبرضه مش قادر يكتب. السبب في صلاحيات **الملف** نفسه مش الفولدر.

دوس **Check** تكمل للحل.
