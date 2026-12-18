# Chapter 14: Writing

*Draft, 12 December 2026.*

**Summary.** The PicoCalc has an editor that can be used wherever you are: one built into the shell, word processors started from it, and one inside each of the other systems in chapter 18. This chapter takes them in that order, says how to get out of each, and keeps to the ones that save ordinary text files, which any computer can read.

## Which one

| You want to | Use |
| --- | --- |
| change a settings file, or write a short script, or make a note | the shell's own editor: `vi`, or `EDIT` in the DOS flavour |
| write notes, letters or a long piece with text formatting | Diamond, or mothpad |
| write a program in PicoMite, MicroPython, zeptoforth or uLisp | that system's own editor |
| work on a Luckfox Lyra | micro, which comes with it |

## In the shell

The shell has one editor in each flavour (chapter 7): `vi` in the UNIX flavour, and `EDIT` in the DOS flavour. Both edit a file of up to 64 KB, 40 characters to the line on screen, and both save safely: they write the new version beside the old one first, so a flat battery in the middle of a save can't lose the file. They keep a file's line endings as they were, Windows-style or UNIX-style.

### vi

vi is an old UNIX editor, from 1976, with habits of its own: in vi, keys are commands until you say you want to type. Start it with the file's name:

```
vi /etc/profile
```

vi starts in **normal mode**, where keys are commands. **i** switches to **insert mode**, where they type; **Esc** goes back. The bottom line says which mode you're in. These few are enough to get going:

| Keys | Do |
| --- | --- |
| **i** | start typing, before the cursor |
| **a** | start typing, after the cursor |
| **o** | start typing on a new line below |
| **Esc** | stop typing |
| arrows | move |
| **x** | delete a character |
| **dd** | cut a line; **p** pastes it below the cursor |
| **u** | undo |
| `/word` then **Enter** | find; **n** finds the next |
| `:wq` then **Enter** | save and leave |
| `:q!` then **Enter** | leave without saving |

Lines longer than the screen don't wrap: the view slides sideways to follow the cursor. `view file`, or `vi -R`, opens a file without letting it be changed. The shell's user guide has the rest of vi's keys.

> **Coming from vi?** The shell's vi follows the original's keys, counts included (`3dd`, `12G`), and borrows three things from Vim: visual mode, with **v** and **V**; undo as many times as you like; and **Ctrl+R** to redo. Of the colon commands, it has `:w`, `:q`, `:wq`, `:x` and `:q!`, line numbers and ranges, and `:d`, `:s`, `:m` and `:t`. It leaves out `:e`, `:r`, `:!` and `:set`, named registers and macros, and tag files. It has no marks of your own, only the one that **\`** and **'** use to jump back. Long lines scroll sideways instead of wrapping, and a file can be at most 64 KB.

> **Lost in vi?** Press **Esc** a couple of times, then type `:q!` and **Enter**. You're out, and the file is as it was.

### EDIT

The DOS flavour's `EDIT` is the friendlier of the two, after the EDIT that came with MS-DOS 5: you type, and the menus along the top do the rest. Start it with a file's name, or alone for a new file:

```
EDIT NOTES.TXT
```

Tap **Alt** on its own to open the File menu, or hold Alt and press a menu's letter: **Alt+F** for File, **Alt+E** for Edit, **Alt+S** for Search. File has Save and Exit. Exit asks before it loses a change.

The PicoCalc's keyboard can't send Shift with the arrows, so to select text, hold **Alt** with the arrows instead. **Ctrl+X**, **Ctrl+C** and **Ctrl+V** cut, copy and paste, and **F1** shows the keys.

## Programs started from the shell

These are programs in `/pico2-apps`, started by name like any other (chapter 8). Both are for the Pico 2 family, and save plain text.

### Diamond

Diamond is a word processor with WordStar's keys, for writing formatted text at length. It's by this book's authors. It saves documents as [Markdown](https://www.markdownguide.org/), a plain text file in which `**bold**` means bold and `# Title` a heading, so anything can read them. While you write, the marks are hidden: bold shows as bold, and headings in colour.

Get `diamond.uf2` from the Releases page of [Diamond](https://github.com/ctorkildson-netizen/diamond), make a folder `/documents` on the card, and copy `welcome.md` into it from the `testdocs` folder of Diamond's repository. Then:

```
diamond
```

Open `welcome.md`: it's a short tutorial, read in Diamond itself. The keys you need first:

| Keys | Do |
| --- | --- |
| **Ctrl+K**, then **S** | save, and carry on |
| **Ctrl+K**, then **X** | save, and go back to the shell |
| **Ctrl+K**, then **Q** | close without saving |
| **Ctrl+O**, then **P** | a reading view, in proportional type |
| **F5** | a screenshot (chapter 12) |

The cursor keys work, and so do WordStar's own: **Ctrl+E**, **S**, **D** and **X**, which sit in a diamond under the left hand and give the program its name. As in calcterm, you can tap **Ctrl** and let go instead of holding it.

Diamond keeps the previous version of each document as a `.bak` file when it saves. A document can be up to 384 KB. `diamond-bt.uf2`, on the same page, is Diamond with a Bluetooth keyboard as well (chapter 11), and that's where a real keyboard pays off most.

### mothpad

mothpad, by brackishmeadows, is an editor in the style of Windows Notepad: you type, and the menus are on **F1** to **F4**. **F5** opens a small calculator. Get `mothpad_pico.uf2` from the Releases page of [mothpad](https://github.com/brackishmeadows/mothpad) and start it with `mothpad_pico`.

| Keys | Do |
| --- | --- |
| **Ctrl+S** | save |
| **Ctrl+O** | open, from a list of the card's files |
| **Ctrl+F** | find |
| **Ctrl+Z** | undo |
| **Ctrl+Q** | start mothpad again, asking first if there's unsaved work |

mothpad was written for pelrun's loader, and doesn't know about the shell: to get back to it, save, then switch the PicoCalc off and on (chapter 4). It wraps long lines, keeps a draft while you work in case of trouble, and can keep the last version as a `.bak` file. Left alone for a while, it moves a bar of light around the screen, a "scrubber" meant to keep the screen from holding a ghost of the text; press a key to come back. Its authors say it was written by an AI working with them, and tested on a PicoCalc. It has no licence yet, which means its authors haven't yet given anyone the right to change it and pass it on.

## Inside other systems

Each of the systems in chapter 18 has its own editor, made for writing programs in that system. They're worth knowing even if you never write a program, because they're how you change those systems' settings.

- **PicoMite (MMBasic).** `EDIT` opens the program in memory in a full-screen editor. **F1** saves, **F2** saves and runs it, and **Esc** leaves without saving. **Ctrl+Q** does what F1 does.
- **MicroPython.** In zenodante's builds, `edit("notes.txt")` opens a file in pye, a small editor for MicroPython. **Ctrl+S** saves, and **Ctrl+Q** or **Esc** leaves.
- **zeptoforth.** zeptoed edits files on the card, and can have several open at once. It's loaded once from a computer, and then the word `zed` opens a file by its path; zeptoforth's PicoCalc guide shows both. **Ctrl+W** saves, **Ctrl+V** leaves, and **Ctrl+?** shows the keys.
- **uLisp.** The PicoCalc version has a line editor built in. PicoEdit, announced on the forum in February 2026, is a full-screen editor for it: a separate `.uf2` of uLisp for the Pico 2, which can run a line, a selection or the whole program from inside the editor. It's at [github.com/ErsatzMoco/ulisp-picoedit](https://github.com/ErsatzMoco/ulisp-picoedit).

## On a Luckfox Lyra

A Lyra in place of the Pico runs Linux (chapter 18), and Linux has editors to spare. LyraCalc OS comes with **micro**, an easy editor with the usual keys (**Ctrl+S** saves, **Ctrl+Q** leaves) that colours program code and checks it each time you save. Its `apps` command installs any other Ubuntu program over the network. For example, **nano**, the plainest editor of them, or **WordGrinder**, a word processor that works in a terminal.

## Going further

- Chapter 7: the shell's two flavours, and where `/etc/profile` comes in.
- Chapter 9: getting what you've written onto a computer.
- Chapter 11: a Bluetooth keyboard, for Diamond.
- Chapter 18: the other systems, and how to get them.
- The shell's user guides, one for each flavour, for every key in vi and EDIT: in the `docs` folder of [github.com/BlairLeduc/picocalc-shell](https://github.com/BlairLeduc/picocalc-shell).

*From the shell's user guides (version 1.3), the READMEs of Diamond (0.3.2-alpha) and mothpad (0.1.4, 8 August 2026), PicoMite's manual, the pye in zenodante's MicroPython, zeptoforth's zeptoed guide, the PicoEdit announcement on the forum, and LyraCalc OS's user guide (0.7.0-beta), December 2026. mothpad was started from the shell, and left by switching off and on, by Chris in December 2026.*

*Not tested for this book: EDIT's Alt menus on the PicoCalc.*
