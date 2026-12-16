# Outline

The whole handbook as planned. Chapters that are drafted link from the [README](README.md); the rest are wanted, and [proposals are welcome](CONTRIBUTING.md#proposing-a-chapter).

## The plan

A foreword, 27 chapters in five parts, and eight appendices. Numbers may still move as chapters are written.

### Foreword

- **How this book is made.** Everything on the PicoCalc stands on someone else's work: ClockworkPi's open hardware, Blair's starter, the emulator, a dozen firmwares. This book is written the same way — openly, by anyone who wants to add a chapter or fix one, for the common good. Credits name every project it draws on.

- **How to read this book.** New to the PicoCalc, or to programming: start at chapter 1 and go in order; each chapter ends with "going further" pointers you can skip. Know your way around already: Part 4 and the appendices are the reference, and every chapter's details sit in boxes you can jump to.
- **Where we stand.** This is not a fair and impartial survey. It's built on one foundation, the one we use: Blair's shell, the UF2 Loader beneath it, and the text starter and picocalc-extras beneath the programs. We chose it because a book needs one base to build on, so the same keys, the same way back to the shell and the same shared code carry from chapter to chapter. Some of the programs in it are ours, and the book says so wherever one appears. Other systems get an accurate paragraph and a link, checked by their own authors where they're willing (chapter 18), but not equal space. That's the open-source bargain as we understand it: we say plainly what we've built on and why, and anyone who sees it differently is free to write the chapter for their own system. The licence lets them, and we'll point to it.

### Part 1 — Getting started

- **1. What's in the box.** Assembly, the batteries, protecting the screen: how screens get broken and how to avoid it, with a pointer to chapter 26 if it already has. Batteries not included: the two 18650 cells to buy before the first switch-on, and which (a matched pair from a known maker, never rewrapped or bargain cells), with Appendix F for the rest.
- **2. A guided tour.** Screen, keyboard, the two USB ports and what each is for, BOOTSEL, the SD slot, the battery bay — and which Pico is inside, RP2040 or RP2350, and why it matters (chapter 25 for choosing a different one). Photos side by side with labelled diagrams.
- **3. Your first five minutes.** Power on, type a line of BASIC on whatever came on the card, see it run. A win before the plumbing.
- **4. Installing firmware.** BOOTSEL, UF2 files, UF2 Loader: shell first, then the loader, then power off and on.
- **5. The SD card.** FAT32, the folder layout, and why BOOT2350.UF2 has to be an 8.3 name. How much room you have (the 32 GB card in the box holds a lifetime of programs; music is what fills it). Bigger cards: 64 GB and up come formatted exFAT, which the loader and the shell can't read, so they need reformatting as FAT32, and Windows' own Format won't do that above 32 GB (what to use instead, on Windows, Mac and Linux); why a 64 GB card shows as 59G; FAT32's limits (4 GB a file, cards to 2 TB). Card quality, as with the batteries: buy name-brand cards from the maker's own shop or a seller you trust, because fakes are common and lie about their size (they hold far less than the label says and quietly lose files past the real limit); how to check a card with H2testw on Windows or F3 on Mac and Linux, with Jason Andress's "Anatomy of a Counterfeit" (crowsolutions.io, written up by Hackaday on 4 December 2026) as further reading; and why speed ratings matter little here, since the PicoCalc reads the card far more slowly than any modern card can go. The whole starter card shown as a tree, every folder and file and what it's for. And the starter card itself, as a zip to unzip onto a freshly formatted card: built automatically from a list of each program's latest release, so it's never more than a week out of date and nobody maintains it by hand.
- **6. The keyboard BIOS.** What the STM32 does and how to update it.

### Part 2 — Everyday use

- **7. The shell.** Commands, /etc/profile, starting programs with arguments.
- **8. Getting programs.** GitHub as today's file BBS: finding a project, its Releases page, which file to download (.uf2, .bas, a zip), and where it goes on the card. Nobody types anything in.
- **9. Moving files.** The shell's usbdisk first (the card as a USB drive, no Wi-Fi needed, and which USB port it means), then the FTP server, and calcftp from the PicoCalc side. Last, ZMODEM in calcterm: `sz` and `rz` at a host's prompt, over serial or telnet, for the small file you need while you're already logged in (and the warning that a file of the same name is replaced without asking). And zip files: unpacking a release's zip on the PicoCalc itself with calczip's unzip (and zip for the odd trip the other way), so a zip copied over by FTP needs no PC to open it.
- **10. Wi-Fi and the clock.** ntp.cfg, setting the time, keeping it.
- **11. Bluetooth.** Keyboards and other devices; pairing; why Wi-Fi and Bluetooth share one radio.
- **12. Screenshots.** Shift+F5 and where the pictures go.

### Part 3 — Programs

- **13. Reaching other computers.** Terminals and network tools: serial, telnet, SSH, BBSes.
- **14. Writing.** Editors and word processors, by where you are. Already in the shell: its own two, `vi` (Unix style) and `EDIT` (DOS style, with menus). Launched from the shell: mothpad, Diamond and the like, each tried and checked that it gets you back out cleanly and saves plain files. Inside another firmware: a paragraph each on MMBasic's EDIT, zeptoforth's zeptoed, uLisp's PicoEdit and MicroPython's editor, pointing to chapter 18. On a Luckfox Lyra: it's Linux, so nano, micro and WordGrinder.
- **15. Pictures and books.** The picture viewer, and ebook readers: which read an EPUB on the PicoCalc itself and which need the book converted first (PicoPub reads EPUB, plain text and HTML straight from the card; it's ours, and says so).
- **16. Music and sound.** Players: simimod (MP3, FLAC and WAV, SID, MIDI and tracker modules), yashturkar's PicoPod (MP3, with experimental Bluetooth audio), PicoMite's PLAY and Picoware's player. Making it: simimod's tracker and MMBasic's PLAY. What the two speakers and the headphone jack can do (PWM audio, so set expectations), and which formats to convert to, with a pointer to chapter 9.
- **17. Games and emulators.** What runs, from native ports to whole emulated machines, up to pico-386: a 386 PC booting FreeDOS, using the PicoCalc's PSRAM.
- **18. Other systems.** A short map of MicroPython, PicoMite/MMBasic, zeptoforth, uLisp, .NET nanoFramework (C#), FUZIX, Retros Deck and RPPicoOS, and how to switch between them.

### Part 4 — Writing your own

- **19. Writing in BASIC: Rail, three ways.** Chris's 1980 Commodore PET game, a railyard of trains that never stop, taken apart in its three versions side by side: the PET original squeezed into 8K with PEEKs and POKEs, the PicoMite port, and a BBC BASIC port. What each machine asked of it, what changed and why. Appendix H is the quick reference; this is the worked example.
- **20. Setting up.** The Pico SDK, building a first program, putting it on the card. Then the clock speed, a short section on its pluses and minuses: what running the RP2350 past its rated 150 MHz buys (Blair's Doom runs at 300 MHz), and what it costs. It's outside the datasheet, it uses more power, and every timing that follows the clock has to be checked again: the SPI links, PIO, the flash. Blair's Doom notes are the worked example, down to an SPI setting that quietly got slower as the processor got faster.
- **21. The text starter.** A tour of Blair's drivers: screen, keyboard, SD, audio.
- **22. picocalc-extras.** The shared pieces: clock, network, SSH, Bluetooth, screenshots.
- **23. Testing without the hardware.** PicoCalcEmu and its headless runner, said plainly up front: it's Antonio's, closed source and paid (with a free demo), and we use it because nothing open does the job as well today. Any open alternatives, with what they can and can't do. Nothing else in the book requires it: every program can be tried on a real PicoCalc instead.
- **24. House rules and giving back.** The keys every program shares, version numbers, releases; then pull requests and patches upstream.

### Part 5 — Hardware

- **25. Choosing a Pico.** The boards that fit and what each is for: Pico and Pico W (RP2040), Pico 2 and Pico 2 W (RP2350), Pimoroni's Pico Plus 2 and 2 W with extra PSRAM, an ESP32-S3 board in the Pico's footprint (Wi-Fi, BLE and PSRAM, but not the RP chips' programs or the UF2 Loader: nanoFramework runs on it), and the Luckfox Lyra, which isn't a Pico at all and runs Linux. Their limits: Wi-Fi and Bluetooth only on a W, why a program built for one chip won't run on the other, and which firmware runs on which board. The numbers are in Appendix E.
- **25a. State of the art (a dated box at the start of chapter 25).** For the owner whose kit came with the original Pico: how far things moved in a year or two, from the RP2040 to the RP2350's doubled memory, then PSRAM boards and the larger RP2350B. What a Pico 2 W swap gains, and what the RP2040 still runs perfectly well. Dated, and refreshed with each edition.
- **26. Repairs.** Replacing the screen and the Pico.
- **27. Mods.** What people have added, with links. A DS3231 clock chip two ways: on the side connector's GP4/GP5, which the shell reads but which takes calcterm's second serial port; or soldered inside the case on the keyboard's bus, GP6/GP7 (forum thread "RTC inside the case", posts 83–96), which PicoMite reads and the shell, as of 1.3, doesn't.

### Appendices

- **A. Keys.** Codes, Ctrl and Alt, what each program uses.
- **B. Troubleshooting.** Won't boot, PC doesn't see the Pico, stalls on Wi-Fi, a program with no way out (toshell.uf2 hands back to the shell), and reaching BOOTSEL through the case's vent without a toothpick in the house.
- **C. Glossary.**
- **D. Where to find things.** The forum, repositories, the emulator, ClockworkPi's own wiki.
- **E. Specifications.** Screen, keyboard, battery, ports, each Pico's memory and speed.
- **F. Safety.** The 18650 cells: choosing, fitting, charging, storing.
- **G. Theory of operation.** Where everything lives (boot ROM, flash, SRAM, PSRAM, the always-on registers, the card, the keyboard chip) and what survives a reset or a power-off; and "Where's my Ctrl-Alt-Del?": the ladder from a program's quit to BOOTSEL, and why a Pico can't be bricked.
- **H. BBC BASIC and MMBasic.** For anyone moving between the two, in either direction: what each is built for, where they think differently, the everyday equivalents, and the traps.
- **I. Learning BBC BASIC.** One table of contents across BBC BASIC's three guides (Nairn's tutorial, Russell's manual, PicoBB's notes), by what you want to do, with the PicoCalc's differences; then the tutorial chapter by chapter, noting only what differs on a PicoCalc.
