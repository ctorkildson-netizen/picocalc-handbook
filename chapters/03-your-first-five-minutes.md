# Chapter 3: Your first five minutes

*Draft, 11 December 2026.*

**Summary.** Switch on, start the BASIC that came on the card, type a line and watch it run, then write a program of three lines. Nothing to install and nothing to download: all you need is the PicoCalc you built in chapter 1, with the kit's SD card in it. Later chapters move to the shell and BBC BASIC; this one is just for the fun of seeing your PicoCalc do what you tell it.

## Starting BASIC

The kit's card holds several programs, and the one you want is **PicoMite**, a complete development system for the Pico: a BASIC (Beginner's All-purpose Symbolic Instruction Code, the language the first home computers spoke), with an editor and commands for files, graphics and sound. Its BASIC is called MMBasic.

1. Press and hold the power button for a second or two.
2. The kit's menu appears: *PicoCalc Bootloader* at the top, and below it a list of the programs on the card. If instead you see a `>` with some text about PicoMite above it, BASIC is already running: skip to *Your first line*.
3. Press **Down** until the line starting `PicoMite_` is highlighted. The letters after it vary from card to card.
4. Press **Enter**. The bottom line says it's flashing, then launching; it takes a few seconds.

PicoMite's welcome text appears, and under it the prompt, a `>`. BASIC is waiting for you.

![The kit's menu](../images/ch03/menu.jpg)

*The kit's menu. Each line is a program on the card: Lua, MicroPython, a music player, an NES emulator, PicoMite and uLisp. \[Default App\] starts whichever program ran last.*

> **What just happened.** A Pico runs one program at a time, from its own memory. The menu copied PicoMite from the card into that memory and started it. Chapter 4 explains this properly; for now, it's why the first start takes a few seconds and later ones don't.

## Your first line

Type this, and press **Enter**:

```
PRINT "Hello, PicoCalc"
```

The PicoCalc answers on the next line, and gives you another `>`. Capitals don't matter (`print` works as well), and the **Back** key rubs out a mistake before you press Enter. The quotation mark is on the key just left of the right-hand Shift, with **Shift**.

BASIC is also a calculator. Try each of these:

```
PRINT 2 + 2
```

```
PRINT 22 / 7
```

```
PRINT SQR(2)
```

Now a picture. Clear the screen, then draw a yellow circle in the middle of it (the screen is 320 dots each way, so the middle is at 160, 160):

```
CLS
```

```
CIRCLE 160, 160, 100, 3, 1, RGB(YELLOW)
```

The numbers after `CIRCLE` are where its centre goes, its size, how thick its line is, and its shape (1 for round). `CLS` clears it again.

## Your first program

A line typed at the `>` runs straight away and is gone. A program is lines kept to run later, and PicoMite keeps them in its editor.

1. Type `EDIT` and press **Enter**. The editor fills the screen, empty, with its keys listed along the bottom.
2. Type these three lines, pressing **Enter** after each:

   ```
   FOR i = 1 TO 10
     PRINT i, i * i
   NEXT i
   ```
3. Press **F2**. The editor saves the program and runs it: the numbers 1 to 10, each with its square.

Back at the `>`, type `RUN` to run it again, or `EDIT` to change it. In the editor, **F1** saves and goes back to the `>` without running, and **Esc** leaves without saving your changes.

One more, which runs until you stop it. Back at the >, type NEW to clear the old program, then EDIT, and type this:

```
CLS
DO
  size = 5 + RND * 40
  r = INT(RND * 256)
  g = INT(RND * 256)
  b = INT(RND * 256)
  CIRCLE RND * 320, RND * 320, size, 2, 1, RGB(r, g, b)
LOOP
```

`RND` is a random number between 0 and 1, so every circle lands somewhere new, in a new size and colour. Each line in the middle picks one thing and gives it a name, which keeps the lines short and the CIRCLE line readable. Press **F2** to run it, and **Ctrl+C** to stop it: Ctrl+C stops any PicoMite program. The indent inside the loop isn't needed, but it makes a program easier to read: in the editor, Tab indents a line and Shift+Tab takes it back out. To fix a mistake, the arrow keys take you back to it, but press End (Shift+Del) before Enter, because Enter starts a new line wherever the cursor is. If PicoMite stops with Unexpected text, it shows the text it couldn't make sense of: the mistake is usually just before it, such as an = typed after CIRCLE.

![Random circles filling the screen](../images/ch03/circles.jpg)

*The circles program after a minute or so.*

## Keeping it

PicoMite keeps the program you're working on in its own memory, and it survives switching off. To keep one on the card, where it's safe from the next program you write, tell PicoMite to use the card (its drive B:), and save it by name:

```
DRIVE "B:"
```

```
SAVE "circles"
```

`FILES` lists what's on the card. To get it back another day, type `DRIVE "B:"` and then `RUN "circles"`.

## Programs that came on the card

The kit's card has three BASIC programs of ClockworkPi's on it, ready to run. With `DRIVE "B:"` typed, try each:

```
RUN "mand"
```

```
RUN "lorenz"
```

```
RUN "bifdiag"
```

`mand` draws the Mandelbrot set in shades of grey, a dot at a time, and saves the picture on the card as `out.bmp` when it's done. `lorenz` draws the Lorenz attractor, the butterfly-shaped path that gave chaos theory its best-known picture, and `bifdiag` the logistic map's bifurcation diagram, where order breaks down into chaos. Type `EDIT` after any of them to read how it's done: none is more than a page.

## Back to the menu

Switch the PicoCalc off and on again. If it goes straight back into PicoMite, hold **Up** while you switch on, until the menu appears. That works only with PicoMite started from the menu. A PicoMite copied straight onto the Pico in BOOTSEL replaces the menu and everything else, and Up then does nothing: to get the menu or the shell back, go through BOOTSEL again (chapter 4).

## Where this goes next

PicoMite is a full and well-loved BASIC, written by Geoff Graham (MMBasic) and Peter Mather (its Pico version), and it can do a great deal more than this. This book builds on something else, though: the shell, and BBC BASIC running under it, which need a Pico 2 (chapter 2). Chapter 4 installs them. Appendix H sets the two BASICs side by side, so whatever you learn here carries over.

## Going further

- Chapter 4: install the shell and the loader (needs a Pico 2 or Pico 2 W).
- Appendix H: BBC BASIC and MMBasic compared.
- PicoMite's own manual, free from Geoff Graham's site, for everything MMBasic can do.

*Checked with PicoMite's PicoCalc build (MMBasic 8.00.00b6) on a Pimoroni Pico Plus 2 W, December 2026, saving to the card included. The menu steps are from ClockworkPi's menu code, not yet tried on a kit's Pico H.*
