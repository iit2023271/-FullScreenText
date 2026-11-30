#!/bin/sh
# FullScreen Text v1.2 framework-only build.
# No Gradle. aapt2 + javac + d8 + zipalign + apksigner (v2 only).
# Signing: KEYSTORE_NOTE.txt next to this script holds
# FULLSCREEN_STORE_PASSWORD= / FULLSCREEN_KEY_PASSWORD= / FULLSCREEN_KEY_ALIAS=
set -e
export PATH="$HOME/jdk17/bin:$PATH"
export JAVA_HOME="$HOME/jdk17"
cd "$(dirname "$0")"
SDK="$HOME/android-sdk"
BT="$SDK/build-tools/34.0.0"
PLAT="$SDK/platforms/android-34/android.jar"
JAVAC="$HOME/jdk17/bin/javac"
AAPT2="$BT/aapt2"
D8="$BT/d8"
ZIPALIGN="$BT/zipalign"
APKSIGNER="$BT/apksigner"
KS="${FULLSCREEN_KEYSTORE:-$HOME/workspace/android-app/full-screen-text.keystore}"
MANIFEST="app/src/main/AndroidManifest.xml"
RES="app/src/main/res"

if [ -f KEYSTORE_NOTE.txt ]; then
    set -a; . ./KEYSTORE_NOTE.txt; set +a
fi
KS_PASS="${FULLSCREEN_STORE_PASSWORD:-}"
KEY_PASS="${FULLSCREEN_KEY_PASSWORD:-}"
KEY_ALIAS="${FULLSCREEN_KEY_ALIAS:-fullscreentext}"

rm -rf build/compiled.zip build/gen build/obj build/dex build/unsigned.apk build/aligned.apk build/FullScreenText-v1.2.apk
mkdir -p build/gen build/obj build/dex

"$AAPT2" compile --dir "$RES" -o build/compiled.zip
"$AAPT2" link -o build/unsigned.apk --manifest "$MANIFEST" -I "$PLAT" -A app/src/main/assets build/compiled.zip --java build/gen --auto-add-overlay

find app/src/main/java build/gen -name '*.java' > build/sources.txt
cat build/sources.txt
"$JAVAC" -encoding UTF-8 -source 8 -target 8 -cp "$PLAT" -d build/obj @build/sources.txt

"$D8" --lib "$PLAT" --min-api 26 --output build/dex $(find build/obj -name '*.class')

cd build/dex && zip -q ../unsigned.apk classes.dex && cd ../..
"$ZIPALIGN" -f 4 build/unsigned.apk build/aligned.apk

if [ -n "$KS_PASS" ] && [ -n "$KEY_PASS" ] && [ -f "$KS" ]; then
    "$APKSIGNER" sign --v1-signing-enabled false --v2-signing-enabled true --ks "$KS" --ks-key-alias "$KEY_ALIAS" --ks-pass "pass:$KS_PASS" --key-pass "pass:$KEY_PASS" --out build/FullScreenText-v1.2.apk build/aligned.apk
    "$APKSIGNER" verify --verbose build/FullScreenText-v1.2.apk
    "$AAPT2" dump badging build/FullScreenText-v1.2.apk | head -20
    ls -lh build/FullScreenText-v1.2.apk
else
    echo "NOTE: keystore passwords not set - produced UNSIGNED aligned APK only: build/aligned.apk"
    ls -lh build/aligned.apk
fi
