#!/bin/sh
# Builds Grain from linux/Image: grain.bin for M5Launcher, and grain-full.bin for an empty board.
# Needs arduino-cli with esp32:esp32@4.0.0 and M5GFX@0.3.2. ARDUINO_CLI and RISCV_GCC can point elsewhere.
set -e
cd "$(dirname "$0")"; out=${1:-build}; mkdir -p "$out"
python3 guest/build.py; python3 guest/pack.py
${ARDUINO_CLI:-arduino-cli} compile -b esp32:esp32:esp32c6:CDCOnBoot=cdc,PartitionScheme=huge_app --library "$PWD/lib/SD" --build-path "$out" Grain
cp "$out/Grain.ino.bin" grain.bin; cp "$out/Grain.ino.merged.bin" grain-full.bin
