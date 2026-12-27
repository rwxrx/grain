<div align="center">

# Grain

**The smallest Linux rice.**

Real Linux, with a wallpaper, gaps, rounded borders and themes, on a 1.47-inch screen.<br>
For no good reason.

<img src="docs/grain.gif" width="640" alt="Grain running: system info with a small penguin, then a spinning donut, digital rain and the game of life, changing themes along the way">

[Install](#install) · [Use](#use) · [How it works](#how-it-works) · [Build](#build)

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

## Themes
Tokyo Night, Catppuccin, Gruvbox, Nord and Rice Paddy. Hold the button for the next one.

![Four of the themes, with the menu and the donut](docs/desktop.png)

## Install
You need the board and an SD card (FAT32). Get the files from the [latest release](../../releases/latest).

- **With [M5Launcher](https://github.com/bmorcelli/Launcher):** copy `grain.bin` to the SD card and
  install it from M5Launcher. It needs about 2.4 MB of free space on the board.
- **On its own:** write `grain-full.bin` to address `0x0` with any ESP32 flashing tool.
  **This replaces everything on the board.**

**If Grain says the SD card did not start,** unplug the board for ten seconds and plug it in again. If
it happens every time you open Grain from M5Launcher, your card can only be started once each time it
gets power. [launcher/](launcher/) explains it and has a fix for M5Launcher.

## Use
- **Tap BOOT** for the next program: donut, rain, life, clock, system info.
- **Hold BOOT** for the next theme.
- **Type** from a computer over USB, with any serial terminal. `menu` lists the programs. Ctrl-N is a
  tap, and Ctrl-T changes the theme.

The two dots at the top right are the SD card: green for reading, red for writing. The box below them
is a map of Linux's memory, lighting up as it is used, and the last box is the speed.

Grain keeps its memory in `/linux/grain.swp` on the card (12 MB) and leaves your other files alone.
Files you make inside Linux are gone when it restarts.

## How it works
- `Grain/vm.h` is a RISC-V computer in one file. Its memory is cut into 4 KB pages. About 85 are in RAM,
  and the rest wait on the card. Linux's own code runs straight from the board's flash.
- `Grain/desk.h` draws the desktop. The chip has no room for a copy of the picture, so every piece is
  worked out again whenever it changes.
- `guest/rice.c` is the first program Linux starts, and also the donut, the rain and the rest. It is
  17 KB in all.

## Build
    linux/build.sh /some/work/folder   # Linux itself, about an hour, once
    ./build.sh                         # grain.bin and grain-full.bin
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
