#!/bin/sh
# Turns liquid.blood into RISC-V assembly for the Linux inside Grain: guest/liquid.S
set -e # needs blood 0.0.28 and LLVM 23 (opt, llc) on the PATH
cd "$(dirname "$0")"; o=../out/liquid; rm -rf $o; mkdir -p $o
blood build liquid.main --release --emit ir --target wasm32-unknown-unknown -o $o/ir
f=$(grep -l '^define ccc i32 @liquid_frame' $o/ir/*.ll)
sed -E -e 's/^target datalayout.*/target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"/' -e 's/^target triple.*/target triple = "riscv32-unknown-none-elf"/' \
 -e 's/"target-cpu"="[^"]*"/"target-cpu"="generic-rv32"/' -e 's/"target-features"="[^"]*"/"target-features"="+m,+a"/' \
 -e 's/"frame-pointer"="[^"]*"/"frame-pointer"="none"/' -e 's/"wasm-export-name"="[^"]*"//' -e '/^@llvm.used/d' -e 's/align 64 #/align 4 #/' "$f" > $o/guest.ll
opt -vectorize-loops=false -vectorize-slp=false -passes='internalize,globaldce,default<O2>,globaldce' -internalize-public-api-list=liquid_frame $o/guest.ll -S -o $o/guest.opt.ll
llc -O2 -mtriple=riscv32-unknown-none-elf -mattr=+m,+a -target-abi=ilp32 -code-model=medium $o/guest.opt.ll -o ../../guest/liquid.S
