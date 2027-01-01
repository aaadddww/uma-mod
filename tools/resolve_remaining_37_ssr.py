#!/usr/bin/env python3
"""
Resolve the 10 404 support cards (303xx series) + 27 unmatched characters using:
1. GameTora .webp / alternate card IDs from local support_cards_parsed.json
2. Live wiki API query for latest Support Cards (including 3 Goddesses, scenario friends, recent SSRs)
3. Direct download & PIL validation into uma_official_pack/ssr/{key}.png
"""
from __future__ import annotations

import concurrent.futures
import io
import json
import pathlib
import re
import time
import urllib.parse
import urllib.request
from PIL import Image

WS = pathlib.Path(r"D:\ai\uma_expansion_workspace")
PACK = pathlib.Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\4d0a9753-6258-4a76-b037-16153bb8e6a5\scratch\uma_official_pack")
SSR_DIR = PACK / "ssr"
UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"}
GT = "https://" + "gametora" + ".com"
WIKI = "https://" + "umamusu" + ".wiki"


def norm(s: str) -> str:
    return re.sub(r"[^a-z0-9]", "", (s or "").lower())


def fetch_bytes(url: str, timeout: int = 20) -> bytes:
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read()


def try_download_gametora(sid: str) -> bytes | None:
    for ext in ("png", "webp"):
        url = f"{GT}/images/umamusume/supports/tex_support_card_{sid}.{ext}"
        try:
            data = fetch_bytes(url, timeout=15)
            im = Image.open(io.BytesIO(data)).convert("RGBA")
            if im.width >= 200 and im.height >= 200:
                buf = io.BytesIO()
                im.save(buf, format="PNG")
                return buf.getvalue()
        except Exception:
            pass
    return None


def try_download_wiki_support_img(sid: str) -> bytes | None:
    # Query umamusu.wiki for File:Tex_support_card_{sid}.png or Support_{sid}.png
    for fname in (f"File:Tex_support_card_{sid}.png", f"File:Support_card_{sid}.png"):
        api = f"{WIKI}/api.php?action=query&titles={urllib.parse.quote(fname)}&prop=imageinfo&iiprop=url&format=json"
        try:
            d = json.loads(fetch_bytes(api, timeout=15).decode("utf-8", errors="ignore"))
            pages = d.get("query", {}).get("pages", {})
            for p in pages.values():
                ii = p.get("imageinfo")
                if ii and ii[0].get("url"):
                    data = fetch_bytes(ii[0]["url"], timeout=20)
                    im = Image.open(io.BytesIO(data)).convert("RGBA")
                    if im.width >= 200 and im.height >= 200:
                        buf = io.BytesIO()
                        im.save(buf, format="PNG")
                        return buf.getvalue()
        except Exception:
            pass
    return None


def fetch_wiki_all_support_cards() -> dict[str, list[dict]]:
    """Fetch latest Game:List_of_Support_Cards wikitext from umamusu.wiki and parse character -> cards."""
    api = f"{WIKI}/api.php?action=parse&page=Game:List_of_Support_Cards&prop=wikitext&format=json"
    try:
        raw = fetch_bytes(api, timeout=25).decode("utf-8", errors="ignore")
        wt = json.loads(raw).get("parse", {}).get("wikitext", {}).get("*", "")
        print(f"[wiki] Fetched List_of_Support_Cards wikitext: {len(wt)} chars")
        if not wt:
            return {}
        by_char: dict[str, list[dict]] = {}
        # Parse template entries or table rows containing 5-digit card IDs (10xxx, 20xxx, 30xxx)
        # Let's inspect format first and parse both template & pipe styles
        for m in re.finditer(r"\{\{SupportCardRow\|([^}]+)\}\}", wt):
            parts = [p.strip() for p in m.group(1).split("|")]
            kv = {}
            for p in parts:
                if "=" in p:
                    k, v = p.split("=", 1)
                    kv[k.strip().lower()] = v.strip()
            cid = kv.get("id", "")
            char = kv.get("character") or kv.get("char") or kv.get("name") or ""
            rar = kv.get("rarity", "")
            if cid and char:
                by_char.setdefault(char, []).append({"id": cid, "rarity": rar, "subtitle": kv.get("title", "")})
        if not by_char:
            # Generic regex for support card links / ids in wikitext
            # Print a snippet so we know the exact template name if needed
            print("[wiki] Sample snippet:", wt[:600].replace("\n", " | "))
            # Also try matching lines with 30xxx / 20xxx / 10xxx
            for line in wt.splitlines():
                m_id = re.search(r"\b([123]0\d{3})\b", line)
                if m_id:
                    cid = m_id.group(1)
                    rar = "SSR" if cid.startswith("3") else ("SR" if cid.startswith("2") else "R")
                    # Find character wikilinks [[Name]] or [[Name|...]]
                    links = re.findall(r"\[\[([^|\]]+)", line)
                    for lk in links:
                        if not lk.startswith(("File:", "Category:", "Game:")):
                            by_char.setdefault(lk.strip(), []).append({"id": cid, "rarity": rar, "subtitle": ""})
        print(f"[wiki] Parsed {len(by_char)} character entries from wiki")
        return by_char
    except Exception as e:
        print(f"[wiki] List_of_Support_Cards error: {e}")
        return {}


def main():
    rep = json.loads((WS / "tests" / "ssr_download_report.json").read_text(encoding="utf-8"))
    by_char_old = json.loads((PACK / "support_cards_parsed.json").read_text(encoding="utf-8"))
    wiki_by_char = fetch_wiki_all_support_cards()

    # Build combined normalized lookup
    combined: dict[str, list[dict]] = {}
    for src in (wiki_by_char, by_char_old):
        for cn, lst in src.items():
            combined.setdefault(norm(cn), []).extend(lst)

    # Known exact official support card IDs for scenario friends / group cards / recent SSRs
    KNOWN_EXTRA_IDS = {
        # Three Goddesses (official group SSR 30137 / individual scenario cards if any)
        "j_umax_godolphin": ["30137"],
        "j_umax_byerley": ["30137"],
        "j_umax_darley": ["30137"],
        # Known official Support Cards
        "j_umax_crown": ["30152", "30199", "30240", "20069"],
        "j_umax_lovesonly": ["30264", "30248"],
        "j_umax_furioso": ["30239", "30203"],
        "j_umax_sugarlights": ["30210", "30207"],
        "j_umax_venus": ["30160"],  # Project L'Arc Mei Satake / Venus Paques
        "j_umax_sonon": ["30188"],
        "j_umax_saintlite": ["30242"],
    }

    # 1. Fix the 10 404 errors first: try webp, wiki image, or fallback to another card ID of same character
    err_keys = [k for k, _ in rep["download_errors"]]
    print(f"\n=== Fixing {len(err_keys)} 404 cards ===")
    fixed_err = {}
    still_err = []
    for k in err_keys:
        rec = rep["records"][k]
        en = rec["en"]
        mc = rec.get("matched_char") or en
        cand_ids = [rec["id"]]
        for c in combined.get(norm(mc), []) + combined.get(norm(en), []):
            cid = str(c.get("id", ""))
            if cid and cid not in cand_ids:
                cand_ids.append(cid)
        # Prioritize SSR > SR > R among alternates
        def cid_rank(cid: str):
            return (0 if cid.startswith("3") else (1 if cid.startswith("2") else 2), int(cid) if cid.isdigit() else 99999)
        cand_ids_sorted = [cand_ids[0]] + sorted(cand_ids[1:], key=cid_rank)

        got = None
        got_src = ""
        for cid in cand_ids_sorted:
            data = try_download_gametora(cid)
            if data:
                got, got_src = data, f"gametora:{cid}"
                break
            data = try_download_wiki_support_img(cid)
            if data:
                got, got_src = data, f"wiki:{cid}"
                break
        if got:
            (SSR_DIR / f"{k}.png").write_bytes(got)
            fixed_err[k] = got_src
            print(f"  [FIXED] {k:20s} ({en:20s}) -> {got_src}")
        else:
            still_err.append((k, en, rec["zh"], cand_ids_sorted))
            print(f"  [STILL ERR] {k:20s} ({en:20s}) tried {cand_ids_sorted[:6]}")

    # 2. Check the 27 unmatched characters against wiki_by_char + wiki character page search
    print(f"\n=== Resolving {len(rep['no_support_card'])} unmatched characters ===")
    resolved_27 = {}
    final_no_card = []

    for r in rep["no_support_card"]:
        k, en, zh = r["key"], r["en"], r["zh"]
        n_en = norm(en)
        cands = combined.get(n_en, [])
        cand_ids = []
        for c in cands:
            cid = str(c.get("id", ""))
            if cid and cid not in cand_ids:
                cand_ids.append(cid)

        # If not in list, query wiki directly for character's support cards via opensearch/allimages
        if not cand_ids:
            try:
                q = urllib.parse.quote(f"{en} support card")
                api = f"{WIKI}/api.php?action=query&list=search&srsearch={q}&srlimit=5&format=json"
                sd = json.loads(fetch_bytes(api, timeout=15).decode("utf-8", errors="ignore"))
                for hit in sd.get("query", {}).get("search", []):
                    title = hit.get("title", "")
                    if "Support" in title or n_en in norm(title):
                        # Fetch page wikitext to look for 5-digit support ID
                        papi = f"{WIKI}/api.php?action=parse&page={urllib.parse.quote(title)}&prop=wikitext&format=json"
                        pd = json.loads(fetch_bytes(papi, timeout=15).decode("utf-8", errors="ignore"))
                        pwt = pd.get("parse", {}).get("wikitext", {}).get("*", "")
                        for mid in re.findall(r"\b([321]0\d{3})\b", pwt):
                            if mid not in cand_ids:
                                cand_ids.append(mid)
            except Exception:
                pass

        # Sort SSR first
        cand_ids.sort(key=lambda x: (0 if x.startswith("3") else (1 if x.startswith("2") else 2), int(x) if x.isdigit() else 99999))
        got = None
        got_src = ""
        for cid in cand_ids[:8]:
            data = try_download_gametora(cid)
            if data:
                got, got_src = data, f"gametora:{cid}"
                break
            data = try_download_wiki_support_img(cid)
            if data:
                got, got_src = data, f"wiki:{cid}"
                break
        if got:
            (SSR_DIR / f"{k}.png").write_bytes(got)
            resolved_27[k] = got_src
            print(f"  [FOUND] {k:22s} ({en:20s}) -> {got_src}")
        else:
            final_no_card.append({"key": k, "en": en, "zh": zh})
            print(f"  [NO CARD] {k:22s} | {en:22s} | {zh}")

    print(f"\n=== Summary ===")
    print(f"Fixed 404s: {len(fixed_err)}/{len(err_keys)}, Still err: {len(still_err)}")
    print(f"Resolved from 27 unmatched: {len(resolved_27)}/{len(rep['no_support_card'])}")
    print(f"Final NO support card count: {len(final_no_card) + len(still_err)}")
    total_ssr_files = len(list(SSR_DIR.glob("*.png")))
    print(f"Total PNGs now in uma_official_pack/ssr: {total_ssr_files} / 165")

    out = {
        "fixed_404": fixed_err,
        "still_404": still_err,
        "resolved_from_27": resolved_27,
        "final_no_card": final_no_card,
        "total_ssr_files": total_ssr_files,
    }
    (WS / "tests" / "ssr_resolution_v2.json").write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
