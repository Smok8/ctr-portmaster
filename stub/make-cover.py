#!/usr/bin/env python3
from PIL import Image, ImageDraw, ImageFont, ImageFilter

BASE = "/home/hatch/workspace/portmaster-ctr"
ART = f"{BASE}/media-generation-edit-the-first-image-a-vibrant-0-8669bc0c-d48d-46a0-a53f-2cf6282206b6.webp"
BLACK_IT = "/usr/share/fonts/truetype/noto/NotoSansDisplay-BlackItalic.ttf"
BLACK = "/usr/share/fonts/truetype/noto/NotoSans-Black.ttf"
BOLD = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"

art = Image.open(ART).convert("RGB")

def title_block(img, x, y, scale=1.0):
    d = ImageDraw.Draw(img)
    f_ctr = ImageFont.truetype(BLACK_IT, int(108 * scale))
    # shadow
    d.text((x + 5 * scale, y + 6 * scale), "CTR", font=f_ctr, fill=(90, 20, 0),
           stroke_width=int(10 * scale), stroke_fill=(90, 20, 0))
    d.text((x, y), "CTR", font=f_ctr, fill=(255, 210, 31),
           stroke_width=int(8 * scale), stroke_fill=(20, 20, 20))
    # red banner
    f_ban = ImageFont.truetype(BLACK, int(29 * scale))
    text = "CRASH TEAM RACING"
    tw = d.textlength(text, font=f_ban)
    bx, by = x + 4 * scale, y + 122 * scale
    pad_x, pad_y = 16 * scale, 8 * scale
    d.rounded_rectangle([bx, by, bx + tw + 2 * pad_x, by + 29 * scale + 2 * pad_y],
                        radius=int(12 * scale), fill=(205, 25, 25),
                        outline=(255, 255, 255), width=max(2, int(3 * scale)))
    d.text((bx + pad_x, by + pad_y - 2 * scale), text, font=f_ban, fill=(255, 255, 255))
    return by + 29 * scale + 2 * pad_y

# --- cover 640x480 ---
cover = art.resize((640, 480), Image.LANCZOS)
title_block(cover, 18, 8, 1.0)
d = ImageDraw.Draw(cover)
f_pill = ImageFont.truetype(BOLD, 19)
pill = "PortMaster · nativo · coop 1-4"
tw = d.textlength(pill, font=f_pill)
d.rounded_rectangle([14, 438, 14 + tw + 24, 470], radius=14, fill=(10, 16, 48))
d.text((26, 444), pill, font=f_pill, fill=(255, 255, 255))
cover.save(f"{BASE}/cover-ctr.png")
cover.save(f"{BASE}/package/cover.png")
cover.save(f"{BASE}/package/ctr/cover.png")
cover.save(f"{BASE}/package/screenshot.png")
cover.save(f"{BASE}/package/ctr/screenshot.png")
cover.save(f"{BASE}/captura-ctr.png")

# --- portada publicar 1280x720 ---
pub = Image.new("RGB", (1280, 720), (10, 16, 48))
left = art.resize((960, 720), Image.LANCZOS)
pub.paste(left, (0, 0))
# gradient-ish panel edge
d = ImageDraw.Draw(pub)
for i in range(60):
    alpha = i / 60
    col = tuple(int(10 + (30 - 10) * alpha) for _ in range(1))
    d.line([(900 + i, 0), (900 + i, 720)], fill=(10, 16, 48))
title_block(pub, 945, 36, 0.62)
f_h = ImageFont.truetype(BLACK, 34)
f_b = ImageFont.truetype(BOLD, 25)
lines = [
    ("v1.5 final", (255, 210, 31)),
    ("Castellano · voces PAL", (255, 255, 255)),
    ("RG40XX H · Knulli", (255, 255, 255)),
    ("", None),
    ("BYOF: tu disco NTSC-U", (255, 255, 255)),
    ("Nativo · 2X · 30 fps", (255, 255, 255)),
    ("Coop/VS por probar", (180, 200, 255)),
]
yy = 272
for i, (t, c) in enumerate(lines):
    if t:
        d.text((948, yy), t, font=f_h if i == 0 else f_b, fill=c)
    yy += 46 if i == 0 else 38
# checkered strip at the bottom of the side panel (final, no green banner)
for row in range(2):
    for col in range(12):
        x0 = 948 + col * 26
        y0 = 662 + row * 18
        fill = (255, 255, 255) if (row + col) % 2 == 0 else (15, 15, 25)
        d.rectangle([x0, y0, x0 + 25, y0 + 17], fill=fill)
pub.save(f"{BASE}/portada-publicar-ctr.png")
pub.save(f"{BASE}/portada-publicar-ctr-v1.5.png")
pub.save(f"{BASE}/portada-publicar-ctr-v1.5-final.png")
print("ok")
