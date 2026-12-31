import os,re,glob,shutil,collections
import xml.etree.ElementTree as ET
ET.register_namespace('android','http://schemas.android.com/apk/res/android')
S='/tmp/aosp51/packages/SystemUI/res'
KG='/tmp/aosp51core/packages/Keyguard/res'
C='/tmp/aosp51core/core/res/res'
OUT='/tmp/p51/resout'
shutil.rmtree(OUT,ignore_errors=True)
FILEDIRS=('drawable','layout','anim','color','interpolator')
def load(root,quals):
    vals={}
    for q in quals:
        for f in sorted(glob.glob(root+'/values%s/*.xml'%q)):
            for el in ET.parse(f).getroot():
                t=el.tag
                if t=='item': t=el.get('type')
                if t in ('string-array','integer-array','array'): t='array'
                if t in ('skip','eat-comment','public','declare-styleable','attr','java-symbol','public-padding') or not el.get('name'): continue
                vals[(t,el.get('name'))]=el
    files=collections.defaultdict(list)
    for d in os.listdir(root):
        base=d.split('-')[0]; q=d[len(base):]
        if base in FILEDIRS and q in ('','-mdpi','-hdpi','-xhdpi','-xxhdpi','-xxxhdpi','-nodpi'):
            for f in os.listdir(root+'/'+d):
                files[(base,f.split('.')[0])].append((d,f))
    return vals,files
quals=['','-sw360dp','-xxhdpi']
sysv,sysf=load(S,quals)
kv,kf=load(KG,[''])
for k,v in kv.items(): sysv.setdefault(k,v)
for k,v in kf.items(): sysf.setdefault(k,v)
ROOTKG=KG
corev,coref=load(C,quals)
done=set(); todo=[]; missing=set()
PFX={'S':'p51_','C':'p51c_'}
ROOT={'S':S,'C':C}
def has(o,t,n):
    v,f=(sysv,sysf) if o=='S' else (corev,coref)
    return (t,n) in v or (t,n) in f
def ref(o,t,n):
    """returns new name for a reference made from origin o"""
    if o=='S' and not has('S',t,n) and has('C',t,n): o='C'
    if not has(o,t,n): missing.add((o,t,n))
    if (o,t,n) not in done: done.add((o,t,n)); todo.append((o,t,n))
    return PFX[o]+n
REF=re.compile(r'^@(\+)?(\*?android:)?([a-z]+)/([A-Za-z0-9_.]+)$')
def rv(o,s):
    if s is None: return s
    if o=='C' and s.startswith('?') and ':' not in s: return '?android:attr/'+s[1:].split('/')[-1]
    if o=='C' and s.split('/')[0] in ('@id','@+id') and s.split('/')[1] in ('mask','background','progress','secondaryProgress'): return '@android:id/'+s.split('/')[1]
    if s=='@android:string/ellipsis': return '\u2026'
    m=REF.match(s.strip())
    if not m: return s
    plus,ns,t,n=m.groups()
    if t=='id':
        if ns: return s
        return '@%sid/p51_%s'%(plus or '',n)
    if ns=='android:': return s
    if ns=='*android:': return '@%s/%s'%(t,ref('C',t,n))
    return '@%s/%s'%(t,ref(o,t,n))
NS='{http://schemas.android.com/apk/res/android}'
PUBLIC_ATTRS={e.get('name') for e in ET.parse(C+'/values/public.xml').getroot() if e.get('type')=='attr'}
def walk(o,el):
    for k in list(el.attrib):
        v=el.attrib[k]
        if k.endswith('}datePattern'): el.set('datePattern',rv(o,v)); del el.attrib[k]; continue
        if k.startswith('{') and not k.startswith(NS): del el.attrib[k]; continue
        el.attrib[k]=rv(o,v)
    if el.text and el.text.strip().startswith('@'): el.text=rv(o,el.text.strip())
    if el.tag.startswith('com.android.systemui.'): el.tag=el.tag.replace('com.android.systemui.','com.techno.technoui.p51.')
    if el.tag.startswith('com.android.keyguard.'): el.tag=el.tag.replace('com.android.keyguard.','com.techno.technoui.p51.keyguard.')
    if el.tag=='view' and el.get('class','').startswith('com.android.systemui.'): el.set('class',el.get('class').replace('com.android.systemui.','com.techno.technoui.p51.'))
    for c in el: walk(o,c)
values=collections.defaultdict(list)
OVR='/tmp/p51/override'
def emit(o,t,n):
    v,f=(sysv,sysf) if o=='S' else (corev,coref)
    new=PFX[o]+n
    ov=glob.glob((OVR if o=='S' else OVR+'_c')+'/%s*/%s.xml'%(t,n))
    if (t,n) in f or ov:
        lst=[(os.path.basename(os.path.dirname(p)),os.path.basename(p),p) for p in ov] or [(d,fn,(ROOT[o] if os.path.exists(ROOT[o]+'/'+d+'/'+fn) else KG)+'/'+d+'/'+fn) for d,fn in f[(t,n)]]
        for d,fn,src in lst:
            os.makedirs(OUT+'/'+d,exist_ok=True)
            dst=OUT+'/'+d+'/'+new+fn[len(n):]
            if fn.endswith('.xml'):
                tree=ET.parse(src); walk(o,tree.getroot()); tree.write(dst,encoding='utf-8',xml_declaration=True)
            else: shutil.copy(src,dst)
    if (t,n) in v:
        import copy
        el=copy.deepcopy(v[(t,n)]); el.set('name',new)
        for k in ('product','msgid','format_'):
            el.attrib.pop(k,None)
        if t=='style':
            p=el.get('parent')
            if p is None:
                p=''
                parts=n.split('.')
                for i in range(len(parts)-1,0,-1):
                    cand='.'.join(parts[:i])
                    if has(o,'style',cand): p='@style/'+ref(o,'style',cand); break
            elif p:
                q=re.sub(r'^@?(\*?android:)?(style/)?','',p)
                priv=p.lstrip('@').startswith('*android:'); pub=p.lstrip('@').startswith('android:')
                if pub: p='@android:style/'+q
                else: p='@style/'+ref('C' if priv else o,'style',q)
            el.set('parent',p)
            for it in list(el):
                if o=='C' and ':' not in it.get('name','') and it.get('name') in PUBLIC_ATTRS: it.set('name','android:'+it.get('name'))
                if not it.get('name','').startswith('android:'): el.remove(it); continue
                if it.text: it.text=rv(o,it.text.strip())
        else:
            if el.text and el.text.strip().startswith('@'): el.text=rv(o,el.text.strip())
            for it in el:
                if it.text and it.text.strip().startswith('@'): it.text=rv(o,it.text.strip())
        values[t].append(el)
def camel_style(n):
    for (t,name) in sysv:
        if t=='style' and name.replace('.','_')==n: return name
    return n
# roots: layouts and everything the java code names
for n in '''status_bar_expanded status_bar_expanded_header qs_panel status_bar_notification_row status_bar_no_notifications
 status_bar_notification_dismiss_all status_bar_notification_keyguard_overflow status_bar_notification_speed_bump'''.split():
    ref('S','layout',n)
for n in ['notification_template_material_base','notification_template_material_big_base','notification_template_material_big_text','notification_template_material_inbox','notification_template_material_big_picture','notification_material_action']:
    ref('C','layout',n)
EXTRA=open('/tmp/p51/extra_refs.txt').read().split() if os.path.exists('/tmp/p51/extra_refs.txt') else []
for f in glob.glob('/tmp/p51/gen/**/*.java',recursive=True)+glob.glob('/tmp/p51/host/**/*.java',recursive=True):
    for t,n in re.findall(r'(?<![\w.])R\.(\w+)\.(\w+)',open(f).read()):
        if t not in('id','styleable'): ref('S',t,camel_style(n) if t=='style' else n)
for x in EXTRA:
    o,t,n=x.split(':'); ref(o,t,n)
while todo:
    emit(*todo.pop())
os.makedirs(OUT+'/values',exist_ok=True)
for t,els in values.items():
    root=ET.Element('resources')
    for el in els: el.tail='\n'; root.append(el)
    ET.ElementTree(root).write(OUT+'/values/p51_%s.xml'%t,encoding='utf-8',xml_declaration=True)
used=set()
for f in glob.glob('/tmp/p51/gen/**/*.java',recursive=True)+glob.glob('/tmp/p51/host/**/*.java',recursive=True)+glob.glob('/tmp/p51/shim/**/*.java',recursive=True):
    used|=set(re.findall(r'(?<![\w.])R\.id\.(\w+)',open(f).read()))
declared=set()
for f in glob.glob(OUT+'/*/*.xml'): declared|=set(re.findall(r'@\+id/p51_(\w+)',open(f).read()))
open(OUT+'/values/p51_ids.xml','w').write('<resources>\n'+''.join(' <item type="id" name="p51_%s"/>\n'%i for i in sorted(used-declared))+'</resources>\n')
print('emitted',len(done),'missing',sorted(missing))
