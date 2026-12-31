# The panel pipeline works in package com.techno.technoui.p51; this moves its output to themes/lollipop/panel.
# usage: remap_p51.py <project root>
import re,glob,os,sys,shutil
P=sys.argv[1]; OLD='p51'; NEW='themes/lollipop/panel'
def fix(t):
    t=t.replace('Lcom/techno/technoui/p51/','Lcom/techno/technoui/'+NEW+'/')
    return t.replace('com.techno.technoui.p51.','com.techno.technoui.'+NEW.replace('/','.')+'.')
dst=P+'/smali/com/techno/technoui/'+NEW
shutil.rmtree(dst,ignore_errors=True)
src='/tmp/p51/sm/com/techno/technoui/p51'
for f in glob.glob(src+'/**/*.smali',recursive=True):
    d=dst+f[len(src):]; os.makedirs(os.path.dirname(d),exist_ok=True)
    open(d,'w').write(fix(open(f).read()))
for f in glob.glob(P+'/res/**/p51*',recursive=True): os.remove(f)
for f in glob.glob('/tmp/p51/resout/**/*',recursive=True):
    if os.path.isdir(f): continue
    d=P+'/res'+f[len('/tmp/p51/resout'):]; os.makedirs(os.path.dirname(d),exist_ok=True)
    if f.endswith('.xml'): open(d,'w').write(fix(open(f).read()))
    else: shutil.copy(f,d)
