#!/usr/bin/env python3
"""
UmaSeasonExpanded Full 60-Asset Vanilla-Balatro Pixel Art & Atlas Packaging Pipeline.

Reads assets/raw_sprites/manifest.json, scans all 60 static raw sprite slots,
performs chroma-key background removal (including enclosed interior holes and
JPEG fringe despill), renders every tile at native Balatro 1x pixel resolution
(71x95 or 34x34) using pixel-authentic CallMeJoel-UmaJokers & vanilla Balatro
frames, and upscales 2x atlases via exact NEAREST 2x pixel doubling so every
pixel sits cleanly on Balatro's native pixel grid.

Upgraded Vanilla-Style Features:
  - Standard Jokers (13): Exact CallMeJoel-UmaJokers white card + grey horseshoe
    watermark + vertical 'U M A' corner pips.
  - Awakened Jokers (4): Full-bleed burst art inside rounded card + crisp white
    'U M A' corner pip + subtle golden awakened rim shimmer.
  - Consumables (12): Full-bleed cosmic/spectral dither art with thin vanilla
    rounded Balatro rim (preserves full canvas without opaque bars).
  - Vouchers (6): Exact vanilla Balatro top/bottom semicircular notches +
    white (T1) / dark-slate colored-bar (T2) 'VOUCHER' double header + 2-tone body.
  - Card Backs (4): Full-bleed pixel art inside crisp vanilla rounded border.
  - Boosters (2): Exact vanilla Balatro crimped silver (T1) / gold (T2) foil pack.
  - Seals (4): Exact vanilla Balatro top-left placement (14,15)-(41,42) at 1x.
  - Skip Tags (4): Exact vanilla Balatro 34x34 silver-white rounded square badge.
  - Boss Blinds (10): 21-frame breathing/glow circular poker-chip animation strip.
  - Mod Icon (1): Crisp 34x34 rounded badge with Tracen palette backdrop.
"""

from __future__ import annotations

import argparse
from collections import deque
import json
import math
from pathlib import Path
import sys
from typing import Any

from PIL import Image, ImageDraw


ROOT_DIR = Path(__file__).resolve().parent.parent
ASSETS_DIR = ROOT_DIR / "assets"
RAW_DIR = ASSETS_DIR / "raw_sprites"
MANIFEST_PATH = RAW_DIR / "manifest.json"
OUT_1X_DIR = ASSETS_DIR / "1x"
OUT_2X_DIR = ASSETS_DIR / "2x"

RAW_SUBDIRS = [
    "jokers",
    "consumables",
    "vouchers",
    "backs",
    "boosters",
    "seals",
    "tags",
    "blinds",
    "modicon",
]

# ============================================================================
# Exact 1x Pixel Templates Extracted from Vanilla Balatro & CallMeJoel-UmaJokers
# ============================================================================
BALATRO_RIM = (191, 199, 213, 255)        # #BFC7D5 standard card border
BALATRO_SLATE = (79, 99, 103, 255)        # #4F6367 standard UMA / VOUCHER ink
BALATRO_WHITE = (255, 255, 255, 255)
UMA_WATERMARK = (214, 214, 214, 255)      # #D6D6D6 horseshoe watermark

# Exact top-left vertical "U M A" bitmap at (x=4..16, y=7..32) on 71x95 card
UMA_CORNER_GLYPH_X0 = 4
UMA_CORNER_GLYPH_Y0 = 7
UMA_CORNER_GLYPH = [
    ".###..###....",
    "..##...##....",
    "..##...##....",
    "..##...##....",
    "..##...##....",
    "..##...##....",
    "..###.##.....",
    "...####......",
    ".............",
    ".##.....##...",
    "..##...##....",
    "..###.###....",
    "..#######....",
    "..##.#.##....",
    "..##...##....",
    "..##...##....",
    ".###...###...",
    ".............",
    "..#####......",
    "...##.##.....",
    "...##..#.....",
    "...##..##....",
    "...######....",
    "...##..##....",
    "...##..##....",
    "..###..##....",
]

# Exact symmetrical CallMeJoel-UmaJokers grey horseshoe watermark at (x=8..62, y=23..72)
UMA_HORSESHOE_X0 = 8
UMA_HORSESHOE_Y0 = 23
UMA_HORSESHOE_MASK = [
    "...................HHHHHHHHHHHHHHH.....................",
    "...................HHHHHHHHHHHHHHH.....................",
    "...............HHHHHHHHHHHHHHHHHHHHHHH.................",
    "...............HHHHHHHHHHHHHHHHHHHHHHH.................",
    "...........HHHHHHHHHHHH..HHH..HHHHHHHHHHHH.............",
    "...........HHHHHHHHHHHH..HHH..HHHHHHHHHHHH.............",
    ".........HHHHHHHH..HHHHHHHHHHHHHHH..HHHHHHHH...........",
    ".........HHHHHHHH..HHHHHHHHHHHHHHH..HHHHHHHH...........",
    ".........HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH...........",
    ".........HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH...........",
    ".......HHHH..HHHHHH...............HHHHHH..HHHH.........",
    ".......HHHH..HHHHHH...............HHHHHH..HHHH.........",
    ".....HHHHHHHHHHHH...................HHHHHHHHHHHH.......",
    ".....HHHHHHHHHHHH...................HHHHHHHHHHHH.......",
    ".....HHHHHHHHHH.......................HHHHHHHHHH.......",
    ".....HHHHHHHHHH.......................HHHHHHHHHH.......",
    "...HHHHHHHHHH...........................HHHHHHHHHH.....",
    "...HHHHHHHHHH...........................HHHHHHHHHH.....",
    "...HHHH..HH...............................HH..HHHH.....",
    "...HHHH..HH...............................HH..HHHH.....",
    "...HHHHHHHH...............................HHHHHHHH.....",
    "...HHHHHHHH...............................HHHHHHHH.....",
    "...HHHHHH...................................HHHHHH.....",
    "...HHHHHH...................................HHHHHH.....",
    ".HHHHHHHH...................................HHHHHHHH...",
    ".HHHHHHHH...................................HHHHHHHH...",
    ".HHHH..HH...................................HH..HHHH...",
    ".HHHH..HH...................................HH..HHHH...",
    ".HHHHHHHH...................................HHHHHHHH...",
    ".HHHHHHHH...................................HHHHHHHH...",
    ".HHHHHHHH...................................HHHHHHHH...",
    ".HHHHHHHH...................................HHHHHHHH...",
    ".HHHH..HH...................................HH..HHHH...",
    ".HHHH..HH...................................HH..HHHH...",
    "...HHHHHH...................................HHHHHH.....",
    "...HHHHHH...................................HHHHHH.....",
    "...HHHHHHHH...............................HHHHHHHH.....",
    "...HHHHHHHH...............................HHHHHHHH.....",
    ".....HH..HH...............................HH..HH.......",
    ".....HH..HH...............................HH..HH.......",
    ".....HHHHHHHH...........................HHHHHHHH.......",
    ".....HHHHHHHH...........................HHHHHHHH.......",
    ".......HHHHHH...........................HHHHHH.........",
    ".......HHHHHH...........................HHHHHH.........",
    ".....HHHHHHHHHH.......................HHHHHHHHHH.......",
    ".....HHHHHHHHHH.......................HHHHHHHHHH.......",
    "...HHHHHHHHHHHH.......................HHHHHHHHHHHH.....",
    "...HHHHHHHHHHHH.......................HHHHHHHHHHHH.....",
    "...HHHHHHHHHH...........................HHHHHHHHHH.....",
    "...HHHHHHHHHH...........................HHHHHHHHHH.....",
]

# Exact vanilla Balatro VOUCHER T1 header (y=0..22, 71px wide)
# .=alpha0, B=BALATRO_RIM, W=white, D=BALATRO_SLATE, C=voucher body color
VOUCHER_T1_HEADER = [
    ".......................................................................",
    ".......BBBBBBBBBBBBBBBBBBBBBBB...........BBBBBBBBBBBBBBBBBBBBBBB.......",
    "......BWWWWWWWWWWWWWWWWWWWWWWWB.........BWWWWWWWWWWWWWWWWWWWWWWWB......",
    "......BWWDDDDDDDDDDDDDDDDDDDWWB.........BWWDDDDDDDDDDDDDDDDDDDWWB......",
    "......BWDWWWWWWWWWWWWWWWWWWWDWB.........BWDWWWWWWWWWWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWWWWWWWWWWWDWB.........BWDWWWWWWWWWWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWWWWWWWWWWWDWWB.......BWWDWWWWWWWWWWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWWWWWWWWWWWWDWWBB...BBWWDWWWWWWWWWWWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWWWWWWWWWWWWWDWWWBBBWWWDWWWWWWWWWWWWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWWWWWWWWWWWWWWDDWWWWWDDWWWWWWWWWWWWWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWWWWWWWWWWWWWWWWDDDDDWWWWWWWWWWWWWWWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWDDWDWWDDWWDDWDWWDDDWDDWDWDDDDWDDDWWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWDDWDWDDWDWDDWDWDDWWWDDWDWDDWWWDDWDWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWDDWDWDDWDWDDWDWDDWWWDDWDWDDWWWDDWDWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWDDWDWDDWDWDDWDWDDWWWDDWDWDDWWWDDWDWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWWDWDWDDWDWDDWDWDDWWWDDDDWDDDWWDDDWWWWWWWWWWWDWB......",
    "......BWDWWWWWWWWWWDDDWDDWDWDDWDWDDWWWDDWDWDDWWWDDWDWWWWWWWWWWDWB......",
    "......BWWDWWWWWWWWWWDWWWDDWWWDDWWWDDDWDDWDWDDDDWDDWDWWWWWWWWWDWWB......",
    ".......BWWDWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWDWWB.......",
    "........BWDDDWDDDWDDDWDDDWDDDWDDDWDDDWDDDWDDDWDDDWDDDWDDDWDDDWB........",
    ".......BCCWCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCWCCB.......",
    "......BCCWCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCWCCB......",
]

# Exact vanilla Balatro VOUCHER T2 header (y=0..22, 71px wide)
# Y=bright tier2 accent bar, Z=shaded tier2 accent bar
VOUCHER_T2_HEADER = [
    ".......................................................................",
    ".......BBBBBBBBBBBBBBBBBBBBBBB...........BBBBBBBBBBBBBBBBBBBBBBB.......",
    "......BDDDDDDDDDDDDDDDDDDDDDDDB.........BDDDDDDDDDDDDDDDDDDDDDDDB......",
    "......BDDWWWWWWWWWWWWWWWWWWWDDB.........BDDWWWWWWWWWWWWWWWWWWWDDB......",
    "......BDWDDDDDDDDDDDDDDDDDDDWDB.........BDWDDDDDDDDDDDDDDDDDDDWDB......",
    "......BDWDDDDDDDDDDDDDDDDDDDWDB.........BDWDDDDDDDDDDDDDDDDDDDWDB......",
    "......BDWDDDDDDDDDDDDDDDDDDDWDDB.......BDDWDDDDDDDDDDDDDDDDDDDWDB......",
    "......BDWDDDDDDDDDDDDDDDDDDDDWDDBB...BBDDWDDDDDDDDDDDDDDDDDDDDWDB......",
    "......BDWDDDDDDDDDDDDDDDDDDDDDWDDDBBBDDDWDDDDDDDDDDDDDDDDDDDDDWDB......",
    "......BDWDDDDDDDDDDDDDDDDDDDDDDWWDDDDDWWDDDDDDDDDDDDDDDDDDDDDDWDB......",
    "......BDWDDDDDDDDDDDDDDDDDDDDDDDDWWWWWDDDDDDDDDDDDDDDDDDDDDDDDWDB......",
    "......BDWDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDWDB......",
    "......BDWDDDDDDDDDWWDWDDWWDDWWDWDDWWWDWWDWDWWWWDWWWDDDDDDDDDDDWDB......",
    "......BDWDDDDDDDDDWWDWDWWDWDWWDWDWWDDDWWDWDWWDDDWWDWDDDDDDDDDDWDB......",
    "......BDWDDDYYYYYYWWYWYWWYWYWWYWYWWYYYWWYWYWWYYYWWYWYYYYYYYYDDWDB......",
    "......BDWDDYYYYYYYWWYWYWWYWYWWYWYWWYYYWWYWYWWYYYWWYWYYYYYYYCDDWDB......",
    "......BDWDDZZZZZZZZWZWZWWZWZWWZWZWWZZZWWWWZWWWZZWWWZZZZZZZZDDDWDB......",
    "......BDWDDDDDDDDDDWWWDWWDWDWWDWDWWDDDWWDWDWWDDDWWDWDDDDDDDDDDWDB......",
    "......BDDWDDDDDDDDDDWDDDWWDDDWWDDDWWWDWWDWDWWWWDWWDWDDDDDDDDDWDDB......",
    ".......BDDWDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDWDDB.......",
    "........BDWWWDWWWDWWWDWWWDWWWDWWWDWWWDWWWDWWWDWWWDWWWDWWWDWWWDB........",
    ".......BCCWCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCWCCB.......",
    "......BCCWCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCWCCB......",
]

# Exact vanilla Balatro VOUCHER footer with bottom semicircular notch (y=86..94)
VOUCHER_FOOTER = [
    "......BCWCCCCCCCCCCCCCCCCCCCCCCWWCCCCCWWCCCCCCCCCCCCCCCCCCCCCCWCB......",
    "......BCWCCCCCCCCCCCCCCCCCCCCCWCCCBBBCCCWCCCCCCCCCCCCCCCCCCCCCWCB......",
    "......BCWCCCCCCCCCCCCCCCCCCCCWCCBB...BBCCWCCCCCCCCCCCCCCCCCCCCWCB......",
    "......BCWCCCCCCCCCCCCCCCCCCCCWCB.......BCWCCCCCCCCCCCCCCCCCCCCWCB......",
    "......BCWCCCCCCCCCCCCCCCCCCCWCCB.......BCCWCCCCCCCCCCCCCCCCCCCWCB......",
    "......BCWWWWWWWWWWWWWWWWWWWWWCB.........BCWWWWWWWWWWWWWWWWWWWWWCB......",
    "......BCCCCCCCCCCCCCCCCCCCCCCCB.........BCCCCCCCCCCCCCCCCCCCCCCCB......",
    ".......BBBBBBBBBBBBBBBBBBBBBBB...........BBBBBBBBBBBBBBBBBBBBBBB.......",
    ".......................................................................",
]

# Exact vanilla Balatro 34x34 Skip Tag silver-white rounded square badge
VANILLA_TAG_34 = [
    "..................................",
    "........LLLLLLLLLLLLLLLLLL........",
    "......LLLLLLLLLLLLLLLLLLLLLL......",
    ".....LLLMMMMMMMMMMMMMMMMMMLLL.....",
    "....LLMMMMMMMMMMMMMMMMMMMMMMLL....",
    "...LLMMMWWWWWWWWWWWWWWWWWWMMMLL...",
    "..LLMMWWWWWWWWWWWWWWWWWWWWWWMMLL..",
    "..LLMMWWWWWWWWWWWWWWWWWWWWWWMMLL..",
    ".LLMMWWWWWWWWWWWWWWWWWWWWWWWWMMLL.",
    ".LLMMWWWWWWWWWWWWWWWWWWWWWWWWMMLL.",
    ".LLMMWWWWWWWWWWWWWWWWWWWWWWWWMMLL.",
    ".LLMMWWWWWWWWWWWWWWWWWWWWWWWWMMLL.",
    ".LLMMWWWWWWWWWWWWWWWWWWWWWWWWMMLL.",
    ".LLMMWWWWWWWWWWWWWWWWWWWWWWWWMMLL.",
    ".LLMMWWWWWWWWWWWWWWWWWWWWWWWWMMLL.",
    ".LLMMWWWWWWWWWWWWWWWWWWWWWWWWMMLL.",
    ".LLMMWWWWWWWWWWWWWWWWWWWWWWWWMMLL.",
    ".DDMMWWWWWWWWWWWWWWWWWWWWWWWWMMDD.",
    ".DDMMWWWWWWWWWWWWWWWWWWWWWWWWMMDD.",
    ".DDMMWWWWWWWWWWWWWWWWWWWWWWWWMMDD.",
    ".DDMMWWWWWWWWWWWWWWWWWWWWWWWWMMDD.",
    ".DDMMWWWWWWWWWWWWWWWWWWWWWWWWMMDD.",
    ".DDMMWWWWWWWWWWWWWWWWWWWWWWWWMMDD.",
    ".DDMMWWWWWWWWWWWWWWWWWWWWWWWWMMDD.",
    ".DDMMWWWWWWWWWWWWWWWWWWWWWWWWMMDD.",
    ".DDMMWWWWWWWWWWWWWWWWWWWWWWWWMMDD.",
    "..DDMMWWWWWWWWWWWWWWWWWWWWWWMMDD..",
    "..DDMMWWWWWWWWWWWWWWWWWWWWWWMMDD..",
    "...DDMMMWWWWWWWWWWWWWWWWWWMMMDD...",
    "....DDMMMMMMMMMMMMMMMMMMMMMMDD....",
    ".....DDDMMMMMMMMMMMMMMMMMMDDD.....",
    "......DDDDDDDDDDDDDDDDDDDDDD......",
    "........DDDDDDDDDDDDDDDDDD........",
    "..................................",
]


# ============================================================================
# Color & Pixel-Geometry Helpers
# ============================================================================
def hex_to_rgba(hex_str: str, alpha: int = 255) -> tuple[int, int, int, int]:
    h = hex_str.lstrip("#")
    return (int(h[0:2], 16), int(h[2:4], 16), int(h[4:6], 16), alpha)


def shade(c: tuple[int, int, int, int], factor: float, alpha: int | None = None) -> tuple[int, int, int, int]:
    r = max(0, min(255, int(c[0] * factor)))
    g = max(0, min(255, int(c[1] * factor)))
    b = max(0, min(255, int(c[2] * factor)))
    a = c[3] if alpha is None else alpha
    return (r, g, b, a)


def blend_color(c1: tuple[int, int, int, int], c2: tuple[int, int, int, int], t: float) -> tuple[int, int, int, int]:
    t = max(0.0, min(1.0, t))
    return (
        int(c1[0] + (c2[0] - c1[0]) * t),
        int(c1[1] + (c2[1] - c1[1]) * t),
        int(c1[2] + (c2[2] - c1[2]) * t),
        int(c1[3] + (c2[3] - c1[3]) * t),
    )


def color_dist_sq(p1: tuple[int, int, int], p2: tuple[int, int, int]) -> int:
    dr = p1[0] - p2[0]
    dg = p1[1] - p2[1]
    db = p1[2] - p2[2]
    return dr * dr + dg * dg + db * db


def is_in_balatro_card_outer(x: int, y: int) -> bool:
    """Exact 71x95 vanilla Balatro card silhouette (1px transparent margin)."""
    if x < 1 or x > 69 or y < 1 or y > 93:
        return False
    if y in (1, 93):
        return 4 <= x <= 66
    if y in (2, 3, 91, 92):
        return 2 <= x <= 68
    return True


def is_in_balatro_card_inner(x: int, y: int) -> bool:
    """Interior strictly inside the 1px Balatro outer card rim."""
    if x < 2 or x > 68 or y < 2 or y > 92:
        return False
    if y in (2, 92):
        return 4 <= x <= 66
    if y in (3, 91):
        return 3 <= x <= 67
    return True


def make_balatro_card_masks() -> tuple[Image.Image, Image.Image, Image.Image]:
    """Return (outer_mask, inner_mask, rim_mask) as L-mode 71x95 images."""
    outer = Image.new("L", (71, 95), 0)
    inner = Image.new("L", (71, 95), 0)
    rim = Image.new("L", (71, 95), 0)
    op, ip, rp = outer.load(), inner.load(), rim.load()
    for y in range(95):
        for x in range(71):
            o = is_in_balatro_card_outer(x, y)
            i = is_in_balatro_card_inner(x, y)
            if o:
                op[x, y] = 255
            if i:
                ip[x, y] = 255
            if o and not i:
                rp[x, y] = 255
    return outer, inner, rim


CARD_OUTER_MASK, CARD_INNER_MASK, CARD_RIM_MASK = make_balatro_card_masks()


# ============================================================================
# Enhanced Chroma-Key Background Removal (with Enclosed Holes & JPEG Despill)
# ============================================================================
def _classify_chroma_bg(bg: tuple[int, int, int]) -> str | None:
    r, g, b = bg
    # Pure magenta chroma (#FF00FF +/- JPEG drift)
    if r >= 195 and b >= 195 and g <= 90:
        return "magenta"
    # Pure bright neon green chroma (#00FF88 or #00FF00 +/- JPEG drift)
    if g >= 195 and r <= 90 and b <= 185:
        return "green"
    return None


def _is_chroma_pixel(r: int, g: int, b: int, bg: tuple[int, int, int], kind: str | None, strict: bool) -> bool:
    if kind == "magenta":
        if strict:
            return color_dist_sq((r, g, b), bg) <= 68 * 68 or (r > 185 and b > 185 and g < min(r, b) - 105)
        return color_dist_sq((r, g, b), bg) <= 105 * 105 or (r > 150 and b > 150 and g < min(r, b) - 60)
    if kind == "green":
        if strict:
            return color_dist_sq((r, g, b), bg) <= 68 * 68 or (g > 185 and r < 95 and g - max(r, b) > 50 and b < 185)
        return color_dist_sq((r, g, b), bg) <= 105 * 105 or (g > 155 and r < 115 and g - r > 75 and b < 195)
    tol = 42 if strict else 62
    return color_dist_sq((r, g, b), bg) <= tol * tol


def remove_solid_background(img: Image.Image) -> Image.Image:
    """Remove solid/chroma background including enclosed pure-chroma holes & JPEG fringe."""
    rgba = img.convert("RGBA")
    w, h = rgba.size
    if w < 4 or h < 4:
        return rgba

    px = rgba.load()
    border_coords: list[tuple[int, int]] = []
    for x in range(w):
        border_coords.append((x, 0))
        border_coords.append((x, h - 1))
    for y in range(1, h - 1):
        border_coords.append((0, y))
        border_coords.append((w - 1, y))

    transparent_border = sum(1 for (x, y) in border_coords if px[x, y][3] < 20)
    if transparent_border > len(border_coords) * 0.25:
        return rgba

    # Sample corners inset slightly (2px) to avoid single-pixel JPEG border edge
    corners = [
        px[2, 2][:3],
        px[w - 3, 2][:3],
        px[2, h - 3][:3],
        px[w - 3, h - 3][:3],
    ]
    best_bg = corners[0]
    best_score = -1
    for c in corners:
        score = sum(1 for other in corners if color_dist_sq(c, other) <= 45 * 45)
        if score > best_score:
            best_score = score
            best_bg = c

    if best_score < 2:
        return rgba

    chroma_kind = _classify_chroma_bg(best_bg)
    visited = bytearray(w * h)
    removed = bytearray(w * h)
    q: deque[tuple[int, int]] = deque()

    # Step 1: Edge-connected flood fill
    for (bx, by) in border_coords:
        r, g, b, a = px[bx, by]
        if a < 20 or _is_chroma_pixel(r, g, b, best_bg, chroma_kind, strict=True):
            idx = by * w + bx
            if not visited[idx]:
                visited[idx] = 1
                q.append((bx, by))

    removed_count = 0
    while q:
        cx, cy = q.popleft()
        idx = cy * w + cx
        removed[idx] = 1
        removed_count += 1
        for nx, ny in ((cx - 1, cy), (cx + 1, cy), (cx, cy - 1), (cx, cy + 1)):
            if 0 <= nx < w and 0 <= ny < h:
                nidx = ny * w + nx
                if not visited[nidx]:
                    r, g, b, a = px[nx, ny]
                    if a < 20 or _is_chroma_pixel(r, g, b, best_bg, chroma_kind, strict=True):
                        visited[nidx] = 1
                        q.append((nx, ny))

    # Step 2: Enclosed interior chroma holes (e.g., wreath center, trophy handles, lanyard loop)
    if chroma_kind is not None:
        for y in range(1, h - 1):
            row_off = y * w
            for x in range(1, w - 1):
                idx = row_off + x
                if not removed[idx]:
                    r, g, b, a = px[x, y]
                    if a < 20 or _is_chroma_pixel(r, g, b, best_bg, chroma_kind, strict=True):
                        removed[idx] = 1
                        removed_count += 1

    # Safety guard: abort if flood fill ate nearly the whole image
    if removed_count > w * h * 0.96:
        return rgba

    # Step 3: 2-pass morphological chroma fringe cleanup (eats JPEG ringing along chroma edges)
    passes = 2 if chroma_kind is not None else 1
    for _ in range(passes):
        newly_removed: list[int] = []
        for y in range(h):
            row_off = y * w
            for x in range(w):
                idx = row_off + x
                if removed[idx]:
                    continue
                touches_bg = False
                for nx, ny in ((x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)):
                    if 0 <= nx < w and 0 <= ny < h and removed[ny * w + nx]:
                        touches_bg = True
                        break
                if touches_bg:
                    r, g, b, a = px[x, y]
                    if _is_chroma_pixel(r, g, b, best_bg, chroma_kind, strict=False):
                        newly_removed.append(idx)
        for idx in newly_removed:
            removed[idx] = 1

    out = rgba.copy()
    opx = out.load()
    for y in range(h):
        row_off = y * w
        for x in range(w):
            if removed[row_off + x]:
                opx[x, y] = (0, 0, 0, 0)

    # Step 4: Gentle 1px despill on surviving boundary pixels for pure chroma backgrounds
    if chroma_kind is not None:
        for y in range(h):
            row_off = y * w
            for x in range(w):
                if removed[row_off + x]:
                    continue
                touches_bg = False
                for nx, ny in ((x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)):
                    if 0 <= nx < w and 0 <= ny < h and removed[ny * w + nx]:
                        touches_bg = True
                        break
                if not touches_bg:
                    continue
                r, g, b, a = opx[x, y]
                if chroma_kind == "magenta" and r > g + 35 and b > g + 35:
                    # Replace mild magenta spill with closest clean interior neighbor if available
                    clean_neighbors = []
                    for nx, ny in ((x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)):
                        if 0 <= nx < w and 0 <= ny < h and not removed[ny * w + nx]:
                            nr, ng, nb, na = opx[nx, ny]
                            if na > 200 and not (nr > ng + 45 and nb > ng + 45):
                                clean_neighbors.append((nr, ng, nb))
                    if clean_neighbors:
                        ar = sum(c[0] for c in clean_neighbors) // len(clean_neighbors)
                        ag = sum(c[1] for c in clean_neighbors) // len(clean_neighbors)
                        ab = sum(c[2] for c in clean_neighbors) // len(clean_neighbors)
                        opx[x, y] = (ar, ag, ab, a)
                elif chroma_kind == "green" and g > r + 45 and g > b + 20:
                    clean_neighbors = []
                    for nx, ny in ((x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)):
                        if 0 <= nx < w and 0 <= ny < h and not removed[ny * w + nx]:
                            nr, ng, nb, na = opx[nx, ny]
                            if na > 200 and not (ng > nr + 55 and ng > nb + 25):
                                clean_neighbors.append((nr, ng, nb))
                    if clean_neighbors:
                        ar = sum(c[0] for c in clean_neighbors) // len(clean_neighbors)
                        ag = sum(c[1] for c in clean_neighbors) // len(clean_neighbors)
                        ab = sum(c[2] for c in clean_neighbors) // len(clean_neighbors)
                        opx[x, y] = (ar, ag, ab, a)

    return out


def load_and_clean_raw(raw_rel_path: str, keep_full_bleed: bool = False) -> Image.Image | None:
    base_path = RAW_DIR / raw_rel_path
    candidates = [base_path]
    if base_path.suffix.lower() == ".png":
        candidates.extend([base_path.with_suffix(".webp"), base_path.with_suffix(".jpg"), base_path.with_suffix(".jpeg")])
    found = next((p for p in candidates if p.is_file()), None)
    if found is None:
        return None

    with Image.open(found) as im:
        if keep_full_bleed:
            cleaned = im.convert("RGBA")
            cleaned.info["touch_bottom"] = True
            return cleaned
        cleaned = remove_solid_background(im)

    orig_h = cleaned.height
    a_band = cleaned.getchannel("A")
    cleaned_a = a_band.point(lambda a: 0 if a < 24 else a)
    cleaned.putalpha(cleaned_a)

    bbox = cleaned.getbbox()
    touch_bottom = False
    if bbox:
        touch_bottom = (orig_h - bbox[3]) <= max(4, int(orig_h * 0.04))
        cleaned = cleaned.crop(bbox)
    cleaned.info["touch_bottom"] = touch_bottom
    return cleaned


def fit_pixel_1x(img: Image.Image, max_w: int, max_h: int, alpha_cutoff: int = 110) -> Image.Image:
    """Downscale cleanly to native 1x Balatro pixel space with crisp hard-pixel alpha."""
    src_w, src_h = img.size
    if src_w <= 0 or src_h <= 0:
        return Image.new("RGBA", (max_w, max_h), (0, 0, 0, 0))
    scale = min(max_w / src_w, max_h / src_h)
    new_w = max(1, int(round(src_w * scale)))
    new_h = max(1, int(round(src_h * scale)))

    if src_w > new_w * 1.4 or src_h > new_h * 1.4:
        # Premultiplied-safe BOX downscaling preserves true pixel block averages without Lanczos ringing halos
        r, g, b, a = img.split()
        # Use BOX for crisp chunky pixel averaging when downscaling strongly
        resized = img.resize((new_w, new_h), Image.Resampling.BOX)
        # Snap alpha to binary crisp Balatro pixels (eliminates fuzzy semi-transparent rim)
        ra = resized.getchannel("A").point(lambda v: 255 if v >= alpha_cutoff else 0)
        resized.putalpha(ra)
        return resized
    resized = img.resize((new_w, new_h), Image.Resampling.NEAREST)
    ra = resized.getchannel("A").point(lambda v: 255 if v >= alpha_cutoff else 0)
    resized.putalpha(ra)
    return resized


def fit_cover_1x(img: Image.Image, target_w: int, target_h: int) -> Image.Image:
    """Cover-fit full-bleed artwork to exact target_w x target_h in crisp 1x pixel space."""
    src_w, src_h = img.size
    scale = max(target_w / src_w, target_h / src_h)
    new_w = max(target_w, int(round(src_w * scale)))
    new_h = max(target_h, int(round(src_h * scale)))
    resized = img.resize((new_w, new_h), Image.Resampling.BOX)
    x0 = (new_w - target_w) // 2
    y0 = (new_h - target_h) // 2
    return resized.crop((x0, y0, x0 + target_w, y0 + target_h))


def paste_centered_1x(canvas: Image.Image, fg: Image.Image, box: tuple[int, int, int, int],
                      align_bottom: bool = False, alpha_cutoff: int = 110) -> None:
    x0, y0, x1, y1 = box
    bw, bh = x1 - x0, y1 - y0
    fitted = fit_pixel_1x(fg, bw, bh, alpha_cutoff=alpha_cutoff)
    px = x0 + (bw - fitted.width) // 2
    py = (y1 - fitted.height) if align_bottom else (y0 + (bh - fitted.height) // 2)
    canvas.alpha_composite(fitted, (px, py))


# ============================================================================
# Crisp Pixel-Art Icon Primitives (Fallback Only — 0 Used When 60/60 Raw Present)
# ============================================================================
def draw_pixel_icon(draw: ImageDraw.ImageDraw, cx: int, cy: int, r: int, icon: str,
                    primary: tuple[int, int, int, int], secondary: tuple[int, int, int, int],
                    accent: tuple[int, int, int, int]) -> None:
    dark = (26, 22, 34, 255)
    hi = accent
    if icon in ("horseshoe", "debut"):
        draw.arc([cx - r, cy - r, cx + r, cy + r], start=200, end=340, fill=dark, width=max(3, r // 2))
        draw.arc([cx - r + 1, cy - r + 1, cx + r - 1, cy + r - 1], start=200, end=340, fill=hi, width=max(2, r // 3))
    else:
        draw.polygon([(cx, cy - r), (cx + r, cy), (cx, cy + r), (cx - r, cy)], fill=primary, outline=dark)
        draw.ellipse([cx - r // 3, cy - r // 3, cx + r // 3, cy + r // 3], fill=hi)


# ============================================================================
# Vanilla Balatro & CallMeJoel-UmaJokers Native 1x Compositors
# ============================================================================
def draw_uma_corner_pips(tile: Image.Image, color: tuple[int, int, int, int],
                         both_corners: bool = True, outline: tuple[int, int, int, int] | None = None) -> None:
    """Stamp exact CallMeJoel-UmaJokers vertical 'U M A' corner pips onto a 71x95 1x card."""
    px = tile.load()
    coords: list[tuple[int, int]] = []
    for row_i, row in enumerate(UMA_CORNER_GLYPH):
        for col_i, ch in enumerate(row):
            if ch == "#":
                x = UMA_CORNER_GLYPH_X0 + col_i
                y = UMA_CORNER_GLYPH_Y0 + row_i
                coords.append((x, y))
                if both_corners:
                    coords.append((70 - x, 94 - y))

    if outline is not None:
        coord_set = set(coords)
        for (x, y) in coords:
            for dx, dy in ((-1, 0), (1, 0), (0, -1), (0, 1)):
                nx, ny = x + dx, y + dy
                if (nx, ny) not in coord_set and is_in_balatro_card_inner(nx, ny):
                    px[nx, ny] = outline
    for (x, y) in coords:
        if is_in_balatro_card_inner(x, y):
            px[x, y] = color


def build_standard_uma_card_base_1x() -> Image.Image:
    """Exact 1x CallMeJoel-UmaJokers white playing card with grey horseshoe watermark & U M A pips."""
    card = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
    px = card.load()
    for y in range(95):
        for x in range(71):
            if is_in_balatro_card_inner(x, y):
                px[x, y] = BALATRO_WHITE
            elif is_in_balatro_card_outer(x, y):
                px[x, y] = BALATRO_RIM

    # Grey horseshoe watermark
    for row_i, row in enumerate(UMA_HORSESHOE_MASK):
        y = UMA_HORSESHOE_Y0 + row_i
        for col_i, ch in enumerate(row):
            if ch == "H":
                x = UMA_HORSESHOE_X0 + col_i
                if is_in_balatro_card_inner(x, y):
                    px[x, y] = UMA_WATERMARK

    # Top-left & bottom-right vertical U M A pips
    draw_uma_corner_pips(card, BALATRO_SLATE, both_corners=True)
    return card


def apply_card_clip_and_rim_1x(tile: Image.Image, rim_color: tuple[int, int, int, int] = BALATRO_RIM) -> Image.Image:
    """Clip interior cleanly to Balatro card inner mask and apply crisp 1px outer rim."""
    out = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
    out.paste(tile, (0, 0), CARD_INNER_MASK)
    rim_layer = Image.new("RGBA", (71, 95), rim_color)
    out.paste(rim_layer, (0, 0), CARD_RIM_MASK)
    return out


def build_joker_tile_1x(entry: dict[str, Any], raw: Image.Image | None, frame_jokers: bool) -> Image.Image:
    awakened = bool(entry.get("awakened"))
    pri = hex_to_rgba(entry["primary"])
    sec = hex_to_rgba(entry["secondary"])
    acc = hex_to_rgba(entry["accent"])

    if raw is not None and not frame_jokers:
        tile = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
        paste_centered_1x(tile, raw, (0, 0, 71, 95))
        return tile

    if awakened:
        # Full-bleed burst art matching CallMeJoel-UmaJokers colorful jokers + subtle golden awakened rim
        tile = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
        if raw is not None:
            art = fit_cover_1x(raw, 67, 91)
            tile.paste(art, (2, 2))
        else:
            d = ImageDraw.Draw(tile)
            d.rectangle([2, 2, 68, 92], fill=pri)
            draw_pixel_icon(d, 35, 47, 16, entry.get("icon", "star"), pri, sec, acc)

        tile = apply_card_clip_and_rim_1x(tile, rim_color=(212, 152, 32, 255))
        # Subtle 1px warm golden inner gleam on corners/edges (not covering character art)
        px = tile.load()
        gold = (255, 224, 96, 255)
        gold_hi = (255, 250, 200, 255)
        for x in range(4, 67):
            px[x, 2] = gold
            px[x, 92] = gold
        for y in range(4, 91):
            px[2, y] = gold
            px[68, y] = gold
        for (sx, sy) in ((3, 3), (67, 3), (3, 91), (67, 91)):
            px[sx, sy] = gold_hi

        # Crisp white top-left 'U M A' corner pip with dark outline (matches ref_01b colorful Uma jokers!)
        draw_uma_corner_pips(tile, BALATRO_WHITE, both_corners=False, outline=(42, 30, 52, 255))
        return tile

    # Standard Uma Joker: 100% authentic CallMeJoel-UmaJokers white card + grey horseshoe + U M A
    tile = build_standard_uma_card_base_1x()
    if raw is not None:
        # Character stands solidly on bottom inner edge y=93 (clipped inside inner mask so rim stays crisp)
        paste_centered_1x(tile, raw, (5, 4, 66, 93), align_bottom=True, alpha_cutoff=95)
    else:
        d = ImageDraw.Draw(tile)
        draw_pixel_icon(d, 35, 48, 16, entry.get("icon", "star"), pri, sec, acc)

    return apply_card_clip_and_rim_1x(tile, rim_color=BALATRO_RIM)


def build_consumable_tile_1x(entry: dict[str, Any], raw: Image.Image | None) -> Image.Image:
    """Full-bleed Balatro Spectral-style cosmic cloud artwork with crisp thin vanilla card border."""
    pri = hex_to_rgba(entry["primary"])
    sec = hex_to_rgba(entry["secondary"])
    acc = hex_to_rgba(entry["accent"])

    tile = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
    if raw is not None:
        # Fit full-bleed 3:4 cosmic cloud artwork edge-to-edge inside Balatro card
        art = fit_cover_1x(raw, 67, 91)
        tile.paste(art, (2, 2))
    else:
        d = ImageDraw.Draw(tile)
        d.rectangle([2, 2, 68, 92], fill=shade(pri, 0.45))
        draw_pixel_icon(d, 35, 47, 16, entry.get("icon", "star"), pri, sec, acc)

    tile = apply_card_clip_and_rim_1x(tile, rim_color=BALATRO_RIM)

    # Crisp 1px vanilla Spectral-style soft inner hairline just inside the rim
    px = tile.load()
    is_training = entry.get("group") == "training"
    inner_line = blend_color(acc, (226, 235, 249, 255) if is_training else (210, 232, 215, 255), 0.55)
    for x in range(4, 67):
        px[x, 2] = inner_line
        px[x, 92] = inner_line
    for y in range(4, 91):
        px[2, y] = inner_line
        px[68, y] = inner_line
    for (cx, cy) in ((3, 3), (67, 3), (3, 91), (67, 91)):
        px[cx, cy] = inner_line
    return tile


def build_voucher_tile_1x(entry: dict[str, Any], raw: Image.Image | None) -> Image.Image:
    """Exact vanilla Balatro VOUCHER ticket with top/bottom semicircular notches & T1/T2 header."""
    pri = hex_to_rgba(entry["primary"])
    sec = hex_to_rgba(entry["secondary"])
    acc = hex_to_rgba(entry["accent"])
    tier = int(entry.get("tier", 1))

    # Left/right 2-tone split body colors matching vanilla Balatro Vouchers.png
    # Use rich contrasting secondary body for vouchers whose center icon shares the primary hue
    contrast_body_keys = {"v_umax_fan_club", "v_umax_g1_license", "v_umax_triple_hall"}
    base_body = sec if entry["key"] in contrast_body_keys else pri
    if entry["key"] == "v_umax_fan_club":
        base_body = blend_color(sec, (78, 22, 58, 255), 0.45)
    body_left = base_body
    body_right = shade(base_body, 0.80)
    if tier >= 2:
        # Tier-2 glowing header bar color (gold for gold-themed, cyan for weather)
        bar_hi = blend_color(pri, (255, 242, 120, 255), 0.35) if entry["key"] != "v_umax_all_weather" else (110, 230, 245, 255)
        bar_lo = shade(bar_hi, 0.78)
    else:
        bar_hi = acc
        bar_lo = shade(acc, 0.8)

    tile = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
    px = tile.load()

    def body_col(x: int) -> tuple[int, int, int, int]:
        return body_left if x <= 35 else body_right

    # 1. Stamp exact T1 or T2 header (y=0..22)
    header_rows = VOUCHER_T2_HEADER if tier >= 2 else VOUCHER_T1_HEADER
    for y, row in enumerate(header_rows):
        for x, ch in enumerate(row):
            if ch == ".":
                continue
            elif ch == "B":
                px[x, y] = BALATRO_RIM
            elif ch == "W":
                px[x, y] = BALATRO_WHITE
            elif ch == "D":
                px[x, y] = BALATRO_SLATE
            elif ch == "Y":
                px[x, y] = bar_hi
            elif ch == "Z":
                px[x, y] = bar_lo
            elif ch == "C":
                px[x, y] = body_col(x)

    # 2. Fill ticket body middle rows (y=23..85): x=6 border, x=7 body, x=8 white frame, x=9..61 body, x=62 white frame, x=63 body, x=64 border
    for y in range(23, 86):
        px[6, y] = BALATRO_RIM
        px[7, y] = body_col(7)
        px[8, y] = BALATRO_WHITE
        for x in range(9, 62):
            px[x, y] = body_col(x)
        px[62, y] = BALATRO_WHITE
        px[63, y] = body_col(63)
        px[64, y] = BALATRO_RIM

    # 3. Stamp exact bottom semicircular notch footer (y=86..94)
    for idx, row in enumerate(VOUCHER_FOOTER):
        y = 86 + idx
        for x, ch in enumerate(row):
            if ch == ".":
                continue
            elif ch == "B":
                px[x, y] = BALATRO_RIM
            elif ch == "W":
                px[x, y] = BALATRO_WHITE
            elif ch == "C":
                px[x, y] = body_col(x)

    # 4. Composite centered chunky voucher emblem inside (11, 25, 60, 84)
    if raw is not None:
        paste_centered_1x(tile, raw, (11, 25, 60, 84), align_bottom=False, alpha_cutoff=100)
    else:
        d = ImageDraw.Draw(tile)
        draw_pixel_icon(d, 35, 54, 15, entry.get("icon", "crown"), pri, sec, acc)

    return tile


def build_back_tile_1x(entry: dict[str, Any], raw: Image.Image | None) -> Image.Image:
    """Full-bleed Balatro playing card back with crisp vanilla outer rim & thin cream hairline."""
    pri = hex_to_rgba(entry["primary"])
    sec = hex_to_rgba(entry["secondary"])
    acc = hex_to_rgba(entry["accent"])

    tile = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
    if raw is not None:
        art = fit_cover_1x(raw, 67, 91)
        tile.paste(art, (2, 2))
    else:
        d = ImageDraw.Draw(tile)
        d.rectangle([2, 2, 68, 92], fill=pri)
        draw_pixel_icon(d, 35, 47, 15, entry.get("icon", "horseshoe"), pri, sec, acc)

    tile = apply_card_clip_and_rim_1x(tile, rim_color=BALATRO_RIM)
    # Thin 1px cream-white card edge (classic Balatro Deck Back frame)
    px = tile.load()
    cream = (248, 244, 232, 255)
    for x in range(4, 67):
        px[x, 2] = cream
        px[x, 92] = cream
    for y in range(4, 91):
        px[2, y] = cream
        px[68, y] = cream
    for (cx, cy) in ((3, 3), (67, 3), (3, 91), (67, 91)):
        px[cx, cy] = cream
    return tile


def build_booster_tile_1x(entry: dict[str, Any], raw: Image.Image | None) -> Image.Image:
    """Exact vanilla Balatro crimped silver (T1) / gold (T2) foil booster pack at 1x."""
    pri = hex_to_rgba(entry["primary"])
    sec = hex_to_rgba(entry["secondary"])
    acc = hex_to_rgba(entry["accent"])
    tier = int(entry.get("tier", 1))

    tile = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
    px = tile.load()

    if tier >= 2:
        foil_hi = (255, 246, 178, 255)
        foil_mid = (242, 200, 76, 255)
        foil_lo = (182, 134, 34, 255)
    else:
        foil_hi = (245, 255, 255, 255)
        foil_mid = (202, 224, 246, 255)
        foil_lo = (146, 172, 202, 255)

    # Top (y=1..9) & Bottom (y=85..93) vanilla crimped foil seals (x=7..63)
    for y in list(range(1, 10)) + list(range(85, 94)):
        for x in range(7, 64):
            if y in (8, 86):
                px[x, y] = foil_lo
            elif y in (7, 9, 85, 87):
                px[x, y] = foil_hi
            else:
                # Vertical crimp ridges every 2px
                px[x, y] = foil_hi if (x % 2 == 0) else foil_mid

    # Pack body (x=8..62, y=10..84) with subtle vertical gradient + metallic side highlights
    for y in range(10, 85):
        t = (y - 10) / 74.0
        base_col = blend_color(pri, shade(sec, 0.72), t)
        for x in range(8, 63):
            if x in (8, 62):
                px[x, y] = shade(base_col, 0.55)
            elif x in (9, 10):
                px[x, y] = blend_color(base_col, BALATRO_WHITE, 0.25)
            elif x in (60, 61):
                px[x, y] = shade(base_col, 0.78)
            elif x in (13, 14, 15) and (14 <= y <= 80):
                # Subtle classic glossy foil specular streak
                px[x, y] = blend_color(base_col, BALATRO_WHITE, 0.16)
            else:
                px[x, y] = base_col

    # Crisp inner foil accent line under top crimp & above bottom crimp
    for x in range(9, 62):
        px[x, 10] = foil_lo
        px[x, 84] = foil_lo

    # Composite centered chroma-keyed emblem
    if raw is not None:
        paste_centered_1x(tile, raw, (11, 15, 60, 80), align_bottom=False, alpha_cutoff=95)
    else:
        d = ImageDraw.Draw(tile)
        draw_pixel_icon(d, 35, 47, 16, "crown" if tier >= 2 else "star", pri, sec, acc)

    return tile


def build_seal_tile_1x(entry: dict[str, Any], raw: Image.Image | None) -> Image.Image:
    """Exact vanilla Balatro top-left wax seal placement: (14, 15)-(41, 42) at 1x (27x27)."""
    tile = Image.new("RGBA", (71, 95), (0, 0, 0, 0))
    box = (14, 15, 41, 42)  # Exact Enhancers.png row4 cols 4..6 bbox

    if raw is not None:
        paste_centered_1x(tile, raw, box, align_bottom=False, alpha_cutoff=115)
        return tile

    pri = hex_to_rgba(entry["primary"])
    sec = hex_to_rgba(entry["secondary"])
    acc = hex_to_rgba(entry["accent"])
    d = ImageDraw.Draw(tile)
    d.ellipse([15, 16, 40, 41], fill=pri, outline=sec, width=2)
    cx, cy = 27, 28
    d.polygon([(cx, cy - 6), (cx + 2, cy - 2), (cx + 6, cy), (cx + 2, cy + 2),
               (cx, cy + 6), (cx - 2, cy + 2), (cx - 6, cy), (cx - 2, cy - 2)], fill=acc)
    return tile


def build_tag_tile_1x(entry: dict[str, Any], raw: Image.Image | None) -> Image.Image:
    """Exact vanilla Balatro 34x34 silver-white rounded square Skip Tag badge."""
    tile = Image.new("RGBA", (34, 34), (0, 0, 0, 0))
    px = tile.load()
    col_map = {
        "L": (227, 240, 255, 255),
        "M": (166, 184, 206, 255),
        "D": (88, 100, 115, 255),
        "W": (255, 255, 255, 255),
    }
    for y, row in enumerate(VANILLA_TAG_34):
        for x, ch in enumerate(row):
            if ch in col_map:
                px[x, y] = col_map[ch]

    if raw is not None:
        paste_centered_1x(tile, raw, (7, 7, 27, 27), align_bottom=False, alpha_cutoff=110)
    else:
        pri = hex_to_rgba(entry["primary"])
        sec = hex_to_rgba(entry["secondary"])
        acc = hex_to_rgba(entry["accent"])
        d = ImageDraw.Draw(tile)
        draw_pixel_icon(d, 17, 17, 8, entry.get("icon", "star"), pri, sec, acc)

    return tile


def build_blind_row_1x(entry: dict[str, Any], raw: Image.Image | None, frames: int = 21) -> Image.Image:
    """Build a crisp 1x 21-frame breathing/glow circular Balatro Boss Blind strip (34*21 x 34)."""
    fw, fh = 34, 34
    strip = Image.new("RGBA", (fw * frames, fh), (0, 0, 0, 0))
    pri = hex_to_rgba(entry["primary"])
    sec = hex_to_rgba(entry["secondary"])
    acc = hex_to_rgba(entry["accent"])
    dark = (28, 24, 36, 255)

    # Pre-render crisp 1x static center emblem once (20x20 inside 34x34 chip)
    emblem = Image.new("RGBA", (fw, fh), (0, 0, 0, 0))
    if raw is not None:
        paste_centered_1x(emblem, raw, (7, 7, 27, 27), align_bottom=False, alpha_cutoff=115)
    else:
        ed = ImageDraw.Draw(emblem)
        draw_pixel_icon(ed, 17, 17, 8, entry.get("icon", "trophy"), pri, sec, acc)

    cx, cy = 17, 17
    for f in range(frames):
        phase = (2.0 * math.pi * f) / frames
        pulse = 0.5 + 0.5 * math.sin(phase)
        bob_y = 1 if math.sin(phase) > 0.55 else (-1 if math.sin(phase) < -0.55 else 0)

        frame = Image.new("RGBA", (fw, fh), (0, 0, 0, 0))
        fd = ImageDraw.Draw(frame)

        # Main circular Balatro poker chip (radius 15 -> bbox [2,2,31,31])
        chip_col = blend_color(pri, acc, 0.14 * pulse)
        fd.ellipse([2, 2, 31, 31], fill=chip_col, outline=dark)

        # 8 rotating chip rim notches
        for k in range(8):
            ang = (k * math.pi / 4.0) + (phase / 4.0)
            nx = int(round(cx + math.cos(ang) * 13.0))
            ny = int(round(cy + math.sin(ang) * 13.0))
            if 3 <= nx <= 30 and 3 <= ny <= 30:
                fd.rectangle([nx, ny, nx + 1, ny + 1], fill=acc)

        # Inner dark medal well
        well_col = blend_color(shade(sec, 0.78), pri, 0.20 * pulse)
        fd.ellipse([6, 6, 27, 27], fill=well_col, outline=acc)

        # Composite center emblem with subtle 1px vertical breathing bob
        frame.alpha_composite(emblem, (0, bob_y))

        # Orbiting crisp pixel glint
        sp_ang = phase - math.pi / 2.0
        spx = int(round(cx + math.cos(sp_ang) * 10.5))
        spy = int(round(cy + math.sin(sp_ang) * 10.5))
        if 4 <= spx <= 29 and 4 <= spy <= 29:
            fd.point([(spx, spy)], fill=(255, 255, 255, 255))

        strip.alpha_composite(frame, (f * fw, 0))

    return strip


def build_modicon_tile_1x(entry: dict[str, Any], raw: Image.Image | None) -> Image.Image:
    """Crisp 34x34 Balatro-style mod icon with Tracen emerald/sakura rounded backdrop."""
    tile = Image.new("RGBA", (34, 34), (0, 0, 0, 0))
    d = ImageDraw.Draw(tile)
    # Clean rounded square badge matching Balatro UI aesthetic
    d.rounded_rectangle([1, 1, 32, 32], radius=5, fill=(38, 92, 54, 255), outline=BALATRO_RIM, width=1)
    d.rounded_rectangle([2, 2, 31, 31], radius=4, fill=(46, 114, 66, 255), outline=(255, 213, 79, 255), width=1)

    if raw is not None:
        paste_centered_1x(tile, raw, (4, 4, 30, 30), align_bottom=False, alpha_cutoff=110)
    else:
        pri = hex_to_rgba(entry["primary"])
        sec = hex_to_rgba(entry["secondary"])
        acc = hex_to_rgba(entry["accent"])
        draw_pixel_icon(d, 17, 17, 10, "horseshoe", pri, sec, acc)

    return tile


# ============================================================================
# Main Build & Strict Verification Driver
# ============================================================================
def build_all(target_atlas: str | None = None, frame_jokers: bool = True) -> int:
    if not MANIFEST_PATH.is_file():
        print(f"ERROR: manifest not found: {MANIFEST_PATH}", file=sys.stderr)
        return 1

    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    atlases: dict[str, dict[str, Any]] = manifest["atlases"]
    sprites: list[dict[str, Any]] = manifest["sprites"]

    for sub in RAW_SUBDIRS:
        (RAW_DIR / sub).mkdir(parents=True, exist_ok=True)
    OUT_1X_DIR.mkdir(parents=True, exist_ok=True)
    OUT_2X_DIR.mkdir(parents=True, exist_ok=True)

    by_atlas: dict[str, list[dict[str, Any]]] = {k: [] for k in atlases}
    for s in sprites:
        a = s["atlas"]
        if a not in by_atlas:
            print(f"ERROR: unknown atlas '{a}' for sprite '{s['key']}'", file=sys.stderr)
            return 1
        by_atlas[a].append(s)

    total_raw_used = 0
    total_fallback_used = 0
    verify_rows: list[tuple[str, tuple[int, int], tuple[int, int], int, int]] = []

    for atlas_key, meta in atlases.items():
        if target_atlas and atlas_key != target_atlas:
            continue
        kind = meta["kind"]
        px_1x = int(meta["px_1x"])
        py_1x = int(meta["py_1x"])
        cols = int(meta["cols"])
        rows = int(meta["rows"])
        frames = int(meta.get("frames", 1))
        out_name = meta["output"]

        w1 = cols * px_1x * frames
        h1 = rows * py_1x
        w2 = w1 * 2
        h2 = h1 * 2

        sheet_1x = Image.new("RGBA", (w1, h1), (0, 0, 0, 0))
        raw_count = 0
        fb_count = 0

        for entry in by_atlas[atlas_key]:
            x = int(entry["x"])
            y = int(entry["y"])
            if not (0 <= x < cols and 0 <= y < rows):
                print(f"ERROR: out-of-bounds coord ({x},{y}) for {entry['key']} in {atlas_key}", file=sys.stderr)
                return 1

            keep_full_bleed = (
                kind in ("consumable", "back")
                or (kind == "joker" and bool(entry.get("awakened")))
            )
            raw_img = load_and_clean_raw(entry["raw_path"], keep_full_bleed=keep_full_bleed)
            if raw_img is not None:
                raw_count += 1
            else:
                fb_count += 1

            if kind == "joker":
                tile = build_joker_tile_1x(entry, raw_img, frame_jokers)
                sheet_1x.alpha_composite(tile, (x * px_1x, y * py_1x))
            elif kind == "consumable":
                tile = build_consumable_tile_1x(entry, raw_img)
                sheet_1x.alpha_composite(tile, (x * px_1x, y * py_1x))
            elif kind == "voucher":
                tile = build_voucher_tile_1x(entry, raw_img)
                sheet_1x.alpha_composite(tile, (x * px_1x, y * py_1x))
            elif kind == "back":
                tile = build_back_tile_1x(entry, raw_img)
                sheet_1x.alpha_composite(tile, (x * px_1x, y * py_1x))
            elif kind == "booster":
                tile = build_booster_tile_1x(entry, raw_img)
                sheet_1x.alpha_composite(tile, (x * px_1x, y * py_1x))
            elif kind == "seal":
                tile = build_seal_tile_1x(entry, raw_img)
                sheet_1x.alpha_composite(tile, (x * px_1x, y * py_1x))
            elif kind == "tag":
                tile = build_tag_tile_1x(entry, raw_img)
                sheet_1x.alpha_composite(tile, (x * px_1x, y * py_1x))
            elif kind == "blind":
                row_strip = build_blind_row_1x(entry, raw_img, frames=frames)
                sheet_1x.alpha_composite(row_strip, (0, y * py_1x))
            elif kind == "modicon":
                tile = build_modicon_tile_1x(entry, raw_img)
                sheet_1x.alpha_composite(tile, (0, 0))
            else:
                print(f"ERROR: unsupported atlas kind '{kind}'", file=sys.stderr)
                return 1

        # Exact 2x NEAREST pixel doubling matches vanilla Balatro & CallMeJoel-UmaJokers 2x pixel grid 100%
        sheet_2x = sheet_1x.resize((w2, h2), Image.Resampling.NEAREST)

        p1 = OUT_1X_DIR / out_name
        p2 = OUT_2X_DIR / out_name
        sheet_1x.save(p1, format="PNG", optimize=True)
        sheet_2x.save(p2, format="PNG", optimize=True)

        with Image.open(p1) as v1, Image.open(p2) as v2:
            if v1.size != (w1, h1) or v1.mode != "RGBA":
                print(f"ERROR: 1x verification failed for {out_name}: got {v1.size} {v1.mode}, expected {(w1, h1)} RGBA", file=sys.stderr)
                return 1
            if v2.size != (w2, h2) or v2.mode != "RGBA":
                print(f"ERROR: 2x verification failed for {out_name}: got {v2.size} {v2.mode}, expected {(w2, h2)} RGBA", file=sys.stderr)
                return 1

        total_raw_used += raw_count
        total_fallback_used += fb_count
        verify_rows.append((out_name, (w1, h1), (w2, h2), raw_count, fb_count))

    print("=== UmaSeasonExpanded Atlas Build & Verification Report ===")
    for name, s1, s2, rc, fc in verify_rows:
        print(f"  [OK] {name:<22} 1x={s1[0]}x{s1[1]:<5}  2x={s2[0]}x{s2[1]:<5}  raw={rc:2d}  fallback={fc:2d}")
    print(f"Total sprites processed: {total_raw_used + total_fallback_used} (raw={total_raw_used}, fallback={total_fallback_used})")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description="Build UmaSeasonExpanded 1x & 2x Balatro atlases.")
    parser.add_argument("--atlas", default=None, help="Rebuild only a single atlas key (e.g. umax_jokers)")
    parser.add_argument("--no-frame-jokers", action="store_true", help="Skip auto Balatro card frame overlay on raw joker PNGs")
    args = parser.parse_args()
    return build_all(target_atlas=args.atlas, frame_jokers=not args.no_frame_jokers)


if __name__ == "__main__":
    raise SystemExit(main())
