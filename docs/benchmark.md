# Benchmark

Three builds of Grain, timed on the same board with the same SD card on 30 December 2026.

- **v1.0.0** is the first release.
- **v1.1.0** adds a squeezer, which compresses Linux's memory to use the SD card less.
- **Blood branch** is this branch. Its squeezer is written in [Blood](https://github.com/anomalyco/blood), a new
  programming language, and its engine, its use of the card and its Linux were made faster as well.
  [What changed](../README.md#speed).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="speed-dark.svg">
  <img src="speed-light.svg" width="720" alt="Start to prompt: v1.0.0 29.0 seconds, v1.1.0 21.6, Blood branch 9.3. SD card reads and writes while starting: 3589, 1581 and 850. Printing the list of commands: 2.1 seconds, 1.3 and 0.6.">
</picture>

## Results
Averages, with each run in brackets. Lower is better.

| | v1.0.0 | v1.1.0 | Blood branch |
|---|---|---|---|
| Start to prompt | **29.0 s** (29.17, 28.81, 28.89) | **21.6 s** (21.83, 21.48, 21.57) | **9.3 s** (9.42, 9.25, 9.25) |
| Waiting for the SD card | **15.0 s** (15.25, 15.00, 14.80) | **6.8 s** (6.87, 6.80, 6.74) | **2.0 s** (2.05, 1.96, 2.00) |
| SD card reads and writes | **3589** (3672, 3568, 3528) | **1581** (1593, 1579, 1570) | **850** (865, 833, 851) |
| List of commands | **2.1 s** (2.31, 2.13, 2.03, 2.17, 2.02) | **1.3 s** (1.40, 1.34, 1.26, 1.30, 1.28) | **0.6 s** (0.65, 0.57, 0.59, 0.61, 0.67) |
| `ls /bin` | **7.2 s** (7.06, 7.20, 7.08, 7.13, 7.33) | **6.5 s** (6.50, 6.42, 6.40, 6.52, 6.66) | **1.7 s** (1.64, 1.76, 1.72, 1.64, 1.60) |

- **Start to prompt** runs from Grain opening to Linux being ready for a command. The two rows below it cover the
  same period.
- **List of commands** is `menu` in v1.0.0 and v1.1.0, and `commands` in the Blood branch, where `menu` now opens
  something to pick from. **`ls /bin`** lists every program, and the Blood branch has more of them. Both are timed over USB, from pressing Enter
  to the next prompt.

v1.1.0 starts about 7 seconds sooner than v1.0.0, because it spends 8 seconds less waiting for the card and about
1 second more on squeezing and other work. The Blood branch saves another 12 seconds: about 5 of them from the card,
and the rest from a faster engine and less work for Linux. `main` has them too, in C++, and
starts in 8.9 seconds in v1.2.0.

Before the menu and the games were added, the Blood branch started in 9.3 s with 797 trips to the card (commit
`ca5d980`).

`grain.bin` used to be 2,612,192 bytes (commit `43a22a6`). It is 94 KB smaller now, and shows and does the same:

- **The wallpaper** takes 27 KB instead of 55. Eight dots next to each other are nearly always close in shade, so one
  shade and a few small steps are enough. Unpacked, it is the same dot for dot.
- **The parts of Linux that are used least** are squeezed, now in its own code too. Unpacking one takes one or two thousandths
  of a second, so only parts that are rarely needed are chosen. Squeezing another 60 KB made the start 0.35 s longer, so
  that was not done.
- **While Linux starts,** the text is drawn 8 times a second instead of 25. This makes up for the time spent unpacking.

The table does not compare the two languages, because much more than the language changed. The next part does.

## C++ against Blood
This was measured before the changes above, with v1.1.0 and a copy of it that differed only in the squeezer's
language. Both started in 21.6 s, with 1,581 and 1,585 trips to the card, so the language made no difference you
would notice.

To see a difference, a second test timed only the squeezer. Both versions
handled the same pages of memory (4 KB each) while Linux was starting. Times are in
millionths of a second (µs).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="squeezer-dark.svg">
  <img src="squeezer-light.svg" width="720" alt="Squeezing one page: C++ 141 microseconds, Blood 150. Unsqueezing one page: C++ 157, Blood 163.">
</picture>

C++ was 6% faster at squeezing and 4% faster at unsqueezing. Each figure averages two starts, with about 4,200 pages
squeezed and 3,500 unsqueezed in each. Every page came back unchanged.

The Blood squeezer has since been changed to handle runs of zeros together. It has not been timed against C++ again.

## Why v1.0.0 is slower
Linux gets 12 MB of memory, but the chip has room for only a small part of it. The rest is kept on the SD card, and
v1.0.0 spent half of its start waiting for it. v1.1.0 avoids the card in three ways:

- A blank page, or one that matches the Linux image in flash, is not saved. Grain only notes which it was.
- Most other pages are squeezed to about a quarter of their size and kept in 48 KB of RAM. The card is used when
  that is full.
- Large files on Linux's first disk are lined up with memory pages, so that more pages match the image.

## Builds
| | v1.0.0 | v1.1.0 | v1.1.0 with Blood squeezer | Blood branch |
|---|---|---|---|---|
| Status | [released](../../../releases/tag/v1.0.0) | [released](../../../releases/tag/v1.1.0) | only for the language test | experiment, on this branch |
| Source | commit `5f324cd` | v1.0.0 and the changes above | v1.1.0, squeezer in Blood 0.0.26 | commit `e4b903c` |
| Built | by GitHub | by hand | by hand | by hand |
| `grain.bin` | 2,315,120 bytes | 2,319,872 bytes | 2,319,760 bytes | 2,518,352 bytes |
| SHA-256 starts with | `2942402252bb7ba5` | `b6a0efeda625942f` | `fef44e0afc250682` | `1b80efc114eeaa1a` |

The v1.1.0 figures come from a copy built by hand before the release, which is the one in this table. The released
`grain.bin` was built by GitHub from the same code (2,319,824 bytes, SHA-256 starts with `7c4929c22cf292ed`). On the
same board it started in 21.5 s.

All of them start from the same Linux 6.8.0-rc1 file, which the Blood branch then changes in four small places
(`guest/build.py`). They use esp32 core 4.0.0 and M5GFX 0.3.2. The Blood code in the branch gives exactly the same result
with Blood 0.0.26 and 0.0.28.

## Run it yourself
The board was a Waveshare ESP32-C6-LCD-1.47 at 160 MHz, with Grain installed next to M5Launcher. Your times will
depend on your SD card. With Grain open and pyserial installed:

    python3 host/bench.py /dev/ttyACM0

It restarts the board three times, then runs each command five times. The squeezer test needed a special build and is
not part of the script.
