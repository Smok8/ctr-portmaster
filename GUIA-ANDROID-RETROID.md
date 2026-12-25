# CTR Fusion ES v1.5 para Android / Retroid Pocket 5

APK propio arm64 con nuestros arreglos de la v1.5 de PortMaster: textos en
castellano, importador de voces PAL, música sin espera de un minuto, crash de
partículas corregido, contador FPS opcional y mando duplicado corregido.
**Sin datos del juego dentro del APK.** Probado en Retroid Pocket 5 real
(2026-12-25): se ve genial a 16:9, a resolución 5x va a 60 fps clavados
y el importador de voces/idioma funcionó.

## Qué necesitas en la SD

Pon los dos archivos en cualquier carpeta visible de la SD o memoria interna:

1. Tu disco NTSC-U revisión 926: `ctr-u.bin` raw MODE2/2352, o `ctr-u.chd`.
2. Tu disco PAL/EUR: BIN raw MODE2/2352 (el `.cue` no se usa; un ISO 2048 no vale).

Deja unos 700 MB libres: el NTSC-U se copia entero a la carpeta de la app y
las voces SPN extraídas ocupan decenas de MB. El PAL no se copia entero.

## Instalación paso a paso

1. Instala `ctr-fusion-es-v1.5-android.apk`. Android pedirá permitir
   instalar apps de esa fuente; es un APK firmado con clave debug propia.
   Convive con el CTR Fusion oficial porque usa otro identificador
   (`com.ctrnative.fusion.es`), así que no pisa su instalación ni sus datos.
2. Abre **CTR Fusion ES**.
3. Pulsa seleccionar disco y elige tu NTSC-U `.bin` o `.chd` de la SD.
   La app lo valida y lo copia a
   `Android/data/com.ctrnative.fusion.es/files/assets/ctr-u.bin`
   (o `.chd`). El original de la SD no se toca; después puedes borrarlo de
   la SD si quieres recuperar espacio, pero guárdalo en tu PC.
4. Pulsa **Importar voces castellano (disco PAL/EUR .bin)** y elige tu BIN
   europeo. La app lee el ISO9660, extrae solo `XA/SPN.XNF`,
   `XA/SPN/EXTRA/*.XA` y `XA/SPN/GAME/*.XA` como sectores raw originales y
   los coloca en `Android/data/com.ctrnative.fusion.es/files/assets/mods/pal-voices/`.
   Al terminar pone `language=6` (castellano) en `ctrds.cfg`.
5. Ajustes recomendados para Retroid Pocket 5 (16:9 OLED):
   - **Idioma: Castellano**
   - **Aspect: Widescreen** (ensancha campo de visión, no estira)
   - **Resolution: 1200p (5x)**, confirmado en Retroid Pocket 5 a **60 fps clavados**
   - **Frame cap: 60**
   - **Draw distance: Normal** primero; Far si mantiene fps
   - FXAA/CRT a gusto; cuestan GPU
   - **PGXP: déjalo activado** (`pgxp_textures=1`, por defecto). El `=0`
     era un recorte para la H700 de la RG; en Snapdragon no hace falta
     y con PGXP las texturas no ondulan como en la PS1 original.
6. Pulsa PLAY. En el menú Select dentro del juego tienes también resolución,
   FPS CAP, SHOW FPS, aspecto, distancia y desbloqueos.

## Permisos

El selector de archivos de Android da permiso de lectura solo a los dos
archivos que elijas; no hace falta conceder acceso a todos los archivos para
importar. El manifiesto conserva permisos de almacenamiento heredados del
proyecto y la actividad del juego puede pedir acceso total en Android 11+;
puedes denegarlo y seguir usando el selector, pero si algo no carga,
concederlo descarta esa causa. La app escribe solo en su carpeta
`Android/data/com.ctrnative.fusion.es/files/`.

## Castellano: qué sale y qué no

- Textos: castellano desde el propio NTSC-U (`language=6`).
- Voces XA de ayuda, máscara, jefes y personajes: castellano desde tu PAL.
- Intro/final/podio: siguen en inglés, como en PortMaster, para evitar la
  espera de un minuto por manifiesto mezclado.
- Algunas voces muestreadas de personaje pueden seguir en inglés.

## Si algo falla

- No borres datos de la app antes de mirar: ahí están disco, voces y cfg.
- Revisa que existan `assets/ctr-u.bin` (o `.chd`),
  `assets/mods/pal-voices/XA/SPN.XNF` y `assets/ctrds.cfg` con `language=6`.
- Log por USB/adb: `adb logcat -s CTR-Native:V CTRNativeInput:V SDL:V AndroidRuntime:E`
- Pásame foto del launcher, qué disco elegiste y ese log si cae.

## Enlaces base

- CTR Fusion: https://github.com/Ufoex/ctr-native-fusion
- ctr-native: https://github.com/CTR-tools/ctr-native
- High Octane (extractor PAL original): https://github.com/Rinnegatamante/Crash-Team-Racing-High-Octane
- CTR-3D: https://github.com/zando95/CTR-3D
