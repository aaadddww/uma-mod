#!/usr/bin/env python3
"""
Audit all downloaded SSR files for duplicate MD5s (catch any false-positive cameo/navbox matches),
and verify the true owner of each newly-resolved support card on umamusu.wiki.
"""
from __future__ import annotations
import hashlib, json, pathlib, re, urllib.parse, urllib.request

WS = pathlib.Path(r"D:\ai\uma_expansion_workspace")
BRAIN4 = pathlib.Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\4d0a9753-6258-4a76-b037-16153bb8e6a5\scratch")
SSR_DIR = BRAIN4 / "uma_official_pack" / "ssr"
UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"}
WIKI_API = "https://" + "umamusu" + ".wiki/w/api.php"

def wiki_api(params: dict) -> dict:
    q = urllib.parse.urlencode(dict(params, format="json"))
    req = urllib.request.Request(f"{WIKI_API}?{q}", headers=UA)
    return json.loads(urllib.request.urlopen(req, timeout=20).read().decode("utf-8"))

# 1. Check duplicate MD5s across all PNGs in SSR_DIR
by_md5: dict[str, list[str]] = {}
for p in sorted(SSR_DIR.glob("*.png")):
    h = hashlib.md5(p.read_bytes()).hexdigest()
    by_md5.setdefault(h, []).append(p.stem)

print(f"Total PNGs in SSR_DIR: {sum(len(v) for v in by_md5.values())}, Unique MD5s: {len(by_md5)}")
for h, keys in by_md5.items():
    if len(keys) > 1:
        print(f"  [DUP MD5] {keys}")

# 2. Check exact character owner of all 16 wiki_resolved_27 hits via File:Support Card <id>.png globalusage / description
w27 = json.loads((WS / "tests" / "wiki_resolved_27.json").read_text(encoding="utf-8"))
print("\n=== Verifying 16 wiki_resolved_27 hits ===")
for it in w27["hits_extra"]:
    sid = it["support_id"]
    d = wiki_api({"action": "query", "list": "imageusage", "iutitle": f"File:Support Card {sid}.png", "iulimit": "10"})
    uses = [u["title"] for u in d.get("query", {}).get("imageusage", [])]
    print(f"  {it['key']:20s} ({it['en']:18s}) sid={sid} -> used on: {uses[:4]}")

# 3. Also check if Sugar Lights, Venus Paques, Rigantona, Three Goddesses, Maurice have Support Cards in Category or search
print("\n=== Checking Sugar Lights / Three Goddesses / Venus / Rigantona / Maurice ===")
for label, qstr in [
    ("Sugar Lights", "Sugar Lights"),
    ("Three Goddesses", "Three Goddesses"),
    ("Godolphin Barb", "Godolphin Barb"),
    ("Darley Arabian", "Darley Arabian"),
    ("Byerley Turk", "Byerley Turk"),
    ("Venus Paques", "Venus Paques"),
    ("Rigantona", "Rigantona"),
    ("Maurice", "Maurice"),
]:
    d = wiki_api({"action": "query", "list": "search", "srnamespace": "6", "srsearch": f'"{qstr}"', "srlimit": "6"})
    files = [h["title"] for h in d.get("query", {}).get("search", [])]
    print(f"  [FILES] {label:16s}: {files[:5]}")
