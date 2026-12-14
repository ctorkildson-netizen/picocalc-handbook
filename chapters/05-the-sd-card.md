# Chapter 5: The SD card

*Draft, 11 December 2026.*

**Summary.** The SD card is the PicoCalc's disk: the shell, your programs and everything you keep live on it. This chapter says what's on it and why, how much room you have, how to prepare a bigger card (the one step where a PC's own tools let you down), and how not to be sold a fake. The card in the kit is ready to use, so you need this chapter only when you change cards, need more room, need a test card for a new project, or something on the card goes wrong.

## What the card is

The card has to be formatted **FAT32**, the oldest format every computer still reads. The shell also reads FAT16, which some very small cards use. What it can't read is **exFAT**, the format cards of 64 GB and more come in, or NTFS, Windows' own format for hard disks. A card in either of those looks empty, or not there at all.

The kit's card comes formatted FAT32, so it's ready. It holds ClockworkPi's own menu and the programs it lists, in a folder called `firmware` (chapter 3). A kit bought in December 2026 had the same card as one from early 2025, with newer versions of two programs. ClockworkPi's GitHub has a newer layout, built around the loader, for making a card of your own, but chapter 4 changes the card anyway, so you needn't bother.

Here's the kit's card as it came in December 2026:

| On the card | What it is |
| --- | --- |
| `/firmware/` | ClockworkPi's programs for its menu, as `.bin` files: Lua, MicroPython, the music player, the NES emulator, PicoMite and uLisp. Most of them again as `.uf2` files, FUZIX (a small UNIX) with its disk image, and the menu itself. |
| `/mand.bas`, `/lorenz.bas`, `/bifdiag.bas` | Three BASIC programs for PicoMite (chapter 3) |
| `/BellLabs_Fine.mp3` | A recording for the music player |
| `/Chessnovice_johnybot.nes` | A game for the NES emulator |
| `/picocalc.bmp` | A picture of a PicoCalc with its ports and pins labelled |

## What's on it

Once the shell is installed (chapter 4), the card's top folder holds these, from the shell's own documentation:

| On the card | What it is |
| --- | --- |
| `/BOOT2350.UF2` | The shell |
| `/BOOT2350.ORG` | The loader's own menu, which the `menu` command runs |
| `/pico2-apps/` | Programs, run by typing their names |
| `/etc/profile` | Commands the shell runs each time it starts, one to a line, such as setting the time zone (chapter 7) |
| `/home/` | Your own files; the shell starts here |
| `/ntp/ntp.cfg` | Your Wi-Fi network, for setting the clock (Pico 2 W) |
| `/.shell/` | The shell's own: your command history, and the words given to a program |

Programs that keep settings or files of their own put them in a folder named after themselves, such as `/calcterm/` for calcterm's list of hosts. Each program's instructions say which.

### Looking round the card from the shell

Chapter 7 teaches the shell properly; this is enough to look round the card. When the shell is waiting for you, it shows the folder you're in, then a `>`. So `/home>` means you're in the `home` folder, and `/>` means you're at the top of the card. Type a command after it and press **Enter**:

- `ls`, short for *list*, lists what's in the folder you're in. `ls /pico2-apps` lists another folder, and `ls -l` adds each file's size and date.
- `cd`, for *change directory* (UNIX's word for a folder), moves you: `cd /pico2-apps` to go there, `cd /` to go back to the top.
- `df`, for *disk free*, shows the card's size and how much of it is left.

To see the top of the card, type these two:

```
cd /
```

```
ls
```

The shell's short, clipped command names come from UNIX, where they were chosen in the 1970s to save typing on slow terminals: Teletype Model 33s, which printed ten characters a second. If you chose the DOS-style shell instead, the commands have DOS's names (`DIR` for `ls`); chapter 7 covers both.

Two things you may notice:

- **Names the shell hides.** `ls` leaves out names starting with a dot, and the folders Windows and macOS leave on every card they touch (`System Volume Information`, and the `._` files a Mac makes). They're harmless. `ls -a` shows them.
- **A file ending `.new`.** Whenever the shell writes a file, it writes `name.new` first and renames it when it's complete, so a power cut can't leave you with half a file. If you ever find a `.new` file, the power went at just the wrong moment, and the `.new` file holds the complete new version.

> **Why `BOOT2350.UF2` has to be exactly that.** The loader that starts everything is tiny, and the part of it that reads the card only understands names in the old DOS form, called **8.3**: up to eight letters, a dot, and up to three more, in capitals. `BOOT2350.UF2` fits; `boot2350.uf2.uf2`, or `BOOT2350 (1).UF2` from a second copy, doesn't, and the loader can't see it. That's why chapter 4 is fussy about the rename. Everything after the loader, the shell included, reads long names normally.

## How much room you have

More than you'll use. A program is between a few dozen kilobytes and two megabytes, so the kit's 32 GB card would hold thousands of them; a lifetime's worth of programs, documents and books takes a few hundred megabytes. What fills a card is music: an hour of MP3s is about 60 MB, so a big collection wants a bigger card.

The shell's `df` shows the card's size and how much is free. Don't be alarmed that it's smaller than the label: card makers count a gigabyte as 1,000,000,000 bytes, and computers count it as 1,073,741,824. So the kit's 32 GB card shows as 30G, and a 64 GB card as 59G (chapter 2 explains the two ways of counting). Nothing is missing.

FAT32 has two limits, neither of which you're likely to meet on a PicoCalc: no single file can be 4 GB or more, and a card can be at most 2 TB.

## Bigger cards: formatting FAT32

A card of 64 GB or more usually comes formatted from the factory as exFAT, and has to be reformatted FAT32 before the PicoCalc can read it. That's easy everywhere except Windows, whose Format window won't offer FAT32 for anything over 32 GB.

> **Formatting erases the card.** Copy off anything you want to keep first.

### On Windows

Recent Windows 11 updates lift the limit, but only from the command line. Open **Command Prompt** as administrator, and type this, with your card's drive letter in place of `E:`:

```
format E: /FS:FAT32 /Q
```

If it answers that the volume is too big for FAT32, your Windows hasn't had that update yet. Use a free program instead. **Rufus** (rufus.ie), best known for making bootable USB sticks, does it well: pick the card under *Device*, set *Boot selection* to **Non bootable** and *File system* to **FAT32**, and press Start. Our 64 GB card was formatted this way. **FAT32 Format** (guiformat.exe, from Ridgecrop Consultants) is a smaller program that does only this one job.

Not the SD Association's own *SD Card Formatter*: it's good at what it does, but it formats big cards exFAT, by design.

### On a Mac

1. Open **Disk Utility**, choose **View**, then **Show All Devices**.
2. Select the card itself in the list on the left (the top line for it, not the volume under it).
3. Choose **Erase**, set Format to **MS-DOS (FAT)** and Scheme to **Master Boot Record**, and press Erase.

### On Linux

Find the card's name first, by its size:

```
lsblk
```

Say the card is `sdb`, with one partition, `sdb1`. Unmount it, then format it:

```
sudo umount /dev/sdb1
```

```
sudo mkfs.vfat -F 32 -n PICOCALC /dev/sdb1
```

Check the name twice before the second command: the wrong one formats a different disk. (`mkfs.vfat` comes in the dosfstools package, which most distributions install already.)

## Keeping a copy of the card

Everything that matters on a PicoCalc lives on its card: the shell, your programs, your settings and your files. Cards wear out, and sometimes fail without warning, so keep a copy on a computer and make a new one now and then.

1. Put the card where the computer can see it: in a card reader, or with the shell's `usbdisk` (chapter 9).
2. On the computer, make a folder with the date in its name, such as `PicoCalc card 2026-12-12`.
3. Select everything on the card and copy it into that folder.
4. Eject the card.

To put a copy back, on the same card or a new one, format the card FAT32 (above), then copy everything from the folder onto it. Check that `BOOT2350.UF2` is at the top of the card, and it's ready.

> **A plain copy is enough.** The PicoCalc doesn't need anything copied but the files: the loader finds the shell by its name, not by where it sits on the card, so there's no special imaging program to learn. The copy includes the shell's hidden `.shell` folder, with your command history; that's fine.

## Buying cards

As with the batteries, buy name-brand cards from the maker's own shop or a seller you trust. Fake cards are common, and they lie about their size: a card sold as 128 GB may really hold 8 GB, and quietly lose everything written past that. Nothing warns you; files just come back damaged weeks later.

A new card takes an hour or two to check, and it's worth it. A checker fills the whole card with known data and reads it back:

- **On Windows: H2testw**, free from the German computer magazine c't (heise.de).
- **On a Mac or Linux: F3** (Fight Flash Fraud). On Linux it's in most distributions as the package `f3`; on a Mac, through Homebrew. Then, with the card's folder in place of the path:

  ```
  f3write /media/you/PICOCALC
  ```

  ```
  f3read /media/you/PICOCALC
  ```

If the checker finds the card smaller than its label, send it back. Jason Andress's *Anatomy of a Counterfeit* (crowsolutions.io, written up by Hackaday on 4 December 2026) takes a fake card apart, and shows why they're so hard to spot by eye.

Speed ratings hardly matter. The PicoCalc reads the card far more slowly than even the slowest modern card can go, so the cheapest card from a good maker does as well as the dearest.

## The starter card

The book's GitHub repository has a short list, `starter-card.txt`, of what to put on a freshly formatted card to follow this book: every folder and file, what each is for, and the project each program comes from. It's a list, not a download: you take each program from its own project's Releases page, so you always get the newest. The list is dated, and if a project has moved on since, its own instructions win.

## Going further

- Chapter 4: putting the shell and the loader on the card.
- Chapter 9: getting files onto the card from a computer, `usbdisk` among them.
- Appendix B: when the card isn't found, or files go missing.

*The layout and the 8.3 rule are from the shell's documentation (shell 1.3). Formatting and checking have not yet been tried for this chapter.*
