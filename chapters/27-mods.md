# Chapter 27: Mods

*Draft, 15 December 2026.*

**Summary.** Owners add hardware to the PicoCalc, and the forum is full of what they've done. This chapter covers the one most people want, a clock chip that keeps the time with the power off, fitted two ways, then takes a short tour of the bigger mods, with links. Chapter 26 covers the soldering, and Appendix G the pins.

## Before you start

- **It's at your own risk.** None of this is ClockworkPi's, and a slip with a soldering iron can cost a Pico or a mainboard.
- **Mind the power.** The mainboard's power switch is good for about 2 A, and the PicoCalc itself uses part of that. A clock chip draws next to nothing, but don't hang a string of modules off the 3.3 V supply.
- **Switch off and take the batteries out** before you open the case (chapter 26).

## A clock chip: the DS3231

The shell's clock stops when you switch off (chapter 10). A DS3231 module, a few dollars, keeps the time on its own coin cell, and drifts only a few seconds a month. The chip answers at address 0x68 on the I²C bus. Many modules also carry a small memory chip at 0x57, which does no harm.

One thing to check before you buy: some cheap modules charge their coin cell, and expect a rechargeable LIR2032 in it. With an ordinary CR2032, the charging has to be disabled; the seller's notes or the forum will say how for that module. Adafruit's DS3231 board doesn't charge its cell, and has Stemma QT sockets, so it plugs in with a ready-made cable.

There are two places to fit it, and which one suits you depends on what reads it.

### On the side connector: for the shell

Blair's shell looks for the chip on the side connector's GP4 and GP5. With one fitted, it reads the time at power-on, and writes the network's time back whenever `ntp` sets it, so a PicoCalc away from Wi-Fi still knows the time (chapter 10).

| DS3231 module | Side connector |
| --- | --- |
| VCC | 3V3 |
| GND | GND |
| SDA | GP4 |
| SCL | GP5 |

Appendix G shows the side connector's pins. Stick the module down with a piece of double-sided foam tape, where it doesn't press on the board or the screen.

The catch is that GP4 and GP5 have other jobs. They're calcterm's second serial port (chapter 13), so the clock and a serial cable on those pins can't share. And they're two of the six pins the mainboard's PSRAM uses (Appendix G), so a program that uses the PSRAM drives them too. The shell itself doesn't use the PSRAM.

### Inside the case, on the keyboard's bus: for PicoMite

The keyboard chip talks to the Pico on GP6 and GP7, and a DS3231 can share that bus: each chip answers at its own address, and owners who've done it report no conflict with the keyboard. This is where PicoMite looks for a clock. Blair's shell, as of version 1.3, doesn't.

Solder four wires to the Pico's own pins rather than to the mainboard, so that a slip costs a Pico, not a board:

| DS3231 module | Pico pin |
| --- | --- |
| SDA | GP6 (pin 9) |
| SCL | GP7 (pin 10) |
| VCC | 3V3 (pin 36) |
| GND | GND (pin 38) |

Owners have tucked the module under the battery holder, or under the Pico itself, with double-sided foam tape. In PicoMite, `OPTION RTC AUTO ENABLE` reads it at every power-on; then set the time once.

If the clock starts gaining minutes a day, change the coin cell: a weak one did exactly that for one owner.

## Small mods

- **Feet.** The back shell has shallow round recesses for feet, left empty. Fill them and the PicoCalc stops sliding about on a desk: 787Geoff cut circles of sticky-backed neoprene with a leather punch, and rlauzon stuck on ordinary rubber bumpers ([Pico calc rubber feet!](https://forum.clockworkpi.com/t/pico-calc-rubber-feet/18723)).
- **Speaker holes.** The case has no holes for the speakers, which muffles them. 7alken drilled 2 mm holes at the centre of each speaker's mounting and says it sounds far better; to hide them, he suggests putting them inside the O's of the logo ([Weird sound, drilled 2mm holes](https://forum.clockworkpi.com/t/weird-sound-drilled-2mm-holes/21533)). Take the case apart first, and drill away from the electronics.
- **A pocket cover.** philosiraptor's printed screen cover, [pico-calc-cover](https://github.com/philosiraptor/pico-calc-cover), protects the screen in a pocket or a bag; centerorbit added versions without the logo and with a window. Owners have printed it in PLA and PETG, and the rails may need a little trimming to fit.
- **PicoPac**, a snap-on back by u710 on [Thingiverse](https://www.thingiverse.com/thing:7105099) that holds one or two breadboards for experiments with the side connector, and adds a grip. It needs no changes to the case.
- **A bottom plate for other boards.** n602\_na's printed bottom plate, on [Thingiverse](https://www.thingiverse.com/thing:6998636), makes room for a board bigger than a Pico, such as a Luckfox Lyra (chapter 25). It comes with its own stand, as the kit's no longer fits.

## Bigger mods

A short tour, for the ambitious. Each has a forum thread or a project page with the details.

- **A Raspberry Pi Zero 2 W instead of the Pico.** An adapter board in the Pico socket turns the PicoCalc into a small Linux computer running Raspberry Pi OS. wasdwasd0105 published the wiring and the driver, and michael\_mayer a circuit board anyone can order from JLCPCB or PCBWay. The screen, keyboard and stereo sound work; the card slot doesn't, and a 5 V boost module helps when the batteries run low. The forum's [Raspberry Pi Zero 2 On PicoCalc](https://forum.clockworkpi.com/t/raspberry-pi-zero-2-on-picocalc/17946) thread has it all.
- **A Luckfox Lyra**, another way to Linux, without an adapter (chapter 18).
- **A back with a USB port.** Michael Mayer's [printed back panel](https://www.printables.com/model/1260284-picocalc-back-panel-with-usb-port-and-back-access) on Printables has a large opening panel, a hole for a USB port (made for the Lyra) and a holder for a LoRa aerial. It takes M3 heat-set inserts (chapter 26).
- **LoRa radio,** for messages over a few kilometres without a network. Owners are still working out the best module and how to fit it: the forum's [PicoCalc LoRa Texting Handheld Project](https://forum.clockworkpi.com/t/picocalc-lora-texting-handheld-project-like-the-lilygo-t-deck/16721) thread.
- **A desktop PicoCalc.** Giovanni Pozzobon's [Picocalc-Desktop](https://github.com/giovannipozzobon/Picocalc-Desktop) copies the screen, as it's drawn, to a Sipeed Tang Nano 20K FPGA board, which shows it twice the size on an HDMI monitor. A Bluetooth keyboard and mouse work through a Pico 2 W, paired with btpair (chapter 11). It runs its own build of the shell, and programs with their own display code, emulators among them, don't show on the monitor. For now the link is loose wires from the J703 header, with five 47-ohm resistors, and it uses GP4 and GP5, so it can't be combined with the DS3231 above. Version 1.0.0, November 2026; the forum's [PicoCalc Desktop](https://forum.clockworkpi.com/t/picocalc-desktop-picocalc-on-hdmi-with-a-tang-nano-20k/23671) thread follows it.
- **A debugging port on the side.** To use a Raspberry Pi Debug Probe without opening the case, Blair Leduc reused the side connector's USB\_DP and USB\_DM holes, next to GND: he cut those two pins of the connector, which a blob of solder undoes, and wired the holes to the Pico's SWD pins. pelrun adds that the two pads under them are still wired to the keyboard chip, so the cut pins mustn't touch the board: put a strip of Kapton tape under them. The forum's [Adding a SWD interface to the GPIO port](https://forum.clockworkpi.com/t/adding-a-swd-interface-to-the-gpio-port/18507) thread has photos.
- **A MIDI synthesizer.** sweacco played MIDI files from PicoMite through a small synthesizer board, Kinoshita Laboratory's MIDI-guy with a SAM2695 chip, sending MIDI at 31,250 bits a second on the side connector's GP28 as a software serial port. The forum's [Connecting picocalc to MIDI Synthesizer Module](https://forum.clockworkpi.com/t/connecting-picocalc-to-midi-synthesizer-module/19992) thread follows it.

## Going further

- Chapter 10: the shell's clock, and setting it from the network.
- Chapter 13: calcterm's serial port on GP4 and GP5.
- Chapter 26: soldering, and opening the case.
- Appendix G: every pin, and what uses it.
- The forum's [RTC inside the case](https://forum.clockworkpi.com/t/rtc-inside-the-case/16484) thread, for the inside fitting in detail.

*From Blair Leduc's design notes for the shell's clock (October 2026), and the forum's "RTC inside the case" thread (posts 71 to 101: foobler, Questarian, jamjar, Antonio, PilotPirx, rockotiger, DigitalDreams, genHatton), "Raspberry Pi Zero 2 On PicoCalc" and "PicoCalc LoRa Texting Handheld Project" threads, December 2026. Checked in PicoCalcEmu 2.25.2, whose virtual DS3231 sits on GP4 and GP5: shell 1.3 finds it at power-on and reports a new chip's lost time. Not tested for this book: that the time survives a power-off, in the emulator's windowed version or on a real PicoCalc.*
