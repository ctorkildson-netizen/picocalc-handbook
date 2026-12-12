# The starter card

A complete SD card for a PicoCalc with an RP2350 board (Pico 2 W, Pico Plus 2 W and the like): the shell, the files its loader needs, and the programs this book uses. Format a card as FAT32 ([chapter 5](../chapters/05-the-sd-card.md)), unzip the latest `starter-card-<date>.zip` from the [releases](../../../releases) onto it, and it's ready.

It doesn't replace the card that came in the box. Keep that one: it's ClockworkPi's, and chapter 5 describes it.

## What's on it

Everything on the card, and where each piece comes from, is listed in [`manifest.toml`](manifest.toml). Each card also carries its own `MANIFEST.txt`: every program's exact version, where it came from, and a SHA-256 checksum for every file, so you can check a card against its release.

## The rules

1. **The manifest is the source.** Nothing goes on the card that isn't in [`manifest.toml`](manifest.toml), and nobody hand-edits a card. The few files the card has of its own (`/etc/profile`, `/home/README.txt`, `/ntp/ntp.cfg.example`) are in [`files/`](files/).
2. **Changes come by pull request.** Anyone can propose adding, updating, pinning or dropping a program, by pull request or with the [starter card form](../../../issues/new?template=starter-card.yml). Chris Torkildson approves them.
3. **Only what the book uses or recommends.** No tests, diagnostics or duplicates.
4. **Released versions only.** Every program comes from a tagged GitHub release, never a branch or a test build. Alpha and beta releases go on only if their entry says `prerelease = true`. A program with no release waits (`status = "waiting"`) until it has one.
5. **Nothing we can't give away.** Every program's licence must allow it to be passed on, and its licence file goes on the card in `/licences/`. No copyrighted ROMs or games; the chapters say where the legal ones come from.
6. **Nothing personal.** No Wi-Fi passwords, hosts, keys or history. Settings files go on as examples (`ntp.cfg.example`) for the reader to fill in.
7. **Two tiers.**
   - **Core** (the shell, the loader, `ntp`, `toshell`): pinned to an exact tag. A core program moves to a new version only after it's been tested on a real PicoCalc.
   - **Apps:** follow their newest release (`tag = "latest"`) unless pinned. An app is pinned if a new release breaks something, and unpinned once it's fixed.
8. **Names the loader can read.** Files in the card's root and in `/pico2-apps/` have 8.3 names (`BOOT2350.UF2`, `calcterm.uf2`), because the loader can't read longer ones. Files in `/BOOTSEL/` are copied from a computer, so they keep the names chapter 4 uses.
9. **Built by machine.** Cards are built by [`build.py`](build.py) on GitHub, never by hand. A new dated card comes out only when a program's version has changed; if nothing changed, no card.
10. **The book follows the card.** Chapter 5's card tree is printed from the manifest (`build.py --tree`), so the two can't drift apart.

## Building it yourself

You need Python 3.11 or later and nothing else.

```
python3 starter-card/build.py --check
python3 starter-card/build.py --tree
python3 starter-card/build.py
```

`--check` finds every release and checks it has the files the manifest names, without downloading anything. `--tree` prints the card's folders and files. With no option, it builds the card in `build/card/` and zips it as `build/starter-card-<date>.zip`.

The build fails, and no card comes out, if a release or one of its files is missing, a name breaks the 8.3 rule, two programs claim the same file, or a program has no licence file.
