# Appendix F: Safety

*Draft, 16 December 2026.*

**Summary.** The PicoCalc runs on 3.3 volts and can’t hurt you; its batteries, its glass and a soldering iron can. This appendix gathers the precautions from the rest of the book in one place, and adds what chapter 1 doesn’t cover: what to do if a cell goes wrong, flying with one, and the passwords a PicoCalc keeps on its card.

## The cells

An 18650 is a lithium-ion cell holding a little less energy than a phone’s battery, with bare metal ends. Treat it as you would a small tank of fuel.

- **Buy genuine cells.** Chapter 1’s box on which 18650s to buy has the names and the sizes. Any 18650 claiming 4,000 mAh or more is fake: real ones hold 3,000 to 3,500 mAh, and cheap cells sold as 9,900 mAh have tested at under 1,300 mAh. Fakes are also built worse inside, which is the fire risk.
- **Not cells pulled from old packs.** The US Consumer Product Safety Commission warns against loose 18650s taken out of battery packs and resold as new, often online: “Do not use loose 18650 lithium ion cells that are separated from battery packs.” The PicoCalc needs loose cells, so buy named cells sold as cells, from a specialist torch or vape shop. The difference shows: one owner's PicoCalc, fitted with an ESP32-S3 board, ran for under two hours on cells that turned out to be from old vapes, and on genuine replacements was still running at 26 hours when he stopped the test.
- **Never let the ends touch metal.** A cell shorted by keys or coins in a pocket can overheat and catch fire. Carry spares in a plastic cell case, or with their ends taped.
- **Check the wrapper.** The cell’s plastic sleeve is its insulation: the whole metal can is the negative end, and only the sleeve keeps it from the positive one. A split or torn sleeve can short in the holder. Retire the cell, or have it rewrapped.
- **The right way round, every time.** A cell put in backwards destroys the PicoCalc’s power chip, an AXP2101 (chapter 1, Appendix B). Look at the drawing in the battery holder before every change of cells.
- **Change both, never one.** The PicoCalc runs on one cell, so it's tempting to swap a flat cell for a full one while the other stays in. Don't: the two are wired side by side, and a full cell put in beside a flat one pushes current straight into it. Change them as a pair, both charged.
- **Storing it.** For a month or more on the shelf, take the cells out (Appendix B explains why they drain), and keep them half charged, in a case, somewhere cool.
- **Recycling.** Never put a lithium cell in the household rubbish, where a crushed cell can start a fire in the truck. Tape its ends and take it to a battery drop-off; many hardware and electronics shops have one.

## Charging

The PicoCalc charges its cells itself, through the USB-C port on its top edge, the only port that charges. Its power chip manages the charge, so there’s nothing to set and no separate charger to buy. If you do charge cells outside it, use a charger made for lithium-ion 18650s.

- **Charge where you’d notice trouble:** on a table or a desk, not on a bed, a sofa or under papers, and not in a hot car or full sun.
- **Not below freezing.** Lithium-ion cells shouldn’t be charged below 0 °C. Let a PicoCalc that’s been out in the cold warm up first.
- **After a hard drop,** open the back and look at the cells: wrappers intact, nothing dented, both sitting firmly.
- **A charging light that blinks yellow** means the charger has stopped for a reason other than full cells; full cells turn the light off. Appendix B says what each blink means and what to do.

**If a cell gets hot, swells, hisses or smells.** Unplug the cable and switch off. If you can do it safely, take the cells out and put them somewhere nothing can catch fire: a metal pan, or outside on concrete. Don’t use them again. If a cell is smoking or in flames, don’t try to handle it: get away from it, and call the fire service. A cell that has swelled may jam in the holder; don’t force it out.

## Flying

An 18650 holds about 12 watt-hours, far under the 100 Wh that the US Federal Aviation Administration allows a lithium-ion battery without the airline’s approval. The rules that matter are where the cells go:

- **Spare cells go in your cabin bag, never in checked luggage,** with their ends protected: in a cell case, a plastic bag of their own, or taped. If your cabin bag is taken from you at the gate, take the spares out and keep them with you.
- **Keep the PicoCalc itself with you too,** switched off, cells in.
- **Airlines can be stricter** than the FAA, and other countries’ rules are similar but not identical. Check with yours before you fly.

If a cell overheats or smokes during the flight, tell the crew at once: they’re trained and equipped for it.

## Your passwords

The PicoCalc has no locks: no login, and nothing on the card is encrypted. Anyone holding the card can read everything on it.

- **Wi-Fi.** Your network’s name and password are in `/ntp/ntp.cfg`, just as you typed them (chapter 10). Before lending a card to anyone, delete that file, or the password line in it. If a PicoCalc or its card is lost, change your Wi-Fi password. Better still, if your router has a guest network, give the PicoCalc that: it keeps gadgets apart from your computers, and its password is cheap to change.
- **FTP.** calcftp starts with the user name `picocalc` and the password `picocalc`: change the password in `/ftp/ftp.cfg` before you use it (chapter 9). FTP sends everything as it is, password included, so use it on your own network, and quit it when you’ve finished.
- **SSH and telnet.** SSH encrypts everything, and calcterm never keeps your password. Telnet sends it as it is (chapter 13). Use SSH for any computer whose password matters.
- **Hiding your network’s name** isn’t protection. A network that doesn’t announce its name can still be found with free tools; the password is what keeps people out, so make it a long one.

## The screen, and working inside

- **The screen is glass,** and pressure cracks it: a knock, a weight in a bag, or a hand pressing on the mainboard while the case is open (chapter 26). A cracked screen can shed fine splinters. Cover the crack with clear tape until the new screen arrives.
- **Before opening the case,** switch off and take the cells out. Work face down on something soft, and touch something metal before handling the boards, to shed any static (chapter 1).
- **Soldering** (chapters 26 and 27): rest the iron in its stand, never on the bench. Leaded solder, which chapter 26 recommends for repairs, is safe to handle but not to eat: wash your hands afterwards, and keep food and drink off the bench. Flux smoke irritates; work by an open window or with a small fan drawing it away.
- **Headphones:** turn the volume down before putting them on, then bring it up.

*From the FAA’s [PackSafe page on lithium batteries](https://www.faa.gov/hazmat/packsafe/lithium-batteries), the US Consumer Product Safety Commission’s [warning on loose 18650 cells](https://www.cpsc.gov/ko/node/48082), and heise’s report of [CT scans of cheap 18650s](https://heise.de/-10672556), all read 16 December 2026; the battery times from thoughtfix in the forum's “ESP32-S3 powered PicoCalc working” thread (September and December 2026); the rest from chapters 1, 9, 10, 13, 26 and 27 and Appendix B.*
