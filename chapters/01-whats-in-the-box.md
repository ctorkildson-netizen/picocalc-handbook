# Chapter 1: What's in the box

*Draft, 11 December 2026.*

**Summary.** The PicoCalc comes as a kit, and putting it together takes about half an hour if you take your time, with nothing but the hex key in the box. This chapter follows ClockworkPi's instruction sheet step by step, with photos from a real build, and adds what the sheet leaves out: which batteries to buy, the first charge, and how not to break the screen. If yours is already assembled, read *Protecting the screen* and skip the rest.

## What's in the box

Lay the parts out on the table and check you have them all:

- **The front shell**, the case's front half, with the grid the keys sit in.
- **The display glass**, the printed cover that goes on the front last, in its protective film.
- **The keycaps**: one rubber mat with all 67 keys.
- **The screen**, with its ribbon cable.
- **Two speakers**, each smaller than a fingernail.
- **The mainboard**: the keyboard's switches on one side; the sockets, the card slot and the battery holder on the other.
- **A Raspberry Pi Pico H**, the computer itself, with its pins already soldered on.
- **The back shell** and its **battery cover**.
- **An SD card** with ClockworkPi's programs on it (32 GB in our kit).
- **A bag of screws** and **the hex key** that fits them, a 2.5 mm one. Any 2.5 mm hex key will do if it goes missing.
- **Tape for the screen**, easy to miss among the papers in the box. Look before you throw any out.

![The kit laid out](../images/ch01/kit.jpg)

*Everything in the kit but the back shell. Top row: the mainboard, keyboard side up, and the front shell with the keycaps and the display glass laid in it. Bottom row: the screen, the Pico H, the SD card, the two speakers, the screws and the hex key.*

What's not in the box: the two batteries. Buy them before you start (next section).

## Before you start

- **Two 18650 batteries.** Lithium cells of a standard size, sold for torches and vapes (Claude's note: a torch is a flashlight, not something for lighting dungeons). The PicoCalc runs on one, but two last twice as long, and two must match (the box below).
- **A soft, clear space.** A table with good light, and a cloth or mat to lay the front shell on, so the screen side never rests on anything hard. An antistatic mat, as shown, is a bonus; without one, touch something metal before you handle the boards.
- **Something thin and soft** for the screen connector's latch: a wooden toothpick or a plastic spudger. Never a screwdriver.
- **A magnifier** if close work is hard on your eyes. The screen's ribbon connector is small.
- **Tape for the screen.** It comes in the kit, tucked among the papers. If yours has gone missing, black electrical tape is what most owners use, and Kapton tape works too. The yellow in our photos is ordinary electrical tape in another colour.

> **Which 18650s.** Buy a matched pair: the same brand, model and capacity, bought together, and put in at the same charge. Samsung and Panasonic are the safe names; specialist torch and vape shops sell genuine cells, and cheap online listings often don't. Star ratings and "best seller" badges are no guide, since buyers can't see a cell's capacity: the two sets of fakes we tested for this book, labelled 9900 and 5000 mAh, both came from Amazon rated over four stars, and one was a best seller. Real cells hold 3000 to 3500 mAh, so distrust anything claiming 4000 or more. The holder takes cells up to 69 mm long. The PicoCalc has its own protection circuit, so unprotected cells are fine, and protected ones fit if they're within that length. Appendix F has the rest.

> **Upgrading the Pico? Do it now.** If you already have a Pico 2 W (chapter 2 explains why you'd want one), fit it at step 6 instead of the Pico H, and you won't have to open the case later. Buy a Pico 2 WH, which has its pins soldered on. A Pimoroni Pico Plus 2 W comes without them and needs soldering, and its USB-C plug needs the case's hole widened (chapter 26).

## Putting it together

ClockworkPi's assembly sheet letters its steps A to L. The steps here follow the same order, with the sheet's letter in brackets, so you can follow both.

### The front: speakers, screen and keys

1. Lay the front shell face down on the cloth, with the back of the shell towards you.
2. (A) Peel the backing off each speaker and press it into its pocket at the two top corners. Either speaker fits either pocket, either way round: their contacts are on both sides of the front. Keep the adhesive ring on: it seals the speaker to the case, and a speaker fitted without it sounds quieter.

![Speakers in the front shell](../images/ch01/speakers.jpg)

*The front shell from the inside, with both speakers in their pockets at the top corners.*

3. (B) Peel the protective film off the front of the screen, and lay it face down in its frame, with the ribbon cable at the keyboard end.
4. Tape the screen down with a strip across each side edge, as in the photo. Leave the middle clear.

![The screen taped in](../images/ch01/screen.jpg)

*The screen taped into its frame, ribbon cable at the bottom, towards the keyboard.*

5. (C) Lay the keycap mat in the keyboard grid, keys down, and press round it until every key sits in its hole.

![The keycap mat in place](../images/ch01/keycaps.jpg)

*The keycap mat in place below the screen.*

### The mainboard

6. (D) Push the Pico into the socket on the mainboard, with its USB socket at the same end as the board's other sockets. Line the pins up first and check none is bent, then press evenly until the Pico sits flat.

> **Why the Pico goes in now.** Do it with the board on the table. Once the board is in the case the screen is under it, and pressing on the board presses on the glass. If you ever take a Pico out, rock it out a little at a time from end to end: levering one end up can tear the socket off the board. You can also use an inexpensive chip puller tool.

![The Pico H on the mainboard](../images/ch01/pico.jpg)

*The Pico H in its socket. Its USB socket is at the top, by the board's other sockets.*

7. (E) Feed the screen's ribbon cable through the slot in the mainboard.
8. Lower the board into the front shell, keyboard side down, so it sits over all its screw posts.
9. (F) Connect the ribbon cable to the connector marked SCREEN:
   1. Lift the connector's latch, the dark bar across it. It's hinged at its base: lift it gently with the toothpick and it flips up and back. It breaks easily.
   2. Fold the cable over and slide it into the connector, square and all the way in: the white line on the cable should just show.
   3. Press the latch down until it snaps shut.
   4. Check that the cable runs straight into the connector, not at an angle.

![The screen connector](../images/ch01/connector.jpg)

*The empty screen connector (left), and the ribbon cable folded over towards it (right).*

10. (G) Slide the SD card into its slot until it stops. It fits only one way: label up with the PicoCalc face down as it is now, so label down when it's face up. If the card has a small lock slider on its side, slide it towards the contacts, or nothing you save will stick.

![The mainboard in the case](../images/ch01/board.jpg)

*The mainboard in the case: the card in its slot on the left, and the ribbon cable through its slot and into the connector.*

> **Updating the keyboard BIOS? Do it now.** The switch an update needs is under the back shell, so this is the easy moment, as the forum advises. If you want the latest BIOS (chapter 6 says how to tell and why), put the batteries in now (step 12), update it as chapter 6 describes from its step 3, then carry on with step 11. It's optional: the PicoCalc works without it, and you can still do it later with the back off.

### Closing up

11. (H) Check that the screen is still in its frame and the board still over its posts, then put the back shell on and fit its six screws with the hex key. Snug, not tight: an overtightened screw strains the case and the screen under it.
12. (I) Put the batteries in, matching the + and − marked in the holder. The flat end of each cell goes against the spring.

> **The right way round, every time.** A cell put in backwards destroys the PicoCalc's power chip, and replacing it takes a soldering iron and reprogramming. Check the marks before each cell goes in.

![The finished back](../images/ch01/batteries.jpg)

*The back with both batteries in, before the battery cover goes on.*

13. (J) Clip the battery cover on.
14. (K) Turn the PicoCalc over, peel the films off the display glass, line it up with the recess round the screen, and press it down round its edges.
15. (L) Press and hold the power button on the top edge for a second or two.

The green light comes on, and the card's menu appears on the screen. If nothing happens, charge the batteries (next section) and try again. If it still does nothing, see *Nothing happens* in Appendix B: the usual cause is a Pico not pushed fully into its socket.

## The batteries

Charge the batteries fully before you rely on them:

1. Switch the PicoCalc off.
2. Plug a USB-C cable into the PicoCalc's USB-C port, the top one on the top edge. The Pico's own micro-USB port below it doesn't charge.

With the PicoCalc switched off, the power chip runs the light itself. Steady yellow means it's charging, and the light goes out when the charge is finished. It can stay on for a while after the battery gauge says 100%, because the last of the charge goes in slowly. A *blinking* light means the charger has stopped for some other reason (Appendix B). To check, switch on and type `battery` in the shell: it shows the charge, and says `charging` while the charger is working. With the PicoCalc switched on, the light stays green and says nothing about charging.

To check the level at any time, press **Alt+B**. The keyboard chip blinks the light three times when the batteries are nearly full, twice when they're about half, and once when they're low. It works in any program. The battery gauge needs a few full charges to learn your cells, so don't trust its first readings.

Two habits save trouble:

- **Switch it off.** The PicoCalc has no automatic power-off of its own. A few programs switch it off for you (PicoPub does, after ten minutes without a key press), but most don't, so one left on in a bag runs flat in about a day. Switched off, it uses almost nothing.
- **Charge from the PicoCalc's USB-C port only.** The Pico's own port runs the Pico but doesn't charge the batteries.

Appendix F covers the cells, charging them and flying with them.

## Protecting the screen

The screen is the one part of a PicoCalc that breaks easily, and it's nearly always pressure that breaks it, not a fall:

- pressing on the mainboard while the screen is under it (why the Pico goes in at step 6, on the table);
- back screws done up too tight;
- a knock on a corner of the case;
- a weight on it in a bag, or something heavy put down on it;
- pushing the BOOTSEL button while holding the PicoCalc by its screen.

So pick it up by its sides, carry it in a padded pouch or a hard case, keep the screen taped down, and when you push BOOTSEL, hold it by the case.

If a screen does break, it can be replaced. ClockworkPi sells spare screens, about $18 each in 2026, and chapter 26 shows the swap.

## Going further

- Chapter 2: a guided tour of what you've just built.
- Chapter 3: switch on and type your first line of BASIC.
- Chapter 26: replacing a screen or a Pico.
- Appendix B when something doesn't work; Appendix F for batteries and charging.

*Photos: Chris Torkildson's second PicoCalc, mainboard v2.0, assembled 3 December 2026. Steps from ClockworkPi's instruction sheet; tips gathered from the ClockworkPi forum.*

*Checked by building a PicoCalc kit with mainboard v2.0 and a Pico H, December 2026.*
