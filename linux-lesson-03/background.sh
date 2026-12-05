#!/bin/bash
L="$HOME/lab3"
rm -rf "$L"
mkdir -p "$L/logs/archive/backup" "$L/tmp" "$L/results" "$L/backup/2026-11" "$L/backup/2026-12"

# app.log: 1500 lines. Format: DATE TIME [component] LEVEL message
# login failed lines (every 17th line, 86 total) carry the IP as field 5
awk 'BEGIN{
  split("web db cache", C, " ");
  split("203.0.113.7 198.51.100.23 192.0.2.99 203.0.113.45 198.51.100.8", IP, " ");
  for (i = 1; i <= 1500; i++) {
    s = i * 57;
    ts = sprintf("2026-12-01 %02d:%02d:%02d", int(s/3600), int((s%3600)/60), s%60);
    if (i % 17 == 0 && i <= 1462) {
      k = i / 17;
      if (k <= 40) ip = IP[1]; else if (k <= 65) ip = IP[2]; else if (k <= 80) ip = IP[3]; else if (k <= 84) ip = IP[4]; else ip = IP[5];
      printf "%s [auth] WARN %s login failed user=admin\n", ts, ip;
    } else if (i % 10 == 0) {
      printf "%s [%s] ERROR connection timeout after 30s\n", ts, (i % 30 == 0 ? "db" : "web");
    } else if (i % 7 == 0) {
      printf "%s [db] WARN slow query took 2100ms\n", ts;
    } else if (i % 101 == 0) {
      printf "%s [cache] INFO recovered from error automatically\n", ts;
    } else {
      printf "%s [%s] INFO request handled\n", ts, C[(i % 3) + 1];
    }
  }
}' > "$L/logs/app.log"

# access.log: 400 lines, ten of them with status 500
awk 'BEGIN{
  split("/ /login /api/users /api/orders /static/app.js", P, " ");
  for (i = 1; i <= 400; i++) {
    s = i * 200;
    st = (i % 40 == 0) ? 500 : 200;
    printf "10.0.0.%d - - [01/Dec/2026:%02d:%02d:%02d] \"GET %s HTTP/1.1\" %d %d\n", (i % 20) + 1, int(s/3600), int((s%3600)/60), s%60, P[(i % 5) + 1], st, 1000 + i;
  }
}' > "$L/logs/access.log"

# a big file (about 2 MB), an uppercase .LOG and a non-log file
head -c 2200000 /dev/zero | tr '\0' 'x' | fold -w 100 > "$L/logs/big.log"
echo "debug session" > "$L/logs/DEBUG.LOG"
echo "remember to rotate logs" > "$L/logs/notes.txt"

# old files (30+ days)
for f in logs/old.log logs/archive/2026-10.log logs/archive/2026-09.log logs/archive/backup/2026-08.log; do
  echo "old entry" > "$L/$f"
  touch -d "40 days ago" "$L/$f"
done

# tmp: three empty .tmp, three with content, one empty .keep that must stay
touch "$L/tmp/a.tmp" "$L/tmp/b.tmp" "$L/tmp/c.tmp" "$L/tmp/.keep"
echo "data" > "$L/tmp/d.tmp"; echo "data" > "$L/tmp/e.tmp"; echo "data" > "$L/tmp/f.tmp"

touch /tmp/lab3-ready
