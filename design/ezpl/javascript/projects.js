/*
 * Projects page (override/templates/full/about_projects.tpl, /about/projects): the search box of the extension
 * catalog, and direct links (#approved, #community, #approved-forms-and-surveys, #pr-c-<package>) that open their tab.
 *
 * The catalog is rendered on the server and works without JavaScript (radio tabs, <details> for the longer groups);
 * this script only adds the search: it shows the box, hides the cards that do not match in every tab, opens the
 * folded groups while a search is active, updates the counts on the tabs and moves to a tab that has matches.
 * The search terms stay in the address (#q=...) so a search can be shared.
 */
(function () {
    'use strict';

    var root = document.getElementById('pr-catalog');
    if (!root) { return; }
    var box = document.getElementById('pr-search');
    var input = document.getElementById('pr-q');
    var status = document.getElementById('pr-status');
    var panels = root.querySelectorAll('.pr-panel');
    var order = ['supported', 'approved', 'community'];

    function radio(key) { return document.getElementById('pr-tab-' + key); }
    function current() {
        for (var i = 0; i < order.length; i++) { if (radio(order[i]) && radio(order[i]).checked) { return order[i]; } }
        return order[0];
    }

    /* ---------- a direct link opens its tab ---------- */
    function openFromHash() {
        var id = window.location.hash.replace(/^#/, '');
        if (!id || id.indexOf('q=') === 0 || !/^[A-Za-z0-9_-]+$/.test(id)) { return; }
        var target = document.getElementById(id);
        if (!target || !root.contains(target)) { return; }
        var panel = target.closest('.pr-panel');
        if (!panel) { return; }
        var key = panel.id;
        if (radio(key)) { radio(key).checked = true; }
        var more = target.closest('.pr-more');
        if (more) { more.open = true; }
        var anchor = target === panel ? root.querySelector('.pr-tabs') : target;
        window.requestAnimationFrame(function () { anchor.scrollIntoView({ block: 'start' }); });
    }
    openFromHash();
    window.addEventListener('hashchange', openFromHash);

    /* ---------- search ---------- */
    if (!input || !box) { return; }
    box.hidden = false;

    function terms(q) {
        return q.toLowerCase().split(/\s+/).filter(function (t) { return t.length > 0; });
    }

    function apply(q) {
        var words = terms(q);
        var searching = words.length > 0;
        var totals = {};
        var all = 0;
        root.classList.toggle('pr-searching', searching);
        Array.prototype.forEach.call(panels, function (panel) {
            var n = 0;
            Array.prototype.forEach.call(panel.querySelectorAll('.pr-card'), function (card) {
                var hay = card.getAttribute('data-pr-search') || '';
                var hit = words.every(function (w) { return hay.indexOf(w) !== -1; });
                card.hidden = searching && !hit;
                if (hit) { n++; }
            });
            Array.prototype.forEach.call(panel.querySelectorAll('.pr-group'), function (group) {
                group.hidden = searching && !group.querySelector('.pr-card:not([hidden])');
            });
            Array.prototype.forEach.call(panel.querySelectorAll('.pr-more'), function (more) {
                if (searching) {
                    if (!more.hasAttribute('data-pr-was')) { more.setAttribute('data-pr-was', more.open ? '1' : '0'); }
                    more.open = true;
                } else if (more.hasAttribute('data-pr-was')) {
                    more.open = more.getAttribute('data-pr-was') === '1';
                    more.removeAttribute('data-pr-was');
                }
            });
            var none = panel.querySelector('.pr-none');
            if (none) { none.hidden = !(searching && n === 0); }
            totals[panel.id] = n;
            all += n;
        });
        order.forEach(function (key) {
            var badge = root.querySelector('[data-pr-count="' + key + '"]');
            if (badge) { badge.textContent = String(totals[key] || 0); }
        });
        if (searching) {
            if (!totals[current()]) {
                for (var i = 0; i < order.length; i++) {
                    if (totals[order[i]]) { radio(order[i]).checked = true; break; }
                }
            }
            status.textContent = all === 0 ? 'No extension matches "' + q.trim() + '".'
                : all + (all === 1 ? ' extension matches' : ' extensions match') + ': '
                  + (totals.supported || 0) + ' Supported, ' + (totals.approved || 0) + ' Approved, '
                  + (totals.community || 0) + ' Community Projects.';
        } else {
            status.textContent = '';
        }
    }

    var timer = null;
    input.addEventListener('input', function () {
        window.clearTimeout(timer);
        timer = window.setTimeout(function () {
            apply(input.value);
            var url = window.location.pathname + window.location.search + (input.value.trim() ? '#q=' + encodeURIComponent(input.value.trim()) : '');
            if (window.history && window.history.replaceState) { window.history.replaceState(null, '', url); }
        }, 120);
    });
    input.addEventListener('keydown', function (event) {
        if (event.key === 'Escape') { input.value = ''; apply(''); }
    });

    var start = /^#q=(.*)$/.exec(window.location.hash);
    if (start) {
        try { input.value = decodeURIComponent(start[1]); } catch (e) { input.value = ''; }
        apply(input.value);
    }
}());
