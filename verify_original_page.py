"""Diagnostic only. Export a currently rendered page, then replay exact assets.
No synthetic substitute resources; no access to pages not already open/rendered.
Usage: python verify_original_page.py export --document-id 123 --page 40 --bundle fixture
       python verify_original_page.py verify --bundle fixture
The screenshot is used exclusively as the independent diagnostic reference.
"""
import argparse, asyncio, base64, hashlib, io, json, re, shutil
from pathlib import Path
from urllib.parse import urlparse
from PIL import Image, ImageChops, ImageStat
from playwright.async_api import async_playwright
from page_fallback import RENDER_HOOK_JS
from scribd_viewer_pdf import CSS_PAINT_JS

def sha(b): return hashlib.sha256(b).hexdigest()
def save(path,b):
    path.write_bytes(b)
    return {'file':path.name,'bytes':len(b),'sha256':sha(b)}
def verified(bundle,record):
    name=record['file']
    if Path(name).name!=name: raise ValueError('INVALID_ASSET_PATH')
    b=(bundle/name).read_bytes()
    if len(b)!=record['bytes'] or sha(b)!=record['sha256']:raise ValueError('ORIGINAL_ASSET_HASH_MISMATCH '+name)
    return b
def image_mime(b):
    with Image.open(io.BytesIO(b)) as im:
        kind=im.format;im.verify()
    if kind not in ('PNG','JPEG'):raise ValueError('UNSUPPORTED_IMAGE '+str(kind))
    return 'image/png' if kind=='PNG' else 'image/jpeg'
async def export(args):
    bundle=Path(args.bundle);bundle.mkdir(parents=True,exist_ok=True)
    if (bundle/'manifest.json').exists():raise ValueError('BUNDLE_EXISTS: use a new folder')
    async with async_playwright() as pw:
        browser=await pw.chromium.connect_over_cdp(args.cdp,timeout=15000)
        candidates=[p for c in browser.contexts for p in c.pages if re.search(r'/(?:document|read)/'+re.escape(args.document_id)+r'(?:/|$)',urlparse(p.url).path)]
        if len(candidates)!=1:raise ValueError('OPEN_EXACTLY_ONE_DOCUMENT_TAB')
        page=candidates[0]
        # Acquire only the requested live page. Do not scroll through or load other pages.
        info=await page.evaluate("""n=>{const m=window.docManager?.pages?.[n],r=m?.innerPageElem;if(!r||!r.isConnected)return null;const b=r.getBoundingClientRect();return {width:m.origWidth,height:m.origHeight,actualWidth:b.width,actualHeight:b.height,top:b.top,left:b.left,visible:b.top>=0&&b.left>=0&&b.bottom<=innerHeight&&b.right<=innerWidth,images:[...r.querySelectorAll('img')].map(i=>({ready:i.complete&&i.naturalWidth>0,url:i.currentSrc||i.src})),fonts:(m.fonts||[]).map(i=>{const f=docManager._fontLoader.fonts[i];return {family:f.family,loaded:[...document.fonts].some(x=>x.family.replace(/^["']|["']$/g,'')===f.family&&x.status==='loaded')}})}}""",args.page)
        if not info:raise ValueError('PAGE_NOT_LOADED')
        if not info['visible'] or abs(info['width']-info['actualWidth'])>.01 or abs(info['height']-info['actualHeight'])>.01:raise ValueError('REFERENCE_REQUIRES_VISIBLE_PAGE_AT_ORIGINAL_CSS_SIZE')
        if not all(x['ready'] for x in info['images']) or not all(x['loaded'] for x in info['fonts']):raise ValueError('LIVE_PAGE_RESOURCES_NOT_READY')
        existing=await page.evaluate('!!window.__hitelRenderHook')
        if existing:raise ValueError('STOP_DOWNLOADER_BEFORE_DIAGNOSTIC')
        await page.evaluate(RENDER_HOOK_JS,{'documentId':args.document_id})
        try:
            snap=await page.evaluate('n=>window.__hitelRenderHook.records.get(n)?.snapshot||null',args.page)
            ref=await page.locator('#page'+str(args.page)).screenshot(scale='css',timeout=5000,animations='allow')
        finally:await page.evaluate('window.__hitelRenderHook?.cleanup()')
        if not snap or (snap.get('paint') or {}).get('mode')!='native_css':raise ValueError('PAGE_NOT_NATIVE_CSS')
        with Image.open(io.BytesIO(ref)) as im:
            if im.size!=(snap['width'],snap['height']):raise ValueError('REFERENCE_SIZE_MISMATCH')
        if len(info['images'])!=snap['image_elements']:raise ValueError('LIVE_IMAGE_COUNT_MISMATCH')
        async def resource(url):
            if urlparse(url).scheme not in ('http','https'):raise ValueError('UNSUPPORTED_RESOURCE_URL')
            # Browser's ordinary request context; no credential export or retry loops.
            r=await page.context.request.get(url,headers={'Referer':page.url},timeout=15000)
            if not r.ok:raise ValueError('ORIGINAL_RESOURCE_HTTP_'+str(r.status))
            return await r.body()
        images=[];indices=[];cache={}
        for i,img in enumerate(info['images']):
            url=img['url']
            if url not in cache:
                b=await resource(url);mime=image_mime(b);cache[url]=len(images)
                images.append({**save(bundle/f'image-{len(images):03d}.bin',b),'mime':mime})
            indices.append(cache[url])
        fonts=[]
        for i,f in enumerate(snap['paint']['fonts']):
            b=await resource(f['url'])
            if b[:4] not in (b'wOFF',b'wOF2'):raise ValueError('ORIGINAL_FONT_MAGIC '+f['family'])
            fonts.append({**save(bundle/f'font-{i:03d}.woff',b),**{k:f[k] for k in ('family','weight','style')}})
        if snap['text_chars'] and not fonts:raise ValueError('ORIGINAL_FONTS_REQUIRED')
        markup=snap['paint']['markup'].encode()
        manifest={'kind':'actual-browser-resources-v1','page':args.page,'width':snap['width'],'height':snap['height'],'text_chars':snap['text_chars'],'images':images,'indices':indices,'fonts':fonts,'markup':save(bundle/'page.xml',markup),'reference':save(bundle/'reference.png',ref)}
        (bundle/'manifest.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2),encoding='utf-8')
        print('ORIGINAL_BUNDLE_READY',len(images),'images',len(fonts),'fonts',flush=True)
async def verify(args):
    bundle=Path(args.bundle);m=json.loads((bundle/'manifest.json').read_text(encoding='utf-8'))
    if m.get('kind')!='actual-browser-resources-v1':raise ValueError('ACTUAL_ORIGINAL_RESOURCE_BUNDLE_REQUIRED')
    if m['text_chars'] and not m['fonts']:raise ValueError('ORIGINAL_FONTS_REQUIRED')
    ref=Image.open(io.BytesIO(verified(bundle,m['reference']))).convert('RGB')
    images=[]
    for a in m['images']:
        b=verified(bundle,a);images.append('data:'+image_mime(b)+';base64,'+base64.b64encode(b).decode())
    markup=verified(bundle,m['markup']).decode()
    from http.server import BaseHTTPRequestHandler,ThreadingHTTPServer
    import threading
    blobs={f'/font/{i}':verified(bundle,f) for i,f in enumerate(m['fonts'])}
    class H(BaseHTTPRequestHandler):
        def do_GET(self):
            b=blobs.get(self.path,b'<html></html>');self.send_response(200);self.send_header('Content-Type','font/woff2' if self.path in blobs else 'text/html');self.end_headers();self.wfile.write(b)
        def log_message(self,*a):pass
    server=ThreadingHTTPServer(('127.0.0.1',0),H);threading.Thread(target=server.serve_forever,daemon=True).start()
    try:
        base=f'http://127.0.0.1:{server.server_port}'
        async with async_playwright() as pw:
            exe=shutil.which('google-chrome') or shutil.which('chromium')
            b=await pw.chromium.launch(**({'executable_path':exe} if exe else {}),args=['--no-sandbox'])
            page=await b.new_page()
            await page.goto(base)
            await page.evaluate('window.__hitelRenderHook={}')
            fonts=[{**{k:f[k] for k in ('family','weight','style')},'url':base+f'/font/{i}'} for i,f in enumerate(m['fonts'])]
            payload=await page.evaluate(CSS_PAINT_JS,dict(markup=markup,width=m['width'],height=m['height'],images=images,indices=m['indices'],fonts=fonts))
            out=base64.b64decode(payload);(bundle/'assembled.png').write_bytes(out)
            await b.close()
        actual=Image.open(io.BytesIO(out)).convert('RGB')
        if ref.size!=actual.size:raise ValueError('SIZE_MISMATCH')
        diff=ImageChops.difference(ref,actual);diff.save(bundle/'diff.png')
        mae=sum(ImageStat.Stat(diff).mean)/3
        fg=ImageChops.darker(ref.convert('L'),actual.convert('L')).point(lambda x:255 if x<220 else 0)
        err=diff.convert('L').point(lambda x:255 if x>25 else 0)
        mismatch=ImageChops.multiply(fg,err).histogram()[255]/max(fg.histogram()[255],1)
        print('ACTUAL_RESOURCE_COMPARE',json.dumps({'mae':mae,'foreground_mismatch':mismatch,'size':actual.size,'original_images':len(images),'original_fonts':len(fonts)}))
        if mismatch>.02:raise ValueError('VISUAL_MISMATCH')
    finally:server.shutdown()
def main():
    p=argparse.ArgumentParser();p.add_argument('mode',choices=['export','verify']);p.add_argument('--bundle',required=True);p.add_argument('--cdp',default='http://127.0.0.1:14055');p.add_argument('--document-id');p.add_argument('--page',type=int)
    a=p.parse_args()
    if a.mode=='export' and (not a.document_id or not a.document_id.isdigit() or not a.page):p.error('export requires --document-id and --page')
    asyncio.run(export(a) if a.mode=='export' else verify(a))
if __name__=='__main__':main()
