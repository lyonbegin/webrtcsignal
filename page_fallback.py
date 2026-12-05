"""Capture the already rendered page using Chrome's compositor, never clone DOM."""
from __future__ import annotations
import asyncio, base64, io, os, hashlib, time
from contextlib import contextmanager
from pathlib import Path
from PIL import Image

CAPTURE_DEADLINE = 3.0
RENDER_DEADLINE_MS = 1800
RENDER_HOOK_JS = Path(__file__).with_name('render_hook.js').read_text(encoding='utf-8')
CAPTURE_INFO_JS = r"""({number,revision}) => window.__hitelRenderHook?.captureInfo(number,revision)||null"""
IDENTITY_JS = r"""({number,revision}) => {
  const h=window.__hitelRenderHook,s=h?.records.get(number);
  return !!s&&h.active===number&&s.revision===revision&&s.root.isConnected&&s.model.innerPageElem===s.root;
}"""
def safe_size(size):
    try: w,h=map(int,size)
    except (TypeError,ValueError):return 902,1275
    return (w,h) if 4<=w<=19000 and 4<=h<=19000 and w*h<=100000000 else (902,1275)

def _write_png(cache,number,canvas):
    dest=Path(cache)/f'{number:06d}.page.png';temp=dest.with_name(dest.name+'.part')
    try:
        canvas.save(temp,format='PNG')
        payload=temp.read_bytes();os.replace(temp,dest)
    finally:temp.unlink(missing_ok=True)
    return {'file':dest.name,'bytes':len(payload),'sha256':hashlib.sha256(payload).hexdigest(),
            'pixels':list(canvas.size),'format':'PNG','source':'chrome_compositor'}

def placeholder_page(cache,number,doc,size=(902,1275),reason='No current content'):
    w,h=safe_size(size)
    return {'page':_write_png(cache,number,Image.new('RGB',(w,h),'white')),
            'document_id':doc,'viewer_page':number,'quality':'blank','layout':{'width':w,'height':h},
            'diagnostic':{'reason':reason},'capture_mode':'blank_fallback','attempts':0}

def _save_capture(cache,number,doc,data,probe):
    with Image.open(io.BytesIO(base64.b64decode(data))) as im:
        im.load();canvas=im.convert('RGB')
    if not canvas.width or not canvas.height:raise ValueError('CAPTURE_EMPTY')
    # Keep the compositor's native pixels; never stretch or rebuild.
    if canvas.getextrema()==((255,255),(255,255),(255,255)):raise ValueError('CAPTURE_ALL_WHITE')
    quality=probe.get('quality','partial' if probe['ready_images']<probe['image_elements'] else 'complete')
    return {'page':_write_png(cache,number,canvas),'document_id':doc,'viewer_page':number,
            'quality':quality,'layout':probe['layout'],'capture_mode':'native_render_fallback',
            'diagnostic':{k:v for k,v in probe.items() if k!='rect'},'attempts':1}

@contextmanager
def diagnostic_step(report, phase, **fields):
    """Measure existing operation; no extra browser calls or waiting."""
    started=time.monotonic()
    result={}
    if report:report('DIAG_STEP_START',phase=phase,**fields)
    try:
        yield result
    except BaseException as exc:
        if report:report('DIAG_STEP_END',phase=phase,status='interrupted' if isinstance(exc,asyncio.CancelledError) else 'error',
                         error=type(exc).__name__,detail=str(exc)[:240],elapsed_ms=round((time.monotonic()-started)*1000))
        raise
    else:
        if report:report('DIAG_STEP_END',phase=phase,status='ok',elapsed_ms=round((time.monotonic()-started)*1000),**result)

async def capture_current(page,cdp,cache,number,doc,probe,report=None):
    """Consume one native render-ready event without another page classifier."""
    started=time.monotonic()
    identity={'number':number,'revision':probe['revision']}
    async with asyncio.timeout(CAPTURE_DEADLINE):
        with diagnostic_step(report,'capture_dom_before',revision=probe['revision']) as info:
            before=await page.evaluate(CAPTURE_INFO_JS,identity)
            info.update(found=bool(before),mode=(before or {}).get('mode'),rect=(before or {}).get('rect'))
            if not before or before.get('mode')!='capture':raise ValueError('RENDER_REVISION_EXPIRED')
            rect=before['rect']
            if rect['x']<0 or rect['y']<0:raise ValueError('PAGE_CLIP_OUTSIDE_DOCUMENT')
        with diagnostic_step(report,'cdp_screenshot',clip=rect,format='png',capture_beyond_viewport=True,
                             capture_budget_remaining_ms=max(0,round((CAPTURE_DEADLINE-(time.monotonic()-started))*1000))) as info:
            result=await cdp.send('Page.captureScreenshot',{'format':'png','fromSurface':True,
                'captureBeyondViewport':True,'clip':{**rect,'scale':1}})
            info['base64_length']=len(result.get('data',''))
        with diagnostic_step(report,'capture_dom_after',revision=probe['revision']) as info:
            same=await page.evaluate(IDENTITY_JS,identity)
            info['same_revision']=same
            if not same:raise ValueError('RENDER_REVISION_EXPIRED')
    with diagnostic_step(report,'capture_decode_save') as info:
        record=await asyncio.to_thread(_save_capture,cache,number,doc,result['data'],before)
        info.update(bytes=record['page']['bytes'],pixels=record['page']['pixels'])
    record['elapsed_ms']=round((time.monotonic()-started)*1000)
    return record
