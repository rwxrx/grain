#!/bin/sh
# Checks the engine on a computer. With linux/Image.grain there (see build.sh), also boots Linux in it.
set -e
cd "$(dirname "$0")/.."; t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
c="${CXX:-c++} -O2 -Wall -Wno-misleading-indentation -fno-strict-aliasing"
$c -o "$t/random" host/random.cpp; got=$("$t/random"); echo "random programs: $got"
[ "$got" = "$(cat test/random.txt)" ] || { echo "FAILED: expected $(cat test/random.txt)"; exit 1; }
$c -o "$t/pack" host/pack.cpp; "$t/pack" || { echo "FAILED: the squeezer"; exit 1; }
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
# The menu, a game with a best score, and the small tools. \006 waits, so that each page is there before the next key.
"$t/run" linux/Image.grain 67 "$(printf 'calc "12.5*(3+4)"; calc 10/3; calc 1/0; timer 0; theme nord; bright 50; menu\\n\006j\\n\006jjj\\n\006      \006                \006\006q\006q\006jj\\n\006\\n\0067*6\\n\\n\006q\006q\006cat .scores; card; echo $((6*7))\\n')" 42 > "$t/out" 2> "$t/err"
for want in '^87.5' '^3.3333' 'cannot divide by zero' 'thirty seconds' 'command line' 'fill the rows' 'game over\|best score' '\.scores' '^42'; do grep -aq "$want" "$t/out" || { tail -c 3000 "$t/out"; echo "FAILED: no $want"; exit 1; }; done
grep -q 'theme 3' "$t/err" && grep -q 'brightness 127' "$t/err" && grep -q 'on the card: .scores' "$t/err" || { cat "$t/err"; echo "FAILED: the board"; exit 1; }
echo "Menu: opens, plays a game, keeps the best score, and does sums"
