#!/usr/bin/env python3
"""
Builds Map100 (Cabo Remache v2 — 30x24) and Map101 (Casa de Ari v2 — 16x12 framed 12x10 room)
using our strict native 16x16 (scaled 2x NEAREST -> 32x32) tilesets TS 38 & TS 39 and 16x24
4-direction sprites, writes valid RGSS1 .rxdata files via Ruby, registers TS 38/39 in
Tilesets.rxdata, and renders an exact @MicalOwO-style 2x2 in-game camera (16x12 tiles) showcase!
"""

import json
import os
import subprocess
import sys
from PIL import Image, ImageDraw

REPO = "/home/antigravity/pokemon-protocolo-cero"
LBDS = os.path.join(REPO, "LA BASE DE SKY")
OUT_TS = os.path.join(LBDS, "Graphics/Tilesets")
OUT_CH = os.path.join(LBDS, "Graphics/Characters")
ART_DIR = "/home/antigravity/.gemini/jetski/brain/v1/default/jetski_remote_agents_3p_devbox/5aef03a7-ad99-468a-a07a-2b47e63ee3d7"

sys.path.insert(0, os.path.join(REPO, "tools/pixelcraft"))
from palette import hash2
from tileset_cabo_remache import build_cabo_remache_tileset
from tileset_interior_home import build_interior_home_tileset

# 1. Build/ensure fresh TS 38 & TS 39 PNGs + metadata
m38, _ = build_cabo_remache_tileset(OUT_TS, 38)
m39, _ = build_interior_home_tileset(OUT_TS, 39)
v2_manifest = {"38": m38, "39": m39}
manifest_path = os.path.join(REPO, "tools/pixelcraft/v2_manifest.json")
with open(manifest_path, "w", encoding="utf-8") as f:
    json.dump(v2_manifest, f, indent=2, ensure_ascii=False)


class GridMap:
    def __init__(self, map_id: int, name: str, w: int, h: int, ts_meta: dict, bgm: str = ""):
        self.id = map_id
        self.name = name
        self.w = w
        self.h = h
        self.ts_id = ts_meta["id"]
        self.ts_name = ts_meta["tileset_name"]
        self.assets = ts_meta["assets"]
        self.bgm = bgm
        self.raw = [0] * (w * h * 3)
        self.events = []

    def tid(self, key: str, rx: int = 0, ry: int = 0) -> int:
        a = self.assets[key]
        return 384 + (a["ty"] + ry) * 8 + (a["tx"] + rx)

    def set_t(self, x: int, y: int, z: int, val: int):
        if 0 <= x < self.w and 0 <= y < self.h and 0 <= z < 3:
            self.raw[z * (self.w * self.h) + y * self.w + x] = val

    def place(self, key: str, dx: int, dy: int, z: int = 1):
        a = self.assets[key]
        for ry in range(a["th"]):
            for rx in range(a["tw"]):
                self.set_t(dx + rx, dy + ry, z, self.tid(key, rx, ry))

    def fill_varied(self, keys, x0: int, y0: int, w: int, h: int, z: int = 0, seed: int = 1, weights=None):
        for y in range(y0, y0 + h):
            for x in range(x0, x0 + w):
                hv = hash2(x, y, seed) % 100
                if weights:
                    acc = 0
                    chosen = keys[0]
                    for k, wt in zip(keys, weights):
                        acc += wt
                        if hv < acc:
                            chosen = k
                            break
                else:
                    chosen = keys[hv % len(keys)]
                self.set_t(x, y, z, self.tid(chosen))

    def add_curb_rect(self, x0: int, y0: int, w: int, h: int, z: int = 1,
                      open_n=(), open_s=(), open_w=(), open_e=()):
        """Applies cohesive 13-piece beveled stone curbs around a raised cobble plaza."""
        x1, y1 = x0 + w - 1, y0 + h - 1
        for x in range(x0 + 1, x1):
            if x not in open_n:
                self.place("curb_n", x, y0, z=z)
            if x not in open_s:
                self.place("curb_s", x, y1, z=z)
        for y in range(y0 + 1, y1):
            if y not in open_w:
                self.place("curb_w", x0, y, z=z)
            if y not in open_e:
                self.place("curb_e", x1, y, z=z)
        # Corners
        if x0 not in open_n and y0 not in open_w:
            self.place("curb_nw", x0, y0, z=z)
        if x1 not in open_n and y0 not in open_e:
            self.place("curb_ne", x1, y0, z=z)
        if x0 not in open_s and y1 not in open_w:
            self.place("curb_sw", x0, y1, z=z)
        if x1 not in open_s and y1 not in open_e:
            self.place("curb_se", x1, y1, z=z)

    def add_npc(self, name: str, x: int, y: int, sprite: str, direction: int = 2, move_type: int = 0, text=None):
        self.events.append({
            "kind": "npc", "name": name, "x": x, "y": y,
            "sprite": sprite, "dir": direction, "move_type": move_type, "text": text or []
        })

    def add_transfer(self, name: str, x: int, y: int, dest_map: int, dx: int, dy: int, direction: int = 2):
        self.events.append({
            "kind": "transfer", "name": name, "x": x, "y": y,
            "dest_map": dest_map, "dx": dx, "dy": dy, "dir": direction
        })

    def to_dict(self):
        return {
            "id": self.id, "name": self.name, "width": self.w, "height": self.h,
            "tileset_id": self.ts_id, "bgm": self.bgm, "raw": self.raw, "events": self.events
        }


# =============================================================================
# MAP 100: CABO REMACHE v2 (30 x 24 — compact, lush, dense, zero empty voids!)
# =============================================================================
def build_cabo_remache_v2() -> GridMap:
    m = GridMap(100, "Cabo Remache", 30, 24, m38, bgm="Lappet Town")

    # 1. Base terrain: lush coastal grass across upper/side margins + calm midnight sea across bottom
    m.fill_varied(["grass_0", "grass_1", "grass_2", "grass_3"], 0, 0, 30, 17, z=0, seed=11, weights=[45, 30, 13, 12])
    m.fill_varied(["sea_0"], 0, 17, 30, 7, z=0, seed=29)
    # Place realistic cyan & amber water reflections ONLY underneath the harbor streetlamps & pier!
    for rx, ry, rk in [
        (13, 19, "sea_2"), (13, 20, "sea_2"),
        (16, 19, "sea_1"), (16, 20, "sea_1"), (16, 21, "sea_1"),
        (26, 19, "sea_2"), (26, 20, "sea_2"),
        (10, 20, "sea_1"), (19, 20, "sea_1"),
    ]:
        m.place(rk, rx, ry, z=0)

    # 2. Wet dark asphalt coastal avenue (east-west y=10..11 + north exit x=14..15, y=0..10)
    m.fill_varied(["asphalt_0", "asphalt_0", "asphalt_3"], 0, 10, 30, 2, z=0, seed=41, weights=[74, 18, 8])
    for x in range(1, 29, 3):
        m.place("asphalt_1", x, 10, z=0)
    m.fill_varied(["asphalt_0", "asphalt_3"], 14, 0, 2, 10, z=0, seed=47, weights=[84, 16])
    for y in range(1, 9, 3):
        m.place("asphalt_2", 14, y, z=0)

    # 3. Upper-West Raised Cobblestone Plaza — Barrio de Ari & Plaza del Reloj (x=3..13, y=5..9)
    m.fill_varied(["cobble_0", "cobble_1", "cobble_2", "cobble_3"], 3, 5, 11, 5, z=0, seed=53, weights=[64, 9, 10, 17])
    m.add_curb_rect(3, 5, 11, 5, z=1, open_s=(7, 8, 9), open_e=(7, 8))

    # 4. Upper-East Raised Cobblestone Terrace — Taller de Sora & Clínica del Muelle (x=16..27, y=5..9)
    m.fill_varied(["cobble_0", "cobble_1", "cobble_2", "cobble_3"], 16, 5, 12, 5, z=0, seed=61, weights=[64, 10, 10, 16])
    m.add_curb_rect(16, 5, 12, 5, z=1, open_s=(19, 20, 24, 25), open_w=(7, 8))

    # 5. Southern Waterfront Promenade (x=9..27, y=12..15) with raised north/west/east curbs!
    m.fill_varied(["cobble_0", "cobble_1", "cobble_2", "cobble_3"], 9, 12, 19, 4, z=0, seed=71, weights=[68, 9, 9, 14])
    m.add_curb_rect(9, 12, 19, 4, z=1, open_n=(13, 14, 15, 16, 20, 21), open_s=tuple(range(9, 28)))

    # 6. Lower-West Coastal Wild Grass Terrace (x=2..8, y=12..15) with organic grass edges & tall grass!
    for y in range(12, 16):
        m.place("grass_edge_e", 8, y, z=1)
    for x in range(2, 9):
        m.place("grass_edge_n", x, 12, z=1)
    for ty in (13, 14):
        for tx in (3, 4, 5, 6):
            m.place("tall_grass", tx, ty, z=0)

    # 7. Southern Stone Seawall (full width y=16..18), Illuminated Coastal Stairs (x=14..15) & Timber Pier!
    for x in range(0, 30):
        m.place("seawall", x, 16, z=1)
    m.place("harbor_stairs", 14, 16, z=1)
    for px in (12, 14, 16):
        for py in (19, 21):
            m.place("pier_deck", px, py, z=1)

    # 8. Deep Multi-Tier Overlapping Lush Nocturnal Woodland (staggered back + front rows!)
    # Back staggered forest canopy (z=1)
    for tx in (1, 3, 5, 7, 9, 11, 21, 23, 25, 27):
        m.place("tree_lush", tx, -1, z=1)
    # Front woodland canopies (z=2) overlapping organically
    for tx, ty in [(0, 0), (2, 0), (4, 0), (6, 0), (8, 0), (10, 0), (22, 0), (24, 0), (26, 0), (28, 0)]:
        m.place("tree_lush", tx, ty, z=2)
    # West & East lush overlapping flank groves
    for tx, ty in [(0, 2), (1, 4), (0, 6), (1, 7), (0, 11), (0, 13), (28, 2), (28, 5), (28, 7), (28, 11), (28, 13)]:
        m.place("tree_lush", tx, ty, z=2)

    # 9. Four Cohesive Hand-Pixeled Hero Buildings (zero overlap, anchored onto curbed cobble!)
    m.place("casa_ari", 4, 3, z=2)
    m.place("torre_faro", 10, 2, z=2)
    m.place("taller_sora", 16, 2, z=2)
    m.place("clinica_muelle", 23, 3, z=2)

    # 10. Rich @MicalOwO Perimeter Anchoring (ZERO prop overlap!)
    m.place("hedge", 3, 6, z=2)
    m.place("flowerbox", 6, 7, z=2)
    m.place("flowerbox", 9, 7, z=2)
    m.place("bench", 4, 8, z=2)
    m.place("lamp_am", 3, 7, z=2)
    m.place("lamp_cy", 13, 6, z=2)
    m.place("signpost", 13, 8, z=2)

    # Taller de Sora & Clínica perimeter details — cleanly spaced!
    m.place("crates", 21, 7, z=2)
    m.place("lamp_am", 23, 7, z=2)
    m.place("vending", 26, 7, z=2)
    m.place("bike", 17, 8, z=2)
    m.place("lamp_cy", 16, 7, z=2)

    # Coastal Wild Grass low wall & bench
    for wx in (2, 3, 4, 6, 7):
        m.place("wall_h", wx, 15, z=2)
    m.place("wall_post", 5, 15, z=2)
    m.place("wall_post", 8, 15, z=2)
    m.place("lamp_am", 8, 11, z=2)

    # Waterfront Promenade railings (leaving open gap x=14..15 for harbor stairs!)
    for wx in (10, 11, 12, 17, 18, 19, 21, 22, 24, 25, 26):
        m.place("wall_h", wx, 15, z=2)
    for px in (9, 13, 16, 20, 23, 27):
        m.place("wall_post", px, 15, z=2)
    m.place("bench", 10, 13, z=2)
    m.place("bench", 18, 13, z=2)
    m.place("flowerbox", 12, 13, z=2)
    m.place("flowerbox", 20, 13, z=2)
    m.place("crates", 24, 13, z=2)
    m.place("bike", 22, 12, z=2)
    m.place("lamp_am", 13, 12, z=2)
    m.place("lamp_cy", 16, 12, z=2)
    m.place("lamp_am", 26, 12, z=2)

    # Pier mooring bollards & crates
    m.place("bollard", 12, 19, z=2)
    m.place("bollard", 17, 19, z=2)
    m.place("bollard", 12, 22, z=2)
    m.place("bollard", 17, 22, z=2)
    m.place("crates", 12, 20, z=2)

    # 11. Living Native 16x24 Animated Characters & Patrol Drone!
    m.add_npc("Ari", 8, 8, "pc2089_ari_v2", direction=2, text=["El aire salado de Cabo Remache antes de que caiga la lluvia..."])
    m.add_npc("Tía Rosario", 5, 7, "pc2089_rosario_v2", direction=2, text=["¿Ya sales hacia el taller de Sora? Abrígate, que refresca en el muelle."])
    m.add_npc("Sora", 20, 7, "pc2089_sora_v2", direction=2, text=["Pasa al taller cuando quieras. Tengo el inhibidor analógico casi calibrado."])
    m.add_npc("Kael", 15, 21, "pc2089_kael_v2", direction=8, text=["ORÁCULO ya calculó tus probabilidades en el circuito. Cero coma cuatro por ciento."])
    m.add_npc("Ciudadano Puerto", 11, 14, "pc2089_ciudadano_a_v2", direction=6, move_type=1, text=["Antes aquí venían barcos de toda Paldea; ahora solo bajan drones de SYNAPSE."])
    m.add_npc("Entrenadora Local", 25, 8, "pc2089_ciudadano_b_v2", direction=4, move_type=1, text=["En la clínica del muelle aún te curan sin exigir licencia predictiva."])
    m.add_npc("Dron Costero", 16, 20, "pc2089_dron_v2", direction=4, move_type=1, text=["[BEEP] Escaneo biométrico pasivo en curso..."])

    # 12. Doors & North Route Exit
    m.add_transfer("Puerta Casa de Ari", 5, 6, 101, 7, 9, direction=8)
    m.add_transfer("Puerta Taller de Sora", 20, 6, 102, 10, 14, direction=8)
    m.add_transfer("Puerta Clínica Muelle", 25, 6, 103, 10, 14, direction=8)
    for nx in (14, 15):
        m.add_transfer("Salida Ruta 1", nx, 0, 104, 17, 44, direction=8)
    return m


# =============================================================================
# MAP 101: CASA DE ARI v2 (16 x 12 canvas, cozy 12 x 10 room inside dark void!)
# =============================================================================
def build_casa_de_ari_v2() -> GridMap:
    m = GridMap(101, "Casa de Ari", 16, 12, m39, bgm="Lappet Town")

    # 1. Dark void border framing the entire 16x12 camera cleanly (just like @MicalOwO!)
    for y in range(12):
        for x in range(16):
            m.place("void_tile", x, y, z=0)

    # 2. Room interior warm-oak staggered floorboards (x=3..12, y=3..9)
    m.fill_varied(["plank_0", "plank_1", "plank_2", "plank_3"], 3, 3, 10, 7, z=0, seed=101, weights=[40, 26, 20, 14])

    # 3. Cozy 2-tile tall Cyberpunk-Domestic North Wall (x=2..13, y=1..2) + Night City Windows!
    m.place("wall_left", 2, 1, z=1)
    m.place("wall_mid", 3, 1, z=1)
    m.place("wall_win_cy", 4, 1, z=1)
    m.place("wall_mid", 6, 1, z=1)
    m.place("wall_mid", 7, 1, z=1)
    m.place("wall_win_am", 8, 1, z=1)
    m.place("wall_mid", 10, 1, z=1)
    m.place("wall_mid", 11, 1, z=1)
    m.place("wall_mid", 12, 1, z=1)
    m.place("wall_right", 13, 1, z=1)

    # Side walls (x=2 and x=13, y=3..9) & Crisp Bottom Wall Cap (y=10, clean doorway recess at x=7..8!)
    for y in range(3, 10):
        m.place("wall_side_l", 2, y, z=1)
        m.place("wall_side_r", 13, y, z=1)
    for x in range(2, 14):
        if x not in (7, 8):
            m.place("wall_bot_cap", x, 10, z=1)
    # Clean exit doorway mat right at y=9 (stepping south at y=9/10 exits cleanly without floating planks!)
    m.place("exit_mat", 7, 9, z=1)

    # 4. Perimeter Ambient Occlusion floor shadows along North, West & East walls!
    m.place("ao_nw", 3, 3, z=1)
    for x in range(4, 12):
        m.place("ao_n", x, 3, z=1)
    for y in range(4, 10):
        m.place("ao_w", 3, y, z=1)
        m.place("ao_e", 12, y, z=1)
    m.place("ao_n", 12, 3, z=1)

    # 5. Woven Fringed Cyberpunk Rug anchoring the center of the bedroom (x=6..9, y=5..7)
    m.place("rug_cyber", 6, 5, z=1)

    # 6. Wall Decor (Paldea Circuit Poster & Glowing Wall Clock)
    m.place("wall_poster", 6, 1, z=2)
    m.place("wall_clock", 11, 1, z=2)

    # 7. Hand-Pixeled Lived-in Furniture hugging the perimeter cleanly!
    # Ari's Analog Hacker Desk (3x2) under the cyan night window + Swivel Chair
    m.place("desk_hacker", 3, 3, z=2)
    m.place("chair_desk", 4, 5, z=2)
    # Bookshelf with colorful spines & Pokéball stand (2x2)
    m.place("bookshelf", 6, 2, z=2)
    # Ari's Bed (2x3) + glowing warm amber Nightstand Lamp (1x2)
    m.place("bed_ari", 10, 2, z=2)
    m.place("nightstand_lamp", 12, 2, z=2)
    # Potted Fern Plant, Wardrobe with Backpack, Storage Crates & Analog Toolbox
    m.place("potted_plant", 3, 6, z=2)
    m.place("crates_home", 3, 8, z=2)
    m.place("toolbox", 4, 9, z=2)
    m.place("wardrobe", 11, 7, z=2)
    # Glowing Exit Doorway Mat
    m.place("exit_mat", 7, 9, z=1)

    # 8. Translucent Window Light Beams falling across the oak floor! (z=2 translucent overlay)
    m.place("light_beam_cy", 4, 3, z=1)
    m.place("light_beam_am", 8, 3, z=2)

    # 9. Ari standing warmly in the bedroom!
    m.add_npc("Ari", 8, 6, "pc2089_ari_v2", direction=2)

    # 10. Door Exit back to Cabo Remache
    m.add_transfer("Salida a Cabo Remache", 7, 10, 100, 5, 7, direction=2)
    m.add_transfer("Salida a Cabo Remache", 8, 10, 100, 5, 7, direction=2)
    return m


cabo = build_cabo_remache_v2()
home = build_casa_de_ari_v2()

dump_path = os.path.join(REPO, "tools/pixelcraft/v2_maps_dump.json")
with open(dump_path, "w", encoding="utf-8") as f:
    json.dump({"100": cabo.to_dict(), "101": home.to_dict()}, f)

# Write real RGSS1 Map100.rxdata, Map101.rxdata & register TS 38/39 in Tilesets.rxdata via Ruby!
RUBY_WRITER = r'''
require "json"
require "/home/antigravity/pokemon-protocolo-cero/tools/paldea_pipeline/paldea_map_lib"

repo = PaldeaBuilder::REPO
lbds = PaldeaBuilder::LBDS
v2_ts = JSON.parse(File.read(File.join(repo, "tools/pixelcraft/v2_manifest.json")))
v2_maps = JSON.parse(File.read(File.join(repo, "tools/pixelcraft/v2_maps_dump.json")))

# 1. Register TS 38 & TS 39 in Data/Tilesets.rxdata
module ::RPG
  class Tileset
    attr_accessor :id, :name, :tileset_name, :autotile_names, :panorama_name, :panorama_hue,
                  :fog_name, :fog_hue, :fog_opacity, :fog_blend_type, :fog_zoom, :fog_sx, :fog_sy,
                  :battleback_name, :passages, :priorities, :terrain_tags
    def initialize
      @id = 0; @name = ""; @tileset_name = ""
      @autotile_names = Array.new(7, "")
      @panorama_name = ""; @panorama_hue = 0
      @fog_name = ""; @fog_hue = 0; @fog_opacity = 64; @fog_blend_type = 0
      @fog_zoom = 200; @fog_sx = 0; @fog_sy = 0
      @battleback_name = ""
      @passages = Table.new(384); @priorities = Table.new(384); @priorities[0, 0, 0] = 5
      @terrain_tags = Table.new(384)
    end
  end
end

ts_path = File.join(lbds, "Data/Tilesets.rxdata")
tilesets = Marshal.load(File.binread(ts_path))
while tilesets.size <= 39
  s = RPG::Tileset.new; s.id = tilesets.size; tilesets << s
end

v2_ts.each do |sid, meta|
  id = sid.to_i
  slots = 384 + meta["height_tiles"].to_i * 8
  ts = RPG::Tileset.new
  ts.id = id; ts.name = meta["name"]; ts.tileset_name = meta["tileset_name"]
  ts.passages = Table.new(slots); ts.priorities = Table.new(slots); ts.terrain_tags = Table.new(slots)
  ts.priorities[0, 0, 0] = 5
  meta["assets"].each_value do |a|
    tx, ty, tw, th = a["tx"], a["ty"], a["tw"], a["th"]
    pm, ov, tt, ddx = a["passable"], a["overhead_rows"].to_i, a["terrain_tag"].to_i, a["door_dx"]
    (0...th).each do |ry|
      (0...tw).each do |rx|
        tid = 384 + (ty + ry) * 8 + (tx + rx)
        ts.priorities[tid, 0, 0] = (ry < ov) ? 3 : 0
        pass = case pm
               when "walk", "tall_grass", "top_over" then 0
               when "building"
                 if ry < ov then 0
                 elsif !ddx.nil? && ry == th - 1 && (rx == ddx || rx == ddx + 1) then 0
                 else 15
                 end
               else
                 (ry < ov) ? 0 : 15
               end
        ts.passages[tid, 0, 0] = pass
        ts.terrain_tags[tid, 0, 0] = tt
      end
    end
  end
  tilesets[id] = ts
end
File.binwrite(ts_path, Marshal.dump(tilesets))

# 2. Write Map100.rxdata & Map101.rxdata
v2_maps.each do |sid, md|
  id = sid.to_i
  m = RPG::Map.new(md["width"], md["height"], md["tileset_id"])
  unless md["bgm"].to_s.empty?
    m.autoplay_bgm = true
    m.bgm = RPG::AudioFile.new(md["bgm"], 85, 100)
  end
  m.data.raw.replace(md["raw"])
  ev_id = 1
  md["events"].each do |e|
    ev = RPG::Event.new(e["x"], e["y"])
    ev.id = ev_id; ev.name = e["name"]
    p0 = ev.pages[0]
    if e["kind"] == "npc"
      p0.graphic.character_name = e["sprite"]
      p0.graphic.direction = e["dir"]
      p0.move_type = e["move_type"]
      p0.step_anime = (e["sprite"] == "pc2089_dron_v2")
      unless e["text"].empty?
        cmds = [RPG::EventCommand.new(101, 0, [e["text"].first])]
        e["text"][1..].each { |l| cmds << RPG::EventCommand.new(401, 0, [l]) }
        cmds << RPG::EventCommand.new(0, 0, [])
        p0.list = cmds
      end
    else
      p0.trigger = 1
      p0.list = [RPG::EventCommand.new(201, 0, [0, e["dest_map"], e["dx"], e["dy"], e["dir"], 0]), RPG::EventCommand.new(0, 0, [])]
    end
    m.events[ev_id] = ev
    ev_id += 1
  end
  File.binwrite(File.join(lbds, format("Data/Map%03d.rxdata", id)), Marshal.dump(m))
  puts format("Saved Map%03d (%s, %dx%d, TS %d, %d events)", id, md["name"], m.width, m.height, m.tileset_id, m.events.size)
end
'''
subprocess.check_call(["ruby", "-e", RUBY_WRITER])


# =============================================================================
# RENDER EXACT 1:1 PIXEL-SHARP PREVIEWS + @MicalOwO 2x2 IN-GAME CAMERA SHOWCASE
# =============================================================================
def render_grid_map(gm: GridMap) -> Image.Image:
    ts_img = Image.open(os.path.join(OUT_TS, gm.ts_name + ".png")).convert("RGBA")
    w, h = gm.w, gm.h
    ls = w * h
    canvas = Image.new("RGBA", (w * 32, h * 32), (16, 20, 30, 255))

    # Ground + z=1 + z=2 lower tiles; handle Y-sorting cleanly for NPCs + overhead tiles!
    # First draw z=0 and z=1 completely
    for z in (0, 1):
        bz = z * ls
        for y in range(h):
            for x in range(w):
                tid = gm.raw[bz + y * w + x]
                if tid >= 384:
                    idx = tid - 384
                    tx, ty = (idx % 8) * 32, (idx // 8) * 32
                    canvas.alpha_composite(ts_img.crop((tx, ty, tx + 32, ty + 32)), (x * 32, y * 32))

    # Draw z=2 + NPCs row-by-row for true RPG depth sorting!
    npcs_by_y = {}
    for ev in gm.events:
        if ev["kind"] == "npc":
            npcs_by_y.setdefault(ev["y"], []).append(ev)

    row_map = {2: 0, 4: 1, 6: 2, 8: 3}
    bz2 = 2 * ls
    for y in range(h):
        for x in range(w):
            tid = gm.raw[bz2 + y * w + x]
            if tid >= 384:
                idx = tid - 384
                tx, ty = (idx % 8) * 32, (idx // 8) * 32
                canvas.alpha_composite(ts_img.crop((tx, ty, tx + 32, ty + 32)), (x * 32, y * 32))
        for ev in npcs_by_y.get(y, []):
            sp_path = os.path.join(OUT_CH, ev["sprite"] + ".png")
            if os.path.exists(sp_path):
                sh = Image.open(sp_path).convert("RGBA")
                fw, fh = sh.width // 4, sh.height // 4
                row = row_map.get(ev["dir"], 0)
                frame = sh.crop((0, row * fh, fw, (row + 1) * fh))
                px = ev["x"] * 32 + (32 - fw) // 2
                py = (ev["y"] + 1) * 32 - fh
                canvas.alpha_composite(frame, (px, py))
    return canvas


cabo_img = render_grid_map(cabo)
home_img = render_grid_map(home)

cabo_img.save(os.path.join(ART_DIR, "cabo_remache_v2_full.png"))
home_img.save(os.path.join(ART_DIR, "casa_de_ari_v2_full.png"))

# Build the exact @MicalOwO-style 2x2 IN-GAME CAMERA SHOWCASE (each panel = 16x12 tiles = 512x384 -> 2x NEAREST!)
# Panel 1 (Top-Left): Plaza del Reloj & Casa de Ari (x=2..18, y=1..13)
p1 = cabo_img.crop((2 * 32, 1 * 32, 18 * 32, 13 * 32))
# Panel 2 (Top-Right): Interior Casa de Ari (exact 16x12!)
p2 = home_img.crop((0, 0, 16 * 32, 12 * 32))
# Panel 3 (Bottom-Left): Taller de Sora & Clínica del Muelle (x=14..30, y=1..13)
p3 = cabo_img.crop((14 * 32, 1 * 32, 30 * 32, 13 * 32))
# Panel 4 (Bottom-Right): Malecón Costero, Escaleras LED & Muelle Nocturno (x=7..23, y=12..24)
p4 = cabo_img.crop((7 * 32, 12 * 32, 23 * 32, 24 * 32))

gap = 8
pw, ph = 512, 384
grid = Image.new("RGBA", (pw * 2 + gap * 3, ph * 2 + gap * 3), (12, 15, 22, 255))
grid.alpha_composite(p1, (gap, gap))
grid.alpha_composite(p2, (pw + gap * 2, gap))
grid.alpha_composite(p3, (gap, ph + gap * 2))
grid.alpha_composite(p4, (pw + gap * 2, ph + gap * 2))

# Scale 2x NEAREST for razor-sharp mobile/desktop viewing!
grid_2x = grid.resize((grid.width * 2, grid.height * 2), Image.Resampling.NEAREST)
showcase_path = os.path.join(ART_DIR, "cabo_remache_v2_showcase_2x2.png")
grid_2x.save(showcase_path)
print("Rendered showcase:", showcase_path, grid_2x.size)
