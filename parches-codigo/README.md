# Parches de código — CTR v1.5

- `0001-ctr-fusion-portmaster-h700.patch`: parche completo sobre CTR
  Fusion commit `2a5f3cc8b9277108abdb76a49adcfd0149fe89a5`, generado del
  árbol exacto que compiló v1.5 y verificado con
  `git apply --check --reverse`. Incluye: GLES3/EGL fbdev, viewport
  panel real, castellano/voces PAL, menú Select SHOW FPS, mando no
  duplicado, arreglo pool osciladores LP64 (crash partículas) y
  manifiesto XA MUSIC del mismo disco (música/voces sin espera).
  Aplicar: `git apply 0001-ctr-fusion-portmaster-h700.patch`.
- `0002-sdl3-evdev-pads-integrados.patch`: sobre SDL 3.4.18,
  clasificación evdev sin libudev y botones orden ascendente evdev.
- Launcher y ayudantes en `package/` y `stub/` son el resto del código.
