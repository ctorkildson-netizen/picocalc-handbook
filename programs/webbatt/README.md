# WEBBATT

The PicoCalc's battery as a web page, and a run-down logger for measuring how long a charge lasts. Written in BBC BASIC for the PicoCalc shell's BBC BASIC (0.4 or later), on a Pico 2 W.

| File | What it is |
| --- | --- |
| `webbatt.bas` | the program as text, to read, or to `LOAD` and then `RUN` |
| `webbatt.bbc` | the same program as BBC BASIC saves it, for `CHAIN` |

## Running it

Copy `webbatt.bbc` to the card, start BBC BASIC, and type `CHAIN "webbatt.bbc"` (with the folder in front if it isn't in BBC BASIC's current folder). `LOAD "webbatt.bas"` and then `RUN` works too; `CHAIN` takes only the `.bbc`, and says "Bad program" to text (the handbook's Appendix H, "Two kinds of program file"). It asks one question:

- **Wi-Fi on for this run? Y** joins the network named in the shell's `/ntp/ntp.cfg` (chapter 10 of the handbook) and serves a page showing the charge. Open the address it prints in any browser on the same network; `/log` there shows the log so far. The log is `WIFI.CSV`.
- **N** leaves Wi-Fi off and only logs, to `NOWIFI.CSV`.

The log goes in BBC BASIC's current folder; the program prints the full path when it starts. Esc stops it.

## The log

One line a minute, opened and closed each time, so nothing written is lost when the batteries give out:

| Column | What it is |
| --- | --- |
| `minutes` | minutes since the start |
| `clock` | the time of day, from the shell's clock |
| `percent` | the keyboard chip's battery gauge, 0 to 100 |
| `charging` | 1 if a charger is plugged in |
| `screen` | the screen's backlight, 0 to 255 |
| `keyboard` | the keyboard's backlight, 0 to 255 (0 is off) |

A run that's found an existing log adds to it, so rename or move the old one first. For a fair comparison between cells, charge them fully with the PicoCalc switched off (the charging light goes out when they're full), and keep both backlights the same from run to run; the last two columns record them.

Copyright (c) 2026 Chris Torkildson. MIT-licensed; see [LICENSE-code](../../LICENSE-code).
