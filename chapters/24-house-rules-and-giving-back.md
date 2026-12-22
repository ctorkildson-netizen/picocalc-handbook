# Chapter 24: House rules and giving back

*Draft, 20 December 2026.*

**Summary.** A handful of rules make a program feel at home on a PicoCalc: the same keys to leave and to take a screenshot, its files in one folder, a version number it tells you, and a release page with the file and its checksum. Then come the habits that keep everyone’s programs working together: building on other people’s releases rather than copies of their code, and sending your fixes back to them. None of this is required. These are the rules our own programs follow, and why. They’re written for programs in C on the Pico SDK, shared on GitHub, because that’s what ours are. Writing in BBC BASIC, see chapter 19 and Appendices H and I; under another system (chapter 18), that system’s own customs come first.

## The keys

| Key | Does |
| --- | --- |
| **Ctrl+Esc** | leaves the program, back to the shell. If there’s work not saved, it asks first. |
| **Esc** | leaves too, where the program has no other use for it |
| **Shift+F5** | saves a screenshot in `/screenshots` (chapter 12) |

**Ctrl+Esc** is the one to remember: whatever program is running, it gets you out, and it never throws work away without asking. **Esc** on its own is too useful inside programs to promise it everywhere: an editor needs it, and so does a terminal (chapter 13), which passes it on to the computer at the other end.

Two details, for whoever writes the program:

- The keyboard chip sends **Shift+F5** as **F10**, so that’s the key a program looks for. picocalc-extras’ `screenshot/` (chapter 22) does the rest.
- Appendix A’s table says which keys each program uses. A new program that keeps to these three is easy to add to it.

## A folder of its own

A program keeps its settings, saved games and other files in one folder named after it, such as `/viewer/viewer.cfg` or `/ftp/ftp.cfg`. The card’s top folder is for the shell’s own files and for folders, so a card with twenty programs on it stays tidy, and deleting a program’s folder removes all of it. One shared file is the exception: Wi-Fi settings live in `/ntp/ntp.cfg`, the shell’s file (chapter 10), so that you type your network’s name and password once, for use by every program.

## Version numbers

A program says which version it is, on its first screen or its help page, and in its file. Then anyone reporting a problem can say which one they have.

- **Numbers that sort.** 0.1, 0.2 and so on while things still change, and 1.0 when you’d recommend it to a stranger. A change that breaks what other people built on it gets a new first number (1.x to 2.0), so they can see at a glance that moving to it means work.
- **alpha** and **beta** in the name say how far to trust it: alpha, tried by its author; beta, tried by others. Our rule is that a beta isn’t done until it goes a couple of days without a fix.
- **In the file.** The shell’s `uf2info` (chapter 7) reads what a program’s file says about it, without running it. One line in the program’s C code puts the version there:

  ```c
  bi_decl(bi_program_version_string("0.4-alpha"));
  ```

  Another line, from the shell’s header, says the program takes words typed after its name, so `uf2info` can show `arguments yes`:

  ```c
  PICOCALC_SHELL_TAKES_ARGS("myprogram");
  ```

## Releases

A release is a page on GitHub (chapter 8) with the files people need attached, so nobody has to build anything.

1. **Attach the `.uf2`, and a file of checksums.** `MD5SUMS.txt` lists each file’s MD5 (Appendix C), so a download can be checked against it.
2. **Let GitHub build the files.** A workflow that builds the program whenever a release is published means the file always matches the code it says it’s from, with no copying by hand. picocalc-extras’ `programs.yml` is one to copy.
3. **Write notes for the person installing it**: what changed, what was tested and on what, and where each file goes on the card. Then the forum post can just point to them.
4. **Not late at night.** Build one day, and release the next, after a fresh look. Late at night, getting it done starts to matter more than getting it right.

> **Four things borrowed from professional shops.** Companies that ship C add rule books, code reviews and much else. Four of their habits cost a hobby almost nothing:
>
> - **Let the compiler warn you.** Add `target_compile_options(myprogram PRIVATE -Wall -Wextra -Wno-unused-parameter)` after `add_executable`. The last switch silences the commonest false alarm, a callback that doesn’t use all it’s given. Look at what’s left; if a kind of warning only ever cries wolf, switch it off too, because a list of warnings nobody reads hides the one that matters.
> - **Run the tests that work on a PC with sanitizers**: `-fsanitize=address,undefined`. They catch reading past the end of a buffer and using memory after it’s freed, bugs that on a Pico just look like a strange crash weeks later.
> - **Fuzz anything that reads other people’s files**, such as a picture decoder or an ebook reader. A fuzzer such as libFuzzer or AFL++ feeds it millions of broken files, on a PC, and keeps the ones that crash it.
> - **Keep the `.elf` with each release.** It’s the program with its names left in, so the address of a crash can be looked up later.
>
> *calcftp’s first build with warnings on found twelve, none of them a bug: nine unused parameters in callbacks, and three `snprintf` lines the compiler couldn’t prove short enough. That’s normal. The habit pays off the day one is real.*

## Building on other people’s work

Nearly every PicoCalc program stands on someone else’s: Blair’s text starter and shell, the Pico SDK, FatFs, libssh2. How you take them in decides how much work they make later.

- **As a submodule, pinned to a release**, not a copy of their files (chapter 22 shows how). Your program then names exactly which version it was built on, and taking their next release is one command and a rebuild.
- **Take their releases when you make yours.** There’s no need to rush out a release of your own each time one of theirs comes out. picocalc-extras has a workflow, `submodule-tags.yml`, that looks once a week for new releases of its submodules and opens a pull request for each one, with a build as its check. Other repositories can use it with a few lines changed.
- **When you need a fix they haven’t released yet**, pin your own fork’s branch with the fix, say so in your README, and move back to their release as soon as it has it. calcftp did this for faster card writes, from 2 December until Blair’s text starter 0.18 came out with them, on 19 December.

## Giving back

The fixes you make to someone else’s code belong in their code, not just yours. That way everyone who builds on it gets them, and you never have to make them again.

### Reporting a problem

A good report saves its author a day. Say:

- what you did, step by step, from switching on;
- what happened, and what you expected;
- exactly what you had: the PicoCalc’s Pico, each program’s version, the keyboard BIOS (chapter 6), and the card;
- what works, as well as what doesn’t. It often points straight at the cause.

Put it where the author asks: usually the project’s Issues page on GitHub, sometimes the forum. Copy out messages exactly, and add a photo of the screen if words won’t do.

### Sending a fix: a pull request

A pull request offers your change to a project on GitHub, for its author to take or not.

1. **Fork** the project, make a branch, and make **one change** on it. Three small requests are easier to say yes to than one big one.
2. **Keep to the project’s style**, its names, its layout and its comments, even where you’d do it differently.
3. **Test it**, and say how: on which hardware, and what you tried.
4. **Explain why** in the description, not only what: the problem first, then the fix.
5. **Be patient.** Authors are volunteers with lives. If nothing happens for a few weeks, a polite note on the forum is fine; after that, carry on from your fork (above).

Three of ours went into Blair’s text starter 0.18: card reads and writes several blocks at a time, which made uploads to calcftp about 2.7 times as fast; fixed areas of the screen that stay put while the rest scrolls; and tests that check its card code against disk images on a PC. Another, to the LovyanGFX graphics library, stopped Picos hanging while reading back from a screen.

> **Licences.** Keep every licence notice that comes with code you use, and choose one for your own. Pick one that lets people do the most with your code: MIT, BSD or Apache 2.0 let anyone use it in anything, keeping the notice; GPL asks that changed versions stay open too. Code with no licence at all can’t safely be reused, however public it is, so ask its author to add one.

## Going further

- Chapter 22: picocalc-extras, with screenshots, a file picker and the network ready to use.
- Appendix A: every program’s keys.
- GitHub’s own guides to forks and pull requests: [docs.github.com](https://docs.github.com/en/pull-requests).

*Our own rules, as our programs follow them in December 2026. The `uf2info` lines are from shell 1.4’s user guide and header; the pull requests are text starter 0.18’s release notes and LovyanGFX pull request 982, merged 24 October 2026.*
