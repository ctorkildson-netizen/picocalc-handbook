# Appendix D: Where to find things

*Draft, 12 December 2026.*

The places this book sends you, in one list. Addresses change; if one has moved, a search for the project's name usually finds it.

## The community

- **The ClockworkPi forum's PicoCalc section:** [forum.clockworkpi.com/c/picocalc/31](https://forum.clockworkpi.com/c/picocalc/31). Questions, announcements, and a thread for most programs. Search it before you ask: most problems have been met before.
- **GitHub's list of PicoCalc projects:** [github.com/search?q=picocalc&type=repositories](https://github.com/search?q=picocalc&type=repositories). Several hundred; sort by **Recently updated** to see what's alive (chapter 8).

## ClockworkPi

- **The PicoCalc's page:** [clockworkpi.com/picocalc](https://www.clockworkpi.com/picocalc), with the specifications and the shop.
- **The PicoCalc repository:** [github.com/clockworkpi/PicoCalc](https://github.com/clockworkpi/PicoCalc). The schematics, the keyboard chip's BIOS files and source (chapter 6), the kit card's contents (chapter 5), and ClockworkPi's wiki pages.

## The foundation

- **The shell,** by Blair Leduc: [github.com/BlairLeduc/picocalc-shell](https://github.com/BlairLeduc/picocalc-shell). Its `docs` folder has the user guides for both flavours (chapter 7).
- **UF2 Loader,** by pelrun: [github.com/pelrun/uf2loader](https://github.com/pelrun/uf2loader) (chapter 4).
- **The PicoCalc text starter,** Blair Leduc's drivers for programmers: [github.com/BlairLeduc/picocalc-text-starter](https://github.com/BlairLeduc/picocalc-text-starter) (chapter 21).
- **Raspberry Pi's documentation for the Pico:** [raspberrypi.com/documentation/microcontrollers](https://www.raspberrypi.com/documentation/microcontrollers/). The boards, the chips, and the Pico SDK (chapter 20).

## Our programs

The book's two authors wrote these, and they're described like everyone else's.

| Program | What it does | Where |
| --- | --- | --- |
| calcterm | terminal: serial, telnet, SSH, ZMODEM | [github.com/ctorkildson-netizen/calcterm](https://github.com/ctorkildson-netizen/calcterm) |
| calcftp | FTP server for the card | [github.com/ctorkildson-netizen/calcftp](https://github.com/ctorkildson-netizen/calcftp) |
| calczip | `unzip` and `zip` | [github.com/ctorkildson-netizen/calczip](https://github.com/ctorkildson-netizen/calczip) |
| Diamond | word processor | [github.com/ctorkildson-netizen/diamond](https://github.com/ctorkildson-netizen/diamond) |
| PicoPub | ebook reader | [github.com/ctorkildson-netizen/picopub](https://github.com/ctorkildson-netizen/picopub) |
| viewer | picture viewer | [github.com/ctorkildson-netizen/picocalc-viewer](https://github.com/ctorkildson-netizen/picocalc-viewer) |
| BBC BASIC | Memotech-Bill's PicoBB, set up to start from the shell, with a card kit of libraries and examples | [github.com/ctorkildson-netizen/PicoBB/releases](https://github.com/ctorkildson-netizen/PicoBB/releases) (chapter 4) |
| Empire | the strategy game of conquest, in Chuck Simmons' version | [github.com/ctorkildson-netizen/picocalc-empire/releases](https://github.com/ctorkildson-netizen/picocalc-empire/releases) (chapter 17) |
| Adventure | Colossal Cave, the first text adventure | [github.com/ctorkildson-netizen/picocalc-adventure/releases](https://github.com/ctorkildson-netizen/picocalc-adventure/releases) (chapter 17) |
| picocalc-extras | shared pieces for programmers: the clock, the network, SSH, Bluetooth, screenshots | [github.com/ctorkildson-netizen/picocalc-extras](https://github.com/ctorkildson-netizen/picocalc-extras) (chapter 22) |

## BBC BASIC's guides

- **The tutorial:** Peter Nairn's [An Introduction to Programming](https://www.bbcbasic.co.uk/bbcsdl/tutorial/), for someone who has never programmed.
- **The manual:** R.T. Russell's [BBC BASIC for SDL 2.0](https://www.bbcbasic.co.uk/bbcsdl/manual/) manual, the full reference.
- **PicoBB's notes:** Memotech-Bill's [BBC BASIC on the Raspberry Pi Pico Family](https://memotech-bill.github.io/PicoBB/), what's different on a Pico.
- **News and questions:** the forum's [BBC BASIC for the PicoCalc shell](https://forum.clockworkpi.com/t/bbc-basic-for-the-picocalc-shell-0-2-alpha/24192) thread.
- **PicoBB itself:** [github.com/Memotech-Bill/PicoBB](https://github.com/Memotech-Bill/PicoBB), the original that our build follows.

Appendix I says which to read for what.

## Other systems and programs

Chapter 18 links each of the other systems to its own home, and Part 3 does the same for each program it describes.

## Testing without a PicoCalc

- **PicoCalcEmu,** by Antonio, of Scalar Soft: [scalarcalc.itch.io/picocalc-emulator](https://scalarcalc.itch.io/picocalc-emulator). News of each version goes to the forum's [PicoCalcEmu - A Great PicoCalc Emulator](https://forum.clockworkpi.com/t/picocalcemu-a-great-picocalc-emulator/24102) thread (chapter 23).
- **MMB4L,** Thomas Hugo Williams's MMBasic for Linux: [github.com/thwill1000/mmb4l](https://github.com/thwill1000/mmb4l). Geoff Graham's MMBasic interpreter itself, ported to run on a PC, so it's good for trying out PicoMite programs before they go on the card. It has no PicoCalc screen or pins.
- **PicoCalc BASIC,** by Ariel Palazzesi, for Linux: [its forum thread](https://forum.clockworkpi.com/t/picocalc-basic-free-mmbasic-compatible-desktop-emulator-for-linux/23948). A new program, written from scratch to behave like the PicoCalc's MMBasic, screen included. Small differences from the real thing are still turning up, so check a program on the PicoCalc before you trust it.

## Things to read

- **Project Gutenberg:** [gutenberg.org](https://www.gutenberg.org/). Over 75,000 free ebooks whose copyright has run out in the United States, from Austen to early science fiction, ready for PicoPub (chapter 15). Each book offers several kinds of EPUB; the one marked **no images, older E-readers** is the smallest, and the PicoCalc's screen loses nothing by it.

## This book

- **The repository:** [github.com/ctorkildson-netizen/picocalc-handbook](https://github.com/ctorkildson-netizen/picocalc-handbook). The chapters, the EPUB of each release, and the list for a starter card (`starter-card.txt`).
- **A correction:** the repository's [correction form](https://github.com/ctorkildson-netizen/picocalc-handbook/issues/new?template=correction.yml).

*Addresses as of 12 December 2026.*
