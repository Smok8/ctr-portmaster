# Crash Team Racing — PortMaster (BYOF, v1.5 publicable)

Port nativo desde CTR Fusion (fork CTR-DS de ctr-native, descompilación de
Crash Team Racing PS1), renderer GLES3 sobre EGL fbdev Mali, SDL3 propio.

**Estado en RG real (2026-12-25):** v1.5 confirmada en hardware en RG40XX H/Knulli: música y voces en castellano desde el principio, carreras estables en torno a 30 fps a 2X con `pgxp_textures=0`, sin crash. Publicable/compartir. Coop/VS con varios mandos, HDMI y ROCKNIX sin verificar (falta probarlo).

## v1.5: música y voces sin esperar un minuto
Confirmado en hardware: v1.4 en RG: ya no crashea. Quedaba que la música de
carrera entraba justo al minuto y las voces de personaje tampoco hasta
entonces, con motor y efectos sonando. Causa probable en código: la
categoría XA 0 (MUSIC: intro de carrera, última vuelta, podio) leía
canal/archivo/sectores del manifiesto PAL `SPN.XNF` del pack de voces
pero reproducía el archivo `XA/MUSIC` del disco NTSC-U, porque el
extractor PAL no incluye esa carpeta. Esa pareja manifiesto/archivo de
discos distintos puede declarar una pista de intro larguísima;
`XA_State` queda PLAYING ~un minuto, bloqueando las voces
(`Voiceline_Update` no actúa con XA ocupado) y reteniendo el estado de
audio en RACE_INTRO, con lo que la música CSEQ también entra tarde.
v1.5 lee la categoría 0 con manifiesto y archivo del mismo disco
NTSC-U (`XA/ENG.XNF` + `XA/MUSIC`); GAME/EXTRA siguen en castellano
desde tu pack PAL. El log añade una línea por pista MUSIC con duración
preparada para verificarlo. Confirmada en RG el 2026-12-25.

## v1.4: arreglo del crash de partículas (confirmada en RG)
La debug cazó el crash con backtrace: `Particle_OnDestroy` recorría una
lista de osciladores corrupta. Causa: en LP64 cada oscilador ocupa
32 bytes, pero su pool seguía reservando huecos de 24 bytes del original
32-bit, así que osciladores vecinos se pisaban. v1.4 reserva
`sizeof(struct ParticleOscillator)` y ajusta la contabilidad de memoria
LP64. Ya sin registro debug. Confirmada en hardware en RG el 2026-12-25: ya no crashea.

## Datos que necesitas (tu copia, no se incluye nada)
Copia tu disco **NTSC-U revisión 926** (`SCUS-94426`) como imagen BIN raw
MODE2/2352 a `ports/ctr/gamedata/ctr-u.bin` (o `ctr-u.chd` de tu disco).
Un ISO de 2048 no vale. Un PAL solo no sirve como disco de juego.

## Instalación
- Completa `ctr-v1.5.zip` a la carpeta **autoinstall** de PortMaster, o
- parche v1.4→v1.5 descomprimido encima de `ports/` (no toca `gamedata/`).
Instalar la completa encima no borra tu disco ni tu `ctrds.cfg`: el zip solo
trae marcadores en `gamedata/`.

## Español
Textos: sí, desde tu propio disco NTSC-U (el BIGFILE trae el archivo de
idioma español). Por defecto `language=6` en `gamedata/ctrds.cfg`;
pon `language=1` para inglés.
Voces: el NTSC-U solo trae inglés. Para voces en castellano necesitas
tu disco **PAL** (SCES-02105) en BIN raw 2352 y extraerlas en PC con
`extract_pal_voices.py TU_PAL.bin --language SPN` (herramienta de los
forks High Octane/CTR-3D); copia la carpeta `pal-voices` generada a
`ports/ctr/gamedata/mods/pal-voices/` quedando
`mods/pal-voices/XA/SPN.XNF` y `mods/pal-voices/XA/SPN/GAME/Sxx.XA`.
Sin pack, voces en inglés y textos en castellano. Algunas voces
muestreadas de personaje pueden seguir en inglés.
Guía Windows paso a paso y ayudante (doble clic o arrastrar el BIN EUR):
`GUIA-VOCES-CASTELLANO-WINDOWS.md`, `extraer-voces-ctr.bat` +
`extraer-voces-ctr.ps1` en la carpeta del port. Solo se usa el `.bin`
raw 2352; el `.cue` no contiene audio.

## Menú del port (Select)
No es del juego original: es del port nativo. Se abre con **Select** en el
menú principal o en carrera (en carrera pausa), cruceta arriba/abajo mueve
y izquierda/derecha cambia. Todo se guarda en `gamedata/ctrds.cfg`.
Opciones completas, en orden:

1. **RESOLUTION**: resolución interna 240p (1X), 480p (2X), 720p (3X)…
2. **FPS CAP**: 30, 60, 90, 120 o sin límite.
3. **SHOW FPS** (nuevo v1.3): contador FPS visible arriba a la izquierda,
   actualizado cada medio segundo. También `show_fps=1` en `ctrds.cfg`.
4. **ASPECT**: 4:3 original o panorámico según pantalla.
5. **FXAA**: suavizado de bordes.
6. **CRT**: efecto tubo/scanlines.
7. **DITHER**: tramado PS1 original.
8. **DRAW DISTANCE**: NORMAL o FAR (dibuja unas 3× más lejos; lastra H700).
9. **SPEED / TURN / JUMP / GRAVITY**: multiplicadores de jugabilidad %.
10. **UNLOCK CHARACTERS**: todos los personajes seleccionables.
11. **UNLOCK GATES**: puertas de madera del modo aventura sin llave.
12. **UNLOCK PORTALS**: portales y garajes de jefe abiertos.
13. **SKIP INTRO**: salta intros.
14. **SKIP HINTS**: salta pistas de la máscara en aventura.
15. **EXIT GAME**: salir del juego.

### Ajustes recomendados en H700 (RG40XX H, 1 GB)
Instalaciones nuevas arrancan en 1X/30 (seguro). Ajuste probado en hardware en RG40XX H: **RESOLUTION 480p (2X), FPS CAP 30, DRAW DISTANCE
NORMAL, FXAA/CRT OFF, ASPECT 4:3 y `pgxp_textures=0` en `ctrds.cfg`**:
carreras estables en torno a 30 fps y mucho más nítido. A 2X/60 o 3X la
media en carrera baja según los logs. Tu cfg no se pisa al actualizar.
Para coop 2-4, valora bajar a 1X/30 antes de probar. Guía completa de
datos en `GUIA-GAMEDATA.md`.

## Coop/VS local y HDMI (falta probarlo)
Pantalla partida 1-4 en la misma consola, un mando por jugador (no
mueve dos personajes el mismo mando): 2 jugadores mitades, 3-4
cuadrantes. El código trae multitap virtual para 4 mandos SDL; el
integrado es jugador 1 y los extra USB/BT serían 2-4 si Knulli/SDL
los enumeran (sin verificar en RG). La v1.3 evita que el integrado se
abra dos veces como jugador 1 y 2, que es lo que hacía la v1.2.
HDMI: la RG40XX H tiene mini-HDMI; conéctalo antes de lanzar el port
para que Knulli/PortMaster reporten la TV. La idea es jugar coop/VS
en TV con varios mandos Bluetooth/USB, pero falta probarlo.

## Controles
Cruceta/stick dirección, A acelerar/confirmar, B frenar/volver,
X objeto, LB/RB derrape, Start pausa, Select menú del port,
Select+Start salir.
