(function () {
    'use strict';
    if (window.hitelWorkerQueue && window.hitelWorkerQueue.version === 3) return 'ready';
    const ready = [], leased = new Map(), seen = new Set();
    let skipped = 0;
    let db = null, key, pageRows = [], position = 0, filling = false;
    let started = false, ended = false, error = '', scanned = 0, completed = 0, failed = 0;
    let epoch = String(Date.now()) + '-' + Math.random().toString(16).slice(2), seq = 0;
    function open() {
        return new Promise((resolve, reject) => {
            const r = indexedDB.open('zocbo_exam_collector_v1');
            r.onupgradeneeded = () => { r.transaction.abort(); };
            r.onerror = () => reject(new Error('기존 시험지 목록 DB를 찾을 수 없습니다.'));
            r.onblocked = () => reject(new Error('목록 DB가 잠겨 있습니다.'));
            r.onsuccess = () => {
                if (!r.result.objectStoreNames.contains('pages')) { r.result.close(); reject(new Error('pages 목록이 없습니다.')); }
                else resolve(r.result);
            };
        });
    }
    function nextPage() {
        return new Promise((resolve, reject) => {
            const t = db.transaction('pages', 'readonly');
            const r = t.objectStore('pages').openCursor(key === undefined ? null : IDBKeyRange.lowerBound(key, true));
            let result = null;
            r.onsuccess = () => { const c = r.result; if (c) result = {key: c.key, value: c.value}; };
            t.oncomplete = () => resolve(result);
            t.onerror = t.onabort = () => reject(t.error || new Error('목록 읽기 실패'));
        });
    }
    function enqueue(row) {
        const id = String(typeof row === 'object' && row !== null ? (row.expapr_no || row.examNo || '') : row);
        if (!/^[1-9][0-9]{0,9}$/.test(id) || Number(id) > 2147483647 || seen.has(id)) return false;
        seen.add(id);
        ready.push({id: id, title: String(row.expapr_title || row.title || id), token: epoch + ':' + (++seq)});
        return true;
    }
    async function fill() {
        if (!started || filling || ended || error) return;
        filling = true;
        try {
            if (!db) db = await open();
            // Cursor reads one page at a time; never copy the whole database into RAM.
            while (ready.length < 100 && !ended) {
                if (position >= pageRows.length) {
                    const p = await nextPage();
                    if (!p) { ended = true; db.close(); db = null; break; }
                    key = p.key; scanned++;
                    let response = p.value.response;
                    if (typeof response === 'string') response = JSON.parse(response);
                    if (!response || !Array.isArray(response.list)) throw new Error('response.list 형식 오류: 페이지 ' + scanned);
                    pageRows = response.list; position = 0;
                }
                while (position < pageRows.length && ready.length < 100) enqueue(pageRows[position++]);
            }
        } catch (e) { error = String(e.message || e); }
        finally { filling = false; }
    }
    const api = {
        version: 3,
        next(count, activeIds) {
            if (activeIds !== null) this.recover(activeIds);
            this.start();
            if (count > 0 && ready.length && !ready[0].checked) {
                return {inspect: ready.filter(job => !job.checked).slice(0,32).map(job => ({id:job.id,token:job.token})), status:this.status()};
            }
            let checked = 0;
            while (checked < count && checked < ready.length && ready[checked].checked) checked++;
            return this.take(checked);
        },
        applyInspection(tokens, completed) {
            const pending = new Set(tokens), done = new Set(completed);
            if (tokens.some(token => !ready.some(job => job.token === token))) return false;
            for (let i=ready.length-1; i>=0; i--) {
                const job = ready[i];
                if (!pending.has(job.token)) continue;
                if (done.has(job.token)) { ready.splice(i,1); skipped++; }
                else job.checked = true;
            }
            fill();
            return true;
        },
        start() { started = true; fill(); return this.status(); },
        push(rows) { rows.forEach(enqueue); return this.status(); },
        take(count) {
            const jobs = ready.splice(0, Math.max(0, Math.min(5, count | 0)));
            jobs.forEach(j => leased.set(j.token, j));
            fill();
            return {jobs: jobs, status: this.status()};
        },
        recover(activeIds) {
            const active = new Set(activeIds);
            for (const [token, job] of leased) if (!active.has(job.id)) this.release(token);
        },
        ack(token, ok) {
            if (!leased.delete(token)) return false;
            if (ok) completed++; else failed++;
            fill(); return true;
        },
        release(token) {
            const j = leased.get(token);
            if (j) { leased.delete(token); ready.unshift(j); }
        },
        status() {
            return {epoch: epoch, started: started, buffered: ready.length, leased: leased.size,
                scanned: scanned, seen: seen.size, completed: completed, failed: failed, skipped: skipped,
                done: ended && !ready.length && !leased.size, sourceDone: ended, error: error};
        }
    };
    window.hitelWorkerQueue = api;
    return 'ready';
})()
