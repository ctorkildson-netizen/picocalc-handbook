# Chapter 19: Rail, three ways

*Draft, 15 December 2026.*

**Summary.** Rail is a railway-yard game written in 1979 for an 8 KB Commodore PET and published in CURSOR #19 in April 1980. It now runs on the PicoCalc in both BBC BASIC and MMBasic. This chapter takes it apart idea by idea, shows how each idea was done on the PET and how it's done now, and is honest about what the ports lost on the way.

## The game as it was

In 1979 I was driving home from a friend's house. He had just upgraded his Apple \]\[ to 16 KB of memory and was running a new game, Air Traffic Controller. It showed a radar map of an airport and its surroundings, which took high-resolution graphics (for the time) and assembly language. I was jealous: my Commodore PET had only 8 KB and no bit-mapped graphics.

On the drive I came up with a railway yard instead: a complicated layout, several trains, switches, and trains that couldn't be stopped. The PET's character set had the pieces to draw track, and 8 KB was enough for the game. I sent it to CURSOR late in 1979, and it came out in issue 19, in April 1980. I'd given it sound, too, but that didn't make it into the magazine. *— Chris*

CURSOR was a magazine on cassette for the PET, published by The Code Works in Goleta, California. A subscriber loaded each month's tape and got a handful of programs, Rail among them in issue 19.

![Rail's title screen on the PET: CURSOR #19, Rail, copyright 1980 by Chris Torkildson, Want directions?](../images/ch19/title.png)

The game asks how many trains you can handle, one to six, then draws the yard a piece at a time. Twelve gates, lettered A to L, decide where the track goes; typing a letter throws that gate. Your special train, the square, starts at the top right and must reach the siding at the bottom left. The other locomotives wander the yard and never stop. Run a train into another, off the end of a line or into a gate set the wrong way, and the screen says CRASH. Get the special train home and the game offers the next level up; six trains is the top.

![The yard at the start: the special train at top right by gate A, gates A to L, and the prompt Which gate?](../images/ch19/yard.png)

![A few seconds later: the special train has left the top line and is coming down the left side, between gates F and G](../images/ch19/rolling.png)

The pictures in this chapter are the original program, Chris's copy of it as published, running in the VICE emulator.

## Six ideas in the code

Rail is 138 lines of PET BASIC, packed tight to fit 8 KB, and reading it straight through means knowing the PET's memory map. Read it instead as six ideas. Each one below gives the PET's way in a sentence or two, then the BBC BASIC port's lines. The MMBasic port follows the BBC one almost line for line; it gets a note only where it differs.

### 1. The yard is the screen

The PET's screen was 1,000 bytes of memory at address 32768, one byte for each of its 40 × 25 character cells. Rail keeps no map of its own: it POKEs the track straight onto the screen and PEEKs the screen to see what lies ahead of a train. The picture is the data.

The PicoCalc's screen is pixels, not character codes, so the ports keep a 1,000-cell array holding the same codes the PET's screen held, and draw a cell whenever one changes:

```
x% = s%(y%)              : REM the PET's x%=peek(32768+y%)
PROCset(y%, t%(i1%,0))   : REM the PET's poke y%+32768,...
```

### 2. The track is DATA, packed

A thousand cells of DATA wouldn't fit in 8 KB alongside the program, so the yard is run-length coded. A negative number means "repeat the next value this many times", 32 is empty, 1 to 12 are the gates' letters, and 0 ends the map. `-35,64` is 35 pieces of straight track in one go. Chris borrowed the trick from an ASCII terminal of the day; unlike many, it's simple enough to unpack in a few lines of BASIC. The ports keep the original DATA unchanged and unpack it the same way:

```
REPEAT
  READ y%
  IF y% < 0 THEN
    z% = -y%
  ELSE
    IF y% > 0 THEN
      IF y% <> 32 THEN FOR p% = x% TO x% + z% - 1 : s%(p%) = y% : NEXT
      x% += z% : z% = 1
    ENDIF
  ENDIF
UNTIL y% = 0
```

### 3. A gate is two pieces and a place

Each gate is three numbers: the two track pieces it switches between, and the cell where it sits. Throwing a gate looks at what's there now and puts down the other one. The letter you type finds the gate with one trick: A is character 65, &41, and `AND 15` keeps the low four bits, so A gives 1 and L gives 12.

```
x1% = k% AND 15
x2% = s%(g%(x1%,2)) : x3% = g%(x1%,1)
IF x2% = x3% THEN x3% = g%(x1%,0)
PROCset(g%(x1%,2), x3%)
```

### 4. A train is four numbers; the rules are a table

Each train is a row of four numbers: what it looks like, where it is, which way it's heading and the piece of track it's covering. To move, it looks at the next cell, finds which of nine pieces is there, and looks up a 9 × 4 table, piece by direction, for its new direction. A −1 there means crash; −200 means the special train is home. The whole railway's physics is that one table of DATA, and none of it is code.

```
y% = t%(i1%,1) + d%(t%(i1%,2))     : REM d%() = 1, -1, -40, 40
x% = s%(y%) : i3% = 0
FOR i2% = 1 TO 8
  IF x% = c%(i2%) THEN i3% = i2%
NEXT
z% = m%(i3%, t%(i1%,2))
```

### 5. The clock: there isn't one

The PET version has no timer. Its main loop moves every train once, checks the keyboard and goes round again as fast as BASIC can manage. More trains make each round slower, but there are more of them to watch, and the game gets harder anyway. The speed was set by a 1 MHz 6502 running interpreted BASIC, and it happened to be right.

The PicoCalc runs BASIC many times faster, so the ports have to add a clock. BBC BASIC's `TIME` counts hundredths of a second:

```
due += (base% + per% * n%) / 10
REPEAT
  k% = INKEY(0)
  IF k% > 0 THEN PROCthrow(k%)
UNTIL TIME >= due
r% = FNmove(n%)
```

MMBasic does the same with `TIMER`, which counts milliseconds.

### 6. Keys without waiting

The PET's `GET` returns at once, with an empty string if no key is down, so the trains keep moving while it looks. BBC BASIC's `INKEY(0)` and MMBasic's `INKEY$` do the same job. The PET version also flashes its own cursor beside "Which gate?", printing a chequered block on one pass of the loop and a space on the next.

## What the ports lost

A port copies the code; the feel of the game has to be rebuilt by hand. The two PicoCalc versions copy Rail's code faithfully. Here is where they still differ from the original.

### Speed

The biggest loss, and the easiest to fix. The ports' first clock was a guess, 15 ms plus 45 ms for each train. Timed on the original, a round of moves takes 40 ms plus 167 ms for each train, so the first ports ran more than three times too fast. They now use the original's numbers. At six trains it is slow enough to follow and fast enough to bring on a little panic, which is the game.

| Trains | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- |
| The PET, measured (ms a round) | 208 | 375 | 540 | 707 | 886 | 1044 |
| The first ports (ms a round) | 60 | 105 | 150 | 195 | 240 | 285 |

The measurements come from VICE's PET 2001-8N, the 8 KB machine Rail was written on, running the original program. The emulator counts the 6502's clock cycles, and a watchpoint on the special train's row stopped it at every move.

There is a subtler difference. The PET moves its trains one after another, about 167 ms apart, so something on the screen is always moving. The ports move them all at once and then wait, so the yard ticks where the original flowed.

### The screen's shape

On the PET's tube each character cell came out taller than it was wide, which stretched the yard upward. The PicoCalc's pixels are square, so the BBC port's 8 × 8 cells look squashed. The MMBasic port draws its cells 8 × 12, a little taller than the PET's. Both ports gain colour, which the PET never had: green track, yellow gate letters, and trains that stand out.

### The keyboard

Rail is a game of hitting the right letter fast, and both machines make that hard in different ways. The PET's keyboard was famously poor. The PicoCalc's keys are small and stiff, and hard to hit quickly without looking.

### Sound

Rail had sound once, but the published version is silent: its listing never touches the PET's sound port, and the ports have no `SOUND` or `PLAY` either. On the PicoCalc, though, a whine starts as soon as the trains move, too loud for the volume control to remove. It drops when the trains crash and stops when you leave with Esc. That's not the game's doing: it has no sound to make. The whine runs while the game waits between moves and dips for a moment each time the trains move. Pausing the wait with `WAIT 1` doesn't stop it, so it isn't the keyboard being read too often.

What does set it off is still a mystery, and item 5 under "Things to try" is your invitation to solve it.

## Things to try

The first three are a few lines' change to the BBC BASIC port; the last two are bigger. Save a copy first.

1. **Let the yard flow.** Move one train at each tick, in turn, instead of all of them together, with the tick shortened to match: `(base% + per% * n%) / n%` milliseconds. The special train is still train 1, so check for home and for crashes after every single move.
2. **Give it sound.** The PET version had sound before it went to the magazine. One short burst of noise on each round sounds like a train working: `SOUND 0, -10, 6, 1` in BBC BASIC, after `r% = FNmove(n%)`. Channel 0 is noise, −10 a moderate volume, 6 the pitch and 1 the length in twentieths of a second. MMBasic's `PLAY` command can do the same. A crash deserves a bang, and getting home a whistle. On our PicoCalc no burst could be heard, only the whine of exercise 5, so try it in BBC BASIC on a computer first.
3. **Lay a yard of your own.** The rules live in the 9 × 4 table, not in the code, so any layout built from the same nine pieces works. Draw it on squared paper 40 cells wide, encode it as runs, and move the gates and the trains' starting cells to match.
4. **Add roads and cars, or a lift bridge.** A road crossing the line needs cars that wait for trains, or don't. A lift bridge closes a line for a while, so every train heading for it must be switched away in time. Each needs a new piece or two in the table and a little code of its own. Rail was written to fit in 8 KB; the PicoCalc has room for all of it.
5. **Find the whine.** On the PicoCalc, Rail sets off a whine in the speaker (see "Sound" above), and nobody yet knows why. It starts only once the yard is drawn and the trains are running. Loops that read the keys, `TIME` and `WAIT 1`, alone or together, are silent, and so are a blank screen and a full green one. Take the game apart until the whine stops, and tell the forum what you found. Fortune and glory await.

*The chug in exercise 2, tried on a PicoCalc by Chris, 18 December 2026: no burst could be heard over the whine. Not yet known: whether our build's noise channel sounds at all.*

## The three listings

All three are in the handbook's repository, in [programs/rail](https://github.com/ctorkildson-netizen/picocalc-handbook/tree/main/programs/rail):

- **The original**, PET BASIC, as published in CURSOR #19: `pet/rail.prg` to load into a PET emulator, and `pet/rail.txt` to read.
- **BBC BASIC**: `bbc/rail.bas`, the text, which LOAD and RUN take too, and `bbc/rail.bbc` to run with `CHAIN "rail.bbc"` (Appendix H, "Two kinds of program file").
- **MMBasic**: `mmbasic/RAIL.BAS`, to run with `RUN "RAIL.BAS"`.

All three are MIT-licensed.

## Going further

- **[Creative Computing's software](https://www.mobygames.com/company/16550/creative-computing-software/games/)** on MobyGames: a catalogue of the games Creative Computing sold for the early home computers, the PET among them. It lists them but doesn't host them.
- **[BASIC Computer Games](https://github.com/coding-horror/basic-computer-games):** the 96 games from David Ahl's 1978 book, one folder each. The BASIC listings are tidied to run in Vintage BASIC, and there are ports to modern languages beside them. The collection is in the public domain, so any of them is fair game for a PicoCalc port of your own.

*Checked on 15 December 2026 in VICE 3.7.1's PET 2001-8N, running the original program; speeds measured from the emulated CPU's cycle counter. The BBC BASIC port has been played on a PicoCalc.*
