#!/usr/bin/env python3
"""
Step 1: Parse GameTora's live __NEXT_DATA__ support card catalog to get the latest JP/EN cards,
resolve the 27 unmatched + 3 SR-only characters, and concurrently download all matched official
450x600 Support Card PNGs into uma_official_pack/ssr/{key}.png.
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
PACK = pathlib.Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\4d0a9753-6258-4a76-b037-16153bb8e6a5\scratch\uma_official_pack")
SSR_DIR = PACK / "ssr"
SSR_DIR.mkdir(parents=True, exist_ok=True)

HOST = "https://" + "gametora.com"
UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"}


def norm(s: str) -> str:
    return re.sub(r"[^a-z0-9]", "", (s or "").lower())


def fetch_bytes(url: str, timeout: int = 25) -> bytes:
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read()


def load_gametora_live_supports() -> list[dict]:
    html = fetch_bytes(HOST + "/umamusume/supports").decode("utf-8", errors="ignore")
    m = re.search(r'<script id="__NEXT_DATA__"[^>]*>([\s\S]*?)</script>', html)
    if not m:
        print("[WARN] No __NEXT_DATA__ found on supports page")
        return []
    nd = json.loads(m.group(1))
    pp = nd.get("props", {}).get("pageProps", {})
    print("pageProps keys:", list(pp.keys()))
    for k in ("supportData", "supports", "items", "cards", "data"):
        if k in pp and isinstance(pp[k], list) and pp[k]:
            print(f"Found live list in pageProps['{k}']: {len(pp[k])} cards")
            (WS / "tests" / "gametora_live_supports.json").write_text(
                json.dumps(pp[k], ensure_ascii=False), encoding="utf-8"
            )
            return pp[k]
    # Also check nested dicts
    for k, v in pp.items():
        if isinstance(v, list) and len(v) > 50:
            print(f"Found large list in pageProps['{k}']: {len(v)} items")
            (WS / "tests" / "gametora_live_supports.json").write_text(
                json.dumps(v, ensure_ascii=False), encoding="utf-8"
            )
            return v
    return []


def download_card(key: str, sid: str, desc: str) -> tuple[str, str]:
    dst = SSR_DIR / f"{key}.png"
    if dst.exists() and dst.stat().st_size > 15000:
        try:
            im = Image.open(dst)
            im.verify()
            return key, f"CACHED {sid} ({desc})"
        except Exception:
            dst.unlink(missing_ok=True)
    url = f"{HOST}/images/umamusume/supports/tex_support_card_{sid}.png"
    last_err = None
    for att in range(4):
        try:
            data = fetch_bytes(url, timeout=20)
            dst.write_bytes(data)
            im = Image.open(dst)
            w, h = im.size
            if w < 200 or h < 200:
                raise ValueError(f"Unexpected tiny image {w}x{h}")
            return key, f"OK {w}x{h} {sid} ({desc})"
        except Exception as e:
            last_err = e
            time.sleep(0.5 * (att + 1))
    return key, f"ERR {sid}: {last_err}"


def main():
    cov = json.loads((WS / "tests" / "pending_ssr_coverage.json").read_text(encoding="utf-8"))
    live_cards = load_gametora_live_supports()
    if live_cards:
        print("Sample live card:", json.dumps(live_cards[0], ensure_ascii=False)[:350])

    # Build lookup by character name from live_cards
    # GameTora supportData typically has char_name, name_en, name_jp, support_id, rarity (3=SSR,2=SR,1=R)
    live_by_norm: dict[str, list[dict]] = {}
    for c in live_cards:
        names = set()
        for field in ("char_name", "name_en", "char_name_en", "en_name"):
            v = c.get(field)
            if isinstance(v, str) and v.strip():
                names.add(v.strip())
        # Also check nested char object if present
        if isinstance(c.get("char"), dict):
            for field in ("name_en", "name"):
                v = c["char"].get(field)
                if isinstance(v, str) and v.strip():
                    names.add(v.strip())
        for nm in names:
            live_by_norm.setdefault(norm(nm), []).append(c)

    # Extra alias table for live lookup (including group cards / scenario friends / 3 Goddesses)
    EXTRA_ALIASES = {
        "j_umax_godolphin": ["Three Goddesses", "Godolphin Barb"],
        "j_umax_byerley": ["Three Goddesses", "Byerley Turk"],
        "j_umax_darley": ["Three Goddesses", "Darley Arabian"],
        "j_umax_crown": ["Satono Crown"],
        "j_umax_lovesonly": ["Loves Only You"],
        "j_umax_furioso": ["Furioso"],
        "j_umax_genuine": ["Genuine"],
        "j_umax_meek": ["Happy Meek"],
        "j_umax_glasse": ["Bitter Glasse"],
        "j_umax_cocon": ["Little Cocon"],
        "j_umax_rigantona": ["Rigantona"],
        "j_umax_sonon": ["Sonon Elfie"],
        "j_umax_sugarlights": ["Sugar Lights"],
        "j_umax_saintlite": ["Saint Lite"],
        "j_umax_logotype": ["Logotype"],
        "j_umax_rosekingdom": ["Rose Kingdom"],
        "j_umax_phala": ["Phalaenopsis"],
        "j_umax_marilyn": ["Win Marilyn"],
        "j_umax_venus": ["Venus Paques"],
        "j_umax_epiphaneia": ["Epiphaneia"],
        "j_umax_titleholder": ["Titleholder"],
        "j_umax_haiseiko": ["Haiseiko"],
        "j_umax_maurice": ["Maurice"],
        "j_uma_norn": ["Norn Ace"],
        "j_uma_obey": ["Obey Your Master"],
        "j_uma_mini": ["Mini the Lady"],
        "j_uma_belno": ["Belno Light"],
        "j_uma_lilac": ["Lucky Lilac"],
        "j_umax_chitose": ["Sakura Chitose O"],
        "j_umax_royce": ["Royce and Royce"],
    }

    def pick_from_live(key: str, en_name: str):
        cands_names = EXTRA_ALIASES.get(key, [en_name])
        found = []
        for nm in cands_names:
            found.extend(live_by_norm.get(norm(nm), []))
        if not found:
            # Also try substring search on url_name or title
            for nm in cands_names:
                nn = norm(nm)
                if len(nn) >= 6:
                    for ln, lst in live_by_norm.items():
                        if nn in ln or ln in nn:
                            found.extend(lst)
        if not found:
            return None
        # Deduplicate by support_id
        uniq = {}
        for c in found:
            sid = str(c.get("support_id") or c.get("id") or "")
            if sid:
                uniq[sid] = c
        lst = list(uniq.values())
        # Sort: highest rarity first (3=SSR > 2=SR > 1=R), then latest/lowest id
        lst.sort(key=lambda c: (int(c.get("rarity", 0)), int(c.get("support_id") or c.get("id") or 0)), reverse=True)
        best = lst[0]
        r_num = int(best.get("rarity", 0))
        r_str = {3: "SSR", 2: "SR", 1: "R"}.get(r_num, str(r_num))
        sid = str(best.get("support_id") or best.get("id"))
        title = best.get("title_en") or best.get("title") or best.get("url_name") or ""
        return {"rarity": r_str, "id": sid, "subtitle": title, "matched_char": best.get("char_name") or best.get("name_en") or ""}

    # Merge plan:
    # 1) All 95 already matched SSR
    # 2) Check 3 SR-only against live_cards for SSR upgrade
    # 3) Check 27 unmatched against live_cards
    to_download: list[tuple[str, str, str]] = []
    final_records = {}
    still_missing = []

    for r in cov["matched_ssr"]:
        to_download.append((r["key"], r["id"], f"{r['rarity']} {r['matched_char']}"))
        final_records[r["key"]] = {**r, "source": "gametora_ssr"}

    for r in cov["matched_sr_r"]:
        live_hit = pick_from_live(r["key"], r["en"]) if live_cards else None
        if live_hit and live_hit["rarity"] == "SSR":
            print(f"  [UPGRADE SR->SSR] {r['key']} ({r['en']}) -> SSR {live_hit['id']} ({live_hit['subtitle']})")
            to_download.append((r["key"], live_hit["id"], f"SSR {live_hit['matched_char']}"))
            final_records[r["key"]] = {**r, **live_hit, "source": "gametora_live_ssr"}
        else:
            to_download.append((r["key"], r["id"], f"{r['rarity']} {r['matched_char']}"))
            final_records[r["key"]] = {**r, "source": "gametora_sr"}

    for r in cov["unmatched"]:
        live_hit = pick_from_live(r["key"], r["en"]) if live_cards else None
        if live_hit:
            print(f"  [LIVE FOUND] {r['key']:22s} ({r['en']:20s}) -> {live_hit['rarity']} {live_hit['id']} ({live_hit['subtitle']})")
            to_download.append((r["key"], live_hit["id"], f"{live_hit['rarity']} {live_hit['matched_char']}"))
            final_records[r["key"]] = {**r, **live_hit, "source": f"gametora_live_{live_hit['rarity'].lower()}"}
        else:
            still_missing.append(r)
            final_records[r["key"]] = {**r, "source": "NO_SUPPORT_CARD"}

    print(f"\n=== Live Resolution Summary ===")
    print(f"Ready to download from GameTora: {len(to_download)} / {len(cov['matched_ssr']) + len(cov['matched_sr_r']) + len(cov['unmatched'])}")
    print(f"Confirmed NO official support card: {len(still_missing)}")
    for r in still_missing:
        print(f"  [NO CARD] {r['key']:22s} | {r['en']:22s} | {r['zh']}")

    # Download all matched cards concurrently
    print(f"\n=== Downloading {len(to_download)} Official Support Cards ===")
    ok, errs = 0, []
    with concurrent.futures.ThreadPoolExecutor(max_workers=10) as ex:
        futs = [ex.submit(download_card, k, sid, desc) for k, sid, desc in to_download]
        for fut in concurrent.futures.as_completed(futs):
            k, msg = fut.result()
            final_records[k]["download_status"] = msg
            if msg.startswith(("OK", "CACHED")):
                ok += 1
            else:
                errs.append((k, msg))
                print(f"  [ERR] {k:22s} -> {msg}")

    print(f"\nDownload complete: {ok}/{len(to_download)} OK, {len(errs)} errors.")
    out = {
        "total_pending": len(final_records),
        "downloaded_ok": ok,
        "download_errors": errs,
        "no_support_card_count": len(still_missing),
        "no_support_card": still_missing,
        "records": final_records,
    }
    (WS / "tests" / "ssr_download_report.json").write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
