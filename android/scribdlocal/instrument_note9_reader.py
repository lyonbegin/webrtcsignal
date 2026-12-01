"""Read-only DEX diagnostics. No authentication values, keys, document data or decisions changed."""
import json,re,struct,sys
from pathlib import Path
root=Path(sys.argv[1]); java=Path(sys.argv[2])
helper="Lcom/hitel/scribdlocal/ReaderDexTrace;"
targets={
 "PDFViewFragment":{"N0","onFragmentResumed","onFragmentPaused","onStart","onStop"},
 "bzc":{"onDocumentLoaded","onDocumentLoadFailed"},
 "PdfDownloadWorker":{"y","doWork"},
 "BaseDownloadWorker":{"o","A"},
 "DocumentViewActivity":{"onCreate","onResume","onPause","onNewIntent"},
 "DocumentViewFragment":{"onCreate","onFragmentResumed","onFragmentPaused"},
 "BookPageFragment":{"y","z"},
 "AppIntroActivity":{"onCreate","onResume"},
 "AccountFlowActivity":{"onCreate","onResume"},
 "MainMenuActivity":{"onCreate","onResume"},
}
must={("PDFViewFragment","N0"),("bzc","onDocumentLoaded"),("PdfDownloadWorker","y")}
found=set(); plans=[]; records=[]; generated=[]; relocated=[]
method_re=re.compile(r"(?m)^(\.method[^\n]+)\n([\s\S]*?)^\.end method")
def site(p,method,idx,pos,priority,label,reg=None,kind=None):
    p["sites"].append(dict(method=method,idx=idx,pos=pos,priority=priority,label=label,reg=reg,kind=kind))
for n in (4,5):
    src=root/f"s{n}"
    original=(root/f"classes{n}.dex").read_bytes()
    refs=struct.unpack_from("<I",original,88)[0]
    # Move only instrumented classes out of crowded dex5; their names and methods stay unchanged.
    budget=100000 if n==5 else max(0,65535-refs-8)
    original_paths={str(f.relative_to(src)) for f in src.rglob('*.smali')}
    selected=[]
    for f in sorted(src.rglob("*.smali")):
        owner=f.stem
        if owner not in targets: continue
        data=f.read_text()
        for m in method_re.finditer(data):
            header=m[1];sig=header.split()[-1];name=sig.split("(")[0]
            if name not in targets[owner] or " abstract " in header or " native " in header:continue
            found.add((owner,name)); ident=owner+"."+sig
            p=dict(n=n,file=f,start=m.start(),end=m.end(),header=header,lines=m[2].splitlines(),sites=[])
            detailed=(owner,name) in must or (owner=="bzc") or (owner=="BaseDownloadWorker")
            lines=p["lines"]; first=True; pending=None; annotations=0
            for i,line in enumerate(lines):
                s=line.strip()
                if s.startswith((".annotation",".subannotation")):annotations+=1
                if s.startswith((".end annotation",".end subannotation")):annotations-=1;continue
                if annotations or not s or s.startswith((".",":","#")):continue
                if first:
                    first=False
                    if not s.startswith("move-exception"):site(p,ident,i,"before",0,ident+" ENTER")
                # Never put an instruction between an invoke and move-result, or before move-exception.
                if s.startswith("move-result"):
                    if detailed and pending:
                        reg=s.split()[-1]; call,ret,method=pending
                        kind=None
                        if ret.startswith(("L","[")):kind="Object"
                        elif ret=="Z":kind="boolean"
                        elif ret in ("I","J") and method in ("getId","getPageCount","getDownloadFileSize","length","getSize","getStatusCode"):kind="int" if ret=="I" else "long"
                        site(p,ident,i,"after",2,ident+" RESULT "+call,reg if kind else None,kind)
                    pending=None;continue
                pending=None
                if s.startswith(("return","throw")):
                    site(p,ident,i,"before",0 if detailed else 2,ident+" "+s.split()[0]+" @"+str(i))
                if not detailed:continue
                if s.startswith("if-"):
                    # Log branch instruction and whether fallthrough executes, without guessing register types.
                    site(p,ident,i,"before",3,ident+" TEST @"+str(i)+" "+s)
                    site(p,ident,i,"after",3,ident+" FALLTHROUGH @"+str(i))
                if s.startswith("invoke-"):
                    a=re.search(r",\s*(L[^;]+;)->([^\s(]+)\([^)]*\)(\S+)$",s)
                    if not a:continue
                    cls,method,ret=a.groups()
                    if method=="<init>":continue
                    call=cls.rsplit("/",1)[-1]+"->"+method+" @"+str(i)
                    priority=1 if ("LocalPdfs;" in cls or "PdfDocument;" in cls) else 4
                    site(p,ident,i,"before",priority,ident+" CALL "+call)
                    if ret=="V":site(p,ident,i,"after",priority,ident+" RETURN "+call)
                    else:pending=(call,ret,method)
            if p["sites"]:selected.append(p)
    candidates=[(s,p) for p in selected for s in p["sites"]]
    candidates.sort(key=lambda x:(x[0]["priority"],str(x[1]["file"]),x[0]["idx"],x[0]["pos"]))
    keep=candidates[:budget]
    retained={id(s) for s,p in keep}
    byfile={}
    for p in selected:
        inserts={}
        for s in p["sites"]:
            if id(s) not in retained:continue
            name=f"m{len(generated):04d}"; kind=s["kind"]; reg=s["reg"]
            sig={"Object":"Ljava/lang/Object;","boolean":"Z","int":"I","long":"J",None:""}[kind]
            if kind=="long":
                end=reg[0]+str(int(reg[1:])+1)
                ins=f"    invoke-static/range {{{reg} .. {end}}}, {helper}->{name}({sig})V"
            elif kind:ins=f"    invoke-static/range {{{reg} .. {reg}}}, {helper}->{name}({sig})V"
            else:ins=f"    invoke-static {{}}, {helper}->{name}()V"
            inserts.setdefault((s["idx"],s["pos"]),[]).append(ins)
            generated.append((name,kind,s["label"]))
        if not inserts:continue
        out=[]
        for i,line in enumerate(p["lines"]):
            out+=inserts.get((i,"before"),[]);out.append(line);out+=inserts.get((i,"after"),[])
        new=p["header"]+"\n"+"\n".join(out)+"\n.end method"
        byfile.setdefault(p["file"],[]).append((p["start"],p["end"],new))
        records.append(dict(dex=n,method=p["sites"][0]["method"],sites=sum(len(x) for x in inserts.values()),omitted=len(p["sites"])-sum(len(x) for x in inserts.values())))
    for file,changes in byfile.items():
        data=file.read_text()
        for start,end,new in sorted(changes,reverse=True):data=data[:start]+new+data[end:]
        file.write_text(data)
        if n==5:
            relative=file.relative_to(src)
            dest=root/'s11'/relative
            dest.parent.mkdir(parents=True,exist_ok=True)
            assert not dest.exists(),str(dest)
            file.rename(dest)
            relocated.append(str(relative))
    if n==5:
        remaining={str(f.relative_to(src)) for f in src.rglob('*.smali')}
        moved=set(relocated)
        assert not remaining & moved and remaining | moved == original_paths
        assert moved
        print('RELOCATED_CLASSES',len(moved),sorted(moved))
    print("DEX_TRACE_BUDGET",n,"original_refs",refs,"sites",len(keep),"omitted",len(candidates)-len(keep))
assert all(r['omitted']==0 for r in records), 'trace omissions'
assert must<=found, ("missing critical functions",must-found)
for owner,name in must:
    assert any(r["method"].startswith(owner+"."+name+"(") and r["sites"]>0 for r in records),("no instrumentation budget",owner,name)
java.parent.mkdir(parents=True,exist_ok=True)
out=["package com.hitel.scribdlocal;","public final class ReaderDexTrace {"]
for name,kind,label in generated:
    literal=json.dumps("DEXTRACE "+label,ensure_ascii=True)
    arg="" if not kind else kind+" value"
    extra="" if not kind else ('+" value="+(value==null?"null":value.getClass().getSimpleName()+"@"+Integer.toHexString(System.identityHashCode(value)))' if kind=="Object" else '+" value="+value')
    out.append(f"  public static void {name}({arg}){{try{{LocalPdfs.log({literal}{extra});}}catch(Throwable ignored){{}}}}")
out.append("}")
java.write_text("\n".join(out)+"\n")
(root/"reader-trace-report.json").write_text(json.dumps(dict(methods=records,total_sites=len(generated),found=sorted(found),relocated=relocated),indent=2))
print("READER_TRACE_SITES",len(generated))
