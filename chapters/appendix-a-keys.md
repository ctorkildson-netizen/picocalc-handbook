# Appendix A: Keys

*Draft, 16 December 2026.*

**Summary.** Every key on the PicoCalc, what Shift and Alt do to it, and what each program in this book uses it for. The keyboard chip decides some of this for every program; the rest is up to each program. The codes at the end are for anyone writing one.

## The keyboard

The PicoCalc has 67 keys: letters and numbers, the four arrows in the round pad at the top left, F1 to F5 along the top row, and Esc, Tab, Caps, Del, Backspace and Enter. There are two Shift keys, one Ctrl and one Alt. This book writes a combination as **Alt+Space**: hold Alt, tap Space, let go.

Shift does more than make capitals. On the keys below it gives a second key altogether, which is how a keyboard this small has Home, End and ten F keys.

| Key | With Shift |
| --- | --- |
| F1 to F5 | F6 to F10 |
| Esc | Break (Brk) |
| Tab | Home |
| Del | End |
| Enter | Insert |
| Up | Page Up |
| Down | Page Down |
| a number or punctuation key | the symbol marked on it |

**Shift with Left, Right, Space or Backspace sends nothing at all.** ClockworkPi’s firmware has no second key for them, so it drops the press, and the release with it. Blair Leduc’s PKB2 firmware (chapter 6) sends the plain key instead. That’s why no PicoCalc program can select text with Shift and the arrows: EDIT, in the shell, uses Alt and the arrows instead (chapter 14).

> **No Sym key.** The keyboard chip’s firmware grew from arturo182’s software for a BlackBerry Q10 keyboard, which has a Sym key, and it still keeps a code for one. The PicoCalc has none, so nothing ever sends it.

## Keys the keyboard chip keeps

These are handled by the keyboard chip itself, so they work the same in every program, and no program sees them.

| Keys | Does |
| --- | --- |
| **Alt+,** | the screen dimmer |
| **Alt+.** | the screen brighter |
| **Alt+Space** | the keyboard light through its levels, round from off to brightest |
| **Alt+B** | the charging light flashes once, twice or three times: low, half, nearly full |
| **Alt+I** | Insert, the same as Shift+Enter |
| the power button, a short press | passed to the program as a key (BIOS 1.4 and later) |
| the power button, held | switches off, whatever the program is doing |

**Caps Lock.** The Caps key turns it on and off. Pressing either Shift also turns it off, so Shift+letter can’t give a lower case letter the way it does on a PC.

> **Two locks you can set by accident.** Hold Alt and press the right-hand Shift, and Caps Lock goes on. Hold Alt and press the left-hand Shift, and a lock that the firmware calls Num Lock goes on: every key then acts as if Alt were held. Letters come out as capitals, Space and B stop typing and work the keyboard light and the battery flash instead, and comma and period dim and brighten the screen. If the keyboard suddenly behaves like that, press either Shift on its own, which turns both locks off. Both come from BlackBerry phones, where Alt with the right Shift was Caps Lock and Alt with the left was Num Lock, for typing the numbers that shared the letter keys. The PicoCalc has a row of its own for numbers, so here the lock does nothing useful. Blair Leduc’s PKB2 firmware (chapter 6) leaves both locks out.

## Holding a key

Hold a key for 0.3 seconds and it starts to repeat, ten times a second. Only letters, numbers, punctuation, Space, Enter, Tab, Del, Backspace and the arrows repeat. Esc, the F keys and the rest send one press and then a separate “held” signal, which a program can use or ignore.

The chip keeps up to 31 key events waiting, a press and a release each, so about fifteen keys typed ahead. Beyond that, new presses are lost until the program catches up.

## Ctrl

The keyboard chip doesn’t combine Ctrl with anything. It tells the program that Ctrl went down, and the program decides what Ctrl and the next key mean. Programs built on Blair’s text starter turn Ctrl and a letter into the old control codes: Ctrl+A is 1, Ctrl+Z is 26, as on a terminal. That’s why Ctrl does nothing in a program that doesn’t look for it.

Two programs let you tap Ctrl and let go instead of holding it, and take the next key as a Ctrl key: calcterm (chapter 13) and Diamond (chapter 14).

## House rules

The programs this book’s authors write are meant to share three keys, so that you don’t have to learn them again in each one. Not every one does yet: the next section shows each as it stands.

- **Ctrl+Esc** leaves the program and goes back to the shell, from anywhere in it. If there’s work not saved, it asks first.
- **Esc** leaves too, in programs that have no other use for it. Where Esc already means something, such as stepping back out of a list, it keeps that meaning.
- **Shift+F5** saves a screenshot in `/screenshots` (chapter 12). It’s F10, which few programs need for anything else. A program whose F keys belong to something else moves it: calcterm sends every F key to the computer it’s connected to, so its screenshot is **Alt+F4**.

Other people’s programs follow their own rules, and the next section gives each one’s way out. Chapter 24 says more about these rules, and how to follow them in a program of your own.

## What each program uses

In the order the book meets them. Each chapter has the full list; this is the way out, the screenshot key, and the keys worth knowing first.

| Program | Leave | Screenshot | Other keys | Chapter |
| --- | --- | --- | --- | --- |
| PicoMite | its own; **Ctrl+C** stops a program |  | in EDIT: **F1** saves, **F2** saves and runs, **Esc** leaves without saving | 3, 14 |
| The shell |  |  | **Tab** finishes a name; **Shift+Tab** and **Shift+Del**, start and end of the line; **Ctrl+U**, **Ctrl+W**, **Ctrl+L**; **Esc** stops a command | 7 |
| more | **q** |  | **Space**, the next screen | 7 |
| usbdisk | **Esc** |  |  | 9 |
| calcftp | **Esc** | **Shift+F5** |  | 9 |
| ntp | **Esc** |  |  | 10 |
| btpair | **Esc** | **F5**, with a Bluetooth log | **D**, the details | 11 |
| calcterm | **Ctrl+Esc**, or **Q** in the setup menu | **Alt+F4** | **Alt+F1**, 64 or 80 columns; **Alt+F2**, hosts; **Alt+F5**, setup; **Brk** sends a break; tap **Ctrl** | 13 |
| vi | **Esc**, then `:wq` or `:q!` |  | **i**, **a**, **o** start typing; **Ctrl+R** redoes | 14 |
| EDIT | **Alt+F**, then Exit |  | **Alt** opens the menus; **Alt** and the arrows select; **Ctrl+X**, **C**, **V**; **F1**, the keys | 14 |
| Diamond | **Ctrl+K**, then **X** (saves) or **Q** (doesn’t) | **F5** | **Ctrl+K**, **S** saves; **Ctrl+O**, **P**, a reading view; **Ctrl+E**, **S**, **D**, **X** move; tap **Ctrl** | 14 |
| mothpad |  |  | **F1** to **F4**, the menus; **F5**, a calculator; **Ctrl+S**, **O**, **F**, **Z**; **Ctrl+Q** starts it again | 14 |
| The picture viewer | **Esc**, from the list |  | **Right** or **Space**, **Left**; **Tab**, ten ahead; **r** turns; **s**, a slide show; **?**, the keys | 15 |
| PicoPub | **Esc**, from the list |  | **Space**, **Left**; **<** and **>**, ten pages; **C**, contents; **G**, go to; **/**, find; **I**, light or dark; **?**, the keys | 15 |
| PicoWikiGuide | **Shift+M** on its help screen (F5), to the loader |  | **F1**, search; **Left** and **Right**, links; **Esc**, back; **F2**, history; **F3**, at random | 15 |
| simimod | **Shift+M**; **Shift+O** switches off |  | **Space** pauses; **Left** and **Right**, ten seconds; **+** and **−**; **S** finds; **Shift+B**, Bluetooth; **F5**, the keys | 16 |
| Empire, Colossal Cave, Rogue | Colossal Cave: **Esc** asks | **Shift+F5** |  | 12, 17 |
| The NES | **Ctrl+Esc** |  |  | 17 |
| The TRS-80 Model I | **F2** |  |  | 17 |
| BBC BASIC | **Ctrl+Esc**, asking first if the program has changed |  | **Tab**, copy editing | 4, H |

A blank means the book doesn’t give one. A program with no way out at all still has one: switch the PicoCalc off and on (chapter 4).

## The codes

For anyone writing a program. The keyboard chip answers on I²C at address `0x1F` (Appendix G), and each key event it hands over is two bytes: a state and a code. The state is 1 for pressed, 2 for held and 3 for released. A code below `0x80` is an ordinary character; the rest are these.

| Key | Code | Key | Code |
| --- | --- | --- | --- |
| Backspace | `0x08` | Break (Shift+Esc) | `0xD0` |
| Tab | `0x09` | Insert (Shift+Enter) | `0xD1` |
| Enter | `0x0A` | Home (Shift+Tab) | `0xD2` |
| Esc | `0xB1` | Del | `0xD4` |
| Left | `0xB4` | End (Shift+Del) | `0xD5` |
| Up | `0xB5` | Page Up (Shift+Up) | `0xD6` |
| Down | `0xB6` | Page Down (Shift+Down) | `0xD7` |
| Right | `0xB7` | Caps | `0xC1` |
| F1 to F9 | `0x81` to `0x89` | Alt | `0xA1` |
| F10 (Shift+F5) | `0x90` | Left Shift, Right Shift | `0xA2`, `0xA3` |
| Power button | `0x91` | Ctrl | `0xA5` |

Three things catch people out:

- **Enter is `0x0A`,** a line feed, not the carriage return `0x0D` a PC terminal sends.
- **F10 is `0x90`,** not `0x8A`, which would follow from F9. It’s that way in ClockworkPi’s own source, and the programs built on it copy it.
- **Letters arrive in small letters** unless Shift or Caps Lock is on. With Alt held, they arrive as capitals, and the program sees Alt go down separately; it’s for the program to make Alt+F mean something.

## Going further

- Chapter 6: the keyboard chip, and updating its firmware.
- Chapter 12: screenshots, program by program.
- Appendix G: how the Pico and the keyboard chip talk.
- ClockworkPi’s [PicoCalc repository](https://github.com/clockworkpi/PicoCalc): the keyboard firmware’s source is in `Code/picocalc_keyboard`, with the key table in `keyboard.ino`.

*The keyboard’s behaviour and the codes are from ClockworkPi’s keyboard firmware source (the repository as of 25 November 2026, read 16 December 2026) and Blair Leduc’s text starter. The programs’ keys are from chapters 3 to 17 and Appendix H.*

*The two locks, the silent Shift keys and the repeat were checked on a PicoCalc with BIOS 1.7, 16 December 2026.*
