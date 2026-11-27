from pathlib import Path
import re,sys,json
work=Path(sys.argv[1]); changed=[]
for presenter in ['DefaultEphemeralMessagePresenter','DefaultDismissibleMessagePresenter']:
 p=work/('s5/com/scribd/presentationia/messages/'+presenter+'.smali');s=p.read_text()
 call='invoke-static {v4, v0, p1}, Ll5b;->J(Lxob;Landroidx/fragment/app/FragmentActivity;Landroid/os/Bundle;)Ljava/lang/String;'
 assert s.count(call)==1
 at=s.index('move-result-object p1',s.index(call))+len('move-result-object p1')
 s=s[:at]+'\n    invoke-static {v4}, Lcom/hitel/scribdlocal/LocalPdfs;->onReaderMessage(Ljava/lang/Object;)V\n'+s[at:]
 p.write_text(s);changed.append(str(p))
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
