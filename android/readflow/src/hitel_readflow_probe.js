(function () {
    if (!/\/previousexam\.asp$/i.test(location.pathname)) return JSON.stringify({list:false});
    var channel = '__hitelReadFlowDiagnostic1';
    if (!window[channel]) {
        var tracker = {event: ''};
        window[channel] = tracker;
        document.addEventListener('click', function (event) {
            var element = event.target && event.target.closest && event.target.closest('.download [id^="li_freereading"], .download .text__school, .download .text__subject, .download .class__subject, .download .grouping__box');
            if (element && event.isTrusted) tracker.event = String(Date.now());
        }, true);
    }
    var displayed = (document.body && document.body.innerText || '').slice(0, 65000);
    var remaining = displayed.match(/(?:잔여\s*(?:무료\s*)?열람\s*(?:가능\s*)?(?:횟수|건수)?|남은\s*(?:무료\s*)?열람\s*(?:횟수|건수)?|(?:열람|이용)\s*가능\s*(?:횟수|건수))\s*[:：]?\s*(\d{1,4})\s*(?:회|건)/);
    var used = displayed.match(/(?:오늘\s*(?:사용한|열람한)\s*(?:횟수|건수)|(?:사용|열람)\s*완료\s*(?:횟수|건수))\s*[:：]?\s*(\d{1,4})\s*(?:회|건)/);
    var status = '';
    var dialogs = document.querySelectorAll('dialog[open],[role="alert"],[role="dialog"]');
    for (var i = 0; i < dialogs.length; i++) {
        if (!dialogs[i].getClientRects().length) continue;
        var msg = dialogs[i].innerText || '';
        if (/열람.{0,18}(거절|불가|초과)|열람할 수 없/.test(msg)) status = '거절';
        else if (/열람.{0,8}(승인되었|허용되었)/.test(msg)) status = '승인';
    }
    return JSON.stringify({list:true, event:window[channel].event, kind:remaining?'잔여':used?'사용':'',
        count:remaining ? Number(remaining[1]) : used ? Number(used[1]) : -1, status:status});
})()

