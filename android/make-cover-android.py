#!/usr/bin/env python3
from PIL import Image, ImageDraw, ImageFont
BASE="/home/hatch/workspace/portmaster-ctr"
ART=f"{BASE}/media-generation-edit-the-first-image-a-vibrant-0-8669bc0c-d48d-46a0-a53f-2cf6282206b6.webp"
BLACK_IT="/usr/share/fonts/truetype/noto/NotoSansDisplay-BlackItalic.ttf"
BLACK="/usr/share/fonts/truetype/noto/NotoSans-Black.ttf"
BOLD="/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
art=Image.open(ART).convert("RGB")
def title_block(img,x,y,scale=1.0):
    d=ImageDraw.Draw(img); f=ImageFont.truetype(BLACK_IT,int(108*scale))
    d.text((x+5*scale,y+6*scale),"CTR",font=f,fill=(90,20,0),stroke_width=int(10*scale),stroke_fill=(90,20,0))
    d.text((x,y),"CTR",font=f,fill=(255,210,31),stroke_width=int(8*scale),stroke_fill=(20,20,20))
    fb=ImageFont.truetype(BLACK,int(29*scale)); text="CRASH TEAM RACING"; tw=d.textlength(text,font=fb)
    bx,by=x+4*scale,y+122*scale; px,py=16*scale,8*scale
    d.rounded_rectangle([bx,by,bx+tw+2*px,by+29*scale+2*py],radius=int(12*scale),fill=(205,25,25),outline=(255,255,255),width=max(2,int(3*scale)))
    d.text((bx+px,by+py-2*scale),text,font=fb,fill=(255,255,255))
pub=Image.new("RGB",(1280,720),(10,16,48)); pub.paste(art.resize((960,720),Image.LANCZOS),(0,0))
d=ImageDraw.Draw(pub)
for i in range(60): d.line([(900+i,0),(900+i,720)],fill=(10,16,48))
title_block(pub,945,36,0.62)
fh=ImageFont.truetype(BLACK,34); fb=ImageFont.truetype(BOLD,25)
lines=[("v1.5 Android",(255,210,31)),("Castellano · voces PAL",(255,255,255)),("Retroid Pocket 5",(255,255,255)),("16:9 · 5X",(255,255,255)),("60 fps clavados",(255,255,255)),("",None),("Importa tus 2 discos",(255,255,255)),("NTSC-U + PAL/EUR",(255,255,255)),("",None),("BYOF · sin datos",(140,180,255))]
yy=252
for i,(t,c) in enumerate(lines):
    if t: d.text((948,yy),t,font=fh if i==0 else fb,fill=c)
    yy+=46 if i==0 else 38
for row in range(2):
    for col in range(12):
        x0=948+col*26; y0=662+row*18
        d.rectangle([x0,y0,x0+25,y0+17],fill=(255,255,255) if (row+col)%2==0 else (15,15,25))
out="/home/hatch/workspace/ctr-android/portada-publicar-ctr-android-v1.5-x5.png"
pub.save(out); print(out)
