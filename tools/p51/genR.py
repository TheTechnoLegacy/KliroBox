import re,glob
u={}
for f in glob.glob('/tmp/p51/gen/**/*.java',recursive=True)+glob.glob('/tmp/p51/shim/**/*.java',recursive=True)+glob.glob('/tmp/p51/host/**/*.java',recursive=True):
    for t,n in re.findall(r'(?<![\w.])R\.(\w+)\.(\w+)',open(f).read()):
        if t!='styleable': u.setdefault(t,set()).add(n)
o=['package com.techno.technoui.p51;','import android.content.Context;','public final class R {']
for t in sorted(u):
    o.append(' public static final class %s {'%t)
    for n in sorted(u[t]): o.append('  public static int %s;'%n)
    o.append(' }')
o.append(""" public static void init(Context c){
  String pkg=c.getPackageName();
  for(Class<?> k:R.class.getDeclaredClasses()){
   for(java.lang.reflect.Field f:k.getDeclaredFields()){
    try{ if(f.getType()==int.class) f.setInt(null,c.getResources().getIdentifier("p51_"+f.getName(),k.getSimpleName(),pkg));     if(f.getInt(null)==0) f.setInt(null,c.getResources().getIdentifier("p51c_"+f.getName(),k.getSimpleName(),pkg)); }catch(IllegalAccessException e){ throw new RuntimeException(e); }
   }
  }
 }""")
o.append('}')
open('/tmp/p51/Rstub/com/techno/technoui/p51/R.java','w').write('\n'.join(o))
