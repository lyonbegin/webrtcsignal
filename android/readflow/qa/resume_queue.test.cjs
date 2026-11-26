const assert=require('node:assert/strict'),vm=require('node:vm'),fs=require('node:fs');
const pages=Array.from({length:8},(_,i)=>({response:{list:Array.from({length:10},(_,k)=>({expapr_no:String(100+i*10+k)}))}}));
const db={objectStoreNames:{contains:()=>true},close(){},transaction(){const tr={objectStore(){return {openCursor(range){const r={};setImmediate(()=>{const i=range===null?0:range+1;r.result=i<pages.length?{key:i,value:pages[i]}:null;r.onsuccess();tr.oncomplete();});return r;}}}};return tr;}};
const indexedDB={open(){const r={};setImmediate(()=>{r.result=db;r.onsuccess();});return r;}};
const ctx=vm.createContext({window:{},indexedDB,IDBKeyRange:{lowerBound:k=>k}});
vm.runInContext(fs.readFileSync('android/readflow/src/hitel_worker_queue.js','utf8'),ctx);
(async()=>{const q=ctx.window.hitelWorkerQueue;const issued=[];let checked=0,max=0;
for(let n=0;n<1000;n++){const r=q.next(5,null);
if(r.inspect){assert.ok(r.inspect.length<=32);checked+=r.inspect.length;
const saved=r.inspect.filter(j=>Number(j.id)<165&&j.id!=='121').map(j=>j.token);
assert.equal(q.applyInspection(r.inspect.map(j=>j.token),saved),true);
}else{max=Math.max(max,r.jobs.length);for(const job of r.jobs){issued.push(job.id);q.ack(job.token,true);}}
if(q.status().done)break;await new Promise(setImmediate);}
assert.equal(checked,80);assert.equal(q.status().scanned,8);assert.equal(q.status().skipped,64);assert.equal(q.status().done,true);
assert.equal(issued.join(','),['121',...Array.from({length:15},(_,i)=>String(165+i))].join(','));assert.ok(max<=5);
console.log('PASS 8 IndexedDB pages / 64 already saved / earlier gap retained / <=5 workers / no initial directory scan');
})().catch(e=>{console.error(e);process.exitCode=1;});