set -e
export JAVA_TOOL_OPTIONS=
PROJ=${PROJ:-/tmp/v273/TechnoUI_source}
# classes of the app itself (themes.lollipop.L51Battery etc.)
java -jar /tmp/s/tools/apktool.jar b $PROJ -o /tmp/p51/app.apk >/dev/null
/tmp/d2j/dex-tools-v2.4/d2j-dex2jar.sh -f -o /tmp/p51/app.jar /tmp/p51/app.apk >/dev/null 2>&1
cd /tmp/p51
bash cc.sh
rm -rf one && mkdir one
javac -nowarn -source 8 -target 8 -bootclasspath /tmp/s/tools/android25.jar -implicit:none -classpath /tmp/p51/app.jar -sourcepath /tmp/s/stubs -d one $(find gen shim host Rstub -name "*.java") 2>jc.txt || { head -30 jc.txt; exit 1; }
rm -f x.jar x.dex; rm -rf sm
jar cf x.jar -C one com
/tmp/d2j/dex-tools-v2.4/d2j-jar2dex.sh -f -o x.dex x.jar >/dev/null 2>&1
/tmp/d2j/dex-tools-v2.4/d2j-baksmali.sh -f -o sm x.dex >/dev/null 2>&1
(cd /tmp/s && python3 fix_smali.py /tmp/p51/sm | tail -1)
python3 - <<'P'
import re,glob,struct
for f in glob.glob('/tmp/p51/sm/**/*.smali',recursive=True):
    s=open(f).read()
    t=re.sub(r'const-wide/high16 ([vp]\d+), (-?\d+)\b(?!L)',lambda m:'const-wide %s, %dL'%(m.group(1),struct.unpack('>q',struct.pack('>Q',(int(m.group(2))<<48)&0xffffffffffffffff))[0]),s)
    if t!=s: open(f,'w').write(t)
P
python3 res.py
python3 /tmp/p51/remap_p51.py $PROJ
cd $PROJ
java -jar /tmp/s/tools/apktool.jar b . -o /tmp/p51/test.apk 2>&1 | grep -v "^I:" | head -30
