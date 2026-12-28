# Appendix C: Glossary

*Draft, 17 December 2026.*

**Summary.** The words this book uses that a newcomer might not know, each in a sentence or two. Every entry ends with the chapters where the word matters most, up to four, in the book's order. A script finds them by counting where each word is used, leaving out passing mentions, so they stay right as the chapters change. Words for keys are in Appendix A.

### 0–9

**8.3 name.** A file name in the old DOS form: up to eight characters, a dot and up to three more, in *capitals*. The loader's card reader only understands these, which is why the shell's file must be called exactly `BOOT2350.UF2`. *Chapters [4](#chapter-4-installing-firmware) and [5](#chapter-5-the-sd-card).*

**18650.** The size of battery cell the PicoCalc takes, 18 mm across and 65 mm long: a lithium-ion cell of about 3.7 volts. It runs on one, and has room for a matched second. *Appendix [F](#appendix-f-safety).*

### A

**ABS.** The tough plastic the PicoCalc's case is made of (acrylonitrile butadiene styrene), the same plastic as LEGO bricks. *Appendix [E](#appendix-e-specifications).*

**ASCII.** American Standard Code for Information Interchange: the code that numbers letters, digits and punctuation from 0 to 127. The PicoCalc's keys send ASCII for everything that prints. *Chapter [19](#chapter-19-rail-three-ways).*

**AXP2101.** The PicoCalc's power chip. It charges the cells, switches the power on and off, and measures the battery. A cell put in backwards destroys it. *Chapter [26](#chapter-26-repairs); Appendices [B](#appendix-b-troubleshooting) and [F](#appendix-f-safety).*

### B

**backlight.** The light behind the screen, and the separate one behind the keys. The keyboard chip runs both: Alt with comma or period for the screen, Alt with Space for the keys. *Chapters [6](#chapter-6-the-keyboard-bios) and [7](#chapter-7-the-shell); Appendix [I](#appendix-i-learning-bbc-basic).*

**BBC BASIC.** R. T. Russell's BASIC, descended from the one built into the BBC Micro (the computer Acorn made in 1981 for the British Broadcasting Corporation), ported to the Pico by Memotech-Bill. This book's version runs from the shell. *Appendices [H](#appendix-h-bbc-basic-and-mmbasic) and [I](#appendix-i-learning-bbc-basic).*

**BIOS.** On the PicoCalc, the keyboard chip's firmware: it reads the keys, runs the backlights and the power, and answers the Pico. Nothing to do with a PC's BIOS except the name. *Chapter [6](#chapter-6-the-keyboard-bios); Appendix [B](#appendix-b-troubleshooting).*

**Bluetooth.** Short-range radio for keyboards, mice, headphones and speakers. Of the Picos that fit, only the W boards have it. *Chapters [11](#chapter-11-bluetooth), [16](#chapter-16-music-and-sound), [22](#chapter-22-picocalc-extras) and [25](#chapter-25-choosing-a-pico).*

**BOOTSEL.** The small button on the Pico. Held down while the USB cable goes in, it makes the Pico appear on a computer as a drive called RP2350 (or RPI-RP2), ready to take a `.uf2` file. *Chapters [2](#chapter-2-a-guided-tour) and [4](#chapter-4-installing-firmware); Appendices [B](#appendix-b-troubleshooting) and [G](#appendix-g-theory-of-operation).*

**btpair.** The shell's program for pairing Bluetooth keyboards, mice and other devices with the PicoCalc. *Chapter [11](#chapter-11-bluetooth).*

### C

**calcftp.** Our FTP server for the PicoCalc, run with `ftp`. While it runs, a computer on the same Wi-Fi network can reach the card's files. *Chapters [9](#chapter-9-moving-files) and [24](#chapter-24-house-rules-and-giving-back); Appendix [D](#appendix-d-where-to-find-things).*

**calcterm.** Our terminal program. It connects the PicoCalc to other computers by cable, telnet or SSH, and behaves like a DEC VT100 terminal. *Chapters [9](#chapter-9-moving-files), [13](#chapter-13-reaching-other-computers) and [23](#chapter-23-testing-and-finding-faults).*

**ClockworkPi.** The company that designs and sells the PicoCalc, along with other small computers such as the DevTerm and uConsole, and publishes their schematics and code. *Chapters [1](#chapter-1-whats-in-the-box), [6](#chapter-6-the-keyboard-bios) and [26](#chapter-26-repairs); Appendix [B](#appendix-b-troubleshooting).*

**Ctrl+Esc.** Leaves the program you're in and goes back to the shell, in programs that follow this book's house rules. If there's work not saved, it asks first. *Chapters [4](#chapter-4-installing-firmware), [13](#chapter-13-reaching-other-computers) and [17](#chapter-17-games-and-emulators); Appendix [A](#appendix-a-keys).*

### D

**Diamond.** Our WordStar-style word processor. *Chapters [11](#chapter-11-bluetooth), [12](#chapter-12-screenshots) and [14](#chapter-14-writing).*

### E

**emulator.** A program that behaves like another computer, so that computer's software, operating system and all, runs on the PicoCalc: a NES, a TRS-80, a PC. *Chapters [17](#chapter-17-games-and-emulators) and [23](#chapter-23-testing-and-finding-faults).*

**EPUB.** The standard file format for ebooks. PicoPub reads it, and this book is published in it. *Chapter [15](#chapter-15-pictures-and-books); Appendix [D](#appendix-d-where-to-find-things).*

**exFAT.** The card format most cards of 64 GB and more come in. The shell can't read it, so such a card has to be reformatted as FAT32. *Chapter [5](#chapter-5-the-sd-card); Appendix [B](#appendix-b-troubleshooting).*

### F

**FAT32.** File Allocation Table, 32-bit version: the way of organising a card's files that every computer can read, and the one the shell needs. The shell also reads the older FAT16. *Chapter [5](#chapter-5-the-sd-card).*

**firmware.** Software that lives inside a device and runs it, rather than a program you choose to start: the keyboard chip's BIOS, for example. *Chapters [6](#chapter-6-the-keyboard-bios) and [18](#chapter-18-other-systems); Appendices [A](#appendix-a-keys) and [B](#appendix-b-troubleshooting).*

**FLAC.** A sound format that compresses without losing anything. simimod plays it. *Chapter [16](#chapter-16-music-and-sound).*

**flash.** The Pico's own memory that keeps its contents with the power off. The loader lives at its start; the shell copies each program you run into the space after it. *Chapters [4](#chapter-4-installing-firmware), [7](#chapter-7-the-shell) and [18](#chapter-18-other-systems); Appendix [G](#appendix-g-theory-of-operation).*

**Frotz.** An interpreter for Infocom's text adventures and others in the Z-machine format, ported to the PicoCalc by Blair Leduc. *Chapter [17](#chapter-17-games-and-emulators).*

**FTP.** File Transfer Protocol: an old, simple way of moving files across a network, with nothing encrypted. calcftp speaks it. *Chapter [9](#chapter-9-moving-files); Appendix [F](#appendix-f-safety).*

**FUZIX.** Alan Cox's small UNIX-like system, for machines too small for Linux. A PicoCalc build comes on the kit's card. *Chapters [5](#chapter-5-the-sd-card), [18](#chapter-18-other-systems) and [25](#chapter-25-choosing-a-pico).*

### G

**GitHub.** The website where most PicoCalc software is published. Each version's files are under the project's Releases. *Chapters [8](#chapter-8-getting-programs), [18](#chapter-18-other-systems) and [24](#chapter-24-house-rules-and-giving-back).*

**GPIO.** General-purpose input/output: a pin that a program can switch on or off, or read, one bit at a time. Some of the Pico's GPIO pins come out on the side connector. *Chapters [13](#chapter-13-reaching-other-computers) and [27](#chapter-27-mods); Appendix [G](#appendix-g-theory-of-operation).*

**GPL.** The GNU General Public Licence: you may use, change and share the program, but what you share must stay under the GPL, with its source. *Chapters [18](#chapter-18-other-systems) and [24](#chapter-24-house-rules-and-giving-back).*

### H

**H (in a board's name).** The board comes with its pins soldered on, as the Pico H in the kit does. *Chapters [1](#chapter-1-whats-in-the-box), [2](#chapter-2-a-guided-tour) and [25](#chapter-25-choosing-a-pico); Appendix [E](#appendix-e-specifications).*

**hex key.** The small L-shaped key, 2.5 mm across, that comes in the kit and fits the case's screws. *Chapters [1](#chapter-1-whats-in-the-box), [6](#chapter-6-the-keyboard-bios) and [26](#chapter-26-repairs).*

### I

**I²C.** A two-wire link that lets chips talk to each other slowly. The Pico asks the keyboard chip for keys over it, at 10 kHz. *Appendix [G](#appendix-g-theory-of-operation).*

### K

**keyboard chip.** The second, smaller computer on the mainboard, an STM32-class CKS32F103. It reads the keys, runs the backlights and the power, and hands each key to the Pico. *Chapter [6](#chapter-6-the-keyboard-bios); Appendices [A](#appendix-a-keys), [B](#appendix-b-troubleshooting) and [G](#appendix-g-theory-of-operation).*

### L

**loader.** pelrun's UF2 Loader: a small program at the start of the Pico's flash that runs first, every time, and starts the shell, or a program, from the card. *Chapter [4](#chapter-4-installing-firmware); Appendices [B](#appendix-b-troubleshooting) and [G](#appendix-g-theory-of-operation).*

**Luckfox Lyra.** A small Linux board that fits the Pico's socket and turns the PicoCalc into a pocket Linux computer. *Chapters [14](#chapter-14-writing), [18](#chapter-18-other-systems), [25](#chapter-25-choosing-a-pico) and [27](#chapter-27-mods).*

### M

**mainboard.** The PicoCalc's main circuit board, with the keyboard, the keyboard chip, the power chip, the card slot and the sockets. *Chapters [1](#chapter-1-whats-in-the-box), [2](#chapter-2-a-guided-tour) and [26](#chapter-26-repairs); Appendix [B](#appendix-b-troubleshooting).*

**MD5.** Message Digest 5: a short fingerprint of a file, 32 letters and digits long. If a file's MD5 matches the one published with it, it arrived intact. *Chapters [6](#chapter-6-the-keyboard-bios), [22](#chapter-22-picocalc-extras) and [24](#chapter-24-house-rules-and-giving-back).*

**micro-USB.** The small, older USB socket on the Pico itself. It's the one BOOTSEL and `usbdisk` use, and it doesn't charge the batteries. *Chapter [2](#chapter-2-a-guided-tour).*

**MicroPython.** The Python programming language made small enough for microcontrollers. Several PicoCalc versions exist. *Chapters [4](#chapter-4-installing-firmware), [8](#chapter-8-getting-programs), [14](#chapter-14-writing) and [18](#chapter-18-other-systems).*

**MIT licence.** A short, generous licence: use, change and share the program as you like, keeping its copyright notice. The programs in this book's repository use it. *Chapter [18](#chapter-18-other-systems).*

**MMBasic.** Geoff Graham's BASIC, the language inside PicoMite. *Appendix [H](#appendix-h-bbc-basic-and-mmbasic).*

**mothpad.** A word processor for the PicoCalc, with its menus on the F keys. *Chapter [14](#chapter-14-writing).*

**MP3.** The common compressed sound format. simimod plays it. *Chapter [16](#chapter-16-music-and-sound).*

### N

**NTP.** Network Time Protocol: how the PicoCalc sets its clock from the internet, over Wi-Fi, with the shell's `ntp`. *Chapter [10](#chapter-10-wi-fi-and-the-clock); Appendix [B](#appendix-b-troubleshooting).*

**ntp.cfg.** The file `/ntp/ntp.cfg` on the card, holding your Wi-Fi network's name and password. Most programs that use Wi-Fi read it. It's plain text, so keep the card safe. *Chapters [10](#chapter-10-wi-fi-and-the-clock), [13](#chapter-13-reaching-other-computers) and [22](#chapter-22-picocalc-extras); Appendix [B](#appendix-b-troubleshooting).*

### P

**Pico.** Raspberry Pi's small computer board that plugs into the PicoCalc and does all its computing. Several kinds fit. *Chapters [2](#chapter-2-a-guided-tour) and [25](#chapter-25-choosing-a-pico).*

**Pico 2 W.** The Pico with the RP2350 chip, Wi-Fi and Bluetooth: the board this book is written for. *Chapters [2](#chapter-2-a-guided-tour), [18](#chapter-18-other-systems), [22](#chapter-22-picocalc-extras) and [25](#chapter-25-choosing-a-pico).*

**Pico Plus 2 W.** Pimoroni's version of the Pico 2 W, with 8 MB of PSRAM and a USB-C socket. *Chapters [2](#chapter-2-a-guided-tour), [18](#chapter-18-other-systems), [25](#chapter-25-choosing-a-pico) and [26](#chapter-26-repairs).*

**pico2-apps.** The folder `/pico2-apps/` on the card, where programs for a Pico 2 go. Typing a program's name at the shell runs the copy there. *Chapters [4](#chapter-4-installing-firmware), [5](#chapter-5-the-sd-card), [7](#chapter-7-the-shell) and [8](#chapter-8-getting-programs).*

**PicoMite.** Geoff Graham and Peter Mather's BASIC computer for the Pico, built on MMBasic. It's on the kit's card. *Chapters [3](#chapter-3-your-first-five-minutes), [4](#chapter-4-installing-firmware), [16](#chapter-16-music-and-sound) and [18](#chapter-18-other-systems).*

**PicoPub.** Our ebook reader for the PicoCalc. It reads EPUB files. *Chapters [8](#chapter-8-getting-programs) and [15](#chapter-15-pictures-and-books); Appendix [B](#appendix-b-troubleshooting).*

**PSRAM.** Extra memory on a chip of its own: 8 MB on the PicoCalc's mainboard, and 8 MB more on a Pico Plus 2 W. The mainboard's is read a few bytes at a time, good for storage but too slow to run programs from. *Chapters [2](#chapter-2-a-guided-tour) and [25](#chapter-25-choosing-a-pico); Appendices [E](#appendix-e-specifications) and [G](#appendix-g-theory-of-operation).*

**PWM.** Pulse-width modulation: making a sound, or dimming a light, by switching a pin on and off very fast. The PicoCalc's speakers are driven this way. *Chapter [2](#chapter-2-a-guided-tour); Appendices [E](#appendix-e-specifications), [G](#appendix-g-theory-of-operation) and [H](#appendix-h-bbc-basic-and-mmbasic).*

### R

**RP2040.** The chip on the first Picos, such as the Pico H. Programs built for it don't run on an RP2350, or the other way round. *Chapters [2](#chapter-2-a-guided-tour), [23](#chapter-23-testing-and-finding-faults) and [25](#chapter-25-choosing-a-pico).*

**RP2350.** The chip on the Pico 2 boards: faster than the RP2040, with more memory, and the one this book is written for. *Chapters [2](#chapter-2-a-guided-tour), [23](#chapter-23-testing-and-finding-faults) and [25](#chapter-25-choosing-a-pico); Appendix [G](#appendix-g-theory-of-operation).*

**run-length encoding.** Storing a run of repeats as a count and a value, "ten spaces" in place of ten spaces. Rail keeps its track this way. *Chapter [19](#chapter-19-rail-three-ways).*

### S

**SD card.** Secure Digital card: the memory card in the slot on the left. It holds the shell, your programs and your files. *Chapters [1](#chapter-1-whats-in-the-box), [2](#chapter-2-a-guided-tour) and [4](#chapter-4-installing-firmware); Appendix [G](#appendix-g-theory-of-operation).*

**serial.** Sending data one bit after another down a wire. The PicoCalc's USB-C socket carries a serial link to a computer, and calcterm can use a serial cable. *Chapters [13](#chapter-13-reaching-other-computers), [23](#chapter-23-testing-and-finding-faults) and [27](#chapter-27-mods); Appendix [G](#appendix-g-theory-of-operation).*

**shell.** Blair Leduc's command line for the PicoCalc, loaded from `BOOT2350.UF2` on the card: the base this book builds on. It comes in a UNIX flavour and a DOS flavour. *Chapters [4](#chapter-4-installing-firmware) and [7](#chapter-7-the-shell).*

**Shift+F5.** Saves a screenshot, in programs that support it. It's F10, which few programs need for anything else. *Chapters [12](#chapter-12-screenshots), [22](#chapter-22-picocalc-extras) and [24](#chapter-24-house-rules-and-giving-back); Appendix [A](#appendix-a-keys).*

**side connector.** The row of pins on the PicoCalc's side, for your own wiring: some of the Pico's pins, and power. *Chapters [13](#chapter-13-reaching-other-computers) and [27](#chapter-27-mods); Appendices [B](#appendix-b-troubleshooting) and [E](#appendix-e-specifications).*

**simimod.** geoffwolf98's music player: tracker modules, SID tunes, MIDI files, MP3, FLAC and WAV, through the speakers, headphones or Bluetooth. *Chapter [16](#chapter-16-music-and-sound).*

**Southbridge.** Blair Leduc's name for the keyboard chip, after the chip in a PC that looks after the slower parts, the keyboard among them. This book calls it the keyboard chip.

**SPI.** A fast link between chips over four wires. The screen and the SD card are both on SPI. *Chapter [23](#chapter-23-testing-and-finding-faults); Appendices [E](#appendix-e-specifications), [G](#appendix-g-theory-of-operation) and [H](#appendix-h-bbc-basic-and-mmbasic).*

**SSH.** Secure Shell: an encrypted way of logging in to another computer. calcterm speaks it; use it in preference to telnet. *Chapter [13](#chapter-13-reaching-other-computers).*

**STM32.** See *keyboard chip*.

### T

**telnet.** An old way of logging in to another computer, with nothing encrypted. Many BBSes still use it. *Chapter [13](#chapter-13-reaching-other-computers).*

**tokenised.** Stored as a BASIC's internal codes, not as text. BBC BASIC's `.bbc` files are tokenised; its `.bas` files are text. *Chapter [8](#chapter-8-getting-programs); Appendix [H](#appendix-h-bbc-basic-and-mmbasic).*

**toshell.uf2.** A tiny program that only hands back to the shell. Copied on through BOOTSEL, it rescues a PicoCalc stuck in a program with no way out. *Chapters [4](#chapter-4-installing-firmware) and [18](#chapter-18-other-systems); Appendices [B](#appendix-b-troubleshooting) and [G](#appendix-g-theory-of-operation).*

**tracker module.** A music file that holds short recordings of instruments and the notes to play them with, not a recording of the whole piece: `.mod`, `.s3m`, `.xm`, `.it`. simimod plays them. *Chapter [16](#chapter-16-music-and-sound).*

### U

**UART.** The Pico's serial port hardware. *Chapters [6](#chapter-6-the-keyboard-bios), [13](#chapter-13-reaching-other-computers) and [23](#chapter-23-testing-and-finding-faults); Appendix [G](#appendix-g-theory-of-operation).*

**UF2.** The file format for programs that run on a Pico. A `.uf2` file is a whole program, ready to copy to the card or, through BOOTSEL, to the Pico. *Chapters [4](#chapter-4-installing-firmware), [5](#chapter-5-the-sd-card) and [8](#chapter-8-getting-programs).*

**UF2 Loader.** See *loader*.

**USB-C.** The PicoCalc's own USB socket, on the top edge. It charges the batteries and carries a serial link to a computer; the keyboard chip's firmware is updated through it. *Chapters [1](#chapter-1-whats-in-the-box), [2](#chapter-2-a-guided-tour) and [6](#chapter-6-the-keyboard-bios); Appendix [B](#appendix-b-troubleshooting).*

**usbdisk.** The shell's command that makes the card appear on a computer as a USB drive, through the Pico's own USB socket. *Chapters [5](#chapter-5-the-sd-card), [7](#chapter-7-the-shell), [9](#chapter-9-moving-files) and [26](#chapter-26-repairs).*

### V

**vi.** The classic UNIX editor, and the shell's own in its UNIX flavour. In the DOS flavour the shell's editor is `EDIT`. *Chapters [7](#chapter-7-the-shell) and [14](#chapter-14-writing).*

**VT100.** DEC's terminal of 1978, whose control codes became the standard way to drive a text screen. calcterm behaves like one. *Chapters [13](#chapter-13-reaching-other-computers), [18](#chapter-18-other-systems) and [23](#chapter-23-testing-and-finding-faults).*

### W

**W (in a board's name).** Wireless: the board has Wi-Fi and Bluetooth. *Chapters [2](#chapter-2-a-guided-tour), [18](#chapter-18-other-systems) and [25](#chapter-25-choosing-a-pico); Appendix [G](#appendix-g-theory-of-operation).*

**Wi-Fi.** Wireless networking. The PicoCalc uses it, on a W board, to set its clock, move files and reach other computers. *Chapters [9](#chapter-9-moving-files), [10](#chapter-10-wi-fi-and-the-clock), [11](#chapter-11-bluetooth) and [13](#chapter-13-reaching-other-computers).*

### Z

**Z-machine.** Infocom's imaginary computer for text adventures. A story file runs anywhere there's an interpreter for it, such as Frotz. *Chapter [17](#chapter-17-games-and-emulators).*

**zip.** A file that packs many files into one, compressed. calczip's `unzip` unpacks one on the PicoCalc. *Chapter [9](#chapter-9-moving-files).*

**ZMODEM.** A way of sending files over a terminal link, with error checking, from 1986. calcterm uses it. *Chapters [9](#chapter-9-moving-files) and [13](#chapter-13-reaching-other-computers); Appendix [D](#appendix-d-where-to-find-things).*

*The definitions are written from this book's own chapters; the chapter references are counted by `scripts/glossary.py` each time the book is built.*
