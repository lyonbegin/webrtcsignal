"""V8: viewer page-load events -> bounded streamed image downloads -> local PDF."""
from __future__ import annotations
import asyncio, base64, contextlib, hashlib, io, json, os, re, signal, sys, time, uuid
import multiprocessing
from concurrent.futures import ProcessPoolExecutor
from datetime import datetime, timezone
from pathlib import Path
from urllib.parse import urlparse, unquote
import httpx
from PIL import Image
from page_fallback import capture_current, placeholder_page, RENDER_HOOK_JS, RENDER_DEADLINE_MS, CAPTURE_DEADLINE, diagnostic_step

VERSION = '9.3.9-original-resource-diagnostics'
SCHEMA = 11
PAGE_SELECTOR = '.outer_page[id^="outer_page_"]'

DELETION_JS = r'''() => {
  const visible = e => {
    const r = e.getBoundingClientRect(), c = getComputedStyle(e);
    return r.width > 0 && r.height > 0 && c.display !== 'none' && c.visibility === 'visible';
  };
  const heading = [...document.querySelectorAll('h1,h2,h3,[role="heading"]')]
    .find(e => visible(e) && /^deletion notice$/i.test(e.textContent.trim()));
  if (!heading) return false;
  return /\bthe document\s+[^\n]{1,500}\s+has been deleted\b/i.test(document.body.innerText.replace(/\s+/g,' '));
}'''

class DocumentDeletedError(RuntimeError):
    pass

METADATA_JS = r'''() => {
  const node = document.querySelector('script[data-hypernova-key="doc_page"]');
  let doc = {};
  if (node) {
    try { doc = JSON.parse(node.textContent.replace(/^\s*<!--/, '').replace(/-->\s*$/, '')).wordDocument || {}; }
    catch (_) {}
  }
  const ids = Array.from(document.querySelectorAll('.outer_page[id^="outer_page_"]'), e => Number(e.id.slice(11))).sort((a,b)=>a-b);
  return {id: String(doc.id || ''), title: doc.title || document.querySelector('meta[property="og:title"]')?.content || document.title,
          canonical: document.querySelector('link[rel="canonical"]')?.href || document.querySelector('meta[property="og:url"]')?.content || location.href,
          expected: Number(doc.page_count || 0), dimensions: doc.page_dimensions || null, ids};
}'''

def legacy_filename(document_id: str, suggested_filename: str) -> str:
    """Identical normalization/prefix/110-character limit to the original saver."""
    safe = re.sub(r"[^\w.\-가-힣]+", "_", suggested_filename)[:110]
    return document_id + "_" + (safe or "document.pdf")

def output_filename(item: dict) -> str:
    # Actual baseline CSV URLs match the user's saved filenames, including
    # case and hyphens. Do not use original_title (which changes both).
    document_id = str(item['document_id'])
    path = urlparse(item['original_url']).path
    match = re.fullmatch(r'/document/' + re.escape(document_id) + r'/([^/]+)/?', path)
    if not match:
        raise ValueError('DOCUMENT_FILENAME_SLUG_MISSING')
    suggested = document_id + '-' + unquote(match.group(1)) + '.pdf'
    return legacy_filename(document_id, suggested)

def atomic_json(path: Path, value, durable=True):
    temp = path.with_name(path.name + '.tmp')
    with temp.open('w', encoding='utf-8') as f:
        json.dump(value, f, ensure_ascii=False, indent=2)
        f.flush()
        if durable:
            os.fsync(f.fileno())
    os.replace(temp, path)

def digest(path: Path) -> str:
    h = hashlib.sha256()
    with path.open('rb') as f:
        for block in iter(lambda: f.read(1024*1024), b''):
            h.update(block)
    return h.hexdigest()

def valid_page(path: Path, record: dict) -> bool:
    try:
        if path.stat().st_size != record['bytes'] or digest(path) != record['sha256']:
            return False
        with Image.open(path) as image:
            if list(image.size) != record['pixels']:
                return False
            image.verify()
        return True
    except (OSError, ValueError, KeyError):
        return False

METADATA_WAIT_JS = """timeoutMs => new Promise((resolve, reject) => {
  let observer = null, timer = null, done = false;
  const finish = (value, error) => {
    if (done) return;
    done = true;
    observer?.disconnect();
    if (timer !== null) clearTimeout(timer);
    if (window.__hitelCancelMetadata === cancel) delete window.__hitelCancelMetadata;
    if (error) reject(error); else resolve(value);
  };
  const cancel = () => finish({cancelled:true});
  window.__hitelCancelMetadata = cancel;
  const check = () => {
    try {
      if ((""" + DELETION_JS + """)()) return finish({deleted:true});
      const meta = (""" + METADATA_JS + """)();
      if (meta.expected > 0 && meta.ids.length === meta.expected &&
          meta.ids.every((n,i)=>n===i+1)) finish(meta);
    } catch (error) { finish(null, error); }
  };
  observer = new MutationObserver(check);
  observer.observe(document, {subtree:true, childList:true, characterData:true, attributes:true});
  timer = setTimeout(() => finish(null, new Error('PAGE_MANIFEST_NOT_READY')), timeoutMs);
  check();
})"""

# CSS-only rendering uses the already received image bytes in a detached SVG.
# No scroll, screenshot, live-DOM mutation, or external resource request.
CSS_PAINT_JS = r"""async ({markup,width,height,images,indices,fonts=[]}) => {
  if (!Number.isInteger(width)||!Number.isInteger(height)||width<=0||height<=0||width*height>100000000)
    throw Error('CSS_PAGE_SIZE');
  const ns='http://www.w3.org/2000/svg';
  const doc=new DOMParser().parseFromString(markup,'application/xml');
  if(doc.querySelector('parsererror'))throw Error('CSS_MARKUP_INVALID');
  const root=doc.documentElement, nodes=root.querySelectorAll('[data-hitel-image-index]');
  if(nodes.length!==indices.length)throw Error('CSS_IMAGE_COUNT_MISMATCH');
  const seen=new Set();
  for(const node of nodes){
    const i=Number(node.getAttribute('data-hitel-image-index'));
    if(!Number.isInteger(i)||i<0||i>=indices.length||seen.has(i)||!images[indices[i]])throw Error('CSS_IMAGE_INDEX');
    seen.add(i);node.removeAttribute('data-hitel-image-index');node.setAttribute('src',images[indices[i]]);
  }
  // Fetch only original font resources declared by this document's loader.
  // Reuse one promise per resource/family for the lifetime of this document.
  const hook=window.__hitelRenderHook;
  if(fonts.length&&!hook)throw Error('CSS_FONT_HOOK_MISSING');
  if(hook&&!hook.cssFontCache)hook.cssFontCache=new Map();
  const readFont=async f=>{
    const key=[f.url,f.family,f.weight,f.style].join('|');
    if(!hook.cssFontCache.has(key))hook.cssFontCache.set(key,(async()=>{
      const u=new URL(f.url);
      if(u.protocol!=='https:'&&u.protocol!=='http:')throw Error('CSS_FONT_URL');
      const response=await fetch(u.href,{credentials:'same-origin',signal:AbortSignal.timeout(5000)});
      if(!response.ok)throw Error('CSS_FONT_HTTP_'+response.status);
      const bytes=new Uint8Array(await response.arrayBuffer());
      if(!bytes.length||bytes.length>16000000)throw Error('CSS_FONT_SIZE');
      const magic=String.fromCharCode(...bytes.slice(0,4));
      const mime=magic==='wOF2'?'font/woff2':magic==='wOFF'?'font/woff':null;
      if(!mime)throw Error('CSS_FONT_FORMAT');
      // Validate actual bytes before constructing the page, not just a URL.
      const face=new FontFace(f.family,bytes,{weight:f.weight,style:f.style});
      await face.load();
      let b64='';for(let i=0;i<bytes.length;i+=32768)b64+=String.fromCharCode(...bytes.subarray(i,i+32768));
      return 'data:'+mime+';base64,'+btoa(b64);
    })());
    let src;
    try{src=await hook.cssFontCache.get(key)}catch(err){
      // A failed promise must not poison every later page sharing this font.
      hook.cssFontCache.delete(key);throw Error('ORIGINAL_FONT_FAILED '+f.family+' '+String(err));
    }
    const rule=doc.createElementNS('http://www.w3.org/1999/xhtml','style');
    // FontFace descriptors are validated by the browser above.
    rule.textContent='@font-face{font-family:'+JSON.stringify(f.family)+';font-weight:'+f.weight+';font-style:'+f.style+';src:url("'+src+'");font-display:block;}';
    return rule;
  };
  const fontRules=await Promise.all(fonts.map(readFont));
  for(const rule of fontRules)root.prepend(rule);
  const svg=doc.createElementNS(ns,'svg');svg.setAttribute('width',String(width));svg.setAttribute('height',String(height));
  const fo=doc.createElementNS(ns,'foreignObject');fo.setAttribute('width','100%');fo.setAttribute('height','100%');
  svg.appendChild(fo);fo.appendChild(root);
  const image=new Image();
  image.src='data:image/svg+xml;charset=utf-8,'+encodeURIComponent(new XMLSerializer().serializeToString(svg));
  await image.decode();
  const canvas=document.createElement('canvas');canvas.width=width;canvas.height=height;
  const ctx=canvas.getContext('2d');ctx.fillStyle='white';ctx.fillRect(0,0,width,height);ctx.drawImage(image,0,0);
  return canvas.toDataURL('image/png').split(',')[1];
}"""

def css_payload(cache, records, layout):
    images=[];indices=[];lookup={}
    for record in records:
        file=record['file']
        if file not in lookup:
            path=cache/file
            with Image.open(path) as image:
                fmt=image.format
            if fmt not in ('JPEG','PNG'):raise ValueError('CSS_IMAGE_FORMAT')
            lookup[file]=len(images)
            images.append('data:image/'+('jpeg' if fmt=='JPEG' else 'png')+';base64,'+base64.b64encode(path.read_bytes()).decode('ascii'))
        indices.append(lookup[file])
    return {'markup':layout['paint']['markup'],'width':int(layout['width']),'height':int(layout['height']),
            'images':images,'indices':indices,'fonts':layout['paint'].get('fonts') or []}

def save_css_page(cache, number, payload, layout):
    raw=base64.b64decode(payload,validate=True)
    with Image.open(io.BytesIO(raw)) as im:
        if im.format!='PNG' or im.size!=(int(layout['width']),int(layout['height'])):raise ValueError('CSS_OUTPUT_INVALID')
        im.verify()
    dest=cache/f'{number:06d}.page';temp=dest.with_name(dest.name+'.part')
    try:
        temp.write_bytes(raw);os.replace(temp,dest)
        return {'file':dest.name,'bytes':len(raw),'sha256':digest(dest),'pixels':[int(layout['width']),int(layout['height'])],'format':'PNG'}
    finally:temp.unlink(missing_ok=True)

def solid_page_background(width,height,paint):
    if not paint:return Image.new('RGB',(width,height),'white')
    # Resolve two flat colors on a 1px pixel, then allocate only the final page.
    pixel=Image.new('RGBA',(1,1),'white')
    for key in ('base','top'):
        color=paint.get(key,[0,0,0,0])
        if len(color)!=4 or any(not isinstance(v,int) or not 0<=v<=255 for v in color):raise ValueError('CSS_COLOR_INVALID')
        if color[3]:pixel.alpha_composite(Image.new('RGBA',(1,1),tuple(color)))
    return Image.new('RGB',(width,height),pixel.getpixel((0,0))[:3])

def is_verified_page(record):
    if not record or record.get('capture_mode')!='event_images':
        return False
    count=len(record.get('images') or [])
    if record.get('page_kind')=='dom_layers':
        layout=record.get('layout') or {}
        return (record.get('dom_layers') is True and record.get('expected_images')==count
                and len(layout.get('items') or [])==count
                and (layout.get('paint') or {}).get('mode')=='native_css'
                and bool(record.get('page')))
    if record.get('page_kind')=='single':
        return count==1 and record.get('single_image_only') is True
    return (record.get('page_kind')=='image_only_multi' and record.get('image_only') is True
            and count>1 and record.get('expected_images')==count
            and len((record.get('layout') or {}).get('items') or [])==count)

def valid_record(cache, record):
    page = record.get('page')
    if record.get('capture_mode') in ('native_render_fallback', 'cdp_rendered_fallback', 'partial_original_fallback', 'modern_screenshot_fallback', 'blank_fallback'):
        return bool(page) and Path(page.get('file', '')).name == page.get('file') and valid_page(cache / page['file'], page)
    records = record.get('images', [])
    if record.get('page_kind')=='dom_layers':
        if not (page and Path(page.get('file','')).name==page.get('file') and valid_page(cache/page['file'],page)):
            return False
        if not records:return record.get('expected_images')==0
    return bool(records) and all(
        Path(r.get('file', '')).name == r.get('file') and valid_page(cache / r['file'], r)
        for r in records)

# Installed once per document. It observes every viewer page while the load
# producer keeps advancing; no page owns a blocking 30-second promise.
ASYNC_COLLECTOR_INSTALL_JS = RENDER_HOOK_JS
ASYNC_DISPATCH_PAGE_JS = r"""({number,documentId}) => {
  if (!new RegExp('^/(?:document|read)/'+documentId+'(?:/|$)').test(location.pathname)) throw Error('DOCUMENT_REDIRECT');
  const manager=window.docManager, hook=window.__hitelRenderHook;
  if(!manager||!hook)throw Error('RENDER_HOOK_UNAVAILABLE');
  hook.activate(number);
  const current=Number(manager.currentPageNum?.()||number);
  manager.gotoPage(number,{direction:number>=current?1:-1});
  return {number};
}"""
ASYNC_DRAIN_COLLECTOR_JS = r"""() => {
  const hook=window.__hitelRenderHook;if(!hook)throw Error('RENDER_HOOK_UNAVAILABLE');
  return {events:hook.queue.splice(0),dropped:0};
}"""
ASYNC_STOP_COLLECTOR_JS = r"""() => {window.__hitelRenderHook?.cleanup();return true;}"""
RENDER_WAIT_JS = r"""({number,ms}) => {
  const hook=window.__hitelRenderHook;if(!hook)throw Error('RENDER_HOOK_UNAVAILABLE');
  return hook.waitFor(number,ms);
}"""

PAGE_DIAGNOSTIC_JS = """number => {
  const manager=window.docManager,outer=document.getElementById('outer_page_'+number),model=manager?.pages?.[number];
  if(!outer)return {number,container:false,stored:window.__hitelPageDiagnostics?.[number]||null};
  const root=outer.querySelector('.newpage'),images=root?[...root.querySelectorAll('img')]:[],rect=outer.getBoundingClientRect(),style=getComputedStyle(outer),cls=e=>String(e?.className||'');
  return {number,container:true,current:Number(manager?.currentPageNum?.()||manager?.firstVisiblePage?.pageNum||0),newpage:!!root,
    images:images.length,images_with_orig:images.filter(i=>!!i.getAttribute('orig')).length,images_with_src:images.filter(i=>!!(i.currentSrc||i.getAttribute('src'))).length,
    complete_images:images.filter(i=>i.complete).length,text_layers:root?.querySelectorAll('.text_layer').length||0,text_nodes:root?.querySelectorAll('.text_layer span,.text_layer div').length||0,
    image_layers:root?.querySelectorAll('.image_layer').length||0,between_ad_before:cls(outer.previousElementSibling).includes('between_page_portal_root'),between_ad_after:cls(outer.nextElementSibling).includes('between_page_portal_root'),
    outer_visible:rect.width>0&&rect.height>0&&style.display!=='none'&&style.visibility!=='hidden',outer_width:Math.round(rect.width),outer_height:Math.round(rect.height),
    model_loading:!!model?.currentlyLoading,stored:window.__hitelPageDiagnostics?.[number]||null};
}"""

class TabSafetyError(RuntimeError):
    pass

class TerminalDashboard:
    def __init__(self,slots=3):
        self.slots=slots;self.targets=[];self.rows={};self.rendered=False
        self.last_render=0
        self.enabled=sys.stdout.isatty()
        if self.enabled and os.name=='nt':
            try:
                import ctypes
                handle=ctypes.windll.kernel32.GetStdHandle(-11);mode=ctypes.c_uint()
                if ctypes.windll.kernel32.GetConsoleMode(handle,ctypes.byref(mode)):
                    ctypes.windll.kernel32.SetConsoleMode(handle,mode.value|4)
            except Exception:pass
    def update(self,stage,document_id,data):
        if not self.enabled:return
        if stage=='TAB_ASSIGNED':
            target=data.get('target_id','')
            if target not in self.targets and len(self.targets)<self.slots:self.targets.append(target)
            self.rows[target]={'document_id':document_id,'name':document_id,'page':0,'total':0,'status':'열기'}
        row=next((r for r in self.rows.values() if r['document_id']==document_id),None)
        if row:
            if stage=='DOCUMENT_NAME':row.update(name=data.get('file') or document_id,status='준비')
            elif stage=='VIEWER_READY':row.update(total=int(data.get('total',0)),status='수신')
            elif stage in ('PAGE_REUSED','PAGE_SAVED'):
                row.update(page=int(data.get('page',0)),total=int(data.get('total',0)),
                           status='이어받기' if stage=='PAGE_REUSED' else '수신')
            elif stage=='ASYNC_PROGRESS':
                row.update(page=int(data.get('processed',0)),total=int(data.get('document_total',0)),status='비동기 탐색')
            elif stage=='PAGE_DEFERRED':
                row.update(page=max(row['page'],int(data.get('page',0))),total=int(data.get('total',row['total'])),status='보정 대기')
            elif stage=='IMAGE_RETRY':row['status']='재시도'
            elif stage=='IMAGE_FAILED':row['status']='이미지 실패'
            elif stage=='PRIMARY_PASS_DONE':row['status']='미완성 보정'
            elif stage=='PAGE_FALLBACK_START':row['status']='페이지 보정'
            elif stage=='PAGE_FALLBACK_BLANK':row['status']='흰 페이지 대체'
            elif stage=='PDF_BUILD':row['status']='PDF 생성'
            elif stage=='PDF_SAVED':row.update(page=row['total'],status='완료')
            elif stage=='DOCUMENT_END':
                statuses={'pdf_saved_on_pc':'완료','pdf_saved_with_warnings':'완료(일부 보정)',
                          'document_deleted':'삭제 문서','viewer_failed':'실패'}
                row['status']=statuses.get(data.get('status'),data.get('status') or '종료')
        urgent=stage in ('TAB_BUDGET','TAB_ASSIGNED','DOCUMENT_NAME','VIEWER_READY','IMAGE_RETRY',
                         'IMAGE_FAILED','PRIMARY_PASS_DONE','PAGE_FALLBACK_START','PAGE_FALLBACK_BLANK',
                         'PDF_SAVED','DOCUMENT_END','TAB_RESET_FAILED')
        if urgent or (stage in ('PAGE_REUSED','PAGE_SAVED','ASYNC_PROGRESS','PAGE_DEFERRED') and time.monotonic()-self.last_render>=.5):
            self.render()
    def render(self):
        lines=['현재 작업 중인 문서']
        for index in range(self.slots):
            row=self.rows.get(self.targets[index]) if index<len(self.targets) else None
            if not row:
                lines.append(f'{index+1} [--------------------] 대기 중')
                continue
            page=row['page'];total=row['total'];fraction=min(1,page/total) if total else 0
            filled=int(fraction*20);bar='#'*filled+'-'*(20-filled)
            lines.append(f"{index+1} [{bar}] {fraction:6.1%} {page:>4}/{total:<4} | {row['name']} | {row['status']}")
        width=120
        try:width=os.get_terminal_size().columns
        except OSError:pass
        if self.rendered:sys.stdout.write(f'\x1b[{len(lines)}A')
        for line in lines:sys.stdout.write('\r\x1b[2K'+line[:max(20,width-1)]+'\n')
        sys.stdout.flush();self.rendered=True;self.last_render=time.monotonic()

class StageLog:
    def __init__(self, work):
        self.path=Path(work)/'viewer-events.jsonl'
        self.path.parent.mkdir(parents=True,exist_ok=True)
        self.run_id=uuid.uuid4().hex[:12]
        self.source_sha=digest(Path(__file__))
        self.dashboard=TerminalDashboard(3)
        self.started=time.monotonic();self.sequence=0
        self.file=self.path.open('a',encoding='utf-8',buffering=1)
    def emit(self, stage, document_id='', **data):
        self.dashboard.update(stage,document_id,data)
        self.sequence+=1
        record={'utc':datetime.now(timezone.utc).isoformat(timespec='milliseconds'),
                'pid':os.getpid(),'run_id':self.run_id,'version':VERSION,
                'source_sha256':self.source_sha,'sequence':self.sequence,
                'run_elapsed_ms':round((time.monotonic()-self.started)*1000),
                'stage':stage,'document_id':document_id,**data}
        self.file.write(json.dumps(record,ensure_ascii=False)+'\n')
    def close(self):
        if not self.file.closed:self.file.flush();self.file.close()

class SingleInstance:
    """OS-owned advisory lock; survives stale files but releases on process exit."""
    def __init__(self, work):self.path=Path(work)/'viewer-run.lock';self.file=None
    def __enter__(self):
        self.path.parent.mkdir(parents=True,exist_ok=True)
        self.file=self.path.open('a+b');self.file.seek(0);self.file.write(b' ');self.file.flush();self.file.seek(0)
        try:
            if os.name=='nt':
                import msvcrt
                msvcrt.locking(self.file.fileno(),msvcrt.LK_NBLCK,1)
            else:
                import fcntl
                fcntl.flock(self.file.fileno(),fcntl.LOCK_EX|fcntl.LOCK_NB)
        except OSError:
            self.file.close();self.file=None
            raise RuntimeError('ALREADY_RUNNING: 기존 저장 프로그램이 실행 중입니다.') from None
        return self
    def __exit__(self,*args):
        if self.file:self.file.close();self.file=None

async def bounded(awaitable, seconds, stage):
    try:return await asyncio.wait_for(awaitable,seconds)
    except TimeoutError:raise TimeoutError(stage+'_TIMEOUT') from None

class TabPool:
    """Keeps exactly three owned work tabs and reassigns each one immediately."""
    def __init__(self,context,work,log,limit=3):
        self.context=context;self.work=Path(work);self.log=log;self.limit=limit
        self.registry=self.work/'viewer-tabs.json';self.pages={};self.queue=asyncio.Queue();self.fatal=None;self.popup_tasks=set()
    async def target_id(self,page):
        session=await bounded(self.context.new_cdp_session(page),5,'TAB_SESSION')
        try:return (await bounded(session.send('Target.getTargetInfo'),5,'TAB_ID'))['targetInfo']['targetId']
        finally:
            with contextlib.suppress(Exception):await bounded(session.detach(),2,'TAB_DETACH')
    def persist(self):
        atomic_json(self.registry,{'tabs':[{'target_id':i,'document_id':r['doc']} for i,r in self.pages.items()]})
    async def force_close(self,page,target):
        try:await bounded(page.close(),5,'TAB_CLOSE')
        except Exception:
            session=await bounded(self.context.browser.new_browser_cdp_session(),3,'BROWSER_SESSION')
            try:await bounded(session.send('Target.closeTarget',{'targetId':target}),3,'TARGET_CLOSE')
            finally:
                with contextlib.suppress(Exception):await bounded(session.detach(),2,'TAB_DETACH')
        if not page.is_closed():raise TabSafetyError('TAB_CLOSE_UNCONFIRMED: 새 작업을 시작하지 않습니다.')
    def popup(self,page):
        async def close_popup():
            try:
                target=await self.target_id(page)
                await self.force_close(page,target)
                self.log.emit('POPUP_CLOSED',target_id=target)
            except Exception as exc:
                self.fatal='POPUP_CLOSE_FAILED'
                self.log.emit('POPUP_CLOSE_FAILED',error=type(exc).__name__)
        task=asyncio.create_task(close_popup());self.popup_tasks.add(task)
        task.add_done_callback(self.popup_tasks.discard)
    async def open_worker(self):
        page=await bounded(self.context.new_page(),10,'TAB_OPEN')
        try:tid=await self.target_id(page)
        except BaseException:
            await bounded(page.close(),5,'UNREGISTERED_TAB_CLOSE');raise
        page.on('popup',self.popup)
        self.pages[tid]={'page':page,'doc':''};self.persist()
        return tid,page
    async def replace_worker(self,tid,doc):
        self.pages.pop(tid,None);self.persist()
        new_tid,new_page=await self.open_worker()
        self.log.emit('TAB_REPLACED',doc,old_target=tid,new_target=new_tid)
        return new_tid,new_page
    async def start(self):
        # Recover only target IDs registered by this saver, and only if the user
        # has not navigated them to another document/site.
        old=[]
        if self.registry.exists():
            try:old=json.loads(self.registry.read_text(encoding='utf-8')).get('tabs',[])
            except (ValueError,OSError):pass
        old_by_id={r['target_id']:r.get('document_id','') for r in old}
        for page in (list(self.context.pages) if old_by_id else []):
            # Existing CDP pages can disappear while Chrome finishes attaching.
            # Inspect only when there are owned tabs to recover; never fail the
            # whole run merely because an unrelated existing page disappeared.
            if page.is_closed():continue
            try:tid=await self.target_id(page)
            except Exception as exc:
                if page.is_closed() or 'no object with guid page@' in str(exc):
                    self.log.emit('EXISTING_TAB_UNAVAILABLE')
                    continue
                raise
            if tid in old_by_id:
                doc=old_by_id[tid];path=urlparse(page.url).path
                if page.url=='about:blank' or (doc and re.match(r'^/(?:document|read)/'+re.escape(doc)+r'(?:/|$)',path) and urlparse(page.url).hostname in ('scribd.com','www.scribd.com')):
                    await self.force_close(page,tid);self.log.emit('STALE_TAB_CLOSED',doc,target_id=tid)
        existing=len(self.context.pages);capacity=self.limit
        self.log.emit('TAB_BUDGET',existing_tabs=existing,worker_tabs=capacity,total_tabs_after=existing+capacity)
        try:
            for _ in range(capacity):
                tid,page=await self.open_worker();self.queue.put_nowait((tid,page))
        except BaseException:
            await self.close();raise
        return len(self.pages)
    @contextlib.asynccontextmanager
    async def lease(self,doc):
        if self.fatal:raise TabSafetyError(self.fatal)
        tid,page=await self.queue.get()
        if page.is_closed():
            tid,page=await self.replace_worker(tid,doc)
        try:
            self.pages[tid]['doc']=doc;self.persist();self.log.emit('TAB_ASSIGNED',doc,target_id=tid)
            yield page
        finally:
            if page.is_closed():
                try:tid,page=await self.replace_worker(tid,doc)
                except Exception as exc:
                    self.log.emit('TAB_REPLACE_FAILED',doc,error=type(exc).__name__)
                    if not any(not row['page'].is_closed() for row in self.pages.values()):
                        # Mark the pool unusable for the next document, but let
                        # the current document finish its already-finalized PDF.
                        self.fatal='TAB_REPLACE_FAILED'
                    page=None
            if page is not None:self.queue.put_nowait((tid,page))
    async def close(self):
        failures=[]
        if self.popup_tasks:
            try:await bounded(asyncio.gather(*self.popup_tasks,return_exceptions=True),10,'POPUP_CLEANUP')
            except Exception:failures.append('POPUP_CLEANUP_TIMEOUT')
        for tid,row in list(self.pages.items()):
            try:
                if not row['page'].is_closed():await self.force_close(row['page'],tid)
                del self.pages[tid]
            except Exception as exc:failures.append(type(exc).__name__)
        self.persist()
        if failures:raise TabSafetyError('TAB_CLEANUP_FAILED: '+','.join(failures))

async def run_child(job, directory, timeout):
    """Bound expensive decoding/PDF work in a killable process, not a thread."""
    token=uuid.uuid4().hex
    spec=Path(directory)/('job-'+token+'.json');out=Path(directory)/('result-'+token+'.json')
    atomic_json(spec,{**job,'result':str(out)})
    proc=None
    try:
        proc=await asyncio.create_subprocess_exec(sys.executable,str(Path(__file__).resolve()),'--job',str(spec),
                     stdout=asyncio.subprocess.DEVNULL,stderr=asyncio.subprocess.DEVNULL)
        await bounded(proc.wait(),timeout,'CHILD_'+job['kind'].upper())
        if proc.returncode or not out.exists():raise RuntimeError('CHILD_FAILED: '+job['kind'])
        result=json.loads(out.read_text(encoding='utf-8'))
        if 'error' in result:raise RuntimeError(result['error'])
        return result
    finally:
        if proc and proc.returncode is None:
            proc.kill()
            with contextlib.suppress(Exception):await bounded(proc.wait(),5,'CHILD_KILL')
        spec.unlink(missing_ok=True);out.unlink(missing_ok=True)

class EventEngine:
    def __init__(self,context,work,limit=3):
        self.context=context;self.work=Path(work);self.log=StageLog(work);self.pool=TabPool(context,work,self.log,limit)
        self.images=asyncio.Semaphore(8);self.pdf=asyncio.Semaphore(1)
        self.active_capture_diagnostics={}
        self.processes=ProcessPoolExecutor(max_workers=2,mp_context=multiprocessing.get_context('spawn'),
                                           max_tasks_per_child=100)
        self.client=httpx.AsyncClient(timeout=httpx.Timeout(15,connect=10),follow_redirects=True,
                                     limits=httpx.Limits(max_connections=8,max_keepalive_connections=8))
    async def start(self):
        self.log.emit('ENGINE_START',image_slots=8,pdf_slots=1,tab_limit=self.pool.limit,async_pipeline=True,capture_disabled=True)
        slots=await self.pool.start();self.log.emit('ENGINE_READY',work_tabs=slots);return slots
    async def close(self):
        try:
            await self.pool.close()
        finally:
            try:await bounded(self.client.aclose(),5,'HTTP_CLOSE')
            finally:
                self.processes.shutdown(wait=True,cancel_futures=True)
                self.log.emit('ENGINE_CLOSED');self.log.close()
    async def cpu_job(self,job,timeout):
        future=asyncio.get_running_loop().run_in_executor(self.processes,child_job,job)
        return await bounded(future,timeout,'CPU_'+job['kind'].upper())
    async def image(self,page,url,cache,number,index,doc):
        if urlparse(url).scheme not in ('http','https'):raise ValueError('INVALID_IMAGE_URL')
        path=cache/f'{number:06d}_{index:03d}.source';temp=path.with_suffix('.source.part')
        # Cookies remain in memory, scoped to their browser-provided domains.
        # Thousands of discovered URLs may enqueue at once. Bound CDP cookie
        # queries as well as HTTP transfers so Chrome is not flooded.
        async with self.images:
            cookies=await bounded(self.context.cookies([url]),5,'IMAGE_COOKIES')
        self.log.emit('IMAGE_COOKIE_CONTEXT',doc,page=number,image=index,cookies=len(cookies))
        for c in cookies:
            self.client.cookies.set(c['name'],c['value'],domain=c['domain'],path=c['path'])
        for attempt in range(1,4):
            attempt_started=time.monotonic()
            try:
                async with asyncio.timeout(60):
                    async with self.images:
                        self.log.emit('IMAGE_REQUEST',doc,page=number,image=index,attempt=attempt)
                        async with self.client.stream('GET',url,headers={'Referer':page.url}) as response:
                            self.log.emit('IMAGE_HTTP_STATUS',doc,page=number,image=index,attempt=attempt,status=response.status_code)
                            if response.status_code in (401,403):raise PermissionError('IMAGE_ACCESS_DENIED')
                            if response.status_code!=200:raise RuntimeError('IMAGE_HTTP_'+str(response.status_code))
                            size=0
                            with temp.open('wb') as f:
                                async for chunk in response.aiter_bytes(65536):
                                    f.write(chunk);size+=len(chunk)
                            if not size:raise ValueError('EMPTY_IMAGE')
                        os.replace(temp,path)
                        self.log.emit('IMAGE_RECEIVED',doc,page=number,image=index,bytes=size,attempt=attempt,
                                      elapsed_ms=round((time.monotonic()-attempt_started)*1000))
                        decode_started=time.monotonic();self.log.emit('IMAGE_DECODE_START',doc,page=number,image=index)
                        record=await self.cpu_job({'kind':'image','source':str(path),'dest':str(cache/f'{number:06d}_{index:03d}.img')},45)
                        self.log.emit('IMAGE_DECODE_END',doc,page=number,image=index,
                                      elapsed_ms=round((time.monotonic()-decode_started)*1000),
                                      bytes=record.get('bytes'),pixels=record.get('pixels'),format=record.get('format'))
                        record.update(viewer_page=number,image_index=index)
                        return record
            except (asyncio.CancelledError,PermissionError):raise
            except Exception as exc:
                self.log.emit('IMAGE_RETRY' if attempt<3 else 'IMAGE_FAILED',doc,page=number,image=index,
                              attempt=attempt,error=type(exc).__name__,
                              elapsed_ms=round((time.monotonic()-attempt_started)*1000))
                if attempt==3:raise RuntimeError(f'IMAGE_FAILED page={number} image={index} reason={type(exc).__name__}') from None
                await asyncio.sleep(attempt)  # only bounded failed-request backoff
            finally:temp.unlink(missing_ok=True)
    async def async_event_pass(self,page,cache,doc,total,valid,state,checkpoint):
        """Dispatch all missing viewer pages while one collector drains events."""
        pending=[number for number in range(1,total+1) if number not in valid]
        snapshots={}
        observed={}
        downloads={}
        next_index={}
        incomplete={}
        captures={}
        attempted=set()
        cdp=None
        active_captures=self.active_capture_diagnostics
        def report_for(number):
            def report(stage, **data):
                self.log.emit(stage,doc,page=number,tab_instance=id(page),
                              active_capture_count=len(active_captures),
                              active_captures=[dict(x) for x in active_captures.values()],**data)
            return report
        page_records={number:state['pages'][str(number)] for number in valid}
        if not pending:
            self.log.emit('PRIMARY_PASS_DONE',doc,total=total,complete=len(page_records),incomplete=0,
                          incomplete_pages=[],dropped_events=0)
            return page_records,incomplete
        try:
            await bounded(page.evaluate(ASYNC_COLLECTOR_INSTALL_JS,{'documentId':doc}),5,'ASYNC_COLLECTOR_INSTALL')
        except Exception as exc:
            self.log.emit('RENDER_HOOK_INSTALL_FAILED',doc,error=type(exc).__name__,detail=str(exc)[:200])
            raise RuntimeError('RENDER_HOOK_INSTALL_FAILED') from exc
        last_event=time.monotonic()
        dropped=0
        collector_alive=True

        async def drain():
            nonlocal last_event,dropped
            batch=await bounded(page.evaluate(ASYNC_DRAIN_COLLECTOR_JS),5,'ASYNC_COLLECTOR_DRAIN')
            events=batch.get('events') or []
            dropped=max(dropped,int(batch.get('dropped') or 0))
            if events:last_event=time.monotonic()
            for snapshot in events:
                number=int(snapshot.get('number') or 0)
                if number not in pending:continue
                if snapshot.get('event') in ('HOOK_ERROR','PAGE_LOAD_FAILED'):
                    self.log.emit(snapshot['event'],doc,page=number,reason=snapshot.get('reason'))
                    if snapshot.get('event')=='PAGE_LOAD_FAILED':incomplete[number]='VIEWER_PAGE_LOAD_FAILED'
                    continue
                if snapshot.get('root') and incomplete.get(number)=='VIEWER_PAGE_LOAD_FAILED':incomplete.pop(number,None)
                if snapshot.get('event')=='RENDER_CLASSIFIED':
                    self.log.emit('RENDER_CLASSIFIED',doc,page=number,origin=snapshot.get('origin'),kind=snapshot.get('kind'),images=snapshot.get('image_elements'),text_chars=snapshot.get('text_chars'),
                                  classification_reason=snapshot.get('classification_reason'),single_image_only=snapshot.get('single_image_only'),graphics=snapshot.get('graphics'),image_layout=snapshot.get('items'),paint_mode=(snapshot.get('paint') or {}).get('mode'),page_background=(snapshot.get('paint') or {}).get('base'),root_background=(snapshot.get('paint') or {}).get('top'),paint_flags=(snapshot.get('paint') or {}).get('flags'),paint_reason=(snapshot.get('paint') or {}).get('reason'))
                evidence=observed.setdefault(number,{'root_seen':False,'expected_images':0,'text_nodes':0,
                                                     'text_chars':0,'visible_text':0,'graphics':False})
                evidence['root_seen']=evidence['root_seen'] or bool(snapshot.get('root'))
                evidence['expected_images']=max(evidence['expected_images'],int(snapshot.get('image_elements') or 0))
                evidence['text_nodes']=max(evidence['text_nodes'],int(snapshot.get('text_nodes') or 0))
                evidence['text_chars']=max(evidence['text_chars'],int(snapshot.get('text_chars') or 0))
                evidence['visible_text']=max(evidence['visible_text'],int(snapshot.get('visible_text') or 0))
                evidence['graphics']=evidence['graphics'] or bool(snapshot.get('graphics'))
                def quality(value):
                    return (1 if value.get('root') else 0,
                            int(value.get('image_elements') or 0),
                            1 if value.get('all_sources_ready') else 0,
                            sum(1 for source in value.get('sources',[]) if source))
                # Virtualized viewers can remove an older DOM page after its
                # URLs were captured. Never let that downgrade good evidence.
                if quality(snapshot)>=quality(snapshots.get(number,{})):
                    snapshots[number]=snapshot
                for url in dict.fromkeys(source for source in snapshot.get('sources',[]) if source):
                    key=(number,url)
                    if key in downloads:continue
                    index=next_index.get(number,0)+1;next_index[number]=index
                    downloads[key]=asyncio.create_task(self.image(page,url,cache,number,index,doc))
            return len(events)

        async def capture_if_live(number, probe):
            # Control experiment: preserve the same per-page readiness event,
            # but issue ZERO capture commands and immediately return.
            if number in attempted or page.is_closed() or probe.get('mode')!='capture':return
            attempted.add(number)
            self.log.emit('PAGE_RENDER_READY',doc,page=number,quality=probe.get('quality'),
                          ready_images=probe.get('ready_images'),image_pending=probe.get('image_pending'),
                          font_loaded=probe.get('font_loaded'),font_pending=probe.get('font_pending'))
            self.log.emit('PAGE_CAPTURE_SKIPPED',doc,page=number,total=total,
                          reason='NO_CAPTURE_CONTROL',revision=probe.get('revision'),
                          quality=probe.get('quality'),elapsed_ms=0)

        try:
            self.log.emit('ASYNC_PASS_START',doc,total=total,cached=len(valid),dispatch=len(pending))
            unvisited=set()
            for dispatched,number in enumerate(pending,1):
                try:
                    with diagnostic_step(report_for(number),'page_dispatch'):
                        await bounded(page.evaluate(ASYNC_DISPATCH_PAGE_JS,{'number':number,'documentId':doc}),4,'ASYNC_DISPATCH')
                except Exception as exc:
                    unvisited.add(number)
                    self.log.emit('PAGE_DISPATCH_FAILED',doc,page=number,error=type(exc).__name__,detail=str(exc)[:160])
                    if page.is_closed():raise RuntimeError('VIEWER_CLOSED') from exc
                    continue
                # Events from the shared native renderer hook, no document-wide DOM scans.
                try:
                    with diagnostic_step(report_for(number),'event_drain_before') as info:
                        info['events']=await drain()
                except Exception as exc:self.log.emit('HOOK_DRAIN_FAILED',doc,page=number,error=type(exc).__name__,detail=str(exc)[:160])
                try:
                    with diagnostic_step(report_for(number),'render_event_wait',render_deadline_ms=RENDER_DEADLINE_MS) as info:
                        probe=await bounded(page.evaluate(RENDER_WAIT_JS,{'number':number,'ms':RENDER_DEADLINE_MS}),
                                            RENDER_DEADLINE_MS/1000+2,'RENDER_EVENT_WAIT')
                        info.update({k:probe.get(k) for k in ('mode','reason','quality','revision','ready_images','image_pending','image_failed','font_pending','font_failed','font_loaded')})
                    self.log.emit('PAGE_RENDER_PROBE',doc,page=number,mode=probe.get('mode'),reason=probe.get('reason'))
                    await capture_if_live(number,probe)
                except Exception as exc:
                    self.log.emit('PAGE_RENDER_WAIT_FAILED',doc,page=number,error=type(exc).__name__,detail=str(exc)[:160])
                try:
                    with diagnostic_step(report_for(number),'event_drain_after') as info:
                        info['events']=await drain()
                except Exception as exc:self.log.emit('HOOK_DRAIN_FAILED',doc,page=number,error=type(exc).__name__,detail=str(exc)[:160])
                if dispatched%10==0 or dispatched==len(pending):
                    self.log.emit('ASYNC_PROGRESS',doc,page=dispatched,total=len(pending),processed=min(total,len(valid)+dispatched),
                                  document_total=total,discovered=len(snapshots),event_pages=len(snapshots),downloads=len(downloads))
            self.log.emit('ASYNC_DISPATCH_DONE',doc,total=total,dispatched=len(pending)-len(unvisited),downloads=len(downloads),collector_alive=True)
            # Final drain is mandatory; lost event transport is not proof of empty pages.
            await drain()

            keys=list(downloads)
            values=await asyncio.gather(*(downloads[key] for key in keys),return_exceptions=True)
            downloaded=dict(zip(keys,values))

            saved_since_checkpoint=0
            for number in pending:
                snapshot=snapshots.get(number)
                evidence=observed.get(number,{'root_seen':False,'expected_images':0,'text_nodes':0,
                                              'text_chars':0,'visible_text':0,'graphics':False})
                expected_images=int(evidence['expected_images'])
                sources=(snapshot or {}).get('sources') or []
                url_ready=sum(1 for source in sources if source)
                text_content=bool(evidence.get('visible_text',0))
                extra_dom_content=bool(evidence.get('text_chars') or evidence.get('graphics') or text_content)
                multi_image_only=bool(snapshot and snapshot.get('kind')=='elements'
                                      and expected_images>1 and not extra_dom_content)
                single_image_only=bool(snapshot and snapshot.get('kind')=='single'
                                       and snapshot.get('single_image_only') is True
                                       and expected_images==1 and not extra_dom_content)
                paint=(snapshot or {}).get('paint') or {}
                dom_layers=bool(snapshot and extra_dom_content and not evidence.get('graphics')
                                and paint.get('mode')=='native_css' and paint.get('markup'))
                if number in incomplete:
                    reason=incomplete[number]
                elif not snapshot or not evidence['root_seen']:
                    reason='PAGE_DOM_MISSING'
                elif extra_dom_content and not dom_layers:
                    reason=paint.get('reason') or 'NON_SINGLE_PAGE_EXCLUDED'
                elif not (single_image_only or multi_image_only or dom_layers):
                    reason='NOT_VERIFIED_IMAGE_ONLY' if expected_images else 'NO_CURRENT_CONTENT'
                elif expected_images==0 and not dom_layers:
                    reason='NO_CURRENT_CONTENT'
                elif int(snapshot.get('image_elements') or 0)!=expected_images or len(sources)!=expected_images:
                    reason='IMAGE_COUNT_INCOMPLETE'
                elif expected_images and (not snapshot.get('all_sources_ready') or url_ready<expected_images):
                    reason='IMAGE_URLS_INCOMPLETE'
                else:
                    failures=[downloaded.get((number,url)) for url in dict.fromkeys(sources)
                              if isinstance(downloaded.get((number,url)),BaseException) or downloaded.get((number,url)) is None]
                    if failures:
                        reason='IMAGE_DOWNLOAD_INCOMPLETE'
                    else:
                        layout={}
                        try:
                            records=[downloaded[(number,url)] for url in sources]
                            layout={'width':snapshot.get('width'),'height':snapshot.get('height'),'items':snapshot.get('items') or [],'paint':snapshot.get('paint')}
                            if len(layout['items'])!=expected_images:
                                raise ValueError('PAGE_LAYOUT_MISMATCH')
                            if multi_image_only:
                                self.log.emit('IMAGE_ONLY_MULTI_READY',doc,page=number,
                                              expected_images=expected_images,received_images=len(records),
                                              unique_sources=len(set(sources)))
                            record={'images':records,'layout':layout,'capture_mode':'event_images',
                                    'page_kind':'dom_layers' if dom_layers else 'image_only_multi' if multi_image_only else 'single',
                                    'single_image_only':single_image_only,'image_only':not dom_layers,'dom_layers':dom_layers,
                                    'expected_images':expected_images}
                            compose_started=time.monotonic();self.log.emit('PAGE_COMPOSE_START',doc,page=number,images=len(records))
                            paint=layout.get('paint') or {}
                            paint_mode=paint.get('mode','solid')
                            self.log.emit('PAGE_CSS_PAINT_START',doc,page=number,mode=paint_mode,background=paint.get('base'),root_background=paint.get('top'),flags=paint.get('flags'),font_count=len(paint.get('fonts') or []),dom_layers=dom_layers)
                            if paint_mode=='native_css':
                                args=await asyncio.to_thread(css_payload,cache,records,layout)
                                payload=await bounded(page.evaluate(CSS_PAINT_JS,args),8,'CSS_PAGE_RENDER')
                                page_record=await asyncio.to_thread(save_css_page,cache,number,payload,layout)
                            elif paint_mode=='solid':
                                page_record=await self.cpu_job({'kind':'page','cache':str(cache),'number':number,
                                                                'images':records,'layout':layout,'force_layout':True},60)
                            else:raise ValueError('CSS_PAINT_UNSUPPORTED')
                            self.log.emit('PAGE_CSS_PAINT_END',doc,page=number,mode=paint_mode)
                            record['page']=page_record
                            state['pages'][str(number)]=record;page_records[number]=record
                            self.log.emit('PAGE_COMPOSE_END',doc,page=number,
                                          elapsed_ms=round((time.monotonic()-compose_started)*1000),
                                          bytes=page_record.get('bytes'),pixels=page_record.get('pixels'),format=page_record.get('format'))
                            self.log.emit('PAGE_SAVED',doc,page=number,total=total,images=len(records))
                            self.log.emit('PAGE_ASSESSMENT',doc,page=number,total=total,decision='dom_layers_complete' if dom_layers else 'image_only_multi_complete' if multi_image_only else 'event_images_complete',
                                          expected_images=expected_images,url_ready=url_ready,received_images=len(records),
                                          text_nodes=evidence['text_nodes'],text_chars=evidence['text_chars'],
                                          visible_text=evidence.get('visible_text',0),graphics=evidence['graphics'])
                            saved_since_checkpoint+=1
                            if saved_since_checkpoint>=20:
                                atomic_json(checkpoint,state,durable=False);saved_since_checkpoint=0
                            continue
                        except Exception as exc:
                            reason='PAGE_COMPOSE_'+type(exc).__name__
                            if (layout.get('paint') or {}).get('mode')=='native_css':
                                self.log.emit('PAGE_CSS_PAINT_FAILED',doc,page=number,error=type(exc).__name__,detail=str(exc)[:160])
                # No capture or partial-original composition of text/graphics pages.
                # Successfully downloaded fragments of a mixed page are not PDF pages.
                incomplete[number]=reason
                state['pages'].pop(str(number),None)
                received_images=sum(1 for url in sources
                                    if url and not isinstance(downloaded.get((number,url)),BaseException)
                                    and downloaded.get((number,url)) is not None)
                self.log.emit('PAGE_ASSESSMENT',doc,page=number,total=total,decision='excluded_from_dom_layer_pdf',
                              expected_images=expected_images,url_ready=url_ready,received_images=received_images,
                              text_nodes=evidence['text_nodes'],text_chars=evidence['text_chars'],
                              graphics=evidence['graphics'],reason=reason)
                self.log.emit('PAGE_DEFERRED',doc,page=number,total=total,error=reason)
            atomic_json(checkpoint,state,durable=False)
            missing_unvisited=unvisited-set(page_records)
            if missing_unvisited:
                self.log.emit('UNVISITED_PAGES',doc,pages=sorted(missing_unvisited))
                self.log.emit('NO_CAPTURE_UNVISITED_OMITTED',doc,pages=sorted(missing_unvisited))
            self.log.emit('PRIMARY_PASS_DONE',doc,total=total,complete=len(page_records),incomplete=len(incomplete),
                          incomplete_pages=sorted(incomplete),dropped_events=dropped)
            return page_records,incomplete
        finally:
            with contextlib.suppress(Exception):
                await bounded(page.evaluate(ASYNC_STOP_COLLECTOR_JS),3,'ASYNC_COLLECTOR_STOP')
            # Ensure task exceptions are always retrieved during cancellation.
            remaining=[task for task in downloads.values() if not task.done()]
            for task in remaining:task.cancel()
            if downloads:await asyncio.gather(*downloads.values(),return_exceptions=True)
            if cdp is not None:
                with contextlib.suppress(Exception):await bounded(cdp.detach(),2,'CAPTURE_DETACH')
    async def save(self,item,destination,timeout=30):
        doc=str(item['document_id']);cache=self.work/'viewer-pages-dom-layer-test-v4'/doc;cache.mkdir(parents=True,exist_ok=True)
        checkpoint=cache/'pages.json'
        state=None
        result={'document_id':doc,'source':'native_renderer_hook_no_capture_control','status':'viewer_started','captured_pages':0,
                'expected_pages':0,'pdf_signature_valid':False,'download_saved_on_pc':False,
                'run_id':self.log.run_id,'pid':os.getpid(),'engine_version':VERSION}
        self.log.emit('DOCUMENT_START',doc)
        try:
            # Large documents must not be discarded merely because their full
            # first event pass lasts longer than the old 30-minute cap.
            async with asyncio.timeout(21600):
                async with self.pool.lease(doc) as page:
                    navigate_started=time.monotonic();self.log.emit('NAVIGATE_START',doc)
                    await bounded(page.goto(item['original_url'],wait_until='domcontentloaded',timeout=30000),35,'NAVIGATE')
                    self.log.emit('NAVIGATE_END',doc,elapsed_ms=round((time.monotonic()-navigate_started)*1000))
                    metadata_started=time.monotonic();self.log.emit('METADATA_WAIT_START',doc)
                    meta=await bounded(page.evaluate(METADATA_WAIT_JS,int(timeout*1000)),timeout+2,'METADATA')
                    self.log.emit('METADATA_WAIT_END',doc,elapsed_ms=round((time.monotonic()-metadata_started)*1000),
                                  expected=int(meta.get('expected') or 0),manifest_ids=len(meta.get('ids') or []),deleted=bool(meta.get('deleted')))
                    if meta.get('deleted'):raise DocumentDeletedError('DOCUMENT_DELETED: visible deletion notice')
                    if meta.get('id') and meta['id']!=doc:raise ValueError('DOCUMENT_ID_MISMATCH')
                    if not re.match(r'^/(?:document|read)/'+re.escape(doc)+r'(?:/|$)',urlparse(page.url).path):raise ValueError('DOCUMENT_REDIRECT')
                    self.client.headers['User-Agent']=await bounded(page.evaluate('navigator.userAgent'),5,'USER_AGENT')
                    total=int(meta['expected']);result['expected_pages']=total
                    try:name=output_filename(item)
                    except ValueError:name=output_filename({**item,'original_url':meta['canonical']})
                    target=Path(destination)/name;result['local_file_name']=name
                    self.log.emit('DOCUMENT_NAME',doc,file=name)
                    if target.exists():raise FileExistsError('OUTPUT_EXISTS')
                    identity={'schema':SCHEMA,'document_id':doc,'expected':total,'title':meta['title'],
                              'render_mode':'async_finalize_then_navigate_capture_v1'}
                    state={'identity':identity,'pages':{}}
                    if checkpoint.exists():
                        old=json.loads(checkpoint.read_text(encoding='utf-8'))
                        if old.get('identity')==identity:state=old
                    atomic_json(checkpoint,state)
                    self.log.emit('CACHE_CHECK',doc,total=total)
                    cache_started=time.monotonic()
                    checked=await self.cpu_job({'kind':'cache','cache':str(cache),'state':str(checkpoint)},60)
                    valid={number for number in checked['valid']
                           if is_verified_page(state['pages'].get(str(number),{}))};paths=[]
                    page_records={}
                    incomplete={}
                    contiguous=0
                    while contiguous+1 in valid:contiguous+=1
                    self.log.emit('CACHE_CHECKED',doc,total=total,valid=len(valid),contiguous=contiguous,
                                  elapsed_ms=round((time.monotonic()-cache_started)*1000))
                    self.log.emit('VIEWER_READY',doc,total=total,reused=len(valid))
                    for number in sorted(valid):
                        self.log.emit('PAGE_REUSED',doc,page=number,total=total)
                    page_records,incomplete=await self.async_event_pass(page,cache,doc,total,valid,state,checkpoint)
                    result['captured_pages']=len(page_records)
                    result['current_page']=total

                    # Diagnostic PDF contains only available original images.
                    # Keep original page numbers in the JSON sidecar.
                    fallback_pages=[]
                    source_pages=[]
                    multi_image_pages=[]
                    dom_layer_pages=[]
                    omitted_pages=[]
                    for number in range(1,total+1):
                        record=page_records.get(number)
                        page_record=record.get('page') if record else None
                        if not is_verified_page(record) or not page_record or not valid_page(cache/page_record.get('file',''),page_record):
                            omitted_pages.append(number)
                            self.log.emit('PAGE_OMITTED',doc,page=number,total=total,reason=incomplete.get(number,'NO_VALID_ORIGINAL_PAGE'))
                            continue
                        source_pages.append(number)
                        if record.get('page_kind')=='image_only_multi':multi_image_pages.append(number)
                        if record.get('page_kind')=='dom_layers':dom_layer_pages.append(number)
                        paths.append(str(cache/page_record['file']))
                    result['captured_pages']=len(paths)
                    result['current_page']=total
                    result['fallback_pages']=fallback_pages
                    result['blank_pages']=[]
                    result['source_pages']=source_pages
                    result['omitted_pages']=omitted_pages
                    result['capture_disabled']=True
                    self.log.emit('NO_CAPTURE_PAGE_SUMMARY',doc,total=total,original_image_pages=len(paths),
                                  partial_original_pages=len(fallback_pages),omitted_pages=omitted_pages)
                    atomic_json(checkpoint,state,durable=False)
                    try:
                        deleted=await bounded(page.evaluate(DELETION_JS),5,'DELETION_CHECK')
                    except Exception as exc:
                        # The PDF can still be completed from finalized page
                        # files even if Chrome closes after the page pass.
                        deleted=False
                        self.log.emit('DELETION_CHECK_FAILED',doc,error=type(exc).__name__)
                    if deleted:raise DocumentDeletedError('DOCUMENT_DELETED: visible deletion notice')
                # Release the tab before PDF assembly.
                if not paths:
                    result.update(status='test_no_image_only_pages',pdf_pages=0,expected_pdf_pages=0)
                    atomic_json(target.with_suffix('.pages.json'),{'document_id':doc,'capture_disabled':True,
                                'single_image_only':False,'image_only':False,'size_filter_disabled':True,'expected_pages':total,'pdf_pages':0,
                                'source_pages':[],'partial_original_pages':[],'multi_image_pages':[],'dom_layer_pages':[],'omitted_pages':omitted_pages})
                    self.log.emit('NO_IMAGE_ONLY_PDF',doc,total=total,omitted_pages=omitted_pages)
                    self.log.emit('DOCUMENT_END',doc,status=result['status'],page=total,error=None)
                    return result
                result['expected_pdf_pages']=len(paths)
                pdf_wait_started=time.monotonic();self.log.emit('PDF_SLOT_WAIT',doc,images=len(paths))
                async with asyncio.timeout(240):
                    async with self.pdf:
                        self.log.emit('PDF_SLOT_ACQUIRED',doc,wait_ms=round((time.monotonic()-pdf_wait_started)*1000))
                        pdf_started=time.monotonic();self.log.emit('PDF_BUILD',doc,images=len(paths))
                        built=await self.cpu_job({'kind':'pdf','paths':paths,'target':str(target),'strict_no_blank':True},180)
                        self.log.emit('PDF_BUILD_END',doc,elapsed_ms=round((time.monotonic()-pdf_started)*1000),
                                      pages=built.get('pages'),bytes=built.get('bytes'))
                warning_pages=sorted(set(result.get('fallback_pages',[])+result.get('blank_pages',[])+result.get('omitted_pages',[])+[source_pages[i-1] for i in built.get('blanked_pages',[])]))
                result.update(status='pdf_saved_with_warnings' if warning_pages else 'pdf_saved_on_pc',
                              pdf_pages=built['pages'],file_size_bytes=built['bytes'],
                              pdf_signature_valid=True,download_saved_on_pc=True,
                              warning_pages=warning_pages,
                              steps=['async_event_image_pass_completed','capture_disabled','pdf_verified'])
                state['pdf']={'name':name,**built};atomic_json(checkpoint,state)
                atomic_json(target.with_suffix('.pages.json'),{'document_id':doc,'capture_disabled':True,'single_image_only':False,'image_only':False,'size_filter_disabled':True,
                            'expected_pages':total,'pdf_pages':built['pages'],'source_pages':source_pages,
                            'partial_original_pages':fallback_pages,'multi_image_pages':multi_image_pages,'dom_layer_pages':dom_layer_pages,'omitted_pages':omitted_pages,
                            'pdf_builder_blanked_indices':built.get('blanked_pages',[])})
                self.log.emit('PDF_SAVED',doc,pages=built['pages'],bytes=built['bytes'],file=name)
        except TabSafetyError:raise
        except DocumentDeletedError as exc:result.update(status='document_deleted',error=str(exc))
        except asyncio.CancelledError:
            if state is not None:atomic_json(checkpoint,state,durable=False)
            self.log.emit('DOCUMENT_CANCELLED',doc,page=result.get('current_page'));raise
        except Exception as exc:
            if state is not None:atomic_json(checkpoint,state,durable=False)
            # Do not log signed resource URLs/cookies from HTTP exceptions.
            message=str(exc)[:350] if not isinstance(exc,httpx.HTTPError) else type(exc).__name__
            result.update(status='viewer_failed',error=type(exc).__name__+': '+message)
        self.log.emit('DOCUMENT_END',doc,status=result['status'],page=result.get('current_page'),error=result.get('error'))
        return result

def child_job(job):
    kind=job['kind']
    if kind=='cache':
        state=json.loads(Path(job['state']).read_text(encoding='utf-8'));cache=Path(job['cache'])
        return {'valid':[int(n) for n,r in state['pages'].items() if valid_record(cache,r)]}
    if kind=='image':
        source=Path(job['source']);dest=Path(job['dest']);temp=dest.with_name(dest.name+'.part')
        try:
            with Image.open(source) as image:
                fmt=image.format;pixels=list(image.size);frames=getattr(image,'n_frames',1);image.verify()
            if frames!=1:raise ValueError('MULTIFRAME_IMAGE')
            if fmt in ('JPEG','PNG'):
                import shutil
                try:os.link(source,temp)
                except OSError:shutil.copyfile(source,temp)
            else:
                with Image.open(source) as image:image.convert('RGBA' if 'A' in image.getbands() else 'RGB').save(temp,format='PNG')
            os.replace(temp,dest)
            return {'file':dest.name,'bytes':dest.stat().st_size,'sha256':digest(dest),'pixels':pixels,'format':fmt,
                    'original_file':source.name,'original_bytes':source.stat().st_size,'original_sha256':digest(source),'source':'event_http_stream'}
        finally:temp.unlink(missing_ok=True)
    if kind=='page':
        import shutil
        cache=Path(job['cache']);number=int(job['number']);records=job['images']
        dest=cache/f'{number:06d}.page';temp=dest.with_name(dest.name+'.part')
        if not records:raise ValueError('PAGE_IMAGES_EMPTY')
        try:
            if len(records)==1 and not job.get('force_layout'):
                source=cache/records[0]['file']
                try:os.link(source,temp)
                except OSError:shutil.copyfile(source,temp)
                fmt=records[0]['format'];pixels=records[0]['pixels']
            else:
                layout=job.get('layout') or {};items=layout.get('items') or []
                if len(items)!=len(records):raise ValueError('PAGE_LAYOUT_MISMATCH')
                width=int(layout.get('width') or max(i['left']+i['width'] for i in items))
                height=int(layout.get('height') or max(i['top']+i['height'] for i in items))
                if width<=0 or height<=0 or width*height>100_000_000:raise ValueError('PAGE_LAYOUT_INVALID')
                canvas=solid_page_background(width,height,layout.get('paint'))
                for record,item in zip(records,items):
                    with Image.open(cache/record['file']) as opened:
                        image=opened.convert('RGBA')
                    target=(max(1,int(item['width'])),max(1,int(item['height'])))
                    if image.size!=target:image=image.resize(target,Image.Resampling.LANCZOS)
                    clip=item.get('clip')
                    if clip:
                        top,right,bottom,left=clip
                        top=0 if top is None else max(0,int(top));left=0 if left is None else max(0,int(left))
                        right=image.width if right is None else min(image.width,int(right))
                        bottom=image.height if bottom is None else min(image.height,int(bottom))
                    else:top,left,right,bottom=0,0,image.width,image.height
                    if right<=left or bottom<=top:continue
                    image=image.crop((left,top,right,bottom))
                    x=int(item['left'])+left;y=int(item['top'])+top
                    canvas.paste(image,(x,y),image)
                canvas.save(temp,format='JPEG',quality=95,subsampling=0)
                fmt='JPEG';pixels=[width,height]
            os.replace(temp,dest)
            return {'file':dest.name,'bytes':dest.stat().st_size,'sha256':digest(dest),'pixels':pixels,'format':fmt}
        finally:temp.unlink(missing_ok=True)
    if kind=='pdf':
        import io
        import img2pdf
        from pypdf import PdfReader, PdfWriter
        target=Path(job['target']);temp=target.with_name(target.name+'.part');paths=job['paths']
        if target.exists() or not paths:raise ValueError('OUTPUT_EXISTS_OR_EMPTY')
        try:
            writer=PdfWriter();buffers=[];blanked=[]
            layout=img2pdf.get_fixed_dpi_layout_fun((96,96))
            for index,path in enumerate(paths,1):
                try:
                    payload=img2pdf.convert(path,layout_fun=layout)
                    source=io.BytesIO(payload);reader=PdfReader(source)
                    if len(reader.pages)!=1:raise ValueError('SOURCE_PDF_PAGE_COUNT')
                except Exception:
                    if job.get('strict_no_blank'):raise
                    # A malformed/extreme page must not discard the document.
                    image=Image.new('RGB',(902,1275),'white');png=io.BytesIO();image.save(png,format='PNG')
                    source=io.BytesIO(img2pdf.convert(png.getvalue(),layout_fun=layout));reader=PdfReader(source)
                    blanked.append(index)
                buffers.append(source)
                writer.add_page(reader.pages[0])
            with temp.open('wb') as f:
                writer.write(f);f.flush();os.fsync(f.fileno())
            with temp.open('rb') as f:
                if f.read(5)!=b'%PDF-':raise ValueError('INVALID_PDF')
                f.seek(0);reader=PdfReader(f)
                if len(reader.pages)!=len(paths):raise ValueError('PDF_PAGE_COUNT_MISMATCH')
                # Validate dictionaries; do not decode every embedded image again.
                for page in reader.pages:
                    if float(page.mediabox.width)<=0 or float(page.mediabox.height)<=0:raise ValueError('INVALID_PDF_PAGE')
            # Atomic no-clobber publication on NTFS/POSIX: unlike replace(),
            # link fails if a second actor created the final name meanwhile.
            if os.name=='nt':os.rename(temp,target)
            else:os.link(temp,target)
            return {'pages':len(paths),'bytes':target.stat().st_size,'blanked_pages':blanked}
        finally:temp.unlink(missing_ok=True)
    raise ValueError('UNKNOWN_CHILD_JOB')

def run_interruptible(main):
    try:asyncio.run(main())
    except KeyboardInterrupt:print('STOPPED: 작업을 중지하였습니다. 저장된 페이지 캐시는 유지됩니다.',flush=True)

if __name__=='__main__' and len(sys.argv)==3 and sys.argv[1]=='--job':
    job=json.loads(Path(sys.argv[2]).read_text(encoding='utf-8'))
    try:value=child_job(job)
    except Exception as exc:value={'error':type(exc).__name__+': '+str(exc)[:200]}
    atomic_json(Path(job['result']),value)
