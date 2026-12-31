#!/bin/sh
# Turns squeeze.blood into RISC-V assembly for the ESP32-C6: Grain/blood.S
set -e # needs blood 0.0.26 and LLVM 23 (opt, llc) on the PATH
cd "$(dirname "$0")"; rm -rf out/ir; mkdir -p out
blood build squeeze.main --release --emit ir --target wasm32-unknown-unknown -o out/ir
f=$(grep -l '^define ccc i32 @blood_pack' out/ir/*.ll)
sed -E -e 's/^target datalayout.*/target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"/' -e 's/^target triple.*/target triple = "riscv32-unknown-none-elf"/' \
 -e 's/"target-cpu"="[^"]*"/"target-cpu"="generic-rv32" "tune-cpu"="sifive-e31"/' -e 's/"target-features"="[^"]*"/"target-features"="+m,+a,+c,+zicsr,+zifencei"/' \
 -e 's/"frame-pointer"="[^"]*"/"frame-pointer"="none"/' -e 's/"wasm-export-name"="[^"]*"//' -e '/^@llvm.used/d' -e 's/align 64 #/align 4 #/' "$f" > out/chip.ll
opt -vectorize-loops=false -vectorize-slp=false -passes='internalize,globaldce,default<O3>,globaldce' -internalize-public-api-list=blood_pack,blood_unpack out/chip.ll -S -o out/chip.opt.ll
llc -O3 -mtriple=riscv32-unknown-none-elf -mattr=+m,+a,+c -target-abi=ilp32 out/chip.opt.ll -o ../Grain/blood.S
