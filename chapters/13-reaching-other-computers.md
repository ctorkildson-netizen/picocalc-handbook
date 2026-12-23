# Chapter 13: Reaching other computers

*Draft, 12 December 2026.*

**Summary.** With a terminal program, the PicoCalc becomes a screen and keyboard for a bigger computer: a Linux machine, a Raspberry Pi, a Windows PC, or a BBS on the other side of the world. This chapter uses calcterm, which connects by a USB cable, by wires on the side connector, or by Wi-Fi with telnet and SSH. It ends with two small network tools, ping and sshprobe.

## calcterm

calcterm is a terminal in the old sense: what you type goes to the other computer, and what it sends back is drawn on the screen. It behaves as a DEC VT100 did, the terminal protocol most programs still expect, with the colours and line drawing that Linux programs add today. The screen is 32 rows of 64 columns, or of 80 in a smaller font.

It runs on a Pico 2 or Pico 2 W. A cable works with either; telnet and SSH need the W, for Wi-Fi.

To install it, copy `calcterm.uf2` from the Releases page of [calcterm](https://github.com/ctorkildson-netizen/calcterm) into `/pico2-apps` on the card (chapter 8), and type at the shell:

```
calcterm
```

These keys belong to calcterm itself; everything else goes to the other computer.

| Key | Does |
| --- | --- |
| Alt+F1 | 64 or 80 columns |
| Alt+F2 | the list of hosts, for telnet and SSH |
| Alt+F4 | a screenshot (chapter 12) |
| Alt+F5 | the setup menu |
| Ctrl+Esc | back to the shell |
| Brk | sends a break |

To leave, press **Ctrl+Esc**, or **Q** in the setup menu: calcterm goes back to the shell, and the computer at the other end keeps your session for next time. During a file transfer, Ctrl+Esc stops the transfer first; press it again to leave. (Before version 0.6.1, only Q worked.) The setup menu has the port, the speed and the other settings, each with a highlighted letter that changes it in one key. **Save these settings** keeps them in `/calcterm/calcterm.cfg`.

> **Ctrl on its own.** Tap Ctrl and let go, and the next key you press is a Ctrl key: a small `^` in the top-right corner shows it's waiting. It saves stretching across the PicoCalc's keyboard for Ctrl+P.

## By cable: the USB-C socket

The PicoCalc's USB-C socket is a serial port as well as the charger (chapter 2). calcterm uses it unless told otherwise, at 115200 bits a second, so a USB cable to another computer is all it takes.

To see that it works, start calcterm and open a terminal program on the computer at the other end, at 115200. What you type at either end appears at the other. If no new port turns up, try another cable: many USB cables carry power but no data.

- **Linux:** the port is `/dev/ttyUSB0` (`dmesg | tail` says for certain). Then `picocom -b 115200 /dev/ttyUSB0`, and Ctrl+A Ctrl+X leaves it. On Ubuntu, if the port disappears a moment after it appears, the service for braille displays has taken it: `sudo apt remove brltty`.
- **Mac:** `ls /dev/cu.usbserial*` gives the port's name, then `screen /dev/cu.usbserial-1410 115200` with that name. Ctrl+A, then K, then Y leaves it. The driver is built in, at least from macOS 12 Monterey.
- **Windows:** Device Manager, under **Ports (COM & LPT)**, shows the port as **USB-SERIAL CH340** with its COM number. In PuTTY, choose **Serial**, that COM port, and speed 115200.

### Logging in to Linux over the cable

Typing back and forth is only a test. What you really want is a login: Linux asking for your name and password on the PicoCalc, and then a shell there, as on any terminal. On the Linux machine, once:

```
sudo systemctl edit serial-getty@ttyUSB0.service
```

and type in

```
[Service]
ExecStart=
ExecStart=-/sbin/agetty -L -o '-p -- \\u' 115200 %I vt100
```

then

```
sudo systemctl restart serial-getty@ttyUSB0.service
```

and press **Enter** on the PicoCalc: Linux's login prompt appears. The `-L` matters: it tells Linux this is a plain cable, with no modem to wait for. The empty `ExecStart=` line clears the one it replaces.

The port goes away when the PicoCalc is unplugged or switched off, and the login with it. calcterm's README has a one-line rule that starts the login again each time the port comes back, and a script that tells Linux the PicoCalc's screen size, which a cable can't.

> **Log out before you leave.** A cable can't tell Linux that you've gone. If you quit calcterm, or pull the cable, while logged in, the login stays open, and whoever next opens that port is in your account without a password. Type `exit` before you quit calcterm. calcterm's README also shows how to have Linux log you out after fifteen minutes with nothing typed.

Windows and the Mac have no built-in way to offer a login over a cable. For those, use SSH, below; it needs a Pico 2 W.

## By cable: the side connector

calcterm's second port uses two pins on the side connector, GP4 and GP5. Choose it with **P** in the setup menu. It's for a real RS-232 port, the 9-pin kind on old computers and modems, through a small MAX3232 board that changes the PicoCalc's 3.3 volts into RS-232's. They cost a few dollars.

The pins are the upper of the two rows of eight holes on the PicoCalc's left side, which ClockworkPi's assembly guide calls the "Core GPIOs". Counting from the end nearest the volume knob:

| Hole | Pin | To the MAX3232 board |
| --- | --- | --- |
| 1 | 3V3 OUT | VCC (3.3 V, not 5 V) |
| 4 | GP4 | RXD, on most boards (calcterm sends on GP4) |
| 5 | GP5 | TXD, on most boards (calcterm listens on GP5) |
| 8 | GND | GND |

Boards don't agree on how they label TX and RX, so if nothing comes through, swap the two wires: the wrong way round does no harm. Don't use the lower row's UART holes: those go to the keyboard chip, not the Pico. From the board's 9-pin socket to a PC is a null-modem cable, because both ends are terminals.

A clock chip (chapter 10) uses GP4 and GP5 too, so the two can't be fitted together.

> **A Raspberry Pi, with no board at all.** A Raspberry Pi's serial pins work at 3.3 volts, as the PicoCalc's do, so three wires are enough: the Pi's pin 6 (ground) to hole 8, the Pi's pin 8 (it sends) to hole 5, and the Pi's pin 10 (it listens) to hole 4. Leave the power pins unconnected. On the Pi, `sudo raspi-config`, then **Interface Options**, **Serial Port**, and answer yes to a login shell over serial. After a reboot, press Enter in calcterm for the Pi's login prompt. Count the pins carefully: on a Pi 400 they're on the back edge and easy to miscount from behind, so type `pinout` on the Pi first, which draws them the way round they really are.

## Blair Leduc's serial terminal

A plainer alternative to calcterm, for serial only: Blair Leduc's [picocalc-terminal](https://github.com/BlairLeduc/picocalc-terminal). It's a VT100 terminal at a choice of speeds, through the USB-C socket or the side connector's GP4 and GP5 (3.3 volts only), always with 8 data bits, no parity and 1 stop bit. Its screen is 64 columns by 32 rows, so on a Linux machine at the other end, type:

```
stty columns 64 rows 32
export LINES=32 COLUMNS=64 TERM=vt100
```

Version 0.2, September 2025.

## Over Wi-Fi: telnet and SSH

On a Pico 2 W, calcterm can reach a computer over the network instead. It joins the Wi-Fi network in `/ntp/ntp.cfg` (chapter 10), so there's nothing new to set up for that.

**Alt+F2** opens the list of hosts. Choose one, and calcterm joins the network and connects; **Alt+F2** again hangs up. To add a host, choose **Type an address...** and type it in: one that connects is kept in the list for next time. There are three forms:

| You type | Means |
| --- | --- |
| `192.168.1.50` | telnet, to that address |
| `bbs.example.org:2323` | telnet, on port 2323 |
| `chris@192.168.1.50` | SSH, as the user `chris` |

The list is a text file, `/calcterm/hosts`, a line for each host with a short name in front:

```
# name     address              port
mini       192.168.1.50
mini-ssh   chris@192.168.1.50
bbs        bbs.example.org      2323
```

Names such as `mini.local` aren't looked up: use the address for those.

### SSH

SSH is the one to use. Everything it sends is encrypted, your password included, and almost every computer can answer it.

The first time calcterm reaches a computer by SSH, it shows that computer's key, a long string beginning `SHA256:`, and asks whether to trust it. Say yes, and calcterm keeps the key in `/calcterm/known_hosts`. Each time after that it checks the key, and if it has changed, calcterm says so and doesn't connect: either the computer has been reinstalled, in which case delete its line from `known_hosts`, or something is pretending to be it.

Then it asks for your password, three tries, each time; it doesn't keep it. Logging in takes well under a second on a home network.

To start an SSH server on a computer:

- **Ubuntu and its relatives:** `sudo apt install -y openssh-server && sudo systemctl enable --now ssh`
- **Windows 11:** in Settings, under **System**, **Optional features**, add **OpenSSH Server**, then start it from an administrator's PowerShell with `Start-Service sshd`.
- **Mac:** in System Settings, under **General**, **Sharing**, turn on **Remote Login**; on macOS 12 Monterey and earlier, it's in **System Preferences**, under Sharing.

Two limits, as of calcterm 0.6: it logs in with a password, not with a key; and it can't reach a computer that offers only the newest kind of key, ed25519. The three above offer older kinds as well, so they work.

### Telnet

Telnet is SSH's ancestor, and sends everything as it is, password included. Keep it to your own network, and don't open its port on your router. Its use today is for BBSes, below, and for old machines that never learned SSH. calcterm's README shows how to give an Ubuntu machine a telnet server.

## BBSes

Before the web, people dialled each other's computers: bulletin board systems, run from spare bedrooms, with messages, files and games. Hundreds still run, and most now answer telnet instead of the phone. The [Telnet BBS Guide](https://www.telnetbbsguide.com/) lists over a thousand, with their addresses and ports, and adds new ones every month.

Choose one, and in calcterm type its address and port at **Type an address...**: `bbs.example.org:2323`, say. Most boards ask you to make an account the first time. Many answer SSH as well, which the guide also lists: use the `name@address` form, with the name the board asks for.

BBSes are drawn for an 80-column screen, so press **Alt+F1** for 80 columns first. calcterm draws their ANSI art, the coloured blocks and shading, whether it comes in today's UTF-8 or in the IBM PC's own characters, which many boards still send. Their screens are 25 rows, and the PicoCalc has 32, so the bottom few rows are often left empty.

Many boards offer files by ZMODEM, and calcterm's ZMODEM works over telnet as well as by cable: chapter 9 shows how.

## Making Linux programs look right

calcterm tells the computer it calls itself `calcterm`, and Linux needs a short description of what that means. Without it, programs fall back to plainer ways. On the Linux machine, once:

```
curl -O https://raw.githubusercontent.com/ctorkildson-netizen/calcterm/main/calcterm.ti
sudo tic -x calcterm.ti
```

Then colour, line drawing and the function keys work in `htop`, `vim` and the rest. Over a cable, change `vt100` to `calcterm` in the login line above.

> **Midnight Commander.** Typing long commands on the PicoCalc's keyboard is a chore. Midnight Commander (`sudo apt install mc`, then `mc`) is a file manager in the style of Norton Commander: two panels, the arrow keys to move, and the function keys along the bottom to view, edit, copy and delete. It fits calcterm well, and makes the PicoCalc a comfortable way to look after another machine. F10 leaves it.

## Two network tools

Each release of [picocalc-extras](https://github.com/ctorkildson-netizen/picocalc-extras) has two small programs for when the network won't do what you expect. Copy them into `/pico2-apps` as usual. Both need a Pico 2 W, and use `/ntp/ntp.cfg`.

- **ping** checks whether another computer can be reached, and how quickly it answers. The name comes from sonar, which sends out a pulse and listens for the echo. It joins the network, says what address the PicoCalc was given, and asks for an address or name. It sends four pings and says how many came back and how long they took, as `ping` does on a PC. It's the first thing to try when nothing connects: it shows whether the network works at all, and whether the other computer is there. **q** quits.
- **sshprobe** logs in to one computer by SSH, runs one command, and shows what came back and how long each step took. It reads `/ssh/probe.cfg`, which you write; the password isn't in quotes here, and can't contain a `#`:

```
host     = 192.168.1.50
user     = chris
password = your password
command  = uname -a
```

If calcterm's SSH won't connect, sshprobe says at which step it failed. It's an example for programmers too (chapter 22), which is why the password is in the file; delete the file when you're done.

## Going further

- Chapter 9: ZMODEM, for files while you're logged in.
- Chapter 10: Wi-Fi settings, and the clock chip.
- Chapter 11: a Bluetooth keyboard, which works in calcterm alongside the PicoCalc's own.
- Chapter 12: screenshots, with Alt+F4.
- calcterm's [README](https://github.com/ctorkildson-netizen/calcterm#readme), for the rest of the keys and the setup menu, the Linux details, and a telnet server.

*From calcterm's README and the release notes for 0.6-alpha (28 November 2026), and the sources of picocalc-extras' ping and sshprobe (v2.7), December 2026. calcterm's SSH was tried against Ubuntu's OpenSSH and Windows 11's, a BBS by both telnet and SSH, and a Mac on macOS 12 Monterey, which was tried by cable too, and a Raspberry Pi 400 on the side connector, by Chris in December 2026.*
