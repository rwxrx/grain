#!/bin/sh
# Turns play.blood into RISC-V assembly for the Linux inside Grain: guest/play.S
set -e # needs blood 0.0.28 and LLVM 23 (opt, llc) on the PATH
cd "$(dirname "$0")"; o=../out/play; rm -rf $o; mkdir -p $o
blood build play.main --release --emit ir --target wasm32-unknown-unknown -o $o/ir
llvm-link -S $(grep -l '^define.*play_step\|^define.*play_play\.' $o/ir/*.ll) -o $o/all.ll # Blood may spread the games over several files
sed -E -e 's/^target datalayout.*/target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"/' -e 's/^target triple.*/target triple = "riscv32-unknown-none-elf"/' \
 -e 's/"target-cpu"="[^"]*"/"target-cpu"="generic-rv32"/' -e 's/"target-features"="[^"]*"/"target-features"="+m,+a"/' \
 -e 's/"frame-pointer"="[^"]*"/"frame-pointer"="none"/' -e 's/"wasm-export-name"="[^"]*"//' -e '/^@llvm.used/d' -e 's/align 64 #/align 4 #/' -e 's/^attributes #[0-9]+ = \{ /&optsize /' $o/all.ll > $o/guest.ll
opt -vectorize-loops=false -vectorize-slp=false -passes='internalize,globaldce,default<O2>,globaldce' -internalize-public-api-list=play_step $o/guest.ll -S -o $o/guest.opt.ll
llc -O2 -mtriple=riscv32-unknown-none-elf -mattr=+m,+a -target-abi=ilp32 -code-model=medium $o/guest.opt.ll -o ../../guest/play.S
