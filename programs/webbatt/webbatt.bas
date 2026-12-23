   10 REM WEBBATT: the PicoCalc's battery as a web page, for any browser on your network
   20 REM Wi-Fi comes from the shell's /ntp/ntp.cfg. Esc stops it.
   30 REM For a run-down test it logs the battery every minute, with Wi-Fi on (WIFI.CSV) or off (NOWIFI.CSV).
   40 REM BBC BASIC for the PicoCalc shell 0.4 or later, on a Pico 2 W. Chris Torkildson and Claude, 2026.
   50 :
   60 port$ = "80" : lsock% = 0
   70 INSTALL @lib$ + "socklib"
   80 ON ERROR PROC_stop : PRINT REPORT$ : END
   90 PRINT "Wi-Fi on for this run? (Y/N) ";
  100 REPEAT : K$ = GET$ : UNTIL INSTR("YyNn", K$)
  110 PRINT K$
  120 wifi% = INSTR("Yy", K$) > 0
  130 served% = 0
  140 IF wifi% THEN csv$ = @dir$ + "WIFI.CSV" ELSE csv$ = @dir$ + "NOWIFI.CSV"
  150 IF wifi% THEN PROC_listen
  160 started% = TIME : due% = TIME : PROC_record
  170 PRINT "Logging to "; csv$; " every minute. Esc stops it."
  180 PRINT "Screen backlight "; FN_reg(5); ", keyboard backlight "; FN_reg(10); " (0 is off)."
  190 REPEAT
  200   IF wifi% THEN S% = FN_check_connectionM(lsock%) : IF S% > 0 THEN PROC_serve(S%)
  210   IF TIME - due% >= 6000 THEN due% += 6000 : PROC_record
  220   K% = INKEY(5)
  230 UNTIL K% = 27
  240 PROC_stop
  250 END
  260 :
  270 REM Join Wi-Fi and wait for browsers
  280 DEF PROC_listen
  290 PRINT "Joining Wi-Fi..."
  300 PROC_wifi
  310 host$ = FN_gethostname
  320 lsock% = FN_tcplisten(host$, port$)
  330 IF lsock% <= 0 THEN ERROR 100, "Can't listen on port " + port$
  340 url$ = "http://" + host$ : IF port$ <> "80" THEN url$ += ":" + port$
  350 PRINT "Open "; url$; "/ in a browser on the same network; /log shows the log."
  360 ENDPROC
  370 :
  380 REM Answer one browser: read its request, send the page, hang up
  390 DEF PROC_serve(S%)
  400 LOCAL req$, hdr$, path$, txt$, E%, I%
  410 E% = FN_readlinesocket(S%, 300, req$)
  420 IF E% < 0 THEN ENDPROC
  430 REPEAT : E% = FN_readlinesocket(S%, 100, hdr$) : UNTIL E% <= 0
  440 path$ = "/"
  450 I% = INSTR(req$, " ")
  460 IF I% THEN path$ = MID$(req$, I% + 1) : I% = INSTR(path$, " ") : IF I% THEN path$ = LEFT$(path$, I% - 1)
  470 PROC_battery(pct%, charging%)
  480 served% += 1
  490 PRINT RIGHT$(TIME$, 8); "  "; FN_getpeername(S%); " "; path$; "  "; STR$(pct%); "%"
  500 CASE path$ OF
  510   WHEN "/battery" : txt$ = STR$(pct%) : IF charging% THEN txt$ += " charging"
  520     PROC_send(S%, "200 OK", "text/plain", txt$)
  530   WHEN "/" : PROC_send(S%, "200 OK", "text/html; charset=utf-8", FN_page(pct%, charging%))
  540   WHEN "/log" : PROC_send(S%, "200 OK", "text/plain", FN_csvtext)
  550   OTHERWISE : PROC_send(S%, "404 Not Found", "text/plain", "Only / and /battery here.")
  560 ENDCASE
  570 ENDPROC
  580 :
  590 DEF FN_page(pct%, charging%)
  600 LOCAL p$, col$, up%
  610 col$ = "#2a7"
  620 IF pct% < 40 THEN col$ = "#d90"
  630 IF pct% < 15 THEN col$ = "#c33"
  640 up% = (TIME - started%) DIV 6000
  650 p$ = "<!DOCTYPE html><html><head><meta charset=""utf-8"">"
  660 p$ += "<meta http-equiv=""refresh"" content=""60"">"
  670 p$ += "<meta name=""viewport"" content=""width=device-width, initial-scale=1"">"
  680 p$ += "<title>PicoCalc " + STR$(pct%) + "%</title></head>"
  690 p$ += "<body style=""font-family:system-ui,sans-serif;text-align:center;margin-top:3em"">"
  700 p$ += "<h1 style=""font-weight:normal"">PicoCalc battery</h1>"
  710 p$ += "<div style=""font-size:5em;color:" + col$ + """>" + STR$(pct%) + "%</div>"
  720 p$ += "<div style=""width:16em;height:1.2em;margin:1em auto;border:2px solid #888;border-radius:4px"">"
  730 p$ += "<div style=""width:" + STR$(pct%) + "%;height:100%;background:" + col$ + """></div></div>"
  740 IF charging% THEN p$ += "<p>Charging." ELSE p$ += "<p>On battery."
  750 p$ += "</p><p style=""color:#888"">BBC BASIC on the PicoCalc: up " + STR$(up%) + " min, "
  760 p$ += STR$(served%) + " page" : IF served% <> 1 THEN p$ += "s"
  770 p$ += " served. Refreshes every minute.</p></body></html>"
  780 = p$
  790 :
  800 DEF PROC_send(S%, status$, type$, body$)
  810 IF FN_writelinesocket(S%, "HTTP/1.0 " + status$) < 0 THEN ENDPROC
  820 IF FN_writelinesocket(S%, "Content-Type: " + type$) < 0 THEN ENDPROC
  830 IF FN_writelinesocket(S%, "Cache-Control: no-store") < 0 THEN ENDPROC
  840 IF FN_writelinesocket(S%, "Connection: close") < 0 THEN ENDPROC
  850 IF FN_writelinesocket(S%, "") < 0 THEN ENDPROC
  860 IF FN_writelinesocket(S%, body$) < 0 THEN ENDPROC
  870 PROC_closesocket(S%)
  880 ENDPROC
  890 :
  900 REM The keyboard chip's battery reading: the charge in the low 7 bits, charging in the top bit
  910 DEF PROC_battery(RETURN pct%, RETURN charging%)
  920 LOCAL B%
  930 SYS "pc_request", 11, 0 TO B%
  940 pct% = B% AND 127
  950 charging% = (B% AND 128) <> 0
  960 ENDPROC
  970 :
  980 REM One line of the run-down log: minutes since the start, the clock, the charge, charging or not, and both backlights.
  990 REM Opened and closed each time, so a power cut loses nothing written.
 1000 DEF PROC_record
 1010 LOCAL ch%, p%, c%, r$
 1020 PROC_battery(p%, c%)
 1030 r$ = STR$((TIME - started%) DIV 6000) + "," + RIGHT$(TIME$, 8) + "," + STR$(p%) + "," + STR$(-c%)
 1040 r$ += "," + STR$(FN_reg(5)) + "," + STR$(FN_reg(10))
 1050 PRINT "log "; r$
 1060 ch% = OPENUP(csv$)
 1070 IF ch% = 0 THEN ch% = OPENOUT(csv$) : IF ch% THEN BPUT #ch%, "minutes,clock,percent,charging,screen,keyboard"
 1080 IF ch% = 0 THEN ERROR 100, "Can't write " + csv$
 1090 PTR #ch% = EXT #ch%
 1100 BPUT #ch%, r$
 1110 CLOSE #ch%
 1120 ENDPROC
 1130 :
 1140 REM A keyboard-chip register: 5 is the screen backlight, 10 the keyboard backlight (0-255)
 1150 DEF FN_reg(R%)
 1160 LOCAL B%
 1170 SYS "pc_request", R%, 0 TO B%
 1180 = B% AND 255
 1190 :
 1200 REM The log so far, for /log
 1210 DEF FN_csvtext
 1220 LOCAL ch%, t$
 1230 ch% = OPENIN(csv$)
 1240 IF ch% = 0 THEN = "No log yet."
 1250 WHILE NOT EOF #ch% AND LEN(t$) < 60000 : t$ += GET$#ch% + CHR$10 : ENDWHILE
 1260 CLOSE #ch%
 1270 = t$
 1280 :
 1290 REM Join the network named in the shell's /ntp/ntp.cfg (chapter 10)
 1300 DEF PROC_wifi
 1310 LOCAL ch%, l$, k$, v$, ssid$, pwd$, cc$, cc%, E%, I%
 1320 ch% = OPENIN("/ntp/ntp.cfg")
 1330 IF ch% = 0 THEN ERROR 100, "No /ntp/ntp.cfg: set up Wi-Fi in the shell first"
 1340 cc$ = "XX"
 1350 WHILE NOT EOF#ch%
 1360   l$ = FN_trim(GET$#ch%)
 1370   I% = INSTR(l$, "=")
 1380   IF I% > 0 AND LEFT$(l$, 1) <> "#" THEN
 1390     k$ = FN_lower(FN_trim(LEFT$(l$, I% - 1)))
 1400     v$ = FN_trim(MID$(l$, I% + 1))
 1410     IF LEFT$(v$, 1) = """" THEN v$ = MID$(v$, 2) : I% = INSTR(v$, """") : IF I% THEN v$ = LEFT$(v$, I% - 1)
 1420     IF k$ = "ssid" THEN ssid$ = v$
 1430     IF k$ = "password" THEN pwd$ = v$
 1440     IF k$ = "country" THEN cc$ = v$
 1450   ENDIF
 1460 ENDWHILE
 1470 CLOSE #ch%
 1480 IF ssid$ = "" THEN ERROR 100, "/ntp/ntp.cfg has no ssid"
 1490 cc% = ASC(cc$) + 256 * ASC(MID$(cc$, 2))
 1500 IF cc$ = "UK" THEN cc% = ASC("G") + 256 * ASC("B")
 1510 PROC__socklib_initheap(4)
 1520 SYS "cyw43_arch_init_with_country_safe", cc% TO E%
 1530 IF E% THEN ERROR 100, "Wi-Fi didn't start (" + STR$(E%) + ")"
 1540 SYS "cyw43_arch_enable_sta_mode"
 1550 SYS "cyw43_arch_wifi_connect_timeout_ms", ssid$, pwd$, &400004, 30000 TO E%
 1560 IF E% THEN ERROR 100, "Couldn't join " + ssid$ + " (" + STR$(E%) + ")"
 1570 ENDPROC
 1580 :
 1590 DEF PROC_stop
 1600 ON ERROR OFF
 1610 IF lsock% > 0 THEN SYS "net_tcp_close", lsock% : lsock% = 0
 1620 ENDPROC
 1630 :
 1640 DEF FN_trim(a$)
 1650 WHILE LEFT$(a$, 1) = " " OR LEFT$(a$, 1) = CHR$9 : a$ = MID$(a$, 2) : ENDWHILE
 1660 WHILE RIGHT$(a$, 1) = " " OR RIGHT$(a$, 1) = CHR$9 OR RIGHT$(a$, 1) = CHR$13 : a$ = LEFT$(a$) : ENDWHILE
 1670 = a$
 1680 :
 1690 DEF FN_lower(a$)
 1700 LOCAL I%, C%
 1710 FOR I% = 1 TO LEN(a$)
 1720   C% = ASC(MID$(a$, I%, 1))
 1730   IF C% >= 65 AND C% <= 90 THEN MID$(a$, I%, 1) = CHR$(C% + 32)
 1740 NEXT
 1750 = a$
