# Chapter 22: picocalc-extras

*Draft, 19 December 2026.*

**Summary.** picocalc-extras is a box of parts for your own programs: Shift+F5 screenshots, a file picker, picture decoders, a Bluetooth keyboard, mouse and gamepad, Wi-Fi, the web and Secure Shell (SSH). Each part came out of a program that needed it, and each goes into yours with a line or two of build settings. This chapter says what each part does, what it needs, and how to add one. It’s our own repository, and everything in it is free to use. You need chapter 20’s setup first, and a program on Blair’s text starter (chapter 21).

## What’s in the box

| Part | What it gives your program | Needs |
| --- | --- | --- |
| `screenshot/` | **Shift+F5** saves the screen as a picture, as in chapter 12 | the card |
| `picker/` | a list of the card’s files to choose from, with folders, a title, and a preview | the card |
| `images/` | JPEG, PNG and BMP pictures, fitted to any size of frame | nothing |
| `bluetooth/` | a Bluetooth keyboard, mouse and gamepad, paired with btpair (chapter 11) | a Pico 2 W, the card |
| `net/` | Wi-Fi from the shell’s `ntp.cfg` (chapter 10), connections in and out, ping, the time | a Pico 2 W, the card |
| `http/` | one web page fetched, for public data such as a forecast | `net/` |
| `ssh/` | logging in to another computer securely, and running commands there | `net/` |
| `fatfs/` | the card, built the way the text starter wants it | the text starter |
| `picocalc_clock.h` | the shell’s clock, for programs written for our earlier one | the shell |

The parts lean on each other only as the last column says: a program that wants SSH brings in `fatfs/`, `net/` and `ssh/`, and nothing else.

## Adding a part to your program

The example adds a Bluetooth keyboard, because it shows every step. The other parts go in the same way, and each one’s README has a section called “Using it in a program” with its own lines to copy.

1. In your program’s folder, add picocalc-extras as a git submodule:

   ```
   git submodule add https://github.com/ctorkildson-netizen/picocalc-extras modules/picocalc-extras
   ```
2. Pin it to the latest release, so it changes only when you say so:

   ```
   git -C modules/picocalc-extras checkout v2.8
   ```
3. In your program’s `CMakeLists.txt`, choose the Pico 2 W, before the line `pico_sdk_init()`:

   ```cmake
   set(PICO_BOARD pico2_w)
   ```
4. After the line that makes your program (`add_executable`), bring in the part and link it:

   ```cmake
   include(modules/picocalc-extras/bluetooth/bluetooth.cmake)
   target_link_libraries(myprogram picocalc_btkbd)
   ```
5. In your program’s C code, start the card, then the keyboard:

   ```c
   #include "btkbd.h"
   
   fs_init();       /* the card first: the pairings are kept on it */
   btkbd_init();    /* then the Bluetooth keyboard's keys come in with the PicoCalc's */
   ```

From then on, the Bluetooth keyboard’s keys arrive through the text starter’s usual keyboard reads, mixed in with the PicoCalc’s own. Most programs need nothing more.

> **Why a submodule, pinned?** A submodule is a copy of another repository kept inside yours, at one version you choose. Pinned to a release, your program builds the same way next year as today, however much picocalc-extras has changed meanwhile. To take a newer release, check out its tag and build again. A release that would break programs pinned to the one before it gets a new first number (2.x to 3.0), and its notes say what to change.

## The parts

### Screenshots

Two files, for two kinds of program. `lcdshot.c` reads the screen back and saves it, so it works in any program on the text starter: call `lcd_screenshot()` when **F10** arrives, since the keyboard chip sends **Shift+F5** as **F10**. `pdcshot.c` is for programs drawn with PDCurses, the text-window library that Rogue, Empire and Colossal Cave Adventure use: it redraws curses’ own copy of the screen, and hooks into the keyboard code so the program itself needs no change.

Either way the picture is a 320 by 320 BMP in `/screenshots`, named after the program and dated from the shell’s clock when it’s set (chapter 12).

> **After scrolling.** Up to the text starter 0.17, `lcdshot.c`’s picture came out rotated if the text driver had scrolled the screen. The text starter 0.18 reads the screen back as it looks, scrolled or not.

### The file picker and the pictures

The picker lists a folder on the card, folders first, then the files your program may be interested in, and returns the one chosen. It can show a title or a picture across the top, call your code to draw a preview beside the list, and take keys of your own, each with a line in its help box. The picture viewer (chapter 15) is built on it.

The decoders read JPEG, PNG and BMP pictures and fit them to a frame of any size, keeping their shape. They never touch the card or the screen themselves: your program hands them the file and takes the pixels, so they also run on a PC, where they’re tested. A few kinds aren’t read: progressive JPEGs, interlaced or 16-bit PNGs, and compressed BMPs.

`HOWTO.md` in the repository is a walk through both, built round `examples/showpic`, about 130 lines that list the pictures on the card and show the one you pick.

### Bluetooth

A keyboard, a mouse and a gamepad, all at once. btpair, the system utility that pairs them (chapter 11), is built from this part, and the pairings it keeps on the card are the ones every program reads. The keyboard’s keys come through the usual reads; the mouse and gamepad each have a function a program calls when it wants them.

> **Building it.** The Bluetooth code comes with the Pico SDK (BTstack, by BlueKitchen), and it needs the SDK’s `develop` branch for Bluetooth Low Energy keyboards. The README says why, and lists two small fixes to BTstack that `bluetooth.cmake` makes for you.

### The network

`net/` joins the Wi-Fi network named in `/ntp/ntp.cfg`, the file the shell’s `ntp` already uses, read with the shell’s own code. So a program on the network needs no settings of its own. It gives a program Transmission Control Protocol (TCP) connections, out to other computers and in from them for a server, along with name lookups, ping, and the time from the internet. calcterm’s telnet and calcftp (chapter 9) are built on it.

`http/` fetches one web page over plain Hypertext Transfer Protocol (HTTP). That’s fine for public data such as a forecast; nothing private should go over it, since anyone on the way can read it. `ssh/` is for private things: it logs in to another computer over SSH and runs commands there, as calcterm’s SSH does. It’s libssh2, with the Pico SDK’s own copy of Mbed TLS, running over `net/`’s connections.

### The card and the clock

`fatfs/` builds the card’s file system the way the text starter’s own build does, as one library a program links. Everything in picocalc-extras that touches the card uses it.

The clock used to live here too. It moved into the shell at 1.1, and a new program reads it with `picocalc_shell_time()` from the shell’s `picocalc_shell.h`. `picocalc_clock.h` stays for programs written for the old one.

## Small programs to copy from

Each release has ready-built programs attached, with a list of their MD5 checksums to check them against (chapter 8). Each is also a short example of a part at work:

- **btpair** pairs Bluetooth devices (chapter 11): `bluetooth/`.
- **toshell** hands straight back to the shell, the way out of a program with no exit (Appendix B).
- **keytest** shows every key as it arrives, from the PicoCalc and a Bluetooth keyboard side by side, for settling what a key really sends.
- **ping** and **weather**: `net/` and `http/`. weather also shows how a program takes the arguments typed after its name in the shell (chapter 7).
- **sshprobe** logs in to a computer and runs one command, and says at which step it failed if it can’t (chapter 13): `ssh/`.

One more is source only: `examples/stackguard`, two build settings and a few lines that turn a stack overflow’s black screen into a **STACK OVERFLOW** message.

## Adding to picocalc-extras

If you’ve written something for your own program that another could use, it may belong here rather than in a copy of its own: one place to fix it, and everyone who pins a release gets the fix. `CONTRIBUTING.md` says what a part looks like: a folder with its code, a `.cmake` file a program brings in with one line, and a README with its “Using it in a program” section. Send it as a pull request; chapter 24 covers those.

> **Licences.** picocalc-extras is MIT-licensed: use it in anything, keeping the notice. Some of what it builds on keeps its own licence, and the README lists them: ShapoNES in `nes/`, shared with Shapoco’s permission; the JPEG and PNG decoders that `images/` uses; and BTstack, which comes with the Pico SDK under Raspberry Pi’s licence for the Pico W and Pico 2 W.

## Going further

- The repository: [github.com/ctorkildson-netizen/picocalc-extras](https://github.com/ctorkildson-netizen/picocalc-extras). Each part’s README has the details this chapter leaves out.
- Chapter 21: the text starter, which every part here builds on.
- Chapter 24: version numbers, releases, and sending changes to other people’s projects.

*From picocalc-extras v2.8, its READMEs and its programs, December 2026. The programs listed are built and attached to each release by its Programs workflow. calcterm, calcftp, Diamond and the picture viewer use these parts and were each tried on a PicoCalc with a Pico 2 W; the scrolling fix is from the text starter 0.18’s notes, not yet tried. v2.8’s programs, built on the text starter 0.18 and shell 1.4, were tried in PicoCalcEmu on 20 December 2026.*
