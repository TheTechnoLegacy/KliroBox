# dex2jar post-fixes: (a) const/high16 printed as 16-bit -> shift; (b) ".array-data 4" printed as bytes (Nt) -> 4-byte little-endian ints.
import re,sys,glob
def arr(m):
    toks=[int(x)&0xff for x in re.findall(r'(-?\d+)t',m.group(1))]
    out=[]
    for i in range(0,len(toks),4):
        v=toks[i]|toks[i+1]<<8|toks[i+2]<<16|toks[i+3]<<24
        out.append('    0x%x'%v)
    return '  .array-data 4\n'+'\n'.join(out)+'\n  .end array-data'
for f in glob.glob(sys.argv[1]+'/**/*.smali',recursive=True):
    t=open(f).read()
    t=re.sub(r'const/high16 (v\d+), (-?\d+)\n',lambda m:'const/high16 %s, 0x%x\n'%(m.group(1),(int(m.group(2))&0xffff)<<16),t)
    t=re.sub(r'  \.array-data 4\n((?:.*t.*\n)+?)  \.end array-data',lambda m:arr(m),t)
    open(f,'w').write(t)
