# Chapter 8: Getting programs

*Draft, 12 December 2026.*

**Summary.** Almost every PicoCalc program is free, and almost all of them live on GitHub, a website where programmers keep their work. This chapter shows how to find a program there, which of its files to download, and where it goes on the card. There's no program to type in, as there was from magazines in the 1980s, and you don't need a GitHub account. A program takes about five minutes to get the first time, and two once you know how.

## GitHub, today's file BBS

If you remember dialing into a bulletin board to download programs, GitHub will feel familiar: it's where people put what they've made, and anyone can take a copy. Each program has its own page, called a **repository**, or **repo** for short. The page shows the program's files, and under them, its instructions, in a file called `README`.

Most of a repo is **source code**, the program as its author wrote it. You don't want that. You want the finished program, ready to run, and that's on the repo's **Releases** page.

## Finding a program

How do you know what programs to download? Three places to look:

- **This book.** Part 3 is a tour of the programs worth knowing, each with a link to its repo.
- **The ClockworkPi forum,** at [forum.clockworkpi.com](https://forum.clockworkpi.com/). Authors announce new programs and new versions there, in the PicoCalc section, each in its own thread. Appendix D gathers the places worth knowing in one list.
- **GitHub's own search.** Type `picocalc` into the search box at the top of any GitHub page. There are several hundred repos; the ones with recent releases and a few stars (GitHub's thumbs-up, which people also use as bookmarks) are the ones being used.

## Downloading a program

Here's the whole journey, with PicoPub, the ebook reader, as the example. Every program works the same way. You will use your web browser on your computer.

1. Open the repo's page: [github.com/ctorkildson-netizen/picopub](https://github.com/ctorkildson-netizen/picopub).
2. On the right-hand side, under **Releases**, select the newest one. It has a green **Latest** label.
3. Read the few lines at the top. They say what's new, and sometimes which board each file is for.
4. Scroll down to **Assets**, the list of files. If it's folded up, select **Assets** to open it.
5. Select `picopub.uf2`. Your browser downloads it to your specified download folder. A .uf2 file is a program ready for the PicoCalc to run; chapter 4 says more.
6. Copy picopub.uf2 into `/pico2-apps/` on the card. Chapter 9 shows the ways to do that; the easiest is the shell's `usbdisk`, or the card in a card reader.
7. At the shell, type `picopub` and press **Enter**.

That's it: copying the file is installing it. There's no installer and nothing to register. To remove a program, delete its file.

> **Not the source code.** Every release has two files at the bottom of its Assets, **Source code (zip)** and **Source code (tar.gz)**, which GitHub adds by itself. They're the author's code, not the program; leave them alone unless you're going to build it yourself (Part 4).

## Which file to choose

A release often has several files, one for each kind of board or each way of running. The Pico in this book's PicoCalc is a Pico 2 W or a Pimoroni Pico Plus 2 W, both built on the RP2350 chip, so look for names with any of these in them:

- **`pico2`**, **`rp2350`** or **`2350`**: built for the RP2350. These are the ones you want.
- **`w`**, as in `pico2w` or `shell-unix-w.uf2`: built for a board with Wi-Fi. Use it on a Pico 2 W or a Pico Plus 2 W; the plain one usually works too, without the wireless parts.
- **`pico`**, **`pico1`**, **`rp2040`** or **`2040`**, without a 2: built for the older RP2040 boards, such as the Pico H the kit came with. They won't run on an RP2350; the shell says `not for this device` and refuses.
- **`picocalc`**: built for the PicoCalc's screen and keyboard. A `.uf2` without it may be for a bare Pico, or for another machine built around one, such as a PicoMite VGA board, and will start with a blank screen.

If nothing in the names or the release notes makes it clear, the repo's README usually does. If that doesn't either, try the likeliest: a wrong guess can't harm the PicoCalc, and the shell refuses anything for the wrong chip.

### What the different kinds of file are

| File | What it is | Where it goes |
| --- | --- | --- |
| `.uf2` | a finished program | `/pico2-apps/` |
| `.zip` | several files packed into one | unpack it first, on a computer or with `unzip` on the PicoCalc (chapter 9), then follow its README |
| `.bas` | a BASIC program as plain text, for PicoMite (BBC BASIC reads these too) | wherever that BASIC keeps its programs (chapter 18, appendix H) |
| `.bbc` | a BBC BASIC program, tokenised: BBC BASIC's own compact saved form (appendix H, "Two kinds of program file") | wherever BBC BASIC keeps its programs (chapter 18, appendix H) |
| `.py` | a MicroPython program | MicroPython's own folder (chapter 18) |
| `.bin` | firmware for the keyboard chip (chapter 6), or for another kind of board | not `/pico2-apps/`: follow its instructions |

## Making the name easy to type

The name you type is the file's name, without `.uf2`, so a file called `PicoCalc_NES_v1.2_pico2w.uf2` would have to be typed in full or enough of it that the tab key can uniquely identify it. Rename it, on the computer or on the PicoCalc, to something short:

```
mv /pico2-apps/PicoCalc_NES_v1.2_pico2w.uf2 /pico2-apps/nes.uf2
```

Now `nes` starts it. Long names work; they're just tiresome on a small keyboard. The one name that must stay exactly as it is, `BOOT2350.UF2` at the top of the card, isn't in `/pico2-apps/` at all (chapter 5).

## Pre-releases, alphas and betas

A release labelled **Pre-release** in orange, or with `alpha` or `beta` in its version, is one the author thinks works but wants more people to try. They're usually fine, and some of the best PicoCalc programs have stayed in beta for months. If something goes wrong, the author would like to know: the repo's **Issues** tab is where to tell them, and a GitHub account (free) lets you post there.

> **Hearing about new versions.** With a GitHub account, a repo's **Watch** button, then **Custom** and **Releases**, emails you each time that program has a new release. Without one, keeping an eye on the program's forum thread is a good way to find out.

## Programs that aren't on GitHub

A few programs come from elsewhere: attached to a forum post, kept on another code site such as SourceForge, or sold in a shop such as itch.io. They're the same files, and go in the same places. Use the same care you'd use with any download: take it from the author's own post or page, not a copy someone else has put up.

> **Can a program harm the PicoCalc?** Not by accident, in practice. The Pico's BOOTSEL loader is built into the chip and can't be changed, so whatever a bad program does to the card or the Pico's flash, chapter 4's BOOTSEL steps put right. Lasting harm takes a program that sets out to do it, or one written very carelessly: raising the chip's core voltage past its limit, writing the RP2350's one-time fuses (which can stop it running ordinary programs, for good), or driving a side-connector pin against whatever you've wired to it. Programs from known authors don't do these things. A program can read and change the files on the card, though, so keep a copy of anything that matters on a computer, as you would anywhere. Chapter 5 shows how to keep a copy of the whole card.

## Programs not written for the shell

Most `.uf2` files made for a Pico 2 with the PicoCalc's screen run from the shell, whether or not their authors had the shell in mind. What they may not know is how to come back to it: switch the PicoCalc off and on, as chapter 4 explains. A few, PicoMite and MicroPython among them, also keep things in the Pico's own memory, and have their own notes on installing (chapter 18).

**A list worth checking first.** Owners keep a forum thread of `.uf2` files they've run under the UF2 Loader, the loader the shell is built on: [List of UF2 files that have been tested with UF2 Loader](https://forum.clockworkpi.com/t/list-of-uf2-files-that-have-been-tested-with-uf2-loader/20652). It also notes that some of the biggest firmware may not fit beside the loader.

## Going further

- Chapter 9: getting the file onto the card.
- Part 3: the programs worth knowing.
- Chapter 18: other systems, whole other ways of using the PicoCalc.

*GitHub's pages as they were on 12 December 2026. The PicoPub steps are from its v1.0 release.*

*Steps 1 to 7 followed on a PicoCalc, start to finish, with a fresh download of PicoPub, by Chris, 18 December 2026.*
