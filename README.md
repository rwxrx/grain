<div align="center">

# Grain

**The smallest Linux rice.**

Real Linux, with a wallpaper, gaps, rounded borders and themes, on a 1.47-inch screen.<br>
For no good reason.

<img src="docs/grain.gif" width="640" alt="Grain running: system info with a small penguin, then a spinning donut, digital rain and the game of life, changing themes along the way">

[`blood`](#blood) · [Menu](#menu) · [Files](#files) · [Install](#install) · [Use](#use) · [Speed](#speed) · [How it works](#how-it-works) · [Build](#build)

</div>

It runs on the [Waveshare ESP32-C6-LCD-1.47](https://www.waveshare.com/wiki/ESP32-C6-LCD-1.47), a
thumb-sized board that cannot run Linux. So Grain imitates a computer that can. That computer has
12 MB of memory, of which about 340 KB is really in the chip. The rest is a file on the SD card.

| | |
|---|---|
| Start to prompt | about 9 seconds |
| Speed | about 3 million instructions a second |
| Donut | about 10 frames a second |
| `ls /bin` | a little over a second |

*The GIF is Grain's own code running on a computer, which does not have to wait for an SD card. The
numbers in the table are from the board.*

## `blood`
<img src="benchmark/liquid.gif" width="640" alt="Blood drips down Grain's screen, splashes, and fills a pool that tilts from side to side">

Type `blood` and the screen bleeds. It drips from the top, splashes, and fills a pool that tips from side to side
until it gets too full and drains.

It is written in [Blood](https://github.com/anomalyco/blood), a new programming language, and runs at about 15 frames
a second on the board. The code is in `blood/liquid/liquid.blood`. A little C in `guest/rice.c` starts it and stops it
when you press a key.

Three more parts are in Blood: the games ([Menu](#menu)), the text editor ([Files](#files)), and `blood/squeeze.blood`, which keeps Linux's
memory off the slow SD card ([Speed](#speed)). The rest is C++ and C, as on [the main branch](../../tree/main). This
branch is an experiment, and has one thing that `main` does not: `blood` itself. The menu, the games and the tools are the same in both.

## Menu
Tap the BOOT button, or type `menu`. The board's one button is enough for all of it: tap for the next line, hold to
choose. The last line always goes back. On a keyboard, use the arrows, Enter and Q. In the
list of programs, a letter jumps to the next name that starts with it.

![The menu, the list of programs, 2048, blocks, the fire and the stats page, in different themes](docs/menu.png)

| | |
|---|---|
| **Shows** | `donut`, `blood`, `rain`, `fire`, `stars`, `pipes`, `life`, `clock` |
| **Games** | `snake`, `hop`, `2048`, `blocks` |
| **Files** | Write a note, or read, edit, run, keep or delete a file |
| **Tools** | `calc`, `timer`, `stopwatch`, `dice`, and `stats` for what the board is doing right now |
| **Looks** | Theme, screen brightness, and the color of the light |
| **System** | What is running, how much memory is in use, Linux's messages, restart |
| **Programs** | All 129 of them, with a few words on each. Run one as it is, or type what should follow its name |

All of these can be typed too: `snake`, `calc 12.5*3`, `timer 5` (minutes), `theme nord`, `bright 50`, `view notes.txt`.
`commands` prints the list.

`hop` is made for one button. In `snake` a tap turns right, and in `blocks` it drops the piece. `2048` needs a
keyboard. Holding the button leaves a game. Best scores are kept on the card.

## Files
Grain has a folder on the SD card, `/linux/home`. When Linux starts, the files in it are copied to `/root`, which is
where you begin.

| | |
|---|---|
| `edit notes.txt` | Write something. Ctrl-S saves it, on the card too. Ctrl-X leaves. |
| `save` | Copies all the files in `/root` to the card. `save notes.txt` copies one. |
| `card` | Lists the files on the card. `card rm notes.txt` deletes one. |

You can also put the card in a computer and copy files into `/linux/home` yourself. A script that starts with
`#!/bin/sh` can be run as `./name`.

Anything you have not saved is gone when Grain restarts. Folders are not copied, files over 1 MB are not loaded, and
`edit` opens files up to 64 KB.

## Themes
Tokyo Night, Catppuccin, Gruvbox, Nord and Rice Paddy. Hold the button for the next one, or pick one in the menu.

![Four of the themes, with the list of commands and the donut](docs/desktop.png)

## Install
You need the board and an SD card (FAT32). This branch has no downloads, so build the files first
(see [Build](#build)).

- **With [M5Launcher](https://github.com/bmorcelli/Launcher):** copy `grain.bin` to the SD card and
  install it from M5Launcher. It needs about 2.5 MB of free space on the board.
- **On its own:** write `grain-full.bin` to address `0x0` with any ESP32 flashing tool.
  **This replaces everything on the board.**

**If Grain says the SD card did not start,** unplug the board for ten seconds and plug it in again. If
it happens every time you open Grain from M5Launcher, your card can only be started once each time it
gets power. [launcher/](launcher/) explains it and has a fix for M5Launcher.

## Use
- **Tap BOOT** for the [menu](#menu). In a show, a tap leaves it.
- **Hold BOOT** to choose in the menu, to leave a game or the editor, or to stop a program started from the menu.
  Anywhere else, it changes the theme.
- **Type** from a computer over USB, with any serial terminal. Ctrl-N is a tap, Ctrl-B is holding the button, and
  Ctrl-T changes the theme.
- **`led red`** sets the light on the board, and **`temp`** reads the temperature inside the chip.

The two dots at the top right are the SD card: green for reading, red for writing. The box below them
is a map of Linux's memory, lighting up as it is used, and the last box is the speed.

Grain keeps its memory in `/linux/grain.swp` on the card (12 MB) and your files in
`/linux/home`. It leaves everything else on the card alone.

## Speed
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/speed-dark.svg">
  <img src="docs/speed-light.svg" width="720" alt="Start to prompt: v1.0.0 29.0 seconds, v1.1.0 21.6, Blood branch 9.3. SD card reads and writes while starting: 3589, 1581 and 850. Printing the list of commands: 2.1 seconds, 1.3 and 0.6.">
</picture>

Linux's memory does not fit in the chip, so Grain keeps most of it on the SD card. v1.0.0 spent half of its start
waiting for that card. v1.1.0 squeezes memory to keep more of it in the chip, and starts about 7 seconds sooner.

This branch starts in 9.3 seconds. Most of that comes from the C++ and from Linux doing less, not from Blood:

- **The engine is faster.** The part that imitates a RISC-V chip was reorganized, and copying memory is now done by
  the real chip in one go.
- **The card is used less.** Pages are written to it squeezed, several at a time, and the parts of Linux used most are
  read straight from the board's flash.
- **Linux skips a self-test** that it ran at every start.
- **The Blood squeezer** handles runs of zeros together.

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
- **It keeps up.** With the rest of Grain the same, it started just as quickly with either one. Timed alone, Blood's
  squeezer was 4 to 6% behind the C++.

This branch uses the Blood squeezer. `main` and the releases use the C++ one.

## How it works
- `Grain/vm.h` is a RISC-V computer in one file. Its memory is cut into 4 KB pages. About 67 are in RAM,
  and the rest wait on the card.
- `guest/pack.py` puts Linux in the app. The parts used most are left as they are and run straight from the board's
  flash. The others are squeezed, and unpacked when they are needed. `host/count.sh` finds out which are which.
- `Grain/squeeze.h` keeps pages off the card. Blank ones are only remembered, and others are squeezed into
  48 KB of RAM.
- `Grain/desk.h` draws the desktop. The chip has no room for a copy of the picture, so every piece is
  worked out again whenever it changes.
- `guest/rice.c` is the first program Linux starts, and also the donut, the rain and the rest. It is
  66 KB in all, with everything in Blood. The menu, the games' controls and the tools are in `guest/more.h`.
- `Grain/home.h` is how programs inside Linux reach the card's folder, the screen, the button and the light.
- `guest/build.py` makes Linux's first disk, and changes four small parts of Linux to make it faster.
- `Grain/blood.S`, `guest/liquid.S`, `guest/edit.S` and `guest/play.S` are made from the Blood code, so building Grain does not need Blood.

## Build
    linux/build.sh /some/work/folder   # Linux itself, about an hour, once
    ./build.sh                         # grain.bin and grain-full.bin
    blood/to_chip.sh                   # only after changing the squeezer: needs Blood 0.0.28 and LLVM 23
    blood/liquid/to_guest.sh           # only after changing `blood`: the same
    blood/edit/to_guest.sh             # only after changing `edit`: the same
    blood/play/to_guest.sh             # only after changing the games: the same
    host/count.sh                      # after changing what is on Linux's disk; then build again
    test/run.sh                        # starts Linux in the same engine on your computer

The GIF at the top is made by `host/film.cpp`.

## Join in
Grain is a toy, and more toys are welcome. Good first things to make:

- **A theme.** One line of colors in `Grain/desk.h`.
- **A show.** The donut and the rain are short functions in `guest/rice.c`, and the menu's list is in `guest/more.h`.
- **A game.** The four games are in `blood/play/play.blood`.
- **Another board.** The screen, card and button pins are all in `Grain/Grain.ino`.

If it does not start on your board or with your card, please open an issue and say which ones you have.

## Credits
Grain stands on [mini-rv32ima](https://github.com/cnlohr/mini-rv32ima) by Charles Lohr, who showed how
little it takes to run Linux. The donut is after Andy Sloane's donut.c.

Grain's own code is MIT. Linux and BusyBox are GPL-2.0, and their source comes with every release. See
[THIRD_PARTY.md](THIRD_PARTY.md).
