#!/bin/bash
# Usage: build_java.sh <module: qs|rc|xp|ns>   (run from scratchpad where jt/ and d2j/ exist)
# Compiles Java -> jar -> dex -> smali, then you copy smali into jbwork/smali and run fix_smali.py.
set -e
M=$1
mkdir -p $M/out && rm -rf $M/out/* $M/sm
javac -nowarn -source 8 -target 8 -bootclasspath jt/android.jar -d $M/out $(find $M/src $M/stub -name '*.java' 2>/dev/null)
# compile-only stubs must not ship (delete from out, e.g. de/robv, UiNotificationListener)
jar cf $M/t.jar -C $M/out .
d2j/dex-tools-v2.4/d2j-jar2dex.sh $M/t.jar -o $M/t.dex -f
d2j/dex-tools-v2.4/d2j-baksmali.sh $M/t.dex -o $M/sm -f
python3 fix_smali.py $M/sm
