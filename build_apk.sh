#!/bin/bash
# Usage: build_apk.sh NN name   (from scratchpad/work)
java -jar ../tools/apktool.jar b jbwork -o v$1.apk
java -jar ../tools/uber.jar -a v$1.apk --out ../signedjb
cp ../signedjb/v$1-aligned-debugSigned.apk ../TechnoUI_v$1_$2.apk
