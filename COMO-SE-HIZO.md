# Crash Team Racing — cómo se hizo (v1.5 publicable, 2026-12-25)

Base: CTR Fusion https://github.com/Ufoex/ctr-native-fusion (fork CTR-DS
64-bit/Android GLES3 de ctr-native, GPL-3.0, BUILD=926). Clon leído en
`src-fusion/` commit 2a5f3cc8b9277108abdb76a49adcfd0149fe89a5.
**No compilado aún**: el clon saltó en comprobación de seguridad de
ejecución; pendiente permiso expreso para compilar código de
terceros. Solo lectura de README_CTRDS.md y CMakeLists.txt.

Ruta prevista (patrón OpenCMR2): LP64 `CTR_FORCE_32BIT=OFF`, SDL3 propio
aarch64 mínimo (video dummy, evdev botones orden SDL2, ALSA), contexto
EGL fbdev GLES3 propio, shaders GLSL ES 3.00, quitar `-msse`, target_fps=30,
internal_scale=1, aspect 4:3. BYOF NTSC-U 926 BIN MODE2/2352 en
`ports/ctr/gamedata/ctr-u.bin`; PAL solo donante voces ES.
Verificado: nada en hardware. Host no probaría Mali fbdev ni coop.

## v1 experimental 2026-12-25 (permiso expreso: "Tienes permiso")
- Host x86_64 LP64 (`-DCTR_FORCE_32BIT=OFF`): compila y enlaza; sin disco
  pide assets NTSC-U (BIGFILE.BIG, SOUNDS/KART.HWL, TEST.STR, XA/ENG.XNF)
  o `ctr-u.bin`. Primer configure falló por XCURSOR de SDL vendorizado;
  se desactivó XCURSOR/XINPUT/XFIXES/XRANDR en host.
- Cross aarch64: toolchain clang 23 + sysroot jammy de OpenCMR2/Witch Blast,
  cortex-a53, lld. Parche propio (3 archivos, +117/-15): `-msse` solo x86;
  opción `CTR_GLES3_FBDEV` con SDL3 externo (se reutiliza la libSDL3.so.0
  parcheada y probada de OpenCMR2: dummy+evdev orden SDL2+ALSA, botones
  evdev ascendentes); renderer: ruta ES 3.00 de Android activada en Linux,
  contexto EGL fbdev propio (dlopen libEGL.so.1, ventana fbdev panel,
  eglSwapBuffers, glad vía eglGetProcAddress/libGLESv2), ventana SDL dummy
  sin OPENGL; `CTR_ASSETS_DIR` apunta a ports/ctr/gamedata.
- QEMU aarch64: `--version` OK y sin disco pide assets igual que host
  (stub libasound solo para QEMU; en RG lo da el firmware). GLIBC máx 2.34.
- Paquete ctr-v1.zip autoinstall, SHA-256
  35fe2c9501dfb67f7dd750e05716a25481638ba3f2fd900ce63718063631512b,
  unzip -t OK, cero symlinks, ejecutables en zip, sin COMO-SE-HIZO dentro,
  port.json v4 exp:false, cfg semilla target_fps=30 internal_scale=1
  aspect_mode=0 widescreen=0, watchdog off, gptk vacío.
- Sin probar en RG: Mali fbdev real, rendimiento, audio, mandos/coop 1-4,
  copa entera (punteros LP64), español. Solo su RG con su disco lo dice.

## v1 en RG real y v1.1 banda negra (2026-12-25)
- Probado en hardware: v1 en RG40XX H/Knulli con su `ctr-u.bin` (605.698.800
  bytes): **arrancó, música bien**, menús a 30 fps estables (log: audio
  60/s ALSA, EGL 1.4 fbdev 640x480, GLES 3.2 Mali-G31, salida limpia
  exit 0), pero imagen descuadrada con **banda negra vertical izquierda
  de unos 3 cm**.
- Causa, en el log: `*Drawable: 1920x1080`. `main.c` pide ventana
  1920x1080 a SDL (dummy, solo input/audio) y ese tamaño se colaba en
  `g_windowWidth/Height`, mientras la superficie EGL fbdev real es
  640x480 (env `CTR_PANEL_WIDTH/HEIGHT` del launcher). El viewport de
  presentación 4:3 salía 1440x1080 en x=240; sobre el framebuffer real
  640x480 eso es banda negra izquierda de 240px = 37,5% del ancho
  ≈ 3,0 cm en el panel de 4" de la RG40XX H, y resto recortado. Ni
  widescreen (cfg `widescreen=0 aspectMode=0`, log `4:3`), ni
  internal_scale (1x), ni el cfg: era el drawable ficticio.
- Arreglo v1.1 (solo `platform/native_renderer.c`): helper
  `CtrPanelSize()` lee `CTR_PANEL_WIDTH/HEIGHT` (fallback 640x480);
  en build fbdev `NativeRenderer_InitialiseRender` ignora el tamaño
  pedido y usa el panel para ventana SDL dummy, EGL y viewport, así
  `SDL_GetWindowSizeInPixels` ya reporta el panel. Log nuevo al cambiar
  el viewport: `*Present viewport: x=.. y=.. WxH in window WxH aspect
  ..` — en su RG debe salir `x=0 y=0 640x480 in window 640x480 aspect
  4:3` y `*Drawable: 640x480`. Sin tocar audio, input ni cfg.
- Portada nueva en condiciones: arte generado 1280x960 (karts, trofeo,
  bandera a cuadros) + título CTR / CRASH TEAM RACING entero compuesto
  con PIL (`make-cover.py`); cover PNG 640x480 en raíz del zip y en
  `ctr/`, misma imagen como screenshot provisional (captura real de
  gameplay pendiente de foto en hardware) y
  `portada-publicar-ctr.png` 1280x720. Revisadas visualmente.
- Entregables: completa autoinstall `ctr-v1.1.zip` SHA-256
  db74a6e0e50bee766032fff9ab3344b36fbd8dd742065500426efa70204d01a8;
  parche v1→v1.1 encima de `ports/` SHA-256
  27feefeec8758dc81a6b2bf93b0cac2917ab9a24f71f85ee54e44cf7b3051885
  (listado: CrashTeamRacing.sh + ctr/README.md + ctr/cover.png +
  ctr/screenshot.png + ctr/ctr.aarch64); rollback v1.1→v1 encima de
  `ports/` SHA-256
  785eec7b56e2cbca03d3db82bdc52d0bef1e6e0d26530c872b1a6ce46288e8fd.
  `unzip -t` OK en los tres, cero symlinks, ejecutables en zip, sin
  COMO-SE-HIZO dentro. Post NO PUBLICAR.
- Pendiente de su RG: imagen a pantalla completa sin banda, foto,
  controles, carrera/copa entera (punteros LP64), coop 1-4 mandos
  extra, español según su copia.

## v1.1 en RG y v1.2 castellano/coop (2026-12-25)
- Confirmado en hardware: v1.1: menús se ven bien a pantalla completa, música
  bien. Log `log-888329d0.txt`: `Drawable 640x480`, viewport x=0 y=0
  640x480 aspect 4:3, EGL fbdev GLES 3.2 Mali-G31, ALSA 44100.
  Rendimiento: menús mayormente 30,0 fps (85 muestras, mediana 29,9);
  carrera 73 muestras media 23,2 fps, mediana 23,2, rango 14,9-29,8,
  tramo final 15-17 fps; audio carrera ~60,0/s estable (mín 58,8).
  Salida limpia exit 0. Solo se enumeró el mando integrado
  (event1/js0); event0/event2 rechazados (teclas, no mandos).
- Castellano textos: el BIGFILE NTSC-U trae los 8 archivos de idioma
  (`LOAD_LangFile` índice 6=es, `BI_LANGUAGEFILE+lang`); upstream
  forzaba 1=en en `MainMain.c`. v1.2: `language` en ctrds.cfg
  (defecto 6, 1=inglés), launcher lo añade si falta.
- Voces: NTSC-U solo XA inglés (`XA/ENG.XNF`, `XA/ENG/GAME|EXTRA`
  hardcodeado en native_audio). v1.2: si existe pack PAL del usuario
  en `gamedata/mods/pal-voices/XA/SPN.XNF` (o `gamedata/XA/SPN.XNF`),
  XA de voces usa ese prefijo y manifiesto; si no, ENG. Extracción
  con `extract_pal_voices.py --language SPN` de High Octane/CTR-3D
  desde su disco PAL raw 2352. Sin redistribuir datos. Voces
  muestreadas KART.HWL pueden seguir en inglés.
- Coop: código con 4 slots SDL (`PLATFORM_INPUT_PAD_COUNT=4`),
  multitap virtual si hay mando en slot 3-4, pantalla partida
  original 1-4 (2 mitades, 3-4 cuadrantes), un mando por jugador.
  Sin verificar con mandos extra en Knulli: SDL propio evdev sin
  libudev, mapping solo del integrado vía SDL_GAMECONTROLLERCONFIG;
  un mando BT/USB sin mapping puede salir como joystick ignorado.
  v1.2 loguea `[CTR Input] gamepad slot N (player N+1): nombre` y
  joysticks sin mapping.
- Rendimiento v1.2: `increase_draw_distance` venía a 1 por defecto
  en el fork (render ~3x lejos) y el cfg semilla no lo tocaba;
  defecto cambiado a 0 y launcher lo añade si falta. Sin confirmar
  mejora en RG.
- HDMI: RG40XX H mini-HDMI, Knulli lo soporta; conectar antes de
  lanzar para que PortMaster reporte la TV (launcher usa
  DISPLAY_WIDTH/HEIGHT como panel, viewport 4:3 con bandas en TV
  16:9). Sin probar por HDMI; ideal coop TV si mandos enumeran.
- Entregables v1.2: completa autoinstall `ctr-v1.2.zip` SHA-256
  703eaafa26d10299aba55edc5864085b50d1cadc1607cb3bb847aa29a788d320;
  parche v1.1→v1.2 encima de `ports/` SHA-256
  5664575b6923a6a0a56bd56d57500e76b0df202f3982bd770f0b3e0b354123f4
  (CrashTeamRacing.sh + ctr/ctr.aarch64 + ctr/README.md);
  rollback v1.2→v1.1 SHA-256
  f1f9f9300fb4d3fb4589527815d623f8dcdb83e1e3bfd89af6c3e7d03f33bd67.
  unzip test OK, cero symlinks, sin COMO-SE-HIZO dentro.
  Post NO PUBLICAR. Pendiente RG: textos ES, fps carrera v1.2,
  mando extra coop, HDMI, copa entera.

## Voces castellano: guía Windows (2026-12-25)
El EUR también está disponible en BIN/CUE. Verificado contra High Octane
(Rinnegatamante, GPL-3.0) y CTR-3D: Python 3.11+, BIN PAL raw
MODE2/2352 (`SCES-02105`; el `.cue` no se usa, un ISO 2048 perdió el
XA), `python extract_pal_voices.py TU_EUR.bin --language SPN`, salida
`pal-voices/XA/SPN.XNF` + `XA/SPN/{GAME,EXTRA}/Sxx.XA` sin
transcodificar (sectores raw 2352). Destino v1.2:
`ports/ctr/gamedata/mods/pal-voices/`; log esperado
`[CTR Native] XA voices: mods/pal-voices/XA/SPN (language=6)`.
Entregados `GUIA-VOCES-CASTELLANO-WINDOWS.md` y ayudante
`extraer-voces-ctr.bat`/`.ps1` (busca Python 3.11+, valida extensión y
tamaño múltiplo de 2352, descarga el extractor oficial si falta o usa
el del usuario, extrae SPN, verifica salida y copia opcional a la SD).
Sin audio ni datos del juego en el ayudante; tamaño exacto lo imprime
el extractor (orden de decenas de MiB por idioma).

## v1.2 en RG: castellano, voces y rendimiento (logs 2026-12-25)
- Confirmado en hardware: v1.2 en RG40XX H/Knulli: textos en castellano y voces
  de ayuda en castellano con su pack PAL. Logs `log-aa45b39c.txt` y
  `Crash_Team_Racing.log` son la misma sesión (391 muestras FPS idénticas;
  el segundo es el log interno del juego, sin cabecera del launcher).
- Cabecera: `voces PAL: pack detectado`, `[CTR Native] XA voices:
  mods/pal-voices/XA/SPN (language=6)`, cfg `language=6 drawDistance=0`,
  viewport 640x480 4:3, EGL fbdev GLES 3.2 Mali-G31, ALSA, exit 0, sin
  errores. Audio ~60,0/s en carrera y menús (mín. 59,1 en carrera 2X).
- Rendimiento presentado (muestras de 2 s): menú 1X cap30 mediana 30,0
  (14/15 >=29, la baja es arranque); menú 2X cap60 media 25,3 mediana
  26,0; menú 3X cap60 media 19,6 mediana 18,4; **carrera 2X cap60 media
  18,7 mediana 18,4, rango 15,4-23,9, 52/64 muestras <20, ninguna >=29**;
  carrera 3X cap60 media 12,2 mediana 12,3, rango 9,2-18,4. Comparado con
  v1.1 carrera media 23,2 (1X, cap30, draw distance triple): quitar la
  distancia triple no compensó subir a 2X/3X y cap60. La percepción de
  Smok («a x2 y 60 va genial, se ve mucho mejor») encaja con velocidad
  de juego y audio correctos por delta-time y mucha más nitidez, pero el
  log dice que no alcanza 60 ni 30 sostenidos en carrera a 2X.
- Recomendado H700 por defecto (instalaciones nuevas, sin pisar cfg
  existente): 1X, cap30, draw NORMAL, FXAA/CRT off, 4:3. 2X queda como
  opción bonita a sabiendas; para coop bajar a 1X/30.
- Menú Select (del port, no del juego): RESOLUTION, FPS CAP, ASPECT,
  FXAA, CRT, DITHER, DRAW DISTANCE, SPEED/TURN/JUMP/GRAVITY,
  UNLOCK CHARACTERS/GATES/PORTALS, SKIP INTRO/HINTS, EXIT GAME. Online
  existe en código pero está oculto (sin servidor público). Se abre en
  menú principal o carrera (pausa), cruceta mueve/cambia, guarda en
  `gamedata/ctrds.cfg`. Documentado entero en README.
- **Bug coop en el log:** el mando integrado salió dos veces,
  `gamepad slot 0 (player 1)` y `gamepad slot 1 (player 2)`, mismo
  nombre. Causa en `platform/native_input.c`: `NativeInput_OpenController`
  no guardaba el instanceId en `s_controllerToSlotMapping`, así que el
  evento GAMEPAD_ADDED posterior a `SDL_GetGamepads` no reconocía el pad
  ya abierto y lo abría otra vez en el siguiente slot. Con eso, un solo
  mando movería dos jugadores en pantalla partida.

## v1.3: dedupe mandos + SHOW FPS (2026-12-25, sin probar en RG)
- Input: al abrir se guarda `s_controllerToSlotMapping[slot]=instanceId`;
  `FindSlotForDeviceIndex` también casa por instanceId abierto;
  `OpenController` rechaza un instanceId ya abierto en cualquier slot;
  al cerrar se limpia el mapping. Un mando físico, un slot. Log esperado
  sin mando extra: solo `slot 0 (player 1)`.
- FPS visibles: no había overlay en código/cfg, solo la línea FPS en log
  cada 2 s. Añadido `showFps`/`show_fps` (defecto 0), fila **SHOW FPS**
  tras FPS CAP en el menú Select, overlay `FPS xx.x` arriba a la
  izquierda con la fuente pequeña del juego en la misma OT UI del menú,
  valor presentado actualizado cada 0,5 s en `Platform_CalcFPS`.
  Visible en menú principal y carrera; no en cutscenes/podio/carga,
  igual que el menú Select. Launcher siembra `show_fps=0` si falta, sin
  tocar resolución/fps ya ajustado en su cfg.
- Build aarch64 Release con el mismo toolchain clang 23/sysroot jammy,
  GLIBC máx 2.34, NEEDED libSDL3/libstdc++/libm/libc. Sin probar en RG:
  overlay, dedupe con mando extra, coop 1-4, copa entera, HDMI.
- Post Telegram con mimo pero **NO PUBLICAR** hasta coop/copa.
- Entregables v1.3: completa autoinstall `ctr-v1.3.zip` SHA-256
  69719bba30e45e3675c34fe39f043738754be33b058174b2ecebcb6c2b25012c;
  parche v1.2→v1.3 encima de `ports/` SHA-256
  36a406977440900ed2cbad4bfb2967fcacd60ccf59a0e1bcbc942ac3709e4ce6
  (CrashTeamRacing.sh + ctr/ctr.aarch64 + ctr/README.md, no toca
  gamedata/cfg); rollback v1.3→v1.2 SHA-256
  88802e60c70969976cbbdbb148ed72f0d581d6f753234e6c33ce3b002541c994.
  unzip -t OK, cero symlinks, ejecutables en zip, cover 640x480 raíz y
  en ctr/, sin COMO-SE-HIZO dentro.

## Crash a 2X y v1.4-debug (2026-12-25, sin probar en RG)
- En hardware: una pista concreta crashea varias veces a 2X (segfault
  exit 139 en log, carrera 2X/30 pgxp_textures=0 media 28,45 fps);
  la misma pista a 1X la completó y salió exit 0 (media 28,32 fps,
  prácticamente igual: cuello CPU, no fill-rate ni memoria, target
  2X ~1024x480 unos pocos MB). Hipótesis: bug del camino de
  renderizado escalado (target RGBA + copias framebuffer/VRAM que a
  1X no pasan), disparado por contenido de esa pista. Nombre de
  pista no salía en logs. Música que tarda en entrar en carrera:
  no encaja con el original (música secuenciada HOWL, lista hacia
  la cuenta atrás); pendiente cronometrar y si pasa en todas.
- v1.4-debug temporal NO PUBLICAR, igual gameplay, opt-in
  `CTR_DEBUG_LOG=1` desde el launcher: en `LOAD_LevelFile` log
  `[CTR-DEBUG] level-load id name prev gameMode1/2 players bots
  currLEV scale pgxp_textures drawDistance language`; en renderer
  anillo de 64 operaciones framebuffer/VRAM (ensure/bind target,
  post-chain, draw-vram-region, present-scaled, load-from-vram,
  readback glReadPixels, offscreen, gpu-pack-to-vram,
  store-framebuffer, copy/read-vram con flag outOfBounds,
  update-vram, present, companion) con seq/frame/escala/main/PGXP
  y coordenadas/tamaños, repetidas deduplicadas al imprimir,
  errores GL tras operaciones clave, y handler SIGSEGV/SIGBUS/
  SIGABRT que vuelca últimas 64 ops + backtrace (binario con
  debug_info, no stripped) a stderr antes de re-lanzar la señal.
  Launcher guarda `log-anterior.txt` y vuelca cfg relevante.
  Build aarch64 mismo toolchain, GLIBC máx 2.34, QEMU --version OK
  (stub ALSA vacío solo para QEMU; en RG lo da el firmware).
- Portada arreglada: la chica del kart rosa ya no es humana, es
  personaje animal tipo ardilla/bandicoot (orejas, hocico, cola
  grande, coleta rubia) como se pidió; arte editado desde el
  anterior, cover 640x480 título entero en raíz y en ctr/,
  portada-publicar 1280x720, revisadas visualmente.
- Entregables: completa autoinstall `ctr-v1.4-debug.zip` SHA-256
  0e8e6f56af4aa7e132678f10af2759d0b67f421be891b2f8057209d5f676a7d5;
  parche v1.3→v1.4-debug encima de `ports/` SHA-256
  ffbbceb19b8dad5e69412ed2babe63e07ec7da002e065770ba50cfe22a7a095b;
  rollback a v1.3 encima de `ports/` SHA-256
  286676536e7f727ee15dde18a6134aba744c7f67e605159c356bfcdf813a67f5.
  unzip -t OK, cero symlinks, ejecutables en zip, sin COMO-SE-HIZO
  dentro, port.json v4 exp:false. Post NO PUBLICAR.
- Prueba pedida: misma pista a 2X tal cual (pgxp_textures=0 como
  estaba), si crashea NO relanzar antes de copiar
  `ports/ctr/log.txt` (+ log interno `Crash Team Racing.log` si
  aparece) y decir pista/modo/sitio/vuelta y segundos hasta oír
  la música. Sin afirmar arreglo: es diagnóstica.

## Crash cazado y v1.4 normal (2026-12-25, sin probar en RG)
- Repetido en hardware con v1.4-debug: primero Coco Park (`asphalt1`) sin
  crash, casi 30 fps a 2X, música entrando casi al minuto con motor y
  efectos sonando. Después sesión larga con `asphalt1`, `cave1`,
  `island1` y otra vez `asphalt1` a 2X/30 pgxp=0: música desde el
  principio un poco baja y segfault exit 139 en la segunda Coco Park.
  Últimas operaciones framebuffer/VRAM normales, sin errores GL ni
  rectángulos fuera de VRAM; no era el renderer escalado.
- Backtrace resuelto con addr2line sobre el binario debug:
  `Particle_OnDestroy` (`game/Particle.c:241`, `osc->next`) <-
  `Particle_UpdateList` <- `MainFrame_GameLogic` <- `CTR_Main`.
  Lista de osciladores de una partícula corrupta al destruirla.
- Causa raíz LP64: `sizeof(struct ParticleOscillator)` es 0x20 en
  64-bit (next+prev de 8 bytes + campos), pero
  `MainInit_JitPoolsNew` inicializaba su pool con itemSize fijo
  `0x18`, el tamaño retail 32-bit. Stride 24 < struct 32: osciladores
  vecinos se pisaban 8 bytes (min/max y punteros del siguiente slot),
  corrompiendo cadenas de forma intermitente según partículas vivas.
  Explica crash solo a veces, en pistas con más partículas/osciladores,
  y que a 1X una pasada no cayera (timing, no resolución).
- Arreglo v1.4: pool con `sizeof(struct ParticleOscillator)`;
  contabilidad LP64 de overhead incluye osciladores
  (0x80 * 8 = 0x400) y `CTR_NATIVE_MEMPACK_LP64_POOL_OVERHEAD_MAX`
  pasa de 0x9ec0 a 0xa2c0. Auditados demás pools: thread/instance/
  particle/rain ya usaban sizeof, stacks ya nativos; oscilador era
  el único tamaño retail fijo. Launcher ya sin `CTR_DEBUG_LOG=1`
  (log normal, no 15 MB). Cover ardilla de la debug.
- Música: en esta sesión salió desde el principio un poco baja, frente
  a casi un minuto en la anterior; audio ~60/s estable en logs. Queda
  como síntoma intermitente de volumen/activación, sin causa demostrada
  en log (no hay líneas de canción). No se tocó audio en v1.4.
- Entregables: completa autoinstall `ctr-v1.4.zip` SHA-256
  1500e2894b6c35c2d2eeb545c1b06c15b57c9d4219cb68618d34e3ca811368e6;
  parche v1.4-debug→v1.4 encima de `ports/` SHA-256
  18a00d74836c407c09988bbcb41c0a4f3a75841ac3aa455eab9a611c466df547;
  rollback v1.4→v1.4-debug encima de `ports/` SHA-256
  be9e121d7e06fb0be52db6d1773c4896dc926a2be64f7f965e6310be5bd3c5a6.
  unzip -t OK, cero symlinks, GLIBC máx 2.34, sin COMO-SE-HIZO dentro.
  Post NO PUBLICAR hasta confirmar v1.4, coop y copa.

## Música/voces al minuto y v1.5 (2026-12-25, sin probar en RG)
- Confirmado en hardware: v1.4 en RG: ya no crashea, perfect. Quedaba música
  de carrera entrando justo al minuto y voces inglesas de personaje
  tampoco hasta que entra la música; motor/efectos sí sonaban.
- Análisis código: música de carrera es CSEQ/HOWL secuenciada, no XA.
  Voces de personaje son XA categoría GAME y `Voiceline_Update` no actúa
  mientras `XA_State != 0`. El estado RACE_INTRO reproduce XA categoría
  0 MUSIC (intro/final lap/podio) y solo pasa a TRAFFIC/RACING cuando
  XA queda IDLE; `Audio_SetMaskSong`/`Music_Adjust` arranca la CSEQ en
  RACING. Una pista XA de intro declarada larguísima explica a la vez
  música tardía, voces bloqueadas y motor sonando, y que a veces
  entrara desde el principio (índice de intro rota 0-3 entre carreras).
- Sospecha principal, introducida por nuestro parche PAL: categoría 0
  leía canal/archivo/sectores del manifiesto PAL `SPN.XNF` pero
  reproducía `XA/MUSIC/Sxx.XA` del NTSC-U, porque el extractor PAL solo
  extrae GAME/EXTRA. Manifiesto y archivo de discos distintos pueden
  declarar duración ~1 minuto para una frase corta.
- Arreglo v1.5 (`platform/native_audio.c`):
  `NativeAudio_XALanguagePrefixForCategory(0)` devuelve siempre
  `XA/ENG`, así categoría 0 usa `XA/ENG.XNF` + `XA/MUSIC` del mismo
  disco NTSC-U; categorías EXTRA/GAME siguen con pack PAL en
  castellano. Log nuevo solo categoría 0: id, archivo, canal,
  sectores de manifiesto/preparados, frames, rate y duración.
- Prueba contraste segura/reversible propuesta: renombrar
  `ports/ctr/gamedata/mods/pal-voices` a `pal-voices.off`, lanzar y
  correr; sin pack todo XA sale ENG del NTSC-U (voces ayuda/personaje
  en inglés esa prueba). Si música entra al principio, pack/manifiesto
  implicado; si sigue al minuto, no era el pack. Renombrar de vuelta
  a `pal-voices` restaura. Con v1.5 ya no hace falta para jugar, solo
  como contraste si v1.5 no lo arregla.
- Entregables: completa autoinstall `ctr-v1.5.zip` SHA-256
  f0956bee78ec9a91152efde470592fabc30c60b52c0d732aecd5c44f216a5dbc;
  parche v1.4→v1.5 encima de `ports/` SHA-256
  78d62345db75d0b7f6e06e4c2757642002246174984f0470a3dcb09dcc73063d;
  rollback v1.5→v1.4 encima de `ports/` SHA-256
  934b8d6158bbe77726a900da45062454361f7550cc5522da914271c08b4edf33.
  unzip -t OK, cero symlinks, GLIBC máx 2.34, cover ardilla raíz y
  en `ctr/`, sin COMO-SE-HIZO dentro. Post NO PUBLICAR hasta confirmar
  v1.5, coop y copa.

## Cierre v1.5 publicable (2026-12-25)
- Confirmado en hardware: v1.5 en RG40XX H/Knulli: música y voces en
  castellano desde los primeros segundos (ya sin espera de un minuto),
  estable en 30 fps a 2X con `pgxp_textures=0`, sin crash. Lo declara
  publicable/para compartir.
- Cierre solo documental/metadatos sobre el binario v1.5 ya probado:
  post SE PUEDE PUBLICAR con mimo sin exagerar, segundo documento
  `GUIA-GAMEDATA.md` (disco NTSC-U, voces PAL con ayudante Windows,
  cfg recomendada, coop/HDMI), README y port.json/gameinfo sin
  NO PUBLICAR. Zip completa final reempaquetada desde `package/`
  (mismo binario/launcher/cover ardilla), sin COMO-SE-HIZO dentro.
- Sin verificar: coop/VS con varios mandos Bluetooth/USB por HDMI a TV (falta probarlo), ROCKNIX, copa
  entera de principio a fin. Nada subido a git/PortMaster .

## Publicación v1.5 (2026-12-25)
- Publicado en @smok008/475-479 (portada/texto/zip/guía/ayudante de
  voces), índice anclado /422 enlazado al /476, repo
  github.com/Smok8/ctr-portmaster con release v1.5 normal y visible.
- El zip recibido por el bot traía metadatos internos «NO PUBLICAR»
  de la iteración anterior; el zip publicado se reempaquetó desde
  `package/` del pack git (docs/metadatos publicables) sobre el mismo
  binario y launcher probados en hardware, saneado a Smok e incluyendo
  `GUIA-GAMEDATA.md`. MD5 `0eba295f263d2d39cb3595fbf8da5bf1`,
  SHA-256 `7925cbff1ab6a3161c6f0edfa2d4332f0ff0a58eb249f61c3998e31eeaee4316`,
  validador autoinstall OK, `port.json` versión 4.
- Sin verificar sigue: coop/VS varios mandos, HDMI y ROCKNIX.
