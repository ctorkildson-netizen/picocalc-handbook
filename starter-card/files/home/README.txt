The PicoCalc Unofficial Handbook: starter card
==============================================

This card was made from the handbook's starter card, a free, ready-made
SD card for a PicoCalc with an RP2350 board (Pico 2 W and the like).

  /BOOT2350.UF2     the shell, started at power-on
  /BOOT2350.ORG     UF2 Loader's menu: type  menu  at the shell
  /pico2-apps/      programs: type a program's name to run it
  /etc/profile      runs when the shell starts: your time zone goes here
  /ntp/             ntp.cfg.example: your Wi-Fi, for setting the clock
  /BOOTSEL/         files to copy to the Pico in BOOTSEL (chapter 4)
  /licences/        each program's licence
  /home/            your files

MANIFEST.txt, at the top of the card, lists every program on it, its
version, where it came from, and a checksum for each file.

The handbook: https://github.com/ctorkildson-netizen/picocalc-handbook
Not made or endorsed by ClockworkPi.
