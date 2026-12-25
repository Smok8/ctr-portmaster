# BUILD — CTR Fusion ES Android v1.5

Base: CTR Fusion commit 2a5f3cc8 + parche PortMaster v1.5
(`parches-codigo/0001-ctr-fusion-portmaster-h700.patch` del pack RG) +
parche Android de este pack (`0001-ctr-fusion-android-es.patch`, sobre
ese árbol ya parcheado).

Requisitos: Android NDK 27.3, JDK, aapt2/d8/zipalign/apksigner de
build-tools. Gradle/AGP no bajó en el entorno de build (proxy/SSL de
Java), así que el APK se empaqueta a mano con `build-apk-manual.sh`:
CMake arm64-v8a Release (libctr_native.so + libSDL3.so), javac UTF-8,
d8 min-api 21, zipalign y apksigner. La clave de firma es debug propia
y NO va en el pack: genera la tuya con keytool si recompilas (el APK
resultante no actualizará el publicado si cambia la clave).

Verificación: apksigner v1/v2/v3, aapt badging
com.ctrnative.fusion.es 1.5-es, solo lib/arm64-v8a, sin ctr-u.bin ni
voces dentro. SHA-256 del APK publicado en TRASPASO-CTR-ANDROID.md.
