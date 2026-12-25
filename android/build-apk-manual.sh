set -euo pipefail
export JAVA_HOME=$HOME/workspace/frogatto-android/toolchain/jdk-17
export PATH=$JAVA_HOME/bin:$PATH
SDK=$HOME/workspace/frogatto-android/toolchain/android-sdk
BT=$SDK/build-tools/34.0.0
SRC=$HOME/workspace/ctr-android/src
OUT=$HOME/workspace/ctr-android/manual
rm -rf "$OUT"; mkdir -p "$OUT"/{compiled,gen,classes,dex,apk/lib/arm64-v8a,apk/assets}
cp "$SRC/android/app/src/main/AndroidManifest.xml" "$OUT/AndroidManifest.xml"
python3 - <<'PY'
from pathlib import Path
p=Path.home()/'workspace/ctr-android/manual/AndroidManifest.xml'; s=p.read_text()
s=s.replace('<manifest xmlns:android="http://schemas.android.com/apk/res/android">','<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.ctrnative.fusion.es" android:versionCode="15" android:versionName="1.5-es">\n    <uses-sdk android:minSdkVersion="21" android:targetSdkVersion="34" />')
p.write_text(s)
PY
$BT/aapt2 compile --dir "$SRC/android/app/src/main/res" -o "$OUT/compiled/res.zip"
$BT/aapt2 link -o "$OUT/unsigned.apk" -I "$SDK/platforms/android-34/android.jar" --manifest "$OUT/AndroidManifest.xml" --java "$OUT/gen" --custom-package com.ctrnative --min-sdk-version 21 --target-sdk-version 34 --version-code 15 --version-name 1.5-es "$OUT/compiled/res.zip"
find "$SRC/android/app/src/main/java" "$SRC/externals/SDL/android-project/app/src/main/java" "$OUT/gen" -name '*.java' > "$OUT/sources.txt"
javac -encoding UTF-8 -source 8 -target 8 -bootclasspath "$SDK/platforms/android-34/android.jar:$BT/core-lambda-stubs.jar" -d "$OUT/classes" @"$OUT/sources.txt"
$BT/d8 --min-api 21 --lib "$SDK/platforms/android-34/android.jar" --output "$OUT/dex" $(find "$OUT/classes" -name '*.class')
cp "$HOME/workspace/ctr-android/build-native/libctr_native.so" "$OUT/apk/lib/arm64-v8a/"
cp "$HOME/workspace/ctr-android/build-native/externals/SDL/libSDL3.so" "$OUT/apk/lib/arm64-v8a/"
cp -a "$SRC/android/app/src/main/assets/." "$OUT/apk/assets/"
cd "$OUT/apk" && zip -q -r "$OUT/unsigned.apk" classes.dex 2>/dev/null || true
# d8 output is dex/classes.dex; stage it at apk root
cp "$OUT/dex/classes.dex" "$OUT/apk/classes.dex"
cd "$OUT/apk" && zip -q -r "$OUT/unsigned.apk" classes.dex lib assets
$BT/zipalign -f -p 4 "$OUT/unsigned.apk" "$OUT/aligned.apk"
mkdir -p "$HOME/workspace/ctr-android/signing"
if [ ! -f "$HOME/workspace/ctr-android/signing/debug.keystore" ]; then
 keytool -genkeypair -keystore "$HOME/workspace/ctr-android/signing/debug.keystore" -storepass android -keypass android -alias androiddebugkey -keyalg RSA -keysize 2048 -validity 10000 -dname 'CN=Android Debug,O=Android,C=US' >/dev/null
fi
$BT/apksigner sign --ks "$HOME/workspace/ctr-android/signing/debug.keystore" --ks-pass pass:android --key-pass pass:android --out "$HOME/workspace/ctr-android/ctr-fusion-es-v1.5-android.apk" "$OUT/aligned.apk"
$BT/apksigner verify --verbose "$HOME/workspace/ctr-android/ctr-fusion-es-v1.5-android.apk"
$BT/aapt dump badging "$HOME/workspace/ctr-android/ctr-fusion-es-v1.5-android.apk" | head -20
unzip -l "$HOME/workspace/ctr-android/ctr-fusion-es-v1.5-android.apk" | head -60
sha256sum "$HOME/workspace/ctr-android/ctr-fusion-es-v1.5-android.apk"
