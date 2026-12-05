import asyncio,json,tempfile
from pathlib import Path
from types import SimpleNamespace
from verify_original_page import save, verified, verify
with tempfile.TemporaryDirectory() as td:
    p=Path(td)
    record=save(p/'font.woff',b'wOF2test')
    assert verified(p,record)==b'wOF2test'
    (p/'font.woff').write_bytes(b'wOF2fake')
    try:verified(p,record)
    except ValueError as e:assert 'HASH_MISMATCH' in str(e)
    else:raise AssertionError('tampered resource accepted')
    (p/'manifest.json').write_text(json.dumps({'kind':'synthetic'}))
    try:asyncio.run(verify(SimpleNamespace(bundle=td)))
    except ValueError as e:assert 'ACTUAL_ORIGINAL_RESOURCE_BUNDLE_REQUIRED' in str(e)
    else:raise AssertionError('synthetic bundle accepted')
    (p/'manifest.json').write_text(json.dumps({'kind':'actual-browser-resources-v1','text_chars':1,'fonts':[]}))
    try:asyncio.run(verify(SimpleNamespace(bundle=td)))
    except ValueError as e:assert 'ORIGINAL_FONTS_REQUIRED' in str(e)
    else:raise AssertionError('missing font accepted')
print('PASS: original resource manifest rejects substitute bundle, missing font, and changed bytes')
