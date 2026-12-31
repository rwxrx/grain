#!/bin/sh
# Counts which parts of Linux are used, for guest/pack.py: four short sessions, all at once, a few times over.
# Takes about 20 seconds. Run it after changing what is on Linux's disk or ROOM in pack.py, then build again.
set -e
cd "$(dirname "$0")/.."; t=$(mktemp -d); trap 'rm -rf "$t"' EXIT; W=$(printf '\006') # W waits a moment
go() { "$t/run" linux/Image.grain 67 "$2" "$3" 48 $how 2> "$t/$1" > "$t/$1.out" || echo "session $1 failed" >&2; }
sessions() { # what is printed for each page, added up over the sessions
  how=$1; cc -O1 -c -o "$t/kernel.o" Grain/kernel.c; ${CXX:-c++} -O2 -w -fno-strict-aliasing -o "$t/run" host/run.cpp "$t/kernel.o"
  go start '' 9 &
  go commands "ls /bin\\nmenu\\n$W\\n$W${W}q${W}q${W}commands\\nps\\ncat /etc/passwd | sort\\necho hi > a; cp a b; grep h b\\nsave\\ncard\\nfree\\ndate\\nfetch\\nedit a\\n$W$(printf 'x\006\030\030')" 40 &
  go files 'find / -name "*a*" | wc -l; mkdir -p d/e; mv a d; ln -s d f; md5sum /bin/busybox; dmesg | tail -3; df; mount; du /etc; uptime; sed s/a/b/ /etc/passwd; top -b -n1; sleep 1; kill -0 1; id; env; seq 5; od /etc/hostname; for i in 1 2 3; do echo $i; done; ls -lR /sys/class | head; cat /proc/cpuinfo /proc/meminfo /proc/interrupts; dd if=/dev/zero of=z bs=1k count=300; rm -r d z; stats\n'"$W${W}q" 60 &
  go shows "donut\\n$W$W q${W}rain\\n$W$W q${W}snake\\n$W${W}q${W}hop\\n$W  ${W}q${W}2048\\n${W}hjkl${W}q${W}blocks\\n$W  ${W}q${W}fire\\n$W${W}q${W}timer 1s\\n$W$W$W q\\n" 60 &
  wait
  for f in start commands files shows; do grep -E '^[0-9 ]+$' "$t/$f" | tr -s ' \n' '\n\n' | grep . > "$t/$f.n"; done
  paste "$t/start.n" "$t/commands.n" "$t/files.n" "$t/shows.n" | awk '{ print $1 + $2 + $3 + $4 }'
}
python3 guest/pack.py > /dev/null
sessions count > "$t/best" # in how many thirds of a second it was used
# A squeezed page may have to be unpacked more often than that, when memory is short. Learn which ones.
for round in 1 2 3 4; do
  tr '\n' ' ' < "$t/best" | fold -s -w 110 > guest/pages.txt; python3 guest/pack.py > /dev/null; sessions unpacks > "$t/now"
  echo "round $round: $(awk '{ n += $1 } END { print n }' "$t/now") unpacked"
  paste "$t/best" "$t/now" | awk '{ print ($1 > $2 ? $1 : $2) }' > "$t/next"; cp "$t/next" "$t/best"
done
tr '\n' ' ' < "$t/best" | fold -s -w 110 > guest/pages.txt; python3 guest/pack.py
