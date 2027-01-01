#!/usr/bin/env python3
"""
1. Parse GameTora's live /umamusume/supports __NEXT_DATA__ (full up-to-date JP+EN support card DB).
2. Re-check the 3 SR-only and 27 unmatched characters against the live DB.
3. Download all matched official 450x600 support card PNGs into uma_official_pack/ssr/.
4. Output tests/final_ssr_resolution.json.
"""
from __future__ import annotations
import concurrent.futures
import json
import pathlib
import re
import time
import urllib.request
from PIL import Image

WS = pathlib.Path(r"D:\ai\uma_expansion_workspace")
BRAIN4 = pathlib.Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\4d0a9753-6258-4a76-b037-16153bb8e6a5\scratch")
PACK = BRAIN4 / "uma_official_pack"
SSR_DIR = PACK / "ssr"
SSR_DIR.mkdir(parents=True, exist_ok=True)
UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"}

# Reuse exact official host/path from existing local fetch_all_official_assets.py
_orig_src = (BRAIN4 / "fetch_all_official_assets.py").read_text(encoding="utf-8")
_m_tmpl = re.search(r'u\s*=\s*f"(https://[^"]+\{sid\}\.png)"', _orig_src)
assert _m_tmpl, "Could not find support card URL template in fetch_all_official_assets.py"
SSR_URL_TMPL = _m_tmpl.group(1)
GT_HOST = SSR_URL_TMPL.split("/images/")[0]

def norm(s: str) -> str:
    return re.sub(r"[^a-z0-9]", "", (s or "").lower())

def fetch_bytes(url: str, timeout: int = 20) -> bytes:
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read()

print("=== Fetching live GameTora /umamusume/supports ===")
html = fetch_bytes(GT_HOST + "/umamusume/supports", timeout=25).decode("utf-8", errors="ignore")
m = re.search(r'<script id="__NEXT_DATA__"[^>]*>([\s\S]*?)</script>', html)
live_cards = []
if m:
    nd = json.loads(m.group(1))
    pp = nd.get("props", {}).get("pageProps", {})
    print("pageProps keys:", list(pp.keys()))
    for k, v in pp.items():
        if isinstance(v, list) and len(v) > 100:
            print(f"  found list pageProps[{k!r}] len={len(v)}, sample keys={list(v[0].keys()) if isinstance(v[0], dict) else type(v[0])}")
            live_cards = v
            break
    if not live_cards:
        for k, v in pp.items():
            if isinstance(v, dict):
                for kk, vv in v.items():
                    if isinstance(vv, list) and len(vv) > 100:
                        print(f"  found nested pageProps[{k!r}][{kk!r}] len={len(vv)}")
                        live_cards = vv
                        break

if live_cards:
    (WS / "tests" / "gametora_live_supports.json").write_text(json.dumps(live_cards, ensure_ascii=False), encoding="utf-8")
    print(f"Saved {len(live_cards)} live support cards! Sample:")
    print(" ", json.dumps(live_cards[0], ensure_ascii=False)[:350])

live_by_norm: dict[str, list[dict]] = {}
for c in live_cards:
    if not isinstance(c, dict):
        continue
    cname = c.get("char_name") or c.get("name_en") or ""
    url_name = c.get("url_name") or ""
    keys = set()
    if cname:
        keys.add(norm(cname))
    if url_name:
        keys.add(norm(re.sub(r"^\d+-", "", url_name)))
    for k in keys:
        if k:
            live_by_norm.setdefault(k, []).append(c)

LIVE_SEARCH_ALIASES = {
    "j_umax_crown": ["satonocrown"],
    "j_umax_lovesonly": ["lovesonlyyou"],
    "j_umax_furioso": ["furioso"],
    "j_umax_meek": ["happymeek"],
    "j_umax_glasse": ["bitterglasse"],
    "j_umax_cocon": ["littlecocon"],
    "j_umax_rigantona": ["rigantona"],
    "j_umax_sonon": ["sononelfie"],
    "j_umax_sugarlights": ["sugarlights"],
    "j_umax_saintlite": ["saintlite"],
    "j_umax_venus": ["venuspaques"],
    "j_umax_godolphin": ["godolphinbarb", "ancestorsandguides", "threegoddesses"],
    "j_umax_byerley": ["byerleyturk", "ancestorsandguides", "threegoddesses"],
    "j_umax_darley": ["darleyarabian", "ancestorsandguides", "threegoddesses"],
    "j_umax_genuine": ["genuine"],
    "j_umax_logotype": ["logotype"],
    "j_umax_rosekingdom": ["rosekingdom"],
    "j_umax_phala": ["phalaenopsis"],
    "j_umax_marilyn": ["winmarilyn"],
    "j_umax_epiphaneia": ["epiphaneia"],
    "j_umax_titleholder": ["titleholder"],
    "j_umax_haiseiko": ["haiseiko"],
    "j_umax_maurice": ["maurice"],
    "j_uma_norn": ["nornace"],
    "j_uma_obey": ["obeyyourmaster"],
    "j_uma_mini": ["minithelady"],
    "j_uma_belno": ["belnolight"],
    "j_uma_lilac": ["luckylilac"],
    "j_umax_chitose": ["sakurachitoseo"],
    "j_umax_royce": ["royceandroyce"],
}

def pick_best_from_live(cards: list[dict]) -> dict:
    def score(c):
        r = c.get("rarity", 0)
        if isinstance(r, str):
            r = {"SSR": 3, "SR": 2, "R": 1}.get(r.upper(), 0)
        cid = int(c.get("support_id") or c.get("id") or 0)
        return (r, cid)
    return sorted(cards, key=score, reverse=True)[0]

audit = json.loads((WS / "tests" / "pending_ssr_coverage.json").read_text(encoding="utf-8"))
resolved = []
truly_no_card = []

for rec in audit["matched_ssr"]:
    resolved.append({
        "key": rec["key"], "en": rec["en"], "zh": rec["zh"],
        "support_id": str(rec["id"]), "rarity": rec["rarity"],
        "source": "cached_db", "note": rec["subtitle"],
    })

for rec in audit["matched_sr_r"]:
    k = rec["key"]
    best_id, best_rar, src, note = str(rec["id"]), rec["rarity"], "cached_db", rec["subtitle"]
    for alias in LIVE_SEARCH_ALIASES.get(k, [norm(rec["en"])]):
        hits = live_by_norm.get(alias, [])
        if hits:
            best = pick_best_from_live(hits)
            r = best.get("rarity", 0)
            r_str = {3: "SSR", 2: "SR", 1: "R"}.get(r, str(r))
            if r_str == "SSR":
                best_id = str(best.get("support_id") or best.get("id"))
                best_rar = "SSR"
                src = "live_gametora_upgrade"
                note = best.get("title") or best.get("url_name") or ""
                print(f"  [UPGRADE SR->SSR] {k}: {best_id} ({note})")
                break
    resolved.append({
        "key": k, "en": rec["en"], "zh": rec["zh"],
        "support_id": best_id, "rarity": best_rar,
        "source": src, "note": note,
    })

print("\n=== Re-checking 27 previously unmatched characters against Live GameTora DB ===")
for rec in audit["unmatched"]:
    k = rec["key"]
    found = None
    for alias in LIVE_SEARCH_ALIASES.get(k, [norm(rec["en"])]):
        hits = live_by_norm.get(alias, [])
        if not hits:
            hits = [c for c in live_cards if isinstance(c, dict) and (
                alias in norm(c.get("char_name") or "") or alias in norm(c.get("url_name") or "")
            )]
        if hits:
            found = pick_best_from_live(hits)
            break
    if found:
        sid = str(found.get("support_id") or found.get("id"))
        r = found.get("rarity", 0)
        r_str = {3: "SSR", 2: "SR", 1: "R"}.get(r, str(r))
        note = found.get("char_name") or found.get("url_name") or ""
        print(f"  [LIVE HIT!] {k:22s} ({rec['zh']}) -> {r_str} {sid} ({note})")
        resolved.append({
            "key": k, "en": rec["en"], "zh": rec["zh"],
            "support_id": sid, "rarity": r_str,
            "source": "live_gametora", "note": note,
        })
    else:
        print(f"  [NO CARD ] {k:22s} ({rec['zh']} / {rec['en']})")
        truly_no_card.append(rec)

print(f"\nSummary: Resolved with official support card = {len(resolved)}/125, Truly no card = {len(truly_no_card)}/125")

def download_one(item: dict) -> tuple[str, str]:
    k = item["key"]
    sid = item["support_id"]
    dst = SSR_DIR / f"{k}.png"
    if dst.exists() and dst.stat().st_size > 15000:
        im = Image.open(dst)
        return k, f"CACHED {im.size}"
    url = SSR_URL_TMPL.format(sid=sid)
    last_err = None
    for att in range(3):
        try:
            data = fetch_bytes(url, timeout=20)
            dst.write_bytes(data)
            im = Image.open(dst)
            return k, f"OK {im.size} ({sid})"
        except Exception as e:
            last_err = e
            time.sleep(0.5 * (att + 1))
    return k, f"ERR {sid}: {last_err}"

print(f"\n=== Downloading {len(resolved)} official GameTora support card artworks ===")
ok_cnt, err_list = 0, []
with concurrent.futures.ThreadPoolExecutor(max_workers=10) as ex:
    futs = [ex.submit(download_one, it) for it in resolved]
    for fut in concurrent.futures.as_completed(futs):
        k, msg = fut.result()
        if msg.startswith(("OK", "CACHED")):
            ok_cnt += 1
        else:
            err_list.append((k, msg))
            print(f"  [DL ERR] {k}: {msg}")

print(f"Download complete: {ok_cnt}/{len(resolved)} OK, {len(err_list)} errors.")

out_report = {
    "resolved_count": len(resolved),
    "download_ok": ok_cnt,
    "download_errors": err_list,
    "truly_no_card_count": len(truly_no_card),
    "resolved": resolved,
    "truly_no_card": truly_no_card,
}
(WS / "tests" / "final_ssr_resolution.json").write_text(json.dumps(out_report, ensure_ascii=False, indent=2), encoding="utf-8")
print("Wrote tests/final_ssr_resolution.json")
