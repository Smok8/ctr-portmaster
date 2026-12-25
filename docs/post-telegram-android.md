# SE PUEDE PUBLICAR — Crash Team Racing v1.5 Android 🏁🐿️

![Portada CTR Android](portada-publicar-ctr-android-v1.5-x5.png)

## 🏎️💨 Crash Team Racing nativo en Android, en castellano

El mismo port nativo de la RG, recompilado para Android arm64: sin
emulador de PS1, código nativo desde la descompilación CTR Fusion.
Probado en **Retroid Pocket 5**: se ve genial, y el importador de
voces e idioma funcionó a la primera. 🏆

✅ **16:9 panorámico de verdad** en la OLED: ensancha el campo de
   visión, no estira la imagen 📺
✅ **Resolución interna 5X (1200p) a 60 fps clavados** en Retroid
   Pocket 5, probado en máquina real 🏎️💨
✅ **Textos en castellano** desde tu disco NTSC-U 🇪🇸
✅ **Voces en castellano** extraídas por la propia app desde tu
   disco PAL/EUR, sin PC de por medio
✅ Menú del port con **Select**: resolución, FPS CAP, contador FPS,
   aspecto, distancia de dibujo, filtros y desbloqueos 🎛️
✅ Música y voces desde los primeros segundos, crash de partículas
   de la v1.5 corregido también aquí

## 📥 Instalación (BYOF, tus copias)

No se incluye ningún dato del juego en el APK: necesitas tus discos.
Pon en la SD los dos archivos y la app hace el resto:

1. Instala `ctr-fusion-es-v1.5-android.apk` (convive con el oficial,
   usa otro identificador y no pisa sus datos).
2. Abre **CTR Fusion ES** y elige tu disco **NTSC-U revisión 926**
   en BIN raw MODE2/2352 (o CHD de tu disco). Se copia a la carpeta
   de la app; el original no se toca.
3. Pulsa **Importar voces castellano** y elige tu **PAL/EUR .bin**:
   extrae solo las voces SPN, las coloca y pone el idioma en
   castellano automáticamente. El PAL no se copia entero.
4. Ajustes: idioma Castellano, aspecto **Widescreen**, resolución
   **1200p (5X)**, límite **60**. Y a correr. 🏁

Guía completa en **GUIA-ANDROID-RETROID.md**. Deja unos 700 MB libres.

## 🎮 Controles

Mando integrado o externo: cruceta/stick dirección · **A** acelerar/
confirmar · **B** frenar/volver · **X** objeto · **LB/RB** derrape ·
**Start** pausa · **Select** menú del port. Sin mando hay controles
táctiles del proyecto base.

## 🔧 Técnica en corto

APK propio porque el oficial no trae nuestro castellano ni el
importador de voces PAL: lleva los arreglos de la v1.5 de PortMaster
(castellano, manifiesto de intro sin espera de un minuto, pool de
partículas LP64, SHOW FPS) más un extractor de voces en Java dentro
del launcher. En Android **no hace falta `pgxp_textures=0`**: eso era
un recorte para la H700; en un Snapdragon déjalo activado (`=1`, el
valor por defecto) y las texturas se ven estables, sin ondulación PS1.

⚠️ Honestidad: probado en Retroid Pocket 5 a un jugador. Coop/VS en
pantalla partida con varios mandos Bluetooth sigue por probar,
también aquí; si lo pruebas, cuenta qué tal. Intro/final/podio
siguen en inglés y alguna voz muestreada de personaje también.

## 🔗 En qué nos basamos

- **CTR Fusion** (base, build 64-bit y Android):
  https://github.com/Ufoex/ctr-native-fusion
- **ctr-native** (descompilación original de CTR):
  https://github.com/CTR-tools/ctr-native
- **Crash Team Racing: High Octane** (extractor de voces PAL):
  https://github.com/Rinnegatamante/Crash-Team-Racing-High-Octane
- **CTR-3D** (referencia de idioma y voces):
  https://github.com/tinaut1986/CTR-3D
- **SDL3** (mandos y audio):
  https://github.com/libsdl-org/SDL

Código GPL-3.0. Datos del juego: los tuyos, siempre.
