# Chapter 11: Bluetooth

*Draft, 12 December 2026.*

**Summary.** A PicoCalc with a Pico 2 W has Bluetooth as well as Wi-Fi, and the most useful thing to do with it is type on a proper keyboard. This chapter shows how to pair a Bluetooth keyboard, mouse or gamepad once, with a small program called btpair, and which programs then use them. Pairing takes five minutes.

## What Bluetooth is for, here

Bluetooth is short-range radio for linking two devices directly, with no cable and no Wi-Fi network between them. Its range is about ten metres, a room or two.

- **A keyboard.** For writing in Diamond or working in calcterm, a full-size or folding Bluetooth keyboard is far quicker than the PicoCalc's own. The two work at once, so you can still reach for the built-in one.
- **A mouse,** or a keyboard's own trackpad, which works as one. btpair pairs it. As of December 2026, the only program known to use one is Giovanni Pozzobon's desktop build of the shell (chapter 27), where the wheel scrolls.
- **A gamepad,** for games and emulators that look for one.
- **Speakers and headphones,** in simimod, the music player in chapter 16, which pairs them itself on a Pico 2 W. PicoPod's Bluetooth build does too, as an experiment.

It's up to each program whether it uses Bluetooth, and most don't yet. The shell itself doesn't: at the shell prompt, use the PicoCalc's keyboard. Programs that do, as of December 2026, include calcterm and Diamond. They're built on the same shared piece, from picocalc-extras, so a keyboard paired once works in every one; each program's README says whether it uses Bluetooth.

## Pairing a keyboard

1. Get `btpair.uf2` from the releases of picocalc-extras, at [github.com/ctorkildson-netizen/picocalc-extras](https://github.com/ctorkildson-netizen/picocalc-extras), and copy it into `/pico2-apps/` (chapter 8).
2. At the shell, type `btpair` and press **Enter**.
3. Press **K**, for keyboard.
4. Put the keyboard into pairing mode. On most, you hold its Bluetooth or connect key until a light blinks quickly; its instructions say which.
5. Press **Enter** on the PicoCalc. After about ten seconds, btpair lists the keyboards it found.
6. Press the number of yours. A keyboard may show as *(asking its name...)* for a moment before its name appears, or only as an address like `A1:B2:C3:D4:E5:F6`; either way, you can choose it.
7. If a number appears on the PicoCalc's screen, type it on the Bluetooth keyboard and press that keyboard's **Enter**.

btpair says when the keyboard is paired and connected, and you can try it out on its screen. Then press **Esc** to leave btpair, and you're back at the shell.

From then on, a program that uses Bluetooth connects to the keyboard by itself: press a key on it, and within a few seconds it's working.

> **A Logitech K380.** Its pairing mode is holding one of its **1**, **2** or **3** keys, whichever channel you want, until the light blinks quickly. If some keys come out wrong, switch it to its Windows layout: hold **Fn** and **P** for three seconds.

## Mice and gamepads

btpair pairs these the same way: press **M** for a mouse or **G** for a gamepad instead of **K**, and put the device into pairing mode.

- **A mouse** usually has a button underneath to hold until a light blinks.
- **A gamepad** usually has a pairing or sync button, or wants Start held with another button. Some, such as 8BitDo's, have a mode for each kind of machine; choose Windows or Android. After pairing, the gamepad's home button wakes it and connects it.

The PicoCalc keeps one keyboard, one mouse and one gamepad, and pairing a new one replaces only the old one of the same kind. **F** in btpair forgets one.

## Which keys work

Everything the PicoCalc's own keyboard has comes through: letters, numbers and symbols, **Ctrl**, **Shift** and **Alt**, the arrows, **Home**, **End**, **PgUp**, **PgDn**, **Ins**, **Del**, **Esc** and **F1** to **F10**. The Windows key, **F11** and **F12** do nothing.

On many keyboards the top row sends volume and shortcut keys unless you hold **Fn**. Those are ignored, so hold **Fn** for the real **F** keys, or set the keyboard to give F keys first if it has that setting.

> **Keyboards tried, as of December 2026:** the Logitech K380 and K480, the ProtoArc XK01 TP folding keyboard, and the Keyron K6. Both kinds of Bluetooth keyboard work: the classic kind, and the newer Low Energy (BLE) kind, which btpair marks *(BLE)* in its list.

## When it doesn't connect

- **Is the keyboard awake?** Press a key on it. Many go to sleep after a few minutes.
- **Is it paired with something else?** A keyboard can usually only be connected to one thing at a time. If it's connected to your computer, it won't connect to the PicoCalc; switch the keyboard's channel, or turn off the computer's Bluetooth.
- **A BLE keyboard that worked yesterday.** Most BLE keyboards choose a new identity each time they're put into pairing mode, so the PicoCalc no longer knows them. Pair it again with btpair.
- **A different SD card.** The pairing is kept on the card, in `/bluetooth/pairing.dat`, so another card doesn't have it. Pair again, or copy that file across: the copy works only in the same PicoCalc, because a pairing belongs to that PicoCalc's Pico as well as to the keyboard.

If it still won't, btpair can record what Bluetooth is doing: **D** shows the details on screen, and **F5** saves the screen and a log of every Bluetooth message in `/screenshots`. Those two files are what to send with a report on the forum.

## Wi-Fi and Bluetooth together

The Pico 2 W has one small radio chip, and Wi-Fi and Bluetooth share it. That's why both need a W: the plain Pico 2 has no radio at all. They work at the same time: calcterm, for one, runs SSH over Wi-Fi while you type on a Bluetooth keyboard.

## Going further

- Chapter 13: calcterm, with a Bluetooth keyboard.
- Chapter 14: Diamond, which is where a real keyboard pays off most.
- Chapter 16: music and sound.
- The README in picocalc-extras' `bluetooth` folder, for programmers who want Bluetooth in their own programs (chapter 22).

*From picocalc-extras' Bluetooth README and calcterm's README, December 2026. Pairing the K380 and the ProtoArc keyboard with btpair, and using them in calcterm and Diamond, was done by Chris in November 2026.*
