/*
 * Tech Deck "downloads" pill (templates/parts/techdeck_stats.tpl): asks the ezjscore call in data-exp-download-count
 * for the kernel's download counter of the PDF and shows it as "1,234 downloads". The pill stays hidden when the
 * answer is missing, late or not a whole number, so the page never shows a wrong figure.
 */
(function () {
    'use strict';
    var pills = document.querySelectorAll('[data-exp-download-count]');
    if (!pills.length || !window.fetch) {
        return;
    }
    Array.prototype.forEach.call(pills, function (pill) {
        var url = pill.getAttribute('data-exp-download-count');
        var timer = window.AbortController ? new AbortController() : null;
        if (timer) {
            setTimeout(function () { timer.abort(); }, 8000);
        }
        fetch(url, {
            headers: { 'Accept': 'application/json' },
            credentials: 'same-origin',
            cache: 'no-store',
            signal: timer ? timer.signal : undefined
        }).then(function (response) {
            return response.ok ? response.json() : null;
        }).then(function (body) {
            var data = body && body.content;
            if (!data || data.ok !== true || typeof data.count !== 'number' || data.count < 0 || data.count % 1 !== 0) {
                return;
            }
            pill.querySelector('b').textContent = data.count.toLocaleString('en-US');
            // The space goes with the word: the site's HTML minifier drops whitespace between tags.
            pill.querySelector('span').textContent = data.count === 1 ? ' download' : ' downloads';
            if (data.since_label) {
                pill.title = 'Downloads of the PDF counted by Exponential\'s content/download since ' + data.since_label;
            }
            pill.hidden = false;
        }).catch(function () { /* keep the pill hidden */ });
    });
})();
