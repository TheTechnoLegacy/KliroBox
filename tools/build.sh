#!/bin/bash
# Builds dist/KliroBox.apk (and signs it if apksigner and a keystore are available).
# Usage: tools/build.sh            KEYSTORE=path tools/build.sh
set -e
cd "$(dirname "$0")/.."
mkdir -p dist
if [ -n "$APKTOOL_JAR" ]; then java -jar "$APKTOOL_JAR" b . -o dist/KliroBox-unsigned.apk
else apktool b . -o dist/KliroBox-unsigned.apk; fi
if [ -n "$KEYSTORE" ]; then
    zipalign -f 4 dist/KliroBox-unsigned.apk dist/KliroBox.apk
    apksigner sign --ks "$KEYSTORE" dist/KliroBox.apk
    echo "signed: dist/KliroBox.apk"
else
    echo "unsigned: dist/KliroBox-unsigned.apk (sign it before installing)"
fi
