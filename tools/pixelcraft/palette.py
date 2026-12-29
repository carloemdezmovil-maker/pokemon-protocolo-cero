#!/usr/bin/env python3
"""
PixelCraft 16x16 — Unified Native Pixel-Art Engine for Pokemon: Protocolo Cero
------------------------------------------------------------------------------
Enforces strict 16x16 native pixel art (scaled 2x NEAREST to 32x32 for RMXP/Essentials):
  - ZERO mixels (every brick, leaf, plank, character eye, and curb shares the exact same pixel grid)
  - ZERO blurry gradients or LANCZOS downscaling
  - Unified hue-shifted adult cyberpunk palette with selective outlines (sel-out)
  - Consistent top-left lighting & bottom-right cast ambient-occlusion shadows
"""

from PIL import Image

# =============================================================================
# MASTER HUE-SHIFTED CYBERPUNK 2089 PALETTE (adult, grounded, atmospheric)
# Shadows shift cool midnight-indigo; highlights shift crisp & luminous.
# =============================================================================
PAL = {
    # Ink & Shadows (never harsh #000000)
    "ink":      (20, 24, 36, 255),     # #141824 deepest outline
    "ink_warm": (30, 22, 28, 255),     # #1e161c warm outline for wood/brick
    "ink_leaf": (14, 28, 32, 255),     # #0e1c20 foliage outline
    "sh_hard":  (14, 18, 30, 145),     # cast drop shadow (translucent)
    "sh_soft":  (14, 18, 30, 82),      # ambient occlusion shadow
    "void":     (16, 20, 30, 255),     # interior void margin

    # Cool Slate Cobble & Wet Asphalt Ramp (6 steps: 0 darkest -> 5 brightest)
    "sl0": (26, 32, 46, 255),
    "sl1": (36, 44, 62, 255),
    "sl2": (49, 60, 82, 255),
    "sl3": (66, 80, 106, 255),
    "sl4": (88, 105, 134, 255),
    "sl5": (118, 138, 168, 255),

    # Weathered Concrete / Plaster Wall Ramp (5 steps - warm grey contrast!)
    "co0": (40, 38, 48, 255),
    "co1": (58, 56, 68, 255),
    "co2": (80, 78, 92, 255),
    "co3": (108, 106, 122, 255),
    "co4": (142, 140, 156, 255),

    # Industrial Brick / Terracotta Rust Ramp (5 steps - warm architectural soul!)
    "br0": (48, 26, 34, 255),
    "br1": (74, 40, 46, 255),
    "br2": (106, 58, 60, 255),
    "br3": (142, 82, 76, 255),
    "br4": (176, 114, 98, 255),

    # Patina Blue-Teal Steel Roof Ramp (5 steps - coastal modern metal!)
    "rf0": (22, 36, 52, 255),
    "rf1": (33, 56, 76, 255),
    "rf2": (47, 82, 106, 255),
    "rf3": (68, 114, 142, 255),
    "rf4": (104, 156, 182, 255),

    # Nocturnal Pine / Hedge / Coastal Grass Ramp (5 steps)
    "gr0": (18, 34, 38, 255),
    "gr1": (27, 52, 54, 255),
    "gr2": (39, 75, 72, 255),
    "gr3": (56, 104, 92, 255),
    "gr4": (84, 140, 118, 255),

    # Warm Timber / Oak Plank / Crates Ramp (5 steps)
    "wd0": (42, 27, 24, 255),
    "wd1": (68, 44, 34, 255),
    "wd2": (98, 66, 48, 255),
    "wd3": (132, 92, 66, 255),
    "wd4": (168, 126, 94, 255),

    # Midnight Coastal Sea Ramp (5 steps)
    "wa0": (16, 29, 50, 255),
    "wa1": (23, 46, 76, 255),
    "wa2": (34, 68, 106, 255),
    "wa3": (54, 102, 144, 255),
    "wa4": (110, 168, 202, 255),

    # Controlled Emissive Accents (cyberpunk glow without cheap MS-Paint saturation)
    "cy0": (26, 92, 120, 255),
    "cy1": (48, 164, 198, 255),
    "cy2": (104, 224, 245, 255),
    "cy3": (208, 248, 255, 255),
    "cy_glow": (68, 208, 238, 52),
    "cy_beam": (88, 215, 245, 42),

    "am0": (118, 56, 26, 255),
    "am1": (186, 104, 38, 255),
    "am2": (236, 168, 72, 255),
    "am3": (255, 232, 164, 255),
    "am_glow": (244, 172, 72, 48),
    "am_beam": (250, 196, 98, 44),

    "pk0": (108, 28, 52, 255),
    "pk1": (178, 52, 86, 255),
    "pk2": (238, 96, 128, 255),
    "pk3": (255, 186, 204, 255),
    "pk_glow": (238, 92, 130, 48),

    # Skin & Hair for 16x24 Characters
    "sk0": (132, 84, 72, 255),
    "sk1": (184, 128, 104, 255),
    "sk2": (224, 172, 140, 255),
    "sk3": (246, 206, 176, 255),
    "hr_dk": (28, 32, 46, 255),
    "hr_br": (86, 56, 44, 255),
    "hr_gr": (152, 158, 172, 255),
}


def c(name):
    return PAL[name] if isinstance(name, str) else name


def new_px(w: int, h: int, fill=(0, 0, 0, 0)) -> Image.Image:
    return Image.new("RGBA", (w, h), c(fill))


def scale_2x(im: Image.Image) -> Image.Image:
    """Strict 2x NEAREST upscale: 16x16 native -> 32x32 RMXP tile. ZERO blur, ZERO mixels."""
    return im.resize((im.width * 2, im.height * 2), Image.Resampling.NEAREST)


def blend_px(dst: Image.Image, x: int, y: int, col):
    if x < 0 or y < 0 or x >= dst.width or y >= dst.height:
        return
    r, g, b, a = c(col)
    if a == 255:
        dst.putpixel((x, y), (r, g, b, 255))
    elif a > 0:
        dr, dg, db, da = dst.getpixel((x, y))
        af = a / 255.0
        if da == 0:
            dst.putpixel((x, y), (r, g, b, a))
        else:
            nr = int(r * af + dr * (1.0 - af))
            ng = int(g * af + dg * (1.0 - af))
            nb = int(b * af + db * (1.0 - af))
            na = min(255, int(a + da * (1.0 - af)))
            dst.putpixel((x, y), (nr, ng, nb, na))


def fill_rect(im: Image.Image, x0: int, y0: int, w: int, h: int, col):
    cc = c(col)
    for y in range(y0, y0 + h):
        for x in range(x0, x0 + w):
            blend_px(im, x, y, cc)


def hline(im: Image.Image, x0: int, x1: int, y: int, col):
    cc = c(col)
    for x in range(x0, x1 + 1):
        blend_px(im, x, y, cc)


def vline(im: Image.Image, x: int, y0: int, y1: int, col):
    cc = c(col)
    for y in range(y0, y1 + 1):
        blend_px(im, x, y, cc)


def box_outline(im: Image.Image, x0: int, y0: int, w: int, h: int, col):
    hline(im, x0, x0 + w - 1, y0, col)
    hline(im, x0, x0 + w - 1, y0 + h - 1, col)
    vline(im, x0, y0, y0 + h - 1, col)
    vline(im, x0 + w - 1, y0, y0 + h - 1, col)


def hash2(x: int, y: int, seed: int = 0) -> int:
    n = (x * 374761393 + y * 668265263 + seed * 1442695041) & 0xFFFFFFFF
    n = ((n ^ (n >> 13)) * 1274126177) & 0xFFFFFFFF
    return (n ^ (n >> 16)) & 0xFFFFFFFF


def draw_pixel_glow(im: Image.Image, cx: int, cy: int, radius: int, col):
    """Dithered circular pixel light pool (reads like authentic 16-bit lighting, not blurry smudge)."""
    r, g, b, base_a = c(col)
    for dy in range(-radius, radius + 1):
        for dx in range(-radius, radius + 1):
            d2 = dx * dx + dy * dy
            if d2 <= radius * radius:
                dist_f = (d2 ** 0.5) / max(1, radius)
                if dist_f < 0.45:
                    a = base_a
                elif dist_f < 0.78:
                    a = int(base_a * 0.62)
                else:
                    # Ordered checkerboard dither on outer edge!
                    if (dx + dy) % 2 != 0:
                        continue
                    a = int(base_a * 0.36)
                blend_px(im, cx + dx, cy + dy, (r, g, b, a))


def draw_bricks(im: Image.Image, x0: int, y0: int, w: int, h: int, ramp=("br0", "br1", "br2", "br3"), seed=1):
    """Hand-pixeled staggered brick courses with top-left highlight and recessed mortar."""
    fill_rect(im, x0, y0, w, h, ramp[0])
    for row_i, y in enumerate(range(y0, y0 + h, 4)):
        bh = min(3, y0 + h - y)
        if bh <= 0:
            break
        offset = (row_i % 2) * 4
        x = x0 - offset
        while x < x0 + w:
            bx0 = max(x0, x)
            bx1 = min(x0 + w - 1, x + 6)
            if bx1 >= bx0:
                hv = hash2(x, y, seed) % 10
                body = ramp[2] if hv > 2 else ramp[1]
                hi = ramp[3] if hv > 6 else ramp[2]
                fill_rect(im, bx0, y, bx1 - bx0 + 1, bh, body)
                hline(im, bx0, bx1, y, hi)
                if bh >= 3:
                    hline(im, bx0, bx1, y + 2, ramp[1])
            x += 8


def draw_corrugated_roof(im: Image.Image, x0: int, y0: int, w: int, h: int, ramp=("rf0", "rf1", "rf2", "rf3", "rf4")):
    """Sloped cyberpunk corrugated metal roof with rib highlights, ridge cap, and eave shadow."""
    # Top ridge cap
    fill_rect(im, x0, y0, w, 2, ramp[4])
    hline(im, x0, x0 + w - 1, y0, ramp[0])
    # Main ribbed slope
    for x in range(x0, x0 + w):
        rib = (x - x0) % 4
        for y in range(y0 + 2, y0 + h - 2):
            prog = (y - y0) / max(1, h)
            if rib == 0:
                col = ramp[0]
            elif rib == 1:
                col = ramp[3] if prog < 0.55 else ramp[2]
            elif rib == 2:
                col = ramp[2] if prog < 0.7 else ramp[1]
            else:
                col = ramp[1]
            blend_px(im, x, y, col)
    # Thick gutter eave at bottom
    hline(im, x0, x0 + w - 1, y0 + h - 2, ramp[3])
    hline(im, x0, x0 + w - 1, y0 + h - 1, ramp[0])


def draw_window(im: Image.Image, x0: int, y0: int, w: int, h: int, glow=("am0", "am1", "am2", "am3"), frame="sl0"):
    """Recessed window with frame, sill, diagonal glass shine, and warm/cyan interior glow."""
    fill_rect(im, x0, y0, w, h, frame)
    # Inner glass
    iw, ih = w - 2, h - 2
    for dy in range(ih):
        for dx in range(iw):
            # Subtle vertical glow gradient (warmer/brighter toward bottom-center)
            if (dx + dy) == 1 or (dx == 1 and dy == 0):
                col = glow[3]
            elif dy >= ih - 2:
                col = glow[2]
            elif dy == 0:
                col = glow[0]
            else:
                col = glow[1]
            blend_px(im, x0 + 1 + dx, y0 + 1 + dy, col)
    # Mullion bar if wide
    if w >= 8:
        vline(im, x0 + w // 2, y0 + 1, y0 + h - 2, frame)
    if h >= 7:
        hline(im, x0 + 1, x0 + w - 2, y0 + h // 2, frame)
    # Bottom stone/metal sill with highlight
    hline(im, x0 - 1, x0 + w, y0 + h, "sl3")
    hline(im, x0 - 1, x0 + w, y0 + h + 1, "sh_hard")
