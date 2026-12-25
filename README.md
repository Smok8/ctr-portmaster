# 🏁🐿️ Crash Team Racing v1.5 para PortMaster (BYOF)

El clásico de karts de PS1 corriendo **nativo** en consolas Linux portátiles: código ARM64 desde la descompilación [CTR Fusion](https://github.com/Ufoex/ctr-native-fusion), renderer GLES3/EGL fbdev propio para la Mali-G31 y SDL3 propio con mandos evdev. Sin emulador de PS1.

| Portada | En carrera | En carrera |
| :---: | :---: | :---: |
| [![Portada](screenshots/cover.png)](screenshots/cover.png) | [![En carrera](screenshots/screenshot-1.png)](screenshots/screenshot-1.png) | [![En carrera](screenshots/screenshot-2.png)](screenshots/screenshot-2.png) |

*Capturas in-game del juego original, acreditadas a sus fuentes (LaunchBox y Kaskus); la portada es arte del port. Lo que se ve en la consola es el mismo juego a 640×480, más nítido a 2X.*

## 📥 Descarga

**[⬇️ Descargar ctr-v1.5.zip](https://github.com/Smok8/ctr-portmaster/releases/download/v1.5/ctr-v1.5.zip)** — release v1.5 normal y visible, con la guía de gamedata y el ayudante de voces para Windows como assets extra.

MD5: `0eba295f263d2d39cb3595fbf8da5bf1` · SHA-256: `7925cbff1ab6a3161c6f0edfa2d4332f0ff0a58eb249f61c3998e31eeaee4316`

## ✨ Qué trae

- ✅ **Textos en castellano** desde tu propio disco NTSC-U 🇪🇸
- ✅ **Voces en castellano opcionales** desde tu disco PAL/EUR, con ayudante para Windows
- ✅ Menú del port con **Select**: resolución interna 1X/2X/3X, límite de FPS, contador FPS, distancia de dibujo, filtros y desbloqueos de personajes, puertas y portales
- ✅ A **2X y 30 fps** mucho más nítido que el original; en H700, `pgxp_textures=0` en `ctrds.cfg`
- 🎮 Coop/VS local en pantalla partida 1-4 previsto en el código, **falta probarlo** con varios mandos Bluetooth/USB y HDMI a TV

## 📥 Instalación (BYOF, tu copia)

No se incluye ningún dato del juego: necesitas tu copia.

1. Copia `ctr-v1.5.zip` a `ports/autoinstall` de la SD, abre PortMaster y se instala solo.
2. Tu disco **NTSC-U revisión 926** (`SCUS-94426`) en BIN raw MODE2/2352 como `ports/ctr/gamedata/ctr-u.bin` (o CHD de tu disco como `ctr-u.chd`). Un ISO de 2048 no vale; un PAL solo no sirve como disco de juego.
3. Opcional, voces en castellano: extrae tu disco PAL/EUR en el PC y copia el pack a `ports/ctr/gamedata/mods/pal-voices/`. Paso a paso en [GUIA-GAMEDATA.md](GUIA-GAMEDATA.md) y ayudante en `guia-voces/`.

Instalar encima no borra tu disco ni tu configuración.

## 🎮 Controles

- **Cruceta/stick:** dirección
- **A:** acelerar/confirmar · **B:** frenar/volver · **X:** objeto
- **LB/RB:** derrape · **Start:** pausa · **Select:** menú del port · **Select+Start:** salir

## 🔧 Cómo se ha hecho

Todo el proceso, versión a versión, en [COMO-SE-HIZO.md](COMO-SE-HIZO.md): banda negra de viewport, crash de partículas del salto a 64 bits, espera de un minuto en música/voces al mezclar manifiesto PAL con audio NTSC-U, y cómo se cazó cada cosa. Compilación en [BUILD.md](BUILD.md), parches completos en `parches-codigo/`, paquete sin binarios ni datos en `package/`.

Base: CTR Fusion (fork CTR-DS de [ctr-native](https://github.com/CTR-tools/ctr-native)), voces PAL con el extractor de [High Octane](https://github.com/Rinnegatamante/Crash-Team-Racing-High-Octane) y referencia de [CTR-3D](https://github.com/tinaut1986/CTR-3D). Código GPL-3.0; SDL3 zlib. Datos del juego: los tuyos, siempre.

⚠️ Probado en RG40XX H/Knulli a un jugador, estable a 30 fps a 2X con `pgxp_textures=0`, música y voces en castellano desde el principio. Coop/VS con varios mandos, HDMI y ROCKNIX sin probar.
