#!/usr/bin/env python3
"""Build karabiner.json from the small files in src/.

  config.py build   src/ -> karabiner.json, then install it to ~/.config/karabiner
  config.py pull    copy edits made in the Karabiner app back into src/
  config.py check   report whether src/, karabiner.json and the live config match

src/base.json holds devices and profiles. src/rules/*.json holds the rules of the
first profile. Files load in name order, and earlier rules win.
"""
import json
import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
BASE = HERE / "src/base.json"
BUILT = HERE / "karabiner.json"
LIVE = Path.home() / ".config/karabiner/karabiner.json"


def dump(data):
    return json.dumps(data, indent=4, ensure_ascii=False)


def write(path, text):
    path = path.resolve()  # keep symlinks intact
    tmp = path.with_name(path.name + ".tmp")
    tmp.write_text(text)
    if path.exists():
        os.chmod(tmp, path.stat().st_mode & 0o777)
    os.replace(tmp, path)


def rule_files():
    return [(p, json.loads(p.read_text())) for p in sorted((HERE / "src/rules").glob("*.json"))]


def assemble():
    config = json.loads(BASE.read_text())
    rules = [rule for _, group in rule_files() for rule in group["rules"]]
    config["profiles"][0]["complex_modifications"]["rules"] = rules
    return dump(config)


def build():
    text = assemble()
    if LIVE.exists() and LIVE.read_text() not in (text, BUILT.read_text() if BUILT.exists() else None):
        sys.exit("The live config has edits that src/ does not. Run `config.py pull` first.")
    write(BUILT, text)
    LIVE.parent.mkdir(parents=True, exist_ok=True)
    if LIVE.resolve() != BUILT.resolve() and (not LIVE.exists() or LIVE.read_text() != text):
        write(LIVE, text)
    print("Built and installed karabiner.json")


def pull():
    if BUILT.exists() and assemble() != BUILT.read_text() and LIVE.read_text() != assemble():
        sys.exit("src/ has edits that were never built, and the live config differs. Merge them by hand.")
    config = json.loads(LIVE.read_text())
    mods = config["profiles"][0]["complex_modifications"]
    rules, mods["rules"] = mods["rules"], []
    files = rule_files()
    old = [rule.get("description") for _, group in files for rule in group["rules"]]
    if old != [rule.get("description") for rule in rules]:
        sys.exit("Rules were added, removed, renamed or reordered. Make that change in src/rules by hand.")
    for path, group in files:
        count = len(group["rules"])
        group["rules"], rules = rules[:count], rules[count:]
        write(path, dump(group) + "\n")
    write(BASE, dump(config) + "\n")
    write(BUILT, assemble())
    print("Copied the live config into src/")


def check():
    text = assemble()
    bad = [str(p) for p in (BUILT, LIVE) if not p.exists() or p.read_text() != text]
    if bad:
        sys.exit("Differs from src/: " + ", ".join(bad))
    print("src/, karabiner.json and the live config match")


commands = {"build": build, "pull": pull, "check": check}
if len(sys.argv) != 2 or sys.argv[1] not in commands:
    sys.exit(__doc__)
commands[sys.argv[1]]()
