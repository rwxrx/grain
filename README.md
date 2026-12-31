<div align="center">

# Grain

**The smallest Linux rice.**

Real Linux, with a wallpaper, gaps, rounded borders and themes, on a 1.47-inch screen.<br>
For no good reason.

<img src="docs/grain.gif" width="640" alt="Grain running: system info with a small penguin, then a spinning donut, digital rain and the game of life, changing themes along the way">

[The liquid](#the-liquid) · [Install](#install) · [Use](#use) · [Speed](#speed) · [How it works](#how-it-works) · [Build](#build)

</div>

It runs on the [Waveshare ESP32-C6-LCD-1.47](https://www.waveshare.com/wiki/ESP32-C6-LCD-1.47), a
thumb-sized board that cannot run Linux. So Grain imitates a computer that can. That computer has
12 MB of memory, of which about 340 KB is really in the chip. The rest is a file on the SD card.

| | |
|---|---|
| Start to prompt | about 30 seconds |
| Speed | about 3 million instructions a second |
| Donut | about 10 frames a second |
| `ls` | a few seconds. It gets there. |

*The film is Grain's own code running on a computer, which does not have to wait for an SD card. The
numbers in the table are from the board.*

## The liquid
<img src="benchmark/liquid.gif" width="640" alt="Thick red liquid runs down from the top of Grain's screen and drops into a pool that tilts from side to side">

This is Grain with parts written in [Blood](https://github.com/anomalyco/blood), a new programming language. It is a
private experiment beside [the public Grain](https://github.com/rwxrx/grain).

- **The liquid** (`blood/liquid/liquid.blood`) is a program inside Linux. Type `blood`, or tap BOOT until it comes up.
  Blood works out the drips, the drops and the pool, and writes the text that draws them. It runs at about 14 frames
  a second on the board. A little C in `guest/rice.c` starts it and watches for a key.
- **The squeezer** (`blood/squeeze.blood`) keeps Linux's memory off the slow SD card. See [Speed](#speed).

The film was made on a computer. Everything else is C++ and C, as in the public Grain.

## Themes
Tokyo Night, Catppuccin, Gruvbox, Nord and Rice Paddy. Hold the button for the next one.

![Four of the themes, with the menu and the donut](docs/desktop.png)

## Install
You need the board and an SD card (FAT32). This version has no downloads, so build the files first
(see [Build](#build)).

- **With [M5Launcher](https://github.com/bmorcelli/Launcher):** copy `grain.bin` to the SD card and
  install it from M5Launcher. It needs about 2.4 MB of free space on the board.
- **On its own:** write `grain-full.bin` to address `0x0` with any ESP32 flashing tool.
  **This replaces everything on the board.**

**If Grain says the SD card did not start,** unplug the board for ten seconds and plug it in again. If
it happens every time you open Grain from M5Launcher, your card can only be started once each time it
gets power. [launcher/](launcher/) explains it and has a fix for M5Launcher.

## Use
- **Tap BOOT** for the next program: donut, blood, rain, life, clock, system info.
- **Hold BOOT** for the next theme.
- **Type** from a computer over USB, with any serial terminal. `menu` lists the programs. Ctrl-N is a
  tap, and Ctrl-T changes the theme.

The two dots at the top right are the SD card: green for reading, red for writing. The box below them
is a map of Linux's memory, lighting up as it is used, and the last box is the speed.

Grain keeps its memory in `/linux/grain.swp` on the card (12 MB) and leaves your other files alone.
Files you make inside Linux are gone when it restarts.

## Speed
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/speed-dark.svg">
  <img src="docs/speed-light.svg" width="720" alt="Start to prompt: v1.0.0 29.0 seconds, next version 21.6, Blood build 21.6. SD card reads and writes while starting: 3589, 1581 and 1585. Opening the menu: 2.1 seconds, 1.3 and 1.3.">
</picture>

Linux's memory does not fit in the chip, so Grain keeps most of it on the SD card. v1.0.0 spends half of its start
waiting for that card. The next version, not released yet, squeezes memory to keep more of it in the chip, and starts
about 7 seconds sooner.

[The benchmark page](docs/benchmark.md) has the separate runs, details of each build, and how to test your own board.

### The Blood build
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/blood-dark.svg">
  <img src="docs/blood-light.svg" width="720" alt="A real 4,096-byte page of Linux's memory goes between two red rollers and comes out as 932 bytes, drawn to scale.">
</picture>

Blood is a new, general-purpose programming language that compiles to native code ([official
repo](https://github.com/anomalyco/blood)). It is still early pre-alpha. Grain's squeezer was rewritten in it to see
if it could do a real job on a chip this small. The picture shows that job with a real page of Linux's memory: each
square is 4 bytes, and the grey ones are zeros.

It worked, and it made the C++ better too:

- **It found a bug.** On rare pages, the new C++ squeezer could write past the end of its buffer. Checking it against
  Blood showed this, and it was fixed before any release.
- **It led to a faster squeezer.** The comparison showed that the C++ was compiled for size. Compiled for speed, it
  is about twice as fast.
- **It keeps up.** Grain is just as quick with either one. Timed alone, Blood's squeezer is 4 to 6% behind the C++.

This repo uses the Blood squeezer. The next public version uses the C++ one.

## How it works
- `Grain/vm.h` is a RISC-V computer in one file. Its memory is cut into 4 KB pages. About 67 are in RAM,
  and the rest wait on the card. Linux's own code runs straight from the board's flash.
- `Grain/squeeze.h` keeps pages off the card. Blank ones are only remembered, and others are squeezed into
  48 KB of RAM.
- `Grain/desk.h` draws the desktop. The chip has no room for a copy of the picture, so every piece is
  worked out again whenever it changes.
- `guest/rice.c` is the first program Linux starts, and also the donut, the rain and the rest. It is
  22 KB in all, with the liquid.
- `Grain/blood.S` and `guest/liquid.S` are made from the Blood code, so building Grain does not need Blood.

## Build
    linux/build.sh /some/work/folder   # Linux itself, about an hour, once
    ./build.sh                         # grain.bin and grain-full.bin
    blood/to_chip.sh                   # only after changing the squeezer: needs Blood 0.0.26 and LLVM 23
    blood/liquid/to_guest.sh           # only after changing the liquid: the same
    test/run.sh                        # starts Linux in the same engine on your computer

The film at the top is made by `host/film.cpp`.

## Join in
Grain is a toy, and more toys are welcome. Good first things to make:

- **A theme.** One line of colors in `Grain/desk.h`.
- **A program for the round.** The donut and the rain are short functions in `guest/rice.c`.
- **Another board.** The screen, card and button pins are all in `Grain/Grain.ino`.

If it does not start on your board or with your card, please open an issue and say which ones you have.

## Credits
Grain stands on [mini-rv32ima](https://github.com/cnlohr/mini-rv32ima) by Charles Lohr, who showed how
little it takes to run Linux. The donut is after Andy Sloane's donut.c.

Grain's own code is MIT. Linux and BusyBox are GPL-2.0, and their source comes with every release. See
[THIRD_PARTY.md](THIRD_PARTY.md).
