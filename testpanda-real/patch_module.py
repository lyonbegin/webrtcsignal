"""Remap actual module resource IDs, component collisions and runtime context calls."""
import re,collections,json
from pathlib import Path
BR='Lkr/reader/unified/ExtraRuntime;'
TOKEN=re.compile(r'(?<![\w\-])0x7f[0-9a-fA-F]{6}(?![0-9a-fA-F\w])')
def remap_block(s,m,counts):
    lines=s.splitlines(keepends=True);out=[];i=0;labels=set()
    while i<len(lines):
        line=lines[i]
        if re.match(r'^\s*\.packed-switch\s+0x[0-9a-fA-F]+',line):
            j=i+1
            while j<len(lines) and not lines[j].strip().startswith('.end packed-switch'):j+=1
            first=int(line.strip().split()[1],16)
            entries=[x.strip() for x in lines[i+1:j] if x.strip().startswith(':')]
            keys=[first+k for k in range(len(entries))];new=[m.get(k,k) for k in keys]
            if new!=keys:
                label=next(x.strip() for x in reversed(out) if x.strip().startswith(':'));labels.add(label)
                out.append('    .sparse-switch\n')
                for k,v in sorted(zip(new,entries)):out.append(f'        {k:#x} -> {v}\n')
                out.append('    .end sparse-switch\n');counts['packed_switch']+=1;i=j+1;continue
        if re.match(r'^\s*\.sparse-switch\s*$',line):
            j=i+1
            while j<len(lines) and not lines[j].strip().startswith('.end sparse-switch'):j+=1
            old=[(int(x.split('->')[0].strip(),0),x.split('->')[1].strip()) for x in lines[i+1:j] if '->' in x]
            new=[(m.get(k,k),v) for k,v in old]
            if new!=old:
                assert len({k for k,v in new})==len(new)
                out.append(line)
                for k,v in sorted(new):out.append(f'        {k:#x} -> {v}\n')
                out.append(lines[j]);counts['sparse_switch']+=1;i=j+1;continue
        if '"' not in line:
            def convert(match):
                k=int(match.group(),16)
                if k not in m:return match.group()
                counts['ids']+=1;return hex(m[k])
            new=TOKEN.sub(convert,line)
            if new!=line and re.match(r'^\s*const/high16\b',line):new=new.replace('const/high16','const',1)
            line=new
        out.append(line);i+=1
    s=''.join(out)
    for lab in labels:
        s,n=re.subn(r'(?m)^(\s*)packed-switch(\s+[^\n]+,\s*'+re.escape(lab)+r')$',r'\1sparse-switch\2',s);assert n==1
    return s
def remap_ids(s,m,counts):
    # Switch labels repeat across methods. Rewrite each method's own table only.
    parts=re.split(r'(?ms)(^\.method [^\n]*\n.*?^\.end method)',s)
    return ''.join(remap_block(part,m,counts) for part in parts)

def attach(s):
    sig='attachBaseContext(Landroid/content/Context;)V'
    m=re.search(r'^\.method [^\n]*\b'+re.escape(sig)+r'\n(.*?)^\.end method',s,re.M|re.S)
    call=f'    invoke-static/range {{p1 .. p1}}, {BR}->attach(Landroid/content/Context;)Landroid/content/Context;\n    move-result-object p1\n\n'
    if m:
        q=re.search(r'^    (?![.#:\s])\S+.*$',m[1],re.M)
        if not q:raise RuntimeError('Native/empty attachBaseContext: cannot insert resource initialization')
        at=m.start(1)+q.start();return s[:at]+call+s[at:]
    sup=re.search(r'^\.super (L[^;]+;)$',s,re.M)[1]
    return s+f'\n.method protected attachBaseContext(Landroid/content/Context;)V\n    .locals 0\n'+call+f'    invoke-super/range {{p0 .. p1}}, {sup}->attachBaseContext(Landroid/content/Context;)V\n    return-void\n.end method\n'
def oncreate(s):
    m=re.search(r'^\.method [^\n]*\bonCreate\(\)V\n(.*?)^\.end method',s,re.M|re.S)
    call=f'    invoke-static/range {{p0 .. p0}}, {BR}->appReady(Landroid/app/Application;)V\n'
    if m:
        body,n=re.subn(r'(?m)^    return-void$',call+'    return-void',m[1])
        if n==0:raise RuntimeError('Original Application.onCreate has no Java bytecode return')
        return s[:m.start(1)]+body+s[m.end(1):]
    sup=re.search(r'^\.super (L[^;]+;)$',s,re.M)[1]
    return s+f'\n.method public onCreate()V\n    .locals 0\n    invoke-super/range {{p0 .. p0}}, {sup}->onCreate()V\n'+call+'    return-void\n.end method\n'
def patch(root,spec,m,ev):
    files={}
    for f in root.rglob('*.smali'):
        s=f.read_text();name=re.search(r'^\.class (?:.* )?L([^;]+);$',s,re.M)[1].replace('/','.')
        assert name not in files,name;files[name]=f
    replacements={}
    for name in files:
        for a,b in spec['rename'].items():
            if name==a or name.startswith(a+'$'):
                new=b+name[len(a):]
                replacements['L'+name.replace('.','/')+';']='L'+new.replace('.','/')+';'
                replacements['"'+name+'"']='"'+new+'"'
    for a,b in spec['literals'].items():replacements['"'+a+'"']='"'+b+'"'
    regex=re.compile('|'.join(re.escape(x) for x in sorted(replacements,key=len,reverse=True))) if replacements else None
    counts=collections.Counter()
    apis={
       'Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I':'identifier(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I',
       'Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;':'entryName(Landroid/content/res/Resources;I)Ljava/lang/String;',
       'Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;':'resourceName(Landroid/content/res/Resources;I)Ljava/lang/String;'
    }
    for name,f in files.items():
        s=f.read_text();orig=s
        if regex:s,n=regex.subn(lambda q:replacements[q.group()],s);counts['renamed']+=n
        s=remap_ids(s,m,counts)
        # Only ordinary Android resource routing; do not remove or suppress protection checks.
        for old,new in apis.items():
            p=re.compile(r'(?m)^(\s*)invoke-virtual(/range)?(\s+\{[^}]*\},\s*)'+re.escape(old)+r'$')
            s,n=p.subn(lambda q:q[1]+'invoke-static'+(q[2] or '')+q[3]+BR+'->'+new,s);counts[new.split('(')[0]]+=n
        if name.startswith('io.flutter.embedding.engine.loader.') or ('->nativeLibraryDir:Ljava/lang/String;' in s and ('--aot-shared-library-name' in s or 'libapp.so' in s or 'flutter_assets' in s)) or ('->getApplicationInfo(' in s and ('flutter-assets-dir' in s or 'aot-shared-library-name' in s)):
            old='Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;'
            p=re.compile(r'(?m)^(\s*)invoke-virtual(/range)?(\s+\{[^}]*\},\s*)'+re.escape(old)+r'$')
            s,n=p.subn(lambda q:q[1]+'invoke-static'+(q[2] or '')+q[3]+BR+'->flutterAppInfo(Landroid/content/pm/PackageManager;Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;',s);counts['flutter_info']+=n
            p=re.compile(r'(?m)^(\s*)iget-object\s+([vp]\d+),\s*([vp]\d+),\s*Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;$')
            s,n=p.subn(lambda q:q[1]+f'invoke-static/range {{{q[3]} .. {q[3]}}}, {BR}->flutterNativePath(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;\n    move-result-object {q[2]}',s);counts['flutter_native_path']+=n
        if name==spec['app']:
            s=oncreate(attach(s));counts['application_hooks']+=1
        # Attach resource overlay to actual entry Activity, not mock screens.
        if name==spec['entry']:
            s=attach(s);counts['entry_resource_hook']+=1
        if s!=orig:f.write_text(s)
    assert spec['app']=='android.app.Application' or counts['application_hooks']==1,spec['app']
    assert counts['entry_resource_hook']==1,spec['entry']
    (ev/(spec['owner']+'-dex-patches.json')).write_text(json.dumps(counts,indent=2))
    print('DEX_PATCH',spec['owner'],dict(counts),flush=True)
