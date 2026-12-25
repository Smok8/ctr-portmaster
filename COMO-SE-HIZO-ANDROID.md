# Cómo se hizo CTR Fusion ES Android v1.5

Base: CTR Fusion commit 2a5f3cc8 con el mismo árbol parcheado que compiló la
v1.5 de PortMaster (castellano language=6, pack pal-voices, categoría XA
MUSIC con manifiesto NTSC-U, pool de osciladores LP64, SHOW FPS, mando no
duplicado, distancia normal). Copia de trabajo en `src/`, sin tocar el árbol
PortMaster.

Cambios Android propios:

- `applicationId com.ctrnative.fusion.es`, versionName 1.5-es, solo arm64-v8a,
  etiqueta CTR Fusion ES, actividades con nombre completo.
- Launcher: opción Idioma/Castellano en ajustes y botón de importar voces
  PAL. El importador NTSC-U/CHD ya existía upstream (selector SAF, copia a
  `getExternalFilesDir()/assets`, es decir
  `Android/data/com.ctrnative.fusion.es/files/assets/`).
- `PalVoiceExtractor.java`: equivalente Java de
  `extract_pal_voices.py --language SPN`. Lee el BIN PAL por
  ParcelFileDescriptor/FileChannel con búsqueda aleatoria, valida PVD
  ISO9660 y manifiestos ENG/ITL/FRN, copia SPN.XNF como Form1 y los XA de
  EXTRA/GAME como sectores raw 2352 sin transcodificar. Salida atómica:
  `mods/pal-voices.importing` -> `mods/pal-voices`; al terminar escribe
  `language=6`. Probado con disco sintético ISO9660: extrajo XNF + 2 XA.
- Renderer: guardas `__ANDROID__` para execinfo/backtrace del debug
  PortMaster, no disponible en bionic.

Build: Gradle no pudo bajar AGP 8.7.3 en este entorno (proxy/SSL de Java;
curl sí), así que APK empaquetado manualmente con herramientas locales:
CMake+NDK 27.3 arm64 Release (libctr_native.so + libSDL3.so), aapt2,
javac UTF-8 con core-lambda-stubs, d8 min-api 21, zipalign y apksigner con
clave debug propia guardada en `signing/` (no compartir). Script en
`build-apk-manual.sh`. Verificado: apksigner v1/v2/v3, aapt badging
com.ctrnative.fusion.es 1.5-es, launchable activity correcta, solo
lib/arm64-v8a, sin ctr-u.bin ni voces dentro.

Confirmado en Retroid Pocket 5 real en hardware real (2026-12-25): instalación,
importadores con sus discos NTSC-U+PAL, voces e idioma en castellano y
aspecto 16:9 se ven geniales. Coop/VS con varios mandos Bluetooth sigue
sin probar. PGXP queda activado por defecto (pgxpTextures=1 en ctrds.c):
el pgxp_textures=0 recomendado en H700 no se aplica a Android/Snapdragon.
