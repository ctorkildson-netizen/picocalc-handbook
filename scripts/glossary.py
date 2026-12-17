#!/usr/bin/env python3
"""Build Appendix C, the glossary, from glossary/terms.txt.

Each entry gets the chapters where its term is used most: up to four,
counted across the book, listed in the book's order. Run it before
building the book, or let scripts/build-epub.sh run it.

  scripts/glossary.py            write chapters/appendix-c-glossary.md
  scripts/glossary.py --plain    print the same text with plain references
  scripts/glossary.py --check    report terms found in no chapter
"""
import glob
import os
import re
import sys
import unicodedata

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TERMS = os.path.join(ROOT, "glossary", "terms.txt")
OUT = os.path.join(ROOT, "chapters", "appendix-c-glossary.md")
MAX_REFS = 4
SKIP = ("00-foreword.md", "appendix-c-glossary.md")

INTRO = """# Appendix C: Glossary

*Draft, {date}.*

**Summary.** The words this book uses that a newcomer might not know, each in a sentence or two. Every entry ends with the chapters where the word matters most, up to four, in the book's order. A script finds them by counting where each word is used, leaving out passing mentions, so they stay right as the chapters change. Words for keys are in Appendix A.
"""


def parse_terms(path):
    entries, cur = [], None
    for line in open(path, encoding="utf-8"):
        line = line.rstrip("\n")
        if line.startswith("# ") or line == "#":
            continue
        if line.startswith("## "):
            cur = {"term": line[3:].strip(), "match": None, "case": True,
                   "refs": None, "see": None, "text": []}
            entries.append(cur)
            continue
        if cur is None or not line.strip():
            continue
        key, _, val = line.partition(":")
        if key in ("match", "case", "refs", "see") and val.startswith(" "):
            val = val.strip()
            if key == "case":
                cur["case"] = val != "no"
            else:
                cur[key] = val
        else:
            cur["text"].append(line.strip())
    return entries


def chapters():
    """(path, label, anchor, title) for each chapter, in book order."""
    files = sorted(glob.glob(os.path.join(ROOT, "chapters", "[0-9][0-9]-*.md")))
    files += sorted(glob.glob(os.path.join(ROOT, "chapters", "appendix-*.md")))
    out = []
    for f in files:
        if os.path.basename(f) in SKIP:
            continue
        title = open(f, encoding="utf-8").readline().lstrip("# ").strip()
        m = re.match(r"(Chapter (\d+)|Appendix ([A-Z]))", title)
        if not m:
            continue
        label = m.group(2) or m.group(3)
        out.append((f, label, anchor(title), title))
    return out


def anchor(title):
    """The identifier pandoc gives a heading."""
    s = unicodedata.normalize("NFKD", title).lower()
    s = "".join(c for c in s if c.isalnum() or c in " _-.")
    s = re.sub(r"\s+", "-", s.strip())
    return s.lstrip("0123456789-.") or "section"


def count(entry, text):
    pat = entry["match"] or re.escape(entry["term"])
    flags = 0 if entry["case"] else re.IGNORECASE
    return len(re.findall(pat, text, flags))


def refs_for(entry, chaps, texts):
    if entry["refs"] == "none" or entry["see"]:
        return []
    if entry["refs"]:
        want = [r.strip() for r in entry["refs"].split(",")]
        return [c for c in chaps if c[1] in want]
    counts = [(count(entry, texts[c[0]]), i, c) for i, c in enumerate(chaps)]
    hits = sorted((x for x in counts if x[0]), key=lambda x: (-x[0], x[1]))
    if not hits:
        return []
    # A passing mention doesn't count where the word has a real home:
    # keep chapters with at least a quarter as many uses as the busiest.
    floor = max(1, -(-hits[0][0] // 4))
    hits = [h for h in hits if h[0] >= floor]
    keep = sorted(hits[:MAX_REFS], key=lambda x: x[1])
    return [c for _, _, c in keep]


def join(words):
    return words[0] if len(words) == 1 else ", ".join(words[:-1]) + " and " + words[-1]


def format_refs(refs, plain):
    def link(c):
        return c[1] if plain else "[{}](#{})".format(c[1], c[2])
    ch = [link(c) for c in refs if c[1].isdigit()]
    ap = [link(c) for c in refs if not c[1].isdigit()]
    parts = []
    if ch:
        parts.append(("Chapter " if len(ch) == 1 else "Chapters ") + join(ch))
    if ap:
        parts.append(("Appendix " if len(ap) == 1 else "Appendices ") + join(ap))
    return "*" + "; ".join(parts) + ".*" if parts else ""


def sort_key(term):
    m = re.match(r"[\d.]+", term)
    if m:
        return (0, float(m.group(0).rstrip(".")), term)
    return (1, 0, term.lower())


def letter(term):
    c = term[0].upper()
    return "0–9" if c.isdigit() else c


def build(plain=False, date="17 December 2026"):
    entries = parse_terms(TERMS)
    chaps = chapters()
    texts = {c[0]: open(c[0], encoding="utf-8").read() for c in chaps}
    lines = [INTRO.format(date=date)]
    current = None
    for e in sorted(entries, key=lambda e: sort_key(e["term"])):
        if letter(e["term"]) != current:
            current = letter(e["term"])
            lines.append("### " + current + "\n")
        if e["see"]:
            lines.append("**{}.** See *{}*.\n".format(e["term"], e["see"]))
            continue
        body = " ".join(e["text"])
        refs = format_refs(refs_for(e, chaps, texts), plain)
        lines.append("**{}.** {}{}\n".format(e["term"], body, " " + refs if refs else ""))
    lines.append("*The definitions are written from this book's own chapters; the chapter references are counted by `scripts/glossary.py` each time the book is built.*\n")
    return "\n".join(lines)


def check():
    entries = parse_terms(TERMS)
    chaps = chapters()
    texts = {c[0]: open(c[0], encoding="utf-8").read() for c in chaps}
    bad = 0
    names = {e["term"] for e in entries}
    for e in entries:
        if e["see"] and e["see"] not in names:
            print("see: no such entry:", e["term"], "->", e["see"]); bad += 1
        elif not e["see"] and e["refs"] != "none" and not refs_for(e, chaps, texts):
            print("not found in any chapter:", e["term"]); bad += 1
    return bad


if __name__ == "__main__":
    if "--check" in sys.argv:
        sys.exit(1 if check() else 0)
    text = build(plain="--plain" in sys.argv)
    if "--plain" in sys.argv:
        sys.stdout.write(text)
    else:
        open(OUT, "w", encoding="utf-8").write(text)
        print(OUT)
