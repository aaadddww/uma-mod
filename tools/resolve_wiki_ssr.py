#!/usr/bin/env python3
"""
Query umamusu.wiki /w/api.php to:
1. Fetch latest Game:List_of_Support_Cards wikitext + resolve the 27 unmatched & 5 newer 303xx cards.
2. Download official 450x600 support card artworks from GameTora or umamusu.wiki File: URLs.
3. Produce the EXACT verified list of characters that truly have NO official support card yet.
"""
from __future__ import annotations
import concurrent.futures
import json
import pathlib
import re
import time
import urllib.parse
import urllib.request
from PIL import Image

WS = pathlib.Path(r"D:\ai\uma_expansion_workspace")
BRAIN4 = pathlib.Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\4d0a9753-6258-4a76-b037-16153bb8e6a5\scratch")
PACK = BRAIN4 / "uma_official_pack"
SSR_DIR = PACK / "ssr"
UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"}

_orig_src = (BRAIN4 / "fetch_all_official_assets.py").read_text(encoding="utf-8")
_m_tmpl = re.search(r'u\s*=\s*f"(https://[^"]+\{sid\}\.png)"', _orig_src)
SSR_URL_TMPL = _m_tmpl.group(1)

WIKI_API = "https://" + "umamusu" + ".wiki/w/api.php"

def fetch_bytes(url: str, timeout: int = 20) -> bytes:
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read()

def wiki_api(params: dict) -> dict:
    params = dict(params, format="json")
    q = urllib.parse.urlencode(params)
    return json.loads(fetch_bytes(f"{WIKI_API}?{q}", timeout=20).decode("utf-8"))

# 1. Test /w/api.php on Game:List_of_Support_Cards and search for our 5 newer + 27 unmatched!
print("=== Testing umamusu.wiki /w/api.php ===")
try:
    d = wiki_api({"action": "parse", "page": "Game:List_of_Support_Cards", "prop": "wikitext"})
    wt = d.get("parse", {}).get("wikitext", {}).get("*", "")
    print("List_of_Support_Cards wikitext len:", len(wt))
    if wt:
        (WS / "tests" / "wiki_support_cards_live.txt").write_text(wt, encoding="utf-8")
except Exception as e:
    print("parse List_of_Support_Cards err:", e)

# Helper: find Support Card file URLs on umamusu.wiki for a given support ID or character name
def download_wiki_support_by_id(key: str, sid: str) -> tuple[bool, str]:
    dst = SSR_DIR / f"{key}.png"
    # First try GameTora
    try:
        data = fetch_bytes(SSR_URL_TMPL.format(sid=sid), timeout=15)
        dst.write_bytes(data)
        im = Image.open(dst)
        return True, f"GT {im.size} ({sid})"
    except Exception:
        pass
    # Next search File namespace on umamusu.wiki for sid
    try:
        d = wiki_api({"action": "query", "list": "search", "srnamespace": "6", "srsearch": sid, "srlimit": "10"})
        hits = [h["title"] for h in d.get("query", {}).get("search", [])]
        # Prefer Tex_support_card_ or Support_Card_ art (not icon/thumb)
        def rank(t: str) -> tuple[int, int]:
            tl = t.lower()
            bad = any(x in tl for x in ("icon", "thumb", "mini", "s_"))
            good = "support_card" in tl or "art" in tl
            return (0 if not bad else 1, 0 if good else 1)
        for title in sorted(hits, key=rank):
            d2 = wiki_api({"action": "query", "titles": title, "prop": "imageinfo", "iiprop": "url|size"})
            for p in d2.get("query", {}).get("pages", {}).values():
                ii = p.get("imageinfo")
                if ii and ii[0].get("height", 0) >= 400 and ii[0].get("width", 0) >= 300:
                    data = fetch_bytes(ii[0]["url"], timeout=25)
                    dst.write_bytes(data)
                    im = Image.open(dst)
                    return True, f"WIKI {title} {im.size} ({sid})"
    except Exception as e:
        return False, f"ERR {sid}: {e}"
    return False, f"NO_IMG ({sid})"

# Step A: Download the 5 newer 303xx cards directly from umamusu.wiki!
NEW_5 = [
    ("j_umax_rulership", "30313", "Rulership"),
    ("j_umax_samson", "30316", "Samson Big"),
    ("j_umax_efforia", "30311", "Efforia"),
    ("j_umax_believe", "30327", "Believe"),
    ("j_umax_kiseki", "30307", "Kiseki"),
]
print("\n=== Step A: Fetching 5 newer 303xx official SSR cards from umamusu.wiki ===")
for k, sid, en in NEW_5:
    ok, msg = download_wiki_support_by_id(k, sid)
    print(f"  [{'OK' if ok else 'MISS'}] {k:20s} ({en}) -> {msg}")

# Step B: Search umamusu.wiki for each of the 27 unmatched characters' Support Cards!
res = json.loads((WS / "tests" / "final_ssr_resolution.json").read_text(encoding="utf-8"))
WIKI_CHAR_QUERY = {
    "j_umax_godolphin": "Ancestors & Guides",
    "j_umax_byerley": "Ancestors & Guides",
    "j_umax_darley": "Ancestors & Guides",
}

print(f"\n=== Step B: Checking all {len(res['truly_no_card'])} remaining characters on umamusu.wiki ===")
resolved_extra = []
still_no_card = []

for rec in res["truly_no_card"]:
    k = rec["key"]
    en = WIKI_CHAR_QUERY.get(k, rec["en"])
    # Check character's Support Card category or search in Game:Support_Card / File:
    found_img = None
    try:
        # Search for pages starting with en + " (" or containing Support Card
        d = wiki_api({"action": "query", "list": "search", "srnamespace": "0|3000|6", "srsearch": f'"{en}" support card', "srlimit": "12"})
        hits = d.get("query", {}).get("search", [])
        # Extract any 5-digit support IDs (30xxx, 20xxx, 10xxx) from snippets or titles, or File:Support_Card_xxxxx
        sids = []
        for h in hits:
            for m in re.finditer(r'\b([123]0\d{3})\b', h.get("title", "") + " " + h.get("snippet", "")):
                if m.group(1) not in sids:
                    sids.append(m.group(1))
        # Also query allpages in File: or check character page wikitext for Support Cards section
        if not sids:
            d_pg = wiki_api({"action": "parse", "page": en.replace(" ", "_"), "prop": "wikitext"})
            wt_c = d_pg.get("parse", {}).get("wikitext", {}).get("*", "")
            for m in re.finditer(r'\b([123]0\d{3})\b', wt_c):
                if m.group(1) not in sids:
                    sids.append(m.group(1))
        # Sort SSR (30xxx) > SR (20xxx) > R (10xxx)
        sids.sort(key=lambda x: (int(x[0]), int(x)), reverse=True)
        for sid in sids[:4]:
            ok, msg = download_wiki_support_by_id(k, sid)
            if ok:
                found_img = (sid, msg)
                break
    except Exception as e:
        pass
    if found_img:
        print(f"  [HIT!] {k:22s} ({rec['zh']} / {rec['en']}) -> {found_img[1]}")
        resolved_extra.append({"key": k, "en": rec["en"], "zh": rec["zh"], "support_id": found_img[0], "msg": found_img[1]})
    else:
        print(f"  [NONE] {k:22s} ({rec['zh']} / {rec['en']})")
        still_no_card.append(rec)

print(f"\nExtra resolved: {len(resolved_extra)}, Still no official support card: {len(still_no_card)}")
(WS / "tests" / "wiki_extra_resolution.json").write_text(json.dumps({
    "resolved_extra": resolved_extra,
    "still_no_card": still_no_card,
}, ensure_ascii=False, indent=2), encoding="utf-8")
