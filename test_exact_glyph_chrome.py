import asyncio,base64,io,shutil
from pathlib import Path
from fontTools.fontBuilder import FontBuilder
from fontTools.pens.ttGlyphPen import TTGlyphPen
from PIL import Image,ImageChops
from playwright.async_api import async_playwright
from scribd_viewer_pdf import CSS_PAINT_JS
from http.server import BaseHTTPRequestHandler,ThreadingHTTPServer
import threading
# A purpose-built glyph whose output is a geometric black square, not a fallback "A".
fb=FontBuilder(1000,isTTF=True)
fb.setupGlyphOrder(['.notdef','special'])
fb.setupCharacterMap({65:'special'})
def glyph(square):
 p=TTGlyphPen(None)
 if square:
  p.moveTo((0,0));p.lineTo((800,0));p.lineTo((800,800));p.lineTo((0,800));p.closePath()
 return p.glyph()
fb.setupGlyf({'.notdef':glyph(False),'special':glyph(True)})
fb.setupHorizontalMetrics({'.notdef':(1000,0),'special':(1000,0)})
fb.setupHorizontalHeader(ascent=1000,descent=0)
fb.setupNameTable({'familyName':'ExactGlyph','styleName':'Regular','uniqueFontIdentifier':'ExactGlyph','fullName':'ExactGlyph','psName':'ExactGlyph'})
fb.setupOS2(sTypoAscender=1000,sTypoDescender=0,usWinAscent=1000,usWinDescent=0)
fb.setupPost()
fb.font.flavor='woff2';buf=io.BytesIO();fb.font.save(buf)
font='data:font/woff2;base64,'+base64.b64encode(buf.getvalue()).decode()
class H(BaseHTTPRequestHandler):
 def do_GET(self):
  data=buf.getvalue() if self.path=='/font.woff2' else b'<html><body></body></html>'
  self.send_response(200);self.send_header('Content-Type','font/woff2' if self.path=='/font.woff2' else 'text/html');self.end_headers();self.wfile.write(data)
 def log_message(self,*args):pass
server=ThreadingHTTPServer(('127.0.0.1',0),H);threading.Thread(target=server.serve_forever,daemon=True).start()
base=f'http://127.0.0.1:{server.server_port}'
async def main():
 async with async_playwright() as p:
  b=await p.chromium.launch(executable_path=shutil.which('google-chrome'),args=['--no-sandbox'])
  page=await b.new_page(viewport={'width':300,'height':300})
  await page.set_content('<style>@font-face{font-family:ExactGlyph;src:url('+font+')}body{margin:0}</style><div id="ref" style="font:100px/100px ExactGlyph,serif;width:100px;height:100px">A</div>')
  await page.evaluate('document.fonts.ready')
  ref=Image.open(io.BytesIO(await page.locator('#ref').screenshot())).convert('RGB')
  await page.evaluate('window.__hitelRenderHook={}')
  markup='<div xmlns="http://www.w3.org/1999/xhtml" style="font:100px/100px ExactGlyph,serif;width:100px;height:100px">A</div>'
  # Use the actual production compositor with a genuine local WOFF response.
  await page.goto(base)
  await page.evaluate('window.__hitelRenderHook={}')
  res=await page.evaluate(CSS_PAINT_JS,dict(markup=markup,width=100,height=100,images=[],indices=[],fonts=[dict(url=base+'/font.woff2',family='ExactGlyph',weight='normal',style='normal')]))
  out=Image.open(io.BytesIO(base64.b64decode(res))).convert('RGB')
  def black(im):return sum(1 for x in im.getdata() if max(x)<35)
  print('CUSTOM_GLYPH_REFERENCE_BLACK',black(ref),'SVG_BLACK',black(out),'MATCH',not ImageChops.difference(ref,out).getbbox(),flush=True)
  assert black(ref)>6000 and black(out)>6000, 'Custom encoded glyph did not render'
  await b.close()
try:asyncio.run(main())
finally:server.shutdown()
