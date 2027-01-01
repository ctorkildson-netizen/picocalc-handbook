# Chapter 20: Setting up

*Draft, 29 December 2026.*

**Summary.** Programs for the PicoCalc in C are built on a PC with Raspberry Pi's free Pico SDK and copied to the card as a `.uf2` file. This chapter installs the tools, builds Blair Leduc's text starter as it comes, changes it into a first program of your own, and runs that from the shell. Then it looks at the one setting people most want to change, the processor's speed: what running past 150 MHz buys, and what it costs.

## What you need

- A PC running Windows, macOS or Linux, and an internet connection for the first build.
- About 4 GB of free space for the SDK and its tools.
- A way to copy a file onto the card (chapter 9).
- Some C. This chapter shows every step, but it doesn't teach the language.

Nothing here needs the USB cable or BOOTSEL: the shell runs what's on the card.

## Installing the tools

Four things are needed: the **Pico SDK**, Raspberry Pi's library for its chips; a **compiler** that makes code for the Pico's Arm processor; **CMake**, which drives the build; and **picotool**, which makes the `.uf2` file. You install the first three, and the SDK fetches and builds picotool itself on the first build.

> **Which SDK.** The SDK in this chapter is 2.3.1, the newest in December 2026, and the text starter is written for it. Its README asks you to always use the latest SDK, so when a newer one comes out, update the SDK and the starter together.

### The easy way: Raspberry Pi's extension

On Windows, and on a Mac, the simplest route is Raspberry Pi's own extension for Visual Studio Code, the free editor. Install VS Code, add the extension called **Raspberry Pi Pico** from its Extensions list, and it downloads the SDK, the compiler, CMake and picotool into a folder of its own the first time a project asks for them. The text starter is set up for it: open the starter's folder, and the extension's **Switch Board** command picks your Pico. If you haven't used VS Code before, Raspberry Pi's free guide *Getting started with Raspberry Pi Pico-series* walks through installing it and the extension a step at a time, and building a first program with them.

### By hand, on Linux

On Debian, Ubuntu or Raspberry Pi OS, these two commands install everything, the SDK included, into a folder called `pico` in your home folder:

```
sudo apt install git cmake python3 build-essential gcc-arm-none-eabi libnewlib-arm-none-eabi libstdc++-arm-none-eabi-newlib
git clone --branch 2.3.1 --recurse-submodules https://github.com/raspberrypi/pico-sdk ~/pico/pico-sdk
```

Then tell the build where the SDK is, by adding this line to the end of `~/.bashrc` and opening a new terminal:

```
export PICO_SDK_PATH=~/pico/pico-sdk
```

On Windows, the same commands work inside WSL, Microsoft's Linux for Windows. On a Mac, Raspberry Pi's guide *Getting started with Raspberry Pi Pico-series* gives the equivalent with Homebrew.

## Your first build

Before changing anything, build the starter as it comes. It's a demonstration of all its drivers, with a prompt that takes commands, and if it builds and runs, everything is in place.

```
cd ~/pico
git clone --branch v0.18 https://github.com/BlairLeduc/picocalc-text-starter hello
cd hello
mkdir build
cd build
cmake -DPICO_BOARD=pico2_w ..
make -j4
```

- `--branch v0.18` takes the starter's release of 19 December rather than whatever is newest that day, so the steps here match what you get. Chapter 24 says why we pin releases.
- `-DPICO_BOARD=pico2_w` is the board the program is for. Use `pico2` for a Pico 2 without the radio, and `pimoroni_pico_plus2_w_rp2350` for a Pico Plus 2 W.
- The first build takes a few minutes, because it builds picotool too. Later ones take seconds.

The result is `picocalc-text-starter.uf2` in the `build` folder.

## Putting it on the PicoCalc

1. Copy the `.uf2` into `/pico2-apps/` on the card, under a short name of your own: `starter.uf2`.
2. At the shell, type `starter`.

It greets you with **Hello from the PicoCalc Text Starter!** and a `Ready.` prompt. `help` lists its commands, which try out the screen, the keyboard, the card, the sound and the battery; chapter 21 tours them. `exit` goes back to the shell.

## Your first change

Now make it yours. Replace everything in `main.c`, in the `hello` folder, with this:

```c
#include <stdio.h>

#include "drivers/picocalc.h"
#include "picocalc_shell.h"

int main()
{
    picocalc_init();

    printf("Hello, PicoCalc!\n");
    printf("Press any key to go back to the shell.\n");
    getchar();

    picocalc_shell_exit();
    return 0;
}
```

- `picocalc_init()` starts the screen, the keyboard and the card, and sends `printf` to the screen and `getchar` to the keyboard, so ordinary C works.
- `picocalc_shell_exit()` goes back to the shell. It comes from the shell's own header, `picocalc_shell.h`, which the starter carries a copy of. A program run without the shell, straight from BOOTSEL, has nowhere to go back to, and the call returns.

Build again with `make -j4` in the `build` folder, copy the new `picocalc-text-starter.uf2` to `/pico2-apps/hello.uf2`, and type `hello` at the shell.

The starter's other files, its demonstration commands among them, are still built in, unused. When your program grows, chapter 21 shows which of the starter's drivers you need, and the names to change in `CMakeLists.txt` so that the file comes out called `hello.uf2`. Chapter 24 has the house rules a program keeps, starting with Ctrl+Esc to quit.

> **For old Unix hands.** Under the magic, it's the C you know, cross-compiled for another machine. `make` still does the building: CMake only writes the Makefile, from the list of libraries the program names. Nothing comes prebuilt. The SDK and the starter are compiled from source along with your program, so a header can't disagree with its library, and each one's version is fixed by pinning it to a release (chapter 24), which is the old provenance check written down. Stubs and harnesses are still how the core gets tested: the starter's own tests run its card code on the PC against disk images, and chapter 23 covers that and the emulator that runs the whole machine. `printf` out of the serial port is still the first debugger, and a debug probe adds the breakpoints the old kernels never allowed. And vi works fine.

## When it doesn't build

- **`PICO_SDK_PATH` not set**, or the SDK not found: the `export` line above wasn't run in this terminal. Open a new one, or type it there.
- **`FatFs ff.c not found`**, or a missing header from `lib/`: the SDK was cloned without `--recurse-submodules`, and its libraries are missing. In the SDK's folder, `git submodule update --init` fetches them.
- **The board changed but the build didn't**: CMake remembers the board. Delete the `build` folder and start the build again.
- **It builds, but the shell says it can't find it**: the name you typed must match the file in `/pico2-apps/`, without the `.uf2`. `which hello` shows what the shell will run.

Chapter 23 covers what to do when it builds and then goes wrong.

## What's different on a Pico

C on a Pico is C, but the machine under it isn't a PC. These are the differences that catch people out, each with where the book covers it.

- **Little memory, and no guard rails.** 520 KB holds everything, and the stack is a few KB of it. A stack that overflows doesn't stop with an error: it quietly writes over whatever is next to it. Large arrays belong in static memory, not inside a function. Appendix G, *The stack*, and chapter 23.
- **The flash is for the program, the card for your data.** While the Pico writes to its own flash, the program can't run from it, on either core. Settings and files go on the card. Appendix G.
- **`float` is fast, `double` less so.** The RP2350 does `float` in hardware and helps with `double`, which is slower; an RP2040 does both in software. Use `float` where its precision is enough.
- **Two cores, sharing everything.** The second core is yours to use, but both see the same memory, so anything they both touch needs one of the SDK's locks. The SDK book's chapter on `pico_multicore`.
- **PSRAM isn't always memory.** The PicoCalc's own 8 MB chip is reached a few bytes at a time through PIO, as a store; only PSRAM on the Pico itself, as on a Pico Plus 2, works as ordinary memory. Appendix G, *Two kinds of PSRAM*.
- **The keyboard is another computer.** Keys, the battery and both backlights come from the keyboard's own chip over I²C, and your program asks it. Chapter 6, and chapter 21 for the starter's driver.
- **One radio for Wi-Fi and Bluetooth.** They share it, and its pins. Chapter 11, and chapter 22 for parts that handle it.

The one setting people most want to change, though, is the clock.

## The clock speed

The Pico 2's RP2350 runs at **150 MHz**, the speed Raspberry Pi rates it for. The SDK can set it faster with one call, and many people's first experiment is to do so: Blair's Doom runs at 300 MHz. It works, but it's less of a free lunch than it looks.

### What it buys

Work done by the processor alone gets faster in step with the clock. Blair measured a BASIC interpreter on a Pico Plus 2 W at 150, 200, 250 and 300 MHz, and its speed rose with the clock to within 3% at every step: twice the clock, twice the work. For an emulator, a game's drawing or anything else that keeps the processor busy, that's the whole attraction.

### What it costs

- **It's outside the datasheet.** Raspberry Pi doesn't promise the chip will work above 150 MHz. Blair's boards all have, at 300 MHz with the core voltage raised a little, but each chip is its own test.
- **More power.** A faster chip draws more current, and the battery doesn't last as long. We haven't measured how much on the PicoCalc.
- **Everything that counts the clock has to be checked again.** The clock drives more than the processor. The links to the screen and the card (SPI), the programmable pins (PIO), the sound, the flash, the PSRAM and the radio all take their timing from it, or from a clock that should follow it. Each one has to be set again for the new speed, and each one fails differently if it isn't.

### The worked example: Blair's Doom

Blair's notes from porting Doom are the best account of the last point, and they're public: `docs/hardware-notes.md` in his `picocalc-doom` repository on GitHub. Three things in them stand out.

**The screen got slower as the processor got faster.** By default, when the SDK moves the main clock, it moves the peripherals' clock off it onto a fixed 48 MHz. The screen's SPI link was asked for 75 MHz and quietly got 24, at every speed tried, so drawing a frame went from 19.6 to 58 milliseconds: the faster processor drew the screen three times slower. The fix is a build setting, `PICO_CLOCK_ADJUST_PERI_CLOCK_WITH_SYS_CLOCK=1`, and setting the SPI speed again after every change of clock.

**Only some speeds are worth having.** SPI divides its clock by whole numbers, so the screen only gets its full 75 MHz when the main clock divides into it exactly. At 150 MHz it does, and at 300 MHz it does. At 200 MHz the screen gets 50 MHz: the program runs a third faster and the screen a third slower. So the choice is 150 or 300, and nothing between.

**Some faults don't show.** The PSRAM's timing is worked out once, at start-up. Left alone at 300 MHz, three of its settings were wrong at once, and it didn't fail: it returned the odd wrong byte, found as scattered rubbish in a text buffer. Wi-Fi's chip did the same at 250 MHz, answering with garbage. A test that only checks the program starts would pass both.

### If you do it

- Choose **300 MHz** and nothing between, for the screen's sake.
- Raise the core voltage first, from 1.10 V to 1.20 V, with `vreg_set_voltage(VREG_VOLTAGE_1_20)`, then `set_sys_clock_khz(300000, true)`. Blair's notes give the full order, flash and PSRAM included.
- Build with `PICO_CLOCK_ADJUST_PERI_CLOCK_WITH_SYS_CLOCK=1`, and set every SPI speed after the change.
- Test what the change touches, not just that the program starts: the screen's speed, the card, the sound's pitch, and the PSRAM and Wi-Fi if you use them.
- Leave 150 MHz as the default if you can, and offer 300 as a choice. That's what Blair's later emulator notes settle on, and it keeps anyone whose chip doesn't like the faster speed in business.

## Going further

- Raspberry Pi's *Getting started with Raspberry Pi Pico-series* and the *Raspberry Pi Pico-series C/C++ SDK* book, both free from raspberrypi.com: the SDK in full.
- Chapter 21: the text starter's drivers, one by one.
- Chapter 22: picocalc-extras, for screenshots, Bluetooth, the network and more.
- Chapter 24: the house rules, version numbers and releases.

*Built and run for this chapter, 29 December 2026: the text starter v0.18 with Pico SDK 2.3.1, for a Pico 2 W, as it comes and with the `main.c` above, both in PicoCalcEmu 2.25.7 (chapter 23). The hello program, and its return to the shell, also tried on a PicoCalc the same day. The clock section is from Blair Leduc's `hardware-notes.md` and `emulator-lessons.md` in picocalc-doom, and the SDK 2.3.1 sources; power at 300 MHz not measured. Not tested for this book: the VS Code extension, WSL and macOS.*
