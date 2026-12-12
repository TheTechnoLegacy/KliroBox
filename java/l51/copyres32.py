import os,re,sys,shutil,glob
ROOTS=['/tmp/hc/packages/SystemUI/res','/tmp/hc/core/core/res/res']; OUT=sys.argv[1]; P='h32_'
COL={}
for R in ROOTS[::-1]:
    for f in glob.glob(R+'/values/colors.xml'):
        for m in re.finditer(r'<color name="([^"]+)">([^<]+)</color>',open(f).read()): COL[m.group(1)]=m.group(2).strip()
for k,v in list(COL.items()):
    if v.startswith('@color/') or v.startswith('@android:color/'): COL[k]=COL.get(v.split('/')[1],v)
PRI=['sw600dp','xlarge','large','']
def pick(kind,name):
    """returns {outdir: file}"""
    res={}
    for dens in ['mdpi','hdpi','nodpi','']:
        for q in PRI:
            cand=[]
            for R in ROOTS:
                d=R+'/'+kind+('-'+q if q else '')+('-'+dens if dens else '')
                cand+=glob.glob(d+'/'+name+'.*')
            if cand:
                res[kind+('-'+dens if dens else '')]=cand[0]; break
    return res
done=set(); queue=[('drawable',r) for r in sys.argv[2:]]
while queue:
    k,n=queue.pop()
    if (k,n) in done: continue
    done.add((k,n))
    fl=pick(k,n)
    if not fl: print('MISSING',k,n); continue
    for b,f in fl.items():
        os.makedirs(OUT+'/'+b,exist_ok=True); ext=f[len(os.path.dirname(f))+1+len(n):]; dst=OUT+'/'+b+'/'+P+n+ext
        if ext=='.xml':
            t=open(f,errors='ignore').read()
            def sub(m):
                ty,nm=m.group(3),m.group(4)
                if ty in('drawable','anim','interpolator'):
                    queue.append((ty,nm)); return '@%s/%s%s'%(ty,P,nm)
                if ty=='color' and nm in COL: return COL[nm]
                return m.group(0)
            open(dst,'w').write(re.sub(r'@(\*?)(android:)?([a-z]+)/([A-Za-z0-9_.]+)',sub,t))
        else: shutil.copy(f,dst)
