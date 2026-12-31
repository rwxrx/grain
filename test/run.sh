#!/bin/sh
# Checks the engine on a computer. With linux/Image.grain there (see build.sh), also boots Linux in it.
set -e
cd "$(dirname "$0")/.."; t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
c="${CXX:-c++} -O2 -Wall -Wno-misleading-indentation -fno-strict-aliasing"
$c -o "$t/random" host/random.cpp; got=$("$t/random"); echo "random programs: $got"
[ "$got" = "$(cat test/random.txt)" ] || { echo "FAILED: expected $(cat test/random.txt)"; exit 1; }
[ -f linux/Image.grain ] || { echo "No linux/Image.grain, so Linux was not tried."; exit 0; }
cc -O1 -c -o "$t/kernel.o" Grain/kernel.c; $c -o "$t/run" host/run.cpp "$t/kernel.o"
"$t/run" linux/Image.grain 85 'uname -a; ls -l /bin | sort | tail -1; echo $((6*7)); donut\n' 45 > "$t/out"
for want in 'Linux grain 6.8.0-rc1' 'busybox' '^42' 'imaginary'; do grep -aq "$want" "$t/out" || { tail -c 3000 "$t/out"; echo "FAILED: no $want"; exit 1; }; done
if grep -aqE 'panic|Unable to allocate|Oops' "$t/out"; then tail -c 3000 "$t/out"; echo FAILED; exit 1; fi
echo "Linux: starts, runs commands, pipes and the donut"
# Files on the card, and the editor: Ctrl-S is \023, Ctrl-X \030, up is an arrow key
"$t/run" linux/Image.grain 67 "$(printf 'sh hello.sh; edit b.txt\\n\006hello world\\n# note\023\006\033[AZ\030\006\030\006cat b.txt; card rm hello.sh; led red; temp; card; edit /; echo $((6*7))\\n')" 25 > "$t/out" 2> "$t/err"
for want in 'hello from the card' 'saved, and on' '^hello world' '41.5 C' '18  b.txt' 'that is not a file' '^42'; do grep -aq "$want" "$t/out" || { tail -c 2000 "$t/out"; echo "FAILED: no $want"; exit 1; }; done
grep -q 'light 400000' "$t/err" && grep -q 'on the card: b.txt, 18 bytes' "$t/err" && ! grep -q 'card: hello.sh' "$t/err" || { cat "$t/err"; echo "FAILED: the card"; exit 1; }
echo "Files: come from the card, are edited, and are kept"
