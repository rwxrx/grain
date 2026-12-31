# Benchmark

Three versions of Grain, timed on the same board with the same SD card on 30 and 31 December 2026.

- **v1.0.0** is the first release.
- **v1.1.0** adds a squeezer, which compresses Linux's memory to use the SD card less.
- **v1.2.0** has a faster engine, uses the card less again, and gives Linux less to do. [What changed](../README.md#speed).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="speed-dark.svg">
  <img src="speed-light.svg" width="720" alt="Start to prompt: v1.0.0 29.0 seconds, v1.1.0 21.6, v1.2.0 8.9. SD card reads and writes while starting: 3589, 1581 and 805. Opening the menu: 2.1 seconds, 1.3 and 0.4.">
</picture>

## Results
Averages, with each run in brackets. Lower is better.

| | v1.0.0 | v1.1.0 | v1.2.0 |
|---|---|---|---|
| Start to prompt | **29.0 s** (29.17, 28.81, 28.89) | **21.6 s** (21.83, 21.48, 21.57) | **8.9 s** (8.91, 8.91, 9.01) |
| Waiting for the SD card | **15.0 s** (15.25, 15.00, 14.80) | **6.8 s** (6.87, 6.80, 6.74) | **1.9 s** (1.90, 1.94, 1.99) |
| SD card reads and writes | **3589** (3672, 3568, 3528) | **1581** (1593, 1579, 1570) | **805** (789, 790, 837) |
| `menu` | **2.1 s** (2.31, 2.13, 2.03, 2.17, 2.02) | **1.3 s** (1.40, 1.34, 1.26, 1.30, 1.28) | **0.4 s** (0.39, 0.41, 0.45, 0.38, 0.42) |
| `ls /bin` | **7.2 s** (7.06, 7.20, 7.08, 7.13, 7.33) | **6.5 s** (6.50, 6.42, 6.40, 6.52, 6.66) | **1.3 s** (1.25, 1.34, 1.32, 1.30, 1.30) |

- **Start to prompt** runs from Grain opening to Linux being ready for a command. The two rows below it cover the
  same period.
- **`menu`** prints a short list, and **`ls /bin`** lists every program. Both are timed over USB, from pressing Enter
  to the next prompt.

v1.1.0 starts about 7 seconds sooner than v1.0.0, because it spends 8 seconds less waiting for the card and about
1 second more on squeezing and other work. v1.2.0 saves almost 13 seconds more: about 5 of them from the card, and the
rest from a faster engine and less work for Linux.

## C++ against Blood
Grain's squeezer was also written in [Blood](https://github.com/anomalyco/blood), a new programming language
([why](../README.md#the-blood-build)). This compares v1.1.0 with a copy of it that differed only in that. Both started
in 21.6 s, with 1,581 and 1,585 trips to the card, so the language made no difference you would notice.

To see a difference, a second test timed only the squeezer. Both versions
handled the same pages of memory (4 KB each) while Linux was starting. Times are in
millionths of a second (µs).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="squeezer-dark.svg">
  <img src="squeezer-light.svg" width="720" alt="Squeezing one page: C++ 141 microseconds, Blood 150. Unsqueezing one page: C++ 157, Blood 163.">
</picture>

C++ was 6% faster at squeezing and 4% faster at unsqueezing. Each figure averages two starts, with about 4,200 pages
squeezed and 3,500 unsqueezed in each. Every page came back unchanged.

Both squeezers have since been changed to handle runs of zeros together, and have not been timed against each other again.

## Why v1.0.0 is slower
Linux gets 12 MB of memory, but the chip has room for only a small part of it. The rest is kept on the SD card, and
v1.0.0 spent half of its start waiting for it. v1.1.0 avoids the card in three ways:

- A blank page, or one that matches the Linux image in flash, is not saved. Grain only notes which it was.
- Most other pages are squeezed to about a quarter of their size and kept in 48 KB of RAM. The card is used when
  that is full.
- Large files on Linux's first disk are lined up with memory pages, so that more pages match the image.

## Builds
| | v1.0.0 | v1.1.0 | v1.2.0 | v1.1.0 with Blood squeezer |
|---|---|---|---|---|
| Status | [released](../../../releases/tag/v1.0.0) | [released](../../../releases/tag/v1.1.0) | [released](../../../releases/tag/v1.2.0) | only for the language test |
| Source | commit `5f324cd` | v1.0.0 and the changes above | v1.1.0 and the changes above | v1.1.0, squeezer in Blood 0.0.26 |
| Built | by GitHub | by hand | by hand | by hand |
| `grain.bin` | 2,315,120 bytes | 2,319,872 bytes | 2,588,272 bytes | 2,319,760 bytes |
| SHA-256 starts with | `2942402252bb7ba5` | `b6a0efeda625942f` | `eb9c851fbbbb7307` | `fef44e0afc250682` |

The v1.1.0 figures come from a copy built by hand before the release, which is the one in this table. The released
`grain.bin` was built by GitHub from the same code (2,319,824 bytes, SHA-256 starts with `7c4929c22cf292ed`). On the
same board it started in 21.5 s.

The v1.2.0 figures also come from a copy built by hand. The released `grain.bin` was built by GitHub from the same code
(2,588,208 bytes, SHA-256 starts with `1315261578777226`). On the same board it started in 9.0 s.

All of them start from the same Linux 6.8.0-rc1 file, which v1.2.0 then changes in four small places
(`guest/build.py`). They use esp32 core 4.0.0 and M5GFX 0.3.2.

## After v1.2.0
`main` now has the menu, the games, the tools and files that last. With all of that, `grain.bin` is 2,512,496 bytes, 76 KB
smaller than v1.2.0 (commit `5efc167`, built by hand, SHA-256 starts with `95dedc24d33f2658`):

- **The wallpaper** takes 27 KB instead of 55. Eight dots next to each other are nearly always close in shade, so one
  shade and a few small steps are enough. Unpacked, it is the same dot for dot.
- **The parts of Linux that are used least** are squeezed, now in its own code too. Unpacking one takes one or two
  thousandths of a second, so only parts that are rarely needed are chosen. Squeezing another 60 KB made the start 0.35 s
  longer when it was tried on the Blood branch, so that was not done.
- **While Linux starts,** the text is drawn 8 times a second instead of 25, which makes up for the time spent unpacking.

There is more to load, so some things take a little longer than in v1.2.0:

| | v1.2.0 | `main` |
|---|---|---|
| Start to prompt | 8.9 s | **9.3 s** (9.15, 9.26, 9.32) |
| Waiting for the SD card | 1.9 s | **2.0 s** (1.96, 2.06, 2.04) |
| SD card reads and writes | 805 | **850** (823, 867, 861) |
| List of commands (`menu` in v1.2.0) | 0.4 s | **0.6 s** (0.59, 0.63, 0.59, 0.65, 0.57) |
| `ls /bin` | 1.3 s | **1.6 s** (1.58, 1.58, 1.62, 1.62, 1.62) |

## Run it yourself
The board was a Waveshare ESP32-C6-LCD-1.47 at 160 MHz, with Grain installed next to M5Launcher. Your times will
depend on your SD card. With Grain open and pyserial installed:

    python3 host/bench.py /dev/ttyACM0

It restarts the board three times, then runs each command five times. The squeezer test needed a special build and is
not part of the script.
