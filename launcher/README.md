# M5Launcher and the SD card

Some SD cards can only be started once each time they get power. M5Launcher 3.1.0 starts the card, and
then the app it opens starts it again. With such a card (a 64 GB one here), the second start leaves the
card stuck until the board is unplugged.

`sdfix.patch` changes M5Launcher's SD library to leave the card running, and to join a card that is
already running, also after a restart in the middle of reading or writing. To use it, apply it to
M5Launcher 3.1.0 and build that as its own README describes:

    git clone --branch 3.1.0 https://github.com/bmorcelli/Launcher
    cd Launcher
    git apply /path/to/grain/launcher/sdfix.patch

Grain already has the same change on its side. That is not enough when M5Launcher stops the card first.
