from pathlib import Path
import re,sys,json
work=Path(sys.argv[1]); changed=[]
p=work/'s1/l5b.smali';s=p.read_text();needle='    const p0, 0x7f13020d'
assert s.count(needle)==1
s=s.replace(needle,'    invoke-static {}, Lcom/hitel/scribdlocal/LocalPdfs;->onUnavailable()V\n\n'+needle);p.write_text(s);changed.append(str(p))
p=work/'s5/bzc.smali';s=p.read_text()
m=re.search(r'(?ms)^\.method public final onDocumentLoadFailed\(Ljava/lang/Throwable;\)V\n.*?^\.end method',s);assert m
needle='    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I'
b=m.group();assert b.count(needle)==1
b=b.replace(needle,needle+'\n    invoke-static {v0}, Lcom/hitel/scribdlocal/LocalPdfs;->onDocumentError(I)V')
s=s[:m.start()]+b+s[m.end():];p.write_text(s);changed.append(str(p))
p=work/'s5/com/scribd/data/downloadv2/workers/BaseDownloadWorker.smali';s=p.read_text()
m=re.search(r'(?ms)^\.method public final o\(Ljava/lang/String;\)Lfza;\n.*?^\.end method',s);assert m
b=m.group();needle='    .registers 4';assert needle in b
b=b.replace(needle,needle+'\n    iget-object v0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;\n    iget v0, v0, Lto6;->a:I\n    invoke-static {v0}, Lcom/hitel/scribdlocal/LocalPdfs;->onDocumentError(I)V')
s=s[:m.start()]+b+s[m.end():];p.write_text(s);changed.append(str(p))
print(json.dumps({'error_hooks':changed,'unavailable_resource':'0x7f13020d','timeout_seconds':30}))
