import os,re,sys,shutil,glob
SU='/tmp/fb/packages/SystemUI/res'; OUT=sys.argv[1]; P='l51_'
import re as _r
COL={}
for f in glob.glob(SU+'/values/colors.xml'):
    for mm in _r.finditer(r'<color name="([^"]+)">([^<]+)</color>',open(f).read()): COL[mm.group(1)]=mm.group(2).strip()
for k,v in list(COL.items()):
    if v.startswith('@color/'): COL[k]=COL.get(v[7:],v)
done=set(); queue=[('drawable',r) for r in sys.argv[2:]]
def files(kind,name):
    r=[]
    for d in glob.glob(SU+'/'+kind+'*'):
        b=os.path.basename(d)
        if re.match(kind+r'(-|$)',b): r+= [(b,f) for f in glob.glob(d+'/'+name+'.*')]
    return r
while queue:
    k,n=queue.pop()
    if (k,n) in done: continue
    done.add((k,n))
    fl=files(k,n)
    if k=='animator': pass
    if not fl: print('MISSING',k,n); continue
    for b,f in fl:
        os.makedirs(OUT+'/'+b,exist_ok=True); ext=os.path.splitext(f)[1]; dst=OUT+'/'+b+'/'+P+n+ext
        if ext=='.xml':
            t=open(f,errors='ignore').read()
            def sub(m):
                if m.group(2): return m.group(0)
                ty,nm=m.group(3),m.group(4)
                if ty in('drawable','anim','interpolator','animator'):
                    queue.append((ty,nm)); return '@%s/%s%s'%(ty,P,nm)
                if ty=='color' and nm in COL: return COL[nm]
                return m.group(0)
            open(dst,'w').write(re.sub(r'@(\*?)(android:)?([a-z]+)/([A-Za-z0-9_.]+)',sub,t))
        else: shutil.copy(f,dst)
