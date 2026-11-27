from pathlib import Path
import re,sys,json
root=Path(sys.argv[1])
HELP='Lcom/hitel/readtrace/Trace;'
targets={
4:{
'com/scribd/app/bookpage/actions/OpenReaderAction':['handleClick','create','setUp','getPrimaryText','isEnabled'],
'com/scribd/app/bookpage/BookPageFragment':['z','o','r','t','y','D'],
'np8':['m','l'],'cp8':['onClick'],'mg1':['notifyCompleted'],
'com/scribd/app/ui/ScribdActionBarActivity':['onStart'],
'ps8':['b','c'],'ts8':['a','b'],
},
5:{'jbc':['b','c']}
}
helpers=[]; report=[]
def marker(msg,kind='',reg=None):
    name='m%04d'%len(helpers);helpers.append((name,msg,kind))
    if kind:
        end=reg
        if kind=='J': end=reg[0]+str(int(reg[1:])+1)
        return '    invoke-static/range {%s .. %s}, %s->%s(%s)V'%(reg,end,HELP,name,kind)
    return '    invoke-static {}, %s->%s()V'%(HELP,name)
def kind_of(t):
    if t.startswith(('L','[')):return 'Ljava/lang/Object;'
    return {'Z':'I','B':'I','C':'I','S':'I','I':'I','J':'J'}.get(t,'')
def parse_args(desc):
    return re.findall(r'\[*(?:L[^;]+;|[ZBCSIJFD])',desc)
def instrument(lines,owner,signature,dex,static):
    out=[]; pending=None; count0=len(helpers)
    ident=owner.rsplit('/',1)[-1]+'.'+signature.split('(')[0]
    args,ret=signature.split('(',1)[1].split(')',1)
    initialized=False; in_annotation=0
    for i,line in enumerate(lines):
        s=line.strip()
        if s.startswith(('.annotation','.subannotation')):in_annotation+=1
        if s.startswith(('.end annotation','.end subannotation')):in_annotation-=1
        if not initialized and not in_annotation and s and not s.startswith(('.', '#', ':')):
            # First executable instruction, outside method directives and labels.
            out.append(marker(ident+' ENTER'))
            p=0 if static else 1
            for t in parse_args(args):
                k=kind_of(t)
                if k and (dex==4 or owner=='jbc'):
                    out.append(marker(ident+' ARG p'+str(p),k,'p'+str(p)))
                p+=2 if t in ('J','D') else 1
            initialized=True
        if not initialized or in_annotation:
            out.append(line);continue
        m=re.match(r'move-result(?:-object|-wide)?\s+([vp]\d+)',s)
        if m and pending:
            out.append(line)
            k=kind_of(pending[1])
            if k:out.append(marker(pending[0]+' RESULT '+m[1],k,m[1]))
            else:out.append(marker(pending[0]+' RESULT'))
            pending=None;continue
        if s.startswith(('invoke-virtual','invoke-static','invoke-direct','invoke-interface','invoke-super')):
            # No insertion between invoke and move-result. Leave constructor calls alone.
            pending=None
            mt=re.search(r',\s*(L[^;]+;)->([^\s(]+)\([^)]*\)(\S+)$',s)
            if mt:
                cl,method,t=mt.groups()
                label=ident+' CALL '+cl.rsplit('/',1)[-1]+'->'+method+' @'+str(i)
                detailed=dex==4 or (owner=='jbc' and method in ('c','getSystemService','getActiveNetworkInfo','isConnected'))
                if detailed and method!='<init>':
                    out.append(marker(label+' BEFORE'))
                    if dex==4 and cl=='Lwx1;' and method in ('a0','N','S'):
                        regs=re.search(r'\{([^}]+)\}',s)
                        if regs:
                            rr=regs[1].split(',')[-1].strip()
                            if re.fullmatch(r'[vp]\d+',rr):out.append(marker(label+' RESOURCE','I',rr))
                    out.append(line)
                    if t=='V':out.append(marker(label+' AFTER'))
                    else:pending=(label,t)
                    continue
            out.append(line);continue
        if s.startswith('return'):
            m=re.match(r'return(?:-object|-wide)?\s+([vp]\d+)',s)
            k=kind_of(ret)
            if m and k:out.append(marker(ident+' RETURN @'+str(i),k,m[1]))
            else:out.append(marker(ident+' RETURN @'+str(i)))
        elif dex==4 and s.startswith('if-'):
            out.append(marker(ident+' TEST @'+str(i)+' '+s))
            out.append(line);out.append(marker(ident+' FALLTHROUGH @'+str(i)));continue
        elif dex==4 and s.startswith('throw '):
            out.append(marker(ident+' THROW @'+str(i)))
        # log selected state fields, without touching original register allocation
        out.append(line)
        if dex==4:
            f=re.match(r'(?:iget|sget)(?:-boolean|-object|-wide)?\s+([vp]\d+),.*->([^:]+):(\S+)$',s)
            if f and f[2] in ('k','o','document','fragment','lastClickTime','R','B'):
                k=kind_of(f[3])
                if k:out.append(marker(ident+' FIELD '+f[2]+' @'+str(i),k,f[1]))
    report.append(dict(dex=dex,method=owner+'->'+signature,sites=len(helpers)-count0))
    return out
for dex,classes in targets.items():
    for owner,names in classes.items():
        path=root/('s'+str(dex))/(owner+'.smali')
        src=path.read_text()
        found=set()
        def edit(m):
            header=m[1];sig=header.split()[-1];name=sig.split('(')[0]
            if name not in names:return m[0]
            if ' abstract ' in header or ' native ' in header:return m[0]
            found.add(name)
            return header+'\n'+'\n'.join(instrument(m[2].splitlines(),owner,sig,dex,' static ' in header))+'\n.end method'
        result=re.sub(r'(?m)^(\.method[^\n]+)\n([\s\S]*?)^\.end method',edit,src)
        if set(names)-found:raise SystemExit(f'missing {owner}: {set(names)-found}')
        path.write_text(result)
helper=root/'s10/com/hitel/readtrace/Trace.smali';helper.parent.mkdir(parents=True,exist_ok=True)
parts=['.class public final '+HELP,'.super Ljava/lang/Object;']
for name,msg,k in helpers:
    # Exceptions in diagnostic code must never propagate to original application.
    a=['.method public static '+name+'('+k+')V','    .locals 3','    :try_start_0','    const-string v0, "HITEL_READ_TRACE"','    const-string v1, '+json.dumps(msg,ensure_ascii=True)]
    if k:
        a+=['    new-instance v2, Ljava/lang/StringBuilder;','    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V','    const-string v1, " = "','    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;']
        if k=='Ljava/lang/Object;':
            a+=['    if-eqz p0, :null_0','    const-string v1, "non-null"','    goto :object_0','    :null_0','    const-string v1, "null"','    :object_0','    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;']
        elif k=='J':a+=['    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;']
        else:a+=['    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;']
        a+=['    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;','    move-result-object v1']
    a+=['    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I','    :try_end_0','    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0','    return-void','    :catch_0','    move-exception v0','    return-void','.end method']
    parts+=['\n'.join(a)]
helper.write_text('\n\n'.join(parts)+'\n')
(root/'trace-report.json').write_text(json.dumps(dict(methods=report,total_sites=len(helpers),sites=[dict(helper=n,message=m,kind=k) for n,m,k in helpers]),indent=2))
print('TRACE_METHODS',len(report),'TRACE_SITES',len(helpers))
print('DEX5_NEW_REFS',sum(x['sites'] for x in report if x['dex']==5))
if sum(x['sites'] for x in report if x['dex']==5)>26:raise SystemExit('DEX5 method reference limit')
