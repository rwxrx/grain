# Benchmark

Three builds of Grain, timed on the same board with the same SD card on 30 December 2026. The `blood`
program came later and is in none of them.

- **v1.0.0** is the first release.
- **v1.1.0** adds a squeezer, which compresses Linux's memory to use the SD card less.
- **Blood build** is v1.1.0 with the squeezer rewritten in [Blood](https://github.com/anomalyco/blood), a
  new programming language. The rest is the same C++. It is an experiment, and its code is in `blood/`.
  [Why it exists](../README.md#the-blood-build).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="speed-dark.svg">
  <img src="speed-light.svg" width="720" alt="Start to prompt: v1.0.0 29.0 seconds, v1.1.0 21.6, Blood build 21.6. SD card reads and writes while starting: 3589, 1581 and 1585. Opening the menu: 2.1 seconds, 1.3 and 1.3.">
</picture>

## Results
Averages, with each run in brackets. Lower is better.

| | v1.0.0 | v1.1.0 | Blood build |
|---|---|---|---|
| Start to prompt | **29.0 s** (29.17, 28.81, 28.89) | **21.6 s** (21.83, 21.48, 21.57) | **21.6 s** (21.50, 21.50, 21.76) |
| Waiting for the SD card | **15.0 s** (15.25, 15.00, 14.80) | **6.8 s** (6.87, 6.80, 6.74) | **6.8 s** (6.72, 6.77, 6.87) |
| SD card reads and writes | **3589** (3672, 3568, 3528) | **1581** (1593, 1579, 1570) | **1585** (1565, 1581, 1609) |
| `menu` | **2.1 s** (2.31, 2.13, 2.03, 2.17, 2.02) | **1.3 s** (1.40, 1.34, 1.26, 1.30, 1.28) | **1.3 s** (1.42, 1.30, 1.22, 1.30, 1.48) |
| `ls /bin` | **7.2 s** (7.06, 7.20, 7.08, 7.13, 7.33) | **6.5 s** (6.50, 6.42, 6.40, 6.52, 6.66) | **6.5 s** (6.38, 6.44, 6.62, 6.56, 6.58) |

- **Start to prompt** runs from Grain opening to Linux being ready for a command. The two rows below it cover the
  same period.
- **`menu`** prints a short list, and **`ls /bin`** lists every program. Both are timed over USB, from pressing Enter
  to the next prompt.

v1.1.0 starts about 7 seconds sooner, because it spends 8 seconds less waiting for the card and about
1 second more on squeezing and other work. The Blood build performs the same: the differences are smaller than those
between two runs of one build.

## C++ against Blood
Starting Linux hides the difference between the languages, so this test times only the squeezer. Both versions
handled the same pages of memory (4 KB each) while Linux was starting. Times are in
millionths of a second (µs).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="squeezer-dark.svg">
  <img src="squeezer-light.svg" width="720" alt="Squeezing one page: C++ 141 microseconds, Blood 150. Unsqueezing one page: C++ 157, Blood 163.">
</picture>

C++ is 6% faster at squeezing and 4% faster at unsqueezing. Each figure averages two starts, with about 4,200 pages
squeezed and 3,500 unsqueezed in each. Every page came back unchanged.

## Why v1.0.0 is slower
Linux gets 12 MB of memory, but the chip has room for only a small part of it. The rest is kept on the SD card, and
v1.0.0 spent half of its start waiting for it. v1.1.0 avoids the card in three ways:

- A blank page, or one that matches the Linux image in flash, is not saved. Grain only notes which it was.
- Most other pages are squeezed to about a quarter of their size and kept in 48 KB of RAM. The card is used when
  that is full.
- Large files on Linux's first disk are lined up with memory pages, so that more pages match the image.

## Builds
| | v1.0.0 | v1.1.0 | Blood build |
|---|---|---|---|
| Status | [released](../../../releases/tag/v1.0.0) | [released](../../../releases/tag/v1.1.0) | experiment, on this branch |
| Source | commit `5f324cd` | v1.0.0 and the changes above | v1.1.0, squeezer in Blood 0.0.26 |
| Built | by GitHub | by hand | by hand |
| `grain.bin` | 2,315,120 bytes | 2,319,872 bytes | 2,319,760 bytes |
| SHA-256 starts with | `2942402252bb7ba5` | `b6a0efeda625942f` | `fef44e0afc250682` |

The v1.1.0 figures come from a copy built by hand before the release, which is the one in this table. The released
`grain.bin` was built by GitHub from the same code (2,319,824 bytes, SHA-256 starts with `7c4929c22cf292ed`). On the
same board it started in 21.5 s.

All three use the same Linux 6.8.0-rc1 file, esp32 core 4.0.0 and M5GFX 0.3.2.

## Run it yourself
The board was a Waveshare ESP32-C6-LCD-1.47 at 160 MHz, with Grain installed next to M5Launcher. Your times will
depend on your SD card. With Grain open and pyserial installed:

    python3 host/bench.py /dev/ttyACM0

It restarts the board three times, then runs each command five times. The squeezer test needed a special build and is
not part of the script.
