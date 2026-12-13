# Chapter 12: Screenshots

*Draft, 12 December 2026.*

**Summary.** Many PicoCalc programs can save a picture of the screen as a file on the card: press **Shift+F5**. This chapter shows which programs do it, where the pictures go, and how to view them on the PicoCalc or get them onto a computer to keep or share. A photo of the screen is never as clear, so a screenshot is the thing to send with a question on the forum.

## Taking one

In a program that supports it, press **Shift+F5**. The PicoCalc beeps once the picture is saved. Nothing else changes on the screen, and the program carries on.

Not every program has screenshots; it's up to each one's author. As of December 2026, they work in:

- **Shift+F5:** calcftp, and the ports of Empire, Colossal Cave Adventure and Rogue that use the shared screenshot code.
- **F5** in Diamond, the word processor, which saves the screen's text alongside the picture.
- **Alt+F4** in calcterm, because every F key there goes to the computer you're connected to. calcterm saves the picture, the screen's text, and the last of what the computer sent, for when something draws wrongly.
- **F5** in btpair, which saves the screen as text, with a log of what Bluetooth was doing (chapter 11).
- **PicoMite** has its own command for it: `SAVE IMAGE "name"` saves the screen as a small, compressed BMP, about 9 KB. It goes on the current drive, which is A:, the Pico's own flash, unless you've changed it: type `DRIVE "B:"` first to put it on the card (chapter 18).

The shell itself has no screenshot key. To show someone what the shell said, copy the line by hand, or send the output of a command to a file with `>` (chapter 7).

## Where they go

Screenshots go in `/screenshots` on the card, made the first time if it isn't there. Each file's name starts with the program's, so programs don't overwrite each other's:

- With the clock set (chapter 10), the name has the date and time: `diamond-2026-12-12_143045.bmp`.
- Without it, a number: `diamond-001.bmp`, then `-002`, and so on.

Each is a BMP (Windows bitmap) picture of the whole screen, 320 by 320 dots, about 300 KB. The picture viewer (chapter 15) shows them on the PicoCalc itself, all but PicoMite's compressed ones.

## Getting them onto a computer

Copy them off as you would any file (chapter 9): `usbdisk`, FTP, or the card in a card reader. Then:

- **To keep:** any computer opens a BMP as it is.
- **To put on the forum:** the forum takes PNG, JPEG, GIF and other web formats, but not BMP, so convert it first. On Windows, open it in Paint and use **Save as**, **PNG picture**. On a Mac, open it in Preview and use **File**, **Export**, **PNG**. A PNG is much smaller, too.

> **Why Shift+F5?** The PicoCalc has five F keys, and **Shift** gives F6 to F10, so **Shift+F5** is F10, which few programs need for anything else. A screen can't be read back from the display itself, so each program redraws its own copy of the screen into the file; that's why it has to be built into each program, and why the cursor doesn't show.

## Going further

- Chapter 9: getting files off the card.
- Chapter 21: picocalc-extras' screenshot code, to add Shift+F5 to a program of your own.

*From the READMEs of picocalc-extras, calcterm, calcftp and Diamond, December 2026. The picture viewer, as of 0.9.1-beta, has no screenshots. F5 in Diamond and PicoMite's SAVE IMAGE were tried by Chris in December 2026, and SAVE IMAGE in PicoCalcEmu with PicoMite 8.00.00b6. The forum's list of picture formats is as of 12 December 2026.*
