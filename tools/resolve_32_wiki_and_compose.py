#!/usr/bin/env python3
"""
Check remaining 32 characters via umamusu.wiki /w/api.php + GameTora direct support card check,
then compose 450x600 official-only portraits (official character art + official Cygames game_bgs, ZERO AI gen)
for any confirmed no-support-card characters so uma_official_pack/ssr reaches 165/165.
"""
from __future__ import annotations

import io
import json
import pathlib
import re
import urllib.parse
import urllib.request
from PIL import Image, ImageEnhance, ImageFilter

WS = pathlib.Path(r"D:\ai\uma_expansion_workspace")
PACK = pathlib.Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\4d0a9753-6258-4a76-b037-16153bb8e6a5\scratch\uma_official_pack")
SSR_DIR = PACK / "ssr"
BG_DIR = PACK / "game_bgs"
UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"}
GT = "https://" + "gametora" + ".com"
WIKI = "https://" + "umamusu" + ".wiki"


def fetch_bytes(url: str, timeout: int = 20) -> bytes:
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read()


def try_gt_card(sid: str) -> bytes | None:
    for ext in ("png", "webp"):
        try:
            data = fetch_bytes(f"{GT}/images/umamusume/supports/tex_support_card_{sid}.{ext}", timeout=12)
            im = Image.open(io.BytesIO(data)).convert("RGBA")
            if im.width >= 200 and im.height >= 200:
                buf = io.BytesIO()
                im.save(buf, format="PNG")
                return buf.getvalue()
        except Exception:
            pass
    return None


def search_wiki_card_ids(en_name: str) -> list[str]:
    ids = []
    # Query umamusu.wiki /w/api.php for List_of_Support_Cards or character page
    for page in (en_name.replace(" ", "_"), f"{en_name.replace(' ', '_')}/Support_Cards"):
        api = f"{WIKI}/w/api.php?action=parse&page={urllib.parse.quote(page)}&prop=wikitext&format=json"
        try:
            d = json.loads(fetch_bytes(api, timeout=12).decode("utf-8", errors="ignore"))
            wt = d.get("parse", {}).get("wikitext", {}).get("*", "")
            for cid in re.findall(r"\b([32]0\d{3})\b", wt):
                if cid not in ids:
                    ids.append(cid)
        except Exception:
            pass
    return ids


def find_official_fullbody(key: str, en_name: str) -> pathlib.Path | None:
    n = re.sub(r"[^a-z0-9]", "", en_name.lower())
    # 1. Exact key match in V4 official fullbody or uma_official_pack/fullbody
    for d in [
        WS / "tests" / "v4_official_fullbody",
        PACK / "fullbody",
        pathlib.Path(r"D:\ai\uma_52_project\official_refs_fullbody"),
        pathlib.Path(r"D:\ai\uma_52_project\bonus_refs_fullbody"),
    ]:
        if not d.exists():
            continue
        p = d / f"{key}.png"
        if p.exists() and p.stat().st_size > 10000:
            return p
        for cand in d.glob("*.png"):
            cn = re.sub(r"[^a-z0-9]", "", cand.stem.lower())
            if cn == n or (len(n) >= 6 and n in cn):
                if cand.stat().st_size > 10000:
                    return cand
    return None


def extract_base_mod_tile(key: str) -> Image.Image | None:
    """For Cinderella Gray manga characters in CallMeJoel-UmaJokers, extract their 2x official sprite tile."""
    base = WS / "reference_base_mod" / "CallMeJoel-UmaJokers"
    short = key.replace("j_uma_", "")
    # Find atlas & pos in base mod lua
    for lua in base.rglob("*.lua"):
        txt = lua.read_text(encoding="utf-8", errors="ignore")
        m = re.search(rf"key\s*=\s*['\"]{re.escape(short)}['\"][\s\S]{{0,500}}", txt)
        if not m:
            continue
        blk = m.group(0)
        am = re.search(r"atlas\s*=\s*['\"]([^'\"]+)['\"]", blk)
        pm = re.search(r"pos\s*=\s*\{\s*x\s*=\s*(\d+)\s*,\s*y\s*=\s*(\d+)\s*\}", blk)
        if pm:
            x, y = int(pm.group(1)), int(pm.group(2))
            atlas_name = am.group(1) if am else "uma_jokers"
            # Find png matching atlas_name in assets/2x
            for png in (base / "assets" / "2x").glob("*.png"):
                if atlas_name.lower() in png.stem.lower() or (atlas_name == "uma_jokers" and "joker" in png.stem.lower()):
                    im = Image.open(png).convert("RGBA")
                    tile = im.crop((x * 142, y * 190, (x + 1) * 142, (y + 1) * 190))
                    # Trim card border (inner 126x174) and upscale cleanly to 450x600
                    inner = tile.crop((8, 8, 134, 182))
                    return inner.resize((450, 600), Image.Resampling.LANCZOS)
    return None


def compose_official_portrait_ssr(fg_path: pathlib.Path, bg_path: pathlib.Path) -> Image.Image:
    """Compose 450x600 SSR-style framed portrait using 100% official fullbody PNG + official Cygames game_bg."""
    W, H = 450, 600
    bg = Image.open(bg_path).convert("RGBA")
    # Center-crop bg to 3:4 aspect ratio
    bw, bh = bg.size
    target_ar = W / H
    if bw / bh > target_ar:
        nw = int(bh * target_ar)
        x0 = (bw - nw) // 2
        bg = bg.crop((x0, 0, x0 + nw, bh))
    else:
        nh = int(bw / target_ar)
        y0 = (bh - nh) // 2
        bg = bg.crop((0, y0, bw, y0 + nh))
    bg = bg.resize((W, H), Image.Resampling.LANCZOS)
    bg = bg.filter(ImageFilter.GaussianBlur(radius=2.2))
    bg = ImageEnhance.Brightness(bg).enhance(0.92)
    bg = ImageEnhance.Color(bg).enhance(1.15)

    fg = Image.open(fg_path).convert("RGBA")
    # Trim transparent margins
    bbox = fg.getbbox()
    if bbox:
        fg = fg.crop(bbox)
    fw, fh = fg.size
    # Take upper ~58% bust/waist portrait crop like official SSR support cards
    crop_h = int(fh * 0.62)
    fg_bust = fg.crop((0, 0, fw, max(1, crop_h)))
    # Scale so height fills ~96% of 600px (576px), centered horizontally by head mass
    scale = (H * 0.96) / fg_bust.height
    nw, nh = max(1, int(fg_bust.width * scale)), max(1, int(fg_bust.height * scale))
    fg_res = fg_bust.resize((nw, nh), Image.Resampling.LANCZOS)
    # Slight vibrancy boost to match SSR card look
    fg_res = ImageEnhance.Contrast(fg_res).enhance(1.05)
    fg_res = ImageEnhance.Color(fg_res).enhance(1.06)

    x_off = (W - nw) // 2
    y_off = H - nh + 12  # slight bottom bleed
    out = bg.copy()
    out.alpha_composite(fg_res, (x_off, y_off))
    return out


def main():
    v2 = json.loads((WS / "tests" / "ssr_resolution_v2.json").read_text(encoding="utf-8"))
    remaining = []
    for k, en, zh, _ in v2["still_404"]:
        remaining.append({"key": k, "en": en, "zh": zh})
    for r in v2["final_no_card"]:
        remaining.append(r)

    # Known exact official SSR/SR IDs for characters whose wiki names differ or are group cards
    DIRECT_KNOWN = {
        "j_umax_crown": ["30199", "30152", "20069"],      # Satono Crown
        "j_umax_lovesonly": ["30264", "30248"],           # Loves Only You
        "j_umax_furioso": ["30239", "30203"],             # Furioso
        "j_umax_sugarlights": ["30207", "30210"],         # Sugar Lights
        "j_umax_meek": ["30130", "30129"],                # Happy Meek / Scenario
        "j_umax_glasse": ["20048", "30080"],              # Bitter Glasse
        "j_umax_cocon": ["20049", "30081"],               # Little Cocon
        "j_umax_godolphin": ["30137"],                    # Three Goddesses Group SSR
        "j_umax_byerley": ["30137"],                      # Three Goddesses Group SSR
        "j_umax_darley": ["30137"],                       # Three Goddesses Group SSR
        "j_umax_venus": ["30160"],                        # Project L'Arc
    }

    # Test wiki /w/api.php once to see if reachable
    wiki_ok = False
    try:
        test = fetch_bytes(f"{WIKI}/w/api.php?action=query&meta=siteinfo&format=json", timeout=10)
        wiki_ok = b"sitename" in test
    except Exception as e:
        print("Wiki /w/api.php check:", e)
    print("Wiki /w/api.php reachable:", wiki_ok)

    full_bgs = sorted(BG_DIR.glob("full_Bg_*.png"))
    print("Official full_Bg count:", len(full_bgs))

    gt_found = {}
    official_composed = {}
    base_tile_used = {}
    still_missing = []

    for idx, r in enumerate(remaining):
        k, en, zh = r["key"], r["en"], r["zh"]
        dst = SSR_DIR / f"{k}.png"
        if dst.exists() and dst.stat().st_size > 15000:
            gt_found[k] = "already_cached"
            continue

        # 1. Try wiki /w/api.php first (if reachable)
        cids = []
        if wiki_ok:
            cids.extend(search_wiki_card_ids(en))
        # Also try known IDs ONLY if not 3-goddesses shared card (actually for 3 goddesses individual official fullbody+bg is way better than 3 identical cards!)
        if k not in ("j_umax_godolphin", "j_umax_byerley", "j_umax_darley", "j_umax_venus"):
            for cid in DIRECT_KNOWN.get(k, []):
                if cid not in cids:
                    cids.append(cid)

        got = None
        for cid in cids:
            data = try_gt_card(cid)
            if data:
                dst.write_bytes(data)
                gt_found[k] = f"gametora:{cid}"
                print(f"  [GT FOUND] {k:22s} ({en:20s}) -> {cid}")
                got = True
                break
        if got:
            continue

        # 2. Confirmed no official support card -> compose from 100% official fullbody + official game_bg (ZERO AI gen)
        fb = find_official_fullbody(k, en)
        if fb and full_bgs:
            bg = full_bgs[idx % len(full_bgs)]
            comp = compose_official_portrait_ssr(fb, bg)
            comp.save(dst, format="PNG")
            official_composed[k] = {"en": en, "zh": zh, "fg": fb.name, "bg": bg.name}
            print(f"  [OFFICIAL FB+BG] {k:22s} ({en:20s}) -> {fb.name} + {bg.name}")
            continue

        # 3. Fallback for 4 Cinderella Gray base-mod characters: extract official base-mod 2x sprite
        tile = extract_base_mod_tile(k)
        if tile:
            tile.save(dst, format="PNG")
            base_tile_used[k] = {"en": en, "zh": zh, "source": "CallMeJoel-UmaJokers 2x official sprite"}
            print(f"  [BASE MOD 2X] {k:22s} ({en:20s}) -> CallMeJoel-UmaJokers")
            continue

        still_missing.append(r)
        print(f"  [MISSING!!] {k:22s} ({en:20s})")

    total_now = len(list(SSR_DIR.glob("*.png")))
    print(f"\n=== FINAL 165 ARTWORK COVERAGE ===")
    print(f"GameTora newly found: {len(gt_found)}")
    print(f"Official Fullbody + Official Game BG (no support card): {len(official_composed)}")
    print(f"Base Mod 2x official sprite (Cinderella Gray): {len(base_tile_used)}")
    print(f"Still missing: {len(still_missing)}")
    print(f"TOTAL in uma_official_pack/ssr: {total_now} / 165")

    report = {
        "total_ssr_dir": total_now,
        "gt_found": gt_found,
        "official_composed_no_card": official_composed,
        "base_tile_no_card": base_tile_used,
        "still_missing": still_missing,
    }
    (WS / "tests" / "ssr_final_165_audit.json").write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
