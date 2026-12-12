#!/usr/bin/env python3
"""Build the starter card from manifest.toml.

    build.py --check     resolve every release and check it, without downloading
    build.py --tree      print the card's tree (for chapter 5)
    build.py             build build/card/ and build/starter-card-<date>.zip

A GITHUB_TOKEN in the environment raises GitHub's rate limit; none is needed otherwise.
"""
import argparse
import datetime
import hashlib
import json
import os
import re
import shutil
import sys
import tomllib
import urllib.error
import urllib.request
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
BUILD = HERE.parent / "build"
API = "https://api.github.com"
RAW = "https://raw.githubusercontent.com"
LICENCE_NAMES = ("LICENSE", "LICENSE.md", "LICENSE.txt", "COPYING", "LICENCE")
# The loader's Petit FatFs reads only 8.3 names: the root and the programs folder.
NEEDS_8_3 = re.compile(r"^(?:[^/]+|pico2-apps/[^/]+)$")
NAME_8_3 = re.compile(r"^[A-Za-z0-9_\-]{1,8}(?:\.[A-Za-z0-9_\-]{1,3})?$")


class CardError(Exception):
    pass


def _get(url, accept="application/vnd.github+json"):
    req = urllib.request.Request(url, headers={"Accept": accept, "User-Agent": "picocalc-handbook-starter-card"})
    token = os.environ.get("GITHUB_TOKEN")
    if token and url.startswith(API):
        req.add_header("Authorization", f"Bearer {token}")
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read()


def api(path):
    return json.loads(_get(f"{API}{path}"))


def download(url):
    return _get(url, accept="application/octet-stream")


def load_manifest(path=HERE / "manifest.toml"):
    data = tomllib.loads(Path(path).read_text(encoding="utf-8"))
    programs = data.get("program", [])
    for p in programs:
        for key in ("name", "repo", "tag", "tier", "status", "licence"):
            if key not in p:
                raise CardError(f"{p.get('name', '?')}: no {key} in the manifest")
        if p["tier"] not in ("core", "app"):
            raise CardError(f"{p['name']}: tier must be core or app")
        if p["status"] not in ("in", "waiting"):
            raise CardError(f"{p['name']}: status must be in or waiting")
        if p["tier"] == "core" and p["tag"] == "latest" and p["status"] == "in":
            raise CardError(f"{p['name']}: a core program is pinned to a tag, never latest")
        if not p.get("file"):
            raise CardError(f"{p['name']}: no files")
    return programs


def name_problems(programs):
    """Card paths that break the 8.3 rule, or that two programs both claim."""
    problems, seen = [], {}
    for p in programs:
        for f in p["file"]:
            to = f["to"]
            if to in seen:
                problems.append(f"{to}: claimed by both {seen[to]} and {p['name']}")
            seen[to] = p["name"]
            if NEEDS_8_3.match(to) and not NAME_8_3.match(to.rsplit("/", 1)[-1]):
                problems.append(f"{to} ({p['name']}): the loader needs an 8.3 name here")
    return problems


def resolve(program):
    """The release a program's entry points at, as GitHub describes it."""
    repo, tag = program["repo"], program["tag"]
    try:
        if tag != "latest":
            return api(f"/repos/{repo}/releases/tags/{tag}")
        for rel in api(f"/repos/{repo}/releases?per_page=30"):
            if rel.get("draft"):
                continue
            if rel.get("prerelease") and not program.get("prerelease", False):
                continue
            return rel
    except urllib.error.HTTPError as e:
        raise CardError(f"{program['name']}: {repo} {tag}: GitHub says {e.code}") from e
    raise CardError(f"{program['name']}: {repo} has no release the manifest allows")


def check_release(program, release):
    """Problems with one resolved release: missing assets."""
    have = {a["name"].lower() for a in release.get("assets", [])}
    return [
        f"{program['name']} {release['tag_name']}: no asset {f['asset']} (it has: {', '.join(sorted(have)) or 'none'})"
        for f in program["file"]
        if f["asset"].lower() not in have
    ]


def fetch_licence(program, tag):
    for name in LICENCE_NAMES:
        try:
            return download(f"{RAW}/{program['repo']}/{tag}/{name}")
        except urllib.error.HTTPError as e:
            if e.code != 404:
                raise
    raise CardError(f"{program['name']} {tag}: no licence file in the repository")


def tree(programs):
    lines = set()
    for p in programs:
        if p["status"] == "in":
            lines.update(f"/{f['to']}" for f in p["file"])
    for f in (HERE / "files").rglob("*"):
        if f.is_file():
            lines.add("/" + f.relative_to(HERE / "files").as_posix())
    lines.add("/MANIFEST.txt")
    lines.update(f"/licences/{p['repo'].split('/')[1].lower()}.txt" for p in programs if p["status"] == "in")
    return sorted(lines, key=lambda s: (s.count("/") > 1, s.lower()))



def check(programs):
    problems = name_problems(programs)
    resolved = {}
    for p in programs:
        if p["status"] != "in":
            print(f"  waiting  {p['name']}")
            continue
        try:
            rel = resolve(p)
        except CardError as e:
            problems.append(str(e))
            continue
        resolved[p["name"]] = rel
        problems += check_release(p, rel)
        pin = "pinned" if p["tag"] != "latest" else "latest"
        print(f"  {p['tier']:<5}    {p['name']}: {rel['tag_name']} ({pin})")
    return problems, resolved


def build(programs, resolved, date):
    card = BUILD / "card"
    if card.exists():
        shutil.rmtree(card)
    shutil.copytree(HERE / "files", card)
    (card / "licences").mkdir()
    manifest = [
        "The PicoCalc Unofficial Handbook: starter card",
        f"Built {date}. Every program below is a tagged release.",
        "",
    ]
    lock = {"date": date, "programs": []}
    for p in programs:
        if p["status"] != "in":
            continue
        rel = resolved[p["name"]]
        assets = {a["name"].lower(): a for a in rel["assets"]}  # BOOT2350.uf2 or .UF2
        entry = {"name": p["name"], "repo": p["repo"], "tag": rel["tag_name"], "licence": p["licence"], "files": []}
        manifest.append(f"{p['name']}  {rel['tag_name']}  ({p['licence']})")
        manifest.append(f"  {rel['html_url']}")
        for f in p["file"]:
            data = download(assets[f["asset"].lower()]["browser_download_url"])
            dest = card / f["to"]
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(data)
            digest = hashlib.sha256(data).hexdigest()
            entry["files"].append({"to": f["to"], "sha256": digest, "bytes": len(data)})
            manifest.append(f"  /{f['to']}  sha256 {digest}")
        (card / "licences" / f"{p['repo'].split('/')[1].lower()}.txt").write_bytes(fetch_licence(p, rel["tag_name"]))
        manifest.append("")
        lock["programs"].append(entry)
    (card / "MANIFEST.txt").write_text("\n".join(manifest), encoding="utf-8", newline="\r\n")
    (BUILD / "starter-card.lock.json").write_text(json.dumps(lock, indent=2) + "\n", encoding="utf-8")
    out = BUILD / f"starter-card-{date}.zip"
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
        for f in sorted(card.rglob("*")):
            if f.is_file():
                z.write(f, f.relative_to(card).as_posix())
    return out


def versions(lock):
    """What decides whether a new card is needed: each program's tag."""
    return {p["name"]: p["tag"] for p in lock["programs"]}


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--check", action="store_true", help="resolve and check, without downloading")
    ap.add_argument("--tree", action="store_true", help="print the card's tree")
    ap.add_argument("--since", type=Path, help="a previous card's lock file: build only if a version changed")
    args = ap.parse_args(argv)

    programs = load_manifest()
    if args.tree:
        print("\n".join(tree(programs)))
        return 0

    problems, resolved = check(programs)
    for p in problems:
        print(f"PROBLEM  {p}")
    if problems:
        return 1
    if args.check:
        print("All good.")
        return 0

    if args.since and args.since.exists():
        before = versions(json.loads(args.since.read_text(encoding="utf-8")))
        now = {name: rel["tag_name"] for name, rel in resolved.items()}
        if before == now:
            print("Nothing changed since the last card; no new card.")
            return 0
    date = datetime.date.today().isoformat()
    print(build(programs, resolved, date))
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except CardError as e:
        print(f"PROBLEM  {e}")
        sys.exit(1)
