#!/usr/bin/env python3
"""
Paldea 2089 Master Asset Compiler for Pokemon: Protocolo Cero (La Base de Sky / Essentials v21.1)
-----------------------------------------------------------------------------------------------
Extracts bespoke pixel-art buildings, terrain tiles, street props, and 17 animated character
sprites from our generated Cyberpunk 2089 art sheets, performs border-flood-fill alpha cleaning
(preserving dark interior outlines and soft neon glow), packs 7 genuine 256px-wide RPG Maker XP
tilesets (PC2089_Urban..PC2089_Interiors), installs mapPaldea2089.png, and writes
tools/paldea_pipeline/tileset_manifest.json for our Ruby map builders & Tilesets.rxdata registrar.
"""

import json
import math
import os
from collections import deque
from PIL import Image, ImageDraw, ImageEnhance, ImageFilter

REPO = "/home/antigravity/pokemon-protocolo-cero"
LBDS = os.path.join(REPO, "LA BASE DE SKY")
ART_DIR = "/home/antigravity/.gemini/jetski/brain/v1/default/jetski_remote_agents_3p_devbox/5aef03a7-ad99-468a-a07a-2b47e63ee3d7"
OUT_TS = os.path.join(LBDS, "Graphics/Tilesets")
OUT_CH = os.path.join(LBDS, "Graphics/Characters")
OUT_TM = os.path.join(LBDS, "Graphics/UI/Town Map")
MANIFEST_PATH = os.path.join(REPO, "tools/paldea_pipeline/tileset_manifest.json")

os.makedirs(OUT_TS, exist_ok=True)
os.makedirs(OUT_CH, exist_ok=True)
os.makedirs(OUT_TM, exist_ok=True)
os.makedirs(os.path.dirname(MANIFEST_PATH), exist_ok=True)

SHEETS = {
    "urban_bld": "paldea_2089_cyber_buildings_sheet_1798556475027.jpg",
    "urban_gnd": "pc2089_urban_ground_sheet_1798557141772.jpg",
    "cinder": "pc2089_cinder_forge_sheet_1798557150330.jpg",
    "leudal": "pc2089_leudal_neon_sheet_1798557190867.jpg",
    "crio": "pc2089_pico_crio_sheet_1798557193836.jpg",
    "raiz": "pc2089_enclave_raiz_sheet_1798557192489.jpg",
    "crater": "pc2089_crater_cero_sheet_1798557198921.jpg",
    "chars_main": "pc2089_chars_main_sheet_1798557249648.jpg",
    "chars_world": "pc2089_chars_world_sheet_1798557254340.jpg",
}

LOADED = {}
for k, fn in SHEETS.items():
    p = os.path.join(ART_DIR, fn)
    if not os.path.exists(p):
        raise FileNotFoundError(f"Missing art sheet: {p}")
    LOADED[k] = Image.open(p).convert("RGBA")


def crop_with_alpha(sheet_key: str, box, opaque_rect: bool = False, thresh: int = 22) -> Image.Image:
    """Crop sprite from sheet and remove exterior dark background via border BFS flood-fill."""
    src = LOADED[sheet_key]
    x0, y0, x1, y1 = box
    x0 = max(0, x0)
    y0 = max(0, y0)
    x1 = min(src.width, x1)
    y1 = min(src.height, y1)
    im = src.crop((x0, y0, x1, y1)).copy()
    if opaque_rect:
        return im

    w, h = im.size
    px = im.load()
    # Sample sheet corner background
    bg_r, bg_g, bg_b, _ = src.getpixel((2, 2))

    def dist(r, g, b):
        return abs(r - bg_r) + abs(g - bg_g) + abs(b - bg_b)

    visited = bytearray(w * h)
    q = deque()

    def try_seed(x, y):
        idx = y * w + x
        if visited[idx]:
            return
        r, g, b, _ = px[x, y]
        if dist(r, g, b) <= thresh:
            visited[idx] = 1
            q.append((x, y))

    for x in range(w):
        try_seed(x, 0)
        try_seed(x, h - 1)
    for y in range(h):
        try_seed(0, y)
        try_seed(w - 1, y)

    while q:
        cx, cy = q.popleft()
        px[cx, cy] = (0, 0, 0, 0)
        for nx, ny in ((cx + 1, cy), (cx - 1, cy), (cx, cy + 1), (cx, cy - 1)):
            if 0 <= nx < w and 0 <= ny < h:
                idx = ny * w + nx
                if not visited[idx]:
                    r, g, b, _ = px[nx, ny]
                    if dist(r, g, b) <= thresh:
                        visited[idx] = 1
                        q.append((nx, ny))

    # Clean 1px anti-alias fringe right next to transparent pixels without eating dark windows
    to_soften = []
    for y in range(1, h - 1):
        for x in range(1, w - 1):
            r, g, b, a = px[x, y]
            if a == 0:
                continue
            d = dist(r, g, b)
            if d < thresh + 14:
                if (
                    px[x - 1, y][3] == 0
                    or px[x + 1, y][3] == 0
                    or px[x, y - 1][3] == 0
                    or px[x, y + 1][3] == 0
                ):
                    sat = max(r, g, b) - min(r, g, b)
                    if sat < 18:
                        to_soften.append((x, y, 0))
                    else:
                        alpha = int(min(255, max(80, (d - thresh + 12) * 10)))
                        to_soften.append((x, y, alpha))
    for x, y, na in to_soften:
        r, g, b, _ = px[x, y]
        px[x, y] = (r, g, b, na) if na > 0 else (0, 0, 0, 0)

    # Trim transparent margins
    bbox = im.getbbox()
    return im.crop(bbox) if bbox else im


def fit_to_tiles(im: Image.Image, tw: int, th: int, mode: str = "contain_bottom") -> Image.Image:
    """Fit sprite cleanly into (tw*32, th*32) canvas."""
    target_w, target_h = tw * 32, th * 32
    if mode == "stretch":
        out = im.resize((target_w, target_h), Image.Resampling.LANCZOS)
        return ImageEnhance.Sharpness(out).enhance(1.15)
    # contain_bottom: keep aspect ratio, anchor bottom-center (ideal for buildings, trees, lamps!)
    scale = min(target_w / max(1, im.width), target_h / max(1, im.height))
    nw = max(1, int(round(im.width * scale)))
    nh = max(1, int(round(im.height * scale)))
    resized = im.resize((nw, nh), Image.Resampling.LANCZOS)
    resized = ImageEnhance.Sharpness(resized).enhance(1.18)
    canvas = Image.new("RGBA", (target_w, target_h), (0, 0, 0, 0))
    ox = (target_w - nw) // 2
    oy = target_h - nh if mode == "contain_bottom" else (target_h - nh) // 2
    canvas.alpha_composite(resized, (ox, oy))
    return canvas


def make_seamless_tile(sheet_key: str, box, tw: int = 2, th: int = 2, inset: int = 8) -> Image.Image:
    x0, y0, x1, y1 = box
    im = LOADED[sheet_key].crop((x0 + inset, y0 + inset, x1 - inset, y1 - inset)).copy()
    return fit_to_tiles(im, tw, th, mode="stretch")


class TilesetPacker:
    """Packs named multi-tile assets cleanly into a 256px-wide (8-column) RPG Maker XP tileset."""

    def __init__(self, ts_id: int, name: str, filename: str):
        self.ts_id = ts_id
        self.name = name
        self.filename = filename
        self.rows = []  # list of (img, meta_dict)
        self.cursor_x = 0
        self.cursor_y = 0
        self.row_h = 0
        self.placements = {}
        self.items = []

    def add(
        self,
        key: str,
        img: Image.Image,
        tw: int,
        th: int,
        passable: str = "solid",
        overhead_rows: int = 0,
        terrain_tag: int = 0,
        door_dx: int = None,
    ):
        assert 1 <= tw <= 8, f"{key}: tw={tw} must be 1..8"
        if self.cursor_x + tw > 8:
            self.cursor_x = 0
            self.cursor_y += self.row_h
            self.row_h = 0
        tx, ty = self.cursor_x, self.cursor_y
        self.cursor_x += tw
        self.row_h = max(self.row_h, th)

        # Ensure exact dimensions
        if img.size != (tw * 32, th * 32):
            img = fit_to_tiles(img, tw, th, mode="contain_bottom")

        self.items.append((tx, ty, img))
        base_tid = 384 + ty * 8 + tx
        self.placements[key] = {
            "tx": tx,
            "ty": ty,
            "tw": tw,
            "th": th,
            "base_tid": base_tid,
            "passable": passable,          # "walk", "solid", "building", "tall_grass", "water", "top_over"
            "overhead_rows": overhead_rows, # top N rows get priority > 0 so player walks behind roofs/lamps
            "terrain_tag": terrain_tag,     # 2 = Grass (wild encounters!), 7 = Water
            "door_dx": door_dx,             # optional doorway tile offset on bottom row
        }

    def save(self) -> dict:
        total_h_tiles = self.cursor_y + self.row_h + 1
        canvas = Image.new("RGBA", (256, total_h_tiles * 32), (0, 0, 0, 0))
        for tx, ty, img in self.items:
            canvas.alpha_composite(img, (tx * 32, ty * 32))
        out_path = os.path.join(OUT_TS, self.filename + ".png")
        canvas.save(out_path)
        print(f"Packed TS {self.ts_id} {self.filename}.png -> 256x{total_h_tiles * 32} ({len(self.placements)} assets)")
        return {
            "id": self.ts_id,
            "name": self.name,
            "tileset_name": self.filename,
            "height_tiles": total_h_tiles,
            "assets": self.placements,
        }


# =============================================================================
# SHARED PROCEDURAL PIXEL-ART TEXTURES (matching exact #10141e palette)
# =============================================================================
def make_solid_ground_tile(base_rgb, accent_rgb, grid_rgb, pattern="asphalt") -> Image.Image:
    im = Image.new("RGBA", (64, 64), (*base_rgb, 255))
    d = ImageDraw.Draw(im)
    if pattern == "asphalt":
        for y in range(0, 64, 2):
            for x in range(0, 64, 2):
                h = (x * 37 + y * 91) % 19
                if h == 0:
                    d.point((x, y), fill=(*accent_rgb, 255))
                elif h == 5:
                    d.point((x, y), fill=(*grid_rgb, 255))
    elif pattern == "slate":
        for y in range(0, 64, 16):
            d.line([(0, y), (63, y)], fill=(*grid_rgb, 255))
        for x in range(0, 64, 16):
            d.line([(x, 0), (x, 63)], fill=(*grid_rgb, 255))
        for y in range(0, 64, 16):
            for x in range(0, 64, 16):
                d.point((x + 3, y + 3), fill=(*accent_rgb, 255))
    elif pattern == "water_dark":
        for y in range(0, 64, 8):
            ox = (y // 8 % 2) * 14
            d.line([(ox + 4, y + 3), (ox + 18, y + 3)], fill=(*accent_rgb, 180))
            d.line([(ox + 34, y + 5), (ox + 50, y + 5)], fill=(*grid_rgb, 140))
    return im


def make_interiors_tileset() -> dict:
    """Builds TS 36: PC2089_Interiors.png with 5 cohesive cyberpunk room themes + furniture + extracted props."""
    p = TilesetPacker(36, "Paldea 2089 Interiors", "PC2089_Interiors")

    # Helper to draw clean pixel-art 32x32 or multi-tile room elements
    def make_wall(top_rgb, body_rgb, trim_rgb, neon_rgb, style="cyber"):
        im = Image.new("RGBA", (64, 96), (0, 0, 0, 0))
        d = ImageDraw.Draw(im)
        # Top cap (row 0: 0..31)
        d.rectangle([0, 0, 63, 31], fill=(*top_rgb, 255))
        d.rectangle([0, 26, 63, 31], fill=(*trim_rgb, 255))
        # Upper wall (row 1: 32..63)
        d.rectangle([0, 32, 63, 63], fill=(*body_rgb, 255))
        d.rectangle([0, 44, 63, 47], fill=(*neon_rgb, 255))  # glowing neon strip!
        for x in range(0, 64, 16):
            d.line([(x, 32), (x, 95)], fill=(max(0, body_rgb[0] - 12), max(0, body_rgb[1] - 12), max(0, body_rgb[2] - 12), 255))
        # Lower wainscoting (row 2: 64..95)
        low = (max(0, body_rgb[0] - 10), max(0, body_rgb[1] - 10), max(0, body_rgb[2] - 8))
        d.rectangle([0, 64, 63, 95], fill=(*low, 255))
        d.rectangle([0, 64, 63, 66], fill=(*trim_rgb, 255))
        d.rectangle([0, 92, 63, 95], fill=(10, 13, 20, 255))
        if style == "workshop":
            # Exposed copper/steel conduit pipes
            d.rectangle([6, 36, 10, 90], fill=(120, 82, 58, 255))
            d.rectangle([52, 36, 56, 90], fill=(82, 92, 108, 255))
        return im

    def make_floor(bg_rgb, line_rgb, accent_rgb, kind="metal"):
        im = Image.new("RGBA", (64, 64), (*bg_rgb, 255))
        d = ImageDraw.Draw(im)
        if kind == "metal":
            for y in range(0, 64, 32):
                d.line([(0, y), (63, y)], fill=(*line_rgb, 255))
            for x in range(0, 64, 32):
                d.line([(x, 0), (x, 63)], fill=(*line_rgb, 255))
            for y in (4, 36):
                for x in (4, 36):
                    d.point((x, y), fill=(*accent_rgb, 255))
                    d.point((x + 24, y), fill=(*accent_rgb, 255))
        elif kind == "wood":
            for y in range(0, 64, 8):
                d.line([(0, y), (63, y)], fill=(*line_rgb, 255))
            for y in range(0, 64, 16):
                d.line([(20, y), (20, y + 7)], fill=(*line_rgb, 255))
                d.line([(48, y + 8), (48, y + 15)], fill=(*line_rgb, 255))
        elif kind == "arena":
            for y in range(0, 64, 16):
                d.line([(0, y), (63, y)], fill=(*line_rgb, 255))
            for x in range(0, 64, 16):
                d.line([(x, 0), (x, 63)], fill=(*line_rgb, 255))
            d.rectangle([2, 2, 61, 61], outline=(*accent_rgb, 140))
        return im

    # 5 Room Wall Themes (2x3 tiles each)
    p.add("wall_synapse", make_wall((16, 22, 34), (34, 44, 62), (56, 72, 96), (0, 220, 255)), 2, 3, "solid")
    p.add("wall_workshop", make_wall((22, 24, 28), (48, 52, 56), (78, 72, 64), (245, 165, 55), "workshop"), 2, 3, "solid")
    p.add("wall_forge", make_wall((28, 20, 18), (58, 44, 40), (96, 68, 52), (255, 118, 35), "workshop"), 2, 3, "solid")
    p.add("wall_neon", make_wall((22, 16, 34), (44, 30, 66), (78, 48, 108), (255, 64, 185)), 2, 3, "solid")
    p.add("wall_cryo", make_wall((18, 30, 44), (46, 66, 88), (82, 116, 146), (130, 232, 255)), 2, 3, "solid")
    p.add("wall_raiz", make_wall((20, 28, 24), (48, 62, 50), (88, 76, 56), (64, 235, 165)), 2, 3, "solid")

    # 6 Floor Themes (2x2 tiles each) — using REAL textured pixel-art swatches from our generated sheets!
    p.add("floor_synapse", make_seamless_tile("urban_gnd", (260, 84, 436, 336), 2, 2, inset=10), 2, 2, "walk")
    p.add("floor_workshop", make_seamless_tile("urban_gnd", (908, 84, 1088, 336), 2, 2, inset=14), 2, 2, "walk")
    p.add("floor_forge", make_seamless_tile("urban_gnd", (692, 84, 868, 336), 2, 2, inset=10), 2, 2, "walk")
    p.add("floor_neon", make_floor((26, 20, 42), (16, 12, 28), (162, 58, 198), "arena"), 2, 2, "walk")
    p.add("floor_cryo", make_seamless_tile("crater", (48, 508, 236, 696), 2, 2, inset=12), 2, 2, "walk")
    p.add("floor_wood", make_seamless_tile("raiz", (122, 528, 198, 604), 2, 2, inset=6), 2, 2, "walk")

    # Reuse the gorgeous glowing Pokeball circuit inlay from urban_ground_sheet for Battle Arenas & Lobbies! (4x4!)
    pokecircuit = make_seamless_tile("urban_gnd", (476, 84, 652, 336), 4, 4, inset=4)
    p.add("arena_pokecircuit", pokecircuit, 4, 4, "walk")

    # Cyber-Clinic Healing Counter + Glowing Magenta Pokeball Pod (4x2)
    clinic = Image.new("RGBA", (128, 64), (0, 0, 0, 0))
    d = ImageDraw.Draw(clinic)
    d.rectangle([4, 20, 123, 60], fill=(32, 42, 58, 255), outline=(14, 18, 26, 255))
    d.rectangle([8, 24, 119, 34], fill=(64, 82, 108, 255))
    d.rectangle([8, 36, 119, 40], fill=(255, 64, 130, 255))
    # Healing pod machine behind counter
    d.rectangle([38, 2, 90, 28], fill=(24, 34, 48, 255), outline=(12, 16, 24, 255))
    for cx in (48, 64, 80):
        d.ellipse([cx - 5, 8, cx + 5, 18], fill=(0, 232, 255, 255), outline=(255, 255, 255, 255))
    # Cross hologram in front
    d.rectangle([60, 44, 68, 56], fill=(255, 64, 130, 255))
    d.rectangle([56, 48, 72, 52], fill=(255, 64, 130, 255))
    p.add("clinic_counter", clinic, 4, 2, "solid")

    # Sora's Analog Hacker Workstation (3x2) with glowing CRT monitors & cables
    desk = Image.new("RGBA", (96, 64), (0, 0, 0, 0))
    d = ImageDraw.Draw(desk)
    d.rectangle([4, 24, 91, 58], fill=(58, 52, 46, 255), outline=(14, 16, 20, 255))
    d.rectangle([8, 28, 87, 42], fill=(82, 74, 64, 255))
    # 3 glowing CRT monitors
    for mx, col in ((12, (72, 245, 145)), (38, (255, 185, 55)), (64, (0, 225, 255))):
        d.rectangle([mx, 8, mx + 20, 28], fill=(32, 36, 42, 255), outline=(12, 14, 18, 255))
        d.rectangle([mx + 3, 11, mx + 17, 23], fill=(*col, 255))
        d.line([(mx + 5, 15), (mx + 14, 15)], fill=(18, 30, 28, 255))
        d.line([(mx + 5, 19), (mx + 12, 19)], fill=(18, 30, 28, 255))
    p.add("hacker_desk", desk, 3, 2, "solid")

    # SYNAPSE Giant Holographic Table (4x3)
    holo = Image.new("RGBA", (128, 96), (0, 0, 0, 0))
    d = ImageDraw.Draw(holo)
    d.ellipse([8, 20, 120, 88], fill=(28, 38, 54, 255), outline=(10, 14, 22, 255), width=2)
    d.ellipse([18, 28, 110, 78], fill=(12, 46, 68, 255), outline=(0, 225, 255, 255), width=2)
    d.ellipse([44, 42, 84, 64], fill=(0, 225, 255, 175), outline=(190, 250, 255, 255))
    # Holographic projection rays
    d.polygon([(38, 48), (64, 10), (90, 48)], fill=(0, 225, 255, 70))
    d.ellipse([52, 18, 76, 36], outline=(0, 240, 255, 220), width=2)
    p.add("holo_table", holo, 4, 3, "solid", overhead_rows=1)

    # Ari's Apartment Bed (2x3) + Cyber Desk (2x2) + Dark Neon Rug (3x2)
    bed = Image.new("RGBA", (64, 96), (0, 0, 0, 0))
    d = ImageDraw.Draw(bed)
    d.rectangle([8, 8, 55, 88], fill=(38, 44, 58, 255), outline=(12, 14, 20, 255), width=2)
    d.rectangle([14, 14, 49, 30], fill=(185, 198, 215, 255))  # pillow
    d.rectangle([12, 34, 51, 82], fill=(28, 68, 98, 255))     # blanket
    d.rectangle([12, 34, 51, 40], fill=(0, 215, 245, 255))    # cyan trim
    p.add("cyber_bed", bed, 2, 3, "solid")

    rug = Image.new("RGBA", (96, 64), (0, 0, 0, 0))
    d = ImageDraw.Draw(rug)
    d.rectangle([4, 4, 91, 59], fill=(34, 24, 52, 255), outline=(255, 64, 165, 220), width=2)
    d.rectangle([10, 10, 85, 53], outline=(0, 225, 255, 140), width=1)
    p.add("neon_rug", rug, 3, 2, "walk")

    # Exit Door Mat (2x1) glowing cyan arrow strip
    mat = Image.new("RGBA", (64, 32), (0, 0, 0, 0))
    d = ImageDraw.Draw(mat)
    d.rectangle([6, 6, 57, 26], fill=(22, 34, 48, 255), outline=(0, 225, 255, 255), width=2)
    d.polygon([(24, 12), (40, 12), (32, 22)], fill=(0, 225, 255, 255))
    p.add("exit_mat", mat, 2, 1, "walk")

    # Server Rack Cabinet (2x3)
    rack = Image.new("RGBA", (64, 96), (0, 0, 0, 0))
    d = ImageDraw.Draw(rack)
    d.rectangle([8, 6, 55, 90], fill=(24, 30, 42, 255), outline=(10, 12, 18, 255), width=2)
    for y in range(14, 82, 10):
        d.rectangle([14, y, 49, y + 6], fill=(16, 20, 30, 255))
        d.rectangle([16, y + 2, 24, y + 4], fill=(0, 230, 255, 255))
        d.rectangle([42, y + 2, 46, y + 4], fill=(255, 70, 140, 255))
    p.add("server_rack", rack, 2, 3, "solid", overhead_rows=1)

    # Cryo Stasis Pod (2x3)
    cryo = Image.new("RGBA", (64, 96), (0, 0, 0, 0))
    d = ImageDraw.Draw(cryo)
    d.rectangle([12, 6, 51, 90], fill=(42, 58, 76, 255), outline=(14, 20, 28, 255), width=2)
    d.rectangle([18, 16, 45, 76], fill=(64, 195, 235, 235), outline=(180, 245, 255, 255))
    d.line([(24, 22), (24, 70)], fill=(220, 252, 255, 220), width=2)
    p.add("cryo_pod", cryo, 2, 3, "solid", overhead_rows=1)

    # Indoor Bioluminescent Planter Bed (3x2)
    planter = Image.new("RGBA", (96, 64), (0, 0, 0, 0))
    d = ImageDraw.Draw(planter)
    d.rectangle([4, 18, 91, 58], fill=(64, 52, 40, 255), outline=(18, 14, 12, 255), width=2)
    d.rectangle([10, 24, 85, 50], fill=(28, 48, 36, 255))
    for fx, fy in ((20, 30), (36, 26), (54, 34), (70, 28), (28, 42), (62, 40)):
        d.ellipse([fx - 6, fy - 6, fx + 6, fy + 6], fill=(46, 215, 145, 255))
        d.ellipse([fx - 2, fy - 2, fx + 2, fy + 2], fill=(165, 255, 220, 255))
    p.add("bio_planter", planter, 3, 2, "solid")

    # Cyber-Bar / Black Market Counter (4x2)
    bar = Image.new("RGBA", (128, 64), (0, 0, 0, 0))
    d = ImageDraw.Draw(bar)
    d.rectangle([4, 12, 123, 44], fill=(44, 34, 54, 255), outline=(14, 12, 20, 255), width=2)
    d.rectangle([8, 16, 119, 26], fill=(84, 62, 92, 255))
    d.rectangle([8, 36, 119, 40], fill=(255, 150, 40, 255))
    for sx in (20, 48, 76, 104):
        d.ellipse([sx - 7, 48, sx + 7, 60], fill=(195, 55, 95, 255), outline=(22, 14, 20, 255))
    p.add("bar_counter", bar, 4, 2, "solid")

    # Also embed our gorgeous extracted props from generated sheets directly into Interiors!
    p.add("vending_pair", fit_to_tiles(crop_with_alpha("leudal", (976, 558, 1120, 688)), 3, 2), 3, 2, "solid", overhead_rows=1)
    p.add("holo_jelly", fit_to_tiles(crop_with_alpha("leudal", (580, 466, 666, 688)), 2, 3), 2, 3, "solid", overhead_rows=2)
    p.add("crates_crio", fit_to_tiles(crop_with_alpha("crio", (970, 535, 1130, 688)), 2, 2), 2, 2, "solid")
    p.add("robot_arm", fit_to_tiles(crop_with_alpha("cinder", (816, 502, 938, 650)), 2, 2), 2, 2, "solid")
    p.add("mushrooms", fit_to_tiles(crop_with_alpha("raiz", (1012, 508, 1148, 642)), 2, 2), 2, 2, "solid")
    p.add("holo_obelisk", fit_to_tiles(crop_with_alpha("crater", (682, 498, 794, 686)), 2, 3), 2, 3, "solid", overhead_rows=2)
    p.add("ramen_kiosk", fit_to_tiles(crop_with_alpha("urban_gnd", (1168, 466, 1302, 654)), 3, 3), 3, 3, "solid", overhead_rows=1)
    p.add("bench_int", fit_to_tiles(crop_with_alpha("urban_bld", (590, 678, 674, 738)), 2, 1), 2, 1, "solid")
    p.add("monolith_int", fit_to_tiles(crop_with_alpha("urban_bld", (730, 636, 774, 738)), 1, 2), 1, 2, "solid", overhead_rows=1)

    return p.save()


def build_all_tilesets() -> dict:
    manifest = {}

    # Shared helper crops from urban_bld & urban_gnd
    asphalt_road = make_seamless_tile("urban_gnd", (40, 84, 220, 336), 2, 3, inset=6)
    slate_plaza = make_seamless_tile("urban_gnd", (260, 84, 436, 336), 2, 2, inset=8)
    circuit_plaza = make_seamless_tile("urban_gnd", (476, 84, 652, 336), 4, 4, inset=4)
    grate_walk = make_seamless_tile("urban_gnd", (692, 84, 868, 336), 2, 3, inset=6)
    boardwalk = make_seamless_tile("urban_gnd", (908, 84, 1088, 336), 2, 3, inset=4)
    tall_grass_urban = make_seamless_tile("urban_gnd", (1124, 84, 1308, 336), 2, 2, inset=10)
    led_stairs = fit_to_tiles(crop_with_alpha("urban_gnd", (52, 424, 204, 684)), 3, 4, mode="stretch")
    coastal_cliff = make_seamless_tile("urban_gnd", (256, 460, 436, 672), 4, 4, inset=4)
    cyber_fence = fit_to_tiles(crop_with_alpha("urban_gnd", (472, 488, 744, 636)), 4, 2)
    dark_pine = fit_to_tiles(crop_with_alpha("urban_gnd", (764, 440, 884, 652)), 2, 4)
    urban_bonsai = fit_to_tiles(crop_with_alpha("urban_gnd", (892, 468, 1008, 664)), 2, 3)
    moto_side = fit_to_tiles(crop_with_alpha("urban_gnd", (1032, 476, 1160, 552)), 2, 1)
    moto_front = fit_to_tiles(crop_with_alpha("urban_gnd", (1060, 564, 1128, 656)), 1, 2)
    ramen_kiosk = fit_to_tiles(crop_with_alpha("urban_gnd", (1168, 468, 1300, 652)), 3, 3)

    # Shared dark urban base tiles
    dark_asphalt_base = make_solid_ground_tile((30, 36, 48), (44, 52, 68), (20, 25, 34), "asphalt")
    dark_sea_base = make_solid_ground_tile((15, 30, 52), (38, 86, 128), (24, 58, 92), "water_dark")
    dark_turf_base = make_solid_ground_tile((24, 42, 44), (36, 62, 62), (18, 32, 34), "asphalt")

    # Shared props from urban_bld bottom row
    lamp_pink = fit_to_tiles(crop_with_alpha("urban_bld", (88, 644, 144, 738)), 1, 2)
    lamp_cyan = fit_to_tiles(crop_with_alpha("urban_bld", (190, 644, 246, 738)), 1, 2)
    bollard_holo = fit_to_tiles(crop_with_alpha("urban_bld", (280, 662, 328, 742)), 1, 2)
    tube_holo = fit_to_tiles(crop_with_alpha("urban_bld", (382, 662, 420, 740)), 1, 2)
    drone_prop = fit_to_tiles(crop_with_alpha("urban_bld", (470, 662, 538, 710)), 2, 1)
    bench_prop = fit_to_tiles(crop_with_alpha("urban_bld", (590, 678, 674, 738)), 2, 1)
    monolith_prop = fit_to_tiles(crop_with_alpha("urban_bld", (730, 636, 774, 738)), 1, 2)
    puddle_prop = fit_to_tiles(crop_with_alpha("urban_bld", (830, 688, 932, 738)), 2, 1)
    elec_box = fit_to_tiles(crop_with_alpha("urban_bld", (992, 670, 1066, 738)), 2, 1)
    trash_bin = fit_to_tiles(crop_with_alpha("urban_bld", (1122, 680, 1160, 738)), 1, 1)

    # -------------------------------------------------------------------------
    # TS 30: PC2089_Urban (Cabo Remache, Ruta 1 Autovía Solar, Neo-Mesagosa)
    # -------------------------------------------------------------------------
    ts30 = TilesetPacker(30, "Paldea 2089 Urban & Port", "PC2089_Urban")
    ts30.add("ground_asphalt", dark_asphalt_base, 2, 2, "walk")
    ts30.add("ground_turf", dark_turf_base, 2, 2, "walk")
    ts30.add("ground_sea", dark_sea_base, 2, 2, "water", terrain_tag=7)
    ts30.add("ground_slate", slate_plaza, 2, 2, "walk")
    ts30.add("road_asphalt", asphalt_road, 2, 3, "walk")
    ts30.add("walk_grate", grate_walk, 2, 3, "walk")
    ts30.add("walk_boardwalk", boardwalk, 2, 3, "walk")
    ts30.add("tall_grass", tall_grass_urban, 2, 2, "tall_grass", terrain_tag=2)
    ts30.add("plaza_circuit", circuit_plaza, 4, 4, "walk")
    ts30.add("coastal_cliff", coastal_cliff, 4, 4, "solid")
    ts30.add("led_stairs", led_stairs, 3, 4, "walk")
    ts30.add("cyber_fence", cyber_fence, 4, 2, "solid", overhead_rows=1)
    ts30.add("dark_pine", dark_pine, 2, 4, "solid", overhead_rows=2)
    ts30.add("urban_bonsai", urban_bonsai, 2, 3, "solid", overhead_rows=1)
    ts30.add("ramen_kiosk", ramen_kiosk, 3, 3, "building", overhead_rows=1)
    ts30.add("moto_side", moto_side, 2, 1, "solid")
    ts30.add("moto_front", moto_front, 1, 2, "solid")
    ts30.add("lamp_pink", lamp_pink, 1, 2, "solid", overhead_rows=1)
    ts30.add("lamp_cyan", lamp_cyan, 1, 2, "solid", overhead_rows=1)
    ts30.add("bollard_holo", bollard_holo, 1, 2, "solid", overhead_rows=1)
    ts30.add("tube_holo", tube_holo, 1, 2, "solid", overhead_rows=1)
    ts30.add("drone_prop", drone_prop, 2, 1, "top_over", overhead_rows=1)
    ts30.add("bench", bench_prop, 2, 1, "solid")
    ts30.add("monolith", monolith_prop, 1, 2, "solid", overhead_rows=1)
    ts30.add("puddle", puddle_prop, 2, 1, "walk")
    ts30.add("elec_box", elec_box, 2, 1, "solid")
    ts30.add("trash_bin", trash_bin, 1, 1, "solid")
    # 6 Bespoke Hero Buildings!
    ts30.add("torre_synapse", fit_to_tiles(crop_with_alpha("urban_bld", (96, 16, 380, 362)), 6, 8), 6, 8, "building", overhead_rows=2, door_dx=3)
    ts30.add("clinica_neon", fit_to_tiles(crop_with_alpha("urban_bld", (480, 86, 862, 362)), 6, 5), 6, 5, "building", overhead_rows=1, door_dx=3)
    ts30.add("taller_sora", fit_to_tiles(crop_with_alpha("urban_bld", (932, 70, 1272, 342)), 6, 5), 6, 5, "building", overhead_rows=1, door_dx=4)
    ts30.add("estadio_ia", fit_to_tiles(crop_with_alpha("urban_bld", (64, 360, 418, 636)), 7, 5), 7, 5, "building", overhead_rows=1, door_dx=3)
    ts30.add("terminal_puerto", fit_to_tiles(crop_with_alpha("urban_bld", (482, 374, 866, 634)), 7, 5), 7, 5, "building", overhead_rows=1, door_dx=5)
    ts30.add("mercado_datos", fit_to_tiles(crop_with_alpha("urban_bld", (932, 348, 1278, 648)), 6, 5), 6, 5, "building", overhead_rows=1, door_dx=4)
    manifest["30"] = ts30.save()

    # -------------------------------------------------------------------------
    # TS 31: PC2089_Cinder (Fundición Cinder + Ruta 2 Cañón de Cobre)
    # -------------------------------------------------------------------------
    ts31 = TilesetPacker(31, "Paldea 2089 Fundicion Cinder", "PC2089_Cinder")
    cinder_ground = make_solid_ground_tile((42, 34, 32), (62, 46, 40), (26, 20, 18), "asphalt")
    lava_base = make_solid_ground_tile((215, 86, 20), (255, 178, 45), (165, 48, 12), "water_dark")
    ts31.add("ground_cinder", cinder_ground, 2, 2, "walk")
    ts31.add("ground_asphalt", dark_asphalt_base, 2, 2, "walk")
    ts31.add("ground_lava", lava_base, 2, 2, "water", terrain_tag=7)
    ts31.add("walk_grate", grate_walk, 2, 3, "walk")
    ts31.add("cliff_cinder", make_seamless_tile("cinder", (40, 504, 216, 640), 4, 3, inset=4), 4, 3, "solid")
    ts31.add("lava_bridge", make_seamless_tile("cinder", (252, 504, 424, 656), 4, 4, inset=4), 4, 4, "walk")
    ts31.add("copper_pipe", fit_to_tiles(crop_with_alpha("cinder", (456, 530, 678, 638)), 4, 2), 4, 2, "solid")
    ts31.add("steam_grate", fit_to_tiles(crop_with_alpha("cinder", (708, 556, 804, 640)), 2, 2), 2, 2, "walk")
    ts31.add("robot_arm", fit_to_tiles(crop_with_alpha("cinder", (816, 502, 938, 650)), 2, 3), 2, 3, "solid", overhead_rows=1)
    ts31.add("lamp_amber", fit_to_tiles(crop_with_alpha("cinder", (958, 486, 1044, 650)), 1, 3), 1, 3, "solid", overhead_rows=2)
    ts31.add("barrels", fit_to_tiles(crop_with_alpha("cinder", (1048, 518, 1162, 654)), 2, 2), 2, 2, "solid")
    ts31.add("tall_grass", fit_to_tiles(crop_with_alpha("cinder", (1188, 518, 1308, 644)), 2, 2), 2, 2, "tall_grass", terrain_tag=2)
    ts31.add("cyber_fence", cyber_fence, 4, 2, "solid", overhead_rows=1)
    ts31.add("moto_side", moto_side, 2, 1, "solid")
    # 4 Bespoke Geothermal Forge Buildings
    ts31.add("gimnasio_forja", fit_to_tiles(crop_with_alpha("cinder", (30, 86, 370, 438)), 7, 6), 7, 6, "building", overhead_rows=1, door_dx=3)
    ts31.add("clinica_forja", fit_to_tiles(crop_with_alpha("cinder", (390, 138, 666, 438)), 6, 5), 6, 5, "building", overhead_rows=1, door_dx=3)
    ts31.add("fabrica_forja", fit_to_tiles(crop_with_alpha("cinder", (682, 110, 998, 442)), 6, 6), 6, 6, "building", overhead_rows=1, door_dx=2)
    ts31.add("taller_obrero", fit_to_tiles(crop_with_alpha("cinder", (1018, 178, 1310, 426)), 6, 5), 6, 5, "building", overhead_rows=1, door_dx=2)
    manifest["31"] = ts31.save()

    # -------------------------------------------------------------------------
    # TS 32: PC2089_Leudal (Leudal Neón + Ruta 3 Viaducto del Levante)
    # -------------------------------------------------------------------------
    ts32 = TilesetPacker(32, "Paldea 2089 Leudal Neon", "PC2089_Leudal")
    ts32.add("ground_asphalt", dark_asphalt_base, 2, 2, "walk")
    ts32.add("ground_slate", slate_plaza, 2, 2, "walk")
    ts32.add("canal_water", make_seamless_tile("leudal", (380, 532, 536, 680), 2, 2, inset=6), 2, 2, "water", terrain_tag=7)
    ts32.add("road_asphalt", asphalt_road, 2, 3, "walk")
    ts32.add("walk_boardwalk", boardwalk, 2, 3, "walk")
    ts32.add("canal_bridge", make_seamless_tile("leudal", (60, 504, 336, 684), 5, 4, inset=4), 5, 4, "walk")
    ts32.add("holo_jelly", fit_to_tiles(crop_with_alpha("leudal", (580, 466, 666, 688)), 2, 4), 2, 4, "solid", overhead_rows=2)
    ts32.add("lamp_magenta", fit_to_tiles(crop_with_alpha("leudal", (690, 490, 810, 688)), 2, 3), 2, 3, "solid", overhead_rows=2)
    ts32.add("cyber_palm", fit_to_tiles(crop_with_alpha("leudal", (830, 482, 954, 696)), 2, 4), 2, 4, "solid", overhead_rows=2)
    ts32.add("vending_pair", fit_to_tiles(crop_with_alpha("leudal", (974, 558, 1122, 688)), 3, 2), 3, 2, "solid", overhead_rows=1)
    ts32.add("tall_grass", fit_to_tiles(crop_with_alpha("leudal", (1154, 566, 1286, 688)), 2, 2), 2, 2, "tall_grass", terrain_tag=2)
    ts32.add("puddle", puddle_prop, 2, 1, "walk")
    ts32.add("bench", bench_prop, 2, 1, "solid")
    ts32.add("moto_side", moto_side, 2, 1, "solid")
    # 4 Bespoke Leudal Neon Buildings (clean individual crops cutting thin connecting wires!)
    ts32.add("estudio_holo", fit_to_tiles(crop_with_alpha("leudal", (50, 32, 346, 446)), 6, 7), 6, 7, "building", overhead_rows=2, door_dx=3)
    ts32.add("salon_arcade", fit_to_tiles(crop_with_alpha("leudal", (374, 116, 672, 430)), 6, 5), 6, 5, "building", overhead_rows=1, door_dx=3)
    ts32.add("bar_ramen", fit_to_tiles(crop_with_alpha("leudal", (694, 116, 982, 430)), 6, 5), 6, 5, "building", overhead_rows=1, door_dx=2)
    ts32.add("clinica_leudal", fit_to_tiles(crop_with_alpha("leudal", (1006, 110, 1296, 430)), 6, 5), 6, 5, "building", overhead_rows=1, door_dx=4)
    manifest["32"] = ts32.save()

    # -------------------------------------------------------------------------
    # TS 33: PC2089_Crio (Pico Crio + Ruta 4 Sierra del Silicio)
    # -------------------------------------------------------------------------
    ts33 = TilesetPacker(33, "Paldea 2089 Pico Crio", "PC2089_Crio")
    ts33.add("ground_snow", make_seamless_tile("crio", (48, 500, 232, 684), 3, 3, inset=8), 3, 3, "walk")
    ts33.add("ground_slate", slate_plaza, 2, 2, "walk")
    ts33.add("walk_grate", grate_walk, 2, 3, "walk")
    ts33.add("ice_bridge", fit_to_tiles(crop_with_alpha("crio", (264, 524, 460, 688)), 4, 3, mode="stretch"), 4, 3, "walk")
    ts33.add("snow_cliff", make_seamless_tile("crio", (488, 500, 676, 684), 4, 4, inset=4), 4, 4, "solid")
    ts33.add("snow_pine", fit_to_tiles(crop_with_alpha("crio", (710, 482, 842, 692)), 2, 4), 2, 4, "solid", overhead_rows=2)
    ts33.add("lamp_crio", fit_to_tiles(crop_with_alpha("crio", (866, 502, 946, 688)), 1, 3), 1, 3, "solid", overhead_rows=2)
    ts33.add("crates_crio", fit_to_tiles(crop_with_alpha("crio", (970, 534, 1130, 688)), 3, 2), 3, 2, "solid")
    ts33.add("tall_grass", fit_to_tiles(crop_with_alpha("crio", (1150, 542, 1298, 674)), 2, 2), 2, 2, "tall_grass", terrain_tag=2)
    # 4 Bespoke Arctic Cryo Buildings
    ts33.add("gimnasio_crio", fit_to_tiles(crop_with_alpha("crio", (34, 134, 358, 454)), 6, 6), 6, 6, "building", overhead_rows=1, door_dx=3)
    ts33.add("torre_crio", fit_to_tiles(crop_with_alpha("crio", (378, 54, 622, 438)), 5, 7), 5, 7, "building", overhead_rows=2, door_dx=2)
    ts33.add("refugio_crio", fit_to_tiles(crop_with_alpha("crio", (642, 170, 962, 434)), 6, 5), 6, 5, "building", overhead_rows=1, door_dx=3)
    ts33.add("planta_crio", fit_to_tiles(crop_with_alpha("crio", (986, 106, 1310, 438)), 6, 6), 6, 6, "building", overhead_rows=1, door_dx=2)
    manifest["33"] = ts33.save()

    # -------------------------------------------------------------------------
    # TS 34: PC2089_Raiz (Enclave Raíz + Ruta 5 Senda Desconectada)
    # -------------------------------------------------------------------------
    ts34 = TilesetPacker(34, "Paldea 2089 Enclave Raiz", "PC2089_Raiz")
    bio_turf = make_solid_ground_tile((22, 44, 36), (34, 72, 54), (16, 32, 26), "asphalt")
    bio_stream = make_solid_ground_tile((20, 74, 78), (64, 185, 172), (16, 54, 60), "water_dark")
    ts34.add("ground_bio", bio_turf, 2, 2, "walk")
    ts34.add("ground_stream", bio_stream, 2, 2, "water", terrain_tag=7)
    # Center mossy flagstone tile from Enclave Raiz path kit (x=122..196, y=528..602)
    ts34.add("moss_path", make_seamless_tile("raiz", (122, 528, 198, 604), 2, 2, inset=4), 2, 2, "walk")
    ts34.add("dead_server", fit_to_tiles(crop_with_alpha("raiz", (294, 486, 434, 646)), 2, 3), 2, 3, "solid", overhead_rows=1)
    ts34.add("wood_bridge", make_seamless_tile("raiz", (456, 488, 636, 640), 4, 3, inset=4), 4, 3, "walk")
    ts34.add("bio_willow", fit_to_tiles(crop_with_alpha("raiz", (658, 426, 890, 678)), 4, 4), 4, 4, "solid", overhead_rows=2)
    ts34.add("wood_lantern", fit_to_tiles(crop_with_alpha("raiz", (910, 482, 1010, 646)), 2, 3), 2, 3, "solid", overhead_rows=2)
    ts34.add("mushrooms", fit_to_tiles(crop_with_alpha("raiz", (1012, 506, 1150, 642)), 2, 2), 2, 2, "solid")
    ts34.add("tall_grass", fit_to_tiles(crop_with_alpha("raiz", (1166, 510, 1302, 646)), 2, 2), 2, 2, "tall_grass", terrain_tag=2)
    ts34.add("dark_pine", dark_pine, 2, 4, "solid", overhead_rows=2)
    # 4 Bespoke Bioluminescent Off-Grid Buildings
    ts34.add("invernadero", fit_to_tiles(crop_with_alpha("raiz", (30, 86, 358, 394)), 7, 6), 7, 6, "building", overhead_rows=1, door_dx=3)
    ts34.add("casa_bunker", fit_to_tiles(crop_with_alpha("raiz", (374, 86, 682, 382)), 6, 6), 6, 6, "building", overhead_rows=1, door_dx=3)
    ts34.add("botica_raiz", fit_to_tiles(crop_with_alpha("raiz", (698, 138, 982, 382)), 6, 5), 6, 5, "building", overhead_rows=1, door_dx=2)
    ts34.add("taller_molino", fit_to_tiles(crop_with_alpha("raiz", (1006, 102, 1310, 382)), 6, 5), 6, 5, "building", overhead_rows=1, door_dx=3)
    manifest["34"] = ts34.save()

    # -------------------------------------------------------------------------
    # TS 35: PC2089_Crater (Acceso Cráter Cero + Núcleo de ORÁCULO)
    # -------------------------------------------------------------------------
    ts35 = TilesetPacker(35, "Paldea 2089 Crater Cero", "PC2089_Crater")
    abyss_void = make_solid_ground_tile((8, 16, 28), (0, 195, 235), (14, 48, 72), "water_dark")
    ts35.add("ground_obsidian", make_seamless_tile("crater", (48, 508, 236, 696), 3, 3, inset=8), 3, 3, "walk")
    ts35.add("ground_void", abyss_void, 2, 2, "water", terrain_tag=7)
    ts35.add("chasm_tile", make_seamless_tile("crater", (264, 508, 448, 696), 3, 3, inset=4), 3, 3, "solid")
    ts35.add("glass_bridge", fit_to_tiles(crop_with_alpha("crater", (464, 504, 670, 696)), 4, 4), 4, 4, "walk")
    ts35.add("crystal_obelisk", fit_to_tiles(crop_with_alpha("crater", (682, 498, 794, 686)), 2, 4), 2, 4, "solid", overhead_rows=2)
    ts35.add("glitch_pylon", fit_to_tiles(crop_with_alpha("crater", (810, 498, 910, 698)), 2, 4), 2, 4, "solid", overhead_rows=2)
    ts35.add("quantum_stairs", fit_to_tiles(crop_with_alpha("crater", (930, 506, 1086, 694)), 3, 4, mode="stretch"), 3, 4, "walk")
    ts35.add("tall_grass", make_seamless_tile("crater", (1108, 488, 1296, 696), 3, 3, inset=8), 3, 3, "tall_grass", terrain_tag=2)
    ts35.add("plaza_circuit", circuit_plaza, 4, 4, "walk")
    # 3 Colossal Crater Zero Structures
    ts35.add("nucleo_oraculo", fit_to_tiles(crop_with_alpha("crater", (50, 58, 410, 446)), 7, 7), 7, 7, "building", overhead_rows=2, door_dx=3)
    ts35.add("estadio_cero", fit_to_tiles(crop_with_alpha("crater", (450, 90, 894, 446)), 8, 6), 8, 6, "building", overhead_rows=1, door_dx=4)
    ts35.add("bunker_cuantico", fit_to_tiles(crop_with_alpha("crater", (914, 106, 1298, 442)), 7, 6), 7, 6, "building", overhead_rows=1, door_dx=2)
    manifest["35"] = ts35.save()

    # -------------------------------------------------------------------------
    # TS 36: PC2089_Interiors (All 16 Interiors)
    # -------------------------------------------------------------------------
    manifest["36"] = make_interiors_tileset()

    return manifest


def make_4dir_character_sheet(front_im: Image.Image, out_name: str, is_drone: bool = False):
    """Builds a standard 128x192 (4 frames x 4 directions) RMXP animated overworld sprite sheet."""
    fw, fh = 32, 48
    sheet = Image.new("RGBA", (fw * 4, fh * 4), (0, 0, 0, 0))

    # Scale cleanly to ~30x44 anchored at bottom center
    max_w, max_h = (28, 28) if is_drone else (30, 44)
    scale = min(max_w / max(1, front_im.width), max_h / max(1, front_im.height))
    nw = max(1, int(round(front_im.width * scale)))
    nh = max(1, int(round(front_im.height * scale)))
    base = front_im.resize((nw, nh), Image.Resampling.LANCZOS)
    base = ImageEnhance.Sharpness(base).enhance(1.22)

    # Create directional variants cleanly:
    # Row 0 = Down (front), Row 1 = Left (subtle lean + mirrored), Row 2 = Right, Row 3 = Up (darker back silhouette)
    down_im = base
    left_im = base.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
    right_im = base
    # Back view: subtly darken upper face zone so walking away reads naturally
    up_im = base.copy()
    if not is_drone:
        up_px = up_im.load()
        for y in range(int(nh * 0.18), int(nh * 0.44)):
            for x in range(int(nw * 0.24), int(nw * 0.76)):
                r, g, b, a = up_px[x, y]
                if a > 128:
                    # Shift skin tones into back-of-hair/hood tone
                    if r > 140 and g > 95 and b < 155 and (r - b) > 25:
                        up_px[x, y] = (34, 38, 48, a)
                    else:
                        up_px[x, y] = (int(r * 0.78), int(g * 0.78), int(b * 0.82), a)

    rows = [down_im, left_im, right_im, up_im]
    # 4 walk animation frames: [idle, stepA, idle, stepB]
    bob_y = [0, -2, 0, -2] if not is_drone else [0, -2, -3, -1]
    shift_x = [0, -1, 0, 1] if not is_drone else [0, 0, 0, 0]

    for row_idx, r_im in enumerate(rows):
        for col_idx in range(4):
            ox = col_idx * fw + (fw - nw) // 2 + shift_x[col_idx]
            oy = row_idx * fh + (fh - nh - (10 if is_drone else 2)) + bob_y[col_idx]
            # Ground contact shadow
            shadow = Image.new("RGBA", (fw, fh), (0, 0, 0, 0))
            sd = ImageDraw.Draw(shadow)
            sd.ellipse([7, fh - 9, fw - 8, fh - 2], fill=(6, 8, 14, 115))
            sheet.alpha_composite(shadow, (col_idx * fw, row_idx * fh))
            sheet.alpha_composite(r_im, (ox, oy))

    out_path = os.path.join(OUT_CH, out_name + ".png")
    sheet.save(out_path)
    return out_path


def build_all_characters() -> list:
    # Exact 4x2 grid crops for pc2089_chars_main_sheet (1344x756)
    main_specs = [
        ("pc2089_ari", "chars_main", (160, 60, 350, 365)),
        ("pc2089_sora", "chars_main", (440, 60, 625, 365)),
        ("pc2089_kael", "chars_main", (720, 60, 905, 365)),
        ("pc2089_elena", "chars_main", (1000, 60, 1185, 365)),
        ("pc2089_rosario", "chars_main", (160, 395, 350, 700)),
        ("pc2089_nadia", "chars_main", (440, 395, 625, 700)),
        ("pc2089_vulcano", "chars_main", (700, 390, 925, 700)),
        ("pc2089_lyra", "chars_main", (1000, 395, 1185, 700)),
    ]
    # Exact 4x2 grid crops for pc2089_chars_world_sheet (1344x756)
    world_specs = [
        ("pc2089_crio", "chars_world", (55, 25, 285, 365)),
        ("pc2089_raiz", "chars_world", (375, 40, 610, 365)),
        ("pc2089_operador", "chars_world", (745, 35, 930, 365)),
        ("pc2089_analista", "chars_world", (1070, 35, 1265, 365)),
        ("pc2089_hacker", "chars_world", (75, 395, 265, 735)),
        ("pc2089_ingeniero", "chars_world", (395, 395, 615, 735)),
        ("pc2089_ciudadano_a", "chars_world", (750, 395, 930, 735)),
        ("pc2089_ciudadano_b", "chars_world", (1085, 395, 1270, 735)),
    ]
    built = []
    for name, sheet, box in main_specs + world_specs:
        im = crop_with_alpha(sheet, box, thresh=22)
        make_4dir_character_sheet(im, name, is_drone=False)
        built.append(name)

    # Also build animated hovering security drone sprite!
    drone_im = crop_with_alpha("urban_bld", (470, 662, 538, 710), thresh=22)
    make_4dir_character_sheet(drone_im, "pc2089_dron", is_drone=True)
    built.append("pc2089_dron")
    print(f"Built {len(built)} animated 4-direction cyberpunk character sheets in {OUT_CH}")
    return built


def install_town_map():
    src = os.path.join(ART_DIR, "paldea_2089_region_map_1798555343723.jpg")
    im = Image.open(src).convert("RGBA").resize((480, 320), Image.Resampling.LANCZOS)
    out = os.path.join(OUT_TM, "mapPaldea2089.png")
    im.save(out)
    print(f"Installed Town Map: {out} (480x320)")


if __name__ == "__main__":
    ts_manifest = build_all_tilesets()
    chars = build_all_characters()
    install_town_map()
    full_manifest = {"tilesets": ts_manifest, "characters": chars}
    with open(MANIFEST_PATH, "w", encoding="utf-8") as f:
        json.dump(full_manifest, f, indent=2, ensure_ascii=False)
    print("Wrote manifest:", MANIFEST_PATH)
