# SE PUEDE PUBLICAR — Crash Team Racing v1.5 🏁🐿️

![Portada CTR](portada-publicar-ctr-v1.5-final.png)

## 🏎️💨 Crash Team Racing nativo en tu RG

El clásico de karts de PS1, corriendo **nativo** en la H700 desde la
descompilación CTR Fusion. Sin emulador de PS1: código ARM64, GLES3
sobre la Mali y pantalla completa 4:3. Probado en RG40XX H con Knulli:
carreras estables a 30 fps, música y voces en castellano desde el
principio. 🏆

✅ **Textos en castellano** desde tu propio disco NTSC-U 🇪🇸
✅ **Voces en castellano opcionales** desde tu disco PAL/EUR
✅ Menú del port con **Select**: resolución interna 1X/2X/3X, límite
   de FPS, contador FPS visible, distancia de dibujo, filtros y
   desbloquear personajes, puertas y portales 🎛️
✅ A **2X y 30 fps** se ve mucho más nítido que el original; en H700
   recomendamos `pgxp_textures=0` en la configuración para que aguante
   fino (ver la guía de gamedata)
🎮 Coop/VS local en pantalla partida 1-4 previsto en el código,
   pero **falta probarlo**: la idea es jugar en la TV por HDMI con
   varios mandos por Bluetooth/USB, como en la PS1 de siempre 📺

## 📥 Instalación (BYOF, tu copia)

No se incluye ningún dato del juego: necesitas tu copia.

1. `ctr-v1.5.zip` a la carpeta **autoinstall** de PortMaster.
2. Tu disco **NTSC-U revisión 926** en BIN raw MODE2/2352, copiado como
   `ports/ctr/gamedata/ctr-u.bin` (o CHD de tu disco como `ctr-u.chd`).
   Un ISO de 2048 no vale y un PAL solo no sirve como disco de juego.
3. Opcional, voces en castellano: extrae tu disco PAL/EUR en el PC y
   copia el pack generado a `ports/ctr/gamedata/mods/pal-voices/`.
   Guía paso a paso en el segundo documento, **GUIA-GAMEDATA.md**,
   con ayudante para Windows incluido.

Instalar la completa encima no borra tu disco ni tu configuración:
el zip solo trae marcadores en `gamedata/`.

## 🎮 Controles

Cruceta/stick dirección · **A** acelerar/confirmar · **B** frenar/volver ·
**X** objeto · **LB/RB** derrape · **Start** pausa ·
**Select** menú del port · **Select+Start** salir.

## 🔧 Técnica en corto

Port nativo LP64 aarch64 desde CTR Fusion (descompilación de CTR),
renderer GLES3/EGL fbdev propio para la Mali-G31 y SDL3 propio con
mandos evdev. Por el camino hubo que cazar una banda negra de viewport,
un crash intermitente de partículas propio del salto a 64 bits y una
espera de un minuto en música y voces al mezclar manifiesto PAL con
audio NTSC-U. Todo eso está corregido en esta v1.5.

⚠️ Honestidad: probado en RG40XX H/Knulli a un jugador. El coop/VS
con varios mandos (Bluetooth/USB) y la salida HDMI a TV faltan por
probar, igual que ROCKNIX; si lo pruebas, cuenta qué tal.

## 🔗 En qué nos basamos

- **CTR Fusion** (base del port, build 64-bit y renderer GLES3):
  https://github.com/Ufoex/ctr-native-fusion
- **ctr-native** (descompilación original de CTR):
  https://github.com/CTR-tools/ctr-native
- **Crash Team Racing: High Octane** (selector de idioma y extractor
  de voces PAL `extract_pal_voices.py`):
  https://github.com/Rinnegatamante/Crash-Team-Racing-High-Octane
- **CTR-3D** (referencia de idioma y voces en castellano):
  https://github.com/tinaut1986/CTR-3D
- **SDL3** (mandos y audio; con nuestro parche evdev para pads RG):
  https://github.com/libsdl-org/SDL

Código GPL-3.0. Datos del juego: los tuyos, siempre.
