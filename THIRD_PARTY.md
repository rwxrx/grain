# Other people's work in Grain

Grain's own code is MIT (see [LICENSE](LICENSE)). These parts are not Grain's:

| Part | Where | License |
|---|---|---|
| Linux 6.8-rc1 | inside `grain.bin` | GPL-2.0 |
| BusyBox 1.36.1 | inside `grain.bin` | GPL-2.0 |
| uClibc-ng | inside BusyBox | LGPL-2.1 |
| Buildroot settings and startup files | `linux/`, inside `grain.bin` | settings from mini-rv32ima; Buildroot is GPL-2.0 |
| mini-rv32ima, by Charles Lohr | how `Grain/vm.h` behaves, `Grain/devicetree.h`, `linux/*_config` | MIT, BSD or CC0 |
| SD library, by Espressif and Neil Thiessen | `lib/SD`, by way of M5Launcher, with changes | Apache-2.0 |
| 5x7 font, by Adafruit | `Grain/font.h` | BSD, text in the file |
| Arduino core for ESP32 and M5GFX | inside `grain.bin` | LGPL-2.1, Apache-2.0; MIT and BSD |

## Source for Linux, BusyBox and uClibc-ng
Every release has `linux-source.tar.xz` next to the ready-made files. It holds the exact source, the
patches, the settings and the build script used for that release. To build it yourself, run
`linux/build.sh <work folder>`.

On this branch, `guest/build.py` also changes the finished Linux: copying, moving and filling memory are handed to
Grain, and the BLAKE2s self-test is skipped. The script holds the exact changes.

## Changes to the SD library
`lib/SD` is the copy from [M5Launcher](https://github.com/bmorcelli/Launcher) 3.1.0, changed so that it
joins a card that is already running instead of starting it again, and leaves it running at the end.
The change is `launcher/sdfix.patch`.

## mini-rv32ima and M5Launcher
Both use the MIT License, with these notices:

    Copyright (c) 2022 CNLohr
    Copyright (c) 2023 shikarunochi

    Permission is hereby granted, free of charge, to any person obtaining a copy
    of this software and associated documentation files (the "Software"), to deal
    in the Software without restriction, including without limitation the rights
    to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
    copies of the Software, and to permit persons to whom the Software is
    furnished to do so, subject to the following conditions:

    The above copyright notice and this permission notice shall be included in all
    copies or substantial portions of the Software.

    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
    IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
    FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
    AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
    LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
    OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
    SOFTWARE.
