#!/usr/bin/env python3
"""Checks of the exp2027 templates that need no installation (run by CI, and by hand: python3 tests/header_menu_cache_blocks.py).

1. Every .tpl under design/ opens as many {cache-block} as it closes.
2. The header menu cache blocks (page_header.tpl, navmenu/sub.tpl) and the page's own block (pagelayout.tpl):
   - name no ezsys( 'hostname' ) in their keys (the menu's links are relative; the page's block keeps its
     host through $extra_cache_key, for the page's other links, and the kernel adds the request host to
     every key when it is not SiteURL's);
   - carry the count of top menu items in their key and expire after 60 seconds when it is 0, so a menu
     rendered while the database could not answer never stands in for the real one.
3. menu/dropdown.tpl builds no absolute link to the request host (no hash( 'absolute', true() )).
Prints PASS/FAIL per check; exit 1 on any FAIL.
"""
import os
import re
import sys

root = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
design = os.path.join(root, 'design')
fail = 0


def check(ok, what):
    global fail
    print(('PASS' if ok else 'FAIL') + ': ' + what)
    if not ok:
        fail = 1


def read(rel):
    with open(os.path.join(root, rel), encoding='utf-8', errors='replace') as f:
        return f.read()


opened = re.compile(r'\{cache-block\b')
closed = re.compile(r'\{/cache-block\}')
unbalanced = []
count = 0
for base, _, files in os.walk(design):
    for name in files:
        if not name.endswith('.tpl'):
            continue
        count += 1
        path = os.path.join(base, name)
        text = open(path, encoding='utf-8', errors='replace').read()
        if len(opened.findall(text)) != len(closed.findall(text)):
            unbalanced.append(os.path.relpath(path, root))
check(not unbalanced, '%d templates, cache-block tags balanced%s' % (count, (': ' + ', '.join(unbalanced)) if unbalanced else ''))

blocks = {
    'design/exp2027/templates/page_header.tpl': ("'ezpl-header-menu'", 'header_menu_top_count', '86400'),
    'design/exp2027/templates/navmenu/sub.tpl': ("'navmenu-sub'", 'navmenu_top_count', '86400'),
    'design/exp2027/templates/pagelayout.tpl': ('$module_result.uri, $basket_is_empty', 'page_menu_top_count', '7200'),
}
for rel, (marker, var, ttl) in blocks.items():
    text = read(rel)
    tags = [t for t in re.findall(r'\{cache-block[^}]*\}', text) if marker in t]
    check(len(tags) == 1, '%s: one cache-block %s' % (rel, marker))
    if len(tags) != 1:
        continue
    tag = tags[0]
    check("ezsys( 'hostname' )" not in tag and 'ezsys(\'hostname\')' not in tag, '%s: key has no ezsys( \'hostname\' )' % rel)
    check(('$%s|gt( 0 )' % var) in tag.split('expiry=')[0], '%s: key carries $%s|gt( 0 )' % (rel, var))
    check(('expiry=cond( $%s|gt( 0 ), %s, 60 )' % (var, ttl)) in tag, '%s: expiry %s, 60 when the menu is empty' % (rel, ttl))
    check(re.search(r'\{def \$%s = fetch\( \'content\', \'list_count\'' % re.escape(var), text) is not None,
          '%s: $%s is the list_count of the top menu items' % (rel, var))

dropdown = read('design/exp2027/templates/menu/dropdown.tpl')
check("hash( 'absolute', true() )" not in dropdown, 'menu/dropdown.tpl: no absolute links to the request host')

print('FAIL: template checks' if fail else 'PASS: template checks')
sys.exit(fail)
