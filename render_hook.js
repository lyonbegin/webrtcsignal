({documentId}) => {
  if (!new RegExp('^/(?:document|read)/'+documentId+'(?:/|$)').test(location.pathname)) throw Error('DOCUMENT_REDIRECT');
  const manager=window.docManager;
  if (!manager) throw Error('VIEWER_MANAGER_UNAVAILABLE');
  if (window.__hitelRenderHook?.manager===manager) return {installed:false,reused:true};
  const first=Object.values(manager.pages).find(p=>p?.containerElem);
  if (!first) throw Error('PAGE_MODEL_UNAVAILABLE');
  const proto=Object.getPrototypeOf(first);
  if(typeof proto._renderLoadedPage!=='function'||typeof proto.display!=='function')throw Error('RENDER_HOOK_UNAVAILABLE');
  const rendering=new WeakSet();
  const state={manager,records:new Map(),queue:[],active:0,waiter:null,restores:[],stopped:false,serial:0};
  const emit=(s,event,extra={})=>{state.queue.push({...s.snapshot,event,...extra});};
  const source=img=>{
    try {const raw=img.getAttribute('orig')&&typeof manager.subImageSrc==='function'
       ?manager.subImageSrc(img.getAttribute('orig')):img.currentSrc||img.getAttribute('src');
       return raw?new URL(raw,document.baseURI).href:null;} catch(_){return null;}
  };
  // Collect original paint information once per DOM revision, not per image load.
  const paintCanvas=document.createElement('canvas');paintCanvas.width=paintCanvas.height=1;
  const paintCtx=paintCanvas.getContext('2d',{willReadFrequently:true});
  const colorCache=new Map();
  const rgba=value=>{
    if(colorCache.has(value))return colorCache.get(value);
    paintCtx.clearRect(0,0,1,1);paintCtx.fillStyle='transparent';paintCtx.fillStyle=value||'transparent';
    paintCtx.fillRect(0,0,1,1);const result=[...paintCtx.getImageData(0,0,1,1).data];colorCache.set(value,result);return result;
  };
  const pagePaint=(root,model,images,width,height,hasText=false)=>{
    const rootStyle=getComputedStyle(root),outerStyle=getComputedStyle(model.containerElem);
    const base=rgba(outerStyle.backgroundColor), top=rgba(rootStyle.backgroundColor);
    const elements=[root,...root.querySelectorAll('*')].filter(e=>!e.closest('script,style,noscript'));
    const styles=new Map(elements.map(e=>[e,e===root?rootStyle:getComputedStyle(e)]));
    const isUrl=value=>/url\s*\(/i.test(value||'');
    // Inline gradients are CSS paint, while external background resources are
    // still separately classified as graphics, never silently downloaded.
    const external=elements.some(e=>isUrl(styles.get(e).backgroundImage));
    const nonzero=value=>parseFloat(value||'0')!==0;
    const decorated=(e,c)=> {
      if(e!==root&&rgba(c.backgroundColor)[3])return true;
      const drawsBorder=['Top','Right','Bottom','Left'].some(side=>nonzero(c['border'+side+'Width']));
      // Empty bookkeeping containers with no paint have no visual effect.
      if(e!==root&&e.tagName!=='IMG'&&!e.querySelector('img')&&!drawsBorder&&
         c.backgroundImage==='none'&&c.boxShadow==='none'&&c.outlineStyle==='none')return false;
      return c.backgroundImage!=='none'||c.boxShadow!=='none'||c.filter!=='none'||
        c.clipPath!=='none'||c.maskImage!=='none'||Number(c.opacity)!==1||
        c.mixBlendMode!=='normal'||
        ['Top','Right','Bottom','Left'].some(side=>nonzero(c['border'+side+'Width']))||
        nonzero(c.borderRadius)||nonzero(c.outlineWidth)&&c.outlineStyle!=='none'||
        (e!==root&&c.transform!=='none')||
        (e!==root&&c.overflow!=='visible')||
        (e!==root&&c.display==='none')||
        (e!==root&&e.tagName!=='IMG'&&(e.offsetLeft||e.offsetTop))||
        (e!==root&&c.visibility!==rootStyle.visibility)||
        (e.tagName==='IMG'&&(c.objectFit!=='fill'||c.objectPosition!=='50% 50%'))
    };
    const pseudo=(e,k)=>{const c=getComputedStyle(e,k);return c.content!=='none'&&c.content!=='normal'?c:null;};
    const pseudos=new Map();
    for(const e of elements){
      const before=pseudo(e,'::before'),after=pseudo(e,'::after');
      if(before||after)pseudos.set(e,[before,after]);
    }
    // A common image-layer ancestor with a z-index does not change the order
    // of sibling image fragments; different image stacking paths do.
    const zpaths=images.map(i=>{const a=[];for(let e=i;e&&e!==root;e=e.parentElement){
      const c=styles.get(e);if(c&&c.zIndex!=='auto')a.unshift(c.zIndex);
    }return a.join('/');});
    const decoratedCount=hasText?0:elements.filter(e=>decorated(e,styles.get(e))).length;
    const flags=[];
    if(hasText)flags.push('dom_text_layer');
    if(external)flags.push('external_background');
    if(pseudos.size)flags.push('pseudo_elements');
    if(new Set(zpaths).size>1)flags.push('stacking_order');
    if(decoratedCount)flags.push('paint_or_geometry');
    if(!flags.length)return {mode:'solid',base,top,external:false,flags};
    if(external)return {mode:'unsupported',reason:'CSS_EXTERNAL_BACKGROUND',base,top,external:true,flags};
    const NS='http://www.w3.org/1999/xhtml';
    // The cloned markup is detached, contains no scripts or external resources.
    // Copy CSS properties that control box layout, paint and stacking.
    const props=['display','position','box-sizing','width','height','min-width','min-height','max-width','max-height',
      'left','top','right','bottom','margin','padding','border','border-top','border-right','border-bottom','border-left',
      'border-radius','border-image','outline','outline-offset','background','background-color','background-image',
      'background-size','background-position','background-repeat','background-origin','background-clip','box-shadow',
      'opacity','z-index','overflow','overflow-x','overflow-y','clip','clip-path','transform','transform-origin','filter',
      'mix-blend-mode','isolation','mask-image','mask-size','mask-position','mask-repeat','mask-clip','mask-origin','object-fit','object-position',
      'float','clear','vertical-align','line-height','font-size','font-family','font-weight','font-style','font-stretch',
      'font-variant','font-feature-settings','font-kerning','font-variation-settings','font-optical-sizing',
      'white-space','color','text-align','direction','letter-spacing','word-spacing','text-shadow','text-decoration',
      'text-transform','text-indent','text-rendering','writing-mode','unicode-bidi','-webkit-text-stroke','-webkit-text-fill-color',
      'flex','flex-direction','flex-wrap','align-items','align-self','justify-content','order','gap','grid-template-columns',
      'grid-template-rows','grid-column','grid-row','grid-auto-flow','visibility','content'];
    let unsupported=false,unsupportedTag=false,serial=0;const rules=[];
    // The native WOFF renderer declares the exact font files per page.
    // A detached SVG must have those bytes embedded; document.fonts alone
    // is not inherited by the isolated SVG image.
    const originalFonts=manager._fontLoader?.fonts||[];
    const fontIds=new Set((model.fonts||[]).map(String));
    const fontMap=new Map();
    for(const e of elements){
      for(const cls of e.classList||[]){
        const match=/^ff(\d+)$/.exec(cls);
        if(match)fontIds.add(match[1]);
      }
    }
    if(hasText){
      for(const id of fontIds){
        const f=originalFonts[Number(id)];
        if(!f?.family||!f.url||!manager.options?.hasWoffFonts)
          return {mode:'unsupported',reason:'ORIGINAL_FONT_SOURCE_UNAVAILABLE',base,top,external:false,flags};
        fontMap.set(f.family,{family:f.family,url:new URL(f.url,document.baseURI).href,
                            weight:String(f.weight||'normal'),style:String(f.style||'normal')});
      }
    }
    const styleClasses=new Map();
    const copyCss=(target,c)=>{
      for(const key of props){const value=c.getPropertyValue(key);if(!value)continue;
        if(isUrl(value)){unsupported=true;continue;}target.style.setProperty(key,value);}
    };
    // Keep the actual tag and nesting: in particular SPAN must not become DIV.
    const safeTags=new Set(['div','span','img','br','p','a','b','strong','i','em','u','s','sub','sup','small','big','section','article','table','tbody','thead','tr','td','th','ul','ol','li']);
    const clone=e=>{
      const tag=e.tagName.toLowerCase();
      if(!safeTags.has(tag))unsupportedTag=true;
      const out=document.createElementNS(NS,safeTags.has(tag)?tag:'div');
      const c=styles.get(e);copyCss(out,c);
      // The original _loadFonts() removes its own display:none hider after
      // loading the font. Only its known font wrappers are restored here,
      // and only after the exact font bytes are embedded by the renderer.
      if(hasText&&tag==='div'&&c.display==='none'&&[...e.classList].some(k=>fontMap.has(k)))out.style.display='unset';
      if(rootStyle.visibility==='hidden'&&c.visibility==='hidden')out.style.visibility='visible';
      if(e===root){Object.assign(out.style,{width:width+'px',height:height+'px',minWidth:'0',minHeight:'0',
        maxWidth:'none',maxHeight:'none',left:'0',top:'0',right:'auto',bottom:'auto',position:'relative',
        transform:'none',margin:'0',visibility:'visible'});}
      if(tag==='img'){out.setAttribute('data-hitel-image-index',String(images.indexOf(e)));}
      // CSS classes created exclusively for this snapshot; no live DOM mutation.
      if(hasText&&out.style.cssText){
        const css=out.style.cssText;let cls=styleClasses.get(css);
        if(!cls){cls='hitel_style_'+(styleClasses.size+1);styleClasses.set(css,cls);rules.push('.'+cls+'{'+css+'}');}
        out.setAttribute('class',cls);out.removeAttribute('style');
      }
      const ps=pseudos.get(e);
      if(ps){const id='hitel_paint_'+(++serial);out.setAttribute('id',id);
        for(let i=0;i<2;i++){if(!ps[i])continue;const dummy=document.createElementNS(NS,'div');copyCss(dummy,ps[i]);
          rules.push('#'+id+(i?'::after':'::before')+'{'+dummy.style.cssText+'}');}}
      for(const ch of e.childNodes){if(ch.nodeType===1&&styles.has(ch))out.appendChild(clone(ch));
        else if(ch.nodeType===3)out.appendChild(document.createTextNode(ch.nodeValue||''));}
      return out;
    };
    const wrapper=document.createElementNS(NS,'div');
    wrapper.style.cssText='position:relative;overflow:hidden;width:'+width+'px;height:'+height+'px;background-color:'+outerStyle.backgroundColor;
    wrapper.appendChild(clone(root));
    if(rules.length){const style=document.createElementNS(NS,'style');style.textContent=rules.join('\n');wrapper.prepend(style);}
    if(unsupportedTag)return {mode:'unsupported',reason:'CSS_UNSUPPORTED_TAG',base,top,external:false,flags};
    if(unsupported)return {mode:'unsupported',reason:'CSS_EXTERNAL_RESOURCE',base,top,external:true,flags};
    return {mode:'native_css',base,top,external:false,flags,fonts:[...fontMap.values()],markup:new XMLSerializer().serializeToString(wrapper)};
  };
  const classify=(model,origin)=>{
    const root=model.innerPageElem;
    if(!root||root.nodeType!==1||!root.isConnected||!model.containerElem?.contains(root))return null;
    const n=Number(model.pageNum);let s=state.records.get(n);
    if(s?.root===root)return s;
    const images=[...(root.matches('img')?[root]:[]),...root.querySelectorAll('img')];
    // Structural text, NOT innerText: the renderer hides fonts until loaded.
    const walker=document.createTreeWalker(root,NodeFilter.SHOW_TEXT);
    let chars=0;
    for(let t=walker.nextNode();t;t=walker.nextNode()){
      if(!t.parentElement?.closest('script,style,noscript'))chars+=(t.nodeValue||'').trim().length;
    }
    const width=model.origWidth||root.offsetWidth,height=model.origHeight||root.offsetHeight;
    const paint=(images.length||chars)&&!root.querySelector('svg,canvas,video,object,embed')
      ?pagePaint(root,model,images,width,height,!!chars):null;
    const graphics=!!root.querySelector('svg,canvas,video,object,embed')||!!paint?.external||
      (!paint&&[root,...root.querySelectorAll('[style]')].some(e=>/url\(|gradient\(/i.test(e.style.backgroundImage||e.style.background||'')));
    // Comparison test: content structure only. Never use dimensions/coverage to classify.
    const singleImageOnly=images.length===1&&!chars&&!graphics;
    const kind=singleImageOnly?'single':images.length||chars||graphics?'elements':'empty';
    const classification_reason=kind==='single'?'ONE_IMAGE_ONLY':chars?'HAS_TEXT':graphics?'HAS_GRAPHICS':kind==='empty'?'NO_CONTENT':'IMAGE_COUNT_NOT_ONE';
    const items=images.map(img=>{
      const clip=(img.style.clip||'').match(/rect\(([^,]+),\s*([^,]+),\s*([^,]+),\s*([^\)]+)\)/);
      const num=x=>x==='auto'?null:Number.parseFloat(x);
      return {left:img.offsetLeft,top:img.offsetTop,width:img.offsetWidth||parseFloat(img.style.width)||0,
        height:img.offsetHeight||parseFloat(img.style.height)||0,clip:clip?clip.slice(1).map(num):null};
    });
    const sources=images.map(source);
    s={root,model,images,kind,revision:++state.serial,started:false,scheduled:false,decoded:new WeakMap(),
       snapshot:{number:n,root:true,width,height,kind,revision:state.serial,image_elements:images.length,
       sources,items,paint,all_sources_ready:sources.every(Boolean),text_chars:chars,text_nodes:0,
       visible_text:chars,graphics,single_image_only:singleImageOnly,classification_reason,failed:false}};
    state.records.set(n,s);emit(s,'RENDER_CLASSIFIED',{origin});return s;
  };
  const fontStatus=s=>{
    const ids=s.model.fonts||[],f=manager._fontLoader?.fonts||{};
    if(!ids.length)return {pending:0,failed:0,loaded:0};
    const faces=[...document.fonts];let pending=0,failed=0,loaded=0;
    for(const id of ids){
      const name=f[id]?.family;
      const relevant=faces.filter(x=>String(x.family).replace(/^["']|["']$/g,'')===name);
      if(relevant.some(x=>x.status==='loaded'))loaded++;
      else if(relevant.some(x=>x.status==='error'))failed++;
      else pending++;
    }return {pending,failed,loaded};
  };
  const imageStatus=s=>{
    let ready=0,failed=0,pending=0;
    for(const i of s.images){
      const result=s.decoded.get(i);
      if(result==='ready')ready++;
      else if(result==='failed')failed++;
      else if(i.complete&&i.naturalWidth>0&&i.naturalHeight>0){
        if(!result){
          s.decoded.set(i,'pending');
          if(typeof i.decode==='function')i.decode().then(()=>{s.decoded.set(i,'ready');refresh(s);},()=>{s.decoded.set(i,'failed');refresh(s);});
          else{s.decoded.set(i,'ready');ready++;continue;}
        }
        pending++;
      }else if(i.complete&&(i.currentSrc||i.getAttribute('src'))){s.decoded.set(i,'failed');failed++;}
      else pending++;
    }return {ready,failed,pending};
  };
  const bounds=s=>{
    if(!s.root.isConnected||s.model.innerPageElem!==s.root||s.model.containerElem.classList.contains('not_visible'))return null;
    const r=s.root.getBoundingClientRect(),style=getComputedStyle(s.root);
    if(r.width<4||r.height<4||r.bottom<=0||r.top>=innerHeight||r.right<=0||r.left>=innerWidth||
       style.display==='none'||style.visibility!=='visible')return null;
    return {x:r.left+scrollX,y:r.top+scrollY,width:r.width,height:r.height};
  };
  const result=(s,deadline=false)=>{
    if(s.kind==='single'){
      const urls=s.images.map(source);const changed=JSON.stringify(urls)!==JSON.stringify(s.snapshot.sources);s.snapshot.sources=urls;s.snapshot.all_sources_ready=urls.every(Boolean);if(changed)emit(s,'IMAGE_SOURCE_READY');
      if(urls.every(Boolean))return {mode:'normal',number:s.snapshot.number,revision:s.revision};
      return deadline?{mode:'empty',reason:'SINGLE_IMAGE_URL_MISSING'}:null;
    }
    if(s.kind==='empty')return {mode:'empty',reason:'NO_CURRENT_CONTENT'};
    if(s.kind==='elements'&&s.snapshot.paint?.mode==='native_css'&&s.snapshot.text_chars){
      const urls=s.images.map(source),changed=JSON.stringify(urls)!==JSON.stringify(s.snapshot.sources);
      s.snapshot.sources=urls;s.snapshot.all_sources_ready=urls.every(Boolean);
      if(changed)emit(s,'IMAGE_SOURCE_READY');
      if(urls.every(Boolean))return {mode:'normal',number:s.snapshot.number,revision:s.revision,dom_layers:true};
      return deadline?{mode:'empty',reason:'DOM_IMAGE_URL_MISSING'}:null;
    }
    const rect=bounds(s),im=imageStatus(s),font=fontStatus(s);
    if(!rect)return deadline?{mode:'empty',reason:'PAGE_NOT_VISIBLE'}:null;
    const visibleText=(s.root.innerText||'').trim().length;
    const drawable=s.images.filter(i=>i.complete&&i.naturalWidth>0&&i.naturalHeight>0).length;
    if(!deadline&&(im.pending||font.pending))return null;
    if(!visibleText&&!im.ready&&!drawable&&!s.snapshot.graphics)return deadline?{mode:'empty',reason:'NO_RENDERED_CONTENT'}:null;
    return {mode:'capture',number:s.snapshot.number,revision:s.revision,rect,layout:{width:s.snapshot.width,height:s.snapshot.height},
      image_elements:s.images.length,ready_images:im.ready,visible_text:visibleText,graphics:s.snapshot.graphics,
      font_loaded:font.loaded,font_failed:font.failed,font_pending:font.pending,image_failed:im.failed,image_pending:im.pending,
      quality:im.failed||im.pending||font.failed||font.pending?'partial':'complete'};
  };
  function resolveWait(value){
    const w=state.waiter;if(!w)return;
    state.waiter=null;clearTimeout(w.timer);w.resolve(value);
  }
  function refresh(s){
    if(state.stopped||state.records.get(s.snapshot.number)!==s||state.active!==s.snapshot.number)return;
    if(s.kind==='elements'&&!s.started&&bounds(s)){
      s.started=true;
      // Invoke the original viewer's own image loader, never rewrite orig/src.
      try{manager.loadImages?.(s.root)}catch(_){}
    }
    const x=result(s);
    if(!x||!state.waiter||state.waiter.number!==s.snapshot.number)return;
    if(x.mode!=='capture'){resolveWait(x);return;}
    if(s.scheduled)return;s.scheduled=true;
    requestAnimationFrame(()=>requestAnimationFrame(()=>{
      s.scheduled=false;
      if(state.active!==s.snapshot.number||state.records.get(s.snapshot.number)!==s)return;
      const v=result(s);if(v&&state.waiter?.number===s.snapshot.number)resolveWait(v);
    }));
  }
  const register=(model,event)=>{
    try{const s=classify(model,event);if(s){refresh(s);}}catch(err){state.queue.push({number:Number(model?.pageNum)||0,event:'HOOK_ERROR',reason:String(err).slice(0,160)});}
  };
  function wrap(obj,key,after){
    const own=Object.prototype.hasOwnProperty.call(obj,key),original=obj[key];
    if(typeof original!=='function')return false;
    const wrapped=function(...args){const value=Reflect.apply(original,this,args);try{after(this,value,args)}catch(_){}return value;};
    obj[key]=wrapped;state.restores.push(()=>{if(obj[key]===wrapped){if(own)obj[key]=original;else delete obj[key];}});return true;
  }
  // One shared prototype hook: no injection per PDF page.
  const originalRender=proto._renderLoadedPage;
  const renderWrapped=function(...args){
    rendering.add(this);
    let value;
    try{value=Reflect.apply(originalRender,this,args)}finally{rendering.delete(this)}
    register(this,'renderLoaded');return value;
  };
  proto._renderLoadedPage=renderWrapped;
  state.restores.push(()=>{if(proto._renderLoadedPage===renderWrapped)proto._renderLoadedPage=originalRender;});
  wrap(proto,'display',model=>{if(!rendering.has(model))register(model,'display')});
  if(manager._fontLoader)wrap(manager._fontLoader,'_loadFonts',(_,value)=>{
    const callback=()=>{const s=state.records.get(state.active);if(s)refresh(s);};
    if(value&&typeof value.then==='function')value.then(callback,callback);else callback();
  });
  const imageEvent=e=>{
    const outer=e.target?.closest?.('.outer_page[id^="outer_page_"]');
    if(!outer||e.target.tagName!=='IMG')return;
    const n=Number(outer.id.slice(11)),s=state.records.get(n);
    if(!s||!s.images.includes(e.target))return;
    if(e.type==='error')s.decoded.set(e.target,'failed');else s.decoded.delete(e.target);
    if(s.images.length){const urls=s.images.map(source);if(JSON.stringify(urls)!==JSON.stringify(s.snapshot.sources)){s.snapshot.sources=urls;s.snapshot.all_sources_ready=urls.every(Boolean);emit(s,'IMAGE_EVENT');}}
    refresh(s);
  };
  document.addEventListener('load',imageEvent,true);document.addEventListener('error',imageEvent,true);
  const fontEvent=()=>{const s=state.records.get(state.active);if(s)refresh(s);};
  document.fonts.addEventListener('loadingdone',fontEvent);document.fonts.addEventListener('loadingerror',fontEvent);
  const failed=e=>{const n=Number(e?.pageNum);if(n)state.queue.push({number:n,event:'PAGE_LOAD_FAILED',reason:e.reason||'unknown',failed:true});};
  try{manager.addEvent('pageLoadFailed',failed)}catch(_){}
  state.activate=n=>{state.active=n;const s=state.records.get(n);if(s)refresh(s)};
  state.waitFor=(n,ms)=>new Promise(resolve=>{
    if(state.waiter)resolveWait({mode:'empty',reason:'SUPERSEDED'});
    state.waiter={number:n,resolve,timer:setTimeout(()=>{
      const s=state.records.get(n);resolveWait(s?result(s,true)||{mode:'empty',reason:'NO_RENDER_RESULT'}:{mode:'empty',reason:'PAGE_DOM_MISSING'});
    },ms)};
    const s=state.records.get(n);if(s)refresh(s);
  });
  state.captureInfo=(n,rev)=>{
    const s=state.records.get(n);
    if(!s||s.revision!==rev||state.active!==n)return null;
    return result(s,true);
  };
  state.cleanup=()=>{
    state.stopped=true;resolveWait({mode:'empty',reason:'STOPPED'});
    state.restores.reverse().forEach(f=>f());
    document.removeEventListener('load',imageEvent,true);document.removeEventListener('error',imageEvent,true);
    document.fonts.removeEventListener('loadingdone',fontEvent);document.fonts.removeEventListener('loadingerror',fontEvent);
    try{manager.removeEvent('pageLoadFailed',failed)}catch(_){}
    if(window.__hitelRenderHook===state)delete window.__hitelRenderHook;
  };
  window.__hitelRenderHook=state;
  // Register only already-loaded models once, including the initial HTML pages.
  for(const model of Object.values(manager.pages))if(model?.innerPageElem)register(model,'initial');
  return {installed:true,registered:state.records.size};
}
