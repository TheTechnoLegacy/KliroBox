import re,glob,os,collections
P='/tmp/v273/TechnoUI_source/res/'
have=collections.defaultdict(set); idsin=collections.defaultdict(set)
for f in glob.glob(P+'*/*'):
    d=os.path.basename(os.path.dirname(f)).split('-')[0]; n=os.path.basename(f).split('.')[0]
    if d!='values': have[d].add(n)
    if f.endswith('.xml') and n.startswith(('p51','p51c')):
        t=open(f).read()
        for i in re.findall(r'@\+id/(p51_\w+)',t): have['id'].add(i)
        if d=='values':
            for tag,name in re.findall(r'<(dimen|string|color|integer|style|bool|array|fraction|item)[^>]*?name="(p51c?_[^"]+)"',t): have[tag].add(name)
            for attrs in re.findall(r'<item ([^>]*)>',t):
                a=dict(re.findall(r'(\w+)="([^"]*)"',attrs))
                if 'type' in a: have[a['type']].add(a['name'])
R=open('Rstub/com/techno/technoui/p51/R.java').read()
cur=None; bad=[]
for line in R.split('\n'):
    m=re.search(r'class (\w+) \{',line)
    if m: cur=m.group(1)
    m=re.search(r'public static int (\w+);',line)
    if m and not ({'p51_'+m.group(1),'p51c_'+m.group(1)}&have[cur]): bad.append((cur,m.group(1)))
print('unresolved R:',bad)
# custom views in layouts
for f in glob.glob(P+'layout*/p51*.xml'):
    for tag in set(re.findall(r'<(com\.techno\.technoui\.themes\.lollipop\.panel[\w.]+)',open(f).read())):
        rel="p51"+tag[len("com.techno.technoui.themes.lollipop.panel"):].replace(".","/")+".java"
        src=[x for x in ('gen/com/techno/technoui/'+rel,'shim/com/techno/technoui/'+rel) if os.path.exists(x)]
        if not src: print('no class',tag,f); continue
        c=tag.split('.')[-1]; t=open(src[0]).read()
        if not re.search(r'public %s\(Context \w+, (@\w+ )?AttributeSet \w+\)'.replace(', ',r',\s*')%c,t): print('no (Context,AttributeSet) ctor',tag)
