#!/usr/bin/env python3
"""Concept mock of the 'Mi casita' screen (not used by the game): composites the house art into docs/mocks."""
import json
from PIL import Image, ImageDraw, ImageFont
W, H = 1080, 1920
P = 'assets/images/ui/'
bg = Image.open('assets/images/backgrounds/bg_house.jpg').convert('RGB')
s = max(W / bg.width, H / bg.height)
bg = bg.resize((int(bg.width * s), int(bg.height * s)), Image.LANCZOS)
c = Image.new('RGBA', (W, H)); c.paste(bg, ((W - bg.width) // 2, 0))
L = lambda p: Image.open(p).convert('RGBA')
def put(img, cx, by, w):   # bottom-centre anchored
    r = img.resize((int(w), int(img.height * w / img.width)), Image.LANCZOS)
    c.alpha_composite(r, (int(cx - r.width / 2), int(by - r.height))); return r
def putt(img, cx, ty, w):  # top-centre anchored
    r = img.resize((int(w), int(img.height * w / img.width)), Image.LANCZOS)
    c.alpha_composite(r, (int(cx - r.width / 2), int(ty))); return r
FLOOR = 1500
put(L(P + 'house_rug.png'), 560, FLOOR - 10, 620)
put(L(P + 'house_bed.png'), 270, FLOOR - 25, 400)
put(L(P + 'house_table.png'), 905, FLOOR - 40, 190)
putt(L(P + 'house_lamp.png'), 810, -20, 150)
sh = putt(L(P + 'house_shelf.png'), 540, 1090, 640)
sx = 540 - sh.width / 2
shard = L('assets/sprites/icons/icon_shard.png')
for i, lit in enumerate([1, 0, 0, 0, 0]):
    nx = sx + sh.width * (0.115 + 0.1925 * i)
    ic = shard.resize((70, int(70 * shard.height / shard.width)), Image.LANCZOS)
    if not lit: ic.putalpha(ic.split()[3].point(lambda v: int(v * 0.18)))
    c.alpha_composite(ic, (int(nx - ic.width / 2), int(1090 + sh.height * 0.5 - ic.height / 2)))
fr = L(P + 'house_frame.png')
sq = Image.open('assets/sprites/hero/squirmy_celebrate_sheet.png').convert('RGBA')
port = sq.crop((0, 0, 302, 331))
d = ImageDraw.Draw(c)
for cx, who in [(215, 'sq'), (865, 'w')]:
    f = putt(fr, cx, 700, 230)
    inner = (int(cx - f.width * .36), int(700 + f.height * .12), int(cx + f.width * .36), int(700 + f.height * .88))
    if who == 'sq':
        pw = int((inner[2] - inner[0]) * .95); p = port.resize((pw, int(pw * 331 / 302)), Image.LANCZOS)
        c.alpha_composite(p, (int((inner[0] + inner[2]) / 2 - pw / 2), inner[3] - p.height))
    else:
        d.ellipse([inner[0] + 25, inner[1] + 45, inner[2] - 25, inner[3] - 45], fill=(214, 170, 200, 255), outline=(90, 58, 34, 255), width=4)
        d.text(((inner[0] + inner[2]) / 2, (inner[1] + inner[3]) / 2), "Wormina\n(arte\npendiente)", anchor="mm", fill=(90, 58, 34, 255), font=ImageFont.truetype('assets/fonts/Quicksand-Bold.ttf', 22), align="center")
m = json.load(open('assets/manifest.json'))['sprites']['squirmy']['anims']['idle']
fw, fh = m['frame_w'], m['frame_h']; ax, ay = m['anchor']
r = Image.open('assets/sprites/hero/squirmy_idle_sheet.png').convert('RGBA').crop((0, 0, fw, fh))
sc = 0.62; r = r.resize((int(fw * sc), int(fh * sc)), Image.LANCZOS)
c.alpha_composite(r, (int(600 - ax * sc), int(FLOOR - 40 - ay * sc)))
chip = L(P + 'ui_chip.png'); f = ImageFont.truetype('assets/fonts/Baloo2-ExtraBold.ttf', 34)
for i, (ic, t) in enumerate([('icon_coin', '2408'), ('icon_gem', '30'), ('icon_capsule', '3')]):
    x = 40 + i * 215; cr = chip.resize((200, int(200 * chip.height / chip.width)), Image.LANCZOS)
    c.alpha_composite(cr, (x, 50))
    c.alpha_composite(L(f'assets/sprites/icons/{ic}.png').resize((52, 52), Image.LANCZOS), (x + 22, 50 + (cr.height - 52) // 2))
    d.text((x + 88, 50 + cr.height // 2), t, anchor='lm', fill=(59, 42, 30), font=f)
btn = L(P + 'ui_btn_play.png'); br = btn.resize((520, int(520 * btn.height / btn.width)), Image.LANCZOS)
c.alpha_composite(br, (280, 1740))
d.text((540, 1740 + br.height // 2 - 6), "Volver", anchor='mm', fill=(59, 42, 30), font=ImageFont.truetype('assets/fonts/Baloo2-ExtraBold.ttf', 56))
d.text((540, 210), "Mi casita", anchor='mm', fill=(255, 247, 230), font=ImageFont.truetype('assets/fonts/Baloo2-ExtraBold.ttf', 60), stroke_width=6, stroke_fill=(59, 42, 30))
c.convert('RGB').resize((540, 960), Image.LANCZOS).save('docs/mocks/casita_mock_v1.png')
