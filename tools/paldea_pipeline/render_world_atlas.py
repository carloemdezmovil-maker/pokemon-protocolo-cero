#!/usr/bin/env python3
"""
Renders crisp 1:1 visual audit previews of all Paldea 2089 maps (exteriors + interiors)
directly from LA BASE DE SKY/Data/Map100..128.rxdata, Data/Tilesets.rxdata, and our bespoke
PC2089_*.png tilesets + pc2089_*.png animated characters!
"""

import json
import os
import subprocess
import sys
from PIL import Image, ImageDraw, ImageFilter, ImageFont

REPO = "/home/antigravity/pokemon-protocolo-cero"
LBDS = os.path.join(REPO, "LA BASE DE SKY")
ART_DIR = "/home/antigravity/.gemini/jetski/brain/v1/default/jetski_remote_agents_3p_devbox/5aef03a7-ad99-468a-a07a-2b47e63ee3d7"
OUT_DIR = os.path.join(ART_DIR, "paldea_2089_renders")
os.makedirs(OUT_DIR, exist_ok=True)

RUBY_DUMPER = r'''
require "json"
require "/home/antigravity/pokemon-protocolo-cero/tools/paldea_pipeline/paldea_map_lib"
lbds = PaldeaBuilder::LBDS
mi = Marshal.load(File.binread(File.join(lbds, "Data/MapInfos.rxdata")))
manifest = PaldeaBuilder::MANIFEST
out = {}
(100..128).each do |id|
  p = File.join(lbds, format("Data/Map%03d.rxdata", id))
  next unless File.exist?(p)
  m = Marshal.load(File.binread(p))
  ts_meta = manifest["tilesets"][m.tileset_id.to_s]
  evs = m.events.values.map do |e|
    g = e.pages[0].graphic
    { name: e.name, x: e.x, y: e.y, sprite: g.character_name, dir: g.direction }
  end
  out[id.to_s] = {
    id: id,
    name: mi[id] ? mi[id].name : "Map#{id}",
    width: m.width,
    height: m.height,
    tileset_id: m.tileset_id,
    tileset_name: ts_meta ? ts_meta["tileset_name"] : "",
    raw: m.data.raw,
    events: evs
  }
end
puts JSON.generate(out)
'''

raw_json = subprocess.check_output(["ruby", "-e", RUBY_DUMPER], text=True)
maps_data = json.loads(raw_json)

ts_cache = {}
ch_cache = {}

try:
    font_h = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 20)
    font_s = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf", 13)
except Exception:
    font_h = ImageFont.load_default()
    font_s = ImageFont.load_default()

ACCENTS = {
    30: (0, 229, 255, 255),
    31: (255, 145, 40, 255),
    32: (255, 64, 190, 255),
    33: (130, 232, 255, 255),
    34: (72, 235, 165, 255),
    35: (90, 225, 255, 255),
    36: (190, 215, 255, 255),
}


def get_ts(name: str):
    if name not in ts_cache:
        p = os.path.join(LBDS, "Graphics/Tilesets", name + ".png")
        ts_cache[name] = Image.open(p).convert("RGBA") if os.path.exists(p) else None
    return ts_cache[name]


def get_char(name: str):
    if not name:
        return None
    if name not in ch_cache:
        p = os.path.join(LBDS, "Graphics/Characters", name + ".png")
        ch_cache[name] = Image.open(p).convert("RGBA") if os.path.exists(p) else None
    return ch_cache[name]


def render_map(m: dict) -> Image.Image:
    w, h = m["width"], m["height"]
    raw = m["raw"]
    ts_img = get_ts(m["tileset_name"])
    hh = 42
    base = Image.new("RGBA", (w * 32, h * 32), (10, 14, 22, 255))
    ls = w * h

    if ts_img is not None:
        for z in range(3):
            bz = z * ls
            for y in range(h):
                ro = bz + y * w
                for x in range(w):
                    tid = raw[ro + x]
                    if tid >= 384:
                        idx = tid - 384
                        tx, ty = (idx % 8) * 32, (idx // 8) * 32
                        if ty + 32 <= ts_img.height and tx + 32 <= ts_img.width:
                            base.alpha_composite(ts_img.crop((tx, ty, tx + 32, ty + 32)), (x * 32, y * 32))

    # Draw living NPCs & patrol drones sorted by y
    row_map = {2: 0, 4: 1, 6: 2, 8: 3}
    for ev in sorted(m.get("events", []), key=lambda e: e["y"]):
        sheet = get_char(ev["sprite"])
        if sheet is None:
            continue
        fw, fh = sheet.width // 4, sheet.height // 4
        row = row_map.get(ev["dir"], 0)
        frame = sheet.crop((0, row * fh, fw, (row + 1) * fh))
        px = ev["x"] * 32 + (32 - fw) // 2
        py = (ev["y"] + 1) * 32 - fh
        if 0 <= px < base.width and 0 <= py < base.height:
            base.alpha_composite(frame, (px, py))

    out = Image.new("RGBA", (w * 32, h * 32 + hh), (10, 14, 22, 255))
    out.alpha_composite(base, (0, hh))
    accent = ACCENTS.get(m["tileset_id"], (0, 229, 255, 255))
    d = ImageDraw.Draw(out)
    d.rectangle([0, 0, w * 32, hh], fill=(9, 13, 22, 255))
    d.line([0, hh - 2, w * 32, hh - 2], fill=accent, width=2)
    npc_cnt = sum(1 for e in m.get("events", []) if e["sprite"])
    d.text((12, 5), f"Map{m['id']:03d} — {m['name']} ({w}x{h})", fill=accent, font=font_h)
    d.text((12, 26), f"Tileset: {m['tileset_name']} · {npc_cnt} NPCs/Drones", fill=(180, 200, 220, 255), font=font_s)
    return out


rendered = {}
for sid in sorted(maps_data.keys(), key=int):
    m = maps_data[sid]
    im = render_map(m)
    out_path = os.path.join(OUT_DIR, f"map{int(sid):03d}.png")
    im.save(out_path)
    rendered[int(sid)] = im
print(f"Rendered {len(rendered)} Paldea 2089 maps into {OUT_DIR}")

# Copy key showcase towns directly to ART_DIR for gallery embedding!
HERO_MAPS = {
    100: "paldea2089_cabo_remache.png",
    105: "paldea2089_neo_mesagosa.png",
    111: "paldea2089_fundicion_cinder.png",
    115: "paldea2089_leudal_neon.png",
    120: "paldea2089_pico_crio.png",
    124: "paldea2089_enclave_raiz.png",
    127: "paldea2089_crater_cero.png",
}
for mid, fn in HERO_MAPS.items():
    if mid in rendered:
        rendered[mid].save(os.path.join(ART_DIR, fn))


def make_sheet(ids, cols, cell_w, cell_h, out_fn, title):
    rows = (len(ids) + cols - 1) // cols
    th = 48
    canvas = Image.new("RGBA", (cols * cell_w, rows * cell_h + th), (8, 11, 18, 255))
    d = ImageDraw.Draw(canvas)
    d.rectangle([0, 0, canvas.width, th], fill=(10, 15, 24, 255))
    d.line([0, th - 2, canvas.width, th - 2], fill=(0, 229, 255, 255), width=2)
    d.text((16, 12), title, fill=(0, 229, 255, 255), font=font_h)
    for idx, mid in enumerate(ids):
        if mid not in rendered:
            continue
        im = rendered[mid].copy()
        im.thumbnail((cell_w - 16, cell_h - 16), Image.Resampling.LANCZOS)
        r, c = idx // cols, idx % cols
        ox = c * cell_w + (cell_w - im.width) // 2
        oy = th + r * cell_h + (cell_h - im.height) // 2
        canvas.alpha_composite(im, (ox, oy))
    p = os.path.join(ART_DIR, out_fn)
    canvas.save(p)
    print("Saved sheet:", p, canvas.size)


# Contact sheet 1: All 6 Routes & Access
make_sheet([104, 110, 114, 119, 123, 126], 3, 560, 440, "paldea2089_rutas_sheet.png",
           "PALDEA 2089 — TODAS LAS RUTAS TEMÁTICAS (Autovía Solar · Cañón Cobre · Viaducto Levante · Sierra Silicio · Senda Desconectada · Acceso Cráter)")

# Contact sheet 2: Key Interiors (8 showcase rooms)
make_sheet([101, 102, 106, 107, 108, 112, 116, 121, 125, 128], 5, 420, 360, "paldea2089_interiores_sheet.png",
           "PALDEA 2089 — INTERIORES TEMÁTICOS (Casa Ari · Taller Sora · Clínica · Torre SYNAPSE · Estadios · Cámara Crio · Invernadero · Estadio Cero)")
