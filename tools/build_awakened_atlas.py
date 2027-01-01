#!/usr/bin/env python3
"""
Pack all 40 Awakened ("Signature Form") Umamusume portraits into Balatro atlases:
  - assets/2x/umax_awakened.png (1420x760, 10x4 grid of 142x190 tiles)
  - assets/1x/umax_awakened.png (710x380, 10x4 grid of 71x95 tiles)

Sources (stored in assets/raw_sprites/awakened_sheets/):
  - awakened_4_raw.jpg  (1x4 sheet: Suzuka, Special Week, Smart Falcon, Hishi Amazon)
  - awakened_36_raw.jpg (6x6 sheet: remaining 36 awakenable Umamusume in exact AWAKENING_DEFS order)
"""

from __future__ import annotations

from pathlib import Path
from PIL import Image


ROOT_DIR = Path(__file__).resolve().parent.parent
RAW_DIR = ROOT_DIR / "assets" / "raw_sprites" / "awakened_sheets"
OUT_1X = ROOT_DIR / "assets" / "1x" / "umax_awakened.png"
OUT_2X = ROOT_DIR / "assets" / "2x" / "umax_awakened.png"

GOLD_RIM = (212, 152, 32, 255)  # Matches UmaSeasonExpanded golden awakened rim

# Exact 10x4 atlas layout matching UmaX.AWAKENING_DEFS order
# Each tuple: (key, source_kind, src_col, src_row)
ATLAS_40_LAYOUT = [
    # Row 0 (y=0, x=0..9)
    ("j_uma_teio",      "sheet36", 0, 0),
    ("j_uma_haru",      "sheet36", 1, 0),
    ("j_uma_bakushin",  "sheet36", 2, 0),
    ("j_uma_tamamo",    "sheet36", 3, 0),
    ("j_umax_suzuka",   "sheet4",  0, 0),
    ("j_umax_spe",      "sheet4",  1, 0),
    ("j_umax_falco",    "sheet4",  2, 0),
    ("j_umax_amazon",   "sheet4",  3, 0),
    ("j_uma_oguri",     "sheet36", 4, 0),
    ("j_uma_chiyono",   "sheet36", 5, 0),
    # Row 1 (y=1, x=0..9)
    ("j_uma_vodka",     "sheet36", 0, 1),
    ("j_uma_bourbon",   "sheet36", 1, 1),
    ("j_uma_doto",      "sheet36", 2, 1),
    ("j_uma_goldship",  "sheet36", 3, 1),
    ("j_uma_seek",      "sheet36", 4, 1),
    ("j_umax_grass",    "sheet36", 5, 1),
    ("j_umax_mcqueen",  "sheet36", 0, 2),
    ("j_umax_taishin",  "sheet36", 1, 2),
    ("j_umax_acute",    "sheet36", 2, 2),
    ("j_umax_condor",   "sheet36", 3, 2),
    # Row 2 (y=2, x=0..9)
    ("j_umax_kawakami", "sheet36", 4, 2),
    ("j_umax_kinghalo", "sheet36", 5, 2),
    ("j_umax_machan",   "sheet36", 0, 3),
    ("j_umax_ines",     "sheet36", 1, 3),
    ("j_umax_ticket",   "sheet36", 2, 3),
    ("j_umax_rice",     "sheet36", 3, 3),
    ("j_umax_miracle",  "sheet36", 4, 3),
    ("j_umax_verxina",  "sheet36", 5, 3),
    ("j_umax_diamond",  "sheet36", 0, 4),
    ("j_umax_tsuyoshi", "sheet36", 1, 4),
    # Row 3 (y=3, x=0..9)
    ("j_umax_staygold", "sheet36", 2, 4),
    ("j_umax_windy",    "sheet36", 3, 4),
    ("j_umax_flash",    "sheet36", 4, 4),
    ("j_umax_pocket",   "sheet36", 5, 4),
    ("j_umax_ntr",      "sheet36", 0, 5),
    ("j_umax_robroy",   "sheet36", 1, 5),
    ("j_umax_sounds",   "sheet36", 2, 5),
    ("j_umax_dantsu",   "sheet36", 3, 5),
    ("j_umax_kraft",    "sheet36", 4, 5),
    ("j_umax_buena",    "sheet36", 5, 5),
]

# Measured exact bright card spans in awakened_36_raw.jpg (1752x2336)
SHEET36_ROWS = [(5, 387), (394, 776), (783, 1165), (1172, 1555), (1562, 1944), (1951, 2333)]
SHEET36_COLS = [(4, 289), (296, 581), (588, 872), (879, 1164), (1171, 1456), (1463, 1748)]

# Measured exact card X spans in awakened_4_raw.jpg (2720x1530)
SHEET4_COLS = [(10, 670), (690, 1350), (1370, 2030), (2050, 2710)]


def is_balatro_card_outer_1x(x: int, y: int) -> bool:
    if x < 1 or x > 69 or y < 1 or y > 93:
        return False
    if y in (1, 93):
        return 4 <= x <= 66
    if y in (2, 3, 91, 92):
        return 2 <= x <= 68
    return True


def is_balatro_card_inner_1x(x: int, y: int) -> bool:
    if x < 2 or x > 68 or y < 2 or y > 92:
        return False
    if y in (2, 92):
        return 4 <= x <= 66
    if y in (3, 91):
        return 3 <= x <= 67
    return True


def make_balatro_masks(scale: int) -> tuple[Image.Image, Image.Image]:
    w, h = 71 * scale, 95 * scale
    inner = Image.new("L", (w, h), 0)
    rim = Image.new("L", (w, h), 0)
    ip, rp = inner.load(), rim.load()
    for y in range(95):
        for x in range(71):
            o = is_balatro_card_outer_1x(x, y)
            i = is_balatro_card_inner_1x(x, y)
            for dy in range(scale):
                for dx in range(scale):
                    if i:
                        ip[x * scale + dx, y * scale + dy] = 255
                    if o and not i:
                        rp[x * scale + dx, y * scale + dy] = 255
    return inner, rim


IN1, RIM1 = make_balatro_masks(1)
IN2, RIM2 = make_balatro_masks(2)


def render_sheet36_tile(sheet36: Image.Image, col: int, row: int) -> tuple[Image.Image, Image.Image]:
    x0, x1 = SHEET36_COLS[col]
    y0, y1 = SHEET36_ROWS[row]
    # Trim 4px dark/grey outer JPEG edge so the crisp white inner card border sits cleanly inside our gold rim
    crop = sheet36.crop((x0 + 4, y0 + 4, x1 - 4, y1 - 4))

    # 2x tile (142x190, crisp native 2x downscale from 277x374)
    t2 = Image.new("RGBA", (142, 190), (0, 0, 0, 0))
    t2.paste(crop.resize((134, 182), Image.Resampling.LANCZOS), (4, 4))
    out2 = Image.new("RGBA", (142, 190), (0, 0, 0, 0))
    out2.paste(t2, (0, 0), IN2)
    out2.paste(Image.new("RGBA", (142, 190), GOLD_RIM), (0, 0), RIM2)

    # 1x tile (71x95, crisp BOX pixel-art downscale)
    t1 = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
    t1.paste(crop.resize((67, 91), Image.Resampling.BOX), (2, 2))
    out1 = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
    out1.paste(t1, (0, 0), IN1)
    out1.paste(Image.new("RGBA", (71, 95), GOLD_RIM), (0, 0), RIM1)
    return out1, out2


def render_sheet4_tile(sheet4: Image.Image, col: int) -> tuple[Image.Image, Image.Image]:
    x0, x1 = SHEET4_COLS[col]
    # Crop inner artwork from top edge (preserving crisp UMA) down to y=1145
    # (cleanly above bottom-right UMA at y=1225 while showing full dress/skirt & balanced proportion)
    crop = sheet4.crop((x0 + 26, 38, x1 - 26, 1145))

    # 2x tile with matching crisp white inner border (4px at 2x = 2px at 1x) matching sheet36
    t2 = Image.new("RGBA", (142, 190), (255, 255, 255, 255))
    t2.paste(crop.resize((126, 174), Image.Resampling.LANCZOS), (8, 8))
    out2 = Image.new("RGBA", (142, 190), (0, 0, 0, 0))
    out2.paste(t2, (0, 0), IN2)
    out2.paste(Image.new("RGBA", (142, 190), GOLD_RIM), (0, 0), RIM2)

    # 1x tile with matching 2px white inner border
    t1 = Image.new("RGBA", (71, 95), (255, 255, 255, 255))
    t1.paste(crop.resize((63, 87), Image.Resampling.BOX), (4, 4))
    out1 = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
    out1.paste(t1, (0, 0), IN1)
    out1.paste(Image.new("RGBA", (71, 95), GOLD_RIM), (0, 0), RIM1)
    return out1, out2


def build() -> None:
    p4 = RAW_DIR / "awakened_4_raw.jpg"
    p36 = RAW_DIR / "awakened_36_raw.jpg"
    if not p4.is_file() or not p36.is_file():
        raise FileNotFoundError(f"Missing source sheets in {RAW_DIR}")

    sheet4 = Image.open(p4).convert("RGBA")
    sheet36 = Image.open(p36).convert("RGBA")

    atlas1 = Image.new("RGBA", (71 * 10, 95 * 4), (0, 0, 0, 0))
    atlas2 = Image.new("RGBA", (142 * 10, 190 * 4), (0, 0, 0, 0))

    assert len(ATLAS_40_LAYOUT) == 40
    for idx, (key, kind, sc, sr) in enumerate(ATLAS_40_LAYOUT):
        tx = idx % 10
        ty = idx // 10
        if kind == "sheet4":
            t1, t2 = render_sheet4_tile(sheet4, sc)
        else:
            t1, t2 = render_sheet36_tile(sheet36, sc, sr)
        atlas1.paste(t1, (tx * 71, ty * 95))
        atlas2.paste(t2, (tx * 142, ty * 190))

    OUT_1X.parent.mkdir(parents=True, exist_ok=True)
    OUT_2X.parent.mkdir(parents=True, exist_ok=True)
    atlas1.save(OUT_1X, optimize=True)
    atlas2.save(OUT_2X, optimize=True)
    print(f"Built {OUT_1X} ({atlas1.size}) and {OUT_2X} ({atlas2.size}) with 40 awakened tiles.")


if __name__ == "__main__":
    build()
