# Chapter 7: The shell

*Draft, 11 December 2026.*

**Summary.** The shell is where everything in this book starts: a command line, like the ones on PCs before windows and mice, made for the PicoCalc by Blair Leduc. From it you look after the files on the card, run programs by typing their names, and set the PicoCalc up the way you like it. This chapter teaches the commands you'll use every day, how to give a program a file to open, and how to make the PicoCalc set its clock and colours each time it starts. It takes about half an hour at the keyboard. You'll need the shell installed (chapter 4).

## Starting it, and getting back

Switch the PicoCalc on, and the shell starts. (That's with the loader chapter 4 installs. With pelrun's original UF2 Loader, hold **Up** while you switch on.) It shows the folder you're in, then a `>`, and waits:

```
/home>
```

This is the **prompt**. Type a command after it and press **Enter**. Here's the first one to know:

```
man
```

`man`, short for *manual*, lists every command. `man cp` explains the copy command.

## Typing at the prompt

The PicoCalc's keyboard is small, so the shell does a lot of typing for you.

- **Up** brings back the line you typed before; press it again for the one before that. **Down** goes forward again. Edit the line and press **Enter** to run it again.
- **Tab** finishes a name for you. Type `cd /pi` and press **Tab**, and the shell fills in `cd /pico2-apps/`. If several names fit, it fills in as much as they share; press **Tab** again to see them all.
- **Left** and **Right** move along the line. **Backspace** deletes before the cursor, **Del** under it.
- **Esc** stops a command that's taking too long, such as a big copy.

> **More keys.** **Home** is **Shift+Tab** (it goes to the beginning of the line) and **End** is **Shift+Del** (it goes to the end). **Ctrl+U** deletes the whole line before the cursor, **Ctrl+W** the word before it, and **Ctrl+L** clears the screen. `history` lists the lines you've typed; they're kept on the card when you run a program, so they're still there when you come back.

## Finding your way round

You met these three commands in chapter 5: `ls` lists the files in a folder, `cd` moves to another folder, and `df` shows how full the card is. Two more:

- `pwd` prints the folder you're in, for when the prompt is too long to read.
- `cd ..` goes up one folder; `cd -` goes back to the one you were in before; `cd` on its own goes home, to `/home`.

UNIX and Linux call a folder a **directory**, and the shell's messages do too. They're the same thing.

## Working with files

| Command | Does |
| --- | --- |
| `cat notes.txt` | shows a file, a long file keeps scrolling |
| `more notes.txt` | shows a long file a screen at a time: **Space** for the next screen, **q** to stop |
| `cp notes.txt old.txt` | copies a file. In this case notes.txt to old.txt |
| `mv old.txt older.txt` | renames a file, or moves it: `mv older.txt /home/archive` |
| `rm older.txt` | removes a file. **There's no undo and no wastebasket** |
| `mkdir archive` | makes a folder |
| `rmdir archive` | removes an empty folder |
| `grep battery notes.txt` | shows the lines of a file that contain a word |
| `find /home -name '*.txt'` | lists every `.txt` file in `/home` and the folders inside it |

Names on the card don't care about capitals: `cat NOTES.TXT` shows `notes.txt`. A `*` stands for any letters, and a `?` for one, so `ls *.txt` lists every text file and `rm *.bak` removes every backup. Be sure of a `*` before you use it with `rm`: type `ls` with the same pattern first, and look.

> **Folders and everything in them.** `cp -r` copies a folder with everything inside it, and `rm -r` removes one. `ls -l` shows sizes and dates, and `ls -a` shows the hidden names too. `head` and `tail` show the first and last ten lines of a file, `wc` counts its lines and words, and `sort` sorts them. `du` shows how much of the card each folder takes, and `hexdump` shows a file's bytes.

> **The classic mistake.** `rm -r *` removes everything in the folder you're in, and everything inside the folders in it, without asking. Typed in the wrong folder, or at `/`, it empties the card. Before any `rm -r`, type `pwd` to see where you are.

## Running programs

Type a program's name, without the `.uf2`:

```
picopub
```

The shell looks for `picopub.uf2` in `/pico2-apps/`, writes it into the Pico's flash memory, and starts it. You'll see it count as it writes. The first time takes a few seconds; after that, only what's changed is written, so starting the same program again takes about a second.

A program somewhere else on the card is run by its path: `/games/chess` or, from inside its folder, `./chess`.

`uf2info picopub` shows what a program's file says about it, without running it: its name, its version if it gives one, when it was built, and how much room it takes.

To come back to the shell, many programs written for it quit with **Ctrl+Esc**; others have their own way out, such as an *Exit* item in a menu. If a program has none, switch the PicoCalc off and on again (with pelrun's original loader, hold **Up** as you switch on). That always works, whatever the program.

### Giving a program a file

Some programs take a file to open, given after the name, as on a PC:

```
pico-oric -t game.tap
```

That starts Blair's Oric emulator with the tape `game.tap` from the folder you're in. The `-t` stands for *tape*: the Oric loaded its programs from cassette, so the emulator treats `game.tap` as the tape in its recorder. By the same habit, `-d` names a disc. Each program's own notes say what it takes. A program that takes nothing says so (`pico-atom: takes no arguments`) instead of starting.

> **What happens when you run a program.** The Pico has room for one program at a time in its flash memory. The shell checks that the file is really for an RP2350 and that it fits, writes it into flash, and restarts the Pico into it. If the power goes out halfway, the PicoCalc comes back to the shell next time. A program can't be given `>` or `|` (next box); those are for commands. And a program that keeps its own files in flash, as PicoMite and MicroPython can, loses them when another program is run: keep your files on the card.

## The PicoCalc's own commands

| Command | Does |
| --- | --- |
| `battery` | how charged the batteries are, and `charging` when they are |
| `backlight` | the screen's and keyboard's brightness; `backlight 200` sets the screen's, `backlight kbd 0` turns the keyboard's off |
| `info` | the shell's version, the Pico, its memory, the clock, the keyboard's BIOS (chapter 6), the card and the battery |
| `date` | the date and time; `date 1214093026` sets it to 14 December, 09:30, 2026 (month, day, hour, minute, year) |
| `ntp` | sets the clock from the internet, on a Pico 2 W (chapter 10) |
| `phosphor amber` | the colour of the text, like an old monitor's: `white`, `green`, `amber` or `default` |
| `poweroff` | switches the PicoCalc off, after a few seconds |
| `reboot` | starts the shell again, as if you'd just switched on: to try a change to `/etc/profile`, say, or when something seems stuck |
| `menu` | the loader's own menu, from chapter 4 |
| `usbdisk` | lets a computer use the card as a USB drive (chapter 9) |
| `bootsel` | puts the Pico into BOOTSEL, for installing firmware (chapter 4) |

The clock forgets the time when the PicoCalc is switched off (unless you've fitted a clock chip, the DS3231 mod in chapter 27), so the next section has the shell set it for you.

## Your settings: /etc/profile

Each time the shell starts, it runs the commands in a file called `/etc/profile`, if there is one. That's where your settings go. A good first one sets your time zone, the clock and the colour, and starts you in `/home`:

```
# /etc/profile: runs each time the shell starts
export TZ=PST8PDT
ntp || echo set the clock: date mmddHHMM
phosphor amber
cd /home
```

A line starting `#` is a note to yourself; the shell skips it. `TZ` is your time zone: `PST8PDT` is California's. Others are `EST5EDT`, `CST6CDT` and `MST7MDT` in the United States, `GMT0BST,M3.5.0/1,M10.5.0` in Britain, and `CET-1CEST,M3.5.0,M10.5.0/3` in much of Europe. The `ntp` line sets the clock from the network once you've given it your Wi-Fi (chapter 10), and if it can't, reminds you to set it by hand.

The shell's editor, `vi`, is all you need to make the file. It's an old UNIX editor with its own habits; chapter 14 covers it properly, and these steps are enough for now:

1. Make the folder (`-p` means it's fine if it's already there):

   ```
   mkdir -p /etc
   ```
2. Open the file in vi:

   ```
   vi /etc/profile
   ```
3. Press **i**. vi is now ready for typing (the bottom line says so). This command puts vi in insert mode.
4. Type the lines above, pressing **Enter** at the end of each.
5. Press **Esc** to stop typing.
6. Type `:wq` and press **Enter** to save the file and leave vi.
7. Type `reboot` and press **Enter** to try it.

If vi gets confusing, **Esc**, then `:q!` and **Enter** leaves without saving, and you can start again.

> **Joining commands.** For those who know a UNIX shell, this one has the everyday parts, but no `if` or `for`:
>
> - `a ; b` runs both; `a && b` runs `b` only if `a` worked; `a || b` only if it failed (the `ntp` line above uses that).
> - `>` sends what a command shows into a file, `>>` adds it to the end, `2>` sends the error messages, and `|` passes it to the next command: `ls /pico2-apps | grep calc`.
> - `NAME=value` sets a variable and `$NAME` uses it; `$?` is the last command's result, 0 if it worked. `PATH` says where programs are looked for.
> - `sh file` runs a file of commands (a script), and so does `./backup.sh`. `test`, or `[ ]`, checks whether a file is there: `[ -d /games ] || mkdir /games`.
> - `select` makes a numbered menu: `select p in picopub calcterm break; do $p; done` lets you pick a program by number.
>
> Blair's user guide has the full set (Going further).

## The DOS flavour

The shell comes in two flavours, chosen when you install it (chapter 4). Everything in this chapter is the UNIX flavour. The DOS flavour does the same jobs with DOS's names, its prompt is `C:\>`, and it works the way PCs did in the 1980s:

| UNIX flavour | DOS flavour |
| --- | --- |
| `ls` | `DIR` |
| `cd`, `pwd` | `CD` |
| `cat`, `more` | `TYPE`, `MORE` |
| `cp`, `mv`, `rm` | `COPY`, `MOVE` or `REN`, `DEL` |
| `mkdir`, `rmdir` | `MD`, `RD` |
| `grep` | `FIND` |
| `uf2info` | `UF2INFO` |
| `vi` | `EDIT`, with menus |
| `/etc/profile` | `C:\AUTOEXEC.BAT` |
| `sh file` | a `.BAT` file, by name |
| `menu` | `EXIT` |
| `man` | `HELP` |

`battery`, `backlight`, `info`, `phosphor`, `ntp`, `poweroff`, `reboot`, `bootsel` and `usbdisk` keep their names, in capitals. `EDIT` is the friendlier editor of the two, with menus at the top of the screen, and DOS's batch files have `IF`, `FOR` and `GOTO`. This book shows the UNIX names; the table translates.

## Going further

- Chapter 9: getting files to and from a computer, with `usbdisk`.
- Chapter 10: Wi-Fi and the clock.
- Chapter 14: vi and EDIT properly.
- Blair Leduc's user guides for the shell, one for each flavour, list every command: in the `docs` folder of [github.com/BlairLeduc/picocalc-shell](https://github.com/BlairLeduc/picocalc-shell).

*From the shell's user guides for version 1.3 (November 2026) and 1.4 (19 December 2026). The `/etc/profile` steps were typed in on a PicoCalc by Chris, 12 December 2026.*
