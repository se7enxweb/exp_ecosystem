/*
 * Home page, "Open, Transparent, Ready": renders the GitHub snapshot (github-activity.json, refreshed hourly on the
 * server) into #github-activity: one card per key repository with its latest release, stars, watchers and forks,
 * issue and pull request counts, and collapsible lists of recent commits, open issues and open pull requests.
 * Text from GitHub goes in with textContent only. Without the data file the plain list in the template stays.
 */
(function () {
    'use strict';
    var root = document.getElementById('github-activity');
    if (!root || !window.fetch) {
        return;
    }

    function el(tag, cls, text) {
        var node = document.createElement(tag);
        if (cls) { node.className = cls; }
        if (text !== undefined && text !== null) { node.textContent = String(text); }
        return node;
    }
    function link(href, text, cls) {
        var a = el('a', cls, text);
        a.href = href;
        a.rel = 'noopener';
        return a;
    }
    function ago(iso) {
        if (!iso) { return ''; }
        var s = (Date.now() - new Date(iso).getTime()) / 1000;
        if (s < 3600) { return Math.max(1, Math.round(s / 60)) + ' min ago'; }
        if (s < 86400) { return Math.round(s / 3600) + ' h ago'; }
        if (s < 86400 * 60) { return Math.round(s / 86400) + ' d ago'; }
        return new Date(iso).toISOString().slice(0, 10);
    }
    function stat(label, value, href) {
        var li = el('li', 'gh-stat');
        var inner = href ? link(href, '') : el('span');
        inner.appendChild(el('b', null, value));
        inner.appendChild(document.createTextNode(' ' + (value === 1 ? label.replace(/(stars|watchers|forks|repositories|issues|requests|PRs)$/, function (w) { return w === 'repositories' ? 'repository' : w.slice(0, -1); }) : label)));
        li.appendChild(inner);
        return li;
    }
    function list(title, count, rows, emptyText, moreHref) {
        var d = el('details', 'gh-list');
        var s = el('summary', null, title + ' ');
        s.appendChild(el('span', 'gh-count', count));
        d.appendChild(s);
        if (!rows.length) {
            d.appendChild(el('p', 'gh-empty', emptyText));
            return d;
        }
        var ul = el('ul');
        rows.forEach(function (r) {
            var li = el('li');
            li.appendChild(link(r.href, r.text));
            if (r.meta) { li.appendChild(el('span', 'gh-meta', r.meta)); }
            ul.appendChild(li);
        });
        d.appendChild(ul);
        if (moreHref) { d.appendChild(link(moreHref, 'See all on GitHub', 'gh-more')); }
        return d;
    }

    function card(r) {
        var c = el('article', 'gh-card');
        c.id = 'github-' + r.name;
        var head = el('div', 'gh-card-head');
        var h = el('h3', 'gh-card-title');
        h.appendChild(link(r.url, r.label));
        head.appendChild(h);
        if (r.release) {
            head.appendChild(link(r.release.url, r.release.tag, 'gh-release'));
        }
        c.appendChild(head);
        c.appendChild(el('p', 'gh-repo', r.name));
        c.appendChild(el('p', 'gh-blurb', r.blurb));

        var stats = el('ul', 'gh-stats');
        stats.appendChild(stat('stars', r.stars, r.url + '/stargazers'));
        stats.appendChild(stat('watchers', r.watchers, r.url + '/watchers'));
        stats.appendChild(stat('forks', r.forks, r.url + '/forks'));
        stats.appendChild(stat('open issues', r.issues.open, r.url + '/issues'));
        stats.appendChild(stat('closed issues', r.issues.closed, r.url + '/issues?q=is%3Aissue+is%3Aclosed'));
        stats.appendChild(stat('open PRs', r.prs.open, r.url + '/pulls'));
        stats.appendChild(stat('merged PRs', r.prs.merged, r.url + '/pulls?q=is%3Apr+is%3Amerged'));
        stats.appendChild(stat('closed PRs', r.prs.closed, r.url + '/pulls?q=is%3Apr+is%3Aclosed+is%3Aunmerged'));
        c.appendChild(stats);

        c.appendChild(list('Recent commits' + (r.branch ? ' on ' + r.branch : ''), r.commits.length,
            r.commits.map(function (x) { return { href: x.u, text: x.m, meta: x.sha + ' · ' + ago(x.d) }; }),
            'No commits yet.', r.url + '/commits'));
        c.appendChild(list('Open issues', r.issues.open,
            r.issues.list.map(function (x) { return { href: x.u, text: '#' + x.n + ' ' + x.t, meta: ago(x.d) }; }),
            'No open issues. Found something? Open the first one.', r.url + '/issues'));
        c.appendChild(list('Open pull requests', r.prs.open,
            r.prs.list.map(function (x) { return { href: x.u, text: '#' + x.n + ' ' + x.t, meta: (x.draft ? 'draft · ' : '') + ago(x.d) }; }),
            'No open pull requests. Yours could be the next one.', r.url + '/pulls'));

        var actions = el('div', 'gh-actions');
        actions.appendChild(link(r.url, 'Star or watch', 'gh-btn'));
        actions.appendChild(link(r.url + '/issues/new', 'Open an issue', 'gh-btn'));
        actions.appendChild(link(r.url + '/fork', 'Fork', 'gh-btn'));
        c.appendChild(actions);
        return c;
    }

    fetch(root.getAttribute('data-src'), { credentials: 'omit', cache: 'no-cache' })
        .then(function (res) { if (!res.ok) { throw new Error(res.status); } return res.json(); })
        .then(function (data) {
            var grid = root.querySelector('.gh-grid');
            grid.textContent = '';
            data.repos.forEach(function (r) { grid.appendChild(card(r)); });
            var t = data.totals || {};
            var totals = root.querySelector('.gh-totals');
            totals.appendChild(stat('repositories', data.repos.length));
            totals.appendChild(stat('stars', t.stars));
            totals.appendChild(stat('watchers', t.watchers));
            totals.appendChild(stat('forks', t.forks));
            totals.appendChild(stat('open issues', t.issues));
            totals.appendChild(stat('open pull requests', t.prs));
            root.querySelector('.gh-updated').textContent = 'From the GitHub API, updated ' + ago(data.generated) + '.';
            root.classList.add('is-ready');
        })
        .catch(function () { /* keep the plain list */ });
}());
