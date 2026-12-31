#!/bin/bash
# Usage (from the project root): tools/buildjava.sh java/com/techno/technoui/....java ...
# Compiles the given sources against the current app and replaces their smali (and inner classes).
# Needs: apktool (or APKTOOL_JAR), ANDROID_JAR (platforms/android-25/android.jar), D2J (dex-tools folder).
set -e
export JAVA_TOOL_OPTIONS=
: "${ANDROID_JAR:?set ANDROID_JAR to platforms/android-25/android.jar}"
: "${D2J:?set D2J to the dex-tools folder}"
FIX=$PWD/tools/fix_smali.py
apktool_() { if [ -n "$APKTOOL_JAR" ]; then java -jar "$APKTOOL_JAR" "$@"; else apktool "$@"; fi; }
[ $# -gt 0 ] || { echo "no sources given"; exit 1; }
W=$(mktemp -d); SRC=(); for f in "$@"; do SRC+=("$PWD/$f"); done
apktool_ b . -o $W/app.apk >/dev/null
$D2J/d2j-dex2jar.sh -f -o $W/app.jar $W/app.apk >/dev/null 2>&1
mkdir $W/cls
javac -nowarn -source 8 -target 8 -implicit:none -bootclasspath $ANDROID_JAR:$W/app.jar -classpath $W/app.jar:$PWD/tools/stubs/xposed -d $W/cls "${SRC[@]}"
jar cf $W/x.jar -C $W/cls com
$D2J/d2j-jar2dex.sh -f -o $W/x.dex $W/x.jar >/dev/null 2>&1
$D2J/d2j-baksmali.sh -f -o $W/sm $W/x.dex >/dev/null 2>&1
(cd $W && python3 -I $FIX $W/sm | tail -1)
python3 -I - "$W/sm" "$@" <<'P'
import re,glob,os,sys,shutil
sm=sys.argv[1]
for f in sys.argv[2:]:
    rel=f.split('java/',1)[1][:-5]
    new=[p for p in [sm+'/'+rel+'.smali']+glob.glob(sm+'/'+rel+'$*.smali') if os.path.exists(p)]
    assert new,'nothing built for '+f
    for p in ['smali/'+rel+'.smali']+glob.glob('smali/'+rel+'$*.smali'):
        if os.path.exists(p): os.remove(p)
    for p in new:
        t=open(p).read()
        t=re.sub(r'const-wide/high16 ([vp]\d+), (-?\d+)\n',lambda m:'const-wide %s, %dL\n'%(m.group(1),int(m.group(2))<<48),t)
        d='smali/'+p[len(sm)+1:]; os.makedirs(os.path.dirname(d),exist_ok=True); open(d,'w').write(t)
P
echo rebuilt: $# source files
