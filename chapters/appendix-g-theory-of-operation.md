# Appendix G: Theory of operation

*Draft, 4 December 2026. How the PicoCalc fits together underneath: where things live, what survives a reset or switching off, and why you can always get back.*

## Two computers, not one

A PicoCalc has two processors. The **Pico** runs your programs. A second, smaller chip on the mainboard, the **keyboard chip** (an STM32, running ClockworkPi's own firmware), looks after the keyboard, the batteries, the screen's backlight and the power button. The Pico asks it for keys and battery level over a two-wire link called I²C, short for Inter-Integrated Circuit (I²C runs on pins GP6 and GP7).

That split explains things that otherwise look odd. The green light by the screen is the keyboard chip's, so it lights even when the Pico is doing nothing. And when the Pico restarts, the keyboard chip carries on regardless.

## The processor

The Pico 2 W's chip, the RP2350, has two processor cores, each running at 150 MHz as standard. Each core can run as an Arm Cortex-M33 or as a RISC-V core (Hazard3); a program chooses which when it's built, and almost everything for the PicoCalc uses Arm. Most programs run on one core and leave the second idle; some (emulators, games, anything with sound) give the second core a job of its own. The older Pico H uses the RP2040: two Cortex-M0+ cores at 133 MHz.

## How everything connects

The Pico talks to the rest of the PicoCalc through its numbered pins (GP0 to GP29). On the version 2.0 mainboard, almost all of them are spoken for:

| Pins | Go to | How |
| --- | --- | --- |
| GP0, GP1 | The USB-C port's serial chip (CH340) | Serial (UART0) |
| GP2–GP5, GP20, GP21 | The PicoCalc's PSRAM chip | PIO |
| GP6, GP7 | The keyboard chip | I²C |
| GP8, GP9 | The keyboard chip | Serial (UART1) |
| GP10–GP15 | The screen | SPI |
| GP16–GP19 | The SD card | SPI |
| GP22 | The SD card's detect switch | Input |
| GP26, GP27 | The speakers and headphone socket | PWM audio |
| GP28 | Nothing: the one free pin |  |

The side header brings out 3V3, GP2, GP3, GP4, GP5, GP21, GP28 and GND. Apart from GP28, those pins are shared with the PSRAM chip, so anything you wire there can't be used at the same time as a program that uses the PSRAM.

## How the processor talks to them

To the processor, every device is a handful of memory addresses. Each part of the chip that handles input and output (a peripheral) has registers that appear at fixed addresses, and the processor drives it by writing numbers there and reading numbers back, with the same instructions it uses for memory.

- **GPIO** (general-purpose input/output) is the simplest. Writing a 1 to a pin's bit in one register makes the pin go to 3.3 V; writing a 0 makes it 0 V. Reading another register tells you whether a pin is high or low right now. The SD card's detect switch on GP22 is read this way.
- **Serial links** send numbers one bit at a time down a wire. The program writes a byte into the peripheral's register, and the peripheral does the timing. The PicoCalc uses three kinds, named in the table above: **UART** (universal asynchronous receiver-transmitter: two wires, one each way, as on old serial ports), **SPI** (Serial Peripheral Interface: a clock wire, a wire each way and a select wire, fast, used for the screen and the card), and **I²C** (two wires shared by everything on them, each device with an address, used for the keyboard chip).
- **PWM** (pulse-width modulation) switches a pin on and off very fast and varies how long it stays on; smoothed out, that becomes the PicoCalc's sound.

A key press is a good example of all this together. Every few milliseconds a timer interrupts the core; the program asks the keyboard chip over I²C, by writing its address and a request into the I²C peripheral; the keyboard chip answers with the next key from its queue, and the program reads it back from the same peripheral.

## Doing several things at once

The cores don't have to do all the work themselves. Three parts of the chip take jobs off them:

- **Interrupts.** A peripheral (a timer, the serial port, a pin) can stop the core in the middle of what it's doing, have it run a short routine, then let it carry on. The PicoCalc's keyboard is read this way, every few milliseconds, while a program gets on with its work.
- **DMA** (direct memory access). A DMA channel copies data between memory and a peripheral by itself, for instance a whole screenful to the display, while the core does something else.
- **PIO** (programmable I/O). Twelve tiny processors, each running a few instructions of its own program, that can speak almost any wiring protocol at exact timings. The PicoCalc uses them for its PSRAM chip and its audio; other programs use them for things the chip has no hardware for, such as video output.

## Where everything lives

| Place | Size | What's there | Survives a restart? | Survives switching off? |
| --- | --- | --- | --- | --- |
| **Boot ROM** | 32 KB, inside the RP2350 | The code that starts the chip, and BOOTSEL's USB drive | Yes, it can't change | Yes |
| **Flash** | 4 MB on the Pico 2 W, 16 MB on the Pico Plus 2 W | The loader, then the program slot | Yes | Yes |
| **SRAM** | 520 KB, inside the RP2350 | The running program's variables, its heap and its stack | No | No |
| **PSRAM** | 8 MB | Extra working memory, for programs that use it (below) | No | No |
| **Watchdog scratch registers** | Eight 32-bit words | Small notes passed across a restart (below) | Yes | No |
| **SD card** | Yours to choose, up to 2 TB (FAT32's limit, chapter 5) | The shell, programs, settings, everything you keep | Yes | Yes |

The rule of thumb: anything a program wants to keep goes on the card. Everything in memory is gone the moment the power goes.

## The stack

Of the 520 KB of SRAM, a program's main stack gets 4 KB (a block at the very top of SRAM, which the SDK calls SCRATCH\_Y). The stack holds each function's local variables while it runs, and it grows downwards towards everything else. Nothing stops it by default: a deep recursion or a big local array runs off the bottom and writes over other memory, and the usual result is a black screen. The Pico SDK's stack guard turns that into a fault you can catch; picocalc-extras' `stackguard` example shows it, and Appendix B says what to do when it happens.

## Two kinds of PSRAM

There are two quite different places 8 MB of PSRAM can come from, and they're not interchangeable.

- **The PicoCalc's own chip** (an ESP-PSRAM64H) sits on the mainboard, wired to six of the Pico's pins (GP2–GP5, GP20 and GP21). A program reaches it through the RP2350's programmable I/O (PIO), a few bytes at a time, like a disk: useful for storage, too slow to run code from. It also ties up those pins, including GP4 and GP5 on the side header.
- **PSRAM on the Pico module itself**, as on the Pimoroni Pico Plus 2 W. This is wired to the RP2350's own memory interface, so it appears as ordinary memory: a program can read, write and even run code from it at speed. matherp's PicoMite build for the Plus 2 W depends on this, which is why it won't run on a plain Pico 2 W.

## Starting up, and the notes left across a restart

When you switch on, the boot ROM runs first. Unless BOOTSEL is held, it starts what's at the beginning of flash: the loader. The loader then either starts the program in the program slot, or loads the shell from the card (`/BOOT2350.UF2`) into SRAM and runs that. (The program slot is simply the part of flash after the loader, where the program you last started from the shell is kept.)

Programs get back to the shell the same way. A program asks to go back by writing a short note into the watchdog's scratch registers (a magic number, and "load the shell from the card"), then restarting the chip with the watchdog. Those registers survive that kind of restart, so the loader finds the note, acts on it and clears it. It's how `picocalc_shell_exit()` and `toshell` work. Switching off clears the registers, which is why a power cycle always starts afresh.

## "Where's my Ctrl-Alt-Del?"

There isn't one key that resets everything, but there's a ladder, and each rung works when the one above it doesn't:

1. **The program's own quit key.** Programs written for the shell have one; many use Esc or Ctrl+Esc. They tidy up (leave Wi-Fi properly, close files) and return to the shell.
2. **Switch off and on.** Hold the power button until the PicoCalc goes off, then press it again. Memory is cleared, and the loader starts afresh.
3. **`toshell` through BOOTSEL.** If a program starts by itself and won't let go, copy `toshell.uf2` onto the RP2350 drive in BOOTSEL. It replaces the program and hands straight to the shell.
4. **Reinstall the loader through BOOTSEL.** If flash itself is in a mess, copy the loader onto the RP2350 drive again (chapter 4, step 2). Your card isn't touched.

## Why a Pico can't be bricked

BOOTSEL lives in the boot ROM, and the boot ROM is part of the chip: no program can change it, and no failed update can damage it. Whatever is in flash, holding BOOTSEL while the Pico powers up always brings up the RP2350 drive, and copying a good `.uf2` onto it always puts things right. The worst a program can do is need rung 4.

*The keyboard chip is an STM32F103R8 (a CKS32F103 on the v2.0 mainboard, by ClockworkPi's schematic), at I²C address 0x1F (chapter 6). The loader shows no menu of its own at power-on: something always starts, such as the shell, or the screen stays blank (Chris, 18 December 2026). Not tested for this book: whether a newer Pico 2 W's flash size differs.*

Checked on: 4 December 2026, mainboard v2.0, Pico 2 W and Pimoroni Pico Plus 2 W.
