# Appendix B: Troubleshooting

*Draft, 4 December 2026. Each entry starts from what you see, says what's going on, then what to do. If your problem isn't here, the forum is the next stop, and the answer belongs here afterwards.*

## Starting out

Power, the Pico, the PC and the card: the problems people meet in their first hour.

### Nothing happens when I switch it on

**What's going on.** The PicoCalc's power button is a press-and-hold: ClockworkPi's booklet says to hold it for about a second. After that, the small green light by the screen comes on. That light belongs to the PicoCalc's own keyboard chip, not to the Pico, so it tells you the PicoCalc has power. It doesn't tell you the Pico is running anything.

**What to do.**

- Charge the batteries, or plug a USB-C lead connected to a charger or computer into the PicoCalc's top edge (the upper of the two ports).
- If the green light is on but the screen stays dark, check the Pico itself first: if the RP2350 drive appears when you hold BOOTSEL and plug the Pico into a PC (below), the Pico is fine and the fault is elsewhere. Then open the back and check the screen's ribbon cable. It must be pushed squarely into the connector marked SCREEN, with the latch pressed down along its whole length. The booklet marks this step CHECK!, and it's the commonest reason for a dark screen after a build.
- Check that the Pico is seated fully, with its USB end towards the top edge, where the arrow on the board points. Don't press on the Pico while the board is still in the case: the pressure goes straight through to the screen and can crack it. Lift the mainboard out and squeeze the Pico into its socket from both sides.

### I fitted a new Pico and nothing happens

**What's going on.** A new Pico has nothing in its flash, so there's nothing for it to run. The SD card alone isn't enough: the loader that reads the shell from the card lives in the Pico's flash, and a new board doesn't have it yet.

**What to do.** Install the loader in BOOTSEL, exactly as in chapter 4, step 2. If the RP2350 drive appears on your PC when you hold BOOTSEL (or BOOT) and plug the Pico in, the board itself is fine.

### My PC doesn't see the Pico

**What's going on.** The PicoCalc has two USB ports on its top edge, one above the other, and they do different jobs:

- **The upper one (USB-C)** is the PicoCalc's own. It charges the batteries, and it's a serial port: on Windows it shows up as "USB-SERIAL CH340" with a COM number. It never shows a drive.
- **The lower one** is the Pico's own port: micro-USB on the Pico H and the Pico 2 W, USB-C on the Pimoroni Pico Plus 2 W. This is the one for BOOTSEL and for the shell's `usbdisk`.

**What to do.**

- Use the lower port.
- Try another cable. Many USB leads, especially ones that came with chargers, carry power but no data, and a PC can't see anything through them. Micro-USB leads seem to fail most often, perhaps because they come with the cheapest gadgets, so keep one you know works. With a drawer full of them, a USB cable tester (about $15) shows at a glance which ones carry data: test them all once and mark the good ones.
- For BOOTSEL, hold the button down *before* plugging the lead in, and keep holding it until the drive appears.
- **A lead in the Pico’s own port keeps the Pico running.** The PicoCalc’s power switch then turns off only the screen and keyboard; the Pico carries on, powered by the PC, and never restarts. So keys held while switching on (such as **Down** for the loader’s own BOOTSEL) are never seen, and the screen comes back blank, because nothing redraws it. Unplug the lead, then switch off and on. *Seen on a Pico Plus 2 W, December 2026.*

### Reaching BOOTSEL with the case closed

**What's going on.** The Pico's BOOTSEL button sits under the middle slot of the top row of the vent on the back shell (the vent is eight rows of five slots), towards the left-hand end of that slot as you face the back. The slot is about 1 cm wide, so aim left of centre. The shell has a tiny raised word "reset" just above that slot, too small to show in most photos, which is the easiest way to find it.

**What to do.** Press it through the vent with something thin that isn't metal: a toothpick, a wooden coffee stirrer, the plastic end of a cable tie, or a pencil with the lead retracted. When you're on it, you'll feel a slight springy resistance give way to a firm stop. That's the button pressed. Avoid metal; the slots are over live parts.

### The shell doesn't start

**What's going on.** The loader reads the shell from the card as `/BOOT2350.UF2`. It can't read the card if the card is formatted exFAT, which is how cards of 64 GB and up arrive, and it won't find the file under any other name.

**What to do.**

- Reformat the card as FAT32 (chapter 5 says how, including for cards above 32 GB).
- Check the file is in the card's top folder and named exactly `BOOT2350.UF2`. On Windows, turn on file-name extensions first (chapter 4), or a file called `BOOT2350.UF2.uf2` will look right and fail.
- Try another card. Fake cards are common (chapter 5).

### The card went in the wrong way, and now nothing loads

**What’s going on.** The card fits only one way (chapter 1). Forced in the other way, it can be damaged, and so can the slot’s springy contacts; pulled out while the PicoCalc is on, its files can be scrambled. The Pico itself is very unlikely to be harmed: its loader lives in its own flash, and only needs a good card to read.

**What to do.**

1. Put the card in your PC. If the PC shows its files, copy them off. If it sees the card but not the files, or the files are gibberish, reformat it FAT32 (chapter 5). If it doesn’t see the card at all, the card is finished: use a new one.
2. Fill the card again: from your own copy (chapter 5), or from scratch with the book’s starter card list. ClockworkPi also keeps the files that came on the kit’s card, in the `Bin/PicoCalc SD` folder of its PicoCalc repository on GitHub, but they’re older than what this book uses.
3. Slide the card in, label down with the PicoCalc face up. It goes in easily; if it doesn’t, it’s the wrong way round, so don’t push.
4. If a card that works in your PC still isn’t read, shine a torch into the slot: a bent or flattened contact is a mainboard repair (chapter 26), or a new mainboard.

**Next time.** A copy of the card (chapter 5) turns this from an evening’s work into a few minutes’.

### The screen is barely lit and no drive appears for BOOTSEL

**What's going on.** The Pico isn't pushed fully into its socket, so some of its pins don't connect.

**What to do.** Switch off, open the back, lift the mainboard out, and press the Pico firmly and evenly into the socket along its whole length. If it has to come out, rock it gently from end to end rather than levering one side. Never press on the Pico with the board still in the case: the pressure goes straight through to the screen and can crack it.

*New, 7 Dec 2026, from the forum notes (rikiwarren, May 2025).*

### The keyboard firmware won't update

**What's going on.** Updating the keyboard chip's firmware with STM32CubeProgrammer fails in one of three ways, each with a known cause:

- **No COM port, or "No DFU detected":** the PicoCalc wasn't switched on before the program started.
- **"Operation exceeds memory limits":** the firmware file is damaged. Compare its size with the one in chapter 6: version 1.7 is 40,604 bytes, and 1.2 and 1.4 are 65,536.
- **The update fails part-way:** the browser saved the `.bin` file as text instead of as a binary file.

**What to do.**

1. Download the firmware file again, as a binary file.
2. Open the back and set DIP switch 1 to on.
3. Connect USB-C to the computer, then switch the PicoCalc on.
4. Only now start STM32CubeProgrammer. Choose UART, Connect, open the `.bin` file, then Download.
5. Set the switch back to off afterwards.

On Linux the port may need `sudo chmod 666 /dev/ttyUSB0` first; `stm32flash` is a lighter program that does the same job. On the v2.0 mainboard the switch block is labelled SW701: two small switches just below the SD card slot, with ON marked beside them. Some guides call it SW107 or SW1.

*New, 7 Dec 2026, from the forum notes (Blixten, Zxmanman, guu, R37R0, bamboo, ernst). Switch label checked on Chris's v2.0 board.*

## Power and batteries

The batteries, the charging light and the power button.

### It won't switch off, or switches itself on

**What's going on.** Almost always after the batteries were once put in the wrong way round. That destroys the power chip (an AXP2101). A replacement chip from a parts supplier comes with different settings from ClockworkPi's, so it switches on as soon as it has power and the button can't switch it off.

**What to do.** Look at the drawing in the battery bay before every change of batteries. If it has already happened, the replacement chip needs keyboard firmware that sets it up as ClockworkPi's was: JackCarterSmith's firmware with cathiele's settings fixed it for one owner. Or ask ClockworkPi about a new mainboard.

*New, 7 Dec 2026, from the forum notes (cathiele, Dawid\_Rychter, pelrun, Feb–May 2026).*

### The charging light blinks yellow

**What's going on.** Full batteries make the light go *out*. A blinking light is the power chip saying its charger has stopped for another reason. How fast it blinks says which:

- **Slowly, about once a second:** the charger gave up. The likeliest reason is its time limit: a charge that hasn’t finished after 12 hours is stopped, in case a cell is faulty. The chip getting too hot does it too.
- **Fast, about four times a second:** the voltage is too high, from the USB supply or from the cells.
- **Fast, after the batteries ran flat:** in the keyboard firmware’s published code, the light is set to blink fast at 1%, and the PicoCalc then switches itself off at 0% without setting it back. So a PicoCalc that ran flat may blink fast on the charger with nothing wrong. Switching it on hands the light back to the charger.

**What to do.** Unplug, switch on and type `battery` in the shell to see the charge. Then switch off and charge again: steady yellow that later goes out is a normal charge.

**When to worry.** If it blinks again, the cells may be faulty or fake: forum owners have linked endless blinking to cells charged past their 4.2-volt limit. A cell that is hot or swollen, or reads over 4.2 volts on a meter, must come out at once. Replace them with cells from a known brand (Samsung, Panasonic) from a reputable seller, and always charge through the PicoCalc's own USB-C socket, not the Pico's.

*New, 7 Dec 2026, from the forum notes (Mando\_Rick, Drogon, tabemann, pkr, June 2026). Corrected 22 Dec 2026 from the power chip’s datasheet (X-Powers AXP2101, section 6.7.5, “Charging indication”) and the keyboard firmware’s published source (`battery.ino`). On our two PicoCalcs, switched off, the light stayed steady after the gauge read 100% and went out once charging finished.*

### The batteries run down while it's switched off

**What's going on.** Switched off, the PicoCalc draws about 25 microamps, which would take years to empty a pair of cells. What looks like drain is usually the battery gauge still learning the cells, over their first few charges. A PicoCalc left on in a bag is another matter: most programs never switch it off, and it's flat in about a day or less.

**What to do.** Give new cells a few full charges before trusting the percentage. Check it's really off: Alt+B blinks the light if it's on. PicoPub switches itself off after ten minutes untouched.

*New, 7 Dec 2026, from the forum notes (pelrun, Sept 2025).*

### The power button has come loose

**What's going on.** The button's front pads only hold it in place; its electrical joints are behind. Pressing hard can lift it off the board.

**What to do.** Reflow its joints with flux, then brace it with a dab of hot glue. Doing the glue before it comes loose is a reasonable precaution. Chapter 26 has the steps.

*New, 7 Dec 2026, from the forum notes (Oct 2025; doug.huffman).*

## Screen and case

### Streaks beside text on light backgrounds

**What's going on.** On a light background, a row of the screen that holds dark text is brighter from the end of the text to the right edge, and the rows between lines of text look a shade darker, edge to edge. Screenshots don't show it: it's the screen, not the picture. Several owners see it. The likeliest cause is the screen's start-up voltage settings, which programs copy from other screens.

**What to do.** Use a light grey instead of white: at 224 or darker (in each of red, green and blue, out of 255) the streaks go. Off-white isn't enough: PicoPub's light page is 245, 244, 238 (red, green, blue), the off-white its light theme puts behind the text, and that streaks too.

*New, 7 Dec 2026, from the forum notes (maple, Nov 2025). Seen on Chris's PicoCalc with PicoPub's light page, and tested there with strips of 255, 245, 224 and 200 grey: only the top two streaked, 14 Dec 2026.*

### Bright edges that fade after a while

**What's going on.** A brighter frame round the screen, worst just after switching on, fading over about 15 minutes. pelrun thinks it's a fault in that screen.

**What to do.** Check that the screen's ribbon is fully and squarely in its connector. Loosening the screws slightly helped one owner. Otherwise ask ClockworkPi for a replacement screen.

*New, 7 Dec 2026, from the forum notes (SalmonSoup15, pelrun, picocalc\_fanatic, Sept 2026). No confirmed cause.*

### A ghost of the last screen after switching off

**What's going on.** Charge trapped in the screen when the power is cut with a picture showing. It isn't burn-in, and it fades.

**What to do.** Clear the screen before switching off. PicoPub does this when it switches itself off.

*New, 7 Dec 2026, from the forum notes (pelrun, Drogon, Sept 2026).*

### The case creaks

**What's going on.** The mainboard flexes in the middle of its bottom edge, where nothing supports it.

**What to do.** A strip of thin anti-squeak fabric tape (the kind sold for car trim) along the board's bottom edge fixed it for one owner. Don't overtighten the screws to stop it.

*New, 7 Dec 2026, from the forum notes (the\_fettler, May 2025).*

### A screw thread has broken in a 3D-printed back

**What's going on.** The screw insert, a threaded brass sleeve melted into the plastic (a heat-set insert), was set into a printed part made slightly too small.

**What to do.** Glue the insert back and reinforce it, or ask the back's maker (whoever designed or sold it: ClockworkPi's own back is moulded, not printed) for a replacement. Chapter 26 has the repair, which works for a moulded back too.

*New, 7 Dec 2026, from the forum notes (Dec 2025).*

## Programs

Once the shell is running: programs that hang, crash, can't get online or can't save.

### A program has no way out

**What's going on.** Some programs were never written for the shell and don't know how to return to it, and a program that has crashed may not respond to anything.

**What to do.** Copy `toshell.uf2` onto the RP2350 drive in BOOTSEL, as you would the loader. It takes the stuck program's place and hands straight back to the shell. Nothing is broken and nothing on the card is lost. (`toshell` is in picocalc-extras.) It doesn't replace the loader: once the loader is installed, anything copied in BOOTSEL goes into the program slot, so you won't need to install the loader again.

### A program goes to a black screen and stays there

**What's going on.** Very often, the program has run out of stack: it called itself too deeply, or kept a big array on the stack, and wrote over memory it was using for something else. The stack is the area of memory where each function keeps its local variables while it runs. It grows with every call that hasn't finished yet and shrinks as calls return; on the PicoCalc it has 4 KB, and by default nothing stops it growing past that into memory used for other things. A function that calls itself (recursion) and doesn't stop soon enough is the classic way to use it up. The PicoCalc gives no message; it just stops.

**What to do.** Get back to the shell (above). If it's your own program, build it with the stack guard turned on (picocalc-extras' `stackguard` example shows how), and the next time it overflows it says **STACK OVERFLOW** instead.

### The keys stop working, or the battery reads 0%

**What's going on.** The keyboard chip (Appendix G) looks after the keys and the battery reading, and very occasionally it glitches and stops answering the Pico. A program that asks it for the battery level then gets nothing back, and shows 0%. A program that waits for an answer with no time limit freezes. Blair Leduc has seen it rarely, and so have other owners on the forum.

**What to do.**

- Switch off and on. If the power button doesn't respond either, take the batteries out for a few seconds, with the USB-C cable unplugged.
- Update the keyboard firmware to 1.6 or later (chapter 6): from 1.6, the chip recovers from this by itself. Blair Leduc’s PKB2 firmware leaves that recovery out.
- The mainboard also has a reset button for the keyboard chip alone, marked SW101: a small push button just to the right of the Pico's lower end. It can't be reached with the case closed. Don't confuse it with SW701, the pair of slide switches below the card slot, which is for updating the keyboard firmware.
- If it's your own program, read the keyboard chip with a time limit (the Pico SDK's `i2c_read_timeout_us`), as Blair's text starter does, so a glitch can't freeze it.

*From the forum's [Rogue thread](https://forum.clockworkpi.com/t/rogue-exploring-the-dungeons-of-doom/19385/18), August 2025. SW101's place from chapter 1's photo of the mainboard.*

### It stalls joining Wi-Fi

**What's going on.** Programs that use Wi-Fi read the network from `/ntp/ntp.cfg`, the file the shell's `ntp` command uses (it sets the clock from a time server on the internet, using NTP, the Network Time Protocol).

**What to do.**

- Check `ssid`, `password` and `country` in `/ntp/ntp.cfg`. The name and password must match exactly, including capitals.
- The Pico 2 W's radio works only on 2.4 GHz networks. If your router gives its 5 GHz network a separate name, use the 2.4 GHz one.
- WPA2 passwords are at least 8 characters; a shorter one won't work.
- Quit Wi-Fi programs with their own quit key rather than by switching off. Switching off part-way through can leave your router or access point holding on to the old connection for a while, so the next program has to wait before it can join. From shell 1.3.1, ntp keeps asking until its timeout, so it usually gets in anyway; other programs may not.

### A game won't save

**What's going on.** Some programs save into a folder of their own on the card and don't make it if it isn't there, so saving fails. Blair Leduc's Rogue used to do this with `/Rogue`: "Save file?" went straight to "File name:".

**What to do.** Make the folder in the shell (`mkdir /Rogue`) and save again. Blair's release doesn't do this yet; once he accepts a change that's waiting for him, Rogue makes its folder itself.

## BASIC

PicoMite's MMBasic, where most newcomers write their first program.

### MMBasic says "Error: No matching LOOP" at the prompt

**What's going on.** At the MMBasic prompt, each line runs as soon as you press Enter, so a `Do` on its own line has no `Loop` to pair with yet.

**What to do.** Type `EDIT`, write the program there, and press F2 to save and run it. To leave PicoMite and get back to the shell, restart the PicoCalc and choose the shell from the loader.

*Checked: the error message is "Error: No matching LOOP", and F2 saves and runs, in MMBasic 8.00.00b6.*

### MMBasic says "Syntax error" and doesn't say where

**What's going on.** MMBasic reports a syntax error for the whole line, with no marker showing where in the line it found the problem.

**What to do.** Check these first, in this order:

- **Brackets.** MMBasic uses only round brackets, `(` and `)`. On the PicoCalc's small font a curly `{` looks almost the same, and its key is right next to the round one.
- **Quotes.** Every `"` needs a partner. And watch for a stray apostrophe ('): in MMBasic it starts a comment, so everything after it on the line is ignored.
- **Commas.** A missing or extra comma in a list of arguments, such as `Circle`'s.

If the line still won't run, split it in two at a colon and see which half the error follows.

### The screen flickers every time the program redraws

**What's going on.** `CLS` blanks the whole screen, and the screen is slow enough (tens of milliseconds for all of it) that you see the blank before the new picture arrives.

**What to do.** For the programmer, don't clear and redraw everything. Draw over the old picture, or redraw only the parts that changed. On a Pico 2 there's memory enough to draw into a frame buffer first and copy it to the screen in one go.

*New, 7 Dec 2026, from the forum notes (UtahPilot, DigitalDreams, maple, picouser, Apr 2026).*

## Your own wiring

Only for things you've connected to the side header yourself. If you haven't wired anything, you can skip this section.

### An input reads high when nothing is connected (early Pico 2 boards)

**What's going on.** The first RP2350 chips (stepping A2, marked RP2350A0A2 on the chip) have a fault Raspberry Pi lists as erratum E9: an input pin leaks a little current, up to about 120 µA, and once something has driven it high and let go, it can stay at about 2.2 volts. The internal pull-down is too weak to pull it back, which is how it was first noticed. It's fixed in the A4 chips, announced in July 2025.

**What to do.** Use an external pull-down resistor (around 8.2 kΩ or less) on that pin, or a pull-up and inverted logic. This matters only for your own wiring on the side header; the PicoCalc's own circuits aren't affected.

*Erratum RP2350-E9 and its fix, checked against Hackaday’s and Hackster’s reports of the datasheet, 16 December 2026.*

Checked on: 4 December 2026, Pico 2 W and Pimoroni Pico Plus 2 W, picocalc-shell 1.3.
