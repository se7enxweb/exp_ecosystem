/*
 * Download Statistics page (override/templates/full/download_statistics.tpl): lets a direct link open its tab
 * (#all-repositories, #stats-platforms, #repo-exponential ...) and makes the headings of the repository table
 * sort it. Without JavaScript the tabs still work (radio inputs) and the table keeps its product-group order.
 */
(function () {
    'use strict';

    var root = document.getElementById('ds-window');
    if (!root) { return; }

    function selectTabFromHash() {
        var id = window.location.hash.replace(/^#/, '');
        if (!id || !/^[a-z0-9-]+$/.test(id)) { return; }
        var target = document.getElementById(id);
        if (!target || !root.contains(target)) { return; }
        var panel = target.closest('.ds-panel');
        var match = panel ? /ds-panel-([a-z]+)/.exec(panel.className) : null;
        var radio = match ? document.getElementById('ds-tab-' + match[1]) : null;
        if (radio && !radio.checked) {
            radio.checked = true;
            target.scrollIntoView();
        }
    }
    selectTabFromHash();
    window.addEventListener('hashchange', selectTabFromHash);

    var table = document.getElementById('ds-table');
    if (!table || !table.tBodies.length) { return; }
    var body = table.tBodies[0];
    var heads = Array.prototype.slice.call(table.tHead.rows[0].cells);

    function cellValue(row, index, numeric) {
        var cell = row.cells[index];
        var raw = cell.hasAttribute('data-ds-value') ? cell.getAttribute('data-ds-value') : cell.textContent;
        if (numeric) {
            var n = parseFloat(raw);
            return isNaN(n) ? -1 : n;
        }
        return raw.trim().toLowerCase();
    }

    heads.forEach(function (th, index) {
        var kind = th.getAttribute('data-ds-sort');
        if (!kind) { return; }
        var button = document.createElement('button');
        button.type = 'button';
        button.className = 'ds-sort';
        button.textContent = th.textContent;
        th.textContent = '';
        th.appendChild(button);
        button.addEventListener('click', function () {
            var numeric = kind === 'num';
            var current = th.getAttribute('aria-sort');
            // numbers start with the largest, text with A
            var dir = current ? (current === 'ascending' ? -1 : 1) : (numeric ? -1 : 1);
            var rows = Array.prototype.slice.call(body.rows);
            rows.sort(function (a, b) {
                var va = cellValue(a, index, numeric);
                var vb = cellValue(b, index, numeric);
                if (va < vb) { return -dir; }
                if (va > vb) { return dir; }
                return 0;
            });
            rows.forEach(function (row) { body.appendChild(row); });
            table.querySelectorAll('.ds-sort').forEach(function (b) { b.parentNode.removeAttribute('aria-sort'); });
            th.setAttribute('aria-sort', dir === 1 ? 'ascending' : 'descending');
        });
    });
}());
