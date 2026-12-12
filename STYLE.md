# Style guide

*For everyone who writes a word of the book.*

## Who we're writing for

- **Assumed:** comfortable on a PC, Mac or Linux machine. Downloads, unzips, copies files to a USB stick, has installed third-party software, knows a release page and a file extension when they see one.
- **Not assumed:** a shell or terminal (chapter 7 teaches it), or anything about microcontrollers: BOOTSEL, flash and UF2 are new.
- **Two readers at once.** The newcomer reads the main text. The veteran checks our work in the boxes, where the exact details live. Something that fits neither usually needs explaining better, not a different reader.

## Voice

- Clear and friendly, and still worth reading the second time. Plain words first; the proper term once, named, when the reader will meet it elsewhere.
- What to do, then briefly why.
- When the reader is likely worried (a stuck program, a PicoCalc that won't start), reassure first, then give exact steps.
- Honest about what we've built on (*Where we stand*) and about what we haven't tested.
- No hype, and nothing that only makes sense if you were there.

## Words

- **program** is the everyday word. **firmware** only for the big systems (MicroPython, PicoMite) and the keyboard's BIOS.
- **the Pico** is the board plugged into the mainboard; **a Pico 2 W**, **a Pico Plus 2 W** and so on when it matters which. **the chip**, or **the RP2350** (**RP2040**), is the chip on it. **the keyboard chip** is the STM32 (chapter 6). Not *processor*, *CPU*, *MCU* or *microcontroller* for any of them, except in Appendix G, which explains them. **board** on its own only when comparing kinds of Pico.
- **command**: something the shell does itself (`ls`, `vi`). **system utility**: a small program that looks after the PicoCalc (`btpair`, `toshell`).
- **PicoMite (MMBasic)**, always together.
- Exact names for hardware: Pico 2 W, not "the Pico" when it matters which.
- "the SD card" the first time in a chapter, "the card" after.

## Commands, files and keys

- Every command whole and ready to type, on a line of its own.
- File and folder names as code, with their exact case: `/pico2-apps/`, `BOOT2350.UF2`.
- Keys in bold: **Ctrl+Esc**, **Shift+F5**.
- Use "Press" for keys, "Select" from a picker, and "Type" for text inputs.
- Acronyms should be spelled out on first use followed by the acronym in parentheses: USB Flashing Format (UF2).

## Facts

- Under anything we tested, an italic line saying what, on which hardware and version, and when: *Checked on a Pico 2 W with shell 1.3, December 2026.*
- What comes from someone's documentation and not from our testing says so.
- Version numbers, sizes and addresses go in boxes, not in the main text.
- Sizes as the reader will see them, on the label or the screen (KB, MB, GB, TB). Say whether a size is binary or decimal where it matters; KiB, MiB and GiB only in boxes. Chapter 2 explains the difference once.
- People are credited by name where their work appears. Our own programs are marked as ours.

## A chapter

- Opens with a short paragraph headed **Summary.**: what you'll do, and whether you need to.
- Numbered steps, one action each.
- Details in boxes the reader can skip.
- Ends with *Going further* pointers.

## Spelling

British spelling stays (colour, licence): it's how Claude writes, and Chris likes it. Where a British word could puzzle an American reader by meaning, not just spelling (*torch* for flashlight, *fortnight*), Claude owns up in a short signed aside, *Claude's note*, so the reader knows who to blame.

## Anything not covered here

The [Microsoft Writing Style Guide](https://learn.microsoft.com/en-us/style-guide/welcome/) settles it, except where this page says otherwise (spelling, above).
