# Contributing

Thank you for helping. This handbook gets better every time someone says "that step didn't work for me", so no correction is too small.

## How the book is written

The chapters are drafted and reviewed in a working document, tested on real PicoCalcs, and then published here as Markdown. The files in [`chapters/`](chapters/) are that published copy.

That means **chapter text changes come in as issues, not pull requests**, for now. Tell us what's wrong and what it should say; we make the change in the draft, and it comes out here with the next update. You'll be credited (below) either way. Pull requests are welcome for everything else: the starter card's list, the build scripts, and the issue forms.

## Reporting a correction

[Open a correction](../../issues/new?template=correction.yml). The most useful reports say:

- **where:** the chapter and the heading or step number;
- **what happened:** what you did, and what you saw instead;
- **on what:** which Pico is in your PicoCalc (Pico, Pico W, Pico 2, Pico 2 W, Pico Plus 2 W), and the version of the shell or firmware.

If you're not sure whether it's the book or your PicoCalc, report it anyway. Appendix B (Troubleshooting) is built from exactly these reports.

## Chapter 18: your system

Chapter 18 is a map of the other systems that run on a PicoCalc. It follows strict rules, set out at the top of the chapter: it describes and never ranks, every entry has the same parts, and who gets a section is decided by a rule, not by taste.

- **If you're a system's author,** we'd like you to check its entry. Corrections from authors go in as they're given, as long as they stay descriptive.
- **If a system is missing or out of date,** [use the chapter 18 form](../../issues/new?template=chapter-18.yml). It asks for the facts each entry needs: what the system is, who makes it, which boards it runs on, where to get it, its licence and its last release.

Comparisons, rankings and "this one is better" will be politely declined, including for our own programs.

## Proposing a chapter

[OUTLINE.md](OUTLINE.md) is the plan. If you'd like to write one of its chapters, or think a chapter is missing, [propose it](../../issues/new?template=chapter-proposal.yml). Say what it would cover and what you've tested it on. A chapter written by someone else carries their name at the top and in [CREDITS.md](CREDITS.md).

New chapters follow the [style guide](STYLE.md). In short:

- write for someone comfortable with a computer but new to microcontrollers;
- open with a short **Summary.**, number the steps, one action each;
- keep exact versions, sizes and addresses in boxes the reader can skip;
- say what you tested, on which hardware, and when.

## The starter card

The starter card is built from [`starter-card/manifest.toml`](starter-card/manifest.toml). Its rules are in [`starter-card/README.md`](starter-card/README.md). To add, update or drop a program, [open a starter card request](../../issues/new?template=starter-card.yml) or send a pull request that changes the manifest.

## Ground rules

- **Be kind.** Every program and system mentioned here is somebody's spare-time work.
- **Credit people by name** where their work appears.
- **Nothing we can't give away.** No copyrighted ROMs, games or firmware images, and no links to them.
- **Your contribution is licensed like the book.** By sending text or pictures, you agree they're published under [CC BY-SA 4.0](LICENSE); code under [MIT](LICENSE-code).

## Who decides

Chris Torkildson has the last word on what goes in, and answers for it. Claude, the book's other author, drafts and checks. If you disagree with a decision, say so in the issue; we'd rather hear it.
