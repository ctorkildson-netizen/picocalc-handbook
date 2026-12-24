# Appendix H: BBC BASIC and MMBasic

*Draft, 7 December 2026.*

## Who this is for

The PicoCalc comes with PicoMite (MMBasic), so most owners meet MMBasic first. BBC BASIC reaches the PicoCalc through PicoBB, Memotech-Bill's port of Richard Russell's BBC BASIC, which you start from the shell like any other program. This appendix is for anyone moving between the two, in either direction: what each is built for, where they think differently, the everyday equivalents, and the traps that catch people. It's a map, not a reference: each language's own manual is that (see *Going further*).

## Two families

**BBC BASIC** was written by Sophie Wilson at Acorn for the BBC Micro in 1981. It was unusually tidy for its day: named procedures and functions with their own local variables, REPEAT…UNTIL loops, and an assembler built in. Richard Russell has carried it forward ever since, through Z80 machines, BBC BASIC for Windows, and now BBC BASIC for SDL 2.0, which runs on Windows, Mac, Linux, Android and in a web browser. PicoBB brings that version to the Pico. It's a general-purpose language that happens to run on a microcontroller.

**MMBasic** was written by Geoff Graham for the Maximite in 2011 and the Micromite after it; Peter Mather and Geoff Graham brought it to the Raspberry Pi Pico as PicoMite. It follows the Microsoft BASIC tradition, with QuickBASIC-style structure added, and it's built for working with hardware: pins, sensors, displays and timers are part of the language itself.

In short: BBC BASIC is strongest as a language, MMBasic as a toolkit for the hardware around it.

## Where they think differently

### Names and capitals

MMBasic ignores case everywhere: `PRINT`, `print` and `Print` are the same command, and `count`, `Count` and `COUNT` are the same variable. BBC BASIC is stricter. Its keywords are capitals (PicoBB on the PicoCalc starts with `*LOWERCASE ON`, so you can type them in lower case too), and its variable names are case-sensitive: `count` and `Count` are two different variables.

### Types

Both mark a variable's type with the last character of its name, but the sets differ:

- **MMBasic:** `%` is a 64-bit integer, `$` a string of up to 255 characters, and no suffix (or `!`) a floating-point number. `OPTION EXPLICIT` makes you declare every variable first, and `OPTION DEFAULT` changes what no suffix means.
- **BBC BASIC:** `%` is a 32-bit integer, `%%` a 64-bit one, `&` a byte, `#` a 64-bit floating-point number, `$` a string limited only by memory, and no suffix a *variant* that holds whichever of integer or floating point suits the value. There's no declaring: a variable exists once it's given a value. BBC BASIC also has structures, groups of named fields (`DIM pt{x, y}`, then `pt.x`), and indirection operators (`?`, `!`, `$`) that read and write memory directly, where MMBasic uses PEEK and POKE.

The integer variables `A%` to `Z%` are special in BBC BASIC: they live outside the program and keep their values through RUN and CHAIN, which makes them a simple way to pass numbers from one program to the next.

### Procedures and functions

The two do the same job with different words.

- **MMBasic:** `SUB Name(a, b)` … `END SUB`, called by name like a built-in command: `Name 1, 2`. `FUNCTION Name(a)` … `END FUNCTION` returns a value by assigning to its own name. Arguments are passed *by reference* unless you write `BYVAL`, so a subroutine can change the caller's variables.
- **BBC BASIC:** `DEF PROCname(a, b)` … `ENDPROC`, called as `PROCname(1, 2)`. `DEF FNname(a)` … `= result` returns the value after the `=`. Arguments are passed *by value* unless you write `RETURN` before one in the definition. The `PROC` and `FN` prefixes are part of the name, and that's how BBC BASIC tells your routines from its own keywords.

Both have `LOCAL` for a routine's own variables. MMBasic adds `STATIC` (keeps its value between calls); BBC BASIC adds `PRIVATE`, which does the same.

### Loops and choices

Both have FOR…NEXT and multi-line IF…THEN…ELSE…ENDIF. Beyond that:

- **MMBasic** has `DO` … `LOOP` (with `WHILE` or `UNTIL` at either end), `WHILE` … `WEND`, `ELSEIF`, and `SELECT CASE` … `CASE` … `CASE ELSE` … `END SELECT`.
- **BBC BASIC** has `REPEAT` … `UNTIL`, `WHILE` … `ENDWHILE`, and `CASE x OF` … `WHEN` … `OTHERWISE` … `ENDCASE`. There's no ELSEIF: you nest another IF inside the ELSE, or use CASE.

Both let you leave a loop early with EXIT (`EXIT FOR`, `EXIT DO` in MMBasic; `EXIT FOR`, `EXIT REPEAT`, `EXIT WHILE` in BBC BASIC). MMBasic also lets you GOTO a named label; BBC BASIC's GOTO only takes line numbers, and BBC BASIC programs rarely need it.

### True and false

In MMBasic a comparison gives 1 for true; in BBC BASIC it gives −1 (`TRUE` is −1, `FALSE` is 0). Both treat any non-zero value as true in an IF, so this only matters when you do arithmetic with the result. `NOT` follows from that: in BBC BASIC it flips every bit, so `NOT 0` is −1; in MMBasic `NOT` is logical (`NOT 0` is 1) and `INV` flips the bits.

### Errors

- **MMBasic:** `ON ERROR SKIP` ignores an error in the next command (or the next few), after which `MM.ERRNO` and `MM.ERRMSG$` say what went wrong. `ON ERROR ABORT`, the default, stops the program.
- **BBC BASIC:** `ON ERROR` names a statement to run when any error happens, such as `ON ERROR PROCtidy : END`; `ON ERROR LOCAL` does the same for one procedure. `ERR` is the error's number, `ERL` the line it happened on, and `REPORT` prints its message.

### Finding faults

Both BASICs can show which lines a program runs, in square brackets, mixed in with its own output. Line numbers are what they show, so a program without them shows its lines counted from the top.

- **MMBasic:** `TRACE ON` shows each line as it runs, and `TRACE OFF` stops. More useful, `TRACE LIST 10` shows the last ten lines that ran: let the program run at full speed, and look back when it goes wrong. **Ctrl+C** stops a running program.
- **BBC BASIC:** `TRACE ON` and `TRACE OFF` work the same way, but a line that loops on itself, such as `REPEAT UNTIL INKEY(0) > 0`, is shown only once. There's no `TRACE LIST`; when an error stops the program, `ERL` gives its line and `REPORT` its message. The desktop BBC BASIC's single-step debugger and `TRACE PROC` aren't in PicoBB.

For tools beyond BASIC's own, see chapter 23.

### The screen

This is the biggest difference in day-to-day code.

- **MMBasic** works in pixels from the **top-left** corner, with colours as 24-bit numbers (`RGB(255, 0, 0)` or `RGB(red)`). Each drawing command takes its colour as an argument: `CIRCLE 160, 160, 20, 1, 1, RGB(yellow), RGB(yellow)`. Text goes anywhere with `TEXT x, y, "words"`.
- **BBC BASIC** works in *graphics units* from the **bottom-left**, with y counting upwards, and in screen modes chosen with `MODE`. On the PicoCalc, PicoBB starts in MODE 8: 320×320 pixels, which is 640×640 graphics units, with 40×20 characters of text. Colours are numbered from a palette (0 black, 1 red, 2 green, 3 yellow, 4 blue, 5 magenta, 6 cyan, 7 white in the 16-colour modes), and you set the current one with `GCOL` before drawing: `GCOL 3 : CIRCLE FILL 320, 320, 40`. Text is placed by character position from the top-left: `PRINT TAB(10, 5); "words"`.

### Hardware

MMBasic has commands for it: `SETPIN 25, DOUT` then `PIN(25) = 1` lights an LED, and there are commands for PWM, I²C, SPI, serial ports, servos and more. BBC BASIC has none of these as keywords. PicoBB instead lets a program call the Pico's own software library by name with `SYS`: `SYS "gpio_init", 25 : SYS "gpio_set_dir", 25, 1 : SYS "gpio_put", 25, 1`. That reaches everything the Pico SDK (software development kit) can do, but at the SDK's level of detail, so it takes more lines and more reading.

### Files

- **MMBasic:** `OPEN "data.txt" FOR INPUT AS #1`, then `LINE INPUT #1, a$`, `PRINT #1, a$` and `CLOSE #1`.
- **BBC BASIC:** `f = OPENIN("data.txt")` (or `OPENOUT` to write, `OPENUP` to update) gives you a channel number in a variable; then `a$ = GET$#f` reads a line, `BPUT#f, a$` writes one, and `CLOSE#f` closes it. `BGET#` and `BPUT#` handle single bytes, and `EOF#f`, `PTR#f` and `EXT#f` give the end, position and length.

### Writing programs

MMBasic has a full-screen editor built in: type `EDIT`, and press **F1** to save and leave. PicoBB doesn't: at its `>` prompt you type numbered lines, and `LIST`, `RENUMBER` and `AUTO` help. For anything longer, write the program in the shell's `vi`, or on your PC, and `LOAD` it. Line numbers are optional in a file you write that way: PicoBB numbers the lines 1, 2, 3 as it loads them. Programs saved by BBC BASIC itself, such as the examples that come with BBC BASIC for SDL, are different: many have no line numbers at all, and LOAD leaves them that way. Type `RENUMBER` after loading one, and it gets numbers in tens that `LIST` and `AUTO` can use. You can also start a program straight from the shell: `bbcbasic myprog.bas` runs it, and when it ends you're asked whether to go back to the shell or stay in BASIC.

### Two kinds of program file

BBC BASIC keeps a program in one of two forms, and the file's ending says which:

- **`.bbc` is tokenised:** BBC BASIC's own saved form. Each keyword is stored as a single byte (`PRINT` is &F1), and each line starts with its length and its line number in binary. It's smaller and loads faster, and it's the only form `CHAIN` accepts. In an editor it looks like gibberish.
- **`.bas` is plain text:** the listing as you'd read it. Any editor opens it, and it's how programs are shared online. `LOAD` reads it, turning the keywords into tokens as it goes, and `RUN` runs it, but `CHAIN` says "Bad program" (trap 13).

`SAVE` always writes tokens, whatever the name, so `SAVE "game.bas"` makes a tokenised file with a text file's name. To turn text into tokens, type `LOAD "game.bas"`, then `SAVE "game.bbc"`. To get text back, type `*SPOOL game.bas`, `LIST`, then `*SPOOL`, and open the file in `vi`. Delete its first and last lines, which are the `>LIST` and `>*SPOOL` you typed; left in, they stop LOAD with "Syntax error". LIST writes keywords in lower case, and LOAD reads them back fine.

From the shell, `bbcbasic name` takes either form: it LOADs the file, adding `.bbc` if you give no ending, then RUNs it. MMBasic has no such split: its programs are plain text, `.BAS`, and it tokenises them out of sight.

*Checked on 15 December 2026 in PicoCalcEmu 2.25.2 with BBC BASIC 0.2: SAVE under each name, and a spooled listing loaded with and without its first and last lines.*

To fix a line without typing it all again, use copy editing. It comes from the BBC Micro's COPY key, and on the PicoCalc it's on **TAB**. Press TAB once to start. The arrow keys then move a second cursor around the screen, and each press of TAB copies the character under it onto the line you're typing. Put the copy cursor on the line you want, copy up to the mistake, type the correction, use the arrows to step over anything you don't want, and carry on copying. **Enter** finishes the line and **Shift+TAB** leaves copy mode. To see part of a program, `LIST 10,50` lists a range: a comma, not a dash.

*Checked on a Pico 2 W with PicoBB (shell build), December 2026: lower-case keywords, LOAD of a text file without line numbers, running a program from the shell, and copy editing with TAB.*

## Side by side

| To do this | MMBasic | BBC BASIC |
| --- | --- | --- |
| A comment | `' note` or `REM note` | `REM note` |
| Hex and binary numbers | `&HFF`, `&B1010` | `&FF`, `%1010` |
| Whole-number division, remainder | `a \ b`, `a MOD b` | `a DIV b`, `a MOD b` |
| Words at a place on the screen | `TEXT x, y, "Hi"` (pixels) | `PRINT TAB(col, row); "Hi"` (characters) |
| Pause half a second | `PAUSE 500` (milliseconds) | `WAIT 50` (hundredths) |
| Read a key without waiting | `k$ = INKEY$` | `k$ = INKEY$(0)` |
| Wait for a key | `DO : k$ = INKEY$ : LOOP UNTIL k$ <> ""` | `k$ = GET$` |
| Time since starting | `TIMER` (milliseconds) | `TIME` (hundredths) |
| A dice roll, 1 to 6 | `INT(RND * 6) + 1` | `RND(6)` |
| A subroutine | `SUB Greet(n$)` … `END SUB`, then `Greet "Chris"` | `DEF PROCgreet(n$)` … `ENDPROC`, then `PROCgreet("Chris")` |
| A function | `FUNCTION Sq(x)` / `Sq = x * x` / `END FUNCTION` | `DEF FNsq(x) = x * x` |
| Loop until | `DO` … `LOOP UNTIL x > 10` | `REPEAT` … `UNTIL x > 10` |
| Choose among cases | `SELECT CASE n` / `CASE 1` / `CASE ELSE` / `END SELECT` | `CASE n OF` / `WHEN 1` / `OTHERWISE` / `ENDCASE` |
| A filled yellow circle | `CIRCLE x, y, r, 1, 1, RGB(yellow), RGB(yellow)` | `GCOL 3 : CIRCLE FILL x, y, r` |
| A line | `LINE x1, y1, x2, y2, 1, c` | `MOVE x1, y1 : DRAW x2, y2` |
| Light the LED on pin 25 | `SETPIN 25, DOUT : PIN(25) = 1` | `SYS "gpio_init", 25 : SYS "gpio_set_dir", 25, 1 : SYS "gpio_put", 25, 1` |
| Open a file to read | `OPEN "f.txt" FOR INPUT AS #1` | `f = OPENIN("f.txt")` |
| Read a line of text | `LINE INPUT #1, a$` | `a$ = GET$#f` |
| Write a line of text | `PRINT #1, a$` | `BPUT#f, a$` |
| Close it | `CLOSE #1` | `CLOSE#f` |
| The last error's message | `MM.ERRMSG$` | `REPORT` (prints it) |
| Run another program | `RUN "other"` | `CHAIN "other"` |
| Go back to the shell | — | `QUIT` |

*From the PicoMite User Manual and R.T. Russell's BBC BASIC manual; the BBC BASIC column also from PicoBB's source and examples.*

## Traps

The ones that catch people moving a program from one to the other:

1. **The apostrophe.** MMBasic uses `'` to start a comment. In BBC BASIC an apostrophe inside PRINT means "new line", and anywhere else it's an error. Change each one to `REM`.
2. **Units of time.** MMBasic's PAUSE and TIMER count milliseconds; BBC BASIC's WAIT, TIME and INKEY count hundredths of a second. `PAUSE 1000` becomes `WAIT 100`, not `WAIT 1000`.
3. **Capitals in names.** In BBC BASIC, `Score` and `score` are two variables. An MMBasic program that isn't consistent about capitals will run in BBC BASIC with two scores, neither of them right.
4. **Names that start with a keyword.** BBC BASIC has always turned a keyword at the start of a name into the keyword, so `COS60` was never a usable variable. Lower-case names used to be safe, because keywords had to be in capitals; PicoBB on the PicoCalc accepts keywords in lower case, so `cos60 = 1` now reads as `COS 60 = 1` and stops with an error. Give such names mixed case (`Cos60` is fine, since a keyword only counts in all capitals or all lower case), or start them differently (`c60`). MMBasic, which ignores case, has no such rule.
5. **By value and by reference.** An MMBasic subroutine can change the caller's variables without saying so; a BBC BASIC procedure can't, unless the argument is marked `RETURN` in its DEF line.
6. **Integer size.** `%` holds 64 bits in MMBasic but 32 in BBC BASIC. Anything that counts past 2,147,483,647 (milliseconds since 1970, say) needs `%%` in BBC BASIC.
7. **True is −1.** Code that adds a comparison, such as `n = n + (x > 5)`, counts up in MMBasic and down in BBC BASIC.
8. **Upside down, and twice the size.** BBC BASIC graphics measure from the bottom-left, in units of half a pixel in MODE 8. To convert an MMBasic position, double x, and use `638 - 2 * y` for y.
9. **Text files.** For text, use `BPUT#` and `GET$#` in BBC BASIC. Its `PRINT#` writes numbers in BBC BASIC's own binary form, and ends strings with a carriage return alone, which suits BBC BASIC reading them back but not much else.
10. **Long lines.** The two split a long line in opposite ways. MMBasic joins the pieces back together: with `OPTION CONTINUATION LINES ON` set, a line that ends in a space and an underscore (`  _ `) carries on to the next, the pieces become one line when the program is saved, and the 255-character limit applies to the joined line. BBC BASIC keeps the pieces apart: end a line with `\` and start the next with `\`, and each piece stays a line of its own, with its own line number and its own limit of 255 bytes, so one statement can run longer than any line. That limit is counted after PicoBB has turned the keywords into codes, and LOAD stops quietly at a line too long for it, so split long lines in a file before they get near it.
11. **Long strings.** Going the other way, an MMBasic string holds at most 255 characters; a BBC BASIC program that builds longer ones has to be reworked.
12. **Empty brackets.** MMBasic writes a function without arguments as `FUNCTION Battery()` and calls it as `Battery()`. In BBC BASIC both are a syntax error: write `DEF FN_Battery` and call `FN_Battery`, with no brackets at all.
13. **Programs kept as text.** MMBasic's `RUN "other"` runs a program saved as text. BBC BASIC's CHAIN takes only programs BBC BASIC saved itself (its `.bbc` form) and says "Bad program" to a text file. LOAD the text file, then RUN it, and SAVE it once to make the `.bbc`.
14. **SYS names.** BBC BASIC's SYS calls a function in the firmware by its C name, and the name has to match exactly, capitals and all: `SYS "pc_request"` works, `SYS "PC_Request"` gives "No such system call". Copy names from PicoBB's notes.

*From the two manuals; trap 10 also from PicoBB's source and Richard Russell's own programs. Long lines found by Chris moving programs between the two, and names that start with a keyword found by his caret. Traps 12 to 14 found fixing PicoBB's PicoCalc library, December 2026.*

## Programs and libraries from elsewhere

Much of the BBC BASIC you'll find on the web was written for BBC BASIC for Windows or for SDL on a desktop, and it often starts by loading libraries with `INSTALL @lib$ + "name"`. A library is a file of ready-made procedures and functions. On PicoBB, `@lib$` is the card's `/bbcbasic/lib` folder. Richard Russell's own set comes with BBC BASIC for SDL, in its `lib` folder; copy the ones you want into `/bbcbasic/lib` on the card.

### The libraries

| Library | What it does | On PicoBB |
| --- | --- | --- |
| `arraylib` | Arithmetic on whole arrays at once | Use PicoBB's own copy, from its examples |
| `bigint` | Whole numbers of any size | Should work |
| `classlib` | Object classes: structures with their own procedures (with Jon Ripley) | Use PicoBB's own copy, from its examples |
| `datelib` | Dates: day numbers, days of the week, days between dates | Should work |
| `eventlib` | Queues events such as ON TIME so they're handled one at a time | Untried |
| `fnusing` | Formats numbers the way PRINT USING does in other BASICs | Should work |
| `listlib` | Lists like Python's, holding a mixture of types | Untried |
| `mysqllib` | Talks to a MySQL database over the network (needs `socklib`) | Untried |
| `nowait` | Versions of GET, INKEY, WAIT, SOUND and INPUT that don't hold up events | Untried |
| `socklib` | Network connections | Use PicoBB's own copy, from its network builds |
| `sortlib` | Fast sorting of arrays | Might work |
| `stringlib` | Upper, lower and title case, and other string helpers | Should work |
| `utf8lib` | String functions that count UTF-8 characters, not bytes | Should work |
| `xmllib` | Reads XML files | Should work |

The rest need a desktop: they make windows, dialogs, menus, sound, pictures, PDF files or accelerated graphics. They are `aagfxlib`, `audiolib`, the three `box2d` libraries, `dlglib`, `editbox`, `ellipse`, `filedlg`, `gfxlib`, `gleslib`, `imglib`, `menulib`, `mode7lib`, `msgbox`, `multiwin`, `ogllib`, `pdflib`, `script`, `sdldebug`, `shaderlib`, `timerlib`, `treeview` and `webgllib`. `gpiolib` is for a Raspberry Pi's pins, not a Pico's.

Programs for the original BBC Micro have their own catches: anything with 6502 assembler, or that talks to the Micro's operating system with `*FX` or `CALL &FFF4`, won't run. Plain-BASIC programs usually do, once their MODEs are changed to suit the PicoCalc's screen.

### Making your own

Anything that can be written in BASIC belongs in a library rather than in PicoBB itself, so the interpreter stays small. A library is just a program that holds only procedures and functions:

1. Write them in a file of their own, with nothing else in it (a REM line at the top is fine). Give the ones a program will call an underscore after PROC or FN, such as `PROC_hello` or `FN_double`, and helpers used only inside the library two, such as `PROC__tidy`. That's the convention Richard Russell's libraries follow, and it keeps a library's names apart from a program's.
2. Use LOCAL for working variables, so a library never changes a program's variables by accident (PRIVATE, if one has to keep its value between calls).
3. In BASIC, LOAD the file, then SAVE it into `/bbcbasic/lib`. INSTALL needs the saved form, with its keywords turned into codes, not the text you wrote:

```
load "/home/mylib.bas"
save "/bbcbasic/lib/mylib"
```

4. In a program, INSTALL it near the start, then call its routines as if they were the program's own:

```
10 INSTALL @lib$ + "mylib"
20 PROC_hello("Chris")
30 PRINT FN_double(21)
```

with `mylib` holding:

```
REM mylib: a first library
DEF PROC_hello(n$)
PRINT "Hello, "; n$
ENDPROC
DEF FN_double(x) = 2 * x
```

One thing to know while you're working on a library: once installed, it stays installed until you leave BASIC, and INSTALLing the same name again does nothing. After changing it, type `QUIT` and start BASIC again to get the new version.

*A library staying installed checked on a Pico 2 W with PicoBB, December 2026; the descriptions from each library's own notes.*

## Going further

- **BBC BASIC:** R.T. Russell's manual for [BBC BASIC for SDL 2.0](https://www.bbcbasic.co.uk/bbcsdl/manual/), which PicoBB follows, and PicoBB's own notes on [GitHub](https://github.com/Memotech-Bill/PicoBB). The [stardot](https://stardot.org.uk/forums/) forums are where BBC BASIC people gather. Appendix I maps all of these, and Peter Nairn's tutorial, by what you want to do.
- **MMBasic:** the PicoMite User Manual, from Geoff Graham's website, and [The Back Shed](https://www.thebackshed.com/forum/) forum, where MMBasic is written and discussed.
- On the PicoCalc itself: chapter 18 for switching between PicoMite and the shell.
