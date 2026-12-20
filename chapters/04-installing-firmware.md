# Chapter 4: Installing firmware

*Draft, 2 December 2026. Photos and diagrams to come.*

**Summary.** You'll rarely need anything in this chapter. Day to day, a program goes on the PicoCalc by copying it to the SD card and typing its name at the shell. The fiddly part, BOOTSEL and the USB cable, is only for installing the loader once (and again when you update it), or for rescuing a PicoCalc that has got itself stuck.

**What you get for it.** Once this chapter is done, every program lives on the card and starts when you type its name. Most come back to the shell with **Ctrl+Esc**. Your files stay on the card, where the next program can't overwrite them. And you won't need the BOOTSEL button again unless something goes wrong. It's an evening's work at most, once.

A word about *firmware*. On a PC, firmware is the hidden layer under the operating system. On a Pico there's no such layer: whatever runs is the whole of what the chip runs, so a firmware and a program are the same thing, a `.uf2` file. `weather` is a small one that does one job and stops. An NES emulator is a big one that runs other things in turn (game cartridges), as MicroPython and PicoMite (MMBasic) run programs typed into them. To the PicoCalc they're all the same: one `.uf2` at a time.

## How a PicoCalc starts

Three pieces hand over to each other, and it helps to know which is which when something goes wrong.

1. **The loader** (UF2 Loader, by pelrun) lives at the start of the Pico's flash memory. It runs first, every time.
2. **The shell** (by Blair Leduc) lives on the SD card, as `BOOT2350.UF2` in the top folder. The loader loads it from there.
3. **Your programs** live on the card in `/pico2-apps/`. When you type a program's name, the shell copies it into the Pico's program slot (the flash after the loader) and restarts into it.

So the loader is installed once, through USB. Everything else is just files on the card.

## The everyday way: copy and type

1. Copy the program's `.uf2` file into `/pico2-apps/` on the card. Chapter 9 covers the ways to get it there; `usbdisk` is the easiest. Put it there and nowhere else: typing a program's name always runs the copy in `/pico2-apps/`, even at `/` or in the folder holding a newer copy, which is ignored without a word. `which name` shows the file the shell will run.
2. At the shell, type its name without the `.uf2`: `weather`, `calcterm`.
3. Some programs take more words after the name, such as `weather paris`. A program's own instruction page describes this.

To get back to the shell, many programs written for it quit with **Ctrl+Esc**; others have their own way, which their instructions describe. For a program that has no way out at all, see *Getting back to the shell* below.

## Programs not written for the shell

Most `.uf2` files made for a Pico 2 run from the shell in the same way, whether or not their authors had the shell in mind: MicroPython, PicoMite (MMBasic), games, editors such as mothpad. Copy, type the name, and the shell starts them. What they don't know is how to come back.

- **Getting out:** there's no Ctrl+Esc or equivalent. With shell 1.3's loader, switch the PicoCalc off and on, and the shell comes up (the table below has the other setups). Save your work in the program first, its own way.
- **Programs that keep things in flash:** some, PicoMite (MMBasic) among them, keep their settings and files in the Pico's own flash memory as well as on the card. Not every version of those gets along with the loader, because both want the same flash. Chapter 18 says which builds do; when in doubt, use the build its author marks for UF2 Loader.

## Installing the loader and the shell (once)

You need two files from the shell's release page on GitHub:

- `shell-unix-w.uf2` (or `shell-dos-w.uf2`, for a DOS-style shell), the shell for a board with Wi-Fi; on a Pico 2 without it, `shell-unix.uf2`;
- the loader from the same release, built for your Pico's flash size: `bootloader_rp2350_4mb.uf2` for a Raspberry Pi Pico 2 W, or `bootloader_rp2350_16mb.uf2` for a Pimoroni Pico Plus 2 W.

The shell goes on first, so the loader has something to start.

### Step 1: the shell, onto the card

This is the step with the renaming, and the reason for it is simple: the loader only ever starts a file called `BOOT2350.UF2` in the card's top folder. Out of the box, that file is the loader's own menu: a list of the programs on the card, to pick one with the arrow keys and Enter. The shell takes its place:

1. If the card already has a `BOOT2350.UF2` in its top folder, rename it `BOOT2350.ORG`. That keeps the loader's menu; the shell's `menu` command (`EXIT` in the DOS shell) still runs it.
2. Copy `shell-unix-w.uf2` into the top folder and rename it `BOOT2350.UF2`: exactly that, in upper case and nothing added.

**On Windows, show file extensions first.** Windows hides the `.uf2` on the end of a name, so renaming what you see as `shell-unix-w` to `BOOT2350.UF2` quietly gives `BOOT2350.UF2.uf2`, which the loader won't find. In File Explorer, choose **View**, then **Show**, then **File name extensions**, and rename with the extension in view. (A Mac does the same in Finder's settings, under *Show all filename extensions*.)

To go back to the loader's menu, rename them the other way round. Chapter 5 explains why the name has to be exact.

### Step 2: the loader, through BOOTSEL

This is the step that goes wrong, almost always for one of these reasons:

- **The wrong port.** The PicoCalc has two USB ports. The USB-C on the case is for charging and the keyboard chip; it can't install anything. Use the **USB port on the Pico itself**: micro-USB on a Raspberry Pi Pico, USB-C on a Pico Plus 2 W.
- **A hub or dock in between.** Plug straight into the computer. A USB-C dock or hub can hide the Pico from the computer completely.
- **A charge-only cable.** Many cheap USB cables carry power but no data. The Pico lights up, and the computer never sees it.

Then:

1. With the PicoCalc off, find the **BOOTSEL** button on the Pico. On the kit's case it's reached through a vent; a wooden toothpick or the plastic spudger from chapter 1 works. Nothing metal: the board is live once the cable is in.
2. Hold BOOTSEL down, and keep holding it while you plug the Pico's cable into the computer. Let go the button once the cable is in.
3. You should hear a beep from the PC and a drive called **RP2350** appears on the computer. Copy the loader's `.uf2` file onto it. The drive disappears by itself when the copy is done; that's normal.
4. Unplug the cable.

> **Skipping the button.** If the PicoCalc still starts PicoMite, as the kit's does, steps 1 and 2 have an easier way: plug the Pico's USB port into the computer, switch on, and type `UPDATE FIRMWARE` at PicoMite's prompt. The Pico goes into BOOTSEL by itself and the RP2350 drive appears. Once the shell is in, its `bootsel` command does the same (chapter 7).

### Step 3: power off and on

Turn the PicoCalc off and on again. You should see the shell's prompt.

## BBC BASIC, the first program to add

The BASIC this book uses from here on is BBC BASIC, and it starts from the shell like any other program. Download `bbcbasic.uf2` from the Releases page of [our PicoBB fork](https://github.com/ctorkildson-netizen/picobb/releases), copy it into `/pico2-apps/`, and type `bbcbasic`. Try `PRINT "Hello"` to see it work.

From the same page, unzip `bbcbasic-card.zip` onto the card as well. It makes a folder, `/bbcbasic`, with BBC BASIC's libraries and over forty example programs, games among them. Try one with `CHAIN "/bbcbasic/examples/wumpus"`.

`bbcbasic name` runs the program saved as `name.bbc` and offers to go back to the shell when it ends. **Ctrl+Esc** goes back at any time, asking first if the program in memory has changes not saved. Appendix H sets out what's different from PicoMite.

It's Memotech-Bill's PicoBB, with changes for the shell that we've offered back to him. When he takes them, this will point at his own releases.

News, questions and bug reports go to the forum's [BBC BASIC thread](https://forum.clockworkpi.com/t/bbc-basic-for-the-picocalc-shell-0-2-alpha/24192).

## Getting back to the shell

- **From a program:** Ctrl+Esc, in many programs written for the shell.
- **At power-on:** it depends on which loader you have. With shell 1.3 and the loader from its release, no key gives the shell, and holding Up (or F1 or F5) until the screen changes gives the last program you ran. With shell 1.1 or 1.2 on pelrun's own UF2 Loader it's the other way round: no key gives the last program, and holding Up, F1 or F5 gives the shell. A restart that isn't a power-on, such as the one after a BOOTSEL copy, also goes back to the last program. *Checked on a Pico 2 W with shell 1.3's loader, December 2026.*
- **When a program has no way out:** don't worry, nothing is broken. Follow *Step 2: the loader, through BOOTSEL* above exactly, but copy `toshell.uf2` onto the RP2350 drive instead of the loader. It takes the place of the stuck program and hands straight back to the shell.

What starts, by setup:

| Setup | Power-on, no key | Power-on, holding Up, F1 or F5 | A program restarts itself | A program's quit (Ctrl+Esc) |
| --- | --- | --- | --- | --- |
| Shell 1.3, with the loader from its release | the shell | the last program | the program again (hold Up through it, or switch off and on, for the shell) | the shell |
| Shell 1.1 or 1.2, on pelrun's UF2 Loader | the last program | the shell | the program again (hold Up for the shell) | the shell |
| pelrun's UF2 Loader alone, no shell | the last program | the loader's menu | the program again | the loader's menu |

The first row was checked on a Pico 2 W in December 2026; the others are from the loader's and the shell's documentation.

## What BOOTSEL does with a program

With the loader installed, a program copied in BOOTSEL goes into the program slot, not over the loader. That's why `toshell.uf2` can rescue a stuck PicoCalc: it simply replaces the program that's stuck. The one file that does replace the loader is the loader itself.

## Going further

- Chapter 5: the card's folders, and why `BOOT2350.UF2` has to be an 8.3 name.
- Chapter 7: the shell itself.
- Chapter 9: getting programs onto the card from a computer.
- Appendix B: when the PicoCalc won't start, or a program won't come back.
- The loader's and the shell's own pages: [github.com/pelrun/uf2loader](https://github.com/pelrun/uf2loader) and [github.com/BlairLeduc/picocalc-shell](https://github.com/BlairLeduc/picocalc-shell).
