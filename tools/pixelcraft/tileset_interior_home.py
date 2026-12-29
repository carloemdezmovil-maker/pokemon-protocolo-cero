#!/usr/bin/env python3
"""
Hand-pixeled native 16x16 (scaled 2x NEAREST -> 32x32) Interior Home Tileset
for Pokemon: Protocolo Cero (Casa de Ari / Domestic Cyberpunk 2089).

Built to @MicalOwO (Pokemon Corona) craft standard:
  - Strict 16x16 native pixel grid scaled 2x NEAREST to 32x32 (ZERO mixels)
  - Warm oak plank floors (4 non-repeating variants with grain, knots & nails)
  - Transparent perimeter AO shadows (z=1) & dithered window light beams on floor
  - 2-tile-tall domestic cyberpunk walls with wood/steel trim, plaster texture,
    subtle metallic wiring conduit, oak baseboard, and rainy neon night windows
  - High-detail hand-pixeled furniture & props with sel-out, volume & ground shadows
"""

import os
import sys

# Ensure sibling pixelcraft imports work regardless of current working directory
_THIS_DIR = os.path.dirname(os.path.abspath(__file__))
if _THIS_DIR not in sys.path:
    sys.path.insert(0, _THIS_DIR)

from PIL import Image
from palette import (
    PAL, c, new_px, scale_2x, blend_px, fill_rect, hline, vline, box_outline,
    hash2, draw_pixel_glow
)
from tileset_cabo_remache import PixelTileset


# =============================================================================
# 1. WARM OAK PLANK FLOORS (plank_0..3) — 16x16 NATIVE
# =============================================================================
def make_plank_tile(variant: int = 0) -> Image.Image:
    """Warm, calm oak floorboards (16x16) with staggered joints, wood grain, knots & subtle nails."""
    im = new_px(16, 16, "wd2")

    # 4 horizontal planks per 16px tile (each 4px tall: y0..y0+2 warm oak body, y0+3 recessed seam)
    # Staggered vertical end-joint positions per variant (kept off x=0,15 for seamless tiling)
    joint_sets = [
        [5, 11, 3, 13],
        [9, 4, 12, 6],
        [3, 13, 7, 10],
        [11, 6, 13, 4],
    ]
    joints = joint_sets[variant % len(joint_sets)]

    for row in range(4):
        y0 = row * 4
        jx = joints[row]

        # Calm, cohesive oak value range so furniture, rugs & light beams pop cleanly!
        tone_hv = hash2(row, variant, 17) % 6
        top_col = "wd3" if tone_hv in (1, 2, 3) else "wd2"
        mid_col = "wd2"
        bot_col = "wd2" if tone_hv in (2, 3) else "wd1"

        hline(im, 0, 15, y0, top_col)
        hline(im, 0, 15, y0 + 1, mid_col)
        hline(im, 0, 15, y0 + 2, bot_col)
        # Soft recessed plank groove (wd1 with selective wd0 depth so it never feels stripy)
        hline(im, 0, 15, y0 + 3, "wd1")

        for x in range(16):
            gh = hash2(x, y0 + variant * 7, 31) % 16
            if gh == 0:
                blend_px(im, x, y0, "wd3")
            elif gh == 1 and top_col == "wd3":
                blend_px(im, x, y0, "wd2")
            elif gh == 2:
                blend_px(im, x, y0 + 1, "wd3")
            elif gh == 3:
                blend_px(im, x, y0 + 1, "wd1")
            elif gh == 4:
                blend_px(im, x, y0 + 2, "wd1")
            # Deeper shadow pockets along plank seam
            if (x + row * 3 + variant) % 4 != 0:
                blend_px(im, x, y0 + 3, "wd0")

        # Vertical plank end-joint + subtle chamfer highlight + quiet nail dot
        vline(im, jx, y0, y0 + 3, "wd0")
        if jx + 1 < 16:
            blend_px(im, jx + 1, y0, "wd3")
            blend_px(im, jx + 1, y0 + 1, "wd3")
        if jx - 1 >= 0:
            blend_px(im, jx - 1, y0 + 1, "wd0")

    # Subtle variant-specific organic wood details (knots & warm oak grain)
    if variant == 1:
        blend_px(im, 7, 9, "wd0")
        blend_px(im, 8, 9, "wd1")
        blend_px(im, 7, 8, "wd3")
    elif variant == 2:
        hline(im, 2, 5, 13, "wd1")
        blend_px(im, 3, 13, "wd0")
        blend_px(im, 4, 12, "wd3")
    elif variant == 3:
        blend_px(im, 5, 1, "wd0")
        blend_px(im, 6, 1, "wd1")
        hline(im, 4, 7, 8, "wd3")

    return im


# =============================================================================
# 2. PERIMETER AMBIENT OCCLUSION FLOOR SHADOWS (ao_n, ao_w, ao_nw, ao_e)
# =============================================================================
def make_ao_tile(kind: str) -> Image.Image:
    """Transparent 16x16 ambient-occlusion shadow overlay for z=1 along room walls."""
    im = new_px(16, 16)
    # Shadow strength map: 0=none, 1=dithered soft, 2=sh_soft, 3=sh_hard
    grid = [[0] * 16 for _ in range(16)]

    def mark(x: int, y: int, lvl: int):
        if 0 <= x < 16 and 0 <= y < 16 and lvl > grid[y][x]:
            grid[y][x] = lvl

    if kind in ("n", "nw"):
        for x in range(16):
            mark(x, 0, 3)
            mark(x, 1, 3)
            mark(x, 2, 2)
            mark(x, 3, 2)
            mark(x, 4, 1)
    if kind in ("w", "nw"):
        for y in range(16):
            mark(0, y, 3)
            mark(1, y, 3)
            mark(2, y, 2)
            mark(3, y, 1)
    if kind == "e":
        for y in range(16):
            mark(15, y, 3)
            mark(14, y, 3)
            mark(13, y, 2)
            mark(12, y, 1)
    if kind == "nw":
        # Richer inner corner crease
        mark(2, 2, 3)
        mark(3, 2, 2)
        mark(2, 3, 2)
        mark(3, 3, 1)
        mark(4, 3, 1)

    for y in range(16):
        for x in range(16):
            lvl = grid[y][x]
            if lvl == 3:
                blend_px(im, x, y, "sh_hard")
            elif lvl == 2:
                blend_px(im, x, y, "sh_soft")
            elif lvl == 1 and (x + y) % 2 == 0:
                blend_px(im, x, y, "sh_soft")

    return im


# =============================================================================
# 3. VOID BORDER & 2-TILE-TALL DOMESTIC CYBERPUNK WALLS
# =============================================================================
def make_void_tile() -> Image.Image:
    """16x16 dark interior void border tile."""
    return new_px(16, 16, "void")


def _draw_wall_base(im: Image.Image, w: int, seed: int = 10):
    """
    Shared 2-tile-tall (h=32) domestic cyberpunk wall architecture:
      y=0     : void seamless outer top
      y=1..4  : dark cutaway rim + steel bevel top cap
      y=5..6  : warm timber/steel crown molding
      y=7     : cast shadow below crown molding
      y=8..22 : smooth, warm domestic plaster panels (co1/co2/co3) with subtle tone gradient
      y=23..24: slim brushed-steel wiring conduit pipe with bracket clips
      y=25..31: warm oak baseboard/rodapie (wd4/wd3/wd2/wd1/wd0/ink_warm)
    """
    # Cutaway top cap
    hline(im, 0, w - 1, 0, "void")
    hline(im, 0, w - 1, 1, "ink")
    hline(im, 0, w - 1, 2, "sl3")
    hline(im, 0, w - 1, 3, "sl1")
    hline(im, 0, w - 1, 4, "ink_warm")

    # Warm oak & steel crown molding
    hline(im, 0, w - 1, 5, "wd3")
    hline(im, 0, w - 1, 6, "wd1")
    for x in range(0, w, 8):
        blend_px(im, x, 5, "wd4")
        blend_px(im, x + 4, 5, "sl3")
        blend_px(im, x + 4, 6, "sl1")
    hline(im, 0, w - 1, 7, "co0")

    # Smooth domestic plaster wall with subtle vertical lighting falloff & delicate grain (y=8..22)
    for y in range(8, 23):
        for x in range(w):
            hv = hash2(x, y, seed) % 29
            if y == 8:
                col = "co2" if hv < 20 else "co3"
            elif y <= 10:
                col = "co3" if (hv < 16 or (x + y) % 2 == 0) else "co2"
            elif y <= 18:
                if hv == 0:
                    col = "co3"
                elif hv == 1:
                    col = "co1"
                else:
                    col = "co2"
            elif y <= 20:
                col = "co2" if (x + y) % 2 == 0 else "co1"
            else:
                col = "co1"
            blend_px(im, x, y, col)

    # Subtle vertical architectural panel seam every 16px
    for px in range(0, w, 16):
        vline(im, px, 8, 22, "co1")
        if px + 1 < w:
            vline(im, px + 1, 9, 19, "co3")

    # Slim cyberpunk brushed-steel horizontal wiring conduit (y=23..24)
    hline(im, 0, w - 1, 23, "sl3")
    hline(im, 0, w - 1, 24, "sl0")
    for cx in range(0, w):
        if cx % 4 == 1:
            blend_px(im, cx, 23, "sl4")
    # Small mounting clips along conduit
    for bx in range(7, w, 16):
        blend_px(im, bx, 22, "sl2")
        blend_px(im, bx, 23, "sl5")
        blend_px(im, bx, 24, "ink")

    # Warm oak baseboard / rodapie (y=25..31)
    hline(im, 0, w - 1, 25, "wd4")
    hline(im, 0, w - 1, 26, "wd3")
    hline(im, 0, w - 1, 27, "wd2")
    hline(im, 0, w - 1, 28, "wd2")
    hline(im, 0, w - 1, 29, "wd1")
    hline(im, 0, w - 1, 30, "wd0")
    hline(im, 0, w - 1, 31, "ink_warm")
    for x in range(w):
        hv = hash2(x, 28, seed + 5) % 9
        if hv == 0:
            blend_px(im, x, 27, "wd3")
        elif hv == 1:
            blend_px(im, x, 28, "wd1")
        if x % 16 == 0:
            vline(im, x, 26, 30, "wd0")


def make_wall_mid() -> Image.Image:
    """1x2 tiles (16x32 native): Standard domestic cyberpunk north wall."""
    im = new_px(16, 32)
    _draw_wall_base(im, 16, seed=101)
    return im


def make_wall_left() -> Image.Image:
    """1x2 tiles (16x32 native): North-west corner wall with vertical trim & corner shadow."""
    im = new_px(16, 32)
    _draw_wall_base(im, 16, seed=102)
    # Clean corner pilaster & subtle vertical ambient corner shadow along left edge
    vline(im, 0, 1, 31, "ink")
    vline(im, 1, 2, 30, "sl2")
    blend_px(im, 1, 2, "sl4")
    vline(im, 1, 5, 6, "wd2")
    vline(im, 1, 25, 30, "wd1")
    vline(im, 2, 7, 24, "co1")
    for y in range(8, 25):
        blend_px(im, 2, y, "sh_soft")
        if y % 2 == 0:
            blend_px(im, 3, y, "sh_soft")
    return im


def make_wall_right() -> Image.Image:
    """1x2 tiles (16x32 native): North-east corner wall with vertical trim & corner shadow."""
    im = new_px(16, 32)
    _draw_wall_base(im, 16, seed=103)
    vline(im, 15, 1, 31, "ink")
    vline(im, 14, 2, 30, "sl1")
    blend_px(im, 14, 2, "sl3")
    vline(im, 14, 5, 6, "wd1")
    vline(im, 14, 25, 30, "wd0")
    vline(im, 13, 7, 24, "co1")
    for y in range(8, 25):
        blend_px(im, 13, y, "sh_soft")
        if y % 2 == 0:
            blend_px(im, 12, y, "sh_soft")
    return im


def make_wall_window(theme: str = "cy") -> Image.Image:
    """
    2x2 tiles (32x32 native): Wide domestic cyberpunk apartment window.
    Shows rainy midnight cityscape skyline with glowing cyan or amber neon lights,
    soft diagonal glass reflection, central mullion, and protruding sill with shadow.
    """
    im = new_px(32, 32)
    _draw_wall_base(im, 32, seed=110 if theme == "cy" else 120)

    is_cy = (theme == "cy")
    acc0, acc1, acc2, acc3 = ("cy0", "cy1", "cy2", "cy3") if is_cy else ("am0", "am1", "am2", "am3")
    glow_col = "cy_glow" if is_cy else "am_glow"
    sheen_col = (180, 242, 255, 82) if is_cy else (255, 224, 156, 82)
    rain_col = (130, 190, 220, 90) if is_cy else (220, 185, 135, 80)

    # Outer dark window frame (x=3..28, y=7..22)
    fill_rect(im, 3, 7, 26, 16, "ink")
    box_outline(im, 4, 8, 24, 14, "sl1")
    hline(im, 4, 27, 8, "sl2")
    vline(im, 4, 8, 21, "sl2")

    # Inner glass viewport (x=5..26, y=9..20 -> 22x12)
    fill_rect(im, 5, 9, 22, 12, "wa0")
    hline(im, 5, 26, 9, "ink")
    hline(im, 5, 26, 10, "wa0")
    # Atmospheric city horizon haze at lower glass
    hline(im, 5, 26, 18, "wa1")
    hline(im, 5, 26, 19, acc0)
    hline(im, 5, 26, 20, acc1)

    # Distant coastal cyberpunk skyline silhouettes (clean varied tower heights)
    towers = [
        (6, 15, 4),   # low harbor block left
        (10, 12, 4),  # mid-tall tower left-center
        (17, 11, 5),  # tall neon spire right-center
        (23, 14, 3),  # coastal tower far right
    ]
    for tx, ty, tw in towers:
        fill_rect(im, tx, ty, tw, 21 - ty, "sl0")
        vline(im, tx, ty, 20, "sl1")

    # Crisp distant tower lights & neon skyline strips (cleanly separated!)
    if is_cy:
        # Vertical cyan neon sign strip on tall tower + scattered distant lit windows
        vline(im, 19, 13, 16, "cy2")
        blend_px(im, 19, 14, "cy3")
        blend_px(im, 11, 14, "cy2")
        blend_px(im, 12, 16, "cy1")
        blend_px(im, 7, 17, "cy2")
        blend_px(im, 8, 17, "cy1")
        blend_px(im, 24, 16, "cy2")
        blend_px(im, 24, 18, "cy1")
        # Tiny contrasting rooftop beacons
        blend_px(im, 11, 11, "pk2")
        blend_px(im, 21, 10, "am2")
    else:
        # Warm amber harbor skyline lights & vertical crane/pier beacon
        vline(im, 19, 13, 16, "am2")
        blend_px(im, 19, 14, "am3")
        blend_px(im, 11, 14, "am2")
        blend_px(im, 12, 16, "am1")
        blend_px(im, 7, 17, "am2")
        blend_px(im, 8, 17, "am3")
        blend_px(im, 24, 16, "am2")
        blend_px(im, 24, 18, "am1")
        blend_px(im, 11, 11, "cy2")
        blend_px(im, 21, 10, "pk2")

    # Subtle translucent diagonal glass reflections & fine rain streaks
    for d in range(5):
        blend_px(im, 6 + d, 14 - d, sheen_col)
        blend_px(im, 7 + d, 14 - d, sheen_col)
    for d in range(4):
        blend_px(im, 18 + d, 13 - d, sheen_col)
    for rx, ry in ((9, 10), (13, 12), (22, 11), (25, 13)):
        blend_px(im, rx, ry, rain_col)
        blend_px(im, rx - 1, ry + 1, rain_col)

    # Central vertical mullion & subtle horizontal transom bar
    vline(im, 15, 8, 21, "ink")
    vline(im, 16, 8, 21, "sl2")
    hline(im, 5, 26, 15, "sl0")

    # Protruding wood/steel window sill (x=2..29, y=21..23) + cast shadow
    hline(im, 2, 29, 21, "sl3")
    hline(im, 7, 24, 21, acc1)  # Gentle window light catch on sill top
    hline(im, 2, 29, 22, "wd3")
    hline(im, 2, 29, 23, "ink_warm")
    blend_px(im, 2, 21, "ink")
    blend_px(im, 29, 21, "ink")
    blend_px(im, 2, 22, "ink")
    blend_px(im, 29, 22, "ink")
    # Crisp cast shadow below sill onto wall/conduit
    hline(im, 3, 28, 24, "sh_hard")
    hline(im, 4, 27, 25, "sh_soft")

    # Gentle atmospheric glow bleeding onto inner plaster frame
    draw_pixel_glow(im, 16, 16, 9, glow_col)
    return im


def make_wall_side_l() -> Image.Image:
    """1x1 tile (16x16): Solid west cutaway border wall (void left, bevel trim right)."""
    im = new_px(16, 16, "void")
    vline(im, 12, 0, 15, "ink")
    vline(im, 13, 0, 15, "sl3")
    vline(im, 14, 0, 15, "sl1")
    vline(im, 15, 0, 15, "ink")
    for y in (3, 11):
        blend_px(im, 13, y, "sl4")
    return im


def make_wall_side_r() -> Image.Image:
    """1x1 tile (16x16): Solid east cutaway border wall (bevel trim left, void right)."""
    im = new_px(16, 16, "void")
    vline(im, 0, 0, 15, "ink")
    vline(im, 1, 0, 15, "sl1")
    vline(im, 2, 0, 15, "sl3")
    vline(im, 3, 0, 15, "ink")
    for y in (3, 11):
        blend_px(im, 2, y, "sl4")
    return im


def make_wall_bot_cap() -> Image.Image:
    """1x1 tile (16x16): Solid south cutaway wall cap (bevel trim top, void bottom)."""
    im = new_px(16, 16, "void")
    hline(im, 0, 15, 0, "ink")
    hline(im, 0, 15, 1, "sl3")
    hline(im, 0, 15, 2, "sl1")
    hline(im, 0, 15, 3, "ink")
    for x in (4, 12):
        blend_px(im, x, 1, "sl4")
    return im


# =============================================================================
# 4. WINDOW LIGHT BEAMS PROJECTED ON FLOOR (light_beam_cy, light_beam_am)
# =============================================================================
def make_light_beam(theme: str = "cy") -> Image.Image:
    """
    2x2 tiles (32x32 native, transparent z=1, walkable):
    Silky slanted translucent window light shaft falling onto oak floorboards,
    with paned mullion shadow gap, ordered dithered outer falloff & floating dust motes!
    """
    im = new_px(32, 32)
    if theme == "cy":
        r, g, b, _ = PAL["cy2"]
        hr, hg, hb, _ = PAL["cy3"]
    else:
        r, g, b, _ = PAL["am2"]
        hr, hg, hb, _ = PAL["am3"]

    for y in range(0, 29):
        # Gentle rightward slant from window sill down across floor
        skew = y * 0.18
        left_x = 3.0 + skew
        right_x = 27.0 + skew
        mid_x = 15.0 + skew

        for x in range(32):
            if x < left_x - 1 or x > right_x + 1:
                continue

            # Crisp window mullion & transom shadow gaps so it reads unmistakably as window light!
            if abs(x - mid_x) < 1.1:
                continue
            if y in (13, 14):
                continue

            edge_dist = min(x - left_x, right_x - x)
            if edge_dist < 0.0:
                if (x + y) % 2 != 0:
                    continue
                alpha = 24
            elif y >= 23:
                # Ordered pixel-art dithered fade along bottom edge
                if y >= 26 and (x % 2 != 0 or y % 2 != 0):
                    continue
                elif (x + y) % 2 != 0:
                    continue
                alpha = int(34 * (1.0 - (y - 22) / 8.0))
            elif y < 6:
                alpha = 68
            elif y < 13:
                alpha = 56
            elif y < 20:
                alpha = 46
            else:
                alpha = 38

            if alpha > 4:
                col = (hr, hg, hb, alpha) if y < 4 and edge_dist > 1.5 else (r, g, b, alpha)
                blend_px(im, x, y, col)

    # Delicate floating dust motes caught in the shaft
    for mx, my in ((8, 6), (21, 8), (11, 18), (24, 17)):
        blend_px(im, mx, my, (hr, hg, hb, 110))

    return im


# =============================================================================
# 5. HAND-PIXELED HIGH-DETAIL BEDROOM FURNITURE & PROPS
# =============================================================================
def make_bed_ari() -> Image.Image:
    """
    2x3 tiles (32x48 native): Ari's oak-and-steel bed with plush shaded pillow,
    folded midnight-blue duvet with cyan piping, organic cloth folds & ground shadow.
    """
    im = new_px(32, 48)

    # Ambient cast shadow on floor around & under bed
    fill_rect(im, 4, 43, 26, 4, "sh_hard")
    fill_rect(im, 28, 12, 3, 33, "sh_soft")
    fill_rect(im, 2, 44, 28, 2, "sh_soft")

    # Outer silhouette outline (warm dark ink)
    fill_rect(im, 3, 3, 26, 42, "ink_warm")

    # --- Headboard (y=3..13) ---
    fill_rect(im, 3, 2, 4, 12, "ink_warm")
    fill_rect(im, 25, 2, 4, 12, "ink_warm")
    fill_rect(im, 4, 3, 2, 10, "wd3")
    blend_px(im, 4, 3, "wd4")
    fill_rect(im, 26, 3, 2, 10, "wd2")
    blend_px(im, 26, 3, "wd3")
    # Dark steel top rail + oak headboard slats
    fill_rect(im, 6, 4, 20, 2, "sl2")
    hline(im, 6, 25, 4, "sl4")
    fill_rect(im, 6, 6, 20, 6, "wd2")
    hline(im, 6, 25, 6, "wd3")
    hline(im, 6, 25, 11, "wd0")
    for sx in (11, 16, 21):
        vline(im, sx, 6, 11, "wd1")
    # Tiny cyan charging dock LED embedded in left headboard steel bar
    blend_px(im, 8, 5, "cy2")
    blend_px(im, 9, 5, "cy3")

    # --- Upper Sheet & Plush Shaded Pillow (y=12..21) ---
    fill_rect(im, 4, 12, 24, 10, "co3")
    hline(im, 4, 27, 12, "co2")  # headboard shadow onto sheet
    vline(im, 4, 12, 21, "wd2")  # wooden side rails
    vline(im, 27, 12, 21, "wd1")

    # Plush rounded pillow (x=6..25, y=13..20) — natural top-left lit volume!
    fill_rect(im, 7, 13, 18, 7, "co4")
    fill_rect(im, 6, 14, 20, 5, "co4")
    # Soft directional shadow around bottom & right puff
    hline(im, 7, 24, 13, "co3")
    hline(im, 7, 24, 18, "co3")
    hline(im, 7, 24, 19, "co2")
    hline(im, 8, 23, 20, "co1")
    vline(im, 25, 14, 18, "co2")
    vline(im, 24, 15, 18, "co3")
    # Diagonal soft fabric fold & bright top-left highlight puff
    hline(im, 7, 14, 14, "cy3")
    hline(im, 7, 11, 15, "co4")
    blend_px(im, 15, 16, "co3")
    blend_px(im, 16, 17, "co3")
    blend_px(im, 17, 17, "co2")

    # --- Folded Midnight-Blue Duvet with Cyan Trim (y=20..40) ---
    # Fold-over top cuff (y=20..24)
    fill_rect(im, 4, 20, 24, 5, "rf2")
    hline(im, 4, 27, 20, "rf4")
    hline(im, 4, 27, 21, "rf3")
    # Crisp cyan piping stripe along the duvet fold
    hline(im, 4, 27, 23, "cy1")
    hline(im, 6, 20, 23, "cy2")
    hline(im, 8, 12, 23, "cy3")
    hline(im, 4, 27, 24, "wa0")  # deep tuck crease under fold

    # Main sculpted duvet body (y=25..39)
    fill_rect(im, 4, 25, 24, 15, "wa1")
    fill_rect(im, 4, 25, 4, 15, "rf1")
    vline(im, 5, 25, 38, "rf2")
    fill_rect(im, 24, 25, 4, 15, "wa0")
    # Organic diagonal cloth drape creases (staggered soft folds)
    for x0, y0, length in ((6, 26, 8), (11, 29, 10), (7, 33, 9), (15, 35, 7)):
        hline(im, x0, x0 + length, y0, "rf2")
        hline(im, x0 + 1, x0 + length - 2, y0 + 1, "wa2")
        hline(im, x0 + 2, x0 + length, y0 + 2, "wa0")
    # Soft top-left highlight puffs on duvet ridges
    hline(im, 6, 11, 26, "rf3")
    hline(im, 12, 17, 29, "rf3")
    # Secondary subtle cyan accent stripe near foot
    hline(im, 5, 26, 37, "cy0")
    hline(im, 7, 17, 37, "cy1")
    hline(im, 4, 27, 39, "wa0")

    # --- Oak Footboard & Grounded Legs (y=40..44) ---
    fill_rect(im, 4, 40, 24, 3, "wd2")
    hline(im, 4, 27, 40, "wd4")
    hline(im, 4, 27, 42, "wd0")
    # Brushed steel corner brackets on footboard
    fill_rect(im, 4, 40, 2, 3, "sl3")
    fill_rect(im, 26, 40, 2, 3, "sl2")
    # Wooden legs grounded in shadow
    fill_rect(im, 4, 43, 3, 2, "wd1")
    fill_rect(im, 25, 43, 3, 2, "wd0")
    vline(im, 3, 43, 45, "ink_warm")
    vline(im, 28, 43, 45, "ink_warm")
    hline(im, 4, 6, 45, "ink_warm")
    hline(im, 25, 27, 45, "ink_warm")

    return im


def make_desk_hacker() -> Image.Image:
    """
    3x2 tiles (48x32 native): Warm oak hacker workstation with glowing cyan/green CRT monitor,
    pixel keyboard, steaming coffee mug, desk lamp, analog tower & connected cables.
    """
    im = new_px(48, 32)

    # Floor shadow under desk
    fill_rect(im, 2, 28, 45, 4, "sh_hard")
    fill_rect(im, 45, 13, 2, 17, "sh_soft")

    # --- Desk Frame & Tabletop (x=2..45, y=10..29) ---
    fill_rect(im, 2, 10, 44, 20, "ink_warm")
    # Warm oak tabletop surface (y=11..17)
    fill_rect(im, 3, 11, 42, 7, "wd2")
    hline(im, 3, 44, 11, "wd4")
    hline(im, 3, 44, 12, "wd3")
    for x in range(4, 44, 6):
        blend_px(im, x, 14, "wd1")
        blend_px(im, x + 2, 13, "wd3")
    # Front tabletop edge bevel (y=18..19)
    hline(im, 3, 44, 18, "wd3")
    hline(im, 3, 44, 19, "wd0")

    # Under-desk left drawer pedestal (x=3..13, y=20..28)
    fill_rect(im, 3, 20, 11, 9, "wd1")
    for dy in (20, 24):
        fill_rect(im, 4, dy, 9, 3, "wd2")
        hline(im, 4, 12, dy, "wd3")
        hline(im, 4, 12, dy + 3, "wd0")
        hline(im, 7, 9, dy + 1, "sl4")

    # Open recessed kneehole (x=14..33, y=20..28) + connected cables looping into right PC tower!
    fill_rect(im, 14, 20, 20, 8, "ink")
    fill_rect(im, 15, 21, 18, 7, "void")
    hline(im, 14, 33, 20, "sh_hard")
    # Backboard crossbar for realism
    hline(im, 15, 33, 22, "sl0")
    # Cables looping smoothly from under-monitor down & right into the PC tower!
    for cx, cy in ((22, 20), (22, 21), (23, 22), (24, 23), (25, 24), (27, 25), (29, 25), (31, 25), (33, 24)):
        blend_px(im, cx, cy, "cy0")
    for cx, cy in ((26, 20), (26, 21), (27, 22), (28, 23), (30, 23), (32, 23), (33, 23)):
        blend_px(im, cx, cy, "pk0")
    fill_rect(im, 14, 28, 20, 2, "sh_hard")

    # Right under-desk analog hacker PC tower / rack (x=34..44, y=20..28)
    fill_rect(im, 34, 20, 11, 9, "sl1")
    vline(im, 34, 20, 28, "ink")
    fill_rect(im, 35, 20, 9, 8, "sl2")
    hline(im, 35, 43, 20, "sl3")
    hline(im, 36, 42, 22, "sl0")
    blend_px(im, 37, 22, "cy2")
    blend_px(im, 39, 22, "am2")
    for vy in (24, 26):
        hline(im, 36, 42, vy, "sl0")
    fill_rect(im, 3, 29, 2, 1, "wd0")
    fill_rect(im, 43, 29, 2, 1, "sl0")

    # --- Retro-Cyber CRT Monitor (x=15..31, y=1..13) ---
    fill_rect(im, 20, 11, 7, 3, "ink")
    fill_rect(im, 21, 12, 5, 1, "sl3")
    fill_rect(im, 15, 1, 17, 11, "ink")
    fill_rect(im, 16, 2, 15, 9, "sl2")
    hline(im, 16, 30, 2, "sl4")
    vline(im, 16, 2, 10, "sl3")
    vline(im, 30, 2, 10, "sl1")
    # Glowing CRT Screen (x=17..29, y=3..9)
    fill_rect(im, 17, 3, 13, 7, "gr0")
    hline(im, 17, 29, 3, "wa0")
    hline(im, 18, 23, 4, "cy2")
    blend_px(im, 25, 4, "cy3")
    hline(im, 18, 26, 6, "gr4")
    blend_px(im, 28, 6, "cy2")
    hline(im, 18, 21, 8, "cy1")
    hline(im, 23, 27, 8, "cy3")
    blend_px(im, 18, 4, "cy3")
    blend_px(im, 28, 10, "gr4")
    blend_px(im, 26, 10, "cy2")

    # --- Mechanical Keyboard & Mouse (x=16..34, y=14..17) ---
    fill_rect(im, 16, 14, 14, 4, "ink")
    fill_rect(im, 17, 15, 12, 2, "sl1")
    for kx in range(17, 29, 2):
        blend_px(im, kx, 15, "co3")
        blend_px(im, kx + 1, 16, "co2")
    hline(im, 18, 27, 17, "cy0")
    fill_rect(im, 31, 14, 4, 4, "sl0")
    fill_rect(im, 32, 15, 2, 2, "sl4")
    blend_px(im, 32, 15, "cy2")

    # --- Articulated Warm Desk Lamp (left: x=4..12, y=2..14) ---
    fill_rect(im, 4, 12, 5, 3, "ink")
    fill_rect(im, 5, 13, 3, 1, "sl3")
    vline(im, 5, 6, 12, "ink")
    vline(im, 6, 6, 12, "sl3")
    hline(im, 6, 10, 5, "sl4")
    fill_rect(im, 8, 4, 5, 4, "ink")
    fill_rect(im, 9, 5, 3, 2, "rf3")
    hline(im, 9, 11, 7, "am3")
    blend_px(im, 10, 8, "am2")
    # Notebook beside lamp
    fill_rect(im, 6, 14, 6, 3, "ink_warm")
    fill_rect(im, 7, 15, 4, 1, "co4")
    blend_px(im, 7, 15, "br3")

    # --- Steaming Ceramic Coffee Mug (right: x=37..42, y=7..16) ---
    fill_rect(im, 37, 11, 5, 5, "ink_warm")
    fill_rect(im, 38, 12, 3, 3, "br2")
    vline(im, 38, 12, 14, "br4")
    hline(im, 38, 40, 12, "wd0")
    blend_px(im, 42, 13, "br3")
    blend_px(im, 42, 14, "br1")
    # Delicate pixel steam wisps rising above mug
    blend_px(im, 39, 10, (220, 224, 236, 175))
    blend_px(im, 40, 9, (220, 224, 236, 135))
    blend_px(im, 39, 8, (220, 224, 236, 95))

    # Emissive glow pools
    draw_pixel_glow(im, 23, 8, 7, "cy_glow")
    draw_pixel_glow(im, 10, 9, 6, "am_glow")
    return im


def make_chair_desk() -> Image.Image:
    """1x1 tile (16x16 native): Ergonomic swivel hacker desk chair with cast shadow."""
    im = new_px(16, 16)
    fill_rect(im, 3, 12, 10, 3, "sh_hard")
    fill_rect(im, 2, 13, 12, 1, "sh_soft")

    # Caster wheel base & central pneumatic column
    hline(im, 3, 12, 13, "ink")
    hline(im, 4, 11, 12, "sl2")
    blend_px(im, 3, 13, "sl3")
    blend_px(im, 12, 13, "sl1")
    blend_px(im, 7, 14, "sl1")
    fill_rect(im, 7, 9, 2, 4, "ink")
    vline(im, 7, 9, 12, "sl3")

    # Padded seat cushion
    fill_rect(im, 3, 7, 10, 4, "ink")
    fill_rect(im, 4, 8, 8, 2, "rf2")
    hline(im, 4, 10, 8, "rf3")

    # Curved backrest rising behind seat
    fill_rect(im, 3, 2, 10, 6, "ink")
    fill_rect(im, 4, 3, 8, 4, "sl2")
    hline(im, 5, 10, 3, "sl4")
    vline(im, 4, 3, 6, "sl3")
    vline(im, 11, 3, 6, "sl1")
    hline(im, 6, 9, 5, "cy1")
    blend_px(im, 7, 5, "cy2")
    vline(im, 2, 6, 9, "ink")
    vline(im, 13, 6, 9, "ink")
    blend_px(im, 2, 6, "sl3")
    blend_px(im, 13, 6, "sl2")
    return im


def make_wardrobe() -> Image.Image:
    """
    2x2 tiles (32x32 native): Oak-and-steel cyberpunk wardrobe with ventilation louvers,
    brushed metal pulls, and an adventurer's backpack & parcel resting on top.
    """
    im = new_px(32, 32)
    fill_rect(im, 2, 28, 28, 4, "sh_hard")
    fill_rect(im, 29, 9, 2, 21, "sh_soft")

    fill_rect(im, 3, 6, 26, 24, "ink_warm")
    fill_rect(im, 4, 7, 24, 2, "wd3")
    hline(im, 4, 27, 7, "wd4")
    hline(im, 4, 27, 9, "wd0")

    fill_rect(im, 4, 10, 24, 18, "wd2")
    vline(im, 4, 10, 27, "wd3")
    vline(im, 27, 10, 27, "wd1")
    vline(im, 15, 10, 27, "wd0")
    vline(im, 16, 10, 27, "wd3")

    for dx0 in (6, 17):
        box_outline(im, dx0, 11, 8, 15, "wd1")
        hline(im, dx0, dx0 + 7, 11, "wd0")
        vline(im, dx0 + 7, 11, 25, "wd3")
        for ly in (13, 15):
            hline(im, dx0 + 1, dx0 + 6, ly, "sl0")
            hline(im, dx0 + 1, dx0 + 6, ly + 1, "sl3")

    vline(im, 14, 19, 22, "sl4")
    blend_px(im, 14, 19, "sl5")
    vline(im, 17, 19, 22, "sl4")
    blend_px(im, 17, 19, "sl5")

    fill_rect(im, 4, 27, 24, 2, "wd1")
    fill_rect(im, 4, 26, 3, 3, "sl2")
    blend_px(im, 4, 26, "sl4")
    fill_rect(im, 25, 26, 3, 3, "sl1")
    blend_px(im, 25, 26, "sl3")
    fill_rect(im, 8, 29, 16, 1, "sh_hard")

    # Adventurer Backpack sitting on top-left
    fill_rect(im, 7, 7, 11, 2, "sh_hard")
    fill_rect(im, 7, 1, 10, 7, "ink")
    fill_rect(im, 6, 3, 12, 5, "ink")
    fill_rect(im, 8, 2, 8, 5, "rf2")
    fill_rect(im, 7, 4, 10, 3, "rf1")
    hline(im, 8, 14, 2, "rf4")
    hline(im, 8, 15, 3, "rf3")
    vline(im, 9, 2, 6, "wd3")
    vline(im, 14, 2, 6, "wd2")
    blend_px(im, 9, 5, "am2")
    blend_px(im, 14, 5, "am2")
    blend_px(im, 12, 4, "cy2")
    hline(im, 10, 13, 0, "ink")
    hline(im, 11, 12, 1, "wd3")

    # Small folded storage box on top-right
    fill_rect(im, 20, 3, 7, 5, "ink_warm")
    fill_rect(im, 21, 4, 5, 3, "br2")
    hline(im, 21, 25, 4, "br4")
    blend_px(im, 23, 5, "co4")
    return im


def make_bookshelf() -> Image.Image:
    """
    2x2 tiles (32x32 native): Warm oak bookcase packed with varied book spines,
    retro analog cassettes, and a display stand holding a classic Pokeball!
    """
    im = new_px(32, 32)
    fill_rect(im, 2, 28, 28, 4, "sh_hard")
    fill_rect(im, 29, 6, 2, 24, "sh_soft")

    fill_rect(im, 3, 3, 26, 27, "ink_warm")
    fill_rect(im, 4, 4, 24, 2, "wd3")
    hline(im, 4, 27, 4, "wd4")
    fill_rect(im, 5, 6, 22, 22, "wd0")
    vline(im, 4, 6, 28, "wd3")
    vline(im, 27, 6, 28, "wd1")
    for sy in (12, 20):
        hline(im, 5, 26, sy, "wd3")
        hline(im, 5, 26, sy + 1, "wd1")
    fill_rect(im, 4, 27, 24, 2, "wd2")
    hline(im, 4, 27, 27, "wd3")
    fill_rect(im, 8, 29, 16, 1, "sh_hard")

    # Top Shelf (y=6..11): Colorful varied books
    books_top = [
        (5, 2, 6, "br2", "br3"),
        (7, 2, 5, "rf2", "rf4"),
        (9, 2, 6, "am1", "am2"),
        (11, 2, 5, "gr2", "gr4"),
        (13, 2, 6, "co3", "co4"),
        (15, 2, 5, "pk1", "pk2"),
        (17, 2, 6, "wa2", "wa3"),
        (19, 2, 5, "br1", "br3"),
        (21, 2, 6, "rf1", "rf3"),
        (24, 2, 5, "am2", "am3"),
    ]
    for bx, bw, bh, body, hi in books_top:
        by0 = 12 - bh
        fill_rect(im, bx, by0, bw, bh, body)
        vline(im, bx, by0, 11, hi)
        blend_px(im, bx, by0 + 2, "co4")

    # Middle Shelf (y=14..19): Analog cassettes left + Classic Pokeball on stand right
    for cx, col in ((5, "sl3"), (8, "cy1"), (11, "sl2"), (14, "am1")):
        fill_rect(im, cx, 15, 2, 5, col)
        blend_px(im, cx, 16, "co4")
        blend_px(im, cx + 1, 18, "ink")

    # Classic Pokeball on sleek pedestal (x=20..24, y=14..19)
    hline(im, 20, 24, 19, "sl3")
    hline(im, 21, 23, 18, "sl1")
    # Rounded 5x5 Pokeball silhouette (corners cropped to dark backing!)
    hline(im, 21, 23, 14, "pk2")
    blend_px(im, 21, 14, "pk3")  # glossy red top highlight
    hline(im, 20, 24, 15, "pk1")
    blend_px(im, 21, 15, "pk2")
    hline(im, 20, 24, 16, "ink")
    blend_px(im, 22, 16, "co4")  # bright center button
    hline(im, 20, 24, 17, "co4")
    blend_px(im, 24, 17, "co3")
    hline(im, 21, 23, 18, "co3")

    # Bottom Shelf (y=22..26): Thick binders & horizontal book stack
    for bx, bw, body, hi in ((5, 3, "wa1", "wa3"), (8, 2, "br2", "br4"), (10, 3, "gr1", "gr3"), (13, 2, "sl3", "sl4")):
        fill_rect(im, bx, 22, bw, 5, body)
        vline(im, bx, 22, 26, hi)
        blend_px(im, bx + 1, 24, "am2")
    fill_rect(im, 17, 25, 9, 2, "br2")
    hline(im, 17, 25, 25, "br3")
    fill_rect(im, 18, 23, 7, 2, "rf2")
    hline(im, 18, 24, 23, "rf4")

    # Small stack of books resting on top of bookcase
    fill_rect(im, 6, 1, 9, 3, "ink_warm")
    fill_rect(im, 7, 2, 7, 1, "rf3")
    fill_rect(im, 8, 0, 6, 2, "ink_warm")
    fill_rect(im, 9, 1, 4, 1, "am2")
    return im


def make_rug_cyber() -> Image.Image:
    """
    4x3 tiles (64x48 native, walkable): Cozy woven burgundy & indigo cyber-geometric rug
    with subtle loom texture, central medallion & hand-pixeled side fringes.
    """
    im = new_px(64, 48)

    hline(im, 4, 59, 45, "sh_soft")
    hline(im, 4, 59, 44, "sh_hard")

    # Woven fringe tassels along left and right edges
    for y in range(4, 44, 2):
        hline(im, 1, 3, y, "co3")
        blend_px(im, 1, y, "co4")
        hline(im, 60, 62, y, "co3")
        blend_px(im, 62, y, "co2")
        blend_px(im, 2, y + 1, "sh_soft")
        blend_px(im, 61, y + 1, "sh_soft")

    # Outer burgundy hem
    fill_rect(im, 4, 3, 56, 41, "br0")
    box_outline(im, 4, 3, 56, 41, "ink_warm")
    fill_rect(im, 5, 4, 54, 39, "br1")
    hline(im, 5, 58, 4, "br2")

    # Woven gold/amber geometric border
    box_outline(im, 7, 6, 50, 35, "br2")
    for x in range(8, 56, 4):
        blend_px(im, x, 6, "am1")
        blend_px(im, x + 1, 6, "am2")
        blend_px(im, x, 40, "am1")
        blend_px(im, x + 1, 40, "am2")
    for y in range(7, 40, 4):
        blend_px(im, 7, y, "am1")
        blend_px(im, 7, y + 1, "am2")
        blend_px(im, 56, y, "am1")
        blend_px(im, 56, y + 1, "am2")

    # Inner nocturnal-indigo woven field
    fill_rect(im, 9, 8, 46, 31, "wa0")
    for y in range(8, 39):
        for x in range(9, 55):
            hv = hash2(x, y, 209) % 11
            if y % 2 == 0 and hv < 4:
                blend_px(im, x, y, "sl1")
            elif hv == 0:
                blend_px(im, x, y, "wa1")

    # Subtle cyber-geometric corner brackets
    for cx, cy, sx, sy in ((11, 10, 1, 1), (52, 10, -1, 1), (11, 36, 1, -1), (52, 36, -1, -1)):
        for d in range(5):
            blend_px(im, cx + sx * d, cy, "rf2")
            blend_px(im, cx, cy + sy * d, "rf2")
        blend_px(im, cx + sx * 2, cy + sy * 2, "cy0")
        blend_px(im, cx + sx * 3, cy + sy * 3, "br2")

    # Central stepped diamond medallion
    cx, cy = 32, 23
    for dy in range(-9, 10):
        for dx in range(-13, 14):
            md = abs(dx) / 13.0 + abs(dy) / 9.0
            if 0.86 <= md <= 1.02:
                blend_px(im, cx + dx, cy + dy, "br2")
            elif 0.56 <= md <= 0.68:
                blend_px(im, cx + dx, cy + dy, "rf2")
            elif md < 0.30:
                blend_px(im, cx + dx, cy + dy, "pk0")
    blend_px(im, cx, cy, "am2")
    for ox, oy in ((-1, 0), (1, 0), (0, -1), (0, 1)):
        blend_px(im, cx + ox, cy + oy, "br3")
    for ox, oy in ((-6, 0), (6, 0), (0, -4), (0, 4)):
        blend_px(im, cx + ox, cy + oy, "cy0")

    return im


def make_potted_plant() -> Image.Image:
    """
    1x2 tiles (16x32 native, overhead_rows=1): Warm glazed terracotta ceramic pot
    holding a lush, cascading indoor fern with distinct arching leafy fronds!
    """
    im = new_px(16, 32)

    # Oval ground shadow
    fill_rect(im, 3, 28, 10, 3, "sh_hard")
    fill_rect(im, 2, 29, 12, 1, "sh_soft")

    # --- Tapered Terracotta Ceramic Pot (y=19..29) ---
    fill_rect(im, 3, 19, 10, 4, "ink_warm")
    fill_rect(im, 4, 20, 8, 2, "br3")
    hline(im, 4, 7, 20, "br4")
    hline(im, 9, 11, 21, "br1")
    hline(im, 5, 10, 19, "wd0")
    fill_rect(im, 4, 23, 8, 7, "ink_warm")
    fill_rect(im, 5, 23, 6, 6, "br2")
    vline(im, 5, 23, 27, "br3")
    vline(im, 6, 23, 26, "br4")
    vline(im, 10, 23, 28, "br1")
    hline(im, 5, 10, 28, "br0")
    hline(im, 5, 10, 24, "rf1")
    hline(im, 5, 7, 24, "rf3")
    blend_px(im, 4, 29, "sh_hard")
    blend_px(im, 11, 29, "sh_hard")

    # --- Lush Cascading Indoor Fern Fronds (hand-sculpted arching leaves!) ---
    # Each leaf is drawn as a curved arching frond radiating from pot center (8, 18)
    frond_paths = [
        # (points list [(x, y, hi_col, mid_col), ...])
        # Drooping far-left frond
        [(7, 17, "gr2", "gr1"), (5, 16, "gr3", "gr2"), (3, 16, "gr3", "gr2"), (2, 17, "gr4", "gr2"), (1, 18, "gr3", "gr1")],
        # Drooping far-right frond
        [(9, 17, "gr2", "gr1"), (11, 16, "gr2", "gr1"), (13, 16, "gr3", "gr1"), (14, 17, "gr2", "gr0"), (14, 18, "gr2", "gr0")],
        # Mid-left arching frond
        [(7, 16, "gr2", "gr1"), (5, 14, "gr3", "gr2"), (3, 12, "gr4", "gr3"), (2, 12, "gr4", "gr2"), (1, 13, "gr3", "gr2")],
        # Mid-right arching frond
        [(9, 16, "gr2", "gr1"), (11, 14, "gr3", "gr2"), (13, 12, "gr3", "gr2"), (14, 13, "gr2", "gr1")],
        # Upper-left tall fern plume
        [(7, 14, "gr2", "gr1"), (6, 11, "gr3", "gr2"), (5, 9, "gr4", "gr3"), (4, 8, "gr4", "gr3"), (3, 9, "gr3", "gr2")],
        # Upper-right tall fern plume
        [(9, 14, "gr2", "gr1"), (10, 11, "gr3", "gr2"), (11, 9, "gr3", "gr2"), (12, 8, "gr4", "gr2"), (13, 9, "gr2", "gr1")],
        # Central rising crown frond
        [(8, 16, "gr1", "gr0"), (8, 13, "gr2", "gr1"), (8, 10, "gr3", "gr2"), (7, 7, "gr4", "gr3"), (8, 5, "gr4", "gr3"), (9, 6, "gr3", "gr2")],
    ]

    # 1) Selective dark foliage outline pass (ink_leaf) around all frond pixels
    leaf_mask = set()
    for path in frond_paths:
        for px, py, _, _ in path:
            for dy in (-1, 0, 1):
                for dx in (-1, 0, 1):
                    if abs(dx) + abs(dy) <= 1:
                        leaf_mask.add((px + dx, py + dy))
    for lx, ly in leaf_mask:
        for oy in (-1, 0, 1):
            for ox in (-1, 0, 1):
                if abs(ox) + abs(oy) <= 1 and (lx + ox, ly + oy) not in leaf_mask:
                    blend_px(im, lx + ox, ly + oy, "ink_leaf")

    # 2) Base foliage fill (gr0/gr1)
    for lx, ly in leaf_mask:
        blend_px(im, lx, ly, "gr1" if ly < 14 else "gr0")

    # 3) Sculpted leaf spines & sunlit top-left highlights!
    for path in frond_paths:
        for px, py, hi, mid in path:
            blend_px(im, px, py + 1, mid)
            blend_px(im, px, py, hi)
            blend_px(im, px - 1, py, mid)

    # Extra crisp drooping frond over terracotta rim for 3D overlap
    blend_px(im, 6, 19, "gr2")
    blend_px(im, 6, 20, "gr3")
    blend_px(im, 10, 19, "gr1")
    blend_px(im, 10, 20, "gr2")
    return im


def make_nightstand_lamp() -> Image.Image:
    """
    1x2 tiles (16x32 native): Oak bedside nightstand with warm glowing amber lamp
    + soft dithered pixel light halo.
    """
    im = new_px(16, 32)
    fill_rect(im, 2, 28, 12, 3, "sh_hard")

    # Oak Nightstand (x=2..13, y=16..29)
    fill_rect(im, 2, 16, 12, 14, "ink_warm")
    fill_rect(im, 3, 17, 10, 2, "wd3")
    hline(im, 3, 12, 17, "wd4")
    hline(im, 5, 10, 17, "am2")
    hline(im, 3, 12, 19, "wd0")

    fill_rect(im, 3, 20, 10, 4, "wd2")
    hline(im, 3, 12, 20, "wd3")
    hline(im, 3, 12, 23, "wd0")
    hline(im, 7, 8, 21, "am2")

    fill_rect(im, 4, 24, 8, 4, "wd0")
    vline(im, 3, 24, 28, "wd2")
    vline(im, 12, 24, 28, "wd1")
    hline(im, 3, 12, 28, "wd2")
    fill_rect(im, 5, 26, 6, 2, "rf2")
    hline(im, 5, 10, 26, "co4")
    fill_rect(im, 5, 29, 6, 1, "sh_hard")

    # Warm Amber Bedside Lamp (x=3..12, y=5..17)
    fill_rect(im, 5, 14, 6, 3, "ink")
    fill_rect(im, 6, 15, 4, 1, "sl3")
    fill_rect(im, 7, 12, 2, 3, "sl4")
    fill_rect(im, 4, 5, 8, 2, "ink_warm")
    fill_rect(im, 3, 7, 10, 6, "ink_warm")
    fill_rect(im, 5, 6, 6, 2, "am1")
    fill_rect(im, 4, 8, 8, 4, "am2")
    fill_rect(im, 5, 9, 6, 3, "am3")
    hline(im, 5, 10, 6, "am2")
    vline(im, 4, 8, 11, "am2")
    vline(im, 11, 8, 11, "am1")
    hline(im, 4, 11, 12, "am3")

    draw_pixel_glow(im, 8, 10, 7, "am_glow")
    return im


def make_wall_poster() -> Image.Image:
    """
    2x1 tiles (32x16 native): Framed cyberpunk Paldea/circuit art poster for north wall.
    Positioned cleanly at y=6..15 so it sits below the cutaway cap & crown molding!
    """
    im = new_px(32, 16)
    # Subtle drop shadow cast onto wall below & right
    hline(im, 3, 30, 15, "sh_hard")
    vline(im, 30, 7, 15, "sh_soft")

    # Sleek dark steel frame (x=2..29, y=6..14 -> 28x9)
    fill_rect(im, 2, 6, 28, 9, "ink")
    box_outline(im, 3, 7, 26, 7, "sl2")
    hline(im, 3, 28, 7, "sl4")
    vline(im, 3, 7, 13, "sl3")

    # Poster graphic inside (x=4..27, y=8..12 -> 24x5)
    fill_rect(im, 4, 8, 24, 5, "wa0")
    # Warm amber moon/sun orb on upper left
    fill_rect(im, 6, 8, 3, 3, "am2")
    blend_px(im, 7, 8, "am3")
    # Stylized Paldea coastal peak silhouette
    for x in range(10, 19):
        peak_y = 8 + abs(x - 14) // 2
        vline(im, x, peak_y, 12, "rf1")
        blend_px(im, x, peak_y, "rf3")
    # Glowing cyan circuit traces across right
    hline(im, 19, 25, 9, "cy1")
    blend_px(im, 25, 9, "cy3")
    vline(im, 22, 9, 11, "cy2")
    hline(im, 22, 26, 11, "cy1")
    blend_px(im, 26, 11, "cy3")
    # Horizon coral-pink neon accent line
    hline(im, 5, 19, 12, "pk2")
    blend_px(im, 14, 12, "pk3")
    return im


def make_wall_clock() -> Image.Image:
    """
    1x1 tile (16x16 native): Illuminated analog-cyberpunk round wall clock.
    Centered at (8, 10) so it hangs cleanly below the north wall cutaway cap & crown trim!
    """
    im = new_px(16, 16)
    cx, cy = 8, 10

    # Soft drop shadow below bezel
    for dx in range(-3, 4):
        blend_px(im, cx + dx, 15, "sh_hard")

    # Round steel bezel (radius 4.5 -> y=6..14)
    for dy in range(-4, 5):
        for dx in range(-4, 5):
            d2 = dx * dx + dy * dy
            if d2 <= 20:
                blend_px(im, cx + dx, cy + dy, "ink")
            if d2 <= 13:
                blend_px(im, cx + dx, cy + dy, "sl3" if (dx + dy < 0) else "sl1")
            if d2 <= 8:
                blend_px(im, cx + dx, cy + dy, "wa0")

    # Luminous cyan dial markers (12, 3, 6, 9)
    blend_px(im, cx, cy - 2, "cy2")
    blend_px(im, cx + 2, cy, "cy2")
    blend_px(im, cx, cy + 2, "cy1")
    blend_px(im, cx - 2, cy, "cy2")

    # Crisp clock hands (~10:10) & warm amber center pin
    blend_px(im, cx - 1, cy - 1, "cy3")
    blend_px(im, cx + 1, cy - 1, "cy3")
    blend_px(im, cx + 2, cy - 1, "cy2")
    blend_px(im, cx, cy, "am3")

    # Subtle dial glow
    draw_pixel_glow(im, cx, cy, 4, "cy_glow")
    return im


def make_crates_home() -> Image.Image:
    """1x1 tile (16x16 native): Stacked home moving crate & taped cardboard parcel with shadow."""
    im = new_px(16, 16)
    # Ground shadow
    fill_rect(im, 1, 13, 14, 3, "sh_hard")

    # Lower oak storage crate (x=1..14, y=6..14)
    fill_rect(im, 1, 6, 14, 9, "ink_warm")
    fill_rect(im, 2, 7, 12, 7, "wd2")
    hline(im, 2, 13, 7, "wd4")
    hline(im, 2, 13, 13, "wd0")
    box_outline(im, 3, 8, 10, 5, "wd1")
    hline(im, 4, 11, 10, "wd3")
    # Small cyan inventory barcode sticker
    fill_rect(im, 10, 9, 2, 2, "cy2")

    # Smaller taped cardboard parcel stacked slightly offset on top (x=3..12, y=1..7)
    hline(im, 3, 12, 7, "sh_hard")  # shadow cast onto lower crate
    fill_rect(im, 3, 1, 10, 6, "ink_warm")
    fill_rect(im, 4, 2, 8, 4, "wd3")
    hline(im, 4, 11, 2, "wd4")
    hline(im, 4, 11, 5, "wd1")
    # Packing tape stripe & fragile coral dot
    vline(im, 7, 2, 5, "co4")
    vline(im, 8, 2, 4, "co3")
    blend_px(im, 5, 4, "br3")
    return im


def make_toolbox() -> Image.Image:
    """1x1 tile (16x16 native): Red-rust & brushed-steel analog hacker toolbox with shadow."""
    im = new_px(16, 16)
    # Ground shadow
    fill_rect(im, 2, 13, 12, 3, "sh_hard")

    # Top curved steel carry handle (x=6..9, y=3..5)
    hline(im, 6, 9, 3, "ink")
    hline(im, 6, 9, 4, "sl4")
    blend_px(im, 5, 4, "ink")
    blend_px(im, 10, 4, "ink")
    blend_px(im, 5, 5, "sl2")
    blend_px(im, 10, 5, "sl2")

    # Gabled/beveled red-rust steel chest (x=2..13, y=5..14)
    fill_rect(im, 3, 5, 10, 3, "ink_warm")
    fill_rect(im, 2, 7, 12, 7, "ink_warm")
    # Sloped top lid
    fill_rect(im, 4, 6, 8, 2, "br3")
    hline(im, 4, 11, 6, "br4")
    # Main body below lid crease
    fill_rect(im, 3, 8, 10, 5, "br2")
    hline(im, 3, 12, 8, "br0")  # lid hinge crease
    vline(im, 3, 9, 12, "br3")
    vline(im, 12, 9, 12, "br1")
    hline(im, 3, 12, 12, "br1")

    # Dual brushed-steel snap latches & tiny cyan diagnostic tag
    fill_rect(im, 5, 8, 2, 2, "sl4")
    blend_px(im, 5, 8, "sl5")
    fill_rect(im, 9, 8, 2, 2, "sl4")
    blend_px(im, 9, 8, "sl5")
    blend_px(im, 7, 10, "cy2")
    return im


def make_exit_mat() -> Image.Image:
    """2x1 tiles (32x16 native, walkable): Woven dark-slate exit doormat with subtle cyan chevron."""
    im = new_px(32, 16)
    # Soft floor contact shadow
    hline(im, 2, 29, 14, "sh_hard")
    hline(im, 3, 28, 15, "sh_soft")

    # Dark woven mat body (x=2..29, y=3..13)
    fill_rect(im, 2, 3, 28, 11, "ink")
    fill_rect(im, 3, 4, 26, 9, "sl1")
    # Woven horizontal ribbed texture
    for y in (5, 7, 9, 11):
        hline(im, 4, 27, y, "sl2")
        for x in range(4, 28, 3):
            blend_px(im, x, y, "sl0")
    # Warm stitched inner border
    box_outline(im, 4, 5, 24, 7, "wd2")
    hline(im, 4, 27, 5, "wd3")

    # Subtle glowing cyan threshold bars & downward exit chevron in center!
    hline(im, 7, 11, 8, "cy0")
    hline(im, 20, 24, 8, "cy0")
    blend_px(im, 9, 8, "cy1")
    blend_px(im, 22, 8, "cy1")
    # Center exit chevron pointing south
    for dx, dy in ((-2, 7), (-1, 8), (0, 9), (1, 8), (2, 7)):
        blend_px(im, 15 + dx, dy, "cy2")
        blend_px(im, 16 + dx, dy, "cy2")
    blend_px(im, 15, 9, "cy3")
    blend_px(im, 16, 9, "cy3")
    return im


# =============================================================================
# TILESET BUILDER (ts_id=39 -> PC2089_InteriorHome_v2.png)
# =============================================================================
def build_interior_home_tileset(out_ts_dir: str, ts_id: int = 39):
    ts = PixelTileset(ts_id, "Paldea 2089 Interior Home (16x16)", "PC2089_InteriorHome_v2")

    # Row 0 (h=1, 8 cols): Warm oak plank floors + perimeter AO floor shadows
    for i in range(4):
        ts.add(f"plank_{i}", make_plank_tile(i), passable="walk")
    for k in ("n", "w", "nw", "e"):
        ts.add(f"ao_{k}", make_ao_tile(k), passable="walk")

    # Row 1 (h=1, 8 cols): Void, side/bottom wall caps, and 1x1 props
    ts.add("void_tile", make_void_tile(), passable="solid")
    ts.add("wall_side_l", make_wall_side_l(), passable="solid")
    ts.add("wall_side_r", make_wall_side_r(), passable="solid")
    ts.add("wall_bot_cap", make_wall_bot_cap(), passable="solid")
    ts.add("chair_desk", make_chair_desk(), passable="solid")
    ts.add("wall_clock", make_wall_clock(), passable="solid")
    ts.add("crates_home", make_crates_home(), passable="solid")
    ts.add("toolbox", make_toolbox(), passable="solid")

    # Row 2..3 (h=2, 8 cols): 2-tile-tall domestic cyberpunk walls, windows & tall potted plant
    ts.add("wall_left", make_wall_left(), passable="solid")
    ts.add("wall_mid", make_wall_mid(), passable="solid")
    ts.add("wall_right", make_wall_right(), passable="solid")
    ts.add("wall_win_cy", make_wall_window("cy"), passable="solid")
    ts.add("wall_win_am", make_wall_window("am"), passable="solid")
    ts.add("potted_plant", make_potted_plant(), passable="solid", overhead_rows=1)

    # Row 4..5 (h=2, 8 cols): Floor window light beams, wardrobe & bookshelf
    ts.add("light_beam_cy", make_light_beam("cy"), passable="walk")
    ts.add("light_beam_am", make_light_beam("am"), passable="walk")
    ts.add("wardrobe", make_wardrobe(), passable="solid")
    ts.add("bookshelf", make_bookshelf(), passable="solid")

    # Row 6..7 (h=2, 8 cols): Hacker desk, nightstand lamp, wall poster & exit mat
    ts.add("desk_hacker", make_desk_hacker(), passable="solid")
    ts.add("nightstand_lamp", make_nightstand_lamp(), passable="solid")
    ts.add("wall_poster", make_wall_poster(), passable="solid")
    ts.add("exit_mat", make_exit_mat(), passable="walk")

    # Row 8..10 (h=3, 6 cols): Ari's bed & woven cyber rug
    ts.add("bed_ari", make_bed_ari(), passable="solid")
    ts.add("rug_cyber", make_rug_cyber(), passable="walk")

    meta, native = ts.save(out_ts_dir)
    return meta, native


if __name__ == "__main__":
    out_dir = "/home/antigravity/pokemon-protocolo-cero/LA BASE DE SKY/Graphics/Tilesets"
    meta, _ = build_interior_home_tileset(out_dir)
    print(
        f"Built {meta['tileset_name']}.png "
        f"({len(meta['assets'])} native 16x16 assets, height={meta['height_tiles']} tiles)"
    )
