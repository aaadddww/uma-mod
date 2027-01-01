#!/usr/bin/env python3
"""
Build 165/165 Native-HD Static (10x17) + 16-Frame Seamless Animated SSR Atlases
(umax_awakened_anim_0..16.png, 1x & 2x) reusing the exact rebuild_v3_hd_ssr.py renderer.
Also writes tests/awakening_165_manifest.json with stable unique IDs, coordinates, names, and VFX themes.
"""
from __future__ import annotations

import concurrent.futures
import hashlib
import importlib.util
import json
import pathlib
import re
import sys
import time
import numpy as np
from PIL import Image

WS = pathlib.Path(r"D:\ai\uma_expansion_workspace")
MOD = WS / "UmaSeasonExpanded"
OUT_1X = MOD / "assets" / "1x"
OUT_2X = MOD / "assets" / "2x"
SSR_DIR = pathlib.Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\4d0a9753-6258-4a76-b037-16153bb8e6a5\scratch\uma_official_pack\ssr")
REBUILD_PY = pathlib.Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\30aef828-3388-4dc4-87ac-f1c95b6abf3a\scratch\rebuild_v3_hd_ssr.py")

# Load rebuild_v3_hd_ssr module dynamically
spec = importlib.util.spec_from_file_location("rebuild_v3_hd_ssr", str(REBUILD_PY))
v3 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v3)

# 8 VFX themes & palettes matching rebuild_v3_hd_ssr.py
THEME_PALETTES = [
    ("star_idol",  (110, 215, 255), (255, 232, 120)),
    ("sakura",     (255, 155, 205), (255, 230, 240)),
    ("lightning",  (140, 235, 255), (255, 248, 195)),
    ("turf_wind",  (115, 245, 172), (235, 255, 195)),
    ("fire_ember", (255, 120,  80), (255, 222, 118)),
    ("gold_aura",  (255, 215, 115), (255, 248, 210)),
    ("blue_rose",  (125, 175, 255), (225, 238, 255)),
    ("cyber_hud",  ( 95, 242, 255), (195, 255, 255)),
]

# Lore-curated theme overrides for notable characters
THEME_HINTS = {
    "sakura": ["sakura", "haru", "chiyono", "laurel", "chitose", "flower", "nishino", "curren", "mayano", "phala", "buena", "kraft", "still"],
    "lightning": ["tamamo", "vodka", "flash", "tachyon", "digital", "turbo", "twin", "calstone", "shakur", "biko", "kiseki", "duramente"],
    "fire_ember": ["amazon", "condor", "scarlet", "daiwa", "kitasan", "orfevre", "gentil", "brian", "ace", "gimlet", "furioso", "titleholder", "helios", "windy", "dantsu", "maruzensky"],
    "blue_rose": ["mcqueen", "rice", "taishin", "cafe", "dober", "ramonu", "verxina", "cheval", "bright", "ardan", "ryan", "palmer", "chrono", "dream", "cesario", "groove", "neouniverse", "neo", "almond"],
    "turf_wind": ["suzuka", "grass", "seiun", "diamond", "crown", "kinghalo", "pocket", "ines", "nature", "biwa", "creek", "rudolf", "sirius", "kris", "tact", "daring", "zephyr", "northflight"],
    "cyber_hud": ["bourbon", "sugarlights", "transcend", "neo", "rigantona"],
    "gold_aura": ["oguri", "opera", "staygold", "goldcity", "city", "goldship", "godolphin", "byerley", "darley", "saintlite", "speedsymboli", "maurice", "haiseiko", "epiphaneia", "rudolf", "ntr", "robroy", "miracle", "acute"],
}

def pick_theme(key: str, en: str) -> tuple[str, tuple[int,int,int], tuple[int,int,int]]:
    low = (key + " " + en).lower()
    for th, kws in THEME_HINTS.items():
        if any(kw in low for kw in kws):
            for t_name, c1, c2 in THEME_PALETTES:
                if t_name == th:
                    return t_name, c1, c2
    h = int(hashlib.md5(key.encode()).hexdigest()[:8], 16)
    return THEME_PALETTES[h % len(THEME_PALETTES)]


def build_manifest() -> list[dict]:
    cov = json.loads((WS / "tests" / "pending_ssr_coverage.json").read_text(encoding="utf-8"))
    # Parse localization names for all 165
    BASE = WS.parent / "uma_expansion_workspace" / "reference_base_mod" / "CallMeJoel-UmaJokers"
    def parse_loc(p: pathlib.Path) -> dict[str, str]:
        txt = p.read_text(encoding="utf-8", errors="ignore")
        return {m.group(1): m.group(2) for m in re.finditer(r"(j_uma[x]?_[a-z0-9_]+)\s*=\s*\{\s*name\s*=\s*\"([^\"]+)\"", txt)}
    en_map = {**parse_loc(BASE / "localization" / "en-us.lua"), **parse_loc(MOD / "localization" / "en-us.lua")}
    zh_map = {**parse_loc(BASE / "localization" / "zh_CN.lua"), **parse_loc(MOD / "localization" / "zh_CN.lua")}

    # First 40 MUST keep exact order, id, pos, and theme from rebuild_v3_hd_ssr.AWAKENED_SPECS
    manifest = []
    used_keys = set()
    used_ids = set()

    for idx, (key, uid, y, x, theme, c1, c2) in enumerate(v3.AWAKENED_SPECS):
        manifest.append({
            "index": idx,
            "key": key,
            "id": uid,
            "en": en_map.get(key, uid),
            "zh": zh_map.get(key, uid),
            "x": x,
            "y": y,
            "is_v3_existing": True,
            "theme": theme,
            "c1": list(c1),
            "c2": list(c2),
        })
        used_keys.add(key)
        used_ids.add(uid)

    # All active keys (ensure j_uma_tamamo is included in total 165; note audit script found 164 because tamamo is in base loc)
    all_keys = list(cov["all_active_keys"])
    if "j_uma_tamamo" not in all_keys:
        all_keys.insert(0, "j_uma_tamamo")

    pending_keys = [k for k in all_keys if k not in used_keys]
    print(f"Existing 40 + Pending {len(pending_keys)} = {40 + len(pending_keys)} total")
    assert 40 + len(pending_keys) == 165, f"Expected 165, got {40 + len(pending_keys)}"

    for i, key in enumerate(pending_keys):
        idx = 40 + i
        x = idx % 10
        y = idx // 10
        raw_id = key.replace("j_umax_", "").replace("j_uma_", "")
        uid = raw_id
        if uid in used_ids:
            # Disambiguate cleanly (e.g., j_uma_groove vs j_umax_groove)
            uid = ("uma_" if key.startswith("j_uma_") else "umax_") + raw_id
        assert uid not in used_ids, f"Duplicate id {uid} for {key}"
        used_ids.add(uid)
        en = en_map.get(key, raw_id)
        zh = zh_map.get(key, raw_id)
        theme, c1, c2 = pick_theme(key, en)
        manifest.append({
            "index": idx,
            "key": key,
            "id": uid,
            "en": en,
            "zh": zh,
            "x": x,
            "y": y,
            "is_v3_existing": False,
            "theme": theme,
            "c1": list(c1),
            "c2": list(c2),
        })

    (WS / "tests" / "awakening_165_manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    return manifest


def render_one_card(entry: dict) -> tuple[int, int, int, bytes, list[bytes]]:
    """Worker: render static 2x tile + 16 animated 2x frames for one card."""
    src = SSR_DIR / f"{entry['key']}.png"
    assert src.exists(), f"Missing SSR artwork: {src}"
    st2 = v3.render_static_hd_2x(src)
    seq2 = v3.render_v3_hd_frames_2x(
        src, entry["theme"], tuple(entry["c1"]), tuple(entry["c2"]), entry["index"], 16
    )
    return entry["index"], entry["x"], entry["y"], st2.tobytes(), [f.tobytes() for f in seq2]


def main():
    t0 = time.time()
    manifest = build_manifest()
    num_rows = 17  # 17 rows x 10 cols = 170 slots (165 used)
    NUM_FRAMES = 16

    # Check if we can skip re-rendering anim groups 0..3 if they already exist at 2272x1900
    skip_existing_anim = all((OUT_2X / f"umax_awakened_anim_{g}.png").exists() for g in range(4))
    print(f"Rendering 165 static HD tiles + anim groups (skip_existing_0_3={skip_existing_anim})...")

    static_2x = Image.new("RGBA", (142 * 10, 190 * num_rows), (0, 0, 0, 0))
    # Only allocate animated canvases for groups we are generating
    start_grp = 4 if skip_existing_anim else 0
    atlases_2x = {
        g: Image.new("RGBA", (142 * NUM_FRAMES, 190 * 10), (0, 0, 0, 0))
        for g in range(start_grp, num_rows)
    }

    # Copy existing rows 0..3 static tiles from existing 2x static if available, else render all
    if skip_existing_anim and (OUT_2X / "umax_awakened.png").exists():
        old_st = Image.open(OUT_2X / "umax_awakened.png").convert("RGBA")
        if old_st.width == 1420 and old_st.height >= 760:
            static_2x.paste(old_st.crop((0, 0, 1420, 760)), (0, 0))
            to_render = [e for e in manifest if e["y"] >= 4]
        else:
            to_render = manifest
    else:
        to_render = manifest

    print(f"Cards to render (16 frames + static each): {len(to_render)}")

    # Use ThreadPoolExecutor (numpy + Pillow release GIL heavily; avoids Windows multiprocessing spawn overhead)
    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as ex:
        futs = [ex.submit(render_one_card, e) for e in to_render]
        for fut in concurrent.futures.as_completed(futs):
            idx, x, y, st_bytes, seq_bytes = fut.result()
            st_im = Image.frombytes("RGBA", (142, 190), st_bytes)
            static_2x.paste(st_im, (x * 142, y * 190))
            if y in atlases_2x:
                for fi, fb in enumerate(seq_bytes):
                    fr_im = Image.frombytes("RGBA", (142, 190), fb)
                    atlases_2x[y].paste(fr_im, (fi * 142, x * 190))
            done += 1
            if done % 25 == 0 or done == len(to_render):
                print(f"  Rendered {done}/{len(to_render)} cards ({time.time() - t0:.1f}s)")

    # Save 10x17 static umax_awakened.png (1x: 710x1615, 2x: 1420x3230)
    static_1x = static_2x.resize((71 * 10, 95 * num_rows), Image.Resampling.LANCZOS)
    a1s = np.asarray(static_1x).copy()
    a1s[:, :, 3] = np.where(a1s[:, :, 3] >= 128, 255, 0)
    static_1x = Image.fromarray(a1s, "RGBA")
    static_1x.save(OUT_1X / "umax_awakened.png", optimize=True)
    static_2x.save(OUT_2X / "umax_awakened.png", optimize=True)
    print(f"[STATIC] umax_awakened.png saved: 1x={static_1x.size}, 2x={static_2x.size}")

    # Save animated atlases umax_awakened_anim_{g}.png (1x & 2x)
    def save_group(g: int):
        name = f"umax_awakened_anim_{g}.png"
        im2 = atlases_2x[g]
        im1 = im2.resize((71 * NUM_FRAMES, 95 * 10), Image.Resampling.LANCZOS)
        a1 = np.asarray(im1).copy()
        a1[:, :, 3] = np.where(a1[:, :, 3] >= 128, 255, 0)
        im1 = Image.fromarray(a1, "RGBA")
        p1, p2 = OUT_1X / name, OUT_2X / name
        im1.save(p1, optimize=True)
        im2.save(p2, optimize=True)
        return f"  [ANIM] {name}: 1x={p1.stat().st_size//1024}KB | 2x={p2.stat().st_size//1024}KB"

    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as ex:
        for msg in ex.map(save_group, sorted(atlases_2x.keys())):
            print(msg)

    print(f"\nALL 165 STATIC + 17 ANIMATED SSR ATLASES COMPLETE in {time.time() - t0:.1f}s!")


if __name__ == "__main__":
    main()
