/*
 * Build page (override/templates/full/build.tpl): lets a direct link to a tab panel (#start-github, #tool-velocity
 * ...) open its tab, and keeps the release tags current.
 *
 * Elements carry data-bd-repo="<repository>" and data-bd-part="tag|release". The values in the page are the ones
 * checked when the template was written; this script replaces them with the latest release from the hourly GitHub
 * snapshot (github-activity.json, the file of the home page), but only when that release belongs to the same line
 * (same first two numbers). Without JavaScript, or without the snapshot, the page keeps its own values, and the tabs
 * still work: they are radio inputs styled in stylesheets/build.css.
 */
(function () {
    'use strict';

    var page = document.querySelector('.bd-page');
    if (!page) { return; }

    function selectTabFromHash() {
        var id = window.location.hash.replace(/^#/, '');
        if (!id || !/^[a-z0-9-]+$/.test(id)) { return; }
        var panel = document.getElementById(id);
        if (!panel || !panel.classList.contains('bd-panel')) { return; }
        var match = /^(start|tool)-([a-z]+)$/.exec(id);
        var radio = match ? document.getElementById('bd-' + match[1] + '-' + match[2]) : null;
        if (radio) { radio.checked = true; }
    }
    selectTabFromHash();
    window.addEventListener('hashchange', selectTabFromHash);

    var src = document.querySelector('[data-bd-src]');
    var url = src ? src.getAttribute('data-bd-src') : '';
    if (!url || !window.fetch) { return; }

    var TAG = /^v?(\d+)\.(\d+)(\.\d+)*$/;
    function line(tag) {
        var m = TAG.exec(tag || '');
        return m ? m[1] + '.' + m[2] : null;
    }

    fetch(url, { credentials: 'omit', cache: 'no-cache' })
        .then(function (res) { if (!res.ok) { throw new Error(res.status); } return res.json(); })
        .then(function (data) {
            var releases = {};
            (data.repos || []).forEach(function (r) {
                if (r && r.name && r.release && TAG.test(r.release.tag || '')) { releases[r.name] = r.release; }
            });
            Array.prototype.forEach.call(page.querySelectorAll('[data-bd-repo][data-bd-part="tag"]'), function (node) {
                var rel = releases[node.getAttribute('data-bd-repo')];
                if (rel && line(node.textContent) === line(rel.tag)) { node.textContent = rel.tag; }
            });
            Array.prototype.forEach.call(page.querySelectorAll('[data-bd-repo][data-bd-part="release"]'), function (node) {
                var rel = releases[node.getAttribute('data-bd-repo')];
                var shown = node.querySelector('[data-bd-part="tag"]');
                if (rel && shown && shown.textContent === rel.tag && /^https:\/\/github\.com\//.test(rel.url || '')) {
                    node.href = rel.url;
                }
            });
        })
        .catch(function () { /* keep the values of the page */ });
}());
