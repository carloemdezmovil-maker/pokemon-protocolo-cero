#!/usr/bin/env python3
"""
PixelCraft 16x24 — Character Sprite Sheet Generator for Pokemon: Protocolo Cero
-------------------------------------------------------------------------------
Standard @MicalOwO (Pokemon Corona):
  - Native 16x24 pixel art per frame, scaled 2x NEAREST -> 32x48 per frame
  - RMXP 4x4 character sheets (128x192 RGBA): Down, Left, Right, Up x 4 frames
  - ZERO mixels, ZERO LANCZOS, 100% unified palette from palette.py
  - Selective dark outline (ink), translucent ground shadow (sh_hard),
    1x2 crisp eyes (2 in front, 1 in real left/right profile, real hair/back in Up),
    1px vertical walk bobbing + alternating legs & arms.
"""

import os
import sys
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from palette import PAL, c, new_px, scale_2x, blend_px

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
OUT_DIR = os.path.join(REPO_ROOT, "LA BASE DE SKY", "Graphics", "Characters")
PREVIEW_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "sprites_v2_preview.png")

FRAME_W, FRAME_H = 16, 24

# =============================================================================
# PIXEL DRAWING PRIMITIVES
# =============================================================================
def px(im: Image.Image, x: int, y: int, col):
    if col is None:
        return
    blend_px(im, x, y, col)


def mirror_x(im: Image.Image) -> Image.Image:
    return im.transpose(Image.Transpose.FLIP_LEFT_RIGHT)


def draw_shadow(im: Image.Image, x0=4, x1=11, y=21, wide_bottom=True):
    """Translucent oval cast shadow on the ground plane."""
    for x in range(x0, x1 + 1):
        px(im, x, y, "sh_hard")
    if wide_bottom:
        for x in range(x0 + 1, x1):
            px(im, x, y + 1, "sh_hard")


# =============================================================================
# CHARACTER DEFINITIONS (all colors strictly from palette.py PAL)
# =============================================================================
CHARS = {
    "ari": {
        "file": "pc2089_ari_v2.png",
        "label": "Ari",
        "hair": ("ink", "hr_dk", "sl1", "sl2"),        # outline, dark, mid, hi
        "skin": ("sk0", "sk1", "sk2", "sk3"),
        "eye":  ("ink", "cy1"),                          # deep pupil + subtle cyan glint
        "jacket": ("ink", "sl0", "sl1", "sl2", "sl3"),   # outline, deep, dark, mid, hi
        "accent": ("cy0", "cy1", "cy2"),                 # subtle cyan zipper/trim
        "shirt": ("co0", "co1", "co2"),
        "pants": ("ink", "sl0", "sl1"),
        "shoes": ("ink", "sl2", "co3"),
        "hair_style": "messy_ari",
        "collar_style": "hoodie",
        "bag_style": "none",
        "visor_style": "none",
        "scarf_style": "none",
        "coat_long": False,
    },
    "sora": {
        "file": "pc2089_sora_v2.png",
        "label": "Sora",
        "hair": ("ink", "wd0", "hr_br", "wd3"),
        "skin": ("sk0", "sk1", "sk2", "sk3"),
        "eye":  ("ink", "wd1"),
        "jacket": ("ink", "gr0", "gr1", "gr2", "gr3"),   # worn grey-olive trench coat
        "accent": ("wd1", "wd2", "wd3"),                 # leather bandolera strap
        "shirt": ("co1", "co2", "co3"),
        "pants": ("ink", "sl0", "sl1"),
        "shoes": ("ink", "wd0", "wd2"),
        "hair_style": "messy_sora",
        "collar_style": "trench",
        "bag_style": "bandolera",
        "visor_style": "goggles_forehead",
        "scarf_style": "none",
        "coat_long": True,
    },
    "rosario": {
        "file": "pc2089_rosario_v2.png",
        "label": "Tia Rosario",
        "hair": ("ink", "sl2", "hr_gr", "co4"),
        "skin": ("sk0", "sk1", "sk2", "sk3"),
        "eye":  ("ink", "sl1"),
        "jacket": ("ink", "rf0", "rf1", "rf2", "rf3"),   # practical dark coastal jacket
        "accent": ("am0", "am1", "am2", "am3"),          # warm amber scarf
        "shirt": ("co1", "co2", "co3"),
        "pants": ("ink", "sl0", "co0"),
        "shoes": ("ink", "wd0", "wd1"),
        "hair_style": "bun_grey",
        "collar_style": "jacket",
        "bag_style": "none",
        "visor_style": "none",
        "scarf_style": "amber_scarf",
        "coat_long": False,
    },
    "kael": {
        "file": "pc2089_kael_v2.png",
        "label": "Kael",
        "hair": ("ink", "wa0", "wa1", "rf2"),            # sleek blue-black combed hair
        "skin": ("sk0", "sk1", "sk2", "sk3"),
        "eye":  ("ink", "cy2"),
        "jacket": ("ink", "sl0", "sl1", "co3", "co4"),   # obsidian + crisp white SYNAPSE trim
        "accent": ("co3", "co4", "cy2"),
        "shirt": ("sl0", "sl1", "cy1"),
        "pants": ("ink", "sl0", "sl1"),
        "shoes": ("ink", "sl0", "co2"),
        "hair_style": "sleek_kael",
        "collar_style": "synapse_coat",
        "bag_style": "none",
        "visor_style": "cyan_visor",
        "scarf_style": "none",
        "coat_long": True,
    },
    "ciudadano_a": {
        "file": "pc2089_ciudadano_a_v2.png",
        "label": "Ciudadano A",
        "hair": ("ink", "wd0", "hr_br", "wd2"),
        "skin": ("sk0", "sk1", "sk2", "sk3"),
        "eye":  ("ink", "wa1"),
        "jacket": ("ink", "rf0", "rf1", "rf2", "rf3"),   # dark coastal raincoat
        "accent": ("wd1", "wd2", "wd3"),                 # shoulder bag
        "shirt": ("co1", "co2", "co3"),
        "pants": ("ink", "wa0", "sl1"),
        "shoes": ("ink", "sl0", "sl2"),
        "hair_style": "cap_coastal",
        "collar_style": "raincoat",
        "bag_style": "shoulder_bag",
        "visor_style": "none",
        "scarf_style": "none",
        "coat_long": True,
    },
    "ciudadano_b": {
        "file": "pc2089_ciudadano_b_v2.png",
        "label": "Ciudadano B",
        "hair": ("ink", "wd0", "hr_br", "br3"),
        "skin": ("sk0", "sk1", "sk2", "sk3"),
        "eye":  ("ink", "pk1"),
        "jacket": ("ink", "br0", "pk0", "pk1", "pk2"),   # burgundy/violet urban jacket
        "accent": ("co2", "co3", "co4"),                 # crisp inner tee
        "shirt": ("co2", "co3", "co4"),
        "pants": ("ink", "wa0", "sl1"),
        "shoes": ("ink", "co3", "pk1"),
        "hair_style": "ponytail",
        "collar_style": "urban_jacket",
        "bag_style": "none",
        "visor_style": "none",
        "scarf_style": "none",
        "coat_long": False,
    },
}


# =============================================================================
# HUMAN SPRITE RENDERER (16x24 native, pixel-exact per direction & frame)
# =============================================================================
def draw_human_down(spec: dict, frame: int) -> Image.Image:
    """
    Row 0: Facing DOWN (Front).
    frame 0,2: idle (dy=0)
    frame 1: left foot forward, right foot back, contrapposto arms (dy=+1)
    frame 3: right foot forward, left foot back, contrapposto arms (dy=+1)
    """
    im = new_px(FRAME_W, FRAME_H)
    draw_shadow(im, 4, 11, 21, wide_bottom=True)

    dy = 1 if frame in (1, 3) else 0
    hk, h0, h1, h2 = spec["hair"]
    s0, s1, s2, s3 = spec["skin"]
    e0, e1 = spec["eye"]
    jk, j0, j1, j2, j3 = spec["jacket"]
    pk, p0, p1 = spec["pants"]
    bk, b1, b2 = spec["shoes"]

    # --- LEGS & SHOES (y = 18..21+dy) ---
    if frame in (0, 2):
        # Idle: symmetric planted stance
        for lx in (5, 6):
            px(im, lx, 18, p0)
            px(im, lx, 19, p1 if lx == 5 else p0)
            px(im, lx, 20, b2 if lx == 5 else b1)
            px(im, lx, 21, bk)
        for rx in (9, 10):
            px(im, rx, 18, p0)
            px(im, rx, 19, p1 if rx == 9 else p0)
            px(im, rx, 20, b2 if rx == 9 else b1)
            px(im, rx, 21, bk)
        # Outer & inner leg outlines
        for y in (18, 19, 20):
            px(im, 4, y, pk)
            px(im, 11, y, pk)
        px(im, 7, 18, pk); px(im, 8, 18, pk)
        px(im, 7, 19, pk); px(im, 8, 19, pk)
        px(im, 7, 20, bk); px(im, 8, 20, bk)
    elif frame == 1:
        # Left leg forward (viewer's left: x=5..6 steps down to y=22), Right leg tucked (y=19..20)
        px(im, 4, 18, pk); px(im, 5, 18, p1); px(im, 6, 18, p0); px(im, 7, 18, pk)
        px(im, 4, 19, pk); px(im, 5, 19, p1); px(im, 6, 19, p0); px(im, 7, 19, pk)
        px(im, 4, 20, bk); px(im, 5, 20, b2); px(im, 6, 20, b1); px(im, 7, 20, bk)
        px(im, 4, 21, bk); px(im, 5, 21, b1); px(im, 6, 21, b1); px(im, 7, 21, bk)
        px(im, 5, 22, bk); px(im, 6, 22, bk)
        # Right leg tucked back
        px(im, 8, 18, pk); px(im, 9, 18, p0); px(im, 10, 18, p0); px(im, 11, 18, pk)
        px(im, 8, 19, bk); px(im, 9, 19, b1); px(im, 10, 19, b1); px(im, 11, 19, bk)
        px(im, 9, 20, bk); px(im, 10, 20, bk)
    else:  # frame == 3: mirror step
        px(im, 8, 18, pk); px(im, 9, 18, p1); px(im, 10, 18, p0); px(im, 11, 18, pk)
        px(im, 8, 19, pk); px(im, 9, 19, p1); px(im, 10, 19, p0); px(im, 11, 19, pk)
        px(im, 8, 20, bk); px(im, 9, 20, b2); px(im, 10, 20, b1); px(im, 11, 20, bk)
        px(im, 8, 21, bk); px(im, 9, 21, b1); px(im, 10, 21, b1); px(im, 11, 21, bk)
        px(im, 9, 22, bk); px(im, 10, 22, bk)
        # Left leg tucked back
        px(im, 4, 18, pk); px(im, 5, 18, p0); px(im, 6, 18, p0); px(im, 7, 18, pk)
        px(im, 4, 19, bk); px(im, 5, 19, b1); px(im, 6, 19, b1); px(im, 7, 19, bk)
        px(im, 5, 20, bk); px(im, 6, 20, bk)

    # --- TORSO & ARMS (y = 13+dy .. 17+dy) ---
    ty = 13 + dy
    # Base torso x=5..10 (6px inner + outlines at 4 and 11)
    for y in range(ty, ty + 5):
        px(im, 4, y, jk)
        px(im, 11, y, jk)
        for x in range(5, 11):
            col = j2 if x <= 7 else j1
            if y == ty:
                col = j3 if x <= 7 else j2
            elif y == ty + 4:
                col = j0
            px(im, x, y, col)
    # Bottom jacket hem outline
    for x in range(5, 11):
        px(im, x, ty + 4, jk if not spec["coat_long"] else j0)
    if spec["coat_long"]:
        for x in range(5, 11):
            px(im, x, ty + 5, jk)
        px(im, 4, ty + 5, jk); px(im, 11, ty + 5, jk)
        # Split coat tails at bottom
        px(im, 7, ty + 4, j0); px(im, 8, ty + 4, j0)

    # Collar / Shirt / Jacket details
    sh0, sh1, sh2 = spec["shirt"]
    if spec["collar_style"] == "hoodie":
        # Dark hoodie collar + subtle cyan zipper line down center
        px(im, 5, ty, j3); px(im, 6, ty, j2); px(im, 9, ty, j2); px(im, 10, ty, j1)
        px(im, 7, ty, sh0); px(im, 8, ty, sh0)
        ac0, ac1, ac2 = spec["accent"]
        for y in range(ty + 1, ty + 4):
            px(im, 7, y, ac2 if y == ty + 1 else ac1)
            px(im, 8, y, ac1 if y == ty + 1 else j0)
        # Draped hood collar framing shoulders
        px(im, 4, ty, j2); px(im, 11, ty, j1)
    elif spec["collar_style"] == "trench":
        # Trench lapel V + inner shirt
        px(im, 7, ty, sh2); px(im, 8, ty, sh1)
        px(im, 7, ty + 1, sh1); px(im, 8, ty + 1, sh0)
        px(im, 6, ty, j3); px(im, 9, ty, j2)
        px(im, 6, ty + 1, j3); px(im, 9, ty + 1, j2)
        px(im, 5, ty + 3, j0); px(im, 10, ty + 3, j0)
    elif spec["collar_style"] == "synapse_coat":
        # Sleek obsidian body with crisp white SYNAPSE asymmetric stripe & high collar
        for y in range(ty, ty + 5):
            for x in range(5, 11):
                px(im, x, y, j1 if x <= 7 else j0)
        # White diagonal / shoulder panel & lapel
        px(im, 5, ty, j3); px(im, 6, ty, j4 := spec["jacket"][4])
        px(im, 9, ty, j4); px(im, 10, ty, j3)
        px(im, 7, ty, "cy1"); px(im, 8, ty, "cy2")
        px(im, 6, ty + 1, j4); px(im, 7, ty + 1, j3)
        px(im, 6, ty + 2, j4); px(im, 5, ty + 2, j3)
        px(im, 7, ty + 3, j3); px(im, 8, ty + 3, j0)
    elif spec["collar_style"] == "urban_jacket":
        # Burgundy/violet open jacket over light tee
        px(im, 7, ty, sh2); px(im, 8, ty, sh1)
        px(im, 7, ty + 1, sh2); px(im, 8, ty + 1, sh1)
        px(im, 7, ty + 2, sh1); px(im, 8, ty + 2, sh0)
        px(im, 7, ty + 3, sh0); px(im, 8, ty + 3, sh0)
        px(im, 6, ty, j3); px(im, 9, ty, j2)
    else:
        # Raincoat / practical jacket front seam
        px(im, 7, ty, sh1); px(im, 8, ty, sh0)
        for y in range(ty + 1, ty + 4):
            px(im, 7, y, j0)
        px(im, 6, ty + 2, j3); px(im, 9, ty + 2, j2)

    # Bag / Bandolera overlay
    if spec["bag_style"] == "bandolera":
        b0, b1_, b2_ = spec["accent"]
        # Diagonal leather strap from left shoulder to right hip + pouch
        px(im, 5, ty, b2_); px(im, 6, ty + 1, b2_)
        px(im, 7, ty + 2, b1_); px(im, 8, ty + 2, b0)
        px(im, 9, ty + 3, b2_); px(im, 10, ty + 3, b1_)
        px(im, 10, ty + 4, b2_); px(im, 11, ty + 4, b0)
    elif spec["bag_style"] == "shoulder_bag":
        b0, b1_, b2_ = spec["accent"]
        px(im, 10, ty, b2_); px(im, 10, ty + 1, b1_)
        px(im, 10, ty + 2, b1_); px(im, 11, ty + 3, b2_)

    # Warm amber scarf for Rosario
    if spec["scarf_style"] == "amber_scarf":
        a0, a1, a2, a3 = spec["accent"]
        for x in range(5, 11):
            px(im, x, ty, a2 if x <= 7 else a1)
        px(im, 4, ty, a0); px(im, 11, ty, a0)
        px(im, 6, ty, a3); px(im, 7, ty, a3)
        # Hanging scarf end on chest
        px(im, 8, ty + 1, a2); px(im, 9, ty + 1, a1)
        px(im, 8, ty + 2, a1); px(im, 9, ty + 2, a0)
        px(im, 8, ty + 3, a0)

    # Arms (swinging contrapposto in frames 1 & 3!)
    if frame in (0, 2):
        # Idle arms at sides (x=2..3 and x=12..13)
        for ax, light in ((3, True), (12, False)):
            ox = 2 if ax == 3 else 13
            px(im, ax, ty, j3 if light else j2)
            px(im, ax, ty + 1, j2 if light else j1)
            px(im, ax, ty + 2, j1 if light else j0)
            px(im, ax, ty + 3, s2 if light else s1)  # hand
            px(im, ox, ty, jk); px(im, ox, ty + 1, jk)
            px(im, ox, ty + 2, jk); px(im, ox, ty + 3, jk)
            px(im, ax, ty + 4, jk)
    elif frame == 1:
        # Left leg forward -> Left arm swings UP/BACK, Right arm swings DOWN/FORWARD
        # Left arm (back/raised)
        px(im, 2, ty, jk); px(im, 3, ty, j2); px(im, 3, ty + 1, j1)
        px(im, 2, ty + 1, jk); px(im, 2, ty + 2, jk); px(im, 3, ty + 2, s1); px(im, 3, ty + 3, jk)
        # Right arm (forward/swinging out)
        px(im, 12, ty + 1, j2); px(im, 13, ty + 1, jk)
        px(im, 12, ty + 2, j1); px(im, 13, ty + 2, j2); px(im, 14, ty + 2, jk)
        px(im, 12, ty + 3, s2); px(im, 13, ty + 3, jk)
        px(im, 12, ty + 4, jk)
    else:  # frame == 3: mirror arms
        # Right arm (back/raised)
        px(im, 13, ty, jk); px(im, 12, ty, j1); px(im, 12, ty + 1, j0)
        px(im, 13, ty + 1, jk); px(im, 13, ty + 2, jk); px(im, 12, ty + 2, s1); px(im, 12, ty + 3, jk)
        # Left arm (forward/swinging out)
        px(im, 3, ty + 1, j3); px(im, 2, ty + 1, jk)
        px(im, 3, ty + 2, j2); px(im, 2, ty + 2, j3); px(im, 1, ty + 2, jk)
        px(im, 3, ty + 3, s3); px(im, 2, ty + 3, jk)
        px(im, 3, ty + 4, jk)

    # --- HEAD & FACE (y = 2+dy .. 12+dy) ---
    hy = 2 + dy
    # Face base: y=8..11 (inner x=4..11), jaw y=12 (x=5..10)
    for x in range(4, 12):
        px(im, x, hy + 6, s2 if x <= 7 else s1)
        px(im, x, hy + 7, s3 if x <= 7 else s2)
        px(im, x, hy + 8, s3 if x <= 7 else s2)
        px(im, x, hy + 9, s2 if x <= 7 else s1)
    # Jawline outline & cheeks
    px(im, 3, hy + 7, hk); px(im, 12, hy + 7, hk)
    px(im, 3, hy + 8, s2); px(im, 2, hy + 8, hk)   # left ear
    px(im, 12, hy + 8, s1); px(im, 13, hy + 8, hk) # right ear
    px(im, 3, hy + 9, hk); px(im, 12, hy + 9, hk)
    px(im, 4, hy + 10, hk); px(im, 11, hy + 10, hk)
    for x in range(5, 11):
        px(im, x, hy + 10, s1 if x in (6, 7, 8, 9) else hk)
        if spec["scarf_style"] == "none":
            px(im, x, hy + 11, hk if x in (5, 10) else s0)  # subtle chin shadow
    # Crisp 1x2 eyes at x=5 and x=10, y=hy+7..hy+8
    px(im, 5, hy + 7, e0); px(im, 5, hy + 8, e1)
    px(im, 10, hy + 7, e0); px(im, 10, hy + 8, e1)

    # Hair / Hat / Visor per character
    _draw_hair_front(im, spec, hy)
    return im


def _draw_hair_front(im: Image.Image, spec: dict, hy: int):
    hk, h0, h1, h2 = spec["hair"]
    style = spec["hair_style"]

    # Base crown (y = hy+1 .. hy+6, x = 4..11 -> 3..12)
    for x in range(5, 11):
        px(im, x, hy, hk)
    px(im, 4, hy + 1, hk); px(im, 11, hy + 1, hk)
    for x in range(5, 11):
        px(im, x, hy + 1, h2 if x <= 8 else h1)
    px(im, 3, hy + 2, hk); px(im, 12, hy + 2, hk)
    for x in range(4, 12):
        px(im, x, hy + 2, h2 if x <= 7 else h1)
    for y_off in (3, 4, 5):
        px(im, 2, hy + y_off, hk)
        px(im, 13, hy + y_off, hk)
        for x in range(3, 13):
            col = h1 if x <= 8 else h0
            if y_off == 3 and 5 <= x <= 8:
                col = h2
            px(im, x, hy + y_off, col)
    # Sideburns framing face
    px(im, 3, hy + 6, h1); px(im, 2, hy + 6, hk)
    px(im, 12, hy + 6, h0); px(im, 13, hy + 6, hk)

    if style == "messy_ari":
        # Tousled spikes & forehead bangs
        px(im, 4, hy, h1); px(im, 6, hy - 1, hk); px(im, 9, hy - 1, hk)
        px(im, 4, hy + 6, h1); px(im, 5, hy + 6, h0); px(im, 7, hy + 6, h1)
        px(im, 9, hy + 6, h0); px(im, 11, hy + 6, h0)
        px(im, 6, hy + 7, h0); px(im, 9, hy + 7, h0)
    elif style == "messy_sora":
        # Shaggy chestnut hair + brass goggles resting on forehead
        px(im, 3, hy + 1, h1); px(im, 12, hy + 1, h0)
        px(im, 4, hy + 6, h1); px(im, 6, hy + 6, h0); px(im, 10, hy + 6, h1); px(im, 11, hy + 6, h0)
        # Brass goggles on forehead (hy+4 .. hy+5)
        for x in range(4, 12):
            px(im, x, hy + 4, "am1")
            px(im, x, hy + 5, "am0")
        # Two bright lenses (x=5..6 and x=9..10)
        px(im, 5, hy + 4, "am3"); px(im, 6, hy + 4, "cy2")
        px(im, 5, hy + 5, "cy1"); px(im, 6, hy + 5, "am2")
        px(im, 9, hy + 4, "am3"); px(im, 10, hy + 4, "cy2")
        px(im, 9, hy + 5, "cy1"); px(im, 10, hy + 5, "am2")
        px(im, 7, hy + 5, "am2"); px(im, 8, hy + 5, "am2")  # nose bridge
    elif style == "bun_grey":
        # High neat grey bun on top + parted bangs
        for x in range(6, 10):
            px(im, x, hy - 1, hk)
            px(im, x, hy, h2 if x <= 7 else h1)
        px(im, 5, hy, hk); px(im, 10, hy, hk)
        # Clean side-parted forehead
        px(im, 4, hy + 6, h1); px(im, 5, hy + 6, h1)
        px(im, 10, hy + 6, h0); px(im, 11, hy + 6, h0)
    elif style == "sleek_kael":
        # Combed swept side-part hair + glowing cyan predictive visor over eyes!
        px(im, 4, hy + 1, h2); px(im, 5, hy + 1, h2)
        px(im, 6, hy + 3, h2); px(im, 7, hy + 4, h2); px(im, 8, hy + 5, h2)
        px(im, 4, hy + 6, h2); px(im, 5, hy + 6, h1); px(im, 6, hy + 6, h1)
        px(im, 7, hy + 6, h0); px(im, 11, hy + 6, h0)
        # Glowing cyan predictive visor at hy+7 .. hy+8
        for x in range(4, 12):
            px(im, x, hy + 7, "cy2" if x <= 8 else "cy1")
            px(im, x, hy + 8, "cy0" if x in (4, 11) else "cy1")
        px(im, 5, hy + 7, "cy3"); px(im, 6, hy + 7, "cy3")  # specular visor glint
        px(im, 10, hy + 7, "cy2")
        px(im, 7, hy + 8, "ink"); px(im, 8, hy + 8, "ink")   # bridge notch
    elif style == "cap_coastal":
        # Peaked coastal cap (rf0..rf3) over hair
        ck, c0, c1, c2, c3 = spec["jacket"]
        for x in range(4, 12):
            px(im, x, hy + 1, c3 if x <= 7 else c2)
            px(im, x, hy + 2, c2 if x <= 8 else c1)
            px(im, x, hy + 3, c2 if x <= 7 else c1)
            px(im, x, hy + 4, c1)
        px(im, 7, hy + 3, "co3"); px(im, 8, hy + 3, "co2")   # cap badge
        # Cap visor brim with subtle top highlight & shadow underneath
        for x in range(3, 13):
            px(im, x, hy + 5, c2 if 5 <= x <= 10 else ck)
            px(im, x, hy + 6, c0 if 4 <= x <= 11 else hk)
    elif style == "ponytail":
        # Tied-up hair with soft ponytail tuft peeking at top-right crown
        px(im, 10, hy - 1, hk); px(im, 11, hy - 1, hk)
        px(im, 10, hy, h2); px(im, 11, hy, h1); px(im, 12, hy, hk)
        # Side-swept bangs
        px(im, 4, hy + 6, h1); px(im, 5, hy + 6, h1); px(im, 11, hy + 6, h0)


def draw_human_up(spec: dict, frame: int) -> Image.Image:
    """
    Row 3: Facing UP (Back).
    Real hair/hood/bun/cap + back of jacket/collar/bag (NEVER dark face!).
    """
    im = new_px(FRAME_W, FRAME_H)
    draw_shadow(im, 4, 11, 21, wide_bottom=True)

    dy = 1 if frame in (1, 3) else 0
    hk, h0, h1, h2 = spec["hair"]
    s0, s1, s2, s3 = spec["skin"]
    jk, j0, j1, j2, j3 = spec["jacket"]
    pk, p0, p1 = spec["pants"]
    bk, b1, b2 = spec["shoes"]

    # --- LEGS & SHOES ---
    if frame in (0, 2):
        for lx in (5, 6):
            px(im, lx, 18, p0); px(im, lx, 19, p0)
            px(im, lx, 20, b1); px(im, lx, 21, bk)
        for rx in (9, 10):
            px(im, rx, 18, p0); px(im, rx, 19, p0)
            px(im, rx, 20, b1); px(im, rx, 21, bk)
        for y in (18, 19, 20):
            px(im, 4, y, pk); px(im, 11, y, pk)
            px(im, 7, y, pk); px(im, 8, y, pk)
    elif frame == 1:
        # Left foot forward/down, right foot lifted
        px(im, 4, 18, pk); px(im, 5, 18, p1); px(im, 6, 18, p0); px(im, 7, 18, pk)
        px(im, 4, 19, pk); px(im, 5, 19, p1); px(im, 6, 19, p0); px(im, 7, 19, pk)
        px(im, 4, 20, bk); px(im, 5, 20, b2); px(im, 6, 20, b1); px(im, 7, 20, bk)
        px(im, 5, 21, bk); px(im, 6, 21, bk)
        px(im, 8, 18, pk); px(im, 9, 18, p0); px(im, 10, 18, p0); px(im, 11, 18, pk)
        px(im, 8, 19, bk); px(im, 9, 19, b1); px(im, 10, 19, b1); px(im, 11, 19, bk)
        px(im, 9, 20, bk); px(im, 10, 20, bk)
    else:
        px(im, 8, 18, pk); px(im, 9, 18, p1); px(im, 10, 18, p0); px(im, 11, 18, pk)
        px(im, 8, 19, pk); px(im, 9, 19, p1); px(im, 10, 19, p0); px(im, 11, 19, pk)
        px(im, 8, 20, bk); px(im, 9, 20, b2); px(im, 10, 20, b1); px(im, 11, 20, bk)
        px(im, 9, 21, bk); px(im, 10, 21, bk)
        px(im, 4, 18, pk); px(im, 5, 18, p0); px(im, 6, 18, p0); px(im, 7, 18, pk)
        px(im, 4, 19, bk); px(im, 5, 19, b1); px(im, 6, 19, b1); px(im, 7, 19, bk)
        px(im, 5, 20, bk); px(im, 6, 20, bk)

    # --- BACK OF TORSO & ARMS ---
    ty = 13 + dy
    for y in range(ty, ty + 5):
        px(im, 4, y, jk); px(im, 11, y, jk)
        for x in range(5, 11):
            col = j2 if x <= 7 else j1
            if y == ty + 4:
                col = j0 if spec["coat_long"] else jk
            px(im, x, y, col)
    if spec["coat_long"]:
        for x in range(5, 11):
            px(im, x, ty + 5, jk)
        px(im, 4, ty + 5, jk); px(im, 11, ty + 5, jk)
        px(im, 7, ty + 3, j0); px(im, 7, ty + 4, j0)  # back coat vent

    # Character-specific back details
    if spec["collar_style"] == "hoodie":
        # Draped triangular hood folded onto upper back with subtle cyan trim
        for x in range(4, 12):
            px(im, x, ty, j3 if x <= 7 else j2)
        for x in range(5, 11):
            px(im, x, ty + 1, j2 if x <= 7 else j1)
        px(im, 6, ty + 2, j1); px(im, 7, ty + 2, "cy1"); px(im, 8, ty + 2, "cy1"); px(im, 9, ty + 2, j0)
        px(im, 7, ty + 3, j0); px(im, 8, ty + 3, j0)
    elif spec["collar_style"] == "synapse_coat":
        j4 = spec["jacket"][4]
        for y in range(ty, ty + 5):
            for x in range(5, 11):
                px(im, x, y, j1 if x <= 7 else j0)
        # White geometric SYNAPSE emblem across upper back + cyan center node
        for x in range(5, 11):
            px(im, x, ty, j4 if x in (5, 6, 9, 10) else j3)
        px(im, 6, ty + 1, j4); px(im, 9, ty + 1, j4)
        px(im, 7, ty + 1, "cy2"); px(im, 8, ty + 1, "cy2")
        px(im, 7, ty + 2, j4); px(im, 8, ty + 2, j3)
    elif spec["scarf_style"] == "amber_scarf":
        a0, a1, a2, a3 = spec["accent"]
        for x in range(5, 11):
            px(im, x, ty, a2 if x <= 7 else a1)
        px(im, 6, ty + 1, a1); px(im, 7, ty + 1, a2); px(im, 8, ty + 1, a0)
    elif spec["bag_style"] in ("bandolera", "shoulder_bag"):
        b0, b1_, b2_ = spec["accent"]
        # Strap diagonally across back + bag on hip
        px(im, 5, ty, b2_); px(im, 6, ty + 1, b2_)
        px(im, 7, ty + 2, b1_); px(im, 8, ty + 2, b1_)
        px(im, 9, ty + 3, b2_); px(im, 10, ty + 3, b1_)
        px(im, 9, ty + 4, b1_); px(im, 10, ty + 4, b0)

    # Arms (matching swing of Down view)
    if frame in (0, 2):
        for ax, light in ((3, True), (12, False)):
            ox = 2 if ax == 3 else 13
            px(im, ax, ty, j2 if light else j1)
            px(im, ax, ty + 1, j1 if light else j0)
            px(im, ax, ty + 2, j1 if light else j0)
            px(im, ax, ty + 3, s1)
            px(im, ox, ty, jk); px(im, ox, ty + 1, jk)
            px(im, ox, ty + 2, jk); px(im, ox, ty + 3, jk)
            px(im, ax, ty + 4, jk)
    elif frame == 1:
        px(im, 2, ty, jk); px(im, 3, ty, j1); px(im, 3, ty + 1, j0)
        px(im, 2, ty + 1, jk); px(im, 2, ty + 2, jk); px(im, 3, ty + 2, s1); px(im, 3, ty + 3, jk)
        px(im, 12, ty + 1, j1); px(im, 13, ty + 1, jk)
        px(im, 12, ty + 2, j1); px(im, 13, ty + 2, j2); px(im, 14, ty + 2, jk)
        px(im, 12, ty + 3, s1); px(im, 13, ty + 3, jk); px(im, 12, ty + 4, jk)
    else:
        px(im, 13, ty, jk); px(im, 12, ty, j1); px(im, 12, ty + 1, j0)
        px(im, 13, ty + 1, jk); px(im, 13, ty + 2, jk); px(im, 12, ty + 2, s1); px(im, 12, ty + 3, jk)
        px(im, 3, ty + 1, j2); px(im, 2, ty + 1, jk)
        px(im, 3, ty + 2, j2); px(im, 2, ty + 2, j2); px(im, 1, ty + 2, jk)
        px(im, 3, ty + 3, s2); px(im, 2, ty + 3, jk); px(im, 3, ty + 4, jk)

    # --- BACK OF HEAD (full hair/hat/bun, ZERO face!) ---
    hy = 2 + dy
    for x in range(5, 11):
        px(im, x, hy, hk)
    px(im, 4, hy + 1, hk); px(im, 11, hy + 1, hk)
    for x in range(5, 11):
        px(im, x, hy + 1, h2 if x <= 8 else h1)
    px(im, 3, hy + 2, hk); px(im, 12, hy + 2, hk)
    for x in range(4, 12):
        px(im, x, hy + 2, h2 if x <= 7 else h1)
    for y_off in range(3, 10):
        lx, rx = (2, 13) if y_off <= 7 else (3, 12)
        px(im, lx, hy + y_off, hk)
        px(im, rx, hy + y_off, hk)
        for x in range(lx + 1, rx):
            col = h1 if x <= 7 else h0
            if y_off in (3, 4) and 5 <= x <= 8:
                col = h2
            if y_off == 9:
                col = h0
            px(im, x, hy + y_off, col)
    # Nape / ears / bottom hair edge
    px(im, 2, hy + 8, hk); px(im, 3, hy + 8, s1)
    px(im, 13, hy + 8, hk); px(im, 12, hy + 8, s0)
    for x in range(4, 12):
        px(im, x, hy + 10, hk)

    style = spec["hair_style"]
    if style == "messy_ari":
        px(im, 6, hy - 1, hk); px(im, 9, hy - 1, hk)
        px(im, 4, hy + 9, h1); px(im, 7, hy + 10, h0); px(im, 10, hy + 9, h0)
    elif style == "messy_sora":
        # Goggle strap tucked subtly across back of hair (without splitting head!)
        for x in range(3, 13):
            px(im, x, hy + 5, "sl0" if x in (3, 12) else "wd0")
        px(im, 7, hy + 5, "am1"); px(im, 8, hy + 5, "am1")
    elif style == "bun_grey":
        # Softly sculpted silver-grey hair bun sitting on the upper-back crown (no harsh inner box!)
        for x in range(6, 10):
            px(im, x, hy - 1, hk)
            px(im, x, hy, h2 if x <= 7 else h1)
        px(im, 5, hy, hk); px(im, 10, hy, hk)
        for x in range(6, 10):
            px(im, x, hy + 1, h2 if x <= 7 else h1)
            px(im, x, hy + 2, h1 if x <= 7 else h0)
        px(im, 6, hy + 3, "sl2"); px(im, 7, hy + 3, "sl2"); px(im, 8, hy + 3, "sl2"); px(im, 9, hy + 3, "sl2")
    elif style == "sleek_kael":
        # Clean combed blue-black back hair with subtle temple band
        px(im, 3, hy + 7, "sl1"); px(im, 12, hy + 7, "sl0")
        px(im, 6, hy + 2, h2); px(im, 7, hy + 2, h2)
    elif style == "cap_coastal":
        ck, c0, c1, c2, c3 = spec["jacket"]
        for y_off in (1, 2, 3, 4, 5):
            for x in range(4 if y_off <= 2 else 3, 12 if y_off <= 2 else 13):
                px(im, x, hy + y_off, c2 if x <= 7 else c1)
        for x in range(3, 13):
            px(im, x, hy + 6, ck if x in (3, 4, 11, 12) else c0)
        px(im, 7, hy + 5, "co2"); px(im, 8, hy + 5, "co1")  # cap strap clasp
        px(im, 7, hy + 6, s1); px(im, 8, hy + 6, s0)
    elif style == "ponytail":
        # Distinct chestnut ponytail flowing cleanly from high hair tie down back!
        px(im, 7, hy + 4, "pk1"); px(im, 8, hy + 4, "pk2")  # violet hair tie
        px(im, 6, hy + 5, hk); px(im, 7, hy + 5, h2); px(im, 8, hy + 5, h1); px(im, 9, hy + 5, hk)
        for y_off in (6, 7, 8, 9):
            px(im, 6, hy + y_off, hk); px(im, 9, hy + y_off, hk)
            px(im, 7, hy + y_off, h2 if y_off <= 7 else h1)
            px(im, 8, hy + y_off, h1 if y_off <= 7 else h0)
        px(im, 7, hy + 10, h0); px(im, 8, hy + 10, hk)
        px(im, 7, hy + 11, hk)
    return im


def draw_human_side(spec: dict, frame: int, facing_right: bool = False) -> Image.Image:
    """
    Rows 1 & 2: Real LEFT / RIGHT profile!
    ONLY 1 eye (1x2 px) visible on the front side of the face!
    Real forward/back leg stride & swinging near/far arm.
    """
    im = new_px(FRAME_W, FRAME_H)
    draw_shadow(im, 4, 11, 21, wide_bottom=True)

    dy = 1 if frame in (1, 3) else 0
    hk, h0, h1, h2 = spec["hair"]
    s0, s1, s2, s3 = spec["skin"]
    e0, e1 = spec["eye"]
    jk, j0, j1, j2, j3 = spec["jacket"]
    pk, p0, p1 = spec["pants"]
    bk, b1, b2 = spec["shoes"]

    # Draw facing LEFT first, then flip if facing_right (with top-left lighting preserved on major planes)
    # --- LEGS & SHOES (y = 18..21/22) ---
    if frame in (0, 2):
        # Idle side legs stacked neatly at x=6..9
        for y in (18, 19):
            px(im, 5, y, pk); px(im, 6, y, p1); px(im, 7, y, p1); px(im, 8, y, p0); px(im, 9, y, pk)
        px(im, 5, 20, bk); px(im, 6, 20, b2); px(im, 7, 20, b1); px(im, 8, 20, b1); px(im, 9, 20, bk)
        px(im, 5, 21, bk); px(im, 6, 21, bk); px(im, 7, 21, bk); px(im, 8, 21, bk)
    elif frame == 1:
        # Near leg FORWARD (left: x=4..6, y=18..22), Far leg BACK (right: x=9..11, y=18..21)
        # Far leg back
        px(im, 8, 18, pk); px(im, 9, 18, p0); px(im, 10, 18, pk)
        px(im, 9, 19, pk); px(im, 10, 19, p0); px(im, 11, 19, pk)
        px(im, 9, 20, bk); px(im, 10, 20, b1); px(im, 11, 20, bk)
        px(im, 10, 21, bk); px(im, 11, 21, bk)
        # Near leg forward
        px(im, 5, 18, pk); px(im, 6, 18, p1); px(im, 7, 18, p0); px(im, 8, 18, pk)
        px(im, 4, 19, pk); px(im, 5, 19, p1); px(im, 6, 19, p0); px(im, 7, 19, pk)
        px(im, 4, 20, bk); px(im, 5, 20, b2); px(im, 6, 20, b1); px(im, 7, 20, bk)
        px(im, 4, 21, bk); px(im, 5, 21, b1); px(im, 6, 21, bk)
        px(im, 4, 22, bk); px(im, 5, 22, bk)
    else:  # frame == 3: Far leg FORWARD (x=4..6), Near leg BACK (x=9..11)
        # Far leg forward (darker shade)
        px(im, 4, 19, pk); px(im, 5, 19, p0); px(im, 6, 19, pk)
        px(im, 4, 20, bk); px(im, 5, 20, b1); px(im, 6, 20, bk)
        px(im, 4, 21, bk); px(im, 5, 21, bk)
        # Near leg back (brighter shade)
        px(im, 6, 18, pk); px(im, 7, 18, p1); px(im, 8, 18, p0); px(im, 9, 18, pk)
        px(im, 8, 19, pk); px(im, 9, 19, p1); px(im, 10, 19, p0); px(im, 11, 19, pk)
        px(im, 8, 20, bk); px(im, 9, 20, b2); px(im, 10, 20, b1); px(im, 11, 20, bk)
        px(im, 9, 21, bk); px(im, 10, 21, bk); px(im, 11, 21, bk)

    # --- TORSO (side profile x=5..10, y=ty..ty+4) ---
    ty = 13 + dy
    # Far arm peeking forward in frame 1 (near leg forward -> far arm forward!)
    if frame == 1:
        px(im, 4, ty + 1, jk); px(im, 4, ty + 2, j0); px(im, 3, ty + 2, jk)
        px(im, 4, ty + 3, s1); px(im, 3, ty + 3, jk); px(im, 4, ty + 4, jk)

    for y in range(ty, ty + 5):
        px(im, 4, y, jk); px(im, 10, y, jk)
        for x in range(5, 10):
            col = j2 if x <= 7 else j1
            if y == ty:
                col = j3 if x <= 7 else j2
            elif y == ty + 4:
                col = j0 if spec["coat_long"] else jk
            px(im, x, y, col)
    if spec["coat_long"]:
        for x in range(5, 10):
            px(im, x, ty + 5, jk)
        px(im, 4, ty + 5, jk); px(im, 10, ty + 5, jk)

    # Side collar / hoodie / synapse / scarf / bag
    if spec["collar_style"] == "hoodie":
        # Hood bunched at back of neck (x=8..11) + cyan zip edge at front (x=5)
        px(im, 8, ty, j3); px(im, 9, ty, j2); px(im, 10, ty, j1); px(im, 11, ty, jk)
        px(im, 9, ty + 1, j2); px(im, 10, ty + 1, j0); px(im, 11, ty + 1, jk)
        px(im, 5, ty + 1, "cy1"); px(im, 5, ty + 2, "cy0")
    elif spec["collar_style"] == "synapse_coat":
        j4 = spec["jacket"][4]
        for y in range(ty, ty + 5):
            for x in range(5, 10):
                px(im, x, y, j1 if x <= 7 else j0)
        px(im, 5, ty, j4); px(im, 6, ty, j4); px(im, 7, ty, j3)
        px(im, 5, ty + 1, "cy2"); px(im, 6, ty + 1, j4)
        px(im, 7, ty + 2, j3)
    if spec["scarf_style"] == "amber_scarf":
        a0, a1, a2, a3 = spec["accent"]
        for x in range(4, 11):
            px(im, x, ty, a2 if x <= 7 else a1)
        px(im, 4, ty, a0); px(im, 10, ty, a0)
        px(im, 5, ty + 1, a3); px(im, 6, ty + 1, a2)
        px(im, 4, ty + 1, a1); px(im, 4, ty + 2, a0)  # front scarf tail
    if spec["bag_style"] in ("bandolera", "shoulder_bag"):
        b0, b1_, b2_ = spec["accent"]
        # Strap + satchel resting cleanly on side/hip (x=8..11)
        px(im, 6, ty, b2_); px(im, 7, ty + 1, b2_)
        px(im, 8, ty + 2, b2_); px(im, 9, ty + 2, b1_); px(im, 10, ty + 2, b0)
        px(im, 8, ty + 3, b1_); px(im, 9, ty + 3, b2_); px(im, 10, ty + 3, b0); px(im, 11, ty + 3, jk)
        px(im, 8, ty + 4, b0); px(im, 9, ty + 4, b1_); px(im, 10, ty + 4, b0); px(im, 11, ty + 4, jk)

    # Near Arm (swinging contrapposto!)
    if frame in (0, 2):
        # Hanging straight at side (x=7..8)
        px(im, 6, ty, jk); px(im, 7, ty, j3); px(im, 8, ty, jk)
        px(im, 6, ty + 1, jk); px(im, 7, ty + 1, j2); px(im, 8, ty + 1, jk)
        px(im, 6, ty + 2, jk); px(im, 7, ty + 2, j1); px(im, 8, ty + 2, jk)
        px(im, 6, ty + 3, jk); px(im, 7, ty + 3, s2); px(im, 8, ty + 3, jk)
        px(im, 7, ty + 4, jk)
    elif frame == 1:
        # Near leg forward -> Near arm swings BACK (x=8..10)
        px(im, 7, ty, jk); px(im, 8, ty, j3); px(im, 9, ty, jk)
        px(im, 7, ty + 1, jk); px(im, 8, ty + 1, j2); px(im, 9, ty + 1, jk)
        px(im, 8, ty + 2, jk); px(im, 9, ty + 2, j1); px(im, 10, ty + 2, jk)
        px(im, 8, ty + 3, jk); px(im, 9, ty + 3, s2); px(im, 10, ty + 3, jk)
        px(im, 9, ty + 4, jk)
    else:  # frame == 3: Near leg back -> Near arm swings FORWARD (x=4..6)
        px(im, 6, ty, jk); px(im, 7, ty, j3); px(im, 8, ty, jk)
        px(im, 5, ty + 1, jk); px(im, 6, ty + 1, j3); px(im, 7, ty + 1, j2); px(im, 8, ty + 1, jk)
        px(im, 4, ty + 2, jk); px(im, 5, ty + 2, j2); px(im, 6, ty + 2, j1); px(im, 7, ty + 2, jk)
        px(im, 4, ty + 3, jk); px(im, 5, ty + 3, s2); px(im, 6, ty + 3, jk)
        px(im, 5, ty + 4, jk)

    # --- HEAD & PROFILE FACE (y = 2+dy .. 12+dy) ---
    hy = 2 + dy
    # Profile face x=4..8, ear x=9, back hair x=9..12
    for y_off in (6, 7, 8, 9):
        for x in range(4, 9):
            px(im, x, hy + y_off, s3 if x <= 5 else s2)
    # Front face outline (nose/cheek silhouette)
    px(im, 3, hy + 6, hk); px(im, 3, hy + 7, hk); px(im, 3, hy + 8, hk)
    px(im, 4, hy + 9, hk); px(im, 4, hy + 10, hk)
    for x in range(5, 10):
        px(im, x, hy + 10, s1 if x in (6, 7) else hk)
    # SINGLE 1x2 eye on the facing side (x=5, y=hy+7..hy+8)!
    px(im, 5, hy + 7, e0); px(im, 5, hy + 8, e1)
    # Side hair crown & back of head
    for x in range(5, 11):
        px(im, x, hy, hk)
    px(im, 4, hy + 1, hk); px(im, 11, hy + 1, hk)
    for x in range(5, 11):
        px(im, x, hy + 1, h2 if x <= 7 else h1)
    px(im, 3, hy + 2, hk); px(im, 12, hy + 2, hk)
    for x in range(4, 12):
        px(im, x, hy + 2, h2 if x <= 7 else h1)
    for y_off in (3, 4, 5):
        px(im, 3, hy + y_off, hk); px(im, 12, hy + y_off, hk)
        for x in range(4, 12):
            px(im, x, hy + y_off, h2 if (y_off == 3 and x <= 7) else (h1 if x <= 8 else h0))
    # Side hair & back locks behind ear (x=8..12)
    for y_off in (6, 7, 8, 9):
        px(im, 8, hy + y_off, h1); px(im, 9, hy + y_off, h1); px(im, 10, hy + y_off, h0)
        px(im, 11, hy + y_off, h0 if y_off <= 8 else hk)
        px(im, 12, hy + y_off, hk if y_off <= 8 else None)
    px(im, 8, hy + 8, s2); px(im, 9, hy + 8, s1)  # visible ear!
    px(im, 10, hy + 10, hk)

    style = spec["hair_style"]
    if style == "messy_ari":
        px(im, 4, hy + 6, h1); px(im, 5, hy + 6, h0)
        px(im, 6, hy - 1, hk); px(im, 9, hy - 1, hk); px(im, 12, hy + 4, h1); px(im, 13, hy + 4, hk)
    elif style == "messy_sora":
        # Brass goggles on forehead in profile!
        px(im, 3, hy + 4, "am1"); px(im, 4, hy + 4, "am3"); px(im, 5, hy + 4, "cy2"); px(im, 6, hy + 4, "am1")
        px(im, 3, hy + 5, "am0"); px(im, 4, hy + 5, "cy1"); px(im, 5, hy + 5, "am2"); px(im, 6, hy + 5, "am0")
        for x in range(7, 12):
            px(im, x, hy + 5, "am0")
    elif style == "bun_grey":
        # Grey bun sticking cleanly out the back!
        px(im, 12, hy + 4, hk); px(im, 13, hy + 4, hk)
        px(im, 12, hy + 5, h2); px(im, 13, hy + 5, h1); px(im, 14, hy + 5, hk)
        px(im, 12, hy + 6, h1); px(im, 13, hy + 6, h0); px(im, 14, hy + 6, hk)
        px(im, 12, hy + 7, hk); px(im, 13, hy + 7, hk)
    elif style == "sleek_kael":
        # Sleek predictive cyan visor wrapping over the 1 visible eye!
        px(im, 3, hy + 7, "cy1"); px(im, 4, hy + 7, "cy3"); px(im, 5, hy + 7, "cy2"); px(im, 6, hy + 7, "cy1")
        px(im, 3, hy + 8, "cy0"); px(im, 4, hy + 8, "cy2"); px(im, 5, hy + 8, "cy1"); px(im, 6, hy + 8, "cy0")
        px(im, 7, hy + 7, "sl0"); px(im, 8, hy + 7, "sl0")
    elif style == "cap_coastal":
        # Peaked coastal cap with brim jutting LEFT (x=1..5)!
        ck, c0, c1, c2, c3 = spec["jacket"]
        for y_off in (1, 2, 3, 4):
            for x in range(4, 12):
                px(im, x, hy + y_off, c3 if (y_off <= 2 and x <= 7) else (c2 if x <= 8 else c1))
        for x in range(1, 12):
            px(im, x, hy + 5, ck if x in (1, 11) else c0)
        for x in range(2, 6):
            px(im, x, hy + 6, c1 if x == 3 else c0)
        px(im, 1, hy + 6, ck)
    elif style == "ponytail":
        # Chestnut ponytail flowing off the back of head!
        px(im, 11, hy + 4, "pk1")
        px(im, 12, hy + 4, hk); px(im, 13, hy + 4, hk)
        px(im, 12, hy + 5, h2); px(im, 13, hy + 5, h1); px(im, 14, hy + 5, hk)
        px(im, 12, hy + 6, h1); px(im, 13, hy + 6, h0); px(im, 14, hy + 6, hk)
        px(im, 12, hy + 7, hk); px(im, 13, hy + 7, h0); px(im, 14, hy + 7, hk)
        px(im, 13, hy + 8, hk)

    if facing_right:
        im = mirror_x(im)
    return im


# =============================================================================
# DRONE RENDERER (pc2089_dron_v2.png) — 16x24 native, 4 directions x 4 hover frames
# =============================================================================
def draw_drone_frame(direction: int, frame: int) -> Image.Image:
    """
    Compact coastal hovering drone:
      - Smooth hover bobbing across 4 frames (dy = 0, -1, 0, +1)
      - Ground shadow pulses gently in sync with hover altitude
      - Bright glowing cyan lens facing Down (row 0), Left (row 1), Right (row 2)
      - Rear cooling grille & micro thruster lights in Up (row 3)
    """
    im = new_px(FRAME_W, FRAME_H)
    bob = (0, -1, 0, 1)[frame]
    # Shadow narrows slightly & softens when drone rises (bob == -1), widens when lower
    if bob == -1:
        for x in range(5, 11):
            px(im, x, 21, "sh_soft" if x in (5, 10) else "sh_hard")
        for x in range(6, 10):
            px(im, x, 22, "sh_soft")
    else:
        draw_shadow(im, 4, 11, 21, wide_bottom=True)

    cy_pulse = ("cy2", "cy3", "cy2", "cy1")[frame]
    cy_rim = ("cy1", "cy2", "cy1", "cy0")[frame]
    cy_top = 8 + bob

    # Antenna mast
    px(im, 10 if direction != 2 else 5, cy_top - 2, "sl3")
    px(im, 10 if direction != 2 else 5, cy_top - 1, "cy2" if frame % 2 == 1 else "sl2")

    # Compact rounded hull (10px wide: x=3..12, 7px tall: cy_top..cy_top+6)
    for x in range(5, 11):
        px(im, x, cy_top, "ink")
        px(im, x, cy_top + 6, "ink")
    for x in (4, 11):
        px(im, x, cy_top + 1, "ink")
        px(im, x, cy_top + 5, "ink")
    for y in range(cy_top + 2, cy_top + 5):
        px(im, 3, y, "ink"); px(im, 12, y, "ink")

    # Metallic body shading (top-left light!)
    for y in range(cy_top + 1, cy_top + 6):
        x0 = 5 if y in (cy_top + 1, cy_top + 5) else 4
        x1 = 10 if y in (cy_top + 1, cy_top + 5) else 11
        for x in range(x0, x1 + 1):
            if y == cy_top + 1:
                col = "co3" if x <= 8 else "sl4"
            elif y == cy_top + 2:
                col = "sl4" if x <= 7 else "sl3"
            elif y == cy_top + 3:
                col = "rf2" if x <= 7 else "rf1"
            elif y == cy_top + 4:
                col = "sl2" if x <= 8 else "sl1"
            else:
                col = "sl1" if x <= 7 else "sl0"
            px(im, x, y, col)

    # Side stabilizer thrusters (x=2,13) + subtle cyan hover exhaust
    px(im, 2, cy_top + 3, "ink"); px(im, 3, cy_top + 3, "sl3"); px(im, 3, cy_top + 4, "cy1")
    px(im, 13, cy_top + 3, "ink"); px(im, 12, cy_top + 3, "sl2"); px(im, 12, cy_top + 4, "cy1")
    px(im, 3, cy_top + 5, "cy0"); px(im, 12, cy_top + 5, "cy0")
    px(im, 7, cy_top + 7, "cy_glow"); px(im, 8, cy_top + 7, "cy_glow")

    if direction == 0:  # DOWN: Front bright cyan optic lens centered
        for x in (6, 7, 8, 9):
            px(im, x, cy_top + 2, "ink")
            px(im, x, cy_top + 5, "ink")
        px(im, 5, cy_top + 3, "ink"); px(im, 10, cy_top + 3, "ink")
        px(im, 5, cy_top + 4, "ink"); px(im, 10, cy_top + 4, "ink")
        px(im, 6, cy_top + 3, cy_rim); px(im, 7, cy_top + 3, "cy3"); px(im, 8, cy_top + 3, cy_pulse); px(im, 9, cy_top + 3, "cy0")
        px(im, 6, cy_top + 4, "cy1"); px(im, 7, cy_top + 4, cy_pulse); px(im, 8, cy_top + 4, "cy1"); px(im, 9, cy_top + 4, "cy0")
    elif direction == 1:  # LEFT: Lens on left edge, coastal fin & vent on right
        px(im, 3, cy_top + 2, "ink"); px(im, 3, cy_top + 5, "ink")
        px(im, 4, cy_top + 2, "cy0"); px(im, 5, cy_top + 2, "ink")
        px(im, 4, cy_top + 3, "cy3"); px(im, 5, cy_top + 3, cy_pulse)
        px(im, 4, cy_top + 4, cy_pulse); px(im, 5, cy_top + 4, "cy0")
        px(im, 6, cy_top + 3, "ink"); px(im, 6, cy_top + 4, "ink")
        # Rear exhaust/vent on right
        px(im, 9, cy_top + 3, "sl0"); px(im, 10, cy_top + 3, "am1" if frame % 2 == 0 else "am2")
        px(im, 9, cy_top + 4, "sl0"); px(im, 10, cy_top + 4, "sl0")
    elif direction == 2:  # RIGHT: Lens on right edge, vent on left
        px(im, 12, cy_top + 2, "ink"); px(im, 12, cy_top + 5, "ink")
        px(im, 11, cy_top + 2, "cy0"); px(im, 10, cy_top + 2, "ink")
        px(im, 11, cy_top + 3, "cy3"); px(im, 10, cy_top + 3, cy_pulse)
        px(im, 11, cy_top + 4, cy_pulse); px(im, 10, cy_top + 4, "cy0")
        px(im, 9, cy_top + 3, "ink"); px(im, 9, cy_top + 4, "ink")
        px(im, 5, cy_top + 3, "am1" if frame % 2 == 0 else "am2"); px(im, 6, cy_top + 3, "sl0")
        px(im, 5, cy_top + 4, "sl0"); px(im, 6, cy_top + 4, "sl0")
    else:  # UP: Rear cooling grille & dual thruster LEDs (NO front lens)
        for y in (cy_top + 2, cy_top + 4):
            for x in range(6, 10):
                px(im, x, y, "sl0")
        px(im, 6, cy_top + 3, "am2" if frame % 2 == 0 else "am1")
        px(im, 7, cy_top + 3, "sl1"); px(im, 8, cy_top + 3, "sl1")
        px(im, 9, cy_top + 3, "am2" if frame % 2 == 0 else "am1")

    return im


# =============================================================================
# SHEET ASSEMBLY & INSPECTION PREVIEW
# =============================================================================
def build_human_sheet(spec: dict) -> Image.Image:
    sheet_native = new_px(FRAME_W * 4, FRAME_H * 4)
    for col in range(4):
        sheet_native.paste(draw_human_down(spec, col), (col * FRAME_W, 0 * FRAME_H))
        sheet_native.paste(draw_human_side(spec, col, facing_right=False), (col * FRAME_W, 1 * FRAME_H))
        sheet_native.paste(draw_human_side(spec, col, facing_right=True), (col * FRAME_W, 2 * FRAME_H))
        sheet_native.paste(draw_human_up(spec, col), (col * FRAME_W, 3 * FRAME_H))
    return scale_2x(sheet_native)


def build_drone_sheet() -> Image.Image:
    sheet_native = new_px(FRAME_W * 4, FRAME_H * 4)
    for row in range(4):
        for col in range(4):
            sheet_native.paste(draw_drone_frame(row, col), (col * FRAME_W, row * FRAME_H))
    return scale_2x(sheet_native)


def build_preview(sheets: list[tuple[str, Image.Image]]):
    """Creates a 4x NEAREST inspection sheet over cobble & grass swatches for clear visual QA."""
    # Each sheet is 128x192 (2x). We show them at 2x of that = 4x native (256x384 per sheet)
    # Arranged in 4 columns x 2 rows with dark slate + grass split background!
    cell_w, cell_h = 256, 384
    pad = 24
    cols = 4
    rows = 2
    W = cols * cell_w + (cols + 1) * pad
    H = rows * (cell_h + 28) + pad
    canvas = Image.new("RGBA", (W, H), c("sl1"))
    draw = ImageDraw.Draw(canvas)

    for idx, (label, sh2x) in enumerate(sheets):
        r = idx // cols
        col_i = idx % cols
        x0 = pad + col_i * (cell_w + pad)
        y0 = pad + r * (cell_h + 28)
        # Split background: upper rows on coastal slate cobble, lower rows on nocturnal grass
        draw.rectangle([x0, y0, x0 + cell_w - 1, y0 + cell_h // 2 - 1], fill=c("sl2"))
        draw.rectangle([x0, y0 + cell_h // 2, x0 + cell_w - 1, y0 + cell_h - 1], fill=c("gr2"))
        # Subtle frame grid lines (at 4x scale: 64x96 per cell)
        for gx in range(1, 4):
            draw.line([x0 + gx * 64, y0, x0 + gx * 64, y0 + cell_h], fill=c("sh_soft"), width=1)
        for gy in range(1, 4):
            draw.line([x0, y0 + gy * 96, x0 + cell_w, y0 + gy * 96], fill=c("sh_soft"), width=1)
        sh4x = sh2x.resize((sh2x.width * 2, sh2x.height * 2), Image.Resampling.NEAREST)
        canvas.alpha_composite(sh4x, (x0, y0))
        draw.text((x0 + 4, y0 + cell_h + 6), label, fill=c("co4"))

    canvas.save(PREVIEW_PATH)
    print(f"Saved inspection preview: {PREVIEW_PATH} ({canvas.size})")


def main():
    os.makedirs(OUT_DIR, exist_ok=True)
    generated = []

    for key in ("ari", "sora", "rosario", "kael", "ciudadano_a", "ciudadano_b"):
        spec = CHARS[key]
        sheet = build_human_sheet(spec)
        out_path = os.path.join(OUT_DIR, spec["file"])
        sheet.save(out_path)
        print(f"Generated {out_path} {sheet.size}")
        generated.append((f"{spec['label']} ({spec['file']})", sheet))

    drone_sheet = build_drone_sheet()
    drone_path = os.path.join(OUT_DIR, "pc2089_dron_v2.png")
    drone_sheet.save(drone_path)
    print(f"Generated {drone_path} {drone_sheet.size}")
    generated.append(("Dron (pc2089_dron_v2.png)", drone_sheet))

    build_preview(generated)


if __name__ == "__main__":
    main()
