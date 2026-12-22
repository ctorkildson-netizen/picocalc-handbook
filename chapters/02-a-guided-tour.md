# Chapter 2: A guided tour

*Draft, 10 December 2026.*

**Summary.** Five minutes with the PicoCalc before you switch it on: what each part is, which hole is which, and which small computer sits inside it. You don't need any of it to type your first line of BASIC (chapter 3), but every later chapter assumes it, and the last section decides which of the book's programs you can run.

The PicoCalc is 170 by 100 mm (6.7 by 3.9 inches), about the size of a large calculator, and it's really two computers in one case: a Raspberry Pi Pico that runs your programs, and a second, smaller chip on the mainboard, the keyboard chip, that looks after the keys, the batteries and the lights. Appendix G explains how they share the work.

## The front

- **The screen** is a 4-inch (10 cm) IPS panel, 320 by 320 pixels, square, under a tempered glass cover. That's 40 columns of ordinary text, or 64 or 80 in the small fonts some programs offer. The glass protects it from scratches but not from pressure: a knock on the corner of the case or a heavy hand in a backpack is how screens break (chapter 1), and chapter 26 covers replacing one.
- **The keyboard** has 67 keys and a backlight: press **Alt+Space** (hold Alt, tap Space, let go; this book writes every key combination that way) to step it through eight levels, from off to brightest and round again. The keyboard chip handles it, so it works in every program, and it keeps the level when you switch off. The numbers have a row of their own; the symbols are the small coloured marks on the keys, reached with Shift. The four arrows sit in the round pad at the top left, and F1 to F5 along the top row, just under the screen, with Shift giving F6 to F10. Appendix A lists every key and what each program uses it for.
- **The green light** at the top right of the screen belongs to the keyboard chip, not the Pico. It's on whenever the PicoCalc has power, even when the Pico is doing nothing, so it tells you the batteries are alive, not that a program is running. It also shows charging: it turns yellow while the batteries charge, and what it does once they're full depends on the keyboard firmware (chapter 1). Alt+B blinks it to show how charged they are. Appendix F has more on charging.
- **ON/OFF** is printed on the bezel next to the power button, which is on the top edge (next section).

![The PicoCalc from the front, switched on](../images/ch02/front.jpg)

*The front: screen above, keyboard below. The arrow pad is at the top left of the keyboard, F1 to F5 beside it, and the green light and ON/OFF at the top right of the screen. On the screen is the boot menu from the card that comes with the kit: each line is a program on the card, picked with the arrows and Enter. Chapter 4 replaces it with the shell.*

## The edges

Along the top edge, above the screen, from right to left as you hold it (left to right in the photo below, which looks at the edge from beyond it):

1. **The power button,** under the ON/OFF on the bezel. Press and hold it for about a second to switch on. To switch off, press and hold it until the screen goes dark.
2. **The USB-C port, on top.** It charges the batteries, and it's also a serial port: a small chip (a CH340) passes text between a PC and the Pico. Programs like calcterm can use it as a serial line, and some firmware prints messages there.
3. **The Pico's own micro-USB port,** just below the USB-C one (a USB-C socket, if your Pico is a Pico Plus 2 W). This is the Pico's USB, not the PicoCalc's: it's what your PC sees as the RP2350 (or RPI-RP2) drive in BOOTSEL (chapter 4), and what the shell's `usbdisk` uses to show the card as a USB drive (chapter 9). It doesn't charge the batteries.
4. **The headphone socket,** a 3.5 mm jack. Plugging in headphones cuts the speakers.

![The top edge, seen from beyond it](../images/ch02/top-edge.jpg)

*The top edge, photographed from beyond it: the power button, the USB-C port with the Pico's micro-USB below it, and the headphone socket, in the order of the list.*

Down the long edges, near the top:

- On the left, **the volume wheel** at the corner, and beside it **the expansion header**, a row of holes giving a few of the Pico's pins for add-ons (Appendix G lists them).
- On the right, **the SD card slot**. The card is the PicoCalc's disk: the shell, your programs and everything you keep live there (chapter 5).

Near the bottom of each long edge there's also a narrow slot that ClockworkPi doesn't explain. Some owners think it's meant for a slide-on cover, like some calculators have, and one has 3D-printed a cover to fit.

![The left edge](../images/ch02/left-side.jpg)

*The left edge, with the top of the PicoCalc on the left: the volume wheel at the corner, the expansion header's row of holes beside it, and one of the unexplained slots near the far end.*

![The right edge](../images/ch02/right-side.jpg)

*The right edge, with the top on the right: the SD card slot near that end, and the other unexplained slot near the keyboard end.*

> **The two USB ports, in one line.** USB-C to charge and for serial text; micro-USB for the Pico itself: installing firmware, and the card as a drive. When a chapter says "plug in USB", it names which.

## The back

- **The battery bay** sits under the removable cover at the bottom end of the back, and takes two 18650 lithium cells, which don't come in the box. The mainboard charges them from the USB-C port and looks after them, but it can only be as safe as the cells you put in: buy a matched pair from a known maker, and check the length, since ClockworkPi's holder takes cells 65 to 69 mm long (about 2.6 to 2.7 inches) and some protected cells are longer. Chapter 1 covers fitting them, and Appendix F the rest.
- **The speakers** are two small ones inside the case. They're driven by pulse-width modulation (PWM) straight from the Pico, so they're fine for beeps, games and speech, and thin for music; headphones sound better (chapter 16).
- **The BOOTSEL button.** The Pico sits under the vents at the top end of the back, and you can see it through the smoky case. Its BOOTSEL button is near the end by the top edge, and you reach it through the vents. You'll need it rarely, mainly to install the loader the first time (chapter 4), and you press it with something thin and blunt: a wooden toothpick or a plastic stylus, nothing sharp or metal that could scratch the board if it slips. Appendix B has more on finding it by feel.

![The back of the PicoCalc](../images/ch02/back.jpg)

*The back, with the top edge at the top: the vents, with the Pico showing through them, and the battery cover below. The BOOTSEL button is under the vents, at the Pico's end by the top edge.*

> **Never by the screen.** Pick the PicoCalc up by its sides, and don't press on the glass to hold it still while you push the BOOTSEL button: the screen is the part that breaks.

## Inside: which Pico you have

The PicoCalc's brain is a Raspberry Pi Pico, plugged into the mainboard, and it's the one part you can swap. The standard kit comes with a Pico H, but the mainboard takes several kinds, and which one you have decides what you can run.

| Pico | Chip | Wi-Fi and Bluetooth | Runs the shell and this book's programs |
| --- | --- | --- | --- |
| Pico H (in the kit) | RP2040 | No | No |
| Pico WH | RP2040 | Yes | No |
| Pico 2 | RP2350 | No | Yes, except anything that needs a network |
| Pico 2 W | RP2350 | Yes | Yes |
| Pimoroni Pico Plus 2 W | RP2350, with 8 MB of PSRAM on the board | Yes | Yes |

**Why it matters.** A program is built for one chip, and a program for the RP2040 won't run on the RP2350 or the other way round, so every release says which it's for. The shell this book builds on (*Where we stand*) runs only on the RP2350. PicoMite (MMBasic) and much other firmware come in both kinds. And only a W has the radio, so anything that uses it (telnet, SSH, FTP, network time, Bluetooth keyboards) needs a Pico 2 W.

**How to tell which you have.** Look at the Pico with the back off (chapter 1 shows how). The big square chip in the middle has its name printed on it: RP2040 or RP2350. A W also has a small silver metal can at the end away from the USB socket: that's the radio.

![Three Pico boards side by side](../images/ch02/picos.jpg)

*Three boards that fit: from left, a Pico H (RP2040, the one in the kit), a Pico 2 W (RP2350, with Wi-Fi), and Pimoroni's Pico Plus 2 W (RP2350, with extra PSRAM).*

If yours is a Pico H and you want to do what this book describes, a Pico 2 W is a straight swap, and one of the cheapest upgrades you'll ever make (Raspberry Pi's price is $7 as of December 2026). Chapter 25 compares the boards, including Pimoroni's Pico Plus 2 W with extra memory, and chapter 26 shows the swap. The Pico Plus 2 W has a USB-C socket where the others have micro-USB, and a USB-C plug won't go through the case's micro-USB hole until you widen it slightly; chapter 26 shows how, or how to do without.

> **One more chip worth knowing.** The mainboard also carries 8 MB of PSRAM, extra memory that programs can use for storage like a disk whichever Pico you use. Appendix G explains how it differs from the PSRAM some Pico boards have on board.

> **Two ways to count a megabyte.** Memory comes in powers of two, so to a computer a kilobyte is 1,024 bytes, a megabyte 1,024 kilobytes, and so on up. Makers of cards and disks count in thousands, as the metric system does: their gigabyte is 1,000,000,000 bytes. Both are called the same thing, and the gap grows with each step: 2% at a kilobyte, 5% at a megabyte, 7% at a gigabyte, and 10% at a terabyte. That's why a 64 GB card shows as 59G on the PicoCalc, and a 2 TB disk as 1.8 TB on a PC: nothing is missing, it's counted differently. The binary units have proper names, KiB, MiB, GiB and TiB, from a 1998 standard; few programs use them, and the PicoCalc's don't. This book writes sizes as you'll see them on the label or the screen, and says which kind it means when it matters. The 8 MB of PSRAM above is the binary kind, as memory always is.

## Going further

- Chapter 3: switch on and type your first line of BASIC.
- Chapter 4: install the shell and the loader (needs a Pico 2 or Pico 2 W).
- Appendix E: the full specifications. Appendix G: how the parts work together.

*Photos: Chris Torkildson's second PicoCalc, mainboard v2.0, assembled 3 December 2026. Specifications from [ClockworkPi's PicoCalc page](https://www.clockworkpi.com/picocalc) and [CNX Software's launch report](https://www.cnx-software.com/2025/03/14/picocalc-kit-raspberry-pi-pico-handheld-terminal-backlit-stm32-qwerty-keyboard/).*

*Checked on a PicoCalc with mainboard v2.0 and a Pico 2 W, December 2026.*
