#!/usr/bin/env python3
"""
Resolve the 10 404-error characters (try alternate SSR/SR IDs or umamusu.wiki image)
AND query live umamusu.wiki MediaWiki API for the latest 2025-2026 Support Cards
to resolve as many of the 27 previously unmatched characters as possible.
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

WIKI_HOST = "https://" + "umamusu" + ".wiki"

def norm(s: str) -> str:
    return re.sub(r"[^a-z0-9]", "", (s or "").lower())

def fetch_bytes(url: str, timeout: int = 20) -> bytes:
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read()

def fetch_wiki_support_image(sid: str) -> bytes | None:
    """Fallback: fetch official support card artwork directly from umamusu.wiki Special:FilePath / API."""
    for fname in [f"Support_Card_{sid}_art.png", f"Tex_support_card_{sid}.png", f"Support_card_{sid}.png"]:
        try:
            q = urllib.parse.urlencode({
                "action": "query", "titles": f"File:{fname}",
                "prop": "imageinfo", "iiprop": "url", "format": "json"
            })
            d = json.loads(fetch_bytes(f"{WIKI_HOST}/api.php?{q}", timeout=15).decode("utf-8"))
            pages = d.get("query", {}).get("pages", {})
            for p in pages.values():
                ii = p.get("imageinfo")
                if ii and ii[0].get("url"):
                    return fetch_bytes(ii[0]["url"], timeout=25)
        except Exception:
            pass
    return None

def try_download_sid(key: str, sid: str) -> tuple[bool, str]:
    dst = SSR_DIR / f"{key}.png"
    # Try GameTora first
    try:
        data = fetch_bytes(SSR_URL_TMPL.format(sid=sid), timeout=15)
        dst.write_bytes(data)
        im = Image.open(dst)
        return True, f"GT {im.size} ({sid})"
    except Exception:
        pass
    # Try wiki file fallback
    data = fetch_wiki_support_image(sid)
    if data and len(data) > 15000:
        dst.write_bytes(data)
        im = Image.open(dst)
        return True, f"WIKI {im.size} ({sid})"
    return False, f"404 ({sid})"

# Step 1: Fix the 10 download errors by trying alternate SSR/SR cards in support_cards_parsed.json or wiki image
by_char = json.loads((PACK / "support_cards_parsed.json").read_text(encoding="utf-8"))
audit = json.loads((WS / "tests" / "pending_ssr_coverage.json").read_text(encoding="utf-8"))
res = json.loads((WS / "tests" / "final_ssr_resolution.json").read_text(encoding="utf-8"))

err_keys = [k for k, _ in res["download_errors"]]
print(f"=== Step 1: Resolving {len(err_keys)} download errors ===")
matched_by_key = {r["key"]: r for r in audit["matched_ssr"] + audit["matched_sr_r"]}
fixed_10 = {}
still_err = []

for k in err_keys:
    rec = matched_by_key[k]
    cname = rec["matched_char"]
    cards = by_char.get(cname, [])
    # Order: SSRs first (try older IDs < 30300 first too), then SRs, then Rs
    ordered = (
        [c for c in cards if c["rarity"] == "SSR"] +
        [c for c in cards if c["rarity"] == "SR"] +
        [c for c in cards if c["rarity"] == "R"]
    )
    ok_flag = False
    for c in ordered:
        ok, msg = try_download_sid(k, str(c["id"]))
        if ok:
            print(f"  [FIXED] {k:20s} ({cname}) -> {c['rarity']} {c['id']} : {msg}")
            fixed_10[k] = {"support_id": str(c["id"]), "rarity": c["rarity"], "note": c["subtitle"], "msg": msg}
            ok_flag = True
            break
    if not ok_flag:
        print(f"  [STILL ERR] {k:20s} ({cname}) tried {[c['id'] for c in ordered]}")
        still_err.append((k, cname))

# Step 2: Query live umamusu.wiki for each of the 27 unmatched characters!
print(f"\n=== Step 2: Querying umamusu.wiki live for {len(res['truly_no_card'])} unmatched characters ===")
# First fetch the latest Game:List_of_Support_Cards wikitext
live_wiki_cards: dict[str, list[dict]] = {}
try:
    q = urllib.parse.urlencode({
        "action": "parse", "page": "Game:List_of_Support_Cards",
        "prop": "wikitext", "format": "json"
    })
    raw = fetch_bytes(f"{WIKI_HOST}/api.php?{q}", timeout=25).decode("utf-8", errors="ignore")
    wt = json.loads(raw).get("parse", {}).get("wikitext", {}).get("*", "")
    print(f"Fetched Game:List_of_Support_Cards wikitext: {len(wt)} chars")
    if wt:
        (WS / "tests" / "wiki_support_cards_live.txt").write_text(wt, encoding="utf-8")
        # Parse rows: look for support card IDs (10xxx, 20xxx, 30xxx) and character names
        # Print first 600 chars to see format
        print("  wikitext head:", wt[:400].replace("\n", " "))
except Exception as e:
    print("Wiki List_of_Support_Cards err:", e)

# Also search umamusu.wiki for each unmatched character's Support Card files directly via MediaWiki allimages/search!
SPECIAL_QUERY_MAP = {
    "j_umax_godolphin": "Ancestors & Guides",
    "j_umax_byerley": "Ancestors & Guides",
    "j_umax_darley": "Ancestors & Guides",
}

def search_wiki_for_char(rec: dict) -> tuple[str, dict | None]:
    k = rec["key"]
    en = SPECIAL_QUERY_MAP.get(k, rec["en"])
    # Search in File namespace or main namespace for support cards mentioning this character
    try:
        q = urllib.parse.urlencode({
            "action": "query", "list": "search",
            "srsearch": f'"{en}" "Support Card"',
            "srlimit": 10, "format": "json"
        })
        d = json.loads(fetch_bytes(f"{WIKI_HOST}/api.php?{q}", timeout=15).decode("utf-8"))
        hits = d.get("query", {}).get("search", [])
        # Also check character's own page or Support_Card_List
        titles = [h["title"] for h in hits]
        # Look for support card IDs in snippets or titles
        return k, {"query": en, "titles": titles[:5]}
    except Exception as e:
        return k, {"query": en, "err": str(e)}

with concurrent.futures.ThreadPoolExecutor(max_workers=6) as ex:
    for k, info in ex.map(search_wiki_for_char, res["truly_no_card"]):
        print(f"  [WIKI SEARCH] {k:22s} ({info.get('query')}): {info.get('titles') or info.get('err')}")
