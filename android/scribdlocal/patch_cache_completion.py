"""Add one notification after the original PDF worker creates its success result."""
from pathlib import Path
import hashlib,json,re,sys

root=Path(sys.argv[1])
path=root/'com/scribd/data/downloadv2/workers/PdfDownloadWorker.smali'
before=path.read_text()
method=re.search(r'(?ms)^\.method public final y\(Lscf;Low4;\)Ljava/lang/Object;\n.*?^\.end method',before)
assert method, 'SDK32 PdfDownloadWorker.y signature changed'
body=method.group()
assert '.registers 12' in body
assert 'iget-object v6, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;' in body
call='invoke-static {p0}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->A(Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;)Lfza;'
assert body.count(call)==1
result=body.index('move-result-object p0',body.index(call))+len('move-result-object p0')
tail=re.sub(r'(?m)^\s*\.line \d+\s*$', '',body[result:]).lstrip()
assert tail.startswith('return-object p0')
hook='\n    iget p1, v6, Lto6;->a:I\n    invoke-static {p1}, Lcom/hitel/scribdlocal/LocalPdfs;->onCacheCompleted(I)V\n'
assert hook not in body
patched=body[:result]+hook+body[result:]
assert patched.replace(hook,'')==body
after=before[:method.start()]+patched+before[method.end():]
path.write_text(after)
print(json.dumps({'class':str(path.relative_to(root)),'method':'y(Lscf;Low4;)Ljava/lang/Object;',
 'hook':'after successful BaseDownloadWorker.A result; no failure/suspension return changed',
 'before_sha256':hashlib.sha256(before.encode()).hexdigest(),
 'after_sha256':hashlib.sha256(after.encode()).hexdigest()}))
