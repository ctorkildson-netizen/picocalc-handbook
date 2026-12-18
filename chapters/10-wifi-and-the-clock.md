# Chapter 10: Wi-Fi and the clock

*Draft, 12 December 2026.*

**Summary.** A PicoCalc with a Pico 2 W can join your Wi-Fi, and the first thing it does with it is set its clock. This chapter shows how to give the PicoCalc your network's name and password, once, in one file that every program usually reads; how to set the clock from the network, or by hand; how to tell it your time zone; and how to keep the time when it's switched off. It takes about ten minutes.

## What has Wi-Fi

The Pico 2 W and the Pimoroni Pico Plus 2 W have Wi-Fi; the plain Pico 2 and the kit's Pico H don't. `info` at the shell says which build of the shell you have, and the `W` build is the one with Wi-Fi.

The Pico's radio uses the older 2.4 GHz band only. Most home routers offer both 2.4 and 5 GHz under the same name, and the PicoCalc simply uses the 2.4 GHz one. A network that's 5 GHz only, such as some phones' hotspots, can't be joined: on an iPhone, turn on **Maximize Compatibility** in the hotspot's settings, which switches it to 2.4 GHz.

## Telling the PicoCalc your network

Your network's name and password go in one file, `/ntp/ntp.cfg`. It's in a folder called `ntp` because setting the clock was its first job; now every program that uses Wi-Fi reads it from there, so you only ever write it once.

1. At the shell, make the folder (the `-p` means no complaint if it's there already):

   ```
   mkdir -p /ntp
   ```
2. Open the file in vi:

   ```
   vi /ntp/ntp.cfg
   ```
3. Press **i**, and type two lines, with your own network's name and password:

   ```
   ssid     = YourNetwork
   password = "your password"
   ```
4. Press **Esc**, then type `:wq` and press **Enter**.

`ssid` is the network's name, exactly as your phone shows it, capitals and all. Put the password in double quotes: then any character in it is safe, even a `#`, which the file otherwise takes as the start of a note. An open network with no password needs only the `ssid` line.

> **The other settings.** Three more lines are allowed, each optional:
>
> ```
> server   = pool.ntp.org   # where the time comes from; this is the default
> country  = US             # your country's two letters, for Wi-Fi's rules
> timeout  = 20             # seconds to join and get the time, 5 to 60
> ```
>
> `country` lets the radio use the channels your country allows; without it, the Pico keeps to the channels allowed everywhere, which almost always works. The password is kept on the card as you typed it, so anyone with the card can read it.
>
> `ntp` takes its name from NTP, the Network Time Protocol, which computers have used to set their clocks over the internet since 1985; [ntp.org](https://www.ntp.org/) is its home. The default server, `pool.ntp.org`, is a worldwide pool of time servers run by volunteers.

## Setting the clock from the network

At the shell, type:

```
ntp
```

The screen shows the PicoCalc joining your network and asking a time server for the time, then comes back to the shell. Type `date` to see the result.

> **What `ntp` shows.** It's on the screen for only a second and a half, three when something went wrong, so here it is to read at leisure. The name, addresses and times will be yours:
>
> ```
> ntp: setting the clock (Esc stops)
> 
> Reading /ntp/ntp.cfg
> Joining YourNetwork
>   Joined, as 192.168.1.23
> Looking up pool.ntp.org
> Asking 162.159.200.1
>   Sat Dec 12 23:58:04 UTC 2026
>   to within 12 ms
> 
> NTP set the clock, in 3412 ms.
> Back to the shell.
> ```
>
> When something goes wrong, the list stops where it went wrong, and the line after the blank one says why, in the words of the table at the end of this chapter: `the network refused the password, in 8125 ms.`, say.

`ntp` does its work once each time the PicoCalc is switched on. After that, typing `ntp` again just says whether it worked, so it's safe to have in `/etc/profile`, where chapter 7 put it: the shell runs that file each time it starts, including each time it comes back from a program, and `ntp` doesn't go to the network every time. To make it try again, type `ntp -f`.

Programs that use Wi-Fi set the clock too, as they start: calcftp does, for one. The time they set stays set for the shell.

## Setting it by hand

Without Wi-Fi, set the clock with `date`, giving the month, day, hour and minute, two digits each, and the year if you like:

```
date 1214093026
```

That's 14 December, 09:30, 2026. Use the 24-hour clock: 2:30 in the afternoon is `1430`. The time you give is your local time, by the time zone below.

## Your time zone

The PicoCalc keeps its clock in UTC (Coordinated Universal Time), the world's standard time, and shows it in your time zone if you tell it which. That's the `TZ` line in `/etc/profile`, from chapter 7:

```
export TZ=PST8PDT
```

| Where | `TZ` |
| --- | --- |
| US Pacific | `PST8PDT` |
| US Mountain | `MST7MDT` |
| US Central | `CST6CDT` |
| US Eastern | `EST5EDT` |
| Britain | `GMT0BST,M3.5.0/1,M10.5.0` |
| Central Europe | `CET-1CEST,M3.5.0,M10.5.0/3` |
| Eastern Australia | `AEST-10AEDT,M10.1.0,M4.1.0/3` |

Without a `TZ` line, the PicoCalc shows UTC. Names of places, such as `America/Los_Angeles`, aren't understood, and give UTC too.

> **Reading a `TZ` line.** `PST8PDT` says: standard time is called PST and is 8 hours behind UTC; summer time is called PDT. With no dates after it, the United States' rules for summer time are used. In `GMT0BST,M3.5.0/1,M10.5.0`, the dates say when summer time starts and ends: `M3.5.0/1` is month 3, week 5 (the last), day 0 (Sunday), at 01:00. Arizona, with no summer time, is just `MST7`.

## Keeping the time

The clock keeps going while programs run and through a `reboot`, but switching the PicoCalc off loses it. Then `ntp` in `/etc/profile` sets it again the next time you switch on, if there's Wi-Fi about.

To keep the time with the power off, fit a clock chip: a DS3231 module, a few dollars, on the side connector. Chapter 27 shows how. It takes two of the connector's pins, GP4 and GP5, and answers on them at address 0x68. Another module that talks the same way (I²C) can share those two pins, as long as it answers at a different address; anything that uses GP4 or GP5 another way, such as a serial device, can't be fitted alongside it. With one fitted, the shell reads the time from it at power-on and writes the network's time to it, so a PicoCalc away from Wi-Fi still knows the time. The chip drifts a few seconds a month; `ntp -f` now and then puts it right.

With a clock chip, change the `ntp` line in `/etc/profile` so the network is used only when the chip has lost the time:

```
date > /dev/null || ntp || echo set the clock: date mmddHHMM
```

## When it doesn't work

`ntp` says what went wrong. The usual messages:

| `ntp` says | Means |
| --- | --- |
| `no /ntp/ntp.cfg` | the file isn't there, or is somewhere else: check its name and folder |
| `a mistake in /ntp/ntp.cfg` | `ntp -f` shows which line, and what's wrong with it |
| `no Wi-Fi on this board` | the shell's W build on a Pico without Wi-Fi |
| `the network was not joined` | no network of that name in reach, or it's 5 GHz only, or the router is still holding the connection from before you switched off: wait a minute and try `ntp -f` |
| `the network refused the password` | check the password, capitals and all |
| `the network gave no address` | it joined, but the router didn't answer in time; try `ntp -f` |
| `the server was not found` or `no time from the server` | the internet didn't answer in time; try `ntp -f`, or another `server` |

## Going further

- Chapter 7: `/etc/profile`, where the `TZ` and `ntp` lines live.
- Chapter 9: FTP, which uses the same Wi-Fi settings.
- Chapter 27: fitting a DS3231 clock chip.
- The shell's user guide, under `ntp` and `date`, for every detail.

*From the shell's user guide for version 1.3 (November 2026), and the change notes of 1.3.1 (18 December 2026); 1.3.1's `ntp -f` straight after switching back on, checked by Chris on a PicoCalc, 18 December 2026. The iPhone setting is Apple's name for it as of December 2026.*
