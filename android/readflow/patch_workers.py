"""Capture the exact original configured client after build; preserve all original instructions."""
from pathlib import Path
import re, sys
root = Path(sys.argv[1])
files = list(root.glob('smali*/X2/f.smali'))
assert len(files) == 1, 'Pinned Hilt provider missing'
p = files[0]
s = p.read_text()
assert 'Lcom/eduzone/eduzoneviewer/modules/HeaderInterceptor;' in s
assert 'https://m.zocbo.com/_AppApi/' in s
pattern = re.compile(r'(invoke-virtual \{(v\d+)\}, Lokhttp3/OkHttpClient\$Builder;->build\(\)Lokhttp3/OkHttpClient;\s*(?:\.line \d+\s*)*move-result-object (v\d+))')
assert len(list(pattern.finditer(s))) == 1, 'Expected one configured OkHttp client'
s = pattern.sub(lambda m: m[0] + '\n    invoke-static/range {'+m[3]+' .. '+m[3]+'}, Lcom/hitel/readflow/OriginalApi;->captureClient(Ljava/lang/Object;)V\n', s)
p.write_text(s)
# Contract assertions fail the build if the pinned app input changes.
api = (root/'smali/e3/b.smali').read_text()
assert '.method public abstract a(Lv3/n;Lq6/a;)Ljava/lang/Object;' in api
assert 'app.api.asp?cmd=VIEWER_FILE_PATH' in api
model = (root/'smali/v3/n.smali').read_text()
for key in ['expapr_no','file_type','short_url','pk','qr','device']:
    assert '"'+key+'"' in model, key
assert '<init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V' in model
caller = (root/'smali/i3/Q0.smali').read_text()
assert 'sget-boolean v4, LA3/K;->d:Z' in caller
assert 'const-string v4, "T"' in caller and 'const-string v4, "M"' in caller
print('WORKER_CONTRACT_VERIFIED: original client, six request fields, endpoint, device T/M')
