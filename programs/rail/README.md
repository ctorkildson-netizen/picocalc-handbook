# Rail

A railway-yard game: twelve gates, up to six trains, and none of them will stop. Written by Chris Torkildson in 1979 for an 8 KB Commodore PET and published in CURSOR #19, April 1980. Chapter 19 of the handbook takes it apart.

| Folder | What's in it | How to run it |
| --- | --- | --- |
| `pet/` | The original: `rail.prg` as published, and `rail.txt`, a readable listing | Load `rail.prg` into a PET emulator such as VICE (`xpet`) |
| `bbc/` | The BBC BASIC port for the PicoCalc: `rail.bas`, the text, and `rail.bbc`, ready to run | Copy either to the card: `LOAD "rail.bas"` then `RUN`, or `CHAIN "rail.bbc"` |
| `mmbasic/` | The MMBasic port for the PicoCalc: `RAIL.BAS` | Copy it to the card, then `RUN "RAIL.BAS"` under PicoMite |

The two ports keep the original's DATA unchanged and run at its speed: a round of moves takes 40 ms plus 167 ms for each train, as timed in VICE on a PET 2001-8N, the 8 KB machine it was written for.

Copyright (c) 1980, 2026 Chris Torkildson. All three versions are MIT-licensed; see [LICENSE-code](../../LICENSE-code).
