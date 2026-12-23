# Chapter 26: Repairs

*Draft, 14 December 2026.*

**Summary.** Two parts of the PicoCalc are worth replacing yourself: the screen, which cracks if it's pressed, and the Pico, which you may want to upgrade (chapter 25). Both jobs are chapter 1's assembly in reverse and then forwards again. This chapter adds what chapter 1 doesn't: telling a broken screen from a software fault, taking the screen out, swapping the Pico, and fitting a Pimoroni Pico Plus 2 W, which comes without its pins and with a USB socket the case's hole doesn't fit. Two smaller repairs follow: a loose power button and a broken screw post.

## Before you start

- **Switch off and take the batteries out** (Appendix F).
- **Chapter 1's tools:** the hex key, a toothpick or plastic spudger for the screen connector's latch, and tape for the screen.
- **Work face down on something soft and clean.** The screen lies under the mainboard, so pressing on the board presses on the glass.
- **Take a photo of each stage before you undo it.** It's the easiest way to put things back as they were. Even professionals do this.

## Is it really the screen?

Lines, stripes or snow on the screen don't always mean a broken screen. Before you order a new one:

1. **Try another program, and ClockworkPi's own card** (chapter 5). If one program shows lines and another doesn't, the fault is in that program. If ClockworkPi's own menu shows them too, it's the hardware.
2. **Reseat the ribbon cable** (below). A cable not pushed fully home gives lines as well.
3. **A dark screen, with the green light on, just after installing something through USB** is more often the cable than the screen. A charge-only cable means the install never happened (Appendix B).

If the lines stay through all three, the screen or its ribbon is damaged, and the cure is a new screen.

## The ribbon connector

The screen's ribbon cable plugs into the mainboard's connector marked SCREEN. On the version 2.0 mainboard, its latch is a dark bar hinged at its base: lift it with the toothpick and it flips up and back (chapter 1, step 9). Then the cable slides straight out. To refit it, slide the cable fully in and press the latch down until it snaps shut.

Not every connector opens the same way. If the latch won't lift, it may be the kind that slides out along the line of the cable instead: ease both ends of it outwards with a fingernail. Either kind breaks if it's forced.

## Replacing the screen

ClockworkPi sells spare screens. In September 2026 ours cost about $18 each, ordered from ClockworkPi by email, and took three weeks to come from China. They're cheap enough to buy two.

1. Take the six screws out of the back shell with the hex key, and lift the shell off.
2. Release the ribbon cable from its connector (above).
3. Lift the mainboard out of the front shell, and draw the ribbon cable back through its slot in the board.
4. Peel off the tape and lift the old screen out of its frame.
5. Fit the new one as in chapter 1, steps 3 and 4: film off, face down in the frame, the ribbon cable at the keyboard end, and a strip of tape across each side edge.
6. Put the board back as in chapter 1, steps 7 to 11: the cable through the slot, the board over its screw posts, the cable into its connector, and the back shell on. Do the screws up snug, not tight.
7. Put the batteries in and switch on before you fit the battery cover, so you can check the screen first.

## Swapping the Pico

The Pico sits in a socket on the mainboard, and comes out on the table, not in the case: pressing on the board in the case presses on the screen.

1. Take the back shell off and the mainboard out, as for the screen (steps 1 to 3 above).
2. Rock the old Pico out a little at a time, from end to end. Levering one end up can tear the socket off the board or bend the pins. An inexpensive chip puller does it more evenly.
3. Line the new Pico's pins up with the socket, its USB socket at the same end as the board's other sockets, check none is bent, and press evenly until it sits flat. New boards sometimes come with their two rows of pins splayed slightly outwards; squeeze the rows gently towards each other until the pins point straight down.
4. Put everything back (step 6 above).
5. A new Pico has nothing on it yet. Install the loader through its USB socket (chapter 4), and the shell comes from the card as before.

## Fitting a Pimoroni Pico Plus 2 W

The Pico Plus 2 W needs two things the Picos don't: pins soldered on, and room for its USB-C plug.

**Soldering the pins.** It comes without pins, so you'll need two 20-pin header strips. Most 40-pin headers are made to snap into two. A breadboard holds them straight while you solder: push the strips into it, long ends down, as far apart as the board's two rows of holes, and lay the board on top so the short ends come up through its holes. Then solder each pin to its pad. The breadboard keeps every pin square to the board, which is what the PicoCalc's socket needs.

![The board and its pins on the breadboard](../images/ch26/pins-before.jpg)

*The Pico Plus 2 W and its two header strips, before.*

![The board seated on its pins](../images/ch26/pins-ready.jpg)

*The strips pushed into the breadboard and the board laid on them, ready to solder.*

**Widening the USB hole.** The case has a hole for the Pico's micro-USB socket, and a USB-C plug is wider and taller. Our hole was opened up with a Dremel grinding stone, turned by hand rather than in the tool, a little at a time, trying the plug after each pass. Do it with the back shell off the PicoCalc, and wash or blow the dust out before it goes back on.

![The grinding stone by the case's USB hole](../images/ch26/usb-stone.jpg)

*The grinding stone, and the hole it opened up.*

![The widened hole](../images/ch26/usb-hole.jpg)

*The hole, wide and tall enough for a USB-C plug.*

You can skip the hole altogether, at one cost. The Pico's USB socket is used twice: to install the loader (chapter 4), and by the shell's `usbdisk`, which lets a computer use the card as a USB drive (chapter 9). Install the loader before the back shell goes on, and move files with the card in a card reader instead of `usbdisk`. The shell, its programs and their updates all come on the card.

## The power button

The power button is a small switch on the board's top edge. Its front pads only hold it in place; its electrical joints are small pads behind it, and a hard press or a drop can lift it off the board. It's a soldering job, a small one:

1. Take the back shell off and the mainboard out (steps 1 to 3 under *Replacing the screen*).
2. Use a chisel or knife tip on the iron, not a fine conical one: a fine tip doesn't carry enough heat. Put plenty of flux on the joints.
3. Hold the switch down in place and reheat each joint, adding a little leaded solder (60/40 or 63/37). The board's solder is lead-free, and mixing in leaded solder makes it melt and flow more easily. Clear any bridge between pads with solder wick. A good joint is shiny, not dull or cracked.
4. Brace the switch with a dab of hot glue behind it, and keep the glue well away from the screen.

The glue is worth adding before anything goes wrong.

## A broken screw post

The back shell's screws go into brass threaded inserts, set in plastic posts. A screw done up too tight, or forced into a post that's slightly too small, cracks the post and the insert comes loose.

- **Ask ClockworkPi first.** Write to help@clockworkpi.com. At least one owner was sent a replacement shell free, paying only the postage.
- **If the broken pieces still fit together,** glue them with an adhesive made for plastics, let it cure fully, and set the insert back in.
- **If they don't,** plug the insert's thread with wax or Blu Tack, so nothing gets in it, and glue it in place with superglue. Then build the post up round it with an epoxy putty for plastics, such as JB Weld PlasticWeld. Clear the thread with a pin once it's set.

Prevention is the screws in chapter 1: snug, not tight.

## The front glass

The glass over the screen is a separate pane, stuck on, and can be replaced on its own. tabemann did it to get rid of two small scratches:

1. Ask ClockworkPi for a new pane (help@clockworkpi.com). His came for the cost of postage, $8, and took 19 days.
2. Lift the old glass off with a strong suction cup from a hardware store, one rated for about 5 pounds. Press it on, then pull firmly and steadily, straight away from the screen, at one edge. It takes more force than you'd expect; his came off in one piece, with no harm done.
3. Unwrap the new glass touching only its edges, lay it in place the right way round, and press it down through a piece of its own protective film, not with your fingers.
4. Wipe it with a clean, soft cloth.

His forum thread, [Glass replacement on the PicoCalc](https://forum.clockworkpi.com/t/glass-replacement-on-the-picocalc/18648), has the details.

## The power chip, after reversed batteries

Putting a cell in backwards can kill the AXP2101, the chip that charges the batteries and switches the power. A new AXP2101 from an ordinary supplier isn't quite the same part: the PicoCalc's comes with its own settings built in, and with a plain one the voltages come out wrong, the power button may not switch off, and the screen may stay dark. cathiele posted the full settings of a stock PicoCalc's chip in the forum thread [AXP2101 PMU eFuse configuration after replacement](https://forum.clockworkpi.com/t/axp2101-pmu-efuse-configuration-after-replacement-help-needed/21627), and Dawid\_Rychter used them, with JackCarterSmith's rewritten keyboard firmware, to get his PicoCalc working again. It's a job for someone who can solder a tiny chip and build firmware; cathiele himself, in the end, fitted a replacement mainboard. Prevention is easier: check each cell's + end before it goes in (chapter 1).

## Going further

- Chapter 1: the assembly steps this chapter refers to.
- Chapter 4: installing the loader on a new Pico.
- Chapter 25: choosing the board.
- Appendix B: troubleshooting, including charge-only cables. Appendix F: the batteries.

*From Chris Torkildson's screen replacement on his first PicoCalc (September and October 2026), and the Pico Plus 2 W fitted to his second (November and December 2026); the power button and screw posts from the forum's "Be careful with your power buttons" and "Broken screw thread" threads (arbitar, pelrun, maple, Codiator, Questarian, Katie, sweacco and cjstoddard).*
