#!/usr/bin/env python3
"""
Hand-pixeled native 16x16 (scaled 2x NEAREST -> 32x32) Exterior Tileset for Cabo Remache
Built to @MicalOwO (Pokemon Corona) craft standard:
  - 13-piece raised stone plaza/sidewalk curbs with cast shadows (zero sharp cuts!)
  - Organic nocturnal grass & wild tall grass blending into cobble
  - Coastal stone seawall with iron bollards, animated-style pixel foam & midnight sea
  - Overlapping lush nocturnal pine clusters, trimmed hedges, low harbor walls
  - 3 cohesive hand-pixeled buildings (Casa de Ari, Taller de Sora, Clinica del Muelle)
  - Streetlamps with dithered ground light pools, crates, barrels, benches, kiosk & bikes
"""

import json
import os
from PIL import Image
from palette import (
    PAL, c, new_px, scale_2x, blend_px, fill_rect, hline, vline, box_outline,
    hash2, draw_pixel_glow, draw_bricks, draw_corrugated_roof, draw_window
)


class PixelTileset:
    """Packs native 16x16-per-tile sprites into an 8-column RMXP tileset (128px native -> 256px 2x)."""
    def __init__(self, ts_id: int, name: str, filename: str):
        self.ts_id = ts_id
        self.name = name
        self.filename = filename
        self.cx = 0
        self.cy = 0
        self.row_h = 0
        self.items = []
        self.meta = {}

    def add(self, key: str, im16: Image.Image, passable="solid", overhead_rows=0, terrain_tag=0, door_dx=None):
        assert im16.width % 16 == 0 and im16.height % 16 == 0, f"{key}: {im16.size} not multiple of 16"
        tw, th = im16.width // 16, im16.height // 16
        assert 1 <= tw <= 8
        if self.cx + tw > 8:
            self.cx = 0
            self.cy += self.row_h
            self.row_h = 0
        tx, ty = self.cx, self.cy
        self.cx += tw
        self.row_h = max(self.row_h, th)
        self.items.append((tx, ty, im16))
        self.meta[key] = {
            "tx": tx, "ty": ty, "tw": tw, "th": th,
            "base_tid": 384 + ty * 8 + tx,
            "passable": passable,
            "overhead_rows": overhead_rows,
            "terrain_tag": terrain_tag,
            "door_dx": door_dx,
        }

    def save(self, out_ts_dir: str):
        total_h_tiles = self.cy + self.row_h + 1
        native = new_px(128, total_h_tiles * 16)
        for tx, ty, im16 in self.items:
            native.alpha_composite(im16, (tx * 16, ty * 16))
        scaled = scale_2x(native)
        path = os.path.join(out_ts_dir, self.filename + ".png")
        scaled.save(path)
        return {
            "id": self.ts_id, "name": self.name, "tileset_name": self.filename,
            "height_tiles": total_h_tiles, "assets": self.meta,
        }, native


# =============================================================================
# 1. COBBLE, WET ASPHALT & 13-PIECE RAISED STONE SIDEWALK CURBS
# =============================================================================
def make_cobble_tile(variant: int = 0) -> Image.Image:
    """Rich weathered blue-slate cobblestone (16x16 native) with subtle stone variation."""
    im = new_px(16, 16, "sl1")
    # 4 staggered stone courses (4px tall each)
    courses = [(0, 4, 0), (4, 4, 4), (8, 4, 2), (12, 4, 6)]
    for y0, bh, off in courses:
        x = -off
        while x < 16:
            sw = 7 if (hash2(x, y0, variant + 11) % 3) else 5
            x0, x1 = max(0, x), min(15, x + sw - 1)
            if x1 >= x0:
                hv = hash2(x, y0, variant + 3) % 10
                body = "sl2" if hv > 2 else "sl1"
                hi = "sl3" if hv > 5 else "sl2"
                fill_rect(im, x0, y0, x1 - x0 + 1, bh - 1, body)
                hline(im, x0, x1, y0, hi)
                if x >= 0:
                    vline(im, x0, y0, y0 + bh - 2, "sl0")
            x += sw + 1
        hline(im, 0, 15, y0 + bh - 1, "sl0")

    if variant == 1:
        # Small iron street drain grate!
        fill_rect(im, 4, 4, 8, 8, "ink")
        fill_rect(im, 5, 5, 6, 6, "sl0")
        for gx in (6, 8, 10):
            vline(im, gx, 5, 10, "sl3")
        hline(im, 5, 10, 5, "sl4")
    elif variant == 2:
        # Subtle rain puddle catching faint cyan city glint
        fill_rect(im, 3, 6, 9, 5, "wa1")
        fill_rect(im, 5, 7, 5, 3, "wa2")
        hline(im, 6, 8, 7, "cy1")
        blend_px(im, 7, 8, "cy2")
    elif variant == 3:
        # Faint moss/pebble crack between cobbles
        blend_px(im, 3, 3, "gr2")
        blend_px(im, 4, 3, "gr3")
        blend_px(im, 11, 11, "gr2")
        blend_px(im, 12, 11, "gr1")
    return im


def make_asphalt_tile(variant: int = 0) -> Image.Image:
    """Rain-slicked dark asphalt road (16x16) with subtle grit, lane dashes or sewer cover."""
    im = new_px(16, 16, "sl0")
    for y in range(16):
        for x in range(16):
            hv = hash2(x, y, variant + 51) % 23
            if hv == 0:
                blend_px(im, x, y, "sl1")
            elif hv == 1:
                blend_px(im, x, y, "ink")
    if variant == 1:
        # Horizontal dashed road marking (weathered)
        fill_rect(im, 3, 7, 10, 2, "sl4")
        hline(im, 4, 11, 7, "sl5")
    elif variant == 2:
        # Vertical dashed road marking
        fill_rect(im, 7, 3, 2, 10, "sl4")
        vline(im, 7, 4, 11, "sl5")
    elif variant == 3:
        # Wet cyan-amber reflection streak
        hline(im, 3, 10, 5, "wa1")
        hline(im, 5, 9, 6, "cy0")
        blend_px(im, 7, 6, "cy1")
    return im


def make_curb_overlay(edges: str) -> Image.Image:
    """
    Transparent 16x16 raised stone curb edge overlay placed on z=1 over cobble/asphalt!
    edges contains any subset of 'N','S','E','W' (outer edges) or 'ne','nw','se','sw' (inner corners).
    Gives every sidewalk & plaza genuine @MicalOwO beveled stone lips + cast drop shadow!
    """
    im = new_px(16, 16)
    if "N" in edges:
        hline(im, 0, 15, 0, "ink")
        hline(im, 0, 15, 1, "sl5")
        hline(im, 0, 15, 2, "sl4")
        hline(im, 0, 15, 3, "sl2")
        for x in (4, 12):
            vline(im, x, 1, 2, "sl1")
    if "S" in edges:
        hline(im, 0, 15, 11, "sl4")
        hline(im, 0, 15, 12, "sl3")
        hline(im, 0, 15, 13, "sl1")
        hline(im, 0, 15, 14, "ink")
        hline(im, 0, 15, 15, "sh_hard")
        for x in (4, 12):
            vline(im, x, 11, 13, "sl0")
    if "W" in edges:
        vline(im, 0, 0, 15, "ink")
        vline(im, 1, 0, 15, "sl4")
        vline(im, 2, 0, 15, "sl3")
        for y in (4, 12):
            hline(im, 1, 2, y, "sl1")
    if "E" in edges:
        vline(im, 13, 0, 15, "sl3")
        vline(im, 14, 0, 15, "sl1")
        vline(im, 15, 0, 15, "ink")
        for y in (4, 12):
            hline(im, 13, 14, y, "sl0")
    # Inner corner notches
    if edges == "in_nw":
        fill_rect(im, 0, 0, 3, 3, "sl4")
        blend_px(im, 0, 0, "ink")
        blend_px(im, 2, 2, "sl2")
    elif edges == "in_ne":
        fill_rect(im, 13, 0, 3, 3, "sl3")
        blend_px(im, 15, 0, "ink")
        blend_px(im, 13, 2, "sl1")
    elif edges == "in_sw":
        fill_rect(im, 0, 12, 3, 3, "sl3")
        blend_px(im, 0, 14, "ink")
        blend_px(im, 0, 15, "sh_hard")
    elif edges == "in_se":
        fill_rect(im, 13, 12, 3, 3, "sl2")
        blend_px(im, 15, 14, "ink")
        blend_px(im, 15, 15, "sh_hard")
    return im


# =============================================================================
# 2. NOCTURNAL COASTAL GRASS, ORGANIC EDGES & WILD TALL GRASS
# =============================================================================
def make_grass_tile(variant: int = 0) -> Image.Image:
    im = new_px(16, 16, "gr1")
    for y in range(16):
        for x in range(16):
            hv = hash2(x, y, variant + 101) % 16
            if hv == 0:
                blend_px(im, x, y, "gr0")
            elif hv in (1, 2):
                blend_px(im, x, y, "gr2")
    # Small organic grass tufts
    tufts = [(3, 4), (11, 9)] if variant % 2 == 0 else [(2, 11), (10, 3)]
    for tx, ty in tufts:
        blend_px(im, tx, ty, "gr3")
        blend_px(im, tx + 1, ty + 1, "gr2")
        blend_px(im, tx + 2, ty, "gr3")
        blend_px(im, tx + 1, ty + 2, "gr0")
    if variant == 2:
        # Tiny bioluminescent coastal wildflowers (subtle coral & cyan buds)
        for fx, fy, col in ((4, 5, "pk2"), (5, 4, "pk3"), (11, 11, "cy2"), (12, 10, "cy3")):
            blend_px(im, fx, fy, col)
            blend_px(im, fx, fy + 1, "gr0")
    elif variant == 3:
        # Small coastal pebbles in grass
        fill_rect(im, 5, 10, 2, 2, "sl3")
        blend_px(im, 5, 10, "sl4")
        blend_px(im, 6, 11, "sl1")
        blend_px(im, 11, 4, "sl2")
    return im


def make_tall_grass_tile() -> Image.Image:
    """Lush overlapping Pokemon wild-encounter tall grass (16x16, terrain_tag=2)."""
    im = make_grass_tile(0)
    # 3 dense layered rows of curved grass blades with deep base shadow & bright tips
    for row_y in (4, 9, 14):
        for bx in range(1, 15, 3):
            ox = 1 if row_y == 9 else 0
            x = (bx + ox) % 14 + 1
            blend_px(im, x, row_y, "ink_leaf")
            blend_px(im, x - 1, row_y - 1, "gr2")
            blend_px(im, x, row_y - 1, "gr1")
            blend_px(im, x + 1, row_y - 1, "gr2")
            blend_px(im, x - 1, row_y - 2, "gr3")
            blend_px(im, x + 1, row_y - 2, "gr4")
            blend_px(im, x, row_y - 3, "gr3")
    return im


def make_grass_edge_overlay(side: str) -> Image.Image:
    """Organic stepped pixel grass lip overhanging stone/cobble (z=1)."""
    im = new_px(16, 16)
    teeth = [3, 2, 4, 3, 2, 3, 4, 2, 3, 4, 3, 2, 3, 4, 2, 3]
    if side == "N":
        for x, d in enumerate(teeth):
            for y in range(d):
                blend_px(im, x, y, "gr2" if y < d - 1 else "gr3")
            blend_px(im, x, d, "ink_leaf")
            blend_px(im, x, d + 1, "sh_soft")
    elif side == "S":
        for x, d in enumerate(teeth):
            for y in range(16 - d, 16):
                blend_px(im, x, y, "gr2" if y > 16 - d else "gr3")
            blend_px(im, x, 15 - d, "ink_leaf")
    elif side == "W":
        for y, d in enumerate(teeth):
            for x in range(d):
                blend_px(im, x, y, "gr2" if x < d - 1 else "gr3")
            blend_px(im, d, y, "ink_leaf")
    elif side == "E":
        for y, d in enumerate(teeth):
            for x in range(16 - d, 16):
                blend_px(im, x, y, "gr2" if x > 16 - d else "gr3")
            blend_px(im, 15 - d, y, "ink_leaf")
    return im


# =============================================================================
# 3. HARBOR QUAY, STONE SEAWALL & MIDNIGHT SEA WITH FOAM + WATER REFLECTIONS
# =============================================================================
def make_sea_tile(variant: int = 0) -> Image.Image:
    im = new_px(16, 16, "wa0")
    for y in range(0, 16, 4):
        ox = (y // 4 * 5 + variant * 4) % 12
        hline(im, ox, min(15, ox + 5), y + 1, "wa1")
        hline(im, ox + 1, min(15, ox + 3), y + 1, "wa2")
    if variant == 1:
        # Subtle cyan lantern shimmer on dark water
        hline(im, 5, 9, 4, "cy0")
        hline(im, 6, 8, 5, "cy1")
        hline(im, 6, 9, 9, "cy0")
        blend_px(im, 7, 10, "cy1")
    elif variant == 2:
        # Warm amber harbour shimmer
        hline(im, 5, 9, 4, "am0")
        hline(im, 6, 8, 5, "am1")
        hline(im, 6, 9, 9, "am0")
    return im


def make_seawall_strip() -> Image.Image:
    """1x3 tiles (16x48 native): stone quay coping -> weathered stone seawall -> foaming sea edge!"""
    im = new_px(16, 48, "wa0")
    # Tile 0 (y=0..15): Quay stone edge + iron mooring bollard space
    fill_rect(im, 0, 0, 16, 10, "sl3")
    hline(im, 0, 15, 0, "sl4")
    hline(im, 0, 15, 8, "sl4")
    hline(im, 0, 15, 9, "sl1")
    hline(im, 0, 15, 10, "ink")
    for x in (0, 8):
        vline(im, x, 0, 9, "sl1")
    # Upper seawall masonry (y=11..34)
    draw_bricks(im, 0, 11, 16, 24, ramp=("sl0", "sl1", "sl2", "sl3"), seed=77)
    # Dark wet waterline moss & algae (y=32..36)
    fill_rect(im, 0, 32, 16, 4, "gr0")
    for x in range(0, 16, 3):
        blend_px(im, x, 31, "gr1")
        blend_px(im, x + 1, 33, "gr2")
    hline(im, 0, 15, 35, "ink")
    # Water + crisp pixel foam crest (y=36..47)
    fill_rect(im, 0, 36, 16, 12, "wa0")
    for x in range(16):
        fy = 36 + (1 if (x % 5 in (1, 2)) else 0)
        blend_px(im, x, fy, "wa4")
        blend_px(im, x, fy + 1, "wa3")
        blend_px(im, x, fy + 2, "wa1")
    hline(im, 2, 7, 43, "wa2")
    hline(im, 10, 14, 45, "wa1")
    return im


def make_harbor_stairs() -> Image.Image:
    """2x3 tiles (32x48 native): stone coastal stairs descending to the pier with iron handrails."""
    im = new_px(32, 48)
    fill_rect(im, 3, 0, 26, 48, "sl2")
    for y in range(0, 48, 4):
        hline(im, 4, 27, y, "sl4")
        hline(im, 4, 27, y + 1, "sl3")
        hline(im, 4, 27, y + 2, "sl1")
        hline(im, 4, 27, y + 3, "ink")
        # Subtle cyan LED step marker in center
        hline(im, 13, 18, y + 1, "cy1")
    # Stone parapets & dark iron rails on both sides
    for sx in (0, 28):
        fill_rect(im, sx, 0, 4, 48, "sl1")
        vline(im, sx, 0, 47, "ink")
        vline(im, sx + 1, 0, 47, "sl4")
        vline(im, sx + 2, 0, 47, "sl2")
        vline(im, sx + 3, 0, 47, "ink")
    return im


def make_pier_deck() -> Image.Image:
    """2x2 tiles (32x32 native): weathered timber & steel harbor pier planking."""
    im = new_px(32, 32, "wd1")
    for y in range(0, 32, 4):
        hline(im, 0, 31, y, "wd3")
        hline(im, 0, 31, y + 1, "wd2")
        hline(im, 0, 31, y + 2, "wd1")
        hline(im, 0, 31, y + 3, "wd0")
        for nx in (3, 15, 28):
            blend_px(im, nx, y + 1, "sl1")
    # Steel edge beams
    vline(im, 0, 0, 31, "ink")
    vline(im, 1, 0, 31, "sl3")
    vline(im, 30, 0, 31, "sl2")
    vline(im, 31, 0, 31, "ink")
    return im


# =============================================================================
# 4. OVERLAPPING LUSH TREES, TRIMMED HEDGES & LOW HARBOR WALLS (@MicalOwO style!)
# =============================================================================
def make_lush_tree() -> Image.Image:
    """2x3 tiles (32x48 native): rich multi-clump coastal nocturnal tree with selective outline & cast shadow."""
    im = new_px(32, 48)
    # Soft oval cast shadow at base
    for dy in range(-5, 6):
        for dx in range(-12, 13):
            if (dx * dx) / 144.0 + (dy * dy) / 25.0 <= 1.0:
                blend_px(im, 16 + dx, 42 + dy, "sh_hard")
    # Trunk with warm bark & root flare
    fill_rect(im, 13, 30, 6, 13, "wd1")
    vline(im, 12, 32, 42, "ink_warm")
    vline(im, 19, 32, 42, "ink_warm")
    vline(im, 14, 31, 41, "wd3")
    vline(im, 15, 31, 42, "wd2")
    vline(im, 17, 32, 42, "wd0")
    blend_px(im, 11, 42, "wd1"); blend_px(im, 20, 42, "wd0")

    # Multi-clump rounded foliage canopy (5 overlapping leaf spheres!)
    clumps = [
        (16, 25, 13, 9),   # bottom base canopy
        (9, 21, 8, 7),     # left lobe
        (23, 21, 8, 7),    # right lobe
        (16, 14, 11, 9),   # upper main dome
        (15, 9, 7, 6),     # top crown
    ]
    # 1) Outline pass (ink_leaf)
    for cx, cy, rx, ry in clumps:
        for dy in range(-ry - 1, ry + 2):
            for dx in range(-rx - 1, rx + 2):
                if (dx * dx) / ((rx + 1) ** 2) + (dy * dy) / ((ry + 1) ** 2) <= 1.0:
                    blend_px(im, cx + dx, cy + dy, "ink_leaf")
    # 2) Deep shadow fill
    for cx, cy, rx, ry in clumps:
        for dy in range(-ry, ry + 1):
            for dx in range(-rx, rx + 1):
                if (dx * dx) / (rx * rx) + (dy * dy) / (ry * ry) <= 1.0:
                    blend_px(im, cx + dx, cy + dy, "gr0")
    # 3) Mid-tone & textured top-left leaf clusters!
    for cx, cy, rx, ry in clumps:
        for dy in range(-ry, ry):
            for dx in range(-rx, rx + 1):
                if (dx * dx) / (rx * rx) + (dy * dy) / (ry * ry) <= 0.92:
                    # Light comes from top-left!
                    light = (-dx * 0.45 - dy * 0.85) / max(1, ry)
                    hv = (hash2(cx + dx, cy + dy, 9) % 5) * 0.14
                    score = light + hv
                    if score > 0.72:
                        col = "gr4"
                    elif score > 0.28:
                        col = "gr3"
                    elif score > -0.25:
                        col = "gr2"
                    else:
                        col = "gr1"
                    blend_px(im, cx + dx, cy + dy, col)
    # 4) Subtle bioluminescent teal dewdrops / firefly buds in foliage
    for lx, ly in ((10, 15), (19, 12), (22, 23), (12, 25)):
        blend_px(im, lx, ly, "gr4")
    return im


def make_hedge_tile() -> Image.Image:
    """1x1 trimmed urban hedge block (16x16) for hugging building perimeters & plazas."""
    im = new_px(16, 16)
    fill_rect(im, 0, 13, 16, 3, "sh_hard")
    fill_rect(im, 0, 2, 16, 12, "ink_leaf")
    fill_rect(im, 0, 3, 16, 10, "gr1")
    for y in range(3, 13):
        for x in range(16):
            hv = hash2(x, y, 44) % 7
            if y < 6:
                col = "gr4" if hv > 4 else "gr3"
            elif y < 10:
                col = "gr3" if hv > 4 else "gr2"
            else:
                col = "gr1" if hv > 2 else "gr0"
            blend_px(im, x, y, col)
    return im


def make_low_wall(kind: str = "h") -> Image.Image:
    """Low stone-and-iron coastal wall (16x16) like @MicalOwO's churchyard walls!"""
    im = new_px(16, 16)
    if kind == "h":
        fill_rect(im, 0, 13, 16, 3, "sh_hard")
        fill_rect(im, 0, 4, 16, 10, "ink")
        # Stone coping top
        fill_rect(im, 0, 5, 16, 3, "sl4")
        hline(im, 0, 15, 5, "sl5")
        hline(im, 0, 15, 7, "sl2")
        # Masonry face
        draw_bricks(im, 0, 8, 16, 5, ramp=("sl0", "sl1", "sl2", "sl3"), seed=31)
    elif kind == "post":
        fill_rect(im, 3, 13, 10, 3, "sh_hard")
        fill_rect(im, 3, 2, 10, 12, "ink")
        fill_rect(im, 4, 3, 8, 3, "sl5")
        fill_rect(im, 4, 6, 8, 7, "sl2")
        vline(im, 4, 6, 12, "sl3")
        vline(im, 11, 6, 12, "sl1")
        # Tiny cyan harbor LED beacon embedded in stone post!
        fill_rect(im, 7, 7, 2, 2, "cy2")
        blend_px(im, 7, 7, "cy3")
    elif kind == "v":
        fill_rect(im, 4, 0, 8, 16, "ink")
        fill_rect(im, 5, 0, 6, 16, "sl3")
        vline(im, 5, 0, 15, "sl5")
        vline(im, 10, 0, 15, "sl1")
        for y in (4, 10):
            hline(im, 5, 10, y, "sl1")
    return im


# =============================================================================
# 5. THREE COHESIVE HAND-PIXELED BUILDINGS FOR CABO REMACHE (16x16 NATIVE!)
# =============================================================================
def make_casa_de_ari() -> Image.Image:
    """5x4 tiles (80x64 native): Cozy adult brick-and-steel coastal townhouse with warm glowing windows."""
    im = new_px(80, 64)
    # Ambient ground shadow under plinth
    fill_rect(im, 3, 60, 74, 4, "sh_hard")
    fill_rect(im, 6, 59, 68, 3, "sh_hard")

    # Main wall silhouette (x=6..73, y=28..60)
    fill_rect(im, 5, 27, 70, 34, "ink_warm")
    # Warm brick ground floor & weathered concrete upper band
    draw_bricks(im, 6, 30, 68, 25, ramp=("br0", "br1", "br2", "br3"), seed=12)
    # Stone plinth foundation (y=55..59)
    fill_rect(im, 6, 55, 68, 5, "sl2")
    hline(im, 6, 73, 55, "sl4")
    hline(im, 6, 73, 59, "sl0")
    for sx in range(12, 72, 10):
        vline(im, sx, 56, 58, "sl1")
    # Corner stone quoins (architectural detail!)
    for qy in range(30, 55, 5):
        fill_rect(im, 6, qy, 4, 3, "co3")
        fill_rect(im, 70, qy, 4, 3, "co2")
        hline(im, 6, 9, qy, "co4")

    # Sloped Patina Blue-Teal Corrugated Metal Roof (x=3..76, y=4..29)
    fill_rect(im, 2, 3, 76, 27, "ink")
    draw_corrugated_roof(im, 3, 4, 74, 25, ramp=("rf0", "rf1", "rf2", "rf3", "rf4"))
    # Cast shadow right under roof eaves onto brick wall!
    fill_rect(im, 6, 29, 68, 3, "sh_hard")

    # Rooftop cyberpunk details: small solar panel + AC condenser + antenna
    fill_rect(im, 12, 9, 18, 11, "ink")
    fill_rect(im, 13, 10, 16, 9, "wa1")
    for gx in (17, 21, 25):
        vline(im, gx, 10, 18, "cy1")
    hline(im, 13, 28, 14, "cy1")
    # Rooftop vent/AC unit on right
    fill_rect(im, 54, 11, 12, 9, "ink")
    fill_rect(im, 55, 12, 10, 7, "co2")
    hline(im, 55, 64, 12, "co4")
    fill_rect(im, 57, 14, 5, 4, "sl0")
    blend_px(im, 59, 15, "sl3")
    # Thin rooftop antenna
    vline(im, 68, 0, 10, "sl3")
    blend_px(im, 68, 0, "pk2")

    # Armored Sliding Door (center-left: x=20..33, y=41..59)
    fill_rect(im, 19, 39, 16, 21, "ink")
    fill_rect(im, 20, 40, 14, 19, "sl2")
    hline(im, 20, 33, 40, "sl4")
    fill_rect(im, 22, 42, 10, 16, "sl1")
    vline(im, 27, 42, 57, "ink")
    # Small door glass panes glowing warm amber
    fill_rect(im, 23, 44, 3, 5, "am2")
    fill_rect(im, 28, 44, 3, 5, "am2")
    blend_px(im, 24, 45, "am3"); blend_px(im, 29, 45, "am3")
    # Doorstep threshold
    fill_rect(im, 19, 59, 16, 2, "sl4")
    hline(im, 20, 33, 60, "sl2")
    # Glowing amber porch lantern right of door
    fill_rect(im, 36, 43, 3, 4, "ink")
    fill_rect(im, 37, 44, 1, 2, "am3")
    draw_pixel_glow(im, 37, 45, 7, "am_glow")

    # Two warm glowing residential windows (right side + left accent)
    draw_window(im, 44, 39, 10, 9, glow=("am0", "am1", "am2", "am3"))
    draw_window(im, 58, 39, 10, 9, glow=("am0", "am1", "am2", "am3"))
    # Small wooden flowerbox under right window
    fill_rect(im, 44, 49, 10, 3, "wd1")
    hline(im, 44, 53, 49, "gr3")
    blend_px(im, 46, 48, "pk2"); blend_px(im, 51, 48, "cy2")
    # Side steel drainpipe hugging left wall
    vline(im, 10, 29, 58, "sl3")
    vline(im, 11, 29, 58, "sl0")
    return im


def make_taller_de_sora() -> Image.Image:
    """6x5 tiles (96x80 native): Sora's Analog Hacker Workshop — brick/concrete, satellite dishes, tangled cables, cyan CRT glow!"""
    im = new_px(96, 80)
    fill_rect(im, 3, 76, 90, 4, "sh_hard")

    # Main 2-part industrial building silhouette (left 2-story block + right garage workshop)
    fill_rect(im, 5, 18, 46, 58, "ink")
    fill_rect(im, 49, 30, 42, 46, "ink")

    # Left block: weathered concrete upper + brick base
    fill_rect(im, 6, 20, 44, 30, "co2")
    for y in range(20, 50, 6):
        hline(im, 6, 49, y, "co1")
    hline(im, 6, 49, 20, "co4")
    # Concrete rooftop parapet
    fill_rect(im, 4, 15, 48, 6, "ink")
    fill_rect(im, 5, 16, 46, 4, "sl3")
    hline(im, 5, 50, 16, "sl5")
    # Rooftop satellite dish & radio mast!
    vline(im, 16, 4, 15, "sl3")
    fill_rect(im, 11, 5, 9, 5, "co3")
    hline(im, 12, 18, 5, "co4")
    blend_px(im, 15, 7, "cy2")
    vline(im, 36, 2, 15, "sl4")
    hline(im, 33, 39, 5, "sl3")
    blend_px(im, 36, 2, "cy3")

    # Right block: sloped corrugated rust-metal garage roof (x=48..92, y=24..43)
    fill_rect(im, 47, 23, 46, 21, "ink")
    draw_corrugated_roof(im, 48, 24, 44, 19, ramp=("br0", "br1", "br2", "br3", "br4"))
    fill_rect(im, 50, 43, 40, 3, "sh_hard")

    # Lower walls across full width (y=46..75)
    draw_bricks(im, 6, 48, 44, 24, ramp=("co0", "co1", "co2", "co3"), seed=23)
    draw_bricks(im, 50, 45, 40, 27, ramp=("br0", "br1", "br2", "br3"), seed=29)
    # Stone plinth
    fill_rect(im, 6, 72, 84, 4, "sl2")
    hline(im, 6, 89, 72, "sl4")

    # Glowing CYAN CRT hacker windows upstairs & downstairs!
    draw_window(im, 12, 26, 12, 10, glow=("cy0", "cy1", "cy2", "cy3"))
    draw_window(im, 30, 26, 12, 10, glow=("am0", "am1", "am2", "am3"))
    draw_pixel_glow(im, 18, 31, 8, "cy_glow")

    # Roll-up steel workshop shutter (left: x=10..30, y=54..75)
    fill_rect(im, 10, 52, 22, 24, "ink")
    fill_rect(im, 11, 53, 20, 22, "sl2")
    for sy in range(55, 74, 3):
        hline(im, 11, 30, sy, "sl1")
        hline(im, 11, 30, sy + 1, "sl3")
    # Striped cyberpunk awning over shutter
    fill_rect(im, 9, 49, 24, 4, "ink")
    for ax in range(10, 32, 4):
        fill_rect(im, ax, 50, 2, 2, "rf3")
        fill_rect(im, ax + 2, 50, 2, 2, "am2")

    # Main Entrance Door (right-center: x=62..75, y=56..75) with glowing cyan sign!
    fill_rect(im, 61, 55, 16, 21, "ink")
    fill_rect(im, 62, 56, 14, 19, "sl2")
    fill_rect(im, 64, 58, 10, 16, "sl1")
    fill_rect(im, 66, 60, 6, 6, "cy2")
    blend_px(im, 67, 61, "cy3")
    # Glowing cyan sign bar above door
    fill_rect(im, 58, 48, 22, 5, "ink")
    fill_rect(im, 59, 49, 20, 3, "cy1")
    hline(im, 61, 76, 50, "cy3")
    draw_pixel_glow(im, 69, 50, 9, "cy_glow")

    # Tangled analog cables snaking from roof down wall junction (x=47..52)!
    for cy in range(22, 54):
        cx = 48 + (1 if (cy % 6 < 3) else 0)
        blend_px(im, cx, cy, "pk2" if cy % 4 == 0 else "cy2")
        blend_px(im, cx + 1, cy, "ink")
    return im


def make_clinica_muelle() -> Image.Image:
    """5x4 tiles (80x64 native): Coastal Cyber-Clinic with armored slate facade & glowing crimson-coral cross."""
    im = new_px(80, 64)
    fill_rect(im, 3, 60, 74, 4, "sh_hard")

    # Sleek stepped cyber-clinic shell
    fill_rect(im, 5, 12, 70, 49, "ink")
    # Roof terrace with beveled armor plates (y=13..28)
    fill_rect(im, 6, 13, 68, 15, "sl3")
    hline(im, 6, 73, 13, "sl5")
    hline(im, 6, 73, 27, "sl1")
    # Rooftop cooling fans
    for fx in (12, 56):
        fill_rect(im, fx, 15, 12, 9, "ink")
        fill_rect(im, fx + 1, 16, 10, 7, "sl2")
        fill_rect(im, fx + 3, 18, 6, 3, "sl0")
        hline(im, fx + 4, fx + 7, 19, "cy1")
    # Main front wall (y=29..59) with riveted vertical armor panels & recessed seams
    fill_rect(im, 6, 29, 68, 30, "co2")
    for px in range(14, 72, 10):
        vline(im, px, 29, 55, "co1")
        vline(im, px + 1, 29, 55, "co3")
    hline(im, 6, 73, 29, "sh_hard")
    hline(im, 6, 73, 30, "sh_soft")
    # Horizontal glowing coral-red clinic trim strip + steel canopy overhang above doors
    hline(im, 6, 73, 35, "pk0")
    hline(im, 6, 73, 36, "pk2")
    hline(im, 6, 73, 37, "pk0")
    fill_rect(im, 26, 38, 28, 3, "ink")
    hline(im, 27, 52, 39, "sl4")
    # Plinth with corner quoins
    fill_rect(im, 6, 56, 68, 4, "sl2")
    hline(im, 6, 73, 56, "sl4")
    for qy in (39, 45, 51):
        fill_rect(im, 6, qy, 3, 3, "sl3")
        fill_rect(im, 71, qy, 3, 3, "sl1")

    # Central Holographic Medical Cross Emblem (x=34..45, y=22..33)
    fill_rect(im, 33, 21, 14, 14, "ink")
    fill_rect(im, 34, 22, 12, 12, "sl0")
    fill_rect(im, 38, 24, 4, 8, "pk2")
    fill_rect(im, 36, 26, 8, 4, "pk2")
    fill_rect(im, 39, 25, 2, 6, "pk3")
    fill_rect(im, 37, 27, 6, 2, "pk3")
    draw_pixel_glow(im, 40, 28, 10, "pk_glow")

    # Sliding Glass Entrance Doors (center: x=31..48, y=41..59)
    fill_rect(im, 30, 40, 20, 20, "ink")
    fill_rect(im, 31, 41, 18, 18, "cy0")
    fill_rect(im, 32, 42, 7, 16, "cy1")
    fill_rect(im, 41, 42, 7, 16, "cy1")
    vline(im, 33, 43, 54, "cy2")
    vline(im, 42, 43, 54, "cy2")
    vline(im, 39, 41, 58, "sl0")
    vline(im, 40, 41, 58, "sl0")
    fill_rect(im, 30, 59, 20, 2, "sl4")

    # Flanking clinic windows + side pipe
    draw_window(im, 12, 42, 12, 9, glow=("cy0", "cy1", "cy2", "cy3"))
    draw_window(im, 56, 42, 12, 9, glow=("cy0", "cy1", "cy2", "cy3"))
    vline(im, 71, 14, 56, "sl3")
    return im


def make_torre_faro_puerto() -> Image.Image:
    """3x5 tiles (48x80 native): Tall coastal Harbor Relay & Clock Spire (vertical skyline anchor like Pokemon Corona!)."""
    im = new_px(48, 80)
    fill_rect(im, 4, 76, 40, 4, "sh_hard")
    # Spire antenna & steep patina-teal pyramid roof (y=2..30)
    vline(im, 23, 0, 7, "sl4"); vline(im, 24, 0, 7, "ink")
    blend_px(im, 23, 0, "cy3")
    for ry in range(7, 30):
        half_w = 2 + int((ry - 7) * 18 / 23.0)
        x0, x1 = 24 - half_w, 23 + half_w
        blend_px(im, x0 - 1, ry, "ink"); blend_px(im, x1 + 1, ry, "ink")
        for x in range(x0, x1 + 1):
            rib = (x - x0) % 3
            col = "rf4" if (x < 22 and rib == 1) else ("rf3" if rib == 1 else ("rf2" if x < 26 else "rf1"))
            blend_px(im, x, ry, col)
    hline(im, 4, 43, 30, "ink")
    hline(im, 5, 42, 29, "rf4")

    # Main brick & concrete tower shaft (x=7..40, y=31..75)
    fill_rect(im, 6, 30, 36, 46, "ink_warm")
    draw_bricks(im, 7, 31, 34, 40, ramp=("br0", "br1", "br2", "br3"), seed=88)
    fill_rect(im, 7, 31, 34, 3, "sh_hard")
    # Corner stone quoins
    for qy in range(34, 70, 6):
        fill_rect(im, 7, qy, 4, 4, "co3"); hline(im, 7, 10, qy, "co4")
        fill_rect(im, 37, qy, 4, 4, "co2")
    # Circular Glowing Cyan Harbor Telemetry Clock Face (center x=24, y=44)
    for dy in range(-7, 8):
        for dx in range(-7, 8):
            d2 = dx * dx + dy * dy
            if d2 <= 52:
                blend_px(im, 24 + dx, 44 + dy, "ink")
            if d2 <= 38:
                blend_px(im, 24 + dx, 44 + dy, "sl0")
            if d2 <= 28:
                blend_px(im, 24 + dx, 44 + dy, "cy1" if dy > 0 else "cy2")
    # Clock hands
    vline(im, 24, 40, 44, "ink")
    hline(im, 24, 27, 44, "ink")
    blend_px(im, 24, 44, "cy3")
    draw_pixel_glow(im, 24, 44, 10, "cy_glow")

    # Plinth & arched iron service door (y=58..75)
    fill_rect(im, 7, 71, 34, 5, "sl2"); hline(im, 7, 40, 71, "sl4")
    fill_rect(im, 17, 58, 14, 17, "ink")
    fill_rect(im, 18, 59, 12, 16, "sl2")
    fill_rect(im, 20, 61, 8, 13, "sl1")
    fill_rect(im, 21, 63, 6, 4, "am2"); blend_px(im, 22, 64, "am3")
    return im


# =============================================================================
# 6. HAND-PIXELED STREET-LIFE PROPS (EXACT 16x16 SCALE!)
# =============================================================================
def make_streetlamp(col="am") -> Image.Image:
    """1x3 tiles (16x48 native): Tall coastal iron lamp post with hanging lantern + ground light pool!"""
    im = new_px(16, 48)
    glow_key = "am_glow" if col == "am" else "cy_glow"
    hi_key = "am3" if col == "am" else "cy3"
    mid_key = "am2" if col == "am" else "cy2"
    # Ground light pool & shadow
    draw_pixel_glow(im, 8, 41, 7, glow_key)
    fill_rect(im, 5, 43, 6, 3, "sh_hard")
    # Pedestal & pole
    fill_rect(im, 6, 38, 4, 6, "ink")
    fill_rect(im, 7, 39, 2, 4, "sl3")
    vline(im, 7, 10, 38, "ink")
    vline(im, 8, 10, 38, "sl3")
    vline(im, 9, 10, 38, "sl1")
    # Top bracket arm & hanging lantern
    hline(im, 4, 11, 9, "ink")
    hline(im, 5, 11, 10, "sl4")
    fill_rect(im, 4, 11, 6, 7, "ink")
    fill_rect(im, 5, 12, 4, 5, mid_key)
    fill_rect(im, 6, 13, 2, 3, hi_key)
    draw_pixel_glow(im, 7, 14, 7, glow_key)
    return im


def make_crates_barrels() -> Image.Image:
    """2x2 tiles (32x32 native): Harbor cargo barrels & wooden/steel supply crate hugging walls."""
    im = new_px(32, 32)
    fill_rect(im, 2, 27, 28, 4, "sh_hard")
    # Left wooden crate (x=3..16, y=14..28)
    fill_rect(im, 3, 14, 14, 14, "ink_warm")
    fill_rect(im, 4, 15, 12, 12, "wd2")
    hline(im, 4, 15, 15, "wd4")
    hline(im, 4, 15, 20, "wd0")
    box_outline(im, 5, 16, 10, 10, "wd3")
    for d in range(8):
        blend_px(im, 6 + d, 17 + d, "wd1")
    # Right steel harbor barrel (x=18..28, y=12..28)
    fill_rect(im, 18, 12, 10, 16, "ink")
    fill_rect(im, 19, 13, 8, 14, "rf2")
    vline(im, 20, 14, 25, "rf3")
    vline(im, 21, 14, 25, "rf4")
    vline(im, 26, 14, 25, "rf0")
    hline(im, 19, 26, 13, "rf4")
    hline(im, 19, 26, 18, "sl4")
    hline(im, 19, 26, 23, "sl4")
    return im


def make_harbor_bench() -> Image.Image:
    """2x1 tiles (32x16 native): Slatted wood-and-iron waterfront bench with shadow."""
    im = new_px(32, 16)
    fill_rect(im, 2, 13, 28, 3, "sh_hard")
    fill_rect(im, 3, 3, 26, 10, "ink_warm")
    fill_rect(im, 4, 4, 24, 3, "wd3")
    hline(im, 4, 27, 4, "wd4")
    fill_rect(im, 4, 8, 24, 3, "wd2")
    hline(im, 4, 27, 8, "wd3")
    # Iron legs & armrests
    for lx in (4, 26):
        vline(im, lx, 3, 13, "sl1")
        vline(im, lx + 1, 3, 13, "sl3")
    return im


def make_harbor_bollard() -> Image.Image:
    """1x1 tile (16x16): Iron coastal mooring bollard with shadow."""
    im = new_px(16, 16)
    fill_rect(im, 4, 12, 9, 3, "sh_hard")
    fill_rect(im, 4, 5, 8, 8, "ink")
    fill_rect(im, 5, 6, 6, 6, "sl2")
    hline(im, 5, 10, 6, "sl5")
    vline(im, 6, 7, 11, "sl4")
    vline(im, 10, 7, 11, "sl0")
    return im


def make_vending_kiosk() -> Image.Image:
    """2x2 tiles (32x32 native): Glowing coastal cyber-vending machine pair."""
    im = new_px(32, 32)
    fill_rect(im, 3, 28, 26, 4, "sh_hard")
    for idx, (vx, acc, hi) in enumerate(((4, "cy2", "cy3"), (17, "pk2", "pk3"))):
        fill_rect(im, vx, 6, 11, 23, "ink")
        fill_rect(im, vx + 1, 7, 9, 21, "sl2")
        hline(im, vx + 1, vx + 9, 7, "sl4")
        # Glowing display window
        fill_rect(im, vx + 2, 10, 7, 10, "sl0")
        for ry in (11, 14, 17):
            hline(im, vx + 3, vx + 7, ry, acc)
            blend_px(im, vx + 4, ry, hi)
        # Dispenser slot
        fill_rect(im, vx + 2, 22, 7, 4, "ink")
        hline(im, vx + 3, vx + 7, 23, "sl3")
    draw_pixel_glow(im, 10, 15, 6, "cy_glow")
    draw_pixel_glow(im, 22, 15, 6, "pk_glow")
    return im


def make_cyber_signpost() -> Image.Image:
    """1x2 tiles (16x32 native): Harbor holographic signpost."""
    im = new_px(16, 32)
    fill_rect(im, 5, 28, 6, 3, "sh_hard")
    fill_rect(im, 7, 16, 2, 13, "ink")
    vline(im, 7, 17, 28, "sl3")
    fill_rect(im, 2, 7, 12, 10, "ink")
    fill_rect(im, 3, 8, 10, 8, "sl1")
    fill_rect(im, 4, 9, 8, 6, "cy0")
    hline(im, 5, 10, 10, "cy2")
    hline(im, 5, 9, 12, "cy3")
    draw_pixel_glow(im, 8, 12, 6, "cy_glow")
    return im


def make_flowerbox() -> Image.Image:
    """1x1 tile (16x16): Wooden urban planter box with lush herbs & coral flowers."""
    im = new_px(16, 16)
    fill_rect(im, 1, 13, 14, 3, "sh_hard")
    fill_rect(im, 1, 7, 14, 7, "ink_warm")
    fill_rect(im, 2, 8, 12, 5, "wd2")
    hline(im, 2, 13, 8, "wd4")
    # Foliage + flowers
    fill_rect(im, 2, 4, 12, 4, "gr2")
    for fx, fy, col in ((4, 4, "gr4"), (7, 3, "gr3"), (11, 4, "gr4"), (5, 5, "pk2"), (10, 5, "am2"), (8, 4, "pk3")):
        blend_px(im, fx, fy, col)
    return im


def make_coastal_bike() -> Image.Image:
    """2x1 tiles (32x16 native): Parked sleek cyberpunk coastal scooter/bike."""
    im = new_px(32, 16)
    fill_rect(im, 4, 12, 24, 3, "sh_hard")
    # Wheels
    fill_rect(im, 5, 8, 6, 6, "ink"); fill_rect(im, 7, 10, 2, 2, "sl4")
    fill_rect(im, 21, 8, 6, 6, "ink"); fill_rect(im, 23, 10, 2, 2, "sl4")
    # Chassis & fairing
    fill_rect(im, 9, 5, 14, 6, "ink")
    fill_rect(im, 10, 6, 12, 4, "rf2")
    hline(im, 11, 20, 6, "rf4")
    fill_rect(im, 12, 4, 6, 2, "sl1")  # seat
    # Glowing cyan headlight & taillight
    fill_rect(im, 22, 6, 2, 2, "cy3")
    blend_px(im, 8, 7, "pk2")
    return im


def build_cabo_remache_tileset(out_ts_dir: str, ts_id: int = 38):
    ts = PixelTileset(ts_id, "Paldea 2089 Cabo Remache (16x16)", "PC2089_CaboRemache_v2")
    # Cobble & Asphalt base tiles
    for i in range(4):
        ts.add(f"cobble_{i}", make_cobble_tile(i), passable="walk")
    for i in range(4):
        ts.add(f"asphalt_{i}", make_asphalt_tile(i), passable="walk")
    # 13-piece raised sidewalk curb overlays (walkable on z=1!)
    for key, e in [
        ("curb_n", "N"), ("curb_s", "S"), ("curb_w", "W"), ("curb_e", "E"),
        ("curb_nw", "NW"), ("curb_ne", "NE"), ("curb_sw", "SW"), ("curb_se", "SE"),
        ("curb_in_nw", "in_nw"), ("curb_in_ne", "in_ne"), ("curb_in_sw", "in_sw"), ("curb_in_se", "in_se"),
    ]:
        ts.add(key, make_curb_overlay(e), passable="walk")
    # Grass & organic edges + tall grass
    for i in range(4):
        ts.add(f"grass_{i}", make_grass_tile(i), passable="walk")
    for s in ("N", "S", "W", "E"):
        ts.add(f"grass_edge_{s.lower()}", make_grass_edge_overlay(s), passable="walk")
    ts.add("tall_grass", make_tall_grass_tile(), passable="tall_grass", terrain_tag=2)
    # Sea & Harbor Quay
    for i in range(3):
        ts.add(f"sea_{i}", make_sea_tile(i), passable="water", terrain_tag=7)
    ts.add("seawall", make_seawall_strip(), passable="solid")
    ts.add("harbor_stairs", make_harbor_stairs(), passable="walk")
    ts.add("pier_deck", make_pier_deck(), passable="walk")
    # Nature & Low walls
    ts.add("hedge", make_hedge_tile(), passable="solid")
    ts.add("wall_h", make_low_wall("h"), passable="solid")
    ts.add("wall_v", make_low_wall("v"), passable="solid")
    ts.add("wall_post", make_low_wall("post"), passable="solid")
    ts.add("flowerbox", make_flowerbox(), passable="solid")
    ts.add("bollard", make_harbor_bollard(), passable="solid")
    ts.add("tree_lush", make_lush_tree(), passable="solid", overhead_rows=2)
    # Street props
    ts.add("lamp_am", make_streetlamp("am"), passable="solid", overhead_rows=2)
    ts.add("lamp_cy", make_streetlamp("cy"), passable="solid", overhead_rows=2)
    ts.add("signpost", make_cyber_signpost(), passable="solid", overhead_rows=1)
    ts.add("crates", make_crates_barrels(), passable="solid")
    ts.add("vending", make_vending_kiosk(), passable="solid", overhead_rows=1)
    ts.add("bench", make_harbor_bench(), passable="solid")
    ts.add("bike", make_coastal_bike(), passable="solid")
    # 4 Cohesive Hero Buildings!
    ts.add("casa_ari", make_casa_de_ari(), passable="building", overhead_rows=1, door_dx=1)
    ts.add("taller_sora", make_taller_de_sora(), passable="building", overhead_rows=1, door_dx=4)
    ts.add("clinica_muelle", make_clinica_muelle(), passable="building", overhead_rows=1, door_dx=2)
    ts.add("torre_faro", make_torre_faro_puerto(), passable="building", overhead_rows=2, door_dx=1)

    meta, native = ts.save(out_ts_dir)
    return meta, native


if __name__ == "__main__":
    out_dir = "/home/antigravity/pokemon-protocolo-cero/LA BASE DE SKY/Graphics/Tilesets"
    meta, _ = build_cabo_remache_tileset(out_dir)
    print(f"Built {meta['tileset_name']}.png ({len(meta['assets'])} native 16x16 assets, height={meta['height_tiles']} tiles)")
