# Chapter 21: The text starter

*Draft, 30 December 2026.*

**Summary.** Blair Leduc's text starter is a set of drivers for the PicoCalc's screen, keyboard, card, sound, battery and backlights, with a demonstration program around them. This chapter starts a program of its own from it: which files to keep, which to delete, and the names to change so the build makes your program's file. Then it tours the drivers one at a time, using a small working program, a battery monitor, as the example. You need chapter 20's setup first.

## What's in it

The starter's drivers are in its `drivers` folder. You use three of them directly most of the time: the screen as a terminal, the keyboard, and the card through ordinary C files. The rest are there when you want them.

| File | What it gives your program | Used through |
| --- | --- | --- |
| `picocalc.c` | starts everything, and connects `printf` and `getchar` to the screen and keyboard | `picocalc_init()` |
| `display.c` | the screen as a terminal that understands escape codes | `printf` |
| `lcd.c` | the screen as pixels, and the fonts | `lcd_...` |
| `keyboard.c` | keys as they're pressed, with Ctrl, Shift, Alt and Sym | `getchar`, `keyboard_...` |
| `southbridge.c` | the battery, both backlights, and switching off | `sb_...` |
| `audio.c` | tones on the two speakers, and simple tunes | `audio_...` |
| `filesystem.c`, `clib.c`, `sdcard.c`, `diskio.c`, `fatfs/` | the card, as files | `fopen`, `fprintf`... |
| `serial.c` | the serial line on the USB-C port | `serial_...` |
| `onboard_led.c` | the Pico's own LED | `led_set` |

All of them are built into every program, used or not, and they depend on each other, so keep the whole folder.

## Starting a program of your own

The starter as it comes is a demonstration: `main.c` runs a command prompt, `commands.c` has the commands, `songs.c` has tunes for them and `tests.c` has tests. A program of your own keeps the drivers and loses those four. These commands make a new program called `batmon`, from the same release as chapter 20:

```
cd ~/pico
git clone --branch v0.18 https://github.com/BlairLeduc/picocalc-text-starter batmon
cd batmon
rm commands.c commands.h songs.c songs.h tests.c tests.h
sed -i '/^        commands\.[ch]$/d; /^        songs\.[ch]$/d; /^        tests\.[ch]$/d' CMakeLists.txt
sed -i 's/picocalc-text-starter/batmon/g' CMakeLists.txt
```

- The first `sed` takes the deleted files out of the list in `CMakeLists.txt`, which names every file the program is built from. Editing the list by hand does the same: delete the six lines that name them.
- The second `sed` gives the program its name. `CMakeLists.txt` names the program in about a dozen places, starting with `project(picocalc-text-starter ...)` and `add_executable(picocalc-text-starter ...)`, and they must all agree. With them changed, the build makes `batmon.uf2`.
- For chapter 20's `hello`, it's the same two `sed` commands in the `hello` folder with `hello` in place of `batmon`, and the build makes `hello.uf2`.
- **Choose a name the shell doesn't already use.** Its own commands come first: a program called `battery` would never run, because typing `battery` gets the shell's battery command instead (chapter 7). That's why this one is `batmon`.
- On a Mac, `sed -i` needs an empty name after it: `sed -i ''`.

One thing has to be added back. The keyboard, sound and serial drivers share a flag, `user_interrupt`, which the **Brk** key (Shift+Esc) sets, and the demonstration defines it in `commands.c`. Without that file, the program has to define it itself, or the build stops with ``undefined reference to `user_interrupt'``. The line is in the example below.

The starter also builds with `-Wall -Werror`: every warning stops the build. That's deliberate, and worth keeping. A warning in C on a machine with no guard rails is usually a fault that hasn't happened yet.

## The example: a battery monitor

This program shows the battery's charge as a number and a bar, lets you change the screen's brightness, writes readings to a file on the card, and beeps. It's small, but it uses every driver most programs need. Put it in `main.c` in the `batmon` folder, replacing what's there:

```c
#include <stdio.h>

#include "pico/stdlib.h"
#include "drivers/picocalc.h"
#include "drivers/keyboard.h"
#include "drivers/lcd.h"
#include "drivers/southbridge.h"
#include "drivers/audio.h"
#include "picocalc_shell.h"

// The drivers set this when Brk (Shift+Esc) is pressed. The demo
// defined it in commands.c; without that file, the program must.
volatile bool user_interrupt = false;

// A bar beside the title, drawn as pixels: 2 pixels for each percent.
static void show_bar(int percent)
{
    lcd_solid_rectangle(0x4208, 80, 1, 200, 8);              // dark grey: empty
    lcd_solid_rectangle(0x07E0, 80, 1, percent * 2, 8);      // green: full
}

// The bottom row: battery, charging and screen brightness, in reverse video.
static void show_status(void)
{
    int raw = sb_read_battery();
    show_bar(raw & 0x7F);
    printf("\0337\033[32;1H\033[7m Battery %3d%%  %-8s  Screen %3d \033[K\033[0m\0338",
           raw & 0x7F, (raw & 0x80) ? "charging" : "", sb_read_lcd_backlight());
}

// Add a line to /battery.txt on the card.
static void log_reading(void)
{
    FILE *f = fopen("/battery.txt", "a");
    if (f == NULL)
    {
        printf("Can't open /battery.txt\n");
        return;
    }
    fprintf(f, "%llu s: %d%%\n", time_us_64() / 1000000, sb_read_battery() & 0x7F);
    fclose(f);
    printf("Logged.\n");
}

static void set_screen(int change)
{
    int level = sb_read_lcd_backlight() + change;
    if (level < 16) level = 16;
    if (level > 255) level = 255;
    sb_write_lcd_backlight(level);
}

int main()
{
    picocalc_init();

    printf("\033[?25l\033[2J\033[3;31r");         // no cursor, clear, rows 3 to 31 scroll
    printf("\033[1;1H\033[1mBattery\033[0m");
    printf("\033[2;1HUp/Down: screen  L: log  B: beep  Esc");
    printf("\033[3;1H");

    absolute_time_t next = get_absolute_time();
    for (;;)
    {
        if (time_reached(next))                  // once a second
        {
            show_status();
            next = make_timeout_time_ms(1000);
        }

        if (!keyboard_key_available())
        {
            sleep_ms(20);
            continue;
        }

        uint16_t event = keyboard_get_event();   // the key, and Ctrl, Shift... in the upper bits
        uint8_t key = event & 0xFF;

        if (key == KEY_ESC)                      // Esc, or Ctrl+Esc: back to the shell
        {
            break;
        }
        else if (key == KEY_UP)
        {
            set_screen(+16);
        }
        else if (key == KEY_DOWN)
        {
            set_screen(-16);
        }
        else if (key == 'l' || key == 'L')
        {
            log_reading();
        }
        else if (key == 'b' || key == 'B')
        {
            audio_play_sound_blocking(880, 880, 100);
        }
        show_status();
    }

    printf("\033[r\033[2J\033[?25h");             // whole screen scrolls, cursor back
    if (!picocalc_shell_exit())                  // only returns if it can't
        printf("No shell. Turn the PicoCalc off and on.\n");
    return 0;
}
```

Build it as in chapter 20, in a `build` folder inside `batmon`:

```
cd ~/pico/batmon
mkdir build
cd build
cmake -DPICO_BOARD=pico2_w ..
make -j4
```

Copy `batmon.uf2` to `/pico2-apps/` on the card and type `batmon` at the shell. The title and the bar stay at the top, the status row stays at the bottom, and each **L** adds a line between them, scrolling when the space is full. **Esc** goes back to the shell, and so does **Ctrl+Esc**, as chapter 24 asks of every program. `/battery.txt` on the card has the readings.

The rest of the chapter takes the drivers one at a time, using this program as the example.

## The screen as a terminal

`printf` writes to the screen as if it were a terminal, and the display driver understands the escape codes that VT100-style terminals do. That's most of what a text program needs, with no graphics code at all. The screen is **32 rows of 40 columns**, counted from 1 in escape codes.

| Code | Name | Does | In the example |
| --- | --- | --- | --- |
| `\033[2J` | ED | clears the screen | at the start and the end |
| `\033[row;colH` | CUP | moves to a row and column | to the title, the help and the status row |
| `\033[top;bottomr` | DECSTBM | scrolls only rows top to bottom; `\033[r` puts it back | rows 3 to 31 scroll, rows 1, 2 and 32 stay put |
| `\0337`, `\0338` | DECSC, DECRC | saves the cursor's place, and goes back to it | the status row is written without losing the place below |
| `\033[K` | EL | clears to the end of the row | the status row's tail |
| `\033[1m`, `\033[7m`, `\033[4m`, `\033[0m` | SGR | bold, reverse, underline, all off | the title, the status row |
| `\033[31m` ... `\033[37m`, `\033[38;5;nm`, `\033[38;2;r;g;bm` | SGR | colours: eight, 256, or any | |
| `\033[?25l`, `\033[?25h` | DECTCEM | hides the cursor, and shows it | a program with no typing doesn't need one |
| `\033[?4264h`, `\033[?4264l` | the starter's own | 64 columns with a narrower font, and back to 40 | |

The names are the terminal makers' short names for the codes, the ones in DEC's manuals: ED is Erase in Display, CUP Cursor Position, DECSTBM Set Top and Bottom Margins, DECSC and DECRC Save and Restore Cursor, EL Erase in Line, SGR Select Graphic Rendition, and DECTCEM Text Cursor Enable Mode. They're the words to search for when you want the rest of a code's options.

The scrolling region is the trick worth knowing. A title and a status line that stay put, with everything else scrolling between them, is a common layout for a text program, and it's three escape codes.

## The screen as pixels

`lcd.h` is the layer under the terminal, and a program can use it directly for graphics. The screen is 320 by 320 pixels, and colours are 16-bit RGB565: five bits of red, six of green, five of blue, so `0x07E0` is green and `0xF800` red.

- `lcd_solid_rectangle(colour, x, y, width, height)` fills a rectangle. The example's bar is two of them.
- `lcd_blit(pixels, x, y, width, height)` copies a block of pixels from memory to the screen, and `lcd_unblit` copies them back. "Blit" is old graphics slang for copying a block of pixels in one go, from BitBLT, "bit-block transfer", on the Xerox Alto in the 1970s.

The terminal doesn't know about the pixels you draw. If the screen scrolls, they scroll with the text, and a clear wipes them. Draw in the rows that don't scroll, as the example does, or leave the terminal alone while you draw.

A whole screen of pixels in memory takes 320 × 320 × 2 bytes, about 200 KB: two-fifths of a Pico 2's memory, and three-quarters of an original Pico's. Programs that draw a lot keep their picture in fewer bits and send only what changed. zeptoforth's graphics, as its author tabemann describes them in the forum's *Graphical demos for the PicoCalc* thread, keep 8 bits a pixel, and convert each changed piece of a row to RGB565 in a one-row buffer on its way to the screen.

## The keyboard

`getchar()` is enough for most programs: it waits for a key and returns it as a character, with Shift and Ctrl already applied to letters, so Ctrl+C is 3.

For more, `keyboard.h` has the rest:

- `keyboard_key_available()` says whether a key is waiting, without waiting itself. The example uses it to update the status row every second while no key is pressed.
- `keyboard_get_event()` returns the key in the bottom 8 bits and the modifiers above them: `KBD_MASK_CTL`, `KBD_MASK_ALT`, `KBD_MASK_SHL` and `KBD_MASK_SHR` for the two Shifts, and `KBD_MASK_SYM`. That's how a program tells **Ctrl+Esc** from **Esc**.
- The keys that aren't characters have names: `KEY_ESC`, `KEY_UP`, `KEY_DOWN`, `KEY_LEFT`, `KEY_RIGHT`, `KEY_F1` to `KEY_F10`, `KEY_HOME`, `KEY_END`, `KEY_PAGE_UP`, `KEY_PAGE_DOWN`, `KEY_DEL`, `KEY_BREAK` and more.

The driver asks the keyboard's chip for keys on a timer, in the background, and keeps up to 32 of them, so keys typed while the program is busy aren't lost.

If keys do nothing at all, check the keyboard BIOS (chapter 6). The driver is known to work with the official BIOS; the starter's README notes a third-party one that didn't report keys the way the driver expects.

**Brk** (Shift+Esc) is special. As well as arriving as `KEY_BREAK`, it sets `user_interrupt`, and the sound driver stops a tune when it sees it. A program with a long loop can check the flag too, as the demonstration's commands do, and stop.

## The battery, the backlights and switching off

The keyboard's chip (chapter 6) also looks after the battery and both backlights, and `southbridge.h` asks it.

- `sb_read_battery()` gives the charge as a percentage in the bottom 7 bits; the top bit is set while it's charging. The example shows both.
- `sb_read_lcd_backlight()` and `sb_write_lcd_backlight(level)` read and set the screen's brightness, from 0 to 255; `sb_read_keyboard_backlight()` and `sb_write_keyboard_backlight(level)` do the same for the keys. The example keeps the screen at 16 or more: at 0 it's dark, and someone has to find their way back.
- `sb_write_power_off_delay(seconds)` switches the PicoCalc off, and `sb_reset(seconds)` restarts it. Both need keyboard BIOS 1.4 or later, and `sb_is_power_off_supported()` says whether it's there.

## Sound

`audio.h` plays tones on the two speakers, left and right separately.

- `audio_play_sound_blocking(left, right, milliseconds)` plays a tone, in hertz, on each side and waits until it's done. The example's beep is 880 Hz on both, for a tenth of a second.
- `audio_play_sound(left, right)` starts a tone and returns at once; `audio_stop()` stops it, and `audio_is_playing()` says whether one is still going.
- `audio_play_note_blocking` and `audio_play_song_blocking` play notes and tunes. The demonstration's `songs.c` has several to copy from, in the release you cloned.

It's one tone at a time on each side, made by the Pico's PIO. For music from files, see chapter 16.

## The card

The card works through the ordinary C file functions: `fopen`, `fprintf`, `fgets`, `fread`, `fwrite`, `fclose` and the rest. `clib.c` connects them to FatFs, the library that reads the card's FAT file system, and FatFs's own functions (`f_open`, `f_readdir` and so on) are there too, for listing folders.

- Paths start from the top of the card: `/battery.txt`, `/pico2-apps/batmon.uf2`.
- Up to 16 files can be open at once.
- Files the program writes are dated from the shell's clock (chapter 10) on a Pico 2. On an original Pico they're left undated.
- **Close every file before going back to the shell.** `picocalc_shell_exit()` restarts the Pico at once, and doesn't wait for anything to be written. The example closes its file after every line, which is the safest habit for a log.

## The serial line and the LED

`serial.h` drives the Pico's first serial port (UART0, on GP0 and GP1), which reaches a PC through the PicoCalc's USB-C port (chapter 2), at 115200 baud unless `serial_init` says otherwise. `serial_put_char` and `serial_get_char` send and receive a character, and `serial_input_available()` says whether one is waiting. It's the first debugger: messages sent there turn up in a terminal on the PC, while the screen gets on with the program. Chapter 23 has more.

`led_set(true)` and `led_set(false)` switch the Pico's own LED on and off, after `led_init()`. On a Pico W the LED belongs to the radio chip, and the driver deals with that.

## The demonstration, as a reference

The commands and tests you deleted are still the best examples of each driver in use, and the starter's repository keeps them. At the demonstration's own prompt, `battery`, a different command from the shell's, draws the charge as a picture, `backlight` reads and sets both backlights, `beep` and `play` make sound, `box` draws with the terminal's line-drawing characters, `width` switches between 40 and 64 columns, and `dir`, `more` and the other file commands use the card. The tests try each driver harder: `test keyboard` shows the code each key sends, until **Brk**. When this chapter doesn't say how to do something with a driver, `commands.c` or `tests.c` probably does.

Building the starter as it comes, as in chapter 20, also gives you a program to try each driver on a PicoCalc before you write any code for it.

## Going further

- The starter's `docs` folder: a page for each driver, by Blair.
- Chapter 22: picocalc-extras, for screenshots, Bluetooth, Wi-Fi and more, each added to a program like this one.
- Chapter 23: the emulator, and testing.
- Chapter 24: the house rules a program keeps, and how to release it.

*Built and run for this chapter, 30 December 2026: the `batmon` program above, on the text starter v0.18 with Pico SDK 2.3.1 for a Pico 2 W, in PicoCalcEmu 2.25.7 (chapter 23), with its battery set to 73% and to 40% charging. The keys, the scrolling, the bar, the status row, the log file and quitting with Esc and Ctrl+Esc were checked there; the beep and the brightness, which the emulator can't show, were checked on a PicoCalc on 31 December 2026, where it also showed charging and went back to the shell. The rest of the tour is from the starter's sources and Blair's docs for v0.18. zeptoforth's graphics are as tabemann described them in the forum, 30 December 2026, not checked against its source.*
