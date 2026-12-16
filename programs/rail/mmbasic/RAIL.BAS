' RAIL - switch the railroad
' Copyright (c) 1980, 2026 Chris L. Torkildson. MIT licence.
' Originally published in CURSOR #19, April 1980 (The Code Works).
' Ported from Commodore PET BASIC to MMBasic for the PicoCalc, 2026.
'
' The yard is the PET's 40 x 25 screen, kept in s(), one screen code a
' cell, exactly as the original POKEd and PEEKed it. The map, gates and
' tables are the original DATA, unchanged.

OPTION EXPLICIT
OPTION DEFAULT INTEGER

CONST CW = 8, CH = 12           ' one character cell, in pixels
' Each round of moves takes STEPBASE + STEPPER * trains ms: the original's
' speed, timed on a PET 2001-8N in the VICE emulator.
CONST STEPBASE = 40, STEPPER = 167
CONST BG = RGB(0, 0, 0), TRACK = RGB(0, 255, 0), LABEL = RGB(255, 255, 0)
CONST INK = RGB(255, 255, 255)

DIM s(999), g(12, 2), t(6, 3), c(8), m(8, 3), d(3)
DIM nt, mt, result, crashpos, again
DIM a$

RANDOMIZE TIMER
FONT 1
Intro
nt = AskTrains()
DO
  result = RunGame(nt)
  again = 1
  IF result > 0 THEN
    Msg "You made it!", INK, BG
    IF nt > mt THEN mt = nt
    PAUSE 1000
    IF nt > 5 THEN
      Msg "You have reached the top!", INK, BG
      WaitKey
      EXIT DO
    ENDIF
    WaitKey
    IF Ask$("Want to try the next level up? ") <> "N" THEN nt = nt + 1 : again = 0
  ELSE
    Crash
    WaitKey
  ENDIF
  IF again THEN
    IF Ask$("Want to try that level again? ") = "N" THEN EXIT DO
  ENDIF
LOOP
CLS BG
PRINT : PRINT "You can successfully control"; mt; " trains."
END

' One game at n trains: 1 if the special train reaches its siding,
' -1 for a crash.
FUNCTION RunGame(n)
  LOCAL k$, r, nextt
  CLS BG
  BuildYard
  Msg "The trains are rolling!", INK, BG
  TEXT 0, 21 * CH, "Which gate?", "LT", 1, 1, INK, BG
  nextt = TIMER
  DO
    nextt = nextt + STEPBASE + STEPPER * n
    DO
      k$ = UCASE$(INKEY$)
      IF k$ <> "" THEN Throw k$
    LOOP UNTIL TIMER >= nextt
    r = MoveTrains(n)
  LOOP UNTIL r <> 0
  RunGame = r
END FUNCTION

' Lay the track, set the gates at random (all but A), and read the
' tables, from the original DATA in its original order.
SUB BuildYard
  LOCAL i, j, x, y, z, p
  FOR p = 0 TO 999 : s(p) = 32 : NEXT
  RESTORE
  x = 0 : z = 1
  DO
    READ y
    IF y = 0 THEN EXIT DO
    IF y < 0 THEN
      z = -y              ' a run: the next value, z times
    ELSE
      IF y <> 32 THEN
        FOR p = x TO x + z - 1 : s(p) = y : NEXT
      ENDIF
      x = x + z : z = 1
    ENDIF
  LOOP
  FOR i = 1 TO 12 : FOR j = 0 TO 2 : READ g(i, j) : NEXT : NEXT
  FOR i = 2 TO 12 : s(g(i, 2)) = g(i, INT(RND + 0.5)) : NEXT
  s(g(1, 2)) = g(1, 0)
  FOR i = 0 TO 8 : READ c(i) : NEXT
  FOR i = 0 TO 8 : FOR j = 0 TO 3 : READ m(i, j) : NEXT : NEXT
  FOR i = 0 TO 3 : READ d(i) : NEXT
  FOR i = 1 TO 6 : FOR j = 0 TO 3 : READ t(i, j) : NEXT : NEXT
  FOR p = 0 TO 999 : DrawCell p : NEXT
END SUB

' Move every train one cell: 1 = the special train is home, -1 = crash.
FUNCTION MoveTrains(n)
  LOCAL i1, i2, i3, x, y, z
  FOR i1 = 1 TO n
    y = t(i1, 1) + d(t(i1, 2))
    x = s(y) : i3 = 0
    FOR i2 = 1 TO 8
      IF x = c(i2) THEN i3 = i2 : EXIT FOR
    NEXT
    z = m(i3, t(i1, 2))
    IF z = -200 AND i1 = 1 THEN MoveTrains = 1 : EXIT FUNCTION
    IF z < 0 THEN crashpos = y : MoveTrains = -1 : EXIT FUNCTION
    SetCell y, t(i1, 0)
    SetCell t(i1, 1), t(i1, 3)
    t(i1, 1) = y : t(i1, 2) = z : t(i1, 3) = x
  NEXT
  MoveTrains = 0
END FUNCTION

' Throw gate A to L.
SUB Throw k$
  LOCAL x1, x2, x3
  IF k$ < "A" OR k$ > "L" THEN EXIT SUB
  x1 = ASC(k$) AND 15
  x2 = s(g(x1, 2)) : x3 = g(x1, 1)
  IF x2 = x3 THEN x3 = g(x1, 0)
  SetCell g(x1, 2), x3
END SUB

SUB Crash
  LOCAL i
  Msg "C R A S H ! !", BG, INK
  FOR i = 1 TO 12
    SetCell crashpos, 32 : PAUSE 40
    SetCell crashpos, 160 : PAUSE 40
  NEXT
END SUB

SUB SetCell p, v
  s(p) = v
  DrawCell p
END SUB

' Draw one cell as the PET's character showed it.
SUB DrawCell p
  LOCAL v, x, y, cx, cy, r, b
  v = s(p)
  x = (p MOD 40) * CW : y = (p \ 40) * CH
  cx = x + CW \ 2 : cy = y + CH \ 2
  r = x + CW - 1 : b = y + CH - 1
  BOX x, y, CW, CH, 1, BG, BG
  SELECT CASE v
    CASE 64                                 ' straight, across
      LINE x, cy, r, cy, 1, TRACK
    CASE 93                                 ' straight, up and down
      LINE cx, y, cx, b, 1, TRACK
    CASE 85                                 ' curve: right and down
      LINE cx, cy, r, cy, 1, TRACK : LINE cx, cy, cx, b, 1, TRACK
    CASE 73                                 ' curve: left and down
      LINE x, cy, cx, cy, 1, TRACK : LINE cx, cy, cx, b, 1, TRACK
    CASE 74                                 ' curve: right and up
      LINE cx, cy, r, cy, 1, TRACK : LINE cx, y, cx, cy, 1, TRACK
    CASE 75                                 ' curve: left and up
      LINE x, cy, cx, cy, 1, TRACK : LINE cx, y, cx, cy, 1, TRACK
    CASE 115                                ' buffer stop
      LINE x, cy, cx, cy, 1, TRACK : LINE cx, y + 2, cx, b - 2, 1, TRACK
    CASE 113                                ' the special train's siding
      LINE x, cy, r, cy, 1, TRACK : LINE cx, y, cx, cy, 1, TRACK
    CASE 1 TO 12                            ' a gate's letter
      TEXT x, y, CHR$(64 + v), "LT", 1, 1, LABEL, BG
    CASE 209                                ' the special train
      TEXT x, y, "Q", "LT", 1, 1, BG, RGB(255, 64, 64)
    CASE 214                                ' a locomotive
      TEXT x, y, "V", "LT", 1, 1, BG, RGB(0, 200, 255)
    CASE 160                                ' the crash
      BOX x, y, CW, CH, 1, INK, INK
  END SELECT
END SUB

SUB Msg m$, fc, bc
  TEXT 0, 0, LEFT$(m$ + SPACE$(40), 40), "LT", 1, 1, fc, bc
END SUB

SUB WaitKey
  DO WHILE INKEY$ <> "" : LOOP
  DO WHILE INKEY$ = "" : LOOP
END SUB

FUNCTION Ask$(q$)
  LOCAL a$
  CLS BG
  PRINT q$;
  LINE INPUT a$
  Ask$ = UCASE$(LEFT$(a$, 1))
END FUNCTION

FUNCTION AskTrains()
  LOCAL a$, n
  DO
    CLS BG
    PRINT : PRINT "How many trains can you handle? ";
    LINE INPUT a$
    IF a$ = "" THEN AskTrains = 1 : EXIT FUNCTION
    n = VAL(LEFT$(a$, 1))
    IF n >= 1 AND n <= 6 THEN AskTrains = n : EXIT FUNCTION
    PRINT : PRINT "Enter a number between 1 and 6" : PAUSE 1500
  LOOP
END FUNCTION

SUB Intro
  CLS BG
  PRINT : PRINT : PRINT "         CURSOR #19  RAIL"
  PRINT : PRINT " Copyright (c) 1980  by Chris Torkildson"
  PRINT : PRINT "        Switch the railroad"
  PRINT : PRINT : PRINT "Want directions? ";
  LINE INPUT a$
  IF UCASE$(LEFT$(a$, 1)) <> "Y" THEN EXIT SUB
  CLS BG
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
  PRINT : PRINT "Press any key to continue." : WaitKey
  CLS BG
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
  PRINT : PRINT "Press any key to begin." : WaitKey
END SUB

' --- The yard, as published in 1980 -----------------------------------
' Track: a negative number repeats the next value that many times;
' 32 is empty, 1 to 12 are the gates' letters, 0 ends the map.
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
' Gates: the two track pieces each one switches between, and where.
DATA 64,73,117,93,74,241,64,73,260,73,64,272,73,93,277,93,74
DATA 441,93,74,521,64,73,578,73,64,585,64,85,725,64,74,738
DATA 64,75,745
' Track pieces, then for each piece and direction of travel the new
' direction (-1 crash, -200 the special train's siding).
DATA 32,85,74,75,73,64,93,115,113
DATA -1,-1,-1,-1,-1,3,0,-1,-1,2,-1,0,2,-1,-1,1,3,-1,1,-1
DATA 0,1,-1,-1,-1,-1,2,3,-1,-1,-1,-1,-1,-1,-1,-200
' Directions: right, left, up, down.
DATA 1,-1,-40,40
' Trains: character, start, direction, the track under it.
DATA 209,118,1,64
DATA 214,721,0,74
DATA 214,523,0,64
DATA 214,250,0,64
DATA 214,755,0,64
DATA 214,85,1,64
