from pathlib import Path
import sys
p=Path(sys.argv[1])/'okhttp3/internal/connection/RealCall.smali'
s=p.read_text();start=s.index('.method public final getResponseWithInterceptorChain$okhttp()');end=s.index('.end method',start)
b=s[start:end];anchor='    return-object v0';assert b.count(anchor)==1
hook='    invoke-static {v0}, Lcom/hitel/scribdlocal/LocalPdfs;->downloadResponse(Ljava/lang/Object;)V'
assert hook not in b
b=b.replace(anchor,hook+'\n\n'+anchor);p.write_text(s[:start]+b+s[end:])
