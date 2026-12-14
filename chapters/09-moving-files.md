# Chapter 9: Moving files

*Draft, 12 December 2026.*

**Summary.** Sooner or later you'll want a file from your computer on the PicoCalc, or the other way round: a program you've downloaded, a book, your notes. This chapter shows four ways, from the simplest to the cleverest: the card in a card reader, the shell's `usbdisk`, FTP over Wi-Fi, and ZMODEM inside calcterm for a small file while you're logged in somewhere. Lastly are zip files, which you can unpack on the PicoCalc itself.

## Which way to use

| Way | Needs | Best for |
| --- | --- | --- |
| The card in a reader | an SD card reader for the PC | anything, in bulk; no cable, no Wi-Fi |
| `usbdisk` | a USB data cable with a micro USB | everyday copying, without taking the card out of the PicoCalc |
| FTP | a Pico 2 W and Wi-Fi | copying from across the room, or from a computer with no cable to hand |
| ZMODEM in calcterm | calcterm, logged in to another computer | a small file while you're connected |

## The card in a reader

The plainest way, and it works with every program and every computer: switch the PicoCalc off, take the card out, put it in the computer's card reader (or a USB one, a few dollars). It will show up in your computer's file manager. You can then copy the programs or files. Eject it from the operating system on the computer before you take it out, so everything is written, and put it back in the PicoCalc before you switch on.

## usbdisk: the card as a USB drive

The shell can lend its card to a computer over USB, so the computer sees it as a drive.

1. Connect the Pico's own USB port to the computer: the micro-USB socket just below the USB-C one on the top edge (a USB-C socket on a Pico Plus 2 W). Not the USB-C port above it, which is only for charging and serial text (chapter 2).
2. At the shell, type `usbdisk` and press **Enter**.
3. The card appears on the computer as a drive like in the previous section. Copy files to and from it as you would with any drive.
4. When you've finished, eject the drive on the computer (in Windows, right-click it in File Explorer and choose **Eject**; on a Mac, select the eject button beside it in Finder). The shell comes back by itself, and reads the card afresh.

If the computer has no way to eject, an iPad for one, press **Esc** on the PicoCalc instead. Wait until the copying has finished first: **Esc** comes back at once, and a file the computer was still writing would be cut short.

> **How fast.** About 600 KB a second from computer to card and 700 back, measured from a Mac in October 2026. A program of a megabyte or two takes a few seconds; a hundred megabytes of music, three minutes or so. For many gigabytes, a card reader is quicker.

## FTP over Wi-Fi: calcftp

With a Pico 2 W (or a Pico Plus 2 W), the PicoCalc can be an FTP server: a computer on the same network can reach the card without a cable. The program is calcftp, one of ours.

1. Give the PicoCalc your Wi-Fi, in `/ntp/ntp.cfg` (chapter 10). Every program that uses Wi-Fi usually reads it from there.
2. Copy `ftp.uf2` from calcftp's latest release (chapter 8; it's at [github.com/ctorkildson-netizen/calcftp](https://github.com/ctorkildson-netizen/calcftp)) into `/pico2-apps/`.
3. At the shell, type `ftp` and press **Enter**.
4. The screen shows where the PC should connect to, such as `ftp://192.168.1.23`, and the user name and password.
5. On the computer, connect to that address. FileZilla, free for Windows, Mac and Linux, is the easiest; in Windows, you can also type the address into File Explorer's address bar.
6. Copy files as you would in any file window. The PicoCalc's screen keeps a log of each file sent or received.
7. Press **Esc** on the PicoCalc to stop, and go back to the shell.

The first time it runs, calcftp makes `/ftp/ftp.cfg` with the user name `picocalc` and the password `picocalc`. Change the password there, with vi:

```
user = picocalc
password = something-of-your-own
```

> **Keep it at home.** FTP sends everything as it is, password included, so use it on your own network and nowhere else. It takes one computer at a time; if FileZilla complains, set **Site Manager**, **Transfer Settings**, **Limit number of simultaneous connections** to 1. And it sets the PicoCalc's clock from the network as it starts, so files you send are dated properly.

## ZMODEM inside calcterm

When you're logged in to another computer in calcterm via serial or WiFi (chapter 13), you don't need to stop to move a small file. ZMODEM is an old way of sending files over a terminal line, from the days of modems and bbses, and it still works. The other computer needs the `sz` and `rz` commands; on Ubuntu and many other Linux systems they're already there, and if not, `sudo apt install lrzsz` adds them.

- **To the PicoCalc:** at the other computer's prompt, type `sz` and the file's name, such as `sz notes.txt`. calcterm notices, takes the file, and puts it in `/calcterm/files` on the card. `sz *.txt` sends several.
- **From the PicoCalc:** type `rz`. calcterm shows the card's files, starting in `/calcterm/files`; choose one with the arrows and press **Enter**. It arrives in the folder you're in on the other computer.

> **Watch out: no questions asked.** Both ways, a file of the same name is replaced without asking: on the card by `sz`, and on the other computer by `rz`. That's deliberate, for sending a file back and forth while you work on it, but there's no undo.

It's for small files. Over a serial cable at calcterm's usual speed, a 10 KB script takes about a second and 100 KB about ten; a megabyte takes a minute and a half. For anything big, use FTP or the card.

## Zip files

Many programs come as a `.zip`, several files packed into one. Using zip files can compress the size of the files and it neatly organizes a bunch of related files. You can unpack it on a computer before copying, or copy the zip as it is and unpack it on the PicoCalc with `unzip`, from calczip, another of ours:

```
unzip game.zip
```

That unpacks it into the folder you're in. A few more ways to use it:

| Type | Does |
| --- | --- |
| `unzip -l game.zip` | lists what's in it, without unpacking |
| `unzip game.zip -d /games` | unpacks it into `/games`, making the folder if need be |
| `unzip` | shows the zip files in the folder, to choose one |

If a file is already there, `unzip` asks before replacing it. `zip` goes the other way, for the odd file you want to send packed: `zip notes.zip *.txt`, or `zip -r home.zip /home` for a whole folder.

Copy `unzip.uf2` and `zip.uf2` into `/pico2-apps/` like any program. calczip's first release is due in December 2026; until then, unpack on the computer.

## Going further

- Chapter 10: Wi-Fi, for FTP.
- Chapter 13: calcterm, and logging in to other computers.
- The READMEs of [calcftp](https://github.com/ctorkildson-netizen/calcftp), [calcterm](https://github.com/ctorkildson-netizen/calcterm) and [calczip](https://github.com/ctorkildson-netizen/calczip), for the details.

*From the shell's user guide (version 1.3) and the READMEs of calcftp 0.1-alpha, calcterm 0.6-alpha and calczip, December 2026. usbdisk's speeds are from the shell's own tests, on a Pico Plus 2 W and a Mac, October 2026.*

*To check: usbdisk from a Pico 2 W's micro-USB to Windows, start to finish; and typing calcftp's address into Windows File Explorer.*
