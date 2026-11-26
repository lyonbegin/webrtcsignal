const assert = require('node:assert/strict');
const fs = require('node:fs');
const http = require('node:http');
const path = require('node:path');
const { chromium } = require(process.env.PLAYWRIGHT_MODULE || 'playwright');
(async () => {
  const server = http.createServer((req,res) => {res.writeHead(200,{'Content-Type':'text/html'});res.end('<html><body>queue fixture</body></html>');});
  await new Promise(r => server.listen(0,'127.0.0.1',r));
  const browser = await chromium.launch({executablePath:process.env.CHROME_PATH || undefined,headless:true,args:['--no-sandbox']});
  try {
    const page = await browser.newPage();
    await page.goto('http://127.0.0.1:'+server.address().port);
    await page.evaluate(async () => {
      const db = await new Promise((resolve,reject) => {
        const r=indexedDB.open('zocbo_exam_collector_v1',1);
        r.onupgradeneeded=()=>r.result.createObjectStore('pages',{keyPath:'key'});
        r.onerror=()=>reject(r.error);r.onsuccess=()=>resolve(r.result);
      });
      await new Promise((resolve,reject)=>{
        const t=db.transaction('pages','readwrite');
        for(let p=0;p<200;p++) {
          const list=[];for(let i=0;i<10;i++)list.push({expapr_no:String(10000+p*9+i),expapr_title:'시험지 '+p+'/'+i});
          t.objectStore('pages').put({key:p,response:{list}});
        }
        t.oncomplete=resolve;t.onerror=()=>reject(t.error);
      });db.close();
    });
    const source=fs.readFileSync(path.join(__dirname,'../src/hitel_worker_queue.js'),'utf8');
    await page.evaluate(source);
    const result=await page.evaluate(async()=>{
      const q=window.hitelWorkerQueue;q.start();
      const ids=new Set();let total=0,peak=0,maxBuffer=0;
      let attempts=0;
      while(!q.status().done) {
        if(++attempts>10000)throw new Error('did not drain');
        const {jobs,status}=q.take(5);maxBuffer=Math.max(maxBuffer,status.buffered+jobs.length);
        peak=Math.max(peak,q.status().leased);
        for(const j of jobs){if(ids.has(j.id))throw new Error('duplicate '+j.id);ids.add(j.id);total++;}
        await new Promise(r=>setTimeout(r,0));
        jobs.forEach((j,i)=>q.ack(j.token,i!==2));
      }
      return {total,peak,maxBuffer,status:q.status()};
    });
    assert.equal(result.total,1801);assert.equal(result.peak,5);assert.ok(result.maxBuffer<=100);
    assert.equal(result.status.scanned,200);assert.equal(result.status.completed+result.status.failed,1801);
    assert.equal(result.status.error,'');
    // A timed-out handshake can recover unstarted leases without stealing active jobs.
    const recovery=await page.evaluate(()=>{
      const q=window.hitelWorkerQueue;q.push(['99991','99992','99993','99994','99995']);
      const first=q.take(5).jobs;
      q.recover([first[0].id,first[1].id]);
      const next=q.take(3).jobs;
      return {first:first.map(x=>x.id),next:next.map(x=>x.id),leased:q.status().leased};
    });
    assert.equal(recovery.leased,5);assert.equal(recovery.next.length,3);
    assert.ok(!recovery.next.includes(recovery.first[0])&&!recovery.next.includes(recovery.first[1]));
    const missing = await browser.newPage(); await missing.goto('http://localhost:'+server.address().port).catch(()=>{});
    // Separate origin has no collector DB; do not create an empty replacement.
    await missing.evaluate(source);await missing.evaluate(()=>window.hitelWorkerQueue.start());
    await missing.waitForFunction(()=>window.hitelWorkerQueue.status().error!=='');
    assert.match(await missing.evaluate(()=>window.hitelWorkerQueue.status().error),/DB/);
    console.log('PASS Chromium IndexedDB: 200 pages / 1801 unique exams, peak leases=5, buffer<=100, all drained, stale handshakes recovered, missing DB reported');
  } finally {await browser.close();await new Promise(r=>server.close(r));}
})().catch(e=>{console.error(e);process.exit(1);});
