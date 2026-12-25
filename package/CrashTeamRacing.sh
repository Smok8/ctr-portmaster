#!/bin/bash
# Crash Team Racing v1.5 BYOF experimental para PortMaster (aarch64). v1 arranco en RG40XX H/Knulli (musica, 30 fps menus) con banda negra izquierda; v1.1 corrige el viewport al panel real.
# CTR Fusion (decompilacion) parcheado a GLES3 sobre EGL fbdev Mali, SDL3 propio
# de OpenCMR2 (dummy+evdev orden SDL2+ALSA). Datos: ports/ctr/gamedata/ctr-u.bin
# (NTSC-U 926 BIN raw MODE2/2352) o ctr-u.chd. Select+Start salir.
XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
if [ -d "/opt/system/Tools/PortMaster/" ]; then controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then controlfolder="$XDG_DATA_HOME/PortMaster"
else controlfolder="/roms/ports/PortMaster"; fi
source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls
GAMEDIR=/$directory/ports/ctr
mkdir -p "$GAMEDIR/conf" "$GAMEDIR/savedata" "$GAMEDIR/gamedata"
cd "$GAMEDIR" || exit 1
[ -s "$GAMEDIR/log.txt" ] && cp -f "$GAMEDIR/log.txt" "$GAMEDIR/log-anterior.txt"
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1
echo "=== Crash Team Racing v1.5 BYOF experimental GLES3 fbdev ==="
echo "CFW_NAME=$CFW_NAME directory=$directory DISPLAY=${DISPLAY_WIDTH}x${DISPLAY_HEIGHT}"
ls -la "$GAMEDIR/gamedata" 2>/dev/null | head -20
if [ ! -s "$GAMEDIR/gamedata/ctr-u.bin" ] && [ ! -s "$GAMEDIR/gamedata/ctr-u.chd" ] && [ ! -s "$GAMEDIR/gamedata/BIGFILE.BIG" ]; then
  echo "FALTAN DATOS: copia tu disco NTSC-U revision 926 como BIN raw MODE2/2352"
  echo "a ports/ctr/gamedata/ctr-u.bin (o ctr-u.chd de tu mismo disco)."
  echo "Un ISO de 2048 no vale. Un PAL solo no sirve como disco de juego."
  sleep 5; exit 1
fi
# cfg semilla H700 junto a los assets (el juego la reescribe)
if [ ! -f "$GAMEDIR/gamedata/ctrds.cfg" ]; then
  printf 'target_fps=30\ninternal_scale=1\naspect_mode=0\nwidescreen=0\nlanguage=6\nincrease_draw_distance=0\nshow_fps=0\n' > "$GAMEDIR/gamedata/ctrds.cfg"
fi
# v1.2: textos en castellano por defecto (language=6; 1=ingles) y sin
# distancia de dibujo triple, que lastraba la carrera en H700.
grep -q '^language=' "$GAMEDIR/gamedata/ctrds.cfg" || echo 'language=6' >> "$GAMEDIR/gamedata/ctrds.cfg"
grep -q '^increase_draw_distance=' "$GAMEDIR/gamedata/ctrds.cfg" || echo 'increase_draw_distance=0' >> "$GAMEDIR/gamedata/ctrds.cfg"
# v1.3: overlay FPS opcional desde Select (SHOW FPS) o show_fps=1 en ctrds.cfg.
grep -q '^show_fps=' "$GAMEDIR/gamedata/ctrds.cfg" || echo 'show_fps=0' >> "$GAMEDIR/gamedata/ctrds.cfg"
if [ -d "$GAMEDIR/gamedata/mods/pal-voices/XA" ]; then echo "voces PAL: pack detectado en gamedata/mods/pal-voices/XA"; else echo "voces PAL: sin pack, voces en ingles (textos segun language)"; fi
export LD_LIBRARY_PATH="$GAMEDIR/libs.aarch64:$LD_LIBRARY_PATH"
export HOME="$GAMEDIR/conf"
export SDL_VIDEODRIVER=dummy SDL_AUDIODRIVER=alsa
export CTR_PANEL_WIDTH="${DISPLAY_WIDTH:-640}" CTR_PANEL_HEIGHT="${DISPLAY_HEIGHT:-480}"
export CTR_ASSETS_DIR="$GAMEDIR/gamedata"
export CTRDS_WATCHDOG=0
echo "ctrds.cfg relevante:"; grep -E "^(internal_scale|target_fps|pgxp_textures|hd_art|increase_draw_distance|language|show_fps)=" "$GAMEDIR/gamedata/ctrds.cfg" 2>/dev/null || true
SDL_GAMECONTROLLERCONFIG="${SDL_GAMECONTROLLERCONFIG:-$sdl_controllerconfig}"
if [ ! -f "$GAMEDIR/conf/no-swap-buttons" ]; then
  SDL_GAMECONTROLLERCONFIG=$(echo "$SDL_GAMECONTROLLERCONFIG" | sed -e 's/,a:/,A_SWAP:/;s/,b:/,a:/;s/,A_SWAP:/,b:/;s/,x:/,X_SWAP:/;s/,y:/,x:/;s/,X_SWAP:/,y:/')
fi
export SDL_GAMECONTROLLERCONFIG SDL_JOYSTICK_ALLOW_BACKGROUND_EVENTS=1
echo "panel=${CTR_PANEL_WIDTH}x${CTR_PANEL_HEIGHT} assets=$CTR_ASSETS_DIR"
echo "SDL_GAMECONTROLLERCONFIG=$SDL_GAMECONTROLLERCONFIG"
ls -la /dev/input 2>/dev/null; grep -E "^N: Name=|^H: Handlers=" /proc/bus/input/devices 2>/dev/null
chmod +x "$GAMEDIR/ctr.aarch64" "$GAMEDIR"/libs.aarch64/*.so* 2>/dev/null
[ -x "$GAMEDIR/ctr.aarch64" ] || { echo "ERROR: binario no ejecutable"; exit 1; }
$GPTOKEYB "ctr.aarch64" &
pm_platform_helper "$GAMEDIR/ctr.aarch64" 2>/dev/null
./ctr.aarch64
EXIT=$?
echo "CTR exit code: $EXIT"
kill -9 $(pidof gptokeyb) 2>/dev/null
pm_finish 2>/dev/null
exit $EXIT
