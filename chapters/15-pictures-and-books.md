# Chapter 15: Pictures and books

*Draft, 12 December 2026.*

**Summary.** The PicoCalc's screen is small, but sharp and bright, and good for a photo or a novel. This chapter covers the picture viewer, which shows photos and runs slide shows, and PicoPub, which reads ebooks straight from the card. Both are by this book's authors. Then the whole of Wikipedia, offline, with geoffwolf98’s PicoWikiGuide. It ends with where to find books, and the other readers there are.

## Pictures

The picture viewer shows JPEG, PNG and BMP pictures from the card, fitted to the screen. Get `viewer.uf2` from the Releases page of [the viewer](https://github.com/ctorkildson-netizen/picocalc-viewer), copy it into `/pico2-apps`, and put your pictures in a folder called `/pictures`. Folders inside it are fine. Then:

```
viewer
```

The viewer opens with a list of the folder: folders first, then pictures, with a small preview of each one on the right as you move down the list. **Enter** opens a picture, and then:

| Key | Does |
| --- | --- |
| **Right** or **Space** | the next picture |
| **Left** | the one before |
| **Tab** | ten ahead |
| **r** | turn it a quarter, clockwise |
| **+** and **−** | brighter or darker |
| **s** | a slide show, from here |
| **?** | the keys |
| **Esc** | back to the list, and from the list, back to the shell |

The release comes with a `samples` folder, with one picture of each kind. Photos taken in portrait or landscape are turned the right way up by themselves, from the note the camera keeps of which way it was held.

### Slide shows, and a picture frame

**s** starts a slide show of the folder, each picture for ten seconds, and any key but the arrows stops it. A folder is a slide show's playlist, so a folder each for Christmas or a holiday does the job.

A file `/viewer/viewer.cfg` changes the details:

```
delay = 20                   # seconds for each picture
order = shuffle              # a random order, each picture once
folder = /pictures/Christmas # the folder to start in
autostart = yes              # start the show at once
```

With `autostart = yes`, the slide show starts as soon as you run `viewer`, and the PicoCalc is a picture frame. Keep it on its charger.

> **Not from `/etc/profile`.** It's tempting to put `viewer`, or `picopub`, as the last line of `/etc/profile`, so it starts when you switch on. Don't: the shell runs that file every time it starts, including each time it comes back from a program, so leaving the program starts it again, and again. If it happens, press Esc quickly as the shell starts, while it checks the program before starting it: that stops the program and the rest of `/etc/profile`, and leaves you at the prompt to take the line out.

### Pictures that load slowly, or not at all

A photo straight from a camera, 4000 by 3000, takes two or three seconds. A big PNG takes much longer, because PNGs can't be shrunk as they load, so save big pictures as JPEGs. A picture made to the screen's size, 320 by 320, shows in a blink, and if you're putting a lot of photos on the card, shrinking them first on a computer saves space as well as time.

Three kinds it can't show, and says so: progressive JPEGs, which some web pages use; interlaced or 16-bit PNGs; and compressed BMPs, such as the screenshots PicoMite makes (chapter 12). Opening one in a PC's picture editor and saving it again as an ordinary JPEG or PNG fixes it.

## Books

PicoPub reads ebooks straight from the card: EPUB, the usual format for ebooks, as well as plain text (`.txt`) and web pages (`.htm`, `.html`). Nothing needs converting on a computer first. Get `picopub.uf2` from the Releases page of [PicoPub](https://github.com/ctorkildson-netizen/picopub), copy it into `/pico2-apps`, and put your books in a folder called `/books`. Then:

```
picopub
```

Each release has two books to start with, `sample-books.zip`: Edgar Rice Burroughs's *A Princess of Mars* and Mark Twain's *A Connecticut Yankee in King Arthur's Court*. Unzip it onto the card, and they land in `/books`.

The list of books shows the first 24 characters of each name, in order, so name your books the same way each time. **Author - Title** works well: `Gibson, William - Neuromancer.epub`. The panel on the right shows the whole title, when you last read the book, and the page you reached.

| Key | Does |
| --- | --- |
| **Space**, **Right** or **Down** | the next page |
| **Left** or **Up** | the page before |
| **<** and **>** | ten pages back or forward |
| **C** | the contents, to choose a chapter |
| **G** | go to a page by number |
| **/** | find words; **/** and **Enter** again for the next place |
| **+** and **−** | larger and smaller text |
| **I** | dark text on light, or light on dark |
| **?** | the keys |
| **Esc** | back to the list of books, and from the list, back to the shell |

You never need to save your place. PicoPub remembers it two seconds after each page turn, so you can just switch the PicoCalc off, and the next time you start PicoPub it opens the book at that page. If you forget to switch off, PicoPub does it for you after ten minutes, with keyboard BIOS 1.4 or later (chapter 6).

The first time you open a book, PicoPub takes a few seconds to get it ready, and keeps what it worked out in `/books/.picopub`. It keeps paragraphs, headings, italic and bold. Pictures show as the text phrase " *\[illustration\]"*. Books locked with DRM, the copy protection on most bought ebooks, can't be read, and PicoPub says so. This includes books meant for the Kindle. Neither can PDFs, or books in alphabets other than the Latin one.

## Where to find books

- **[Project Gutenberg](https://www.gutenberg.org/)** has over 75,000 free ebooks whose copyright has run out in the United States. Each book comes in several kinds of EPUB; the one marked **no images, older E-readers** is the smallest, and the PicoCalc loses nothing by it.
- **[Standard Ebooks](https://standardebooks.org/)** takes books from Project Gutenberg and others whose copyright has run out, and makes careful new editions of them, free.
- **[Open Library](https://openlibrary.org/)**, run by the Internet Archive, has millions of books. Those whose copyright has run out can be downloaded as EPUBs; the ones it lends come locked, and won't open in PicoPub.
- **Your own books**, if they're EPUBs without DRM. Many publishers and authors sell them that way. [Calibre](https://calibre-ebook.com/), a free program for computers, converts other unlocked formats to EPUB.

Chapter 9 shows how to get them onto the card.

## Wikipedia, offline

PicoWikiGuide, by geoffwolf98, puts Wikipedia on the card: a search box, articles you can scroll through, links you can follow, a history and favourites, and even pictures, in colour. It needs no Wi-Fi, because everything is on the card, but the articles have to be converted on a computer first. It isn’t one of ours.

To try it, get two files from the Releases page of [PicoWikiGuide](https://github.com/geoffwolf98/picowikiguide): `picowikiguide-VERSION.uf2` and `PicoWikiGuide-VERSION-card.zip`.

1. Copy the `.uf2` into `/pico2-apps`, and rename it `picowikiguide.uf2`, so it’s easy to type.
2. Unzip the zip onto the card’s top folder. It holds `PWGSTATE.DAT` and a folder `TOP100`: a hundred of Wikipedia’s most-read articles, with pictures, in about 26 MB. Both must be in the top folder, not a folder of their own.
3. In the shell:

```
picowikiguide
```

| Key | Does |
| --- | --- |
| **F1** | search: type a few letters, then pick from the list |
| **Up** and **Down** | scroll a line; **Space** and **B** a screen |
| **Left** and **Right** | the link before or after on the page; **Enter** follows it |
| **Esc** or **Backspace** | back to the page before |
| **F2** | history and favourites; **\*** marks a page as a favourite |
| **F3** | an article at random |
| **F5** | help, and which wiki is open |

It has no quit key of its own. **Shift+M** on its help screen (**F5**) goes back to the UF2 Loader, and switching off and on brings back the shell. It remembers the page you were on, and after five minutes with no key pressed, it switches the PicoCalc off by itself.

> **The whole of Wikipedia.** PicoWikiGuide’s `zimprep` turns any of Kiwix’s ZIM files (Wikipedia and many other wikis, offline) into its own format. It runs on Linux, and for English Wikipedia its README gives 26 GB without pictures, which fits a 32 GB card, or 87 GB with colour pictures, which needs a 128 GB card. Either takes under an hour on a fast PC. The card must be FAT32 (chapter 5).

*Tried in PicoCalcEmu 2.15.0 with PicoWikiGuide 1.1.4 and its TOP100 card, 19 December 2026: it starts, lists the articles and searches as you type. Sizes and keys from its README.*

## Other readers

- **astennumero's PicoCalc eBook Reader**, from October 2025, came first. It reads books converted on a computer to its own `.book` format, by a converter for Windows that comes with it. It's for the Pico 2 W: [github.com/A-I-nstein/PicoCalc-eBook-Reader](https://github.com/A-I-nstein/PicoCalc-eBook-Reader).
- **Inside other systems** (chapter 18): RPPicoOS has an e-book reader of its own, and Picoware a picture viewer.

## Going further

- Chapter 7: `/etc/profile`, and why it runs at every return to the shell.
- Chapter 9: getting pictures and books onto the card.
- Chapter 12: screenshots, which the viewer can show.
- The README of each, for the details: [the viewer](https://github.com/ctorkildson-netizen/picocalc-viewer) (`VIEWER.TXT`) and [PicoPub](https://github.com/ctorkildson-netizen/picopub).

*From the viewer's VIEWER.TXT (0.9.1-beta, 31 October 2026), PicoPub's README (1.0, 10 December 2026), the pages of Project Gutenberg, Standard Ebooks and Calibre, and astennumero's post on the forum, December 2026. PicoPub opening at the page after switching off and on was checked by Chris in December 2026.*
