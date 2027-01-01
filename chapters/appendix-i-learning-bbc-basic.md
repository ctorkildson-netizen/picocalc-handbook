# Appendix I: Learning BBC BASIC

*Draft, 19 December 2026.*

## Three guides, one table of contents

BBC BASIC has three good guides, each written for a different reader:

- **The tutorial.** Peter Nairn's [An Introduction to Programming](https://www.bbcbasic.co.uk/bbcsdl/tutorial/), 21 short chapters for someone who has never programmed. It was written for BBC BASIC for Windows, and nearly all of it works on the PicoCalc.
- **The manual.** R.T. Russell's [BBC BASIC for SDL 2.0 manual](https://www.bbcbasic.co.uk/bbcsdl/manual/), the full reference. PicoBB is a port of that version.
- **PicoBB's notes.** Memotech-Bill's [BBC BASIC on the Raspberry Pi Pico Family](https://memotech-bill.github.io/PicoBB/), which covers only what's different on a Pico.

This handbook adds two of its own: Appendix H, for anyone coming from MMBasic, and chapter 19, which takes a whole program apart.

None of them was written with the others in mind, so this appendix does the collating. Find what you want to do in the table, and it sends you to the right place in the right guide, with a note where the PicoCalc does things its own way. One rule covers the rest: **read PicoBB's notes first; anything they don't mention works as the manual says.** Where the version in this handbook (the one started from the shell) differs from PicoBB's notes too, the table says so.

## Where to read what

| To… | Read | On the PicoCalc |
| --- | --- | --- |
| Start BBC BASIC and leave it | Chapter 4 | Type `bbcbasic` in the shell. **Ctrl+Esc** goes back to the shell, and asks first if the program has changes not saved. |
| Learn the language from the start | The tutorial, chapters 1 to 21 | Works as written; *The tutorial on a PicoCalc*, below, lists the few differences. |
| Coming from MMBasic | Appendix H |  |
| Type in and change a program | PicoBB: [Program Entry and Editing](https://memotech-bill.github.io/PicoBB/#entry); the tutorial's [appendix A](https://www.bbcbasic.co.uk/bbcwin/tutorial/appendixa.html) | There's no editor window: type lines with line numbers, use vi for short programs (EDIT in the DOS flavour), or write the program on a computer and copy it to the card (chapter 9). A program written as text has to be LOADed, then RUN: CHAIN takes only programs BBC BASIC saved itself (.bbc), so SAVE it once you've loaded it. The manual's section on the IDE (integrated development environment: the editing window BBC BASIC has on a desktop) doesn't apply. |
| Save, load and find files | The manual: [Files](https://bbcbasic.co.uk/bbcwin/manual/bbcwin9.html#title9) | The card is the top level: no `/sdcard/` in front and no storage in the Pico's flash, whatever PicoBB's notes say for other builds. A name without a folder means the shell's current folder. `@lib$` is `/bbcbasic/lib/`, `@usr$` is `/bbcbasic/user/`. |
| Look up a keyword | PicoBB: [BASIC keywords](https://memotech-bill.github.io/PicoBB/#basic), then the manual: [Keywords](https://bbcbasic.co.uk/bbcwin/manual/bbcwin4.html#title4) | PicoBB lists only the keywords that behave differently on a Pico, such as INKEY, MOUSE and SYS. |
| Use the screen: modes, colours, graphics | PicoBB: [Graphics](https://memotech-bill.github.io/PicoBB/#graphics), PicoCalc build; the manual: [Graphics and Colours](https://bbcbasic.co.uk/bbcwin/manual/bbcwin3.html#title3), [VDU Emulation](https://bbcbasic.co.uk/bbcwin/manual/bbcwin8.html#title8) | Sixteen modes, 0 to 15. Modes 8 to 13 use the whole 320 × 320 screen; the others copy the BBC Micro's, or those of PicoBB's other builds, and sit in a band across the middle. |
| Make sounds and music | PicoBB: [Sound](https://memotech-bill.github.io/PicoBB/#sound); the manual: SOUND and ENVELOPE under [Keywords](https://bbcbasic.co.uk/bbcwin/manual/bbcwin4.html#title4) | Full BBC BASIC for SDL sound, through the speakers or the headphone socket. |
| Use star commands | PicoBB: [Star Commands](https://memotech-bill.github.io/PicoBB/#star); the manual: [Operating System interface](https://bbcbasic.co.uk/bbcwin/manual/bbcwin8.html#topsys) | The PicoCalc adds `*backlight` and `*battery`. |
| Use a library | The manual: [Library Routines](https://bbcbasic.co.uk/bbcsdl/manual/bbcsdlg.html#titleg) | The card kit's libraries are in `/bbcbasic/lib`: `INSTALL @lib$+"stringlib"`, for instance. They're the ones that work on a Pico: arrays, big integers, classes, dates, formatted numbers, sorting, strings, UTF-8 text, XML, network sockets, MySQL, and the PicoCalc's own. BBC BASIC for SDL's others, for windows, menus, dialogue boxes, OpenGL graphics and Box2D physics, need a desktop computer and aren't included. |
| Read the battery, set the backlights, use the PSRAM | PicoBB: [PicoCalc Library](https://memotech-bill.github.io/PicoBB/#picocalc) | `INSTALL @lib$+"picocalc"`. |
| Call the Pico's own functions (SYS) | PicoBB: SYS under [BASIC keywords](https://memotech-bill.github.io/PicoBB/#basic); Raspberry Pi's [Pico SDK documentation](https://www.raspberrypi.com/documentation/pico-sdk/) for each function | For programmers who know C. SYS calls most of the Pico SDK's 1,700-odd functions by their C names, capitals exact, with the SDK's own arguments; the kit's blink and gpio examples show how. The pins the PicoCalc uses for its screen, card, keyboard and PSRAM are in Appendix G: change one and something stops working until you restart. |
| Run the example programs |  | In `/bbcbasic/examples` and `/bbcbasic/examples/graphics`: `CHAIN "/bbcbasic/examples/wumpus"`, for instance. |
| Use the serial port | PicoBB: [Serial Input and Output](https://memotech-bill.github.io/PicoBB/#serial); the manual: [Serial and Parallel I/O](https://bbcbasic.co.uk/bbcsdl/manual/bbcsdlf.html#titlef) | Chapter 13 for the wiring. |
| Use Wi-Fi | PicoBB: [Network](https://memotech-bill.github.io/PicoBB/#network) |  |
| Write assembly language | PicoBB: [Thumb Assembler](https://memotech-bill.github.io/PicoBB/#assembler) | The manual's [Assembler](https://bbcbasic.co.uk/bbcwin/manual/bbcwina.html#titlea) chapter is for desktop processors. PicoBB's assembler takes the Pico 2's own Arm instructions (ARMv8-M, in Arm's "unified" syntax), and Arm's [Cortex-M33 Devices Generic User Guide](https://developer.arm.com/documentation/100235/latest/) lists them, in its chapter on the instruction set. A first example follows this table. |
| Understand an error message | The manual: [Error Messages and Codes](https://bbcbasic.co.uk/bbcwin/manual/bbcwinc.html#titlec) |  |
| See a whole program taken apart | Chapter 19, Rail |  |

Two parts of the manual don't apply to the PicoCalc at all: the IDE (section 2) and the SDL 2.0 API (section 13).

## A first look at the assembler

The smallest machine-code routine does nothing and comes straight back, like IBM mainframe's IEFBR14, whose whole program was BR 14: branch to the return address in register 14. On the Pico it's the same instruction in other words: `bx lr`, branch to the link register, which is the Arm's register 14. This program assembles that, and one routine that does a little work, then calls them both:

```
DIM code% 64
FOR pass% = 0 TO 2 STEP 2
  P% = code%
  [OPT pass%
  .br14
  bx lr
  .add1
  adds r0, r0, #1
  bx lr
  ]
NEXT pass%
CALL br14 + 1
PRINT "br14 came back"
A% = 41
PRINT "add1 gives "; USR(add1 + 1)
```

It prints `br14 came back` and `add1 gives 42`. Line by line:

- `DIM code% 64` sets aside 64 bytes for the machine code.
- The assembler runs twice. The first pass, `OPT 0`, works out where every label falls without complaining about any it hasn't met yet; the second, `OPT 2`, assembles for real and reports errors. With only two labels it doesn't matter here, but it's the habit to keep.
- `.br14` and `.add1` are labels: each becomes a BASIC variable holding the routine's address.
- `CALL` and `USR` put `A%`, `B%`, `C%` and `D%` into registers r0 to r3. `USR` hands back whatever is in r0 at the end, so `add1` returns 41 plus 1.
- **The + 1 is the trap.** The Pico's processor runs only Thumb code, and the lowest bit of an address it branches to says so. Call the plain label and the processor stops with "Hard fault". Add one, every time.

- **A library of routines.** Put the assembler in a library of its own (Appendix H shows how), with a procedure that assembles everything into a `DIM` block when the program starts. It takes a fraction of a second, and the program then calls the labels as above.
- **C instead of assembler.** `CALL` and `USR` use the same registers as C does, but there's no way to load compiled C while BBC BASIC runs. C functions have to be built into BBC BASIC itself, from PicoBB's source; once they are, `SYS` calls them by name, like the Pico SDK's own.

To go further, PicoBB's notes cover the assembler's syntax, and Arm's guide lists the instructions.

### For Arm programmers

What PicoBB’s notes and Arm’s guide leave out, each tried in the emulator with BBC BASIC 0.4:

- **Registers and the stack.** CALL and USR put `A%` to `D%` in r0 to r3, and push `E%` and `F%`: on entry, `[sp]` holds `E%` and `[sp, #4]` holds `F%`. Leave r4 to r11 as you found them, as in any Arm procedure call: `push {r4, lr}` at the start, `pop {r4, pc}` at the end.
- **The Pico’s SDK.** `SYS("time_us_32")` gives the function’s address with the Thumb bit already set, so a `blx` through a register calls it. Keep the address in a word (`EQUD`), `ldr` it into r4, then `blx r4`.
- **Data.** `EQUD` lays down a word and `ALIGN` pads to the next one; `EQUB`, `EQUW` and `EQUS` work as the manual describes. The short `adr` reaches only forward: for a label behind it, the assembler says “use .W version”, and `adr.w` does it.
- **Floating point.** The Cortex-M33’s single-precision unit is there: `vmov` and `vadd.f32` assemble and run, so `A%=&3F800000` (1.0) doubled comes back as `&40000000`.
- **Labels.** Because this version takes keywords in small letters, a label that starts with one, such as `.getsp` (GET) or `.callsdk` (CALL), is a syntax error. Choose another name, or type `*LOWERCASE OFF` first.

## The tutorial on a PicoCalc

Nairn wrote for BBC BASIC for Windows, with its editor window, toolbar and mouse. The language is the same here; what changes is how you type a program in, and a few things about the screen. Chapter by chapter:

- **1. Introduction.** Installing BBC BASIC and its window are for a computer. Here, type `bbcbasic` at the shell.
- **2. One line programs.** Type each line at the `>` prompt and press Enter: it runs at once, with no Run button and no output window. Keywords can be typed in small letters too, because this version starts with `*LOWERCASE ON`, and LIST shows them that way. `*LOWERCASE OFF` brings back the capitals. One catch: a name that starts with a keyword, such as line$ (LINE) or log$ (LOG), is read as that keyword and gives a syntax error, so choose another.
- **3. Using the editor.** There’s no editor window, so the mouse, the menus and copy and paste don’t apply. Put a number in front of each line (10, 20, 30…), or type `AUTO` and BBC BASIC numbers them for you until you press Esc. LIST shows the program and RUN runs it. To change a line, type it again with its number; to delete it, type just the number; to make it a comment, type it again with `REM` in front. For anything long, write it on a computer, copy it to the card (chapter 9), then LOAD and RUN it.
- **4. Storing data in variables.** Numbers with decimals are bigger here: from about 1E-308 to 1E308, with about 17 figures of accuracy, not the table’s 5.9E-39 to 3.4E38. Type `NEW` where the tutorial says to press New.
- **5. Numeric data types.** Immediate mode is simply the `>` prompt.
- **7. Coloured text.** Text starts bright white (colour 15) on black, not black on white, so the examples’ last `COLOUR 0`, meant to put things back, leaves your text invisible. End them with `VDU 20` instead, which the chapter explains near the end. MODE 4 and MODE 6 work as described.
- **13. Other ways of entering information.** As written. PicoBB’s notes say INKEY with a negative number tests whether a key is held down, as the chapter describes.
- **15. Grouping data in structures.** The editor’s setting for abbreviated names doesn’t apply.
- **17. User defined functions.** The editor’s list of procedures and functions doesn’t exist here.
- **18. User defined characters.** Needs BBC BASIC 0.4 or later. In 0.3 a character numbered 128 to 255 upsets whatever is printed after it, so the aliens land in the wrong places.
- **19. Games and SOUND.** MODE 6 and `*REFRESH` work as described, and the characters need 0.4 or later, as in chapter 18. Chapter 19 of this book has a note on a whine some programs set off in the speaker.
- **20. Developing real programs.** `MODE 21` doesn’t exist here, and says “Bad MODE”. Use `MODE 9` instead: 40 columns by 32 rows, which fits the character designer, though one line of its help wraps. It needs 0.4 or later too.
- **Chapters 6, 8 to 12, 14, 16 and 21.** As written.
- **Appendix A, line numbers.** More useful here than on Windows, since line numbers are how you edit. `RENUMBER` is a command, not a toolbar button.
- **Appendices B and C.** As written.
- **Appendix D, debugging.** `TRACE ON` works. The editor’s Step and Pause buttons and its list of variables don’t exist here: PRINT the variables instead.
- **Appendix E, answers.** As for the chapters they answer.
- **Appendix F, the character designer.** Change `MODE 21` to `MODE 9`; needs 0.4 or later.

*Every example in the tutorial, 327 of them, was run in PicoCalcEmu 2.15.0 with BBC BASIC 0.3 and 0.4, and the character designer with MODE 9, on 19 December 2026. Examples that are only parts of a program stopped with the errors you’d expect, and those aren’t counted as differences. 0.4, built from the same code as its release, was then checked on a PicoCalc by Chris, the same day: a walking alien from chapter 18, and Rail.*
