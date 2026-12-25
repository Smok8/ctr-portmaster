# Crash Team Racing — build

Base: CTR Fusion https://github.com/Ufoex/ctr-native-fusion commit
`2a5f3cc8b9277108abdb76a49adcfd0149fe89a5` (fork CTR-DS 64-bit/Android
GLES3 de ctr-native, GPL-3.0, BUILD=926). SDL3 3.4.18 propio reutilizado
de OpenCMR2 con parche evdev incluido en `parches-codigo/`.

## Parches
```bash
git clone https://github.com/Ufoex/ctr-native-fusion
cd ctr-native-fusion && git checkout 2a5f3cc8b9277108abdb76a49adcfd0149fe89a5
git apply ../parches-codigo/0001-ctr-fusion-portmaster-h700.patch
```
SDL3: aplicar `0002-sdl3-evdev-pads-integrados.patch` sobre SDL 3.4.18
(clasificación evdev sin libudev + botones en orden ascendente evdev,
orden SDL2 que espera el mapping de PortMaster).

## Cross aarch64
Toolchain clang 23 + sysroot jammy (patrón OpenCMR2/Witch Blast),
cortex-a53, lld. Opciones clave: `CTR_FORCE_32BIT=OFF` (LP64),
`CTR_GLES3_FBDEV=ON` con SDL3 externo parcheado (video dummy, mando
evdev, audio ALSA), renderer ES 3.00 + EGL fbdev propio, sin `-msse`
en aarch64, `CTR_ASSETS_DIR` a `ports/ctr/gamedata`. GLIBC máx 2.34.
Detalle, errores y comandos en `COMO-SE-HIZO.md`.

## Empaquetado
Layout PortMaster en `package/` (sin binarios ni datos BYOF en el pack
git): `CrashTeamRacing.sh` + `ctr/` + cover/screenshot PNG 640x480 en
raíz y en `ctr/`, `port.json` version 4 exp:false, `gameinfo.xml`
apuntando a `./ctr/cover.png`, cero symlinks, COMO-SE-HIZO fuera del
zip jugable. Zip final v1.5 SHA-256 en TRASPASO.
