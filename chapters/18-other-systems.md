# Chapter 18: Other systems

*Draft, 11 December 2026. Every entry is a snapshot of that date.*

**Summary.** The shell is one way to use a PicoCalc. There are a dozen others: whole languages, operating systems and firmwares, each made by people who love them. This chapter is a map of them, so you know what's out there and how to try it. You don't need it to follow the rest of the book; read it when you're curious what else your PicoCalc could be.

## How this chapter is written

This is the chapter where a book like this can most easily be unfair, so here are its rules.

- **It describes; it doesn't rank.** No entry is called better than another. Each says what its system is, mostly in its own project's words, and what it needs.
- **Every entry has the same parts,** in alphabetical order: what it is, who makes it, which boards it runs on, how it gets along with the shell, where to get it, its licence, and when we checked.
- **Who gets a section** is decided by a rule, not by taste: a release or a working build, a change in the last year, documentation, and users beyond its author. Everything else that drives the PicoCalc gets a line in the table at the end. Being in the table says nothing about quality: many of those are young, or one person's careful work.
- **Nothing is called abandoned.** Each entry gives its last release or change, and you can draw your own conclusions.
- **Every entry is a snapshot** of the date at the top of this chapter, taken from each project's own pages. Systems move faster than books: for anything newer, the project's own pages are the place to look.

If we've got your system wrong, or left it out, tell us, on the forum or with a [correction](https://github.com/ctorkildson-netizen/picocalc-handbook/issues/new?template=correction.yml) in the book's GitHub repository, and it will be fixed.

## Trying another system

Every system here is a single file you put on the Pico, usually a `.uf2`. Most can be run from the shell like any other program (chapter 4), but few know the way back: switch off and on, or use `toshell.uf2` (Appendix B). Systems that keep their files in the Pico's own flash, as PicoMite and MicroPython can, may clash with the loader, which wants the same flash; each entry says what's known. And a few replace the loader altogether, so after them you install it again, as in chapter 4.

## FUZIX

A small UNIX-like operating system by Alan Cox, for machines too small for Linux. ClockworkPi's PicoCalc build is on the kit's card, with the disk image it runs from.

- **Boards:** Pico (the kit's card); a Pico 2 build, from Wez Furlong's FUZIX fork, is on ClockworkPi's GitHub.
- **With the shell:** not tested for this book. It needs its own disk image on the card (forum: pelrun).
- **Get it:** the kit's card, or ClockworkPi's PicoCalc repository.
- **Licence:** GPL-2.0 (FUZIX).
- **Last release:** PicoCalc build 1.1 (Pico 2), 6 April 2025.

## Linux on a Luckfox Lyra

Not a Pico at all: the Luckfox Lyra is a small Linux board that fits the Pico's socket, and turns the PicoCalc into a pocket Linux terminal. LyraCalc OS, by LucaWoro, is "a small Linux distribution" based on Ubuntu 24.04, made for the 320 by 320 screen; Calculinux provides Linux drivers for the PicoCalc's keyboard, screen and sound.

- **Boards:** Luckfox Lyra (RK3506G2) only.
- **With the shell:** doesn't apply; nothing in Parts 1 to 3 runs on it.
- **Get it:** github.com/LucaWoro/lyracalc-os; github.com/Calculinux.
- **Licence:** MIT (LyraCalc OS and Calculinux's drivers).
- **Last release:** LyraCalc OS 0.7.0-beta, October 2026. Sound needs a small hardware change on the Lyra; its documentation says how.

## MicroPython

Python for microcontrollers, by Damien George and many others. Several PicoCalc versions exist. zenodante's drivers give a REPL, an editor and a VT100 terminal, with builds for the Pico, Pico 2 and Pico 2 W, and one with the ulab and eigenmath maths libraries. LofiFren's PicoCalc MicroPython, for the Pico 2 W, adds an app menu, games, a synthesiser, Wi-Fi, an SSH client and a desktop dashboard for moving files.

- **Boards:** Pico, Pico 2, Pico 2 W (zenodante); Pico 2 W (LofiFren).
- **With the shell:** not tested for this book. Its files live in the Pico's flash, so check before mixing it with the loader (chapter 4).
- **Get it:** github.com/zenodante/PicoCalc-micropython-driver; github.com/LofiFren/PicoCalc.
- **Licence:** MicroPython itself is MIT; LofiFren's is MIT; zenodante's repository doesn't state one.
- **Last release:** zenodante 2025-05-02; LofiFren v3.1, October 2026.

## .NET nanoFramework

C# on a microcontroller. You write programs in Visual Studio on a PC and send them to the PicoCalc over USB. Sydney680928's PicoCalcNano drivers, published as NuGet packages, cover the keyboard, the screen, the card, sound, a console and an editor, and include a game launcher with Snake and Pong.

- **Boards:** Pico 2 W (developed on it), Pico, and a Waveshare ESP32-S3-Pico.
- **With the shell:** not tested for this book.
- **Get it:** github.com/Sydney680928/PicoCalcNanoFramework, and nanoframework.net.
- **Licence:** Apache 2.0 (the drivers).
- **Last release:** v0.6.0, December 2026.

## PicoMite (MMBasic)

The BASIC from chapter 3, by Geoff Graham (MMBasic) and Peter Mather (the Pico version): a complete development system with an editor, graphics, sound, files, and on a W, networking. Version 8.00, in beta, adds `.app` programs: Doom, Heretic and Hexen, ScummVM adventure games, an SQL database, curl, MicroPython and a BBC Micro, each run from PicoMite.

- **Boards:** Pico, Pico 2, Pico 2 W, and Pico Plus 2 W, each with its own build.
- **With the shell:** use a build made for UF2 Loader, since PicoMite keeps programs in flash too (chapter 4).
- **Get it:** the kit's card; Geoff Graham's site; PicoCalc builds on github.com/madcock/PicoMiteAllVersions.
- **Licence:** MMBasic's own; the PicoCalc repository doesn't state one. See Geoff Graham's site.
- **Last release:** 8.00.00b6, December 2026 (checked in chapter 3).

## Picoware

A whole firmware by jblanked, for the PicoCalc and a dozen other handhelds: a desktop, file manager, code editor and REPL, an app store, Wi-Fi and Bluetooth, an MP3 player and picture viewer, a Game Boy emulator, games, and interpreters for MMBasic, JavaScript and C. It has its own UF2 bootloader on the PicoCalc, a desktop simulator, and an online flasher.

- **Boards:** Pico 2 W in the PicoCalc, among others.
- **With the shell:** not tested for this book; it brings its own loader.
- **Get it:** github.com/jblanked/Picoware.
- **Licence:** GPL-3.0.
- **Last release:** v2.6.0, 2026.

## Retros Deck

A bare-metal operating system and "retro workstation" for the PicoCalc, by pbeffrey: a DOS-style shell, Lua and Lisp interpreters, a 6502 assembler and monitor, a sprite editor, an e-book reader, a memo pad, a WAV player, and a Commodore VIC-20 emulator (you supply the VIC-20's ROMs). It also runs in a web browser, and can be put on a PicoCalc from the browser over USB.

- **Boards:** Pico 2 (RP2350).
- **With the shell:** not tested for this book.
- **Get it:** revisionpc.com, with a Getting Started guide and a starter pack for the card.
- **Licence:** the core is free to use but closed source; the programs, scripts and examples that come with it are MIT-licensed.
- **Last release:** v0.9-beta, 29 November 2026.

## RPPicoOS

"A small C-programmable computer for your PicoCalc," by VintaBytes: a command line, a code editor, a compiler for a subset of C89, and a virtual machine that runs what it compiles. Documented in Spanish and English.

- **Boards:** Pico 2 W.
- **With the shell:** not tested for this book.
- **Get it:** github.com/VintaBytes/RPPicoOS.
- **Licence:** not stated in the repository.
- **Last release:** November 2026.

## SCALAR

A symbolic scientific calculator for the PicoCalc, with a computer algebra system, by Antonio Tamairón of Scalar Soft. It differentiates, integrates, factors, solves equations and does Laplace transforms; it handles matrices, statistics, complex numbers, numerical methods, and 2D and 3D plots; and it comes with 122 worksheets for science and engineering. MicroPython 1.29 and a scripting language of its own are built in. It can update itself over Wi-Fi, and a video tutorial in 15 chapters, in English and Spanish, goes with it.

- **Boards:** Pico 2 W.
- **With the shell:** it's installed through BOOTSEL as the Pico's whole firmware, in place of the loader and the shell; not tested for this book.
- **Get it:** scalarcalc.itch.io/scalar.
- **Licence:** sold, not free: pay what you want, from €5.99, in December 2026.
- **Last release:** 1.0.69, December 2026.

## Satchel/OS

A whole small computer in one firmware, by James of Honey Badger Universe: its own shell, RASH, with history and tab completion; BASIC, Tiny C, Forth and PILOT; a notes editor; and a keyboard-driven desktop with a file browser (`startx`). Deleted files go to a trash, and `restore` brings them back. On a Pico 2 or 2 W it also plays MP3s and silent video, and on the 2 W it has Wi-Fi, network time and a remote shell.

- **Boards:** Pico, Pico 2, Pico 2 W. Version 4.0.0 was checked on hardware only on the Pico 2 W; the other two builds were checked as files.
- **With the shell:** it's installed through BOOTSEL as the Pico's whole firmware, in place of the loader and the shell; not tested for this book.
- **Get it:** github.com/HoneyBadgerUniverseLLC/Satchel\_OS (the user guide is in docs).
- **Licence:** GPL 3.0, with older parts MIT.
- **Last release:** 4.0.0, December 2026.

## uLisp

Lisp for microcontrollers, by David Johnson-Davies of Technoblogy. The PicoCalc version turns it into "a self-contained handheld Lisp computer", with its own editor. It's on the kit's card.

- **Boards:** Pico (the kit's card); other boards from uLisp's site.
- **With the shell:** not tested for this book.
- **Get it:** the kit's card; github.com/technoblogy/ulisp-picocalc; ulisp.com.
- **Licence:** uLisp is MIT; the PicoCalc repository doesn't state one.
- **Last release:** 4.8f on the kit's card; October 2025 on GitHub.

## zeptoforth

A Forth for the Pico family, by Travis Bemann, with its own editor (zeptoed), multitasking and networking. PicoCalc support is built in, with its own guide in the project. On a Pimoroni Pico Plus 2 or Pico Plus 2 W it uses the extra flash, and the board's PSRAM as a RAM disk.

- **Boards:** Pico, Pico W, Pico 2, Pico 2 W, Pico Plus 2 and Pico Plus 2 W.
- **With the shell:** not tested for this book.
- **Get it:** github.com/tabemann/zeptoforth (see USING\_THE\_PICOCALC.md).
- **Licence:** MIT.
- **Last release:** 1.17.2.2, 26 November 2026.

## A line each

| System | What it is | Where |
| --- | --- | --- |
| CalcOS | a calculator-focused OS | INSCCOIN/CalcOS |
| Cala's Pokecom BASIC | a standalone BASIC for the Pico 2 W | CalaMaclir |
| Coyote OS | a small OS | laingcc |
| Frank OS | an RP2350 OS with a GUI; not yet ported to the PicoCalc | rh1tech/frankos |
| graphite | a TI-83-style graphing calculator | moodoki |
| GungOS | an engineering firmware built on Picoware | cmeboye |
| LexxOS | a FreeRTOS-based OS | Enigma0960 |
| Logo | Picta Logo and pico-logo | BlairLeduc |
| Lua | a small Lua with a prompt, graphics, keys and the card | benob/picocalc\_lua |
| LuOS | a small OS | Kniffler |
| MicroOS | a firmware in pure Python | fiefdx |
| NuttX, Zephyr | ports of two real-time OSes | shtirlic; kuroneko |
| Pico/OS | a PicoCalc environment | HoneyBadgerUniverseLLC |
| PicoCalc Studio | a C editor and compiler on the PicoCalc itself; made for an ESP32-P4 board, with a smaller Pico 2 W version | hexadevti/picocalc-studio |
| PicoDeck | an app platform around Lua | PicoDeck |
| picocalc\_forth | a Forth based on jonesforth | Javier-varez |
| picocalc-os-rs | an OS in Rust | LegitCamper |
| PicoRuby R2P2 | a Ruby shell | kishima |
| pshell | a small Unix-like shell with vi and a C compiler, all on the Pico; in vi, h, j, k and l move | benob/picocalc-pshell, from lurk101 |

*Emulated machines, from the 386 PC to the Jupiter Ace, are in chapter 17.*

## Going further

- Chapter 3: PicoMite, hands on.
- Chapter 4: running other systems from the shell, and the flash they share.
- Chapter 17: games and emulated machines.

*Sources: each project's own README and releases, read 11 December 2026; Michael Adcock's forum threads for projects off GitHub. Only PicoMite has been run for this chapter.*

*Added 22 December 2026, from the forum survey: Lua (May 2025), pshell 2.1.5 and PicoCalc Studio 0.1.0, from their READMEs; SCALAR 1.0.69 from its itch.io page and its forum thread. Not tried for this book.*
