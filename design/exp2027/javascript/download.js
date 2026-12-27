/*
 * Download page (override/templates/full/download.tpl): a direct link (#platform-nexus, #exponential-basic ...) opens
 * its product tab, and the package list (/download/(list)/packages) gets its filter field. The version numbers come
 * from the server.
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

    var field = document.getElementById('dl-filter');
    var table = document.getElementById('dl-packages');
    var all = document.getElementById('dl-pkg-all');
    if (!field || !table || !all) { return; }
    var rows = Array.prototype.slice.call(table.tBodies[0].rows);
    var count = document.getElementById('dl-filter-count');
    var limit = 40;     // rows shown before a search or a click on "Show all packages"
    function filter() {
        var words = field.value.toLowerCase().split(/\s+/).filter(Boolean);
        var found = 0;
        rows.forEach(function (row) {
            var text = row.textContent.toLowerCase();
            var match = words.every(function (w) { return text.indexOf(w) !== -1; });
            if (match) { found++; }
            row.hidden = !match || found > limit;
        });
        count.textContent = Math.min(found, limit) + ' of ' + (words.length ? found + ' matching' : rows.length) + ' packages';
        all.hidden = found <= limit;
    }
    all.addEventListener('click', function () { limit = Infinity; filter(); field.focus(); });
    field.addEventListener('input', filter);
    document.getElementById('dl-filter-row').hidden = false;
    filter();
}());
