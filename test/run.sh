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
