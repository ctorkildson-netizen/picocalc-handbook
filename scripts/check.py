#!/usr/bin/env python3
"""Checks the book before it's built: every picture and link inside the repo exists,
no export leftovers, every chapter has one title and a Summary."""
import re
import sys
from pathlib import Path

root = Path(__file__).resolve().parent.parent
problems = []

link = re.compile(r"!?\[[^\]]*\]\(([^)\s]+)(?:\s+\"[^\"]*\")?\)")
md_files = sorted(root.glob("*.md")) + sorted((root / "chapters").glob("*.md"))

for f in md_files:
    text = f.read_text(encoding="utf-8")
    rel = f.relative_to(root)
    for m in link.finditer(text):
        target = m.group(1)
        if re.match(r"^[a-z]+:", target) or target.startswith("#"):
            continue
        path = target.split("#")[0].split("?")[0]
        if not path or path.startswith("../../"):  # GitHub pages: issues, releases
            continue
        if not (f.parent / path).resolve().exists():
            problems.append(f"{rel}: link to missing {target}")
    for bad in ("&#", "[image:", "<?claude"):
        if bad in text:
            problems.append(f"{rel}: export leftover {bad!r}")
    if f.parent.name == "chapters":
        titles, fenced = [], False
        for line in text.splitlines():
            if line.lstrip("> ").startswith("```"):
                fenced = not fenced
            elif not fenced and line.startswith("# "):
                titles.append(line)
        if len(titles) != 1:
            problems.append(f"{rel}: {len(titles)} top-level titles, want 1")
        if not f.name.startswith(("00-", "appendix-", "part-")) and "**Summary.**" not in text:
            problems.append(f"{rel}: no **Summary.** paragraph")

# The README's table must list every chapter, so none is left out.
readme = (root / "README.md").read_text(encoding="utf-8")
for f in sorted((root / "chapters").glob("*.md")):
    if f"(chapters/{f.name})" not in readme:
        problems.append(f"README.md: chapter table is missing {f.name}")

for p in problems:
    print(p)
print(f"{len(md_files)} files checked, {len(problems)} problems")
sys.exit(1 if problems else 0)
