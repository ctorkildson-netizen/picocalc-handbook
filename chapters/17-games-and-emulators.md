# Chapter 17: Games and emulators

*Draft, 12 December 2026.*

**Summary.** The PicoCalc plays games two ways. Some are ports: a game rewritten to run on the PicoCalc itself, such as Rogue, Colossal Cave Adventure or Doom, or written in PicoMite's BASIC. Others are emulators: a whole old computer or games console, recreated in software, running its own programs as it always did. This chapter is a map of both, from the classic games of the 1970s up to a 386 PC running DOS and Windows.

## Before you start

- **ROMs are yours to find.** An emulator needs the old machine's built-in software, its ROM, and most of those are still their makers' copyright. So nearly every emulator here comes without one, and its README says which files it wants and where they go. This book doesn't say where to get them.
- **Games, too.** An emulator plays the old machine's games, from tape, disk or cartridge images on the card. Many are still someone's property; some have been released free by their owners, and the projects' pages point to those.
- **Getting back to the shell.** Most of these were written before the shell, for pelrun's loader menu. Start them by name like any program (chapter 8). The ones that know about the shell say how to go back, such as **Ctrl+Esc** or **F2**; for the rest, switch the PicoCalc off and on (chapter 4).
- **Gamepads.** A few take a Bluetooth gamepad as well as the keyboard: pair it once with btpair (chapter 11).

## Games

**Rogue**, the 1980 dungeon game that gave a whole family of games its name, ported by Blair Leduc: [github.com/BlairLeduc/picocalc-rogue](https://github.com/BlairLeduc/picocalc-rogue). You explore a dungeon a level at a time, drawn in letters and symbols, looking for the Amulet of Yendor. The arrow keys move, and **y**, **u**, **b** and **n** move diagonally; **?** lists the commands. Saving ends the game, and coming back deletes the save, so each character has one life.

**Text adventures.** Blair Leduc's port of Frotz plays Z-machine games, the format Infocom wrote its adventures in, from a folder `/Stories` on the card: [github.com/BlairLeduc/picocalc-frotz](https://github.com/BlairLeduc/picocalc-frotz). Infocom's own games belong to Microsoft today such as Zork, but thousands of free ones, old and new, are at the [Interactive Fiction Archive](https://www.ifarchive.org/). And **Colossal Cave Adventure**, the first adventure game of all, from the 1970s, is ported by this book's authors from Eric S. Raymond's Open Adventure: [github.com/ctorkildson-netizen/picocalc-adventure](https://github.com/ctorkildson-netizen/picocalc-adventure). Type one or two words, such as `east` or `get lamp` after the game starts.

**Empire**, Chuck Simmons' 1987 war game: you and the computer each start with one city on a map of islands, and build armies, fleets and planes to take the world. Ported by this book's authors: [github.com/ctorkildson-netizen/picocalc-empire](https://github.com/ctorkildson-netizen/picocalc-empire). The map is smaller than the original's, 64 by 40, to fit the Pico's memory. It saves by itself every ten turns, in a folder `/empire`, and carries on from there next time; **Ctrl+Esc** saves and goes back to the shell.

Both are on their Releases pages, and start from the shell as `empire` and `adventure`. Colossal Cave keeps its saved games in `/adventure`, and **Esc** asks whether to leave.

**Doom**, the 1993 shooter, ported by Blair Leduc from FRANK DOOM: [github.com/BlairLeduc/picocalc-doom](https://github.com/BlairLeduc/picocalc-doom). It needs a board with 8 MB of memory on it: a Pimoroni Pico Plus 2 or Plus 2 W, or a Pico LiPo 2, not a plain Pico 2. Doom's game data, its WAD, isn't included: use one from your own copy of Doom, the free shareware `doom1.wad`, or [Freedoom](https://freedoom.github.io), a complete free replacement. Put it in a folder `/doom`. Started from the shell, quitting Doom comes back to it. Heretic, Hexen and Strife, Doom's cousins, run on other RP2350 boards in FRANK idTech1, but not yet on the PicoCalc; DOS Doom also runs in Pico-386, below.

**Classic adventures**, Sierra's and LucasArts' among them, play in Blair Leduc's PicoCalc Quest, a port of FRANK Quest, an adventure engine drawn from ScummVM: [github.com/BlairLeduc/picocalc-quest](https://github.com/BlairLeduc/picocalc-quest). It plays the games' own data files, so you bring your own copies; GOG sells many of them. Each game goes in its own folder under `/quest`, named as the README lists, such as `monkey` or `kq4`. It needs a Pimoroni Pico Plus 2 or Plus 2 W, for their 8 MB of memory. **Esc** in the game list goes back to the shell.

**Reversi**, also called Othello, against the computer, by whimshot: [github.com/whimshot/picocalc-reversi](https://github.com/whimshot/picocalc-reversi). The arrows move, **Enter** plays, **F2** starts a new game, **F3** takes a screenshot and **F1** goes back to the shell. It's built on Blair Leduc's text starter and on picocalc-extras (chapter 22).

**Games in BASIC.** PicoMite (chapter 18) has a library of games of its own, written in MMBasic and run with `RUN "name.bas"`. A few to start with:

- **Poker**, by pelmen, against a computer opponent trained as a small neural network, for the Pico 2: [github.com/pelmen-sketch/poker-on-picocalc](https://github.com/pelmen-sketch/poker-on-picocalc). Esc starts the author's own launcher, `explorer`; its README says how to make it end the program instead.
- **Video Poker**, by delpozzo, written on the PicoCalc itself: `poker.bas` from [github.com/delpozzo/picocalc](https://github.com/delpozzo/picocalc).
- **Pitman**, a 1985 puzzle game from the Sharp MZ-700, ported by AlekseiTinkov, with all 50 levels: [github.com/AlekseiTinkov/pitman-picocalc](https://github.com/AlekseiTinkov/pitman-picocalc).
- **Z-MIM**, thwill's Z-machine written in MMBasic, which plays Infocom-style games, slowly, from inside PicoMite: [github.com/thwill1000/mmbasic-zmim](https://github.com/thwill1000/mmbasic-zmim).
- **Many more**, in Michael Adcock's index of MMBasic programs tried on the PicoCalc, linked from the forum thread "Collecting MMBasic code examples for PicoCalc".

## Whole machines

| Machine | Program | By | Board |
| --- | --- | --- | --- |
| Nintendo NES | [picocalc-nes](https://github.com/ctorkildson-netizen/shapones/releases) | ShapoNES by shapoco, ported by this book's authors | Pico 2 |
| Commodore 64 | [PicoC64](https://github.com/geoffwolf98/PicoC64) | geoffwolf98 | Pico 2 W |
| ZX Spectrum 48K | [zx-picocalc](https://github.com/rog77/zx-picocalc) | rog77, from antirez's zx2040 | Pico |
| Oric-1 and Oric Atmos | [pico-oric](https://github.com/BlairLeduc/pico-oric) | Blair Leduc | Pico 2 |
| Acorn Atom | [pico-atom](https://github.com/BlairLeduc/pico-atom) | Blair Leduc | Pico 2 |
| Jupiter Ace | [pico-jupiter-ace](https://github.com/BlairLeduc/pico-jupiter-ace) | Blair Leduc | Pico 2 |
| TRS-80 Model I | [trs80](https://github.com/ctorkildson-netizen/picocalc-trs80) | this book's authors | Pico 2 W |
| TRS-80 Model 100, Tandy 200 | [VirtualT](https://github.com/ctorkildson-netizen/picocalc-virtualt) | VirtualT by Ken Pettit, ported by this book's authors | Pico 2 |
| IBM PC (8086) | [PicoCalc x86](https://github.com/shtirlic/picocalc_x86) | shtirlic, from 8086tiny | Pico 2 |
| 386 PC | [Pico-386](https://github.com/hexadevti/pico-386) | hexadevti, from tiny386 | Pico 2, or an ESP32-P4 |
| Game Boy | inside Picoware (chapter 18) | jblanked |  |
| Commodore VIC-20 | inside RPPicoOS (chapter 18) | pbeffrey |  |
| Apple Macintosh | [picocalc-umac](https://github.com/benob/picocalc-umac) | Ben (benob), from Matt Evans' pico-mac | Pico or Pico 2 |
| CP/M | [picocalc\_runCPM](https://github.com/theflynn49/picocalc_runCPM) | TheFlynn49, from Mockba the Borg's RunCPM | Pico 2 W |
| Apple II, C64, NES, Atari 2600, MSX, ZX Spectrum, Master System, ColecoVision | [Emu8](https://github.com/hexadevti/emu8) | hexadevti | Pico or Pico 2, or an ESP32-P4 |
| TRS-80 Model III | [PicoCalcTRS](https://github.com/JeanPCordeiro/PicoCalcTRS) | Jean Pierre Cordeiro, from sdltrs | Pico 2 |
| Nintendo NES, a second | [Picocalc\_NESco](https://github.com/FuyukiYoneyama/Picocalc_NESco) | Fuyuki Yoneyama, from InfoNES | Pico |

A few notes on them:

- **The NES** plays Super Mario Bros., Mega Man and Zelda, with sound. ROMs go in `/nes`. `shapones_picocalc_bt.uf2` takes a Bluetooth gamepad too. **Ctrl+Esc** goes back to the shell.
- **The Commodore 64** is the fullest of them: disks (`.d64`), cartridges, a true 1541 drive for games with fast loaders, PAL and NTSC, and Bluetooth gamepads. It grew from whatskenmaking's PicoCalc port of MCUME's C64.
- **Blair Leduc's three British machines** each run the original ROMs in real time, with sound, tapes and snapshots. The Jupiter Ace is the odd one: it ran Forth instead of BASIC.
- **The TRS-80 Model I** has Level II BASIC and two disk drives, and its 64-column screen fits the PicoCalc's across. **F2** goes back to the shell.
- **The Model 100** was one of the first notebook computers, from 1983. VirtualT comes with 55 of its programs, tried and working.
- **The Macintosh** is umac, an emulator of the first Macs, in black and white. Your system disk goes on the card as `umac0.img`, and a second disk as `umac1.img`. **Right Shift** switches the keyboard to moving the mouse.
- **CP/M** is the business operating system of the late 1970s, here with 80 columns on the screen. Each drive is a folder on the card (`/A`, `/B` and so on), and the README links a set of disks with Turbo Pascal 3 and WordStar on them.
- **Emu8** is beta software that packs eight machines into one program: you pick one as it starts, and disk, tape and cartridge images come from the card. **Ctrl+Shift+F1** opens its menu, and **Ctrl+Shift+Up** goes back to the loader.
- **The Model III** wants its ROM as `/TRS80/ROMS/model3.rom` and its disks in `/TRS80/DISKS`, picked from a list as it starts. **Esc** is the Model III's BREAK key. Blair Leduc's fork, [BlairLeduc/PicoCalcTRS](https://github.com/BlairLeduc/PicoCalcTRS), runs faster and shows the Model III's own character set.
- **The second NES**, NESco, takes bigger cartridges than most, keeps battery saves, and **Shift+W** stretches the picture to fill the screen. It's for the original Pico, so it goes in `pico1-apps`; **Esc** goes back to its game list. Its README is in Japanese.

> **PICO-8.** PICO-8 is a "fantasy console": a made-up games machine with its own tiny games, called carts, thousands of them free on its makers' site. It doesn't run on a Pico. regevt's picocalc-pico8 runs the real PICO-8 on a Raspberry Pi Zero 2 W fitted in the PicoCalc in place of the Pico (chapter 25), starting straight into it: [github.com/regevt/picocalc-pico8](https://github.com/regevt/picocalc-pico8). PICO-8 itself is bought from Lexaloffle, its maker, for about 15 dollars.

## A 386 PC

Pico-386, by hexadevti, is a whole 386 PC with a VGA card and a Sound Blaster, built on the tiny386 emulator. It runs MS-DOS 6.22, FreeDOS 1.3, Windows 3.11 and DOS games, Doom and Prince of Persia among them. On a Pico 2, it uses the PicoCalc's own memory chip, the 8 MB of PSRAM on the mainboard that most programs never touch, to give the PC 4 MB of memory. On an ESP32-P4 board (chapter 25) it's faster, and has more.

It comes with FreeDOS, ready to boot, and disks can be images on the card, or a folder or a `.zip` straight from it, so a game needs no installing. Snapshots save the running PC to start from next time.

It doesn't use the shell's loader: it goes on with **BOOTSEL** (chapter 4), which replaces the loader and the shell, or with its own PicoMultiLoader. To see it first without changing anything, try it in a web browser at [386.hexadevit.com](https://386.hexadevit.com/).

## Many more

This chapter is a sampler, not a catalogue. New games turn up on the forum every week or two, many of them small and charming: checkers, snake, a Game & Watch, an aquarium to watch. The forum's [game tag](https://forum.clockworkpi.com/tag/game/225) gathers them. If you've written one and would like it mentioned here, say so with the book's [correction form](https://github.com/ctorkildson-netizen/picocalc-handbook/issues/new?template=correction.yml).

## Going further

- Chapter 4: BOOTSEL, and the loader.
- Chapter 11: Bluetooth gamepads.
- Chapter 18: Picoware and RPPicoOS.
- Each project's README, for its keys, the ROMs it wants and where they go.

*From each project's README and its latest release, December 2026: Rogue 1.3.1, PicoCalc Doom 1.1, Frotz 1.3, pico-oric 1.1, pico-atom 1.3, pico-jupiter-ace 1.1, PicoC64 v61, Pico-386 0.4.2, PicoCalc x86 0.0.5, picocalc-nes 1.0, trs80 0.13-alpha, VirtualT 0.1-alpha2. zx-picocalc has no releases; its code is from November 2025. Pitman, Z-MIM, both pokers and picocalc-pico8 from their posts on the forum, the last two of 11 and 12 December 2026.*

*Not tested for this book: which of these come back to the shell, and how; PicoCalc x86 and zx-picocalc from the shell.*

*Added 22 December 2026, from the forum survey: picocalc-umac 0.06b, picocalc\_runCPM 1.5, Emu8 1.5.2, PicoCalcTRS 1.0 (Blair Leduc's fork 0.2), Picocalc\_NESco 1.2.4, PicoCalc Quest 1.0 and Reversi 2.0.7, from their READMEs. None of these tried for this book yet.*
