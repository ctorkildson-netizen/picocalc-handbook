REM RAIL - switch the railroad
REM Copyright (c) 1980, 2026 Chris L. Torkildson. MIT licence.
REM Originally published in CURSOR #19, April 1980 (The Code Works).
REM Ported from Commodore PET BASIC to BBC BASIC for the PicoCalc, 2026.
REM
REM The yard is the PET's 40 x 25 screen, kept in s%(), one screen code
REM a cell, exactly as the original POKEd and PEEKed it. The map, gates
REM and tables are the original DATA, unchanged. MODE 10's characters are
REM 8 x 8 pixels, as the PET's were, so the track pieces are characters
REM again, redefined with VDU 23.

REM Each round of moves takes base% + per% * trains milliseconds: the
REM original's speed, timed on a PET 2001-8N in the VICE emulator.
base% = 40 : per% = 167

DIM s%(999), g%(12,2), t%(6,3), c%(8), m%(8,3), d%(3)
MODE 10 : OFF
PROCchars
dummy = RND(-TIME)
PROCintro
nt% = FNtrains
mt% = 0
REPEAT
  r% = FNgame(nt%)
  again% = TRUE
  IF r% > 0 THEN
    PROCmsg("You made it!", 15, 0)
    IF nt% > mt% THEN mt% = nt%
    PROCpause(100)
    IF nt% > 5 THEN PROCmsg("You have reached the top!", 15, 0) : PROCwaitkey : EXIT REPEAT
    PROCwaitkey
    IF FNask("Want to try the next level up? ") <> "N" THEN nt% += 1 : again% = FALSE
  ELSE
    PROCcrash
    PROCwaitkey
  ENDIF
  IF again% THEN IF FNask("Want to try that level again? ") = "N" THEN EXIT REPEAT
UNTIL FALSE
CLS : ON
PRINT '"You can successfully control "; mt%; " trains."
END

REM One game at n% trains: 1 if the special train reaches its siding,
REM -1 for a crash.
DEF FNgame(n%)
LOCAL k%, r%, due
CLS
PROCyard
PROCmsg("The trains are rolling!", 15, 0)
PRINT TAB(0,21); "Which gate?";
due = TIME
REPEAT
  due += (base% + per% * n%) / 10
  REPEAT
    k% = INKEY(0)
    IF k% >= 97 AND k% <= 122 THEN k% -= 32
    IF k% > 0 THEN PROCthrow(k%)
  UNTIL TIME >= due
  r% = FNmove(n%)
UNTIL r% <> 0
= r%

REM Lay the track, set the gates at random (all but A), and read the
REM tables, from the original DATA in its original order.
DEF PROCyard
LOCAL i%, j%, p%, x%, y%, z%
FOR p% = 0 TO 999 : s%(p%) = 32 : NEXT
RESTORE
x% = 0 : z% = 1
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
FOR i% = 1 TO 12 : FOR j% = 0 TO 2 : READ g%(i%,j%) : NEXT : NEXT
FOR i% = 2 TO 12 : s%(g%(i%,2)) = g%(i%, INT(RND(1) + 0.5)) : NEXT
s%(g%(1,2)) = g%(1,0)
FOR i% = 0 TO 8 : READ c%(i%) : NEXT
FOR i% = 0 TO 8 : FOR j% = 0 TO 3 : READ m%(i%,j%) : NEXT : NEXT
FOR i% = 0 TO 3 : READ d%(i%) : NEXT
FOR i% = 1 TO 6 : FOR j% = 0 TO 3 : READ t%(i%,j%) : NEXT : NEXT
FOR p% = 0 TO 999 : PROCcell(p%) : NEXT
ENDPROC

REM Move every train one cell: 1 = the special train is home, -1 = crash.
DEF FNmove(n%)
LOCAL i1%, i2%, i3%, x%, y%, z%
FOR i1% = 1 TO n%
  y% = t%(i1%,1) + d%(t%(i1%,2))
  x% = s%(y%) : i3% = 0
  FOR i2% = 1 TO 8
    IF x% = c%(i2%) THEN i3% = i2%
  NEXT
  z% = m%(i3%, t%(i1%,2))
  IF z% = -200 AND i1% = 1 THEN = 1
  IF z% < 0 THEN crash% = y% : = -1
  PROCset(y%, t%(i1%,0))
  PROCset(t%(i1%,1), t%(i1%,3))
  t%(i1%,1) = y% : t%(i1%,2) = z% : t%(i1%,3) = x%
NEXT
= 0

REM Throw gate A to L.
DEF PROCthrow(k%)
LOCAL x1%, x2%, x3%
IF k% < 65 OR k% > 76 THEN ENDPROC
x1% = k% AND 15
x2% = s%(g%(x1%,2)) : x3% = g%(x1%,1)
IF x2% = x3% THEN x3% = g%(x1%,0)
PROCset(g%(x1%,2), x3%)
ENDPROC

DEF PROCcrash
LOCAL i%
PROCmsg("C R A S H ! !", 0, 15)
FOR i% = 1 TO 12
  PROCset(crash%, 32) : PROCpause(4)
  PROCset(crash%, 160) : PROCpause(4)
NEXT
ENDPROC

DEF PROCset(p%, v%)
s%(p%) = v%
PROCcell(p%)
ENDPROC

REM Draw one cell as the PET's character showed it.
DEF PROCcell(p%)
LOCAL v%
v% = s%(p%)
PRINT TAB(p% MOD 40, p% DIV 40);
IF v% >= 1 AND v% <= 12 THEN COLOUR 11 : PRINT CHR$(64 + v%); : COLOUR 7 : ENDPROC
CASE v% OF
  WHEN 64 : COLOUR 10 : VDU 224
  WHEN 93 : COLOUR 10 : VDU 225
  WHEN 85 : COLOUR 10 : VDU 226
  WHEN 73 : COLOUR 10 : VDU 227
  WHEN 74 : COLOUR 10 : VDU 228
  WHEN 75 : COLOUR 10 : VDU 229
  WHEN 115 : COLOUR 10 : VDU 230
  WHEN 113 : COLOUR 10 : VDU 231
  WHEN 209 : COLOUR 0 : COLOUR 137 : PRINT "Q";
  WHEN 214 : COLOUR 0 : COLOUR 142 : PRINT "V";
  WHEN 160 : COLOUR 15 : VDU 232
  OTHERWISE : PRINT " ";
ENDCASE
COLOUR 7 : COLOUR 128
ENDPROC

REM The PET's track characters, drawn again: 8 rows of 8 pixels each.
DEF PROCchars
VDU 23,224, 0,0,0,&FF,&FF,0,0,0           : REM 64, straight across
VDU 23,225, &18,&18,&18,&18,&18,&18,&18,&18 : REM 93, straight up and down
VDU 23,226, 0,0,0,&1F,&1F,&18,&18,&18     : REM 85, curve: right and down
VDU 23,227, 0,0,0,&F8,&F8,&18,&18,&18     : REM 73, curve: left and down
VDU 23,228, &18,&18,&18,&1F,&1F,0,0,0     : REM 74, curve: right and up
VDU 23,229, &18,&18,&18,&F8,&F8,0,0,0     : REM 75, curve: left and up
VDU 23,230, 0,0,&18,&F8,&F8,&18,0,0       : REM 115, buffer stop
VDU 23,231, &18,&18,&18,&FF,&FF,0,0,0     : REM 113, the special train's siding
VDU 23,232, &FF,&FF,&FF,&FF,&FF,&FF,&FF,&FF : REM 160, the crash
ENDPROC

DEF PROCmsg(m$, f%, b%)
PRINT TAB(0,0);
COLOUR f% : COLOUR 128 + b%
PRINT LEFT$(m$ + STRING$(40, " "), 39);
COLOUR 7 : COLOUR 128
ENDPROC

DEF PROCpause(cs%)
LOCAL w%
w% = TIME + cs%
REPEAT UNTIL TIME >= w%
ENDPROC

DEF PROCwaitkey
REPEAT UNTIL INKEY(0) = -1
k% = GET
ENDPROC

DEF FNask(q$)
LOCAL a$
CLS : ON
PRINT q$;
INPUT LINE "" a$
OFF
= CHR$(ASC(a$ + " ") AND &DF)

DEF FNtrains
LOCAL a$, n%
REPEAT
  CLS : ON
  PRINT '"How many trains can you handle? ";
  INPUT LINE "" a$
  OFF
  IF a$ = "" THEN = 1
  n% = VAL(LEFT$(a$, 1))
  IF n% >= 1 AND n% <= 6 THEN = n%
  PRINT '"Enter a number between 1 and 6" : PROCpause(150)
UNTIL FALSE

DEF PROCintro
LOCAL a$
CLS : ON
PRINT ''"         CURSOR #19  RAIL"
PRINT '" Copyright (c) 1980  by Chris Torkildson"
PRINT '"        Switch the railroad"
PRINT ''"Want directions? ";
INPUT LINE "" a$
OFF
IF (ASC(a$ + " ") AND &DF) <> 89 THEN ENDPROC
CLS
PRINT "You are the master of a large"
PRINT "switchyard. You can have up to six"
PRINT "locomotives (V) running at a time,"
PRINT "depending on your skill level."
PRINT
PRINT "The object is to direct a specially"
PRINT "marked train (Q) from one siding to"
PRINT "another. You do this by giving orders"
PRINT "to your yard switchmen. A problem"
PRINT "occurs because you cannot stop any of"
PRINT "the trains."
PRINT '"Press any key to continue." : PROCwaitkey
CLS
PRINT "There are twelve switches, labelled"
PRINT "A through L. You throw the switch by"
PRINT "typing its letter. Throwing a"
PRINT "straight switch curves the track around"
PRINT "the letter."
PRINT
PRINT "You must try to move the special train"
PRINT "from its start in the upper right-hand"
PRINT "corner to the siding near the lower"
PRINT "left-hand corner."
PRINT '"Press any key to begin." : PROCwaitkey
ENDPROC

REM --- The yard, as published in 1980 ------------------------------------
REM Track: a negative number repeats the next value that many times;
REM 32 is empty, 1 to 12 are the gates' letters, 0 ends the map.
DATA -81,32,85,-35,64,32,64,115,32,93,-34,32,1,93,-3,32,93,-35,32,93
DATA -3,32,93,2,-34,32,93,-4,32,-18,64,32,-11,64,32,-4,64,-4,32
DATA 93,-17,32,3,93,-10,32,4,93,-3,32,5,93,-3,32,93,-18,32,93
DATA -11,32,93,-4,32,93,-3,32,93,-18,32,93,-11,32,93,-4,32,93,-3,32,93,6
DATA -17,32,93,-11,32,93,-4,32,93,-4,32,-18,64,75,-11,32,93,-4,32,93
DATA -3,32,93,7,-29,32,93,-4,32,93,-4,32,-14,64,73,-15,32,93,-4,32,93
DATA -3,32,93,-14,32,74,64,32,-6,64,32,-6,64,75,-4,32,93,-3,32,93
DATA -15,32,8,93,-5,32,9,93,-11,32,93,-3,32,93,-16,32,93,-6,32,93
DATA -11,32,93,-3,32,93,-16,32,93,11,-4,32,12,93,-11,32,93,-3,32,74
DATA -3,64,32,-12,64,32,-6,64,32,-11,64,75,-7,32,93,10,-38,32,113,0
REM Gates: the two track pieces each one switches between, and where.
DATA 64,73,117,93,74,241,64,73,260,73,64,272,73,93,277,93,74
DATA 441,93,74,521,64,73,578,73,64,585,64,85,725,64,74,738
DATA 64,75,745
REM Track pieces, then for each piece and direction of travel the new
REM direction (-1 crash, -200 the special train's siding).
DATA 32,85,74,75,73,64,93,115,113
DATA -1,-1,-1,-1,-1,3,0,-1,-1,2,-1,0,2,-1,-1,1,3,-1,1,-1
DATA 0,1,-1,-1,-1,-1,2,3,-1,-1,-1,-1,-1,-1,-1,-200
REM Directions: right, left, up, down.
DATA 1,-1,-40,40
REM Trains: character, start, direction, the track under it.
DATA 209,118,1,64
DATA 214,721,0,74
DATA 214,523,0,64
DATA 214,250,0,64
DATA 214,755,0,64
DATA 214,85,1,64
