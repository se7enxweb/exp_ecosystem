/*
 * Download page (override/templates/full/download.tpl): keeps the release facts current and lets a direct link
 * (#platform-nexus, #exponential-basic ...) open its product tab.
 *
 * Elements carry data-dl-repo="<repository>" and data-dl-part="tag|ver|date|release|zip|tgz". The values in the
 * page are the ones checked when the template was written; this script replaces them with the latest release from
 * the hourly GitHub snapshot (github-activity.json, the file of the home page), but only when that release belongs
 * to the same line (same first two numbers), so a pinned install command never jumps to another line. Without
 * JavaScript, or without the snapshot, the page keeps its own values.
 */
(function () {
    'use strict';

    function selectTabFromHash() {
        var id = window.location.hash.replace(/^#/, '');
        if (!id || !/^[a-z0-9-]+$/.test(id)) { return; }
        var panel = document.getElementById(id);
        if (!panel || !panel.classList.contains('dl-panel')) { return; }
        var match = /dl-panel-([a-z]+)/.exec(panel.className);
        var radio = match ? document.getElementById('dl-tab-' + match[1]) : null;
        if (radio) { radio.checked = true; }
    }
    selectTabFromHash();
    window.addEventListener('hashchange', selectTabFromHash);

    var root = document.getElementById('dl-window');
    if (!root || !window.fetch || !root.getAttribute('data-src')) { return; }

    var TAG = /^v?(\d+)\.(\d+)(\.\d+)*$/;

    function line(tag) {
        var m = TAG.exec(tag || '');
        return m ? m[1] + '.' + m[2] : null;
    }
    function ago(iso) {
        var t = new Date(iso).getTime();
        if (!t) { return ''; }
        var s = Math.max(0, (Date.now() - t) / 1000);
        if (s < 3600) { return Math.max(1, Math.round(s / 60)) + ' min ago'; }
        if (s < 86400 * 2) { return Math.round(s / 3600) + ' h ago'; }
        return new Date(t).toISOString().slice(0, 10);
    }

    fetch(root.getAttribute('data-src'), { credentials: 'omit', cache: 'no-cache' })
        .then(function (res) { if (!res.ok) { throw new Error(res.status); } return res.json(); })
        .then(function (data) {
            var releases = {};
            (data.repos || []).forEach(function (r) {
                if (r && r.name && r.release && TAG.test(r.release.tag || '')) { releases[r.name] = r.release; }
            });
            var owner = /^[a-z0-9-]+$/i.test(data.owner || '') ? data.owner : 'se7enxweb';
            // tags and versions first, then the links and dates that follow them
            var nodes = Array.prototype.slice.call(document.querySelectorAll('[data-dl-repo][data-dl-part]'));
            nodes.sort(function (a, b) {
                var ta = /^(tag|ver)$/.test(a.getAttribute('data-dl-part')) ? 0 : 1;
                var tb = /^(tag|ver)$/.test(b.getAttribute('data-dl-part')) ? 0 : 1;
                return ta - tb;
            });
            nodes.forEach(function (node) {
                var repo = node.getAttribute('data-dl-repo');
                var rel = releases[repo];
                if (!rel || !/^[a-z0-9_-]+$/i.test(repo)) { return; }
                var part = node.getAttribute('data-dl-part');
                var current = node.textContent;
                var base = 'https://github.com/' + owner + '/' + repo;
                var tag = rel.tag;
                if (part === 'tag' || part === 'ver') {
                    if (line(current) !== line(tag)) { return; }
                    node.textContent = part === 'ver' ? tag.replace(/^v/, '') : tag;
                    return;
                }
                // links and dates: follow the tag shown in the same panel (or tab)
                var scope = node.closest('.dl-panel') || root;
                var shown = scope.querySelector('[data-dl-repo="' + repo + '"][data-dl-part="tag"]');
                if (!shown || shown.textContent !== tag) { return; }
                if (part === 'date' && rel.date) {
                    node.textContent = rel.date.slice(0, 10);
                    node.setAttribute('datetime', rel.date.slice(0, 10));
                } else if (part === 'release' && /^https:\/\/github\.com\//.test(rel.url || '')) {
                    node.href = rel.url;
                } else if (part === 'zip') {
                    node.href = base + '/archive/refs/tags/' + encodeURIComponent(tag) + '.zip';
                } else if (part === 'tgz') {
                    node.href = base + '/archive/refs/tags/' + encodeURIComponent(tag) + '.tar.gz';
                }
            });
            var live = document.getElementById('dl-live');
            if (live && data.generated) {
                live.textContent = 'Checked with GitHub ' + ago(data.generated);
                live.classList.add('is-live');
            }
        })
        .catch(function () { /* keep the values of the page */ });
}());
