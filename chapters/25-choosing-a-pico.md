# Chapter 25: Choosing a Pico

*Draft, 14 December 2026.*

**Summary.** The PicoCalc's computer is a small board in a socket on the mainboard, and you can swap it for another. The kit's Pico H is the oldest and slowest of the boards that fit; a Pico 2 W runs everything in this book for a few dollars. This chapter compares the boards, says which systems run on which, and helps you choose one. Chapter 26 shows the swap, and Appendix E has the full numbers.

> **State of the art, December 2026.** The PicoCalc came out in early 2025 with a Pico H: a Raspberry Pi Pico with its pins fitted, built round the RP2040 chip of 2021. Raspberry Pi's RP2350 followed in the Pico 2 (August 2024) and the Pico 2 W (November 2024), with twice the memory, 520 KB, faster processors, and Wi-Fi and Bluetooth on the W. Since then, boards such as Pimoroni's Pico Plus 2 W have added 8 MB of PSRAM on the board itself, and the RP2350B, a larger version of the chip with more pins. What a swap to a Pico 2 W gains: Blair Leduc's shell and everything in Parts 2 and 3 that depends on it, the network and Bluetooth, and twice the memory. What the RP2040 still does well: PicoMite, MicroPython, FUZIX, uLisp and zeptoforth all run on it, and the kit's own card was made for it. *This box is brought up to date with each edition.*

## The boards that fit

| Board | Chip | Memory | Radio | Blair's shell | Price, about |
| --- | --- | --- | --- | --- | --- |
| Raspberry Pi Pico, Pico H | RP2040 | 264 KB | None | No | $4, $5 |
| Pico W, Pico WH | RP2040 | 264 KB | Wi-Fi and Bluetooth | No | $6, $7 |
| Pico 2 | RP2350 | 520 KB | None | Yes, without the network | $5 |
| Pico 2 W, Pico 2 WH | RP2350 | 520 KB | Wi-Fi and Bluetooth | Yes | $7, $9 |
| Pimoroni Pico Plus 2 W | RP2350B | 520 KB, and 8 MB of PSRAM | Wi-Fi and Bluetooth | Yes | $20 |
| Waveshare ESP32-S3-Pico | ESP32-S3 | 512 KB, and 2 MB of PSRAM | Wi-Fi and Bluetooth LE | No | $9 |
| Luckfox Lyra | RK3506G2 | 128 MB | None | No: it runs Linux | From $19 |

Prices are in US dollars, from the makers and the big shops in December 2026, before postage. Outside the US they often cost more, and the postage can cost more than the board.

An H in the name means the pins are already soldered on, which is what the PicoCalc's socket needs. Pimoroni also makes a Pico Plus 2 without the radio.

> **Which chip is on the board.** Since mid-2025 Raspberry Pi has made the RP2350 only in its A4 stepping, so a Pico 2 bought today almost certainly has one. A4 fixes the input-pin fault called E9 (Appendix B) and some security bugs, and Raspberry Pi now rates the RP2350's pins as 5-volt tolerant, but only while the chip is powered, and not the pins that double as analogue inputs. The shell's `info` command shows rev 2 for the first chips and rev 3 for later ones, A4 included.

## What decides it

**The chip.** A program is built for one chip. A program for the RP2040 won't run on the RP2350, or the other way round, and neither runs on the ESP32-S3 or the Lyra at all. Most systems come in a build for each RP chip, so get the one for your board. Blair's shell, and the programs in `/pico2-apps` that it starts, are for the RP2350 only.

**The radio.** Only the boards with a W in their name have one, and the ESP32-S3-Pico. Everything in chapters 10, 11 and 13 that goes over the air needs it: network time, telnet, SSH, FTP and Bluetooth keyboards. The Pico 2 W and the Pico Plus 2 W use the same radio chip, the Infineon CYW43439 (on the Plus 2 W, inside Raspberry Pi's RM2 module), so a program that works with one works with the other.

**Memory.** 520 KB is plenty for the shell and its programs. A few want much more: Doom needs the 8 MB of PSRAM on a Pico Plus 2 W (chapter 17). That isn't the 8 MB PSRAM chip on the PicoCalc's own mainboard, which every board can use, but only a little at a time, like a disk. PSRAM on the Pico board itself works as ordinary memory. Appendix G explains the difference.

**The shell on a Plus 2 W.** On some Pico Plus 2 W boards, first seen on one with the A4 revision of the RP2350, shells before 1.4.1 say `no UF2 Loader partition table` and won't run programs, and `bootsel` brings up no drive. Other boards with PSRAM may be affected too. Shell 1.4.1 fixes it, so use that or later.

**The socket.** Every board here has the Pico's shape and pins, so it plugs straight in. The Pico Plus 2 W has a USB-C socket where the Picos have micro-USB, and its plug won't go through the case's hole until you widen it slightly (chapter 26).

## Which systems run where

From chapter 18, which has the details of each:

| System | RP2040: Pico, Pico W | RP2350: Pico 2, Pico 2 W | Others |
| --- | --- | --- | --- |
| Blair's shell (Parts 2 and 3) | No | Yes | Pico Plus 2 W |
| PicoMite (MMBasic) | Yes | Yes | Pico Plus 2 W |
| MicroPython | Yes | Yes |  |
| zeptoforth | Yes | Yes | Pico Plus 2, Pico Plus 2 W |
| .NET nanoFramework | Pico | Pico 2 W | ESP32-S3-Pico |
| FUZIX | Pico | Pico 2 |  |
| Picoware | No | Pico 2 W |  |
| uLisp | Pico |  |  |
| Linux | No | No | Luckfox Lyra |

A blank means we haven't found a build, not that one can't exist.

## Which to buy

- **For this book: a Pico 2 W.** It runs everything in Parts 2 and 3, and Raspberry Pi's price for the Pico 2 W is $7 as of December 2026. Buy it as the Pico 2 WH, with its pins already soldered on, for a little more, unless you're happy to solder them yourself.
- **For Doom and other big programs: a Pimoroni Pico Plus 2 W.** It needs its pins soldered on, and the case's USB hole widened (chapter 26).
- **For Linux: a Luckfox Lyra.** It's a different machine, with its own systems and its own way of working (chapter 18).
- **The kit's Pico H** is worth keeping. FUZIX, uLisp and the kit's own card run on it, and it's a spare if a board ever fails. Swapping means taking the back off each time, though, so you'll probably settle on one board and leave it in.

Buy from one of Raspberry Pi's approved resellers (raspberrypi.com lists them by country), or from Pimoroni or Waveshare directly. Cheaper look-alikes exist, and some differ in their memory or their pins, so a program may not run on them.

## Going further

- Chapter 2: how to tell which board you have.
- Chapter 26: swapping the board, and widening the USB hole.
- Chapter 18: each system, and the boards it runs on.
- Appendix E: each board's numbers. Appendix G: the two kinds of PSRAM.

*From the makers' pages for each board (Raspberry Pi, Pimoroni's Pico Plus 2 W, Waveshare's ESP32-S3-Pico and Luckfox Lyra), and chapter 18's checks, December 2026. Not tested for this book: whether the shell runs on the Pico Plus 2 without the radio; what else runs on the ESP32-S3-Pico (the forum's "ESP32-S3 powered PicoCalc working" thread, September 2026).*
