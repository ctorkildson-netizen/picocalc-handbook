# Appendix E: Specifications

*Draft, 15 December 2026.*

**Summary.** The PicoCalc's numbers, each with its fine print: what it means when you use the machine. Where a number is ours, worked out from the hardware's own clock speeds or measured, the table says so.

## The PicoCalc

The mainboard is version 2.0, as in every chapter of this book.

| Part | Specification | In practice |
| --- | --- | --- |
| Screen | 4-inch IPS, 320 × 320 pixels, under tempered glass; drawn in 16-bit colour (65,536 colours) over an SPI link | A full screen is 200 KB. At 25 MHz, the link's usual speed, sending it takes about 66 ms, so a program that redraws the whole screen manages about 15 times a second at most. Programs that redraw only what changed feel much quicker. In an 8 × 8 font, the screen holds 40 lines of 40 characters. |
| Keyboard | 67 keys, QWERTY, backlit. Run by a chip of its own, an STM32-class CKS32F103, which the Pico asks for keys over I²C at 10 kHz | Fast enough for typing at any speed. The keyboard chip also looks after the backlights, the batteries and the power button, so they work whatever the Pico is doing (chapter 6, Appendix G). |
| Memory | 8 MB of PSRAM on the mainboard (an ESP-PSRAM64H), reached through the Pico's programmable I/O | Read a few bytes at a time, like a disk: good for storage, too slow to run programs from. Its pins are shared with the side header (Appendix G). |
| Storage | An SD card slot, on an SPI link; the kit's card is 32 GB, with ClockworkPi's BASIC firmware on it | Cards up to 2 TB, formatted FAT32 (chapter 5). At the link's usual 25 MHz, a card delivers about 3 MB a second at most, whatever its own rating: a 1 MB file takes a third of a second at best. |
| Sound | Two small speakers and a 3.5 mm headphone socket, driven by PWM from two of the Pico's pins | Fine for beeps, chiptunes and speech; music sounds best through headphones, in stereo (chapter 16). |
| Power | One or two 18650 cells, 65–69 mm long, not included. Charging is built in, through the USB-C port | One cell runs it; two last twice as long. Left switched on, it runs flat in about a day; switched off, it uses almost nothing (chapter 1, Appendix F). |
| Ports | USB-C, for charging and a serial port (a CH340 chip); the Pico's own USB socket; the headphone socket; an 8-pin side header with 3V3, GND, GP2–GP5, GP21 and GP28 | Only the USB-C port on the top edge charges. Of the side header's pins, all but GP28 are shared with the PSRAM (Appendix G, chapter 27). |
| Case | ABS plastic, held by screws that take a 2.5 mm hex key, which comes in the kit. 170 × 100 × 25.5 mm, and 305 g with two cells in | Pocketable in a coat, not in jeans; about the weight of a paperback. Screws snug, not tight: overtightened, they strain the case and the screen (chapter 1). |
| Price | $89 from ClockworkPi's shop, with a Pico H, from September to December 2026 at least; it was $75 at launch in March 2025, and still in May 2025. Shipping to the US was $25 both times. Kits ship from Hong Kong; ClockworkPi estimates about 60 days' delivery (an order placed on 7 September 2026 shipped 46 days later, by USPS), and any import duties are the buyer's | A Pico 2 W, the board this book is written for, costs about $7 more (chapter 25). Spare screens are about $18 (chapter 26). |

## The Pico

The kit comes with a Pico H; this book is written for the Pico 2 W. Chapter 25 compares every board that fits.

|  | Pico H | Pico 2 W |
| --- | --- | --- |
| Chip | RP2040: two Arm Cortex-M0+ cores | RP2350: two Arm Cortex-M33 cores, and two RISC-V cores that nothing in this book uses |
| Rated speed | 133 MHz | 150 MHz |
| Working memory (SRAM) | 264 KB | 520 KB |
| Flash | 2 MB | 4 MB |
| Radio | None | Wi-Fi and Bluetooth (a CYW43439) |

The rated speed isn't a hard limit: programs can run the RP2350 faster, outside its datasheet. Blair Leduc's notes for his Doom port record it running at 300 MHz on a Pimoroni Pico Plus 2 W. That board has the same chip in a larger package, 16 MB of flash, and 8 MB of PSRAM of its own that works as ordinary memory (Appendix G).

The 520 KB is the number that matters most. It's what a program has to work in, and it's the limit Doom and the bigger emulators press against; the PicoCalc's own 8 MB of PSRAM can't stand in for it.

*From [ClockworkPi's PicoCalc page](https://www.clockworkpi.com/picocalc), Appendix G, chapter 1, and the hardware notes in Blair Leduc's [picocalc-doom](https://github.com/BlairLeduc/picocalc-doom) (the links' clock speeds); the kit's contents, price and shipping from ClockworkPi's shop listing; prices and shipping also from Chris's own two orders, in May 2025 and September 2026; the launch price from [Tom's Hardware](https://www.tomshardware.com/raspberry-pi/raspberry-pi-pico-powers-usd75-picocalc-portable-programming-handheld). The screen and card times are our arithmetic from those clock speeds, not measurements.*

*Size and weight measured on Chris’s PicoCalc, 16 December 2026.*
