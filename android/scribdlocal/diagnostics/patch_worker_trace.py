#!/usr/bin/env python3
"""Log-only Dalvik wrappers for the verified API29 fixture. No protocol, cache or entitlement changes."""
import argparse, copy, hashlib, pathlib, re, struct, subprocess, zipfile
P=pathlib.Path
BASE="c5bc3bcf8a88b9d3cd6eb054f1da674d119415ef5cc590471ee7419e9bd65d78"
PROBE="Lcom/hitel/diag/Probe;"
WORKER="Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;"
BASEWORKER="Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;"
LOCAL="Lcom/hitel/scribdlocal/LocalPdfs;"
QUEUE="Lcom/hitel/scribdlocal/OfflineReadQueue;"
NETWORK="Lyxd;"
TARGETS={
 WORKER: {"y(Lscf;Low4;)Ljava/lang/Object;","C(Low4;)Ljava/lang/Object;","B(Low4;)Ljava/lang/Object;","D(Ljava/io/InputStream;Low4;)Ljava/lang/Object;"},
 BASEWORKER: {"j(Lmw4;)Ljava/lang/Object;","o(Ljava/lang/String;)Lfza;","e(Ljava/lang/Exception;IZLjava/lang/String;Ljava/lang/String;IIZLh81;Lba;)Ljava/lang/Object;"},
 NETWORK: {"I(ILow4;)Ljava/lang/Object;","H(ILjava/lang/String;Low4;)Ljava/lang/Object;","k0(Lm60;Ljava/lang/String;)Ljava/lang/Object;"},
 "Ll30;": {"f(Ld30;Ljava/net/URL;Ljava/util/TreeMap;)Lokhttp3/Request;"},
 LOCAL: {"onDocumentError(I)V","onCacheCompleted(I)V","onReaderMessage(Ljava/lang/Object;)V"},
 QUEUE: {"onDocumentError(I)V","onCacheCompleted(I)V","onUnavailable()V"},
}
UI={"PDFViewFragment","LoadingFragment","DocumentViewActivity"}
UI_METHODS={"onCreate","onCreateView","onViewCreated","onStart","onResume","onPause","onStop","onDestroyView","onDestroy","onError","onDocumentError","onDocumentLoaded","onLoadFailed"}
def classes(data):
    u=lambda p:struct.unpack_from("<I",data,p)[0]
    def string(idx):
        p=u(u(0x3c)+idx*4)
        while data[p]&128:p+=1
        p+=1
        return data[p:data.index(0,p)].decode("utf-8","replace")
    def typ(idx):return string(u(u(0x44)+idx*4))
    return [typ(u(u(0x64)+i*32)) for i in range(u(0x60))]
def wrap(path,descriptor,targets,ui=False):
    source=path.read_text()
    seen=set(); added=[]
    pattern=re.compile(r"^\.method ([^\n]+)\n.*?^\.end method",re.M|re.S)
    def replace(match):
        header=match.group(1); flags,sig=header.rsplit(" ",1)
        name,argsret=sig.split("(",1); args,ret=argsret.split(")",1)
        if not (sig in targets or ui and name in UI_METHODS):return match.group()
        if name.startswith("<") or "abstract" in flags.split() or "native" in flags.split():return match.group()
        if not (ret=="V" or ret.startswith(("L","["))):
            print("SKIP_RETURN_TYPE",descriptor,sig);return match.group()
        argtypes=re.findall(r"\[*(?:L[^;]+;|[ZBCSIJFD])",args)
        if "".join(argtypes)!=args:raise ValueError(sig)
        static="static" in flags.split()
        count=(0 if static else 1)+sum(2 if a in ("J","D") else 1 for a in argtypes)
        bodyname="hitelDiagBody_"+name
        body_sig=bodyname+"("+args+")"+ret
        label=descriptor+"->"+sig
        if body_sig in source:raise ValueError("Already instrumented: "+sig)
        invoke="invoke-static" if static else "invoke-direct" if "private" in flags.split() else "invoke-virtual"
        if count:call=f"    {invoke}/range {{p0 .. p{count-1}}}, {descriptor}->{body_sig}"
        else:call=f"    {invoke} {{}}, {descriptor}->{body_sig}"
        recv="v2" if static else "p0"
        enter=[f'    const-string v1, "{label}"',"    const/4 v2, 0x0",f"    invoke-static {{v1, {recv}}}, {PROBE}->enter(Ljava/lang/String;Ljava/lang/Object;)V"]
        if argtypes and argtypes[0]=="I" and (descriptor in (NETWORK,LOCAL,QUEUE)):
            enter.append(f"    invoke-static {{v1, p{0 if static else 1}}}, {PROBE}->number(Ljava/lang/String;I)V")
        if descriptor==BASEWORKER and name=="e":
            enter.append(f"    invoke-static {{v1, p1}}, {PROBE}->error(Ljava/lang/String;Ljava/lang/Throwable;)V")
        if descriptor==LOCAL and name=="onReaderMessage":
            enter.append(f"    invoke-static {{v1, p{0 if static else 1}}}, {PROBE}->value(Ljava/lang/String;Ljava/lang/Object;)V")
        names={
            ("Ll30;","f"):["requestContext","url","parameters"],
            ("Lyxd;","k0"):["apiResult","stageLabel"],
            ("Lyxd;","I"):["docId","continuation"],
            ("Lyxd;","H"):["docId","downloadToken","continuation"],
            (WORKER,"y"):["requestContext","continuation"],
            (WORKER,"B"):["continuation"],(WORKER,"C"):["continuation"],(WORKER,"D"):["inputStream","continuation"],
            (BASEWORKER,"j"):["continuation"],(BASEWORKER,"o"):["errorString"],
            (BASEWORKER,"e"):["exception","int1","flag1","string1","string2","int2","int3","flag2","context","continuation"],
            (LOCAL,"onReaderMessage"):["message"],
            (LOCAL,"onDocumentError"):["docId"],(LOCAL,"onCacheCompleted"):["docId"],
            (QUEUE,"onDocumentError"):["docId"],(QUEUE,"onCacheCompleted"):["docId"],
        }.get((descriptor,name),[])
        pi=0 if static else 1
        for index,a in enumerate(argtypes):
            arglabel=label+" arg["+str(index)+"] "+(names[index] if index<len(names) else "param"+str(index))+" declared="+a
            enter.append(f'    const-string v1, "{arglabel}"')
            if a.startswith(("L","[")):
                enter.extend([f"    move-object/from16 v3, p{pi}",f"    invoke-static {{v1, v3}}, {PROBE}->argObject(Ljava/lang/String;Ljava/lang/Object;)V"])
            elif a in ("J","D"):
                enter.extend([f"    move-wide/from16 v3, p{pi}",f"    invoke-static {{v1, v3, v4}}, {PROBE}->argWide(Ljava/lang/String;{a})V"])
            else:
                proto=a if a in ("Z","F") else "I"
                enter.extend([f"    move/from16 v3, p{pi}",f"    invoke-static {{v1, v3}}, {PROBE}->argScalar(Ljava/lang/String;{proto})V"])
            pi+=2 if a in ("J","D") else 1
        if descriptor=="Ll30;" and name=="f":
            assert static
            enter.append(f"    invoke-static {{p1, p2}}, {PROBE}->requestParams(Ljava/lang/Object;Ljava/lang/Object;)V")
        if descriptor==NETWORK and name=="k0":
            assert static
            enter.append(f"    invoke-static {{p0, p1}}, {PROBE}->apiResult(Ljava/lang/Object;Ljava/lang/String;)V")
        result=["    const/4 v0, 0x0"] if ret=="V" else ["    move-result-object v0"]
        post=[]
        if descriptor=="Ll30;" and name=="f":
            post.append(f"    invoke-static {{p1, v0}}, {PROBE}->requestHeaders(Ljava/lang/Object;Ljava/lang/Object;)V")
        retline="    return-void" if ret=="V" else "    return-object v0"
        wrapper="\n".join([f".method {flags} {sig}","    .locals 5",*enter,"    :try_start_diag",call,*result,"    :try_end_diag","    .catchall {:try_start_diag .. :try_end_diag} :catch_diag",*post,f'    const-string v1, "{label}"',f"    invoke-static {{v1, v0}}, {PROBE}->exit(Ljava/lang/String;Ljava/lang/Object;)V",retline,"    :catch_diag","    move-exception v0",f'    const-string v1, "{label}"',f"    invoke-static {{v1, v0}}, {PROBE}->error(Ljava/lang/String;Ljava/lang/Throwable;)V","    throw v0",".end method"])
        renamed=match.group().replace(".method "+header,".method "+flags+" "+body_sig,1)
        seen.add(sig);added.append(label+" "+sig)
        return renamed+"\n\n"+wrapper
    patched=pattern.sub(replace,source)
    if targets-seen:raise RuntimeError(f"{descriptor}: missing {targets-seen}")
    if added:
        path.write_text(patched)
        for item in added:print("WRAPPED",item,flush=True)
    return len(added)
def execute(*cmd):subprocess.run([str(c) for c in cmd],check=True)
def main():
    a=argparse.ArgumentParser()
    a.add_argument("--apk",required=True,type=P);a.add_argument("--baksmali",required=True,type=P);a.add_argument("--smali",required=True,type=P);a.add_argument("--probe",required=True,type=P);a.add_argument("--out",required=True,type=P);a.add_argument("--work",required=True,type=P)
    x=a.parse_args();x.work.mkdir(parents=True,exist_ok=True)
    assert hashlib.sha256(x.apk.read_bytes()).hexdigest()==BASE,"Unexpected input APK"
    replacements={}; extra_dex=[]; found=set(); n=0; maxdex=1; original_classes=set()
    moved_root=x.work/'moved-targets'; moved_root.mkdir(exist_ok=True)
    with zipfile.ZipFile(x.apk) as src:
        for entry in src.infolist():
            m=re.fullmatch(r"classes(\d*)\.dex",entry.filename)
            if not m:continue
            maxdex=max(maxdex,int(m.group(1) or 1))
            data=src.read(entry);descriptors=classes(data); original_classes.update(descriptors)
            hits=[d for d in descriptors if d in TARGETS or d.rsplit("/",1)[-1].rstrip(";") in UI]
            if not hits:continue
            dex=x.work/entry.filename;dex.write_bytes(data)
            sub=x.work/(entry.filename+".smali")
            execute("java","-Xmx6g","-jar",x.baksmali,"d","-j","4","-o",sub,dex)
            for d in hits:
                found.add(d)
                target=sub/(d[1:-1]+".smali")
                n+=wrap(target,d,TARGETS.get(d,set()),d not in TARGETS)
                if entry.filename in ('classes.dex','classes5.dex'):
                    dest=moved_root/(d[1:-1]+'.smali'); dest.parent.mkdir(parents=True,exist_ok=True)
                    target.rename(dest); print('MOVED_FOR_DEX_LIMIT',d,flush=True)
            out=x.work/("diag-"+entry.filename)
            execute("java","-Xmx6g","-jar",x.smali,"a","-a","29","-j","4","-o",out,sub)
            replacements[entry.filename]=out
            print("DEX_REBUILT",entry.filename,flush=True)
        if any(moved_root.rglob('*.smali')):
            moved=x.work/'moved-targets.dex'
            execute('java','-Xmx6g','-jar',x.smali,'a','-a','29','-j','4','-o',moved,moved_root)
            extra_dex.append(moved)
        assert set(TARGETS)<=found, f"Missing classes: {set(TARGETS)-found}"
        assert n>=sum(len(v) for v in TARGETS.values()),n
        with zipfile.ZipFile(x.out,"w") as dst:
            for e in src.infolist():
                if re.match(r"^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))$",e.filename,re.I):continue
                dst.writestr(copy.copy(e),replacements[e.filename].read_bytes() if e.filename in replacements else src.read(e))
            for i,p in enumerate([*extra_dex,x.probe],maxdex+1):
                dst.write(p,f'classes{i}.dex',compress_type=zipfile.ZIP_DEFLATED)
        with zipfile.ZipFile(x.out) as dst:
            assert dst.testzip() is None
            for e in dst.namelist():
                if e in src.namelist() and e not in replacements:assert src.read(e)==dst.read(e),e
            assert src.read("AndroidManifest.xml")==dst.read("AndroidManifest.xml")
            final_classes=[]
            for e in dst.namelist():
                if re.fullmatch(r"classes\d*\.dex",e):
                    assert int(dst.read(e)[4:7])<=39,e
                    final_classes.extend(classes(dst.read(e)))
            assert len(final_classes)==len(set(final_classes)), 'duplicate class definitions'
            assert set(final_classes)==original_classes|{PROBE}, 'class set changed unexpectedly'
        print("DIAGNOSTIC_ONLY_VERIFIED",n,"methods",sorted(replacements),flush=True)
if __name__=="__main__":main()
