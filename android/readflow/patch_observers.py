"""Attach local diagnostics without changing any original control-flow branches."""
from pathlib import Path
import re
import sys

decoded = Path(sys.argv[1])
helper = 'Lcom/hitel/readflow/ReadFlow;->'
edits = []

def method(path, signature, insertions):
    files = list(decoded.glob('smali*/' + path + '.smali'))
    if len(files) != 1:
        raise RuntimeError((path,len(files)))
    file = files[0]
    source = file.read_text()
    matches = list(re.finditer(r'^\.method [^\n]*\s'+re.escape(signature)+r'[^\n]*\n.*?^\.end method', source, re.M|re.S))
    # Access flags may not span lines.
    if len(matches) != 1: raise RuntimeError((path,signature,len(matches)))
    m = matches[0]
    text = m[0]
    for anchor, instruction in insertions:
        hits = list(re.finditer(anchor, text, re.M))
        if len(hits) != 1: raise RuntimeError((path, signature, anchor, len(hits)))
        hit=hits[0]
        text = text[:hit.end()] + '\n    ' + hit.expand(instruction) + '\n' + text[hit.end():]
        edits.append((path,signature))
    file.write_text(source[:m.start()] + text + source[m.end():])

for activity in ('CommonWebviewActivity','MainActivity','ViewerActivity'):
    method('com/eduzone/eduzoneviewer/ui/activities/'+activity, 'onCreate(Landroid/os/Bundle;)V', [
        (r'^\s*invoke-super(?:/range)?\s+\{[^}]+\},\s*L[^;]+;->onCreate\(Landroid/os/Bundle;\)V\s*$', 'invoke-static/range {p0 .. p0}, '+helper+'attach(Landroid/app/Activity;)V')])
registers=r'^    \.(?:locals|registers) [0-9]+[ \t]*$'
method('com/eduzone/eduzoneviewer/interfaces/WebAppInterface','goToViewer(Ljava/lang/String;)V',[
    (registers,'invoke-static {}, '+helper+'handoff()V')])
method('y3/V0','invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;', [
    (r'^    new-instance [vp]\d+, Lv3/n;[ \t]*$', 'invoke-static {}, '+helper+'request()V'),
    (r'^    check-cast ([vp]\d+), Lv3/P;[ \t]*$',r'invoke-static/range {\1 .. \1}, '+helper+'response(Ljava/lang/Object;)V')])
method('I/o','invoke(Ljava/lang/Object;)Ljava/lang/Object;', [
    (registers, 'invoke-static/range {p0 .. p1}, '+helper+'failed(Ljava/lang/Object;Ljava/lang/Object;)V')])
print('verified passive hooks:', len(edits), flush=True)
assert len(edits)==7

