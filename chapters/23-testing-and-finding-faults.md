# Chapter 23: Testing and finding faults

*Draft, 23 December 2026.*

**Summary.** Most of the time, the way to try a program is to put it on the card and run it. Sometimes a PC is quicker: to check a change in a few seconds, to run the same test after every build, or when your PicoCalc is busy with something else. This chapter covers PicoCalcEmu, an emulator of the whole PicoCalc, and its command-line runner, which can boot a program, press keys and take screenshots by itself. It’s Antonio Tamairón’s, and it’s closed source and paid for, with a free demo. We use it because nothing open does the job as well today, and this chapter says what the open alternatives can and can’t do. Nothing else in the book needs it: every program can be tried on a real PicoCalc instead, and in the end it has to be. The chapter ends with the tools and habits that help when a program breaks.

## PicoCalcEmu

PicoCalcEmu runs on Windows and Linux, and emulates the PicoCalc with a Pico 2 W by default: the RP2350’s two cores, the screen, the keyboard, the SD card, the PSRAM, sound and Wi-Fi. It can also be a Pimoroni Pico Plus 2 or Plus 2 W, or an original Pico. It runs the UF2 Loader, so Blair Leduc’s shell starts and launches programs from an emulated card, as on the real thing. Drag a `.uf2` onto its window and it runs. Since version 2.25.7c, the window can also connect the emulated PicoCalc’s USB serial port to a real serial port on your PC, so a terminal program, or a firmware’s own tools such as zeptoforth’s zeptocom.js, talk to it as they would to the real machine.

It’s sold on itch.io by Antonio’s company, Scalar Soft, the makers of the SCALAR calculator in chapter 18: [scalarcalc.itch.io/picocalc-emulator](https://scalarcalc.itch.io/picocalc-emulator). The price has moved about while he finds his level, between about 4 and 11 euros, with sales and a bundle with SCALAR, so check the page; there’s a free demo to try first. Antonio answers questions and fixes things quickly, in the forum’s “PicoCalcEmu - A Great PicoCalc Emulator” thread and on the emulator’s itch.io page; in December 2026 a new version came out most days.

It comes with two programs for the command line:

- **`picocalc_headless`** runs a program with no window, for as long as you say, types what you tell it to, and saves screenshots.
- **`sdtool`** makes a card image from a folder on your PC, and unpacks one back into a folder, so you can put files on the emulated card and read what a program wrote.

## A test you can run again

Here’s the test we ran when calcterm 0.6.1 learnt to leave with Ctrl+Esc (chapter 13), on Linux; on Windows the programs end in `.exe`. First a card image, made from an empty folder (128 MB is the smallest `sdtool` makes):

```
mkdir empty
sdtool create card.img 128 empty
```

Then run calcterm for nine seconds of the PicoCalc’s time, press Ctrl+Esc at four seconds, and take a screenshot before and after:

```
picocalc_headless calcterm.uf2 -lang en -sd card.img -t 9000 -k '4000:{^ESC}' -shot 3800:before.png -shot 5200:after.png -scale 2
```

In `after.png`, calcterm says “No shell to go back to”, which is right: run on its own, with no shell, there’s nowhere to go. It showed the new key reached the new code, in under a minute, without touching a PicoCalc.

What’s in that command:

- **`-t 9000`** is how long to run, in the emulated PicoCalc’s milliseconds, not your PC’s. A slow PC takes longer, but the program sees the same nine seconds.
- **`-k MS:TEXT`** types TEXT starting at that moment, about 120 milliseconds a key. `\n` is Enter; `{ESC}`, `{F1}` and the arrows `{UP}` and so on are those keys; `{^c}` or `{^ESC}` holds Ctrl. Leave each burst of typing time to finish before the next.
- **`-shot MS:FILE`** saves the screen at that moment, and **`-o FILE`** at the end; **`-scale 2`** makes them 640 pixels square, easier to read.
- **`-sd card.img`** puts the card in. Afterwards, `sdtool extract card.img out` unpacks it into a folder called `out`, so you can read any file the program wrote.

Whatever the program sends to its serial port appears in the terminal, and a summary at the end says how much it drew and read. The runner doesn’t know whether your test passed: you decide, by looking at the screenshots and the files. Keep a screenshot that’s right, and compare later ones against it, and the same test catches the day a change breaks something. The README that comes with it has the rest, including `-board` for the Pimoroni boards, `-savestate` to start from a saved moment, and `-gdb` to debug with GDB.

## What it can’t tell you

An emulator is a model of the PicoCalc, written from the chips’ manuals, and a model is only as right as its maker’s reading of them. “It works in the emulator” means the program is probably right; the PicoCalc gets the final word. Things we’ve met:

- **The boot ROM is Antonio’s model of Raspberry Pi’s, not a copy.** The chip’s built-in start-up code behaves as its manual says, which isn’t always what the chip does.
- **What a pin does electrically isn’t modelled.** On a new Pico Plus 2 W in December 2026, the shell left one pin in a state that let the PSRAM chip interfere with the flash, so programs wouldn’t load; a fix has gone to Blair. A fault like that is outside what an emulator can show; only the PicoCalc found it.
- **Some keys can’t be typed.** `-k` has no Alt, and no way to tap Ctrl on its own, so calcterm’s Alt+F5 menu and its tapped Ctrl were tested on the PicoCalc instead. The emulator’s window has the whole keyboard.
- **The network is pretend.** Wi-Fi joins an emulated network, where the PicoCalc gets the address 10.0.2.15. It tests that a program joins and talks, not how far your Wi-Fi reaches.
- **The battery is a setting, not a measurement.** The runner can pretend a battery is at any level, but how long a charge lasts takes a PicoCalc: the handbook’s `programs/webbatt` measures it.
- **Timing is close, not exact.** Programs see the right clock, but by default reading the flash takes no time at all; `-flashtiming` makes it realistic, and slower.

## The open alternatives

None of these is a PicoCalc. Each is a Pico, and none has the PicoCalc’s keyboard chip, so a program that reads the keyboard won’t get far. They’re worth knowing for the parts of a program that don’t need the PicoCalc’s own hardware.

- **[rp2040js](https://github.com/wokwi/rp2040js)**, MIT-licensed, emulates the original Pico’s RP2040 and is what the Wokwi simulator runs for the Pico. It doesn’t do the RP2350.
- **[Wokwi](https://wokwi.com)** also simulates a Pico 2 and Pico 2 W, online. Its own documents list the RP2350’s new PIO instructions as not yet done, and they don’t say its RP2350 emulator is open source.
- **[rp2350sim](https://github.com/akhenakh/rp2350sim)**, Apache-licensed, is a new RP2350 emulator (version 0.9.0, December 2026) with PIO, DMA, SPI, an SD card and Wi-Fi. It models a Pico 2 and parts you’d wire to one, not a PicoCalc. One to watch.

## Testing on your PC, with no emulator

Much of a program has nothing to do with the hardware: the part that decodes a picture, follows a terminal’s escape codes, or reads a settings file. That part can be built for your PC with its ordinary compiler and tested there in a moment, free and open, with no emulator at all. The trick is a few small stand-in header files for the Pico parts it mentions, so it compiles on a PC.

calcterm does this. Its `host/` folder builds the terminal’s VT100 engine, the screen drawing, the setup menu and the file-transfer code for Linux; `make` runs their tests, and `make check` also feeds the terminal what real Linux programs send and checks what it draws. They run in seconds, and catch a broken change before anything goes near the card. The emulator, and then the PicoCalc, are for what’s left.

**Two kinds of test.** This chapter has both, so it’s worth naming them. A *unit test* checks one piece on its own: give the VT100 engine these characters, and the screen should hold these letters. calcterm’s `make` runs those. A *regression test* checks that something which once worked still does: the emulator screenshot kept and compared after every change, or a test written the day a bug was fixed, so the bug can’t quietly come back. Unit tests help find where a fault is; regression tests notice that one has appeared. A few of each, run every time you build, beat a great many run once.

## Tools and habits for when it breaks

How to debug is a book of its own. This is what works on a PicoCalc.

- **Print what’s happening.** The cheapest window into a program is text sent to its serial port. With the Pico SDK’s output on the UART, `printf` comes out of the PicoCalc’s own USB-C socket, which your PC sees as a serial port: open it at 115200 baud with any terminal program, such as PuTTY on Windows or `screen` on Linux. In the emulator, the same output appears in the terminal you ran it from. When a program stops with nothing on the screen, look there first: the SDK’s `panic()` prints its message before it stops.
- **Stop it and look.** Raspberry Pi’s Debug Probe lets GDB pause a running Pico, step through it a line at a time, and read its variables. It needs the Pico’s three SWD pins (clock, data and ground): on the Pico itself, inside the case, or brought out to the side connector as in chapter 27. On the PC, OpenOCD talks to the probe, `openocd -f interface/cmsis-dap.cfg -f target/rp2350.cfg -c "adapter speed 5000"`, and then GDB, given your program’s `.elf`, connects with `target remote localhost:3333`.
- **Or stop it on your PC.** `picocalc_headless -gdb 3333` does the same with no probe: the emulated PicoCalc waits for GDB to connect, and the program ends when GDB lets go.
- **In BASIC, trace it.** Both of the PicoCalc’s BASICs can show which lines run, with `TRACE ON`; MMBasic’s `TRACE LIST` shows the last few after the fact. Appendix H has both.
- **Bring evidence.** When you ask for help, or someone asks you: the program’s version from its first screen (chapter 24), what you pressed, what you expected, and a screenshot (Shift+F5). calcterm’s Alt+F4 also saves the last 16 KB the other computer sent, so a drawing fault can be replayed exactly; an idea worth copying in your own programs.
- **Assert what you assume.** `assert()`, from C’s `<assert.h>`, checks something that can’t happen, and if it does, stops the program and names the file and line, on the serial port. A bug then stops where it starts, not three functions later. The Pico SDK’s Release builds, which is how most programs are released, define `NDEBUG` and take every `assert()` out, so they cost nothing in the program you share; it also means they catch nothing there, so test with a Debug build too.
- **Change one thing at a time,** so you know which change did it.
- **Keep a card that works.** A copy of it (chapter 5) means a broken experiment costs a minute, not an evening.
- **Try the build you’ll release,** on a PicoCalc, before you release it: not the last build you happened to test.
- **When something’s fixed, keep the test that showed it,** so it can’t quietly come back.

## Going further

- PicoCalcEmu: [scalarcalc.itch.io/picocalc-emulator](https://scalarcalc.itch.io/picocalc-emulator), its README for the command-line options, and the forum’s “PicoCalcEmu - A Great PicoCalc Emulator” thread (the older “Pico Calc Emulator” thread has its history).
- calcterm’s `host/` folder, for testing on your PC: [github.com/ctorkildson-netizen/calcterm](https://github.com/ctorkildson-netizen/calcterm).
- Raspberry Pi’s [Debug Probe documentation](https://www.raspberrypi.com/documentation/microcontrollers/debug-probe.html), for wiring the probe and starting OpenOCD and GDB.
- Chapter 20, for building a program in the first place; chapter 24, for the habits that keep a program working.

*From PicoCalcEmu 2.25.7’s README and its itch.io page and devlog, Wokwi’s Pico 2 documents, rp2350sim’s package page, Raspberry Pi’s Debug Probe documentation, and the forum’s “Pico Calc Emulator” thread, all read 22 and 23 December 2026. The calcterm test was run with PicoCalcEmu 2.25.7 on Linux on 22 December 2026. The OpenOCD line is Raspberry Pi’s for the RP2040 with the RP2350’s target file in its place, not yet tried with a PicoCalc.*
