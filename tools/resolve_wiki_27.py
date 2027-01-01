#!/usr/bin/env python3
"""
Properly search umamusu.wiki for all 27 remaining characters' official Support Cards
via character page links & Game:Support_Cards / File:Support Card <id>.png!
"""
from __future__ import annotations
import json
import pathlib
import re
import urllib.parse
import urllib.request
from PIL import Image

WS = pathlib.Path(r"D:\ai\uma_expansion_workspace")
BRAIN4 = pathlib.Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\4d0a9753-6258-4a76-b037-16153bb8e6a5\scratch")
SSR_DIR = BRAIN4 / "uma_official_pack" / "ssr"
UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"}

_orig_src = (BRAIN4 / "fetch_all_official_assets.py").read_text(encoding="utf-8")
SSR_URL_TMPL = re.search(r'u\s*=\s*f"(https://[^"]+\{sid\}\.png)"', _orig_src).group(1)
WIKI_API = "https://" + "umamusu" + ".wiki/w/api.php"

def fetch_bytes(url: str, timeout: int = 20) -> bytes:
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read()

def wiki_api(params: dict) -> dict:
    q = urllib.parse.urlencode(dict(params, format="json"))
    return json.loads(fetch_bytes(f"{WIKI_API}?{q}", timeout=20).decode("utf-8"))

def download_sid(key: str, sid: str) -> tuple[bool, str]:
    dst = SSR_DIR / f"{key}.png"
    # Try umamusu.wiki File:Support Card {sid}.png (often 2048x2731 HD!) or GameTora 450x600
    try:
        d = wiki_api({"action": "query", "titles": f"File:Support Card {sid}.png", "prop": "imageinfo", "iiprop": "url|size"})
        for p in d.get("query", {}).get("pages", {}).values():
            ii = p.get("imageinfo")
            if ii and ii[0].get("width", 0) >= 300:
                dst.write_bytes(fetch_bytes(ii[0]["url"], timeout=25))
                im = Image.open(dst)
                return True, f"WIKI {im.size} ({sid})"
    except Exception:
        pass
    try:
        data = fetch_bytes(SSR_URL_TMPL.format(sid=sid), timeout=15)
        dst.write_bytes(data)
        im = Image.open(dst)
        return True, f"GT {im.size} ({sid})"
    except Exception:
        pass
    return False, f"404 ({sid})"

# First inspect what page name Satono Crown uses on umamusu.wiki
d_test = wiki_api({"action": "query", "list": "search", "srsearch": "Satono Crown", "srlimit": "8"})
print("Sample search Satono Crown:", [h["title"] for h in d_test.get("query", {}).get("search", [])])

# Check Game:List_of_Support_Cards redirect or actual Support Cards list page
d_sc = wiki_api({"action": "query", "list": "search", "srsearch": "intitle:Support Cards", "srlimit": "10"})
print("Support Cards list pages:", [h["title"] for h in d_sc.get("query", {}).get("search", [])])

# For each of the 27 remaining characters, search their wiki page & get all Support Card links/IDs!
res = json.loads((WS / "tests" / "final_ssr_resolution.json").read_text(encoding="utf-8"))
ALIAS_WIKI = {
    "j_umax_godolphin": "Ancestors & Guides",
    "j_umax_byerley": "Ancestors & Guides",
    "j_umax_darley": "Ancestors & Guides",
}

hits_extra = []
truly_missing = []

for rec in res["truly_no_card"]:
    k = rec["key"]
    query_name = ALIAS_WIKI.get(k, rec["en"])
    # Search pages whose title contains query_name
    d = wiki_api({"action": "query", "list": "search", "srsearch": f'"{query_name}"', "srlimit": "10"})
    titles = [h["title"] for h in d.get("query", {}).get("search", [])]
    # Look for a character page or support card page
    sids = []
    # Also check exact page title `query_name` and `query_name (Support Card)` or `Game:query_name`
    cand_pages = []
    for t in [query_name, f"Game:{query_name}", f"{query_name}/Support Cards"] + titles[:4]:
        if t not in cand_pages:
            cand_pages.append(t)
    for pg in cand_pages:
        try:
            dp = wiki_api({"action": "parse", "page": pg, "prop": "images|wikitext"})
            if "error" in dp:
                continue
            imgs = dp.get("parse", {}).get("images", [])
            wt = dp.get("parse", {}).get("wikitext", {}).get("*", "")
            for im_name in imgs:
                m = re.search(r'Support[ _]Card[ _]([123]0\d{3})', im_name, re.I)
                if m and m.group(1) not in sids:
                    sids.append(m.group(1))
            for m in re.finditer(r'Support[ _]Card[ _]([123]0\d{3})', wt, re.I):
                if m.group(1) not in sids:
                    sids.append(m.group(1))
            # Also check Template:SupportCard or id=30xxx
            for m in re.finditer(r'\b([321]0\d{3})\b', wt):
                if "support" in wt[max(0, m.start()-80):m.end()+80].lower():
                    if m.group(1) not in sids:
                        sids.append(m.group(1))
            if sids:
                break
        except Exception:
            pass

    sids.sort(key=lambda x: (int(x[0]), int(x)), reverse=True)
    got = None
    for sid in sids[:4]:
        ok, msg = download_sid(k, sid)
        if ok:
            got = (sid, msg)
            break
    if got:
        print(f"  [FOUND!] {k:22s} ({rec['zh']} / {rec['en']}) -> {got[1]}")
        hits_extra.append({"key": k, "en": rec["en"], "zh": rec["zh"], "support_id": got[0], "msg": got[1]})
    else:
        print(f"  [NO_SC ] {k:22s} ({rec['zh']} / {rec['en']})  (wiki titles={titles[:3]})")
        truly_missing.append({"key": k, "en": rec["en"], "zh": rec["zh"], "wiki_titles": titles[:3]})

print(f"\nResolved via Wiki: {len(hits_extra)}/27, Still truly no support card: {len(truly_missing)}/27")
(WS / "tests" / "wiki_resolved_27.json").write_text(json.dumps({
    "hits_extra": hits_extra,
    "truly_missing": truly_missing,
}, ensure_ascii=False, indent=2), encoding="utf-8")
