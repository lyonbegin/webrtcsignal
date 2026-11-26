from pathlib import Path
import re,sys,json
root=Path(sys.argv[1]); H='Lcom/hitel/scribdlocal/LocalPdfs;'
report=[]
def edit(file,signature,anchor,insert,after=True):
 p=root/file;s=p.read_text()
 hits=list(re.finditer(r'(?ms)^\.method[^\n]*'+re.escape(signature)+r'\s*\n.*?^\.end method',s))
 assert len(hits)==1,(file,signature,len(hits))
 m=hits[0];body=m[0];assert H not in body,('already patched',file)
 assert body.count(anchor)==1,(file,signature,'anchor',body.count(anchor))
 body=body.replace(anchor,anchor+'\n\n'+insert if after else insert+'\n\n'+anchor,1)
 p.write_text(s[:m.start()]+body+s[m.end():]);report.append({'file':file,'method':signature})
edit('com/scribd/app/ScribdApp.smali','onCreate()V',
 '    invoke-super {v2}, Landroid/app/Application;->onCreate()V',
 '    invoke-static {v2}, '+H+'->init(Landroid/app/Application;)V')
p=root/'com/scribd/app/viewer/PDFViewFragment.smali';s=p.read_text()
start=s.index('.method public final N0(Lsh8;)V');end=s.index('.end method',start)
body=s[start:end]
plain='    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;'
encrypted='    invoke-direct {v5, v0, v6}, Lqyc;-><init>([BI)V'
assert body.count(plain)==1 and body.count(encrypted)==1 and H not in body
body=body.replace(plain,'    invoke-static {p0, v6}, '+H+'->stageFile(Ljava/lang/Object;Ljava/io/File;)V\n\n'+plain)
body=body.replace(encrypted,encrypted+'\n\n    invoke-static {p0, v5}, '+H+'->stageProvider(Ljava/lang/Object;Ljava/lang/Object;)V')
p.write_text(s[:start]+body+s[end:]);report.append({'file':str(p),'method':'N0','hooks':['file','provider']})
edit('bzc.smali','onDocumentLoaded(Lcom/pspdfkit/document/PdfDocument;)V',
 '    iput-object v1, v4, Lcom/scribd/app/viewer/PDFViewFragment;->p1:Lcom/pspdfkit/document/PdfDocument;',
 '    invoke-static {v4}, '+H+'->loaded(Ljava/lang/Object;)V')
print(json.dumps(report,ensure_ascii=False,indent=2))
