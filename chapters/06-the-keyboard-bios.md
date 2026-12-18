# Chapter 6: The keyboard BIOS

*Draft, 11 December 2026.*

**Summary.** Besides the Pico, your PicoCalc has a second, smaller computer on its mainboard: the keyboard chip. It reads the keys, runs both backlights, looks after the batteries and works the power button. Its firmware is what ClockworkPi calls the BIOS. Most owners never need to touch it. This chapter shows how to find out which version you have and whether an update is worth it. If it is, it takes about twenty minutes, a computer and a USB-C cable, and it can't break anything: a failed update can always be tried again.

## What the keyboard chip does

The Pico runs your programs; the keyboard chip runs the machine around them. It's always on while the PicoCalc has power, whatever the Pico is doing, which is why the green light by the screen (the chip's own) is on even when a program has stopped.

- **The keys.** It scans the keyboard and keeps the last few presses in a queue until the Pico asks for them. The Pico has to ask; the chip never interrupts it.
- **The backlights.** **Alt+,** dims the screen and **Alt+.** brightens it. No Shift: the < and > printed on those keys are just a reminder of down and up. **Alt+Space** steps the keyboard's light through its levels. The chip handles these itself, so they work in every program.
- **The batteries.** It works with the power chip to charge them, keeps the battery gauge, and runs the charging light. **Alt+B** flashes the light once, twice or three times for low, half and nearly full (chapter 1).
- **The power button.** Hold it to switch on. A short press while the PicoCalc is on is passed to the Pico as a key, which a program may use; a long hold switches off, whatever the program is doing.
- **Switching off when asked.** A program can tell the chip to switch the PicoCalc off after a few seconds. That's how PicoPub turns itself off after ten minutes without a key, and how the shell's `poweroff` works.
- **The headphones.** It turns the speakers off when headphones are plugged in.

> **Why "BIOS"?** It's ClockworkPi's name for the keyboard chip's firmware, and the files are called `PicoCalc_BIOS_v1.7.bin` and so on. It has nothing to do with a PC's BIOS (Basic Input/Output System), and it doesn't start the Pico or load programs. The chip is an STM32F103R8 from STMicroelectronics; ClockworkPi's schematic of the v2.0 mainboard shows a CKS32F103, a compatible part, in its place: in chapter 1's photo of the board, it's the square chip marked CKS, to the right of the screen's connector. It talks to the Pico over I²C (Inter-Integrated Circuit, a two-wire bus for chips on the same board), at address `0x1F`, at 10 kHz. Appendix G shows how the two chips share the work.

## Which version you have

In the shell, type:

```
info
```

Look for the line that starts `keyboard`:

- **`keyboard  firmware 0x16`** means version 1.6 or later. That's current; you can skip the rest of this chapter.
- **`keyboard  firmware 0x00`** means something older than 1.6. Versions before 1.6 don't report a number at all, so the shell can't tell 1.2 from 1.4.

Without the shell, one clue is enough: if a program that switches the PicoCalc off (PicoPub after ten idle minutes, or the shell's `poweroff`) does nothing, the BIOS is older than 1.4.

> **The versions, as of December 2026.** Dates are when each file appeared in ClockworkPi's repository.
>
> | Version | Date | What changed |
> | --- | --- | --- |
> | 1.1, 1.2 | spring 2025 | the first releases, on early kits |
> | 1.4 | August 2025 | programs can switch the PicoCalc off; the power button's short press reaches the Pico as a key; the reset command works |
> | 1.6 | April 2026 | reports its version; better backlight handling; if the Pico stops talking to it for 2.5 seconds, it restarts its end of the link, so a stuck keyboard recovers by itself. Written by ernst, from the forum |
> | 1.7 | September 2026 | a one-line fix to the headphone check, for boards with the CKS chip |
>
> Earlier fixes came from the community too: Wez Furlong made the keyboard light settable from the Pico, shtirlic fixed a link that could freeze, and prokrypt fixed the backlight switching off when the Pico read it.

## Do you need to update?

If `info` says `0x16`, no.

If it says `0x00`, an update is worth it when:

- programs that should switch the PicoCalc off don't (that needs 1.4 or later); or
- the keyboard sometimes stops answering until you switch off and on again (1.6 recovers from that by itself).

An update won't fix keys that sometimes don't register, or that register twice. On the forum that's been traced to the rubber key mat, not the BIOS (pelrun and tabemann, October 2025 to January 2026).

> **The easy moment.** The back has to come off for an update, so the forum's advice is to do it when the back is off anyway: while you build the kit (chapter 1 has a box at the right step), or when you change the Pico.

> **A word of caution.** When 1.4 came out in 2025, a few programs were reported not to work with it: an older MicroPython (1.25) and uLisp among them. Most have been updated since. If you depend on a particular program, look at its own notes before you update.

## Before you start

You need:

- **A computer:** Windows, Mac or Linux.
- **A USB-C cable that carries data.** Some cheap cables only charge; if the computer never sees the PicoCalc, try another cable first.
- **The hex key from the kit, or another the same size,** to open the back.
- **The BIOS file.** It's in the `Bin` folder of ClockworkPi's PicoCalc repository on GitHub (Going further). Open `PicoCalc_BIOS_v1.7.bin` there and press the **Download raw file** button. Don't right-click the link and save it: that saves a web page with the file's name, which looks right and isn't (Appendix B).
- **The updating program.** On Windows and Mac, STM32CubeProgrammer, free from STMicroelectronics' website once you've registered there. Be patient with the registration: there are no shortcuts, and it can take a while. On Linux, `stm32flash`, which most distributions carry as a package.
- **Charged batteries.** A power cut halfway is harmless, as the next box explains, but it means starting again.

> **Why it can't be broken.** The keyboard chip has a small loader of its own, built into read-only memory at the factory. Switch 1 on the mainboard tells the chip to start that loader instead of the BIOS, and also connects the USB-C port's serial line to the chip instead of to the Pico. The loader can't be overwritten, so however an update fails, you can always switch it back on and try again.

> **Check the file.** `PicoCalc_BIOS_v1.7.bin` is 40,604 bytes, and its MD5 checksum is `4113b190831e306057d3d0b8eb617c61` (we worked it out from ClockworkPi's copy on 11 December 2026). Versions 1.2 and 1.4 are 65,536 bytes; 1.6 is 40,596. ClockworkPi publishes checksums for 1.2 to 1.6 beside the files.

## Updating on Windows or a Mac

1. Switch the PicoCalc off.
2. Take off the back cover: undo its six screws with the hex key. The switches can't be reached any other way.
3. Find the block of two small switches, labelled SW701, just below the SD card slot.
4. Slide switch 1 to **ON**. Leave switch 2 alone.
5. Plug the USB-C cable into the PicoCalc's upper port, the USB-C one, and into the computer.
6. Hold the power button to switch the PicoCalc on. The screen may stay dark: the keyboard chip runs the backlight, and right now it's waiting in its loader.
7. Start STM32CubeProgrammer. Start it only now, after the PicoCalc is on, or it won't find the port.
8. In the panel on the of the program, choose **UART** from the list.
9. Choose the port: on Windows it's a **COM** number (Device Manager calls it USB-SERIAL CH340); on a Mac, a name with `usbserial` in it.
10. Select **Connect**. The program reads the chip and shows its memory.
11. Select **Open file**, and choose `PicoCalc_BIOS_v1.7.bin`.
12. Select **Download**. Wait for the message that the download is complete.
13. Select **Disconnect**.
14. Hold the power button to switch the PicoCalc off, and unplug the cable.
15. Slide switch 1 back to **OFF**.
16. Put the back cover on, and switch on. Check with `info`.

## Updating on Linux

Steps 1 to 6 are the same as above. Then:

1. Install `stm32flash`:

   ```
   sudo apt install stm32flash
   ```
2. Write the new BIOS. The PicoCalc is usually `/dev/ttyUSB0`; if you're not sure, unplug and replug the cable and look at the end of `sudo dmesg`.

   ```
   sudo stm32flash -w PicoCalc_BIOS_v1.7.bin -v -S 0x08000000 /dev/ttyUSB0
   ```
3. Wait for `Wrote and verified address ... (100.00%) Done.`
4. Finish with steps 14 to 16 above.

> **Keeping a copy of the old one.** Before step 2, this saves what's in the chip now, so you can put it back:
>
> ```
> sudo stm32flash -r old-bios.bin -S 0x08000000:65536 /dev/ttyUSB0
> ```

## If it goes wrong

Appendix B, *The keyboard firmware won't update*, covers the three usual failures: no port, a file the program refuses, and an update that stops part way. Almost always it's the order of steps 6 and 7, or a file saved as a web page.

> **Other BIOSes.** ClockworkPi's is the one most programs are written for, and the one this book uses. There's at least one alternative: JackCarterSmith's picocalc\_BIOS, begun in May 2025 from ClockworkPi's 1.2, which adds settings that are kept when the PicoCalc is off, a lower drain on the batteries when idle, and a sleep mode. Its author calls it "an alternative, not a replacement": most programs work with it, but its backlight levels are numbered differently. It's at git.jcsmith.fr/jackcartersmith/picocalc\_BIOS, and it installs exactly as above.

> **PKB2.** Blair Leduc's replacement firmware, first released on 17 December 2026, is built from ClockworkPi's own code and meant as a drop-in: programs that don't know about it see no difference, and `info` shows it as `0x20`. Shift with Left, Right, Space or Backspace sends the plain key instead of nothing; the two Alt-and-Shift locks of Appendix A are gone, though the Caps key still works; and programs can ask it for raw keys, or for a picture of every key held down at once. It leaves out one thing 1.6 added: it doesn't restart the link after 2.5 seconds of silence (Appendix B). The chip also controls the PicoCalc's power, so its instructions start with saving a copy of the firmware you have, to restore if you need to. It was tested on Pimoroni's Pico Plus 2 W and Pico Plus 2. It's at github.com/BlairLeduc/picocalc-pkb2; its first release states no licence.

## Going further

- Appendix G: how the Pico and the keyboard chip share the work.
- Appendix B: when the update won't go through.
- ClockworkPi's [PicoCalc repository](https://github.com/clockworkpi/PicoCalc): the BIOS files in `Bin`, the source in `Code/picocalc_keyboard`, and the wiki page on building the keyboard firmware yourself.
- On the forum: *New Keyboard BIOS 1.4*, and *Custom PicoCalc BIOS/keyboard firmware*.

*What the chip does, the versions and the switches are from ClockworkPi's source, repository and schematic, checked 11 December 2026. Updating with STM32CubeProgrammer on Windows was done by Chris, to 1.7, in October 2026, and `info` shows `0x16` on it (checked 11 December 2026). The Linux steps are ClockworkPi's and haven't yet been tried for this chapter.*

*Not tested for this book: whether the screen stays dark in step 6, and which version the December 2026 kit came with.*
