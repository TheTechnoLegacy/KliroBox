set -e
cd /tmp/s; export JAVA_TOOL_OPTIONS=
rm -rf jr && mkdir jr && (cd cls && jar cf ../jr/l51.jar com/techno/technoui/l51 com/techno/technoui/g23 com/techno/technoui/h32)
/tmp/d2j/dex-tools-v2.4/d2j-jar2dex.sh -f -o jr/l51.dex jr/l51.jar >/dev/null 2>&1
/tmp/d2j/dex-tools-v2.4/d2j-baksmali.sh -f -o jr/sm jr/l51.dex >/dev/null 2>&1
python3 fix_smali.py jr/sm | tail -1
python3 - <<'P'
import re,glob,struct
for f in glob.glob('/tmp/s/jr/sm/**/*.smali',recursive=True):
    t=open(f).read()
    def fix(m):
        v=int(m.group(2)); u=(v<<48)&0xffffffffffffffff
        return 'const-wide %s, %dL'%(m.group(1),struct.unpack('>q',struct.pack('>Q',u))[0])
    t2=re.sub(r'const-wide/high16 (\w+), (-?\d+)\b(?!L)',fix,t)
    if t2!=t: open(f,'w').write(t2)
P
rm -rf w250/smali/com/techno/technoui/l51 w250/smali/com/techno/technoui/g23 w250/smali/com/techno/technoui/h32 && mkdir -p w250/smali/com/techno/technoui/l51 w250/smali/com/techno/technoui/g23 w250/smali/com/techno/technoui/h32 && cp -r jr/sm/com/techno/technoui/l51/. w250/smali/com/techno/technoui/l51/ && cp -r jr/sm/com/techno/technoui/g23/. w250/smali/com/techno/technoui/g23/ && cp -r jr/sm/com/techno/technoui/h32/. w250/smali/com/techno/technoui/h32/
(cd w250 && java -jar ../tools/apktool.jar b . -o ../w250.apk 2>&1 | grep -c "Built apk")
java -jar tools/uber.jar -a w250.apk --out sg 2>&1 | tail -1
cp sg/w250-aligned-debugSigned.apk "$1"
