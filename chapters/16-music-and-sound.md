# Chapter 16: Music and sound

*Draft, 12 December 2026.*

**Summary.** The PicoCalc has two small speakers, a headphone socket and a volume wheel, and it can play music from the card: recordings, tracker modules, Commodore 64 tunes and MIDI files. This chapter says what to expect from its sound, then covers simimod, the most complete player, and the other ways to play and make music.

## What to expect

The PicoCalc makes its sound the simplest way a Pico can. A program switches two pins on and off very fast, and how long each stays on sets the level; the pulses are smoothed into sound before they reach the speakers. simimod, below, switches them 146,000 times a second, which gives 10 bits a sample, against a CD's 16: clean enough for chip music, speech and podcasts, a little thin for an orchestra. Think of a good 1990s sound card, not a hi-fi.

- **The speakers**, each smaller than a fingernail, sit inside the top corners of the case, with no holes in front of them. They're fine for game sounds and a tune in a quiet room.
- **Headphones** sound much better, and in stereo. Plug them into the socket on the top edge, which silences the speakers.
- **The volume wheel**, at the top left corner, turns the sound up and down. With the wheel very low, one channel can drop out; turn it up, and the program's own volume down. At full volume, it costs a little battery.

## Playing music

To play the music you have, MP3s, FLACs and the rest, use simimod. It plays through Bluetooth headphones too, on a Pico 2 W. For a library of MP3s browsed like an iPod, there's PicoPod. PicoMite and Picoware can play music too (below).

### simimod

simimod, by geoffwolf98, plays almost everything: tracker modules (`.mod`, `.s3m`, `.xm`, `.it`), Commodore 64 SID tunes (`.sid`), MIDI files (`.mid`), and recordings (`.mp3`, `.flac`, `.wav`). It shows the cover of an album when it can find one, and it has a tracker for writing music of its own (below).

Get `simimod-0.13.11.uf2`, or the newest, from the Releases page of [simimod](https://github.com/geoffwolf98/simimod). Rename it `simimod.uf2`, so it's easy to type, and copy it into `/pico2-apps`. Put your music in a folder called `SIMIMOD` at the top of the card; folders inside it are fine. Then:

```
simimod
```

| Key | Does |
| --- | --- |
| **Up** and **Down** | move in the list |
| **Enter** | open a folder, or play |
| **Esc** | up a folder; while playing, back to the list, still playing |
| **Space** | pause, and go on |
| **Left** and **Right** | ten seconds back or on (in a module, the previous or next part of the song) |
| **+** and **−** | volume |
| **S** | find a name |
| **F5** | the keys, for the screen you're on |
| **Shift+O** | switch off |
| **Shift+M** | Back to the shell |

Without a key or a tune for five minutes, simimod switches the PicoCalc off. Through headphones, it plays in stereo.

**Bluetooth headphones.** On a Pico 2 W, simimod plays through Bluetooth headphones or a speaker. **Shift+B** opens its Bluetooth page: put the headphones in pairing mode, press **S** to search, choose them with the arrow keys and press **Enter**. It remembers them, and reconnects by itself at the next start. A few gaps while it connects are normal; after that the sound is steady, even for 24-bit FLACs. As everywhere with Bluetooth, the sound runs about 0.2 s behind the screen. Its range is a phone’s: tested against a Samsung Galaxy S25+, the headphones dropped out at the same distance from both.

**MIDI** files hold notes, not sounds: the sounds come from a SoundFont, a `.sf2` file. simimod has a plain one of its own, and a better one, up to about 1.9 MB, can go in the `SIMIMOD` folder. Its README suggests some.

**SID tunes**, the music of Commodore 64 games, are collected by the [High Voltage SID Collection](https://www.hvsc.c64.org/), with some 60,000 of them, free.

> **Why the first play of a big file waits.** The Pico has only 520 KB of memory. simimod copies a big module or a SoundFont into the Pico's spare flash memory the first time it plays it, which takes a few seconds a megabyte, and then plays from there. After another program has run, it may need to copy it again. It checks, so this is only ever a short wait.

### Other players

- **PicoPod**, by yashturkar, is a music player in the style of an iPod, for MP3s: songs, albums and artists to browse, covers, shuffle, repeat and a sleep timer. Its Bluetooth build, `PicoPod-Pico2W-Bluetooth.uf2`, also plays to Bluetooth headphones and speakers on a Pico 2 W, pairing them from its own Settings. Its author calls it an experimental alpha: [github.com/yashturkar/picopod](https://github.com/yashturkar/picopod).
- **PicoMite** plays MP3, WAV, FLAC and MOD files, as above, from a program or straight from the prompt.
- **Picoware** (chapter 18) has an MP3 and WAV player of its own.

> **Bluetooth speakers and headphones.** As of December 2026, two PicoCalc players send their sound to a Bluetooth speaker or headphones: simimod, from 0.13.11, for everything it plays; and PicoPod, for MP3s only, still as an experiment that forgets the pairing each time it restarts.

## Making music

- **simimod's tracker.** **E** on a `.mod` opens it in an editor, and **Ctrl+N** starts a new one. A tracker is the music program of the Amiga and of 1990s games: a grid of notes, one column per instrument, scrolling up as it plays. The PicoCalc's keyboard becomes a piano keyboard, two rows to an octave. **Ctrl+S** saves, and **F5** shows the keys.
- **PicoMite's PLAY.** In PicoMite (chapter 18), `PLAY TONE 440, 440` plays a note, `PLAY SOUND` up to four notes at once on each side in different waveforms, and `PLAY MP3`, `PLAY WAV`, `PLAY FLAC` and `PLAY MODFILE` play files from the card. A BASIC program can make its own music, and play it while the program goes on.

## Which formats to use

The PicoCalc's sound capability can't distinguish a FLAC from a good MP3, so if card space matters, MP3 is the one to use. A FLAC is four or five times the size. To make an MP3 from a FLAC on a computer with ffmpeg:

```
ffmpeg -i "song.flac" -b:a 192k "song.mp3"
```

simimod plays both, so there's nothing to convert unless you want the room. Chapter 9 shows how to get music onto the card.

## Going further

- Chapter 9: getting music onto the card.
- Chapter 11: Bluetooth.
- Chapter 18: PicoMite and Picoware.
- simimod's [README](https://github.com/geoffwolf98/simimod#readme), for every key, the tracker's effects, and how its sound works.

*From simimod's README (0.13.11, 16 December 2026), PicoMite's manual, and the forum's "Music on the PicoCalc" thread, December 2026; simimod 0.12.1 and 0.13.11 tried on a PicoCalc, from the shell, through headphones, and through Sony Bluetooth headphones and a Lumsing Bluetooth speaker.*
