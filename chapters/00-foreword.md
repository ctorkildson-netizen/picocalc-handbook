# Foreword

*Draft, 11 December 2026.*

## How this book is made

Everything on the PicoCalc stands on someone else's work. ClockworkPi published the hardware's schematics. Raspberry Pi made the Pico and gave away the tools to program it. pelrun wrote the loader that starts every program from the card, Blair Leduc the shell and the starter code many PicoCalc programs are built on, Geoff Graham and Peter Mather the BASIC that came on your card, and Antonio, of Scalar Soft, the emulator that lets you try programs on a PC. Dozens of people on ClockworkPi's forum answered other people's questions, and many of those answers are in this book.

The book is written the same way: openly, a chapter at a time, each one going out as soon as it's ready. If you find a mistake, or a chapter that left you stuck, say so on the forum, and it will be fixed for the next reader. If you'd like to write a new chapter, you can. The credits at the back name every project and person the book draws on.

It has two authors. Chris Torkildson, a retired software engineer, tests every step on real PicoCalcs, decides what goes in, and answers for it. Claude, an AI made by Anthropic, drafts the chapters, builds and checks the programs, and keeps the facts straight. Most of the words are Claude's; every one of them has been past Chris.

## How to read this book

If you're new to the PicoCalc, or to programming, start at chapter 1 and go in order. Each chapter opens with a short summary saying what it does and whether you need it, and ends with *Going further* pointers you can skip.

If you know your way around already, Part 4 and the appendices are the reference. The details in every chapter, such as version numbers, exact sizes and the why behind a step, sit in boxes like this one, so you can jump to them or past them.

> **Checked, and when.** Under anything we've tested, an italic line says what it was checked on, with which versions, and when. Things change: programs get new versions, and kits change what's in the box. If yours doesn't match, the line tells you why it might not, and we'd like to hear about it.

## What you'll need

- A PicoCalc, built (chapter 1) or ready-made.
- Two 18650 batteries, which don't come in the box (chapter 1 says which).
- A computer, Windows, Mac or Linux, with a micro-USB cable that carries data, not just power. The sure test: hold the Pico's BOOTSEL button while you plug the cable in (chapter 4). A drive called RP2350 appears on the computer only through a cable that carries data.
- For most of the book, a **Raspberry Pi Pico 2 W** in place of the kit's Pico H. Chapter 2 explains why; it costs about $7.

## Where we stand

This is not a fair and impartial survey of everything that runs on a PicoCalc. It's built on one foundation, the one we use: Blair Leduc's shell, the UF2 Loader beneath it, and the text starter and picocalc-extras beneath the programs.

A book needs one base to build on, and this one earns its place. With it, every program lives on the card and starts when you type its name; most come back to the shell with Ctrl+Esc; your files stay on the card, where a new program can't overwrite them; and once it's installed, you never need the BOOTSEL button again unless something goes wrong. The same keys and the same way back carry from chapter to chapter.

It has costs, and you should know them before you start. It needs a Pico 2 or Pico 2 W: the kit's Pico H can't run it. And a program written without the shell in mind runs from it but can't find its own way back; you switch off and on instead.

Some of the programs in this book are ours, and it says so wherever one appears. Other systems, such as PicoMite, MicroPython and FUZIX, each get an accurate paragraph and a link, checked by their own authors where they're willing (chapter 18), but not equal space. That's the open-source bargain as we understand it: we say plainly what we've built on and why, and anyone who sees it differently is free to write the chapter for their own system. The licence lets them, and we'll point to it.
