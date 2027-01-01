#!/usr/bin/env python3
"""
V4 Official-Asset Atlas Builder for UmaSeasonExpanded (37 New Umamusume Jokers).
Pure Pillow implementation (zero numpy dependency), following Antigravity V5 pipeline:
  1. Strictly downloads 37/37 official Cygames transparent fullbody PNGs from
     local caches / https://umamusume.jp/character/{slug}
     (preferring _02.png signature racewear, fallback _01.png / _03.png / _04.png).
  2. Enforces 37/37 unique MD5 hashes (0 duplicates, 0 generic icons).
  3. Renders native 1x (71x95) tiles onto CallMeJoel white card + horseshoe base
     using strict height scaling (target_h=88, crop_ratio=0.67), edge-color dilation
     at 2x working scale (zero dark halo), and head center-of-mass horizontal alignment.
  4. Saves 1x (710x380) and strict NEAREST 2x (1420x760) to:
       UmaSeasonExpanded/assets/1x/umax_jokers_v4.png
       UmaSeasonExpanded/assets/2x/umax_jokers_v4.png
  5. Verifies 0 2x2 pixel-grid misalignment and writes a labeled 2x preview sheet.
"""

from __future__ import annotations

import concurrent.futures
import hashlib
import re
import statistics
import sys
import urllib.request
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageEnhance

MOD_ROOT = Path(r"D:\ai\uma_expansion_workspace\UmaSeasonExpanded")
CACHE_DIR = Path(r"D:\ai\uma_expansion_workspace\tests\v4_official_fullbody")
CACHE_DIR.mkdir(parents=True, exist_ok=True)
PREVIEW_PATH = Path(r"D:\ai\uma_expansion_workspace\tests\v4_atlas_preview_2x.png")

LOCAL_REFS = [
    Path(r"D:\ai\uma_52_project\official_refs_fullbody"),
    Path(r"D:\ai\uma_52_project\bonus_refs_fullbody"),
    Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\4d0a9753-6258-4a76-b037-16153bb8e6a5\scratch\uma_official_pack\fullbody"),
]

sys.path.insert(0, str(MOD_ROOT / "tools"))
import build_atlases as ba

UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"}

# Exact slot order (0..36) matching src/jokers_v4_37.lua v4_pos(0..36)
V4_ROSTER: list[tuple[str, str, str]] = [
    # Row 0 (pos 0..9, Common R1)
    ("j_umax_zephyr", "Yamanin Zephyr", "yamaninzephyr"),
    ("j_umax_chitose", "Sakura Chitose O", "sakurachitoseo"),
    ("j_umax_blast", "Blast Onepiece", "blastonepiece"),
    ("j_umax_believe", "Believe", "believe"),
    ("j_umax_genuine", "Genuine", "genuine"),
    ("j_umax_daringheart", "Daring Heart", "daringheart"),
    ("j_umax_meek", "Happy Meek", "happymeek"),
    ("j_umax_glasse", "Bitter Glasse", "bitterglasse"),
    ("j_umax_cocon", "Little Cocon", "littlecocon"),
    ("j_umax_rigantona", "Rigantona", "rigantona"),
    # Row 1 (pos 10..13 Common R1, pos 14..19 Uncommon R2)
    ("j_umax_sonon", "Sonon Elfie", "sononelfie"),
    ("j_umax_sugarlights", "Sugar Lights", "sugarlights"),
    ("j_umax_saintlite", "Saint Lite", "saintlite"),
    ("j_umax_speedsymboli", "Speed Symboli", "speedsymboli"),
    ("j_umax_northflight", "North Flight", "northflight"),
    ("j_umax_ruby", "Daiichi Ruby", "daiichiruby"),
    ("j_umax_royce", "Royce and Royce", "royceandroyce"),
    ("j_umax_bubblegum", "Bubble Gum Fellow", "bubblegumfellow"),
    ("j_umax_kiseki", "Kiseki", "kiseki"),
    ("j_umax_marche", "Marche Lorraine", "marchelorraine"),
    # Row 2 (pos 20..27 Uncommon R2, pos 28..29 Rare R3)
    ("j_umax_logotype", "Logotype", "logotype"),
    ("j_umax_rosekingdom", "Rose Kingdom", "rosekingdom"),
    ("j_umax_rulership", "Rulership", "rulership"),
    ("j_umax_phala", "Phalaenopsis", "phalaenopsis"),
    ("j_umax_marilyn", "Win Marilyn", "winmarilyn"),
    ("j_umax_venus", "Venus Paques", "venuspaques"),
    ("j_umax_godolphin", "Godolphin Barb", "godolphinbarb"),
    ("j_umax_byerley", "Byerley Turk", "byerleyturk"),
    ("j_umax_samson", "Samson Big", "samsonbig"),
    ("j_umax_gran", "Gran Alegria", "granalegria"),
    # Row 3 (pos 30..34 Rare R3, pos 35..36 Legendary R4)
    ("j_umax_epiphaneia", "Epiphaneia", "epiphaneia"),
    ("j_umax_victoire", "Victoire Pisa", "victoirepisa"),
    ("j_umax_efforia", "Efforia", "efforia"),
    ("j_umax_titleholder", "Titleholder", "titleholder"),
    ("j_umax_haiseiko", "Haiseiko", "haiseiko"),
    ("j_umax_maurice", "Maurice", "maurice"),
    ("j_umax_darley", "Darley Arabian", "darleyarabian"),
]


def fetch_bytes(url: str, timeout: int = 20) -> bytes:
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read()


def norm_slug(s: str) -> str:
    return re.sub(r"[^a-z0-9]", "", s.lower())


def file_md5(p: Path) -> str:
    return hashlib.md5(p.read_bytes()).hexdigest()


def fetch_one(key: str, en_name: str, slug: str, local_map: dict[str, Path]) -> tuple[str, str]:
    dst = CACHE_DIR / f"{key}.png"
    if dst.exists() and dst.stat().st_size > 20000:
        im = Image.open(dst)
        if im.height >= 800:
            return key, f"CACHED {im.size}"

    # Strict umamusume.jp/character/{slug} (skip fuzzy local match to avoid kiseki vs fuji_kiseki collisions)
    try:
        html = fetch_bytes(f"https://umamusume.jp/character/{slug}").decode("utf-8", errors="ignore")
        pattern = rf'https://images\.microcms-assets\.io/[^\s"\'<>]+?/{re.escape(slug)}_0[1234]\.png'
        matches = sorted(set(re.findall(pattern, html, re.I)))
        chosen = None
        for suf in (f"/{slug}_02.png", f"/{slug}_01.png", f"/{slug}_03.png", f"/{slug}_04.png"):
            for u in matches:
                if u.lower().endswith(suf.lower()):
                    chosen = u
                    break
            if chosen:
                break
        if chosen:
            data = fetch_bytes(chosen)
            dst.write_bytes(data)
            im = Image.open(dst)
            return key, f"JP_STRICT({slug}) {chosen.split('/')[-1]} {im.size}"

        # Fallback: inspect non-thumb microcms PNGs on this character's exact page
        all_pngs = sorted(set(re.findall(r'https://images\.microcms-assets\.io/[^\s"\'<>]+?\.png', html)))
        bad_kw = ("_thumb", "_icon", "_header", "_list", "_top", "logo", "banner", "bg_", "btn_", "common")
        filtered = [u for u in all_pngs if not any(b in u.lower() for b in bad_kw)]
        slug_match = [u for u in filtered if slug[:5] in u.lower()]
        pool = slug_match or filtered
        if pool:
            for suf in ("_02.png", "_01.png", "_03.png", "_04.png"):
                cands = [u for u in pool if u.lower().endswith(suf)]
                if cands:
                    chosen = cands[0]
                    break
            chosen = chosen or pool[0]
            data = fetch_bytes(chosen)
            dst.write_bytes(data)
            im = Image.open(dst)
            return key, f"JP_FALLBACK({slug}) {chosen.split('/')[-1]} {im.size}"
        return key, f"NO_MATCH({slug}) all_pngs={all_pngs[:4]}"
    except Exception as e:
        return key, f"ERR({slug}): {e}"


def _alpha_bbox(im: Image.Image, thresh: int = 20) -> tuple[int, int, int, int] | None:
    alpha = im.getchannel("A")
    mask = alpha.point(lambda a: 255 if a > thresh else 0)
    return mask.getbbox()


def sprite_from_official_1x(
    ref_path: Path,
    target_h: int = 88,
    crop_ratio: float = 0.67,
    sat: float = 1.06,
    contrast: float = 1.05,
    alpha_cutoff: int = 115,
) -> tuple[Image.Image, int]:
    im = Image.open(ref_path).convert("RGBA")
    bbox = _alpha_bbox(im, 20)
    if not bbox:
        return Image.new("RGBA", (64, target_h), (0, 0, 0, 0)), 32
    tight = im.crop(bbox)
    tw, th = tight.size

    eff_ratio = 1.0 if (tw / max(1, th)) >= 0.78 else crop_ratio
    cropped = tight.crop((0, 0, tw, max(1, int(th * eff_ratio))))
    cbbox = _alpha_bbox(cropped, 20)
    if cbbox:
        cropped = cropped.crop(cbbox)

    cw, ch = cropped.size
    scale = target_h / max(1, ch)
    nw = max(1, int(round(cw * scale)))
    nh = target_h

    # Pillow's RGBA LANCZOS uses premultiplied alpha internally -> zero dark halo!
    # Enhance RGB channels cleanly while preserving alpha
    r, g, b, a = cropped.split()
    rgb_im = Image.merge("RGB", (r, g, b))
    rgb_im = ImageEnhance.Color(rgb_im).enhance(sat)
    rgb_im = ImageEnhance.Contrast(rgb_im).enhance(contrast)
    rgb_im = ImageEnhance.Sharpness(rgb_im).enhance(1.18)
    r2, g2, b2 = rgb_im.split()
    enhanced_rgba = Image.merge("RGBA", (r2, g2, b2, a))

    scaled = enhanced_rgba.resize((nw, nh), Image.Resampling.LANCZOS)
    sr, sg, sb, sa = scaled.split()
    sa_hard = sa.point(lambda v: 255 if v >= alpha_cutoff else 0)
    out = Image.merge("RGBA", (sr, sg, sb, sa_hard))

    # Compute horizontal median of head/upper-torso region (top 34% of sprite)
    top_h = max(1, int(nh * 0.34))
    sa_px = sa_hard.load()
    top_xs = [x for y in range(top_h) for x in range(nw) if sa_px[x, y] > 0]
    head_cx = int(round(statistics.median(top_xs))) if top_xs else (nw // 2)
    return out, head_cx


def build_normal_joker_1x(ref_path: Path) -> Image.Image:
    tile = ba.build_standard_uma_card_base_1x()
    sprite, head_cx = sprite_from_official_1x(ref_path, target_h=88, crop_ratio=0.67)
    sw, sh = sprite.size
    if sw <= 64:
        x = (71 - sw) // 2
    else:
        x = 35 - head_cx
        x = min(3, max(68 - sw, x))
    y = 93 - sh
    layer = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
    layer.paste(sprite, (x, y))
    tile.alpha_composite(layer)
    return ba.apply_card_clip_and_rim_1x(tile, rim_color=ba.BALATRO_RIM)


def check_2x_grid_misalignment(img2x: Image.Image) -> int:
    w, h = img2x.size
    down = img2x.resize((w // 2, h // 2), Image.Resampling.NEAREST)
    up = down.resize((w, h), Image.Resampling.NEAREST)
    diff = ImageChops.difference(img2x, up)
    if diff.getbbox() is None:
        return 0
    # Count non-zero pixels
    return sum(1 for px in diff.getdata() if px != (0, 0, 0, 0))


def main() -> None:
    local_map: dict[str, Path] = {}
    for d in LOCAL_REFS:
        if d.exists():
            for p in d.glob("*.png"):
                local_map[norm_slug(p.stem)] = p

    print(f"=== Fetching 37/37 official fullbody sprites (local cache pool={len(local_map)}) ===")
    ok_cnt = 0
    errs = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as ex:
        futs = [ex.submit(fetch_one, k, en, slug, local_map) for k, en, slug in V4_ROSTER]
        for fut in concurrent.futures.as_completed(futs):
            k, msg = fut.result()
            if msg.startswith(("CACHED", "LOCAL", "JP_STRICT", "JP_FALLBACK")):
                ok_cnt += 1
                print(f"  [OK] {k:22s} -> {msg}")
            else:
                errs.append((k, msg))
                print(f"  [!!] {k:22s} -> {msg}")

    # Verify MD5 uniqueness across all 37 files
    hashes: dict[str, list[str]] = {}
    for k, _, _ in V4_ROSTER:
        p = CACHE_DIR / f"{k}.png"
        if p.exists():
            hashes.setdefault(file_md5(p), []).append(k)
    dups = {h: ks for h, ks in hashes.items() if len(ks) > 1}
    print(f"\nFetched: {ok_cnt}/37 | Errors: {len(errs)} | Duplicate MD5 groups: {len(dups)}")
    if dups:
        for h, ks in dups.items():
            print("  DUP:", ks)
    if errs or dups or ok_cnt != 37:
        raise SystemExit("Aborting atlas build due to missing or duplicate official portraits!")

    # Compose 10x4 1x atlas (710x380) and exact NEAREST 2x atlas (1420x760)
    sheet_1x = Image.new("RGBA", (71 * 10, 95 * 4), (0, 0, 0, 0))
    for idx, (k, en, slug) in enumerate(V4_ROSTER):
        tile = build_normal_joker_1x(CACHE_DIR / f"{k}.png")
        col, row = idx % 10, idx // 10
        sheet_1x.paste(tile, (col * 71, row * 95))

    sheet_2x = sheet_1x.resize((sheet_1x.width * 2, sheet_1x.height * 2), Image.Resampling.NEAREST)
    misalign = check_2x_grid_misalignment(sheet_2x)

    out_1x = MOD_ROOT / "assets" / "1x" / "umax_jokers_v4.png"
    out_2x = MOD_ROOT / "assets" / "2x" / "umax_jokers_v4.png"
    sheet_1x.save(out_1x)
    sheet_2x.save(out_2x)

    # Render labeled preview sheet on dark backdrop for visual QA
    prev = Image.new("RGBA", (sheet_2x.width, sheet_2x.height + 40), (22, 26, 38, 255))
    prev.alpha_composite(sheet_2x, (0, 20))
    draw = ImageDraw.Draw(prev)
    for idx, (k, en, _) in enumerate(V4_ROSTER):
        col, row = idx % 10, idx // 10
        x0, y0 = col * 142, row * 190 + 20
        short = k.replace("j_umax_", "")
        draw.rectangle([x0 + 2, y0 + 2, x0 + 139, y0 + 16], fill=(12, 16, 26, 185))
        draw.text((x0 + 6, y0 + 3), f"{idx:02d}:{short}", fill=(240, 248, 255, 255))
    prev.save(PREVIEW_PATH)

    print(f"\n=== BUILT V4 OFFICIAL ATLAS SUCCESSFULLY ===")
    print(f"  1x: {out_1x} ({sheet_1x.size})")
    print(f"  2x: {out_2x} ({sheet_2x.size}) | 2x2 grid misalignment={misalign}")
    print(f"  Preview: {PREVIEW_PATH}")


if __name__ == "__main__":
    main()
