#!/usr/bin/env python3
"""Compare a vault before and after a Foldwiki step.
usage: check.py plan|fold|undo ORIGINAL VAULT"""
import re, sys, hashlib
from pathlib import Path

step, orig, vault = sys.argv[1], Path(sys.argv[2]), Path(sys.argv[3])
files = lambda r: {str(p.relative_to(r)): p.read_bytes() for p in r.rglob("*") if p.is_file()}
a, b = files(orig), files(vault)
fails = []
LIVE = ("Notes/", "People/", "Projects/", "To-dos.md")
def ok(cond, msg):
    print(("ok   " if cond else "FAIL ") + msg)
    if not cond: fails.append(msg)

if step == "plan":
    ok(a == b, "plan changed nothing")
elif step == "fold":
    values = list(b.values())
    ok(all(v in values for v in a.values()), "every original text still exists unchanged somewhere")
    arch = {k: v for k, v in b.items() if k.startswith("Archive/")}
    gone = [k for k in a if k.startswith("Inbox/") and k not in b]
    ok(bool(gone), f"captures left the inbox ({len(gone)})")
    ok(all(a[k] in arch.values() for k in gone), "each one is in Archive with the same text")
    for k in a:
        if k.startswith(LIVE) and k in b and a[k] != b[k]:
            new = b[k].decode(); lost = [l for l in a[k].decode().splitlines() if l.strip() and l not in new.splitlines() and not l.startswith("related")]
            ok(not lost, f"{k}: earlier lines kept {lost or ''}")
            ok(any("/before/" in p and v == a[k] for p, v in b.items()), f"{k}: copy in before/")
    ok(any(k.startswith("Foldwiki/Runs/") and k.endswith("receipt.md") for k in b), "receipt written")
    names = {Path(k).stem for k in b} | {Path(k).name for k in b} | set(b) | {k[:-3] for k in b if k.endswith(".md")}
    for k, v in b.items():
        if k.startswith(LIVE):
            t = v.decode()
            for l in re.findall(r"\[\[([^\]|#]+)", t):
                ok(l.strip() in names, f"{k}: link [[{l}]] exists")
    ok(a[".obsidian/app.json"] == b[".obsidian/app.json"], ".obsidian untouched")
elif step == "undo":
    now = {k: v for k, v in b.items() if not k.startswith("Foldwiki/")}
    rec = [v.decode() for k, v in b.items() if k.startswith("Foldwiki/Runs/") and k.endswith("receipt.md")]
    ok(any("Status: undone" in r for r in rec), "a run was really undone")
    ok(now == a, "vault equals the original")
    for k in sorted(set(now) ^ set(a)): print("     differs:", k)
    for k in a:
        if k in now and now[k] != a[k]: print("     text differs:", k)
print("RESULT", "FAIL" if fails else "PASS"); sys.exit(bool(fails))
