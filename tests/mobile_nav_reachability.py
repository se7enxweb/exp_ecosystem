#!/usr/bin/env python3
"""Mobile header menu check for the ezpl design.

Opens the hamburger menu of a page on phone-sized viewports, in Chromium
(Android Chrome) and WebKit (iOS Safari) with touch emulation, and proves that
every menu item can be reached and tapped:

  * every top-level item, and every item of every submenu (opened by tapping
    its toggle, levels 2 and 3), is scrolled into view inside the open menu
    and is the element hit at its own centre (nothing covers it, it is not
    below the bottom edge of the visible viewport);
  * the open menu panel never ends below the visible viewport, whatever the
    content height, and scrolls itself when its content is taller;
  * in Chromium a real touch swipe on the open menu scrolls the menu (no
    touchmove handler or touch-action blocks it) and leaves the page behind
    where it was;
  * the last top-level item is tapped and the page navigates to its link;
  * Escape and the toggle close the menu, and the page scrolls again.

Usage:
  tests/mobile_nav_reachability.py [--url URL] [--origin IP] [--engines chromium,webkit]
                                   [--viewports 360x640,375x667,390x844,412x915,844x390]

--origin sends every request for the URL's host to that IP (with the right
SNI and Host header), to test one node behind a CDN or load balancer.

Prints one PASS/FAIL line per engine and viewport and exits non-zero on any
FAIL. Needs Python 3.8+ and Playwright with chromium and webkit installed.
"""

import argparse
import http.client
import socket
import ssl
import sys
from urllib.parse import urlsplit

from playwright.sync_api import sync_playwright

VIEWPORTS = "360x640,375x667,390x844,412x915,844x390"

UA = {
    "chromium": "Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) "
                "Chrome/131.0.0.0 Mobile Safari/537.36",
    "webkit": "Mozilla/5.0 (iPhone; CPU iPhone OS 18_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) "
              "Version/18.1 Mobile/15E148 Safari/604.1",
}

# Runs in the page: is this element hit at its own centre, inside the visible viewport?
JS_HIT = """(el) => {
  const vv = window.visualViewport || { height: innerHeight, width: innerWidth, offsetTop: 0, offsetLeft: 0 };
  const r = el.getBoundingClientRect();
  if (!r.width || !r.height) return 'not rendered (0x0)';
  const cx = Math.min(Math.max(r.left + r.width / 2, 1), vv.width - 1);
  const cy = r.top + Math.min(r.height / 2, 12);
  if (cy < vv.offsetTop || cy > vv.offsetTop + vv.height - 1) return 'outside the visible viewport (y=' + Math.round(cy) + ' of ' + Math.round(vv.height) + ')';
  const hit = document.elementFromPoint(cx, cy);
  if (!hit) return 'nothing at its centre';
  if (hit === el || el.contains(hit)) return '';
  return 'covered by ' + hit.tagName.toLowerCase() + (hit.id ? '#' + hit.id : '') + (hit.className && typeof hit.className === 'string' ? '.' + hit.className.trim().split(/\\s+/).join('.') : '');
}"""

JS_PANEL = """() => {
  const p = document.querySelector('#navbarNav');
  const vv = window.visualViewport || { height: innerHeight };
  const r = p.getBoundingClientRect();
  const cs = getComputedStyle(p);
  return { bottom: r.bottom, top: r.top, left: r.left, width: r.width, vh: vv.height, scrollH: p.scrollHeight, clientH: p.clientHeight,
           overflowY: cs.overflowY, scrollTop: p.scrollTop, docScroll: window.scrollY };
}"""


def make_router(origin, host):
    """Route every request for `host` to `origin` (an IP), keeping SNI and Host."""
    ctx = ssl.create_default_context()

    def handler(route, request):
        u = urlsplit(request.url)
        if u.hostname != host:
            return route.continue_()
        port = u.port or (443 if u.scheme == "https" else 80)
        raw = socket.create_connection((origin, port), timeout=30)
        if u.scheme == "https":
            conn = http.client.HTTPSConnection(host, port, timeout=30, context=ctx)
            conn.sock = ctx.wrap_socket(raw, server_hostname=host)
        else:
            conn = http.client.HTTPConnection(host, port, timeout=30)
            conn.sock = raw
        headers = {k: v for k, v in request.headers.items() if k.lower() not in ("host", "accept-encoding")}
        headers["Host"] = host
        headers["Accept-Encoding"] = "identity"
        path = u.path or "/"
        if u.query:
            path += "?" + u.query
        conn.request(request.method, path, body=request.post_data_buffer, headers=headers)
        resp = conn.getresponse()
        body = resp.read()
        if 300 <= resp.status < 400:
            # Playwright cannot fulfill a redirect: let the browser fetch it itself (the target is usually another host)
            conn.close()
            return route.continue_()
        out = {k: v for k, v in resp.getheaders() if k.lower() not in ("transfer-encoding", "content-encoding", "content-length", "connection")}
        conn.close()
        route.fulfill(status=resp.status, headers=out, body=body)

    return handler


def run_one(pw, engine, w, h, url, origin):
    errors = []
    note = []
    browser = getattr(pw, engine).launch()
    ctx = browser.new_context(viewport={"width": w, "height": h}, screen={"width": w, "height": h},
                              device_scale_factor=2, is_mobile=True, has_touch=True, user_agent=UA[engine])
    page = ctx.new_page()
    host = urlsplit(url).hostname
    if origin:
        page.route("**/*", make_router(origin, host))
    try:
        page.goto(url, wait_until="load", timeout=60000)
        page.wait_for_timeout(800)
        toggler = page.locator(".navbar-toggler").first
        if not toggler.is_visible():
            return "SKIP", ["no visible menu toggle at %dx%d (wide layout)" % (w, h)]

        def settle():
            # a Bootstrap collapse animates (.collapsing) and ignores taps meanwhile: wait for it to end
            try:
                page.wait_for_function("() => !document.querySelector('.collapsing')", timeout=3000)
            except Exception:  # noqa: BLE001
                pass
            page.wait_for_timeout(50)

        def open_menu():
            settle()
            if not page.locator("#navbarNav.show").count():
                toggler.tap()
                page.wait_for_selector("#navbarNav.show", timeout=5000)
                page.wait_for_timeout(350)

        def check_panel(label):
            p = page.evaluate(JS_PANEL)
            if p["bottom"] > p["vh"] + 1:
                errors.append("%s: the open menu ends at %dpx, below the visible viewport (%dpx)" % (label, p["bottom"], p["vh"]))
            if p["scrollH"] > p["clientH"] + 1 and p["overflowY"] not in ("auto", "scroll"):
                errors.append("%s: menu content is taller than the menu but it does not scroll (overflow-y %s)" % (label, p["overflowY"]))
            return p

        def check_item(loc, label):
            loc.evaluate("(el) => el.scrollIntoView({block: 'nearest', inline: 'nearest'})")
            page.wait_for_timeout(30)
            why = loc.evaluate(JS_HIT)
            if why:
                errors.append("%s: %s" % (label, why))
                return False
            return True

        open_menu()
        base_scroll = page.evaluate("() => window.scrollY")
        check_panel("menu open")

        top = page.locator("#navbarNav > .navbar-nav > li.nav-item")
        n_top = top.count()
        n_checked = 0
        for i in range(n_top):
            li = top.nth(i)
            link = li.locator(":scope > a.nav-link").first
            name = (link.inner_text() or "").strip()[:40]
            if check_item(link, "top item %d '%s'" % (i + 1, name)):
                n_checked += 1
            toggle = li.locator(":scope > .multi-dropdown-toggle")
            if not toggle.count():
                continue
            if not check_item(toggle, "submenu toggle of '%s'" % name):
                continue
            toggle.first.tap()
            page.wait_for_timeout(250)
            check_panel("submenu '%s' open" % name)
            subs = li.locator(":scope > ul.multi-dropdown-menu > li.nav-item")
            for j in range(subs.count()):
                sli = subs.nth(j)
                slink = sli.locator(":scope > a.nav-link").first
                sname = (slink.inner_text() or "").strip()[:40]
                if check_item(slink, "'%s' > '%s'" % (name, sname)):
                    n_checked += 1
                stog = sli.locator(":scope > .multi-dropdown-toggle")
                if stog.count() and check_item(stog, "submenu toggle of '%s' > '%s'" % (name, sname)):
                    stog.first.tap()
                    page.wait_for_timeout(250)
                    check_panel("submenu '%s' > '%s' open" % (name, sname))
                    l3 = sli.locator(":scope > ul.multi-dropdown-menu > li.nav-item > a.nav-link")
                    for k in range(l3.count()):
                        if check_item(l3.nth(k), "'%s' > '%s' > item %d" % (name, sname, k + 1)):
                            n_checked += 1
                    stog.first.tap()
                    page.wait_for_timeout(150)
            toggle.first.tap()
            page.wait_for_timeout(150)
        note.append("%d items" % n_checked)

        # The visitor's own path (Chromium, real touch events through CDP): open the first submenu so the menu is
        # long, swipe up on the menu until it stops moving, and the last top-level item must then be on screen and
        # hit at its centre, without any programmatic scrolling; the page behind must not have moved.
        if engine == "chromium":
            page.evaluate("() => { document.querySelectorAll('#navbarNav, #navbarNav *').forEach((e) => { e.scrollTop = 0; }); }")
            first = top.nth(0).locator(":scope > .multi-dropdown-toggle")
            if first.count():
                first.first.tap()
                page.wait_for_timeout(250)
            cdp = ctx.new_cdp_session(page)
            p0 = page.evaluate(JS_PANEL)
            x = p0["left"] + min(32, p0["width"] * 0.2)  # on the menu rows, inside the panel
            y0 = min(p0["vh"] - 16, p0["top"] + (p0["vh"] - p0["top"]) * 0.85)
            y1 = p0["top"] + 12
            sig = None
            for _ in range(25):
                cdp.send("Input.dispatchTouchEvent", {"type": "touchStart", "touchPoints": [{"x": x, "y": y0}]})
                for s in range(1, 11):
                    cdp.send("Input.dispatchTouchEvent", {"type": "touchMove", "touchPoints": [{"x": x, "y": y0 + (y1 - y0) * s / 10}]})
                    page.wait_for_timeout(16)
                cdp.send("Input.dispatchTouchEvent", {"type": "touchEnd", "touchPoints": []})
                page.wait_for_timeout(250)
                now = page.evaluate("() => [...document.querySelectorAll('#navbarNav, #navbarNav *')].map((e) => e.scrollTop).join(',')")
                if now == sig:
                    break
                sig = now
            p1 = page.evaluate(JS_PANEL)
            lastlink = top.nth(n_top - 1).locator(":scope > a.nav-link").first
            # the swipes must bring the menu's scroll box to its very end (the last item may then sit above the
            # bottom when content follows it, so the end of the scroll box is the measure, not the item's position)
            left = lastlink.evaluate("""(el) => {
              for (let e = el.parentElement; e; e = e.parentElement) {
                const o = getComputedStyle(e).overflowY;
                if ((o === 'auto' || o === 'scroll') && e.scrollHeight > e.clientHeight + 1)
                  return Math.round(e.scrollHeight - e.clientHeight - e.scrollTop);
              }
              return 0;
            }""")
            if left > 2:
                errors.append("swiping the open menu stops %dpx before its end: the last items cannot be reached by touch" % left)
            else:
                note.append("swipe reaches the end")
            if abs(p1["docScroll"] - p0["docScroll"]) > 1:
                errors.append("swiping the open menu scrolled the page behind it (%d -> %d)" % (p0["docScroll"], p1["docScroll"]))
            if first.count():
                first.first.evaluate("(el) => el.scrollIntoView({block: 'nearest'})")
                first.first.tap()
                page.wait_for_timeout(150)

        # Keyboard focus stays inside the header while the menu is open: Tab from the last control wraps to the
        # first one, Shift+Tab from the first wraps to the last.
        out = page.evaluate("""() => {
          const nav = document.getElementById('navbar');
          const f = [...nav.querySelectorAll('a[href], button:not([disabled]), input, select, [tabindex]:not([tabindex="-1"])')]
            .filter((e) => e.getClientRects().length && getComputedStyle(e).visibility !== 'hidden');
          f[f.length - 1].focus();
          return f.length;
        }""")
        page.keyboard.press("Tab")
        if not page.evaluate("() => !!document.activeElement.closest('#navbar')"):
            errors.append("Tab from the last menu control leaves the open menu (focus goes to the page behind)")
        page.evaluate("() => document.querySelector('.navbar-toggler').focus()")
        page.keyboard.press("Shift+Tab")
        if not page.evaluate("() => !!document.activeElement.closest('#navbar')"):
            errors.append("Shift+Tab from the menu toggle leaves the open menu")
        if not page.locator("#navbarNav.show").count():
            open_menu()

        # Escape closes the menu, returns focus to the toggle and unlocks the page.
        page.keyboard.press("Escape")
        page.wait_for_timeout(250)
        settle()
        if page.locator("#navbarNav.show").count():
            errors.append("Escape does not close the menu")
        if page.evaluate("() => document.body.classList.contains('overflow-y-hidden')"):
            errors.append("the page stays locked after the menu closed")

        # The toggle opens and closes it.
        open_menu()
        if page.evaluate("() => !document.body.classList.contains('overflow-y-hidden')"):
            errors.append("the page behind the open menu is not locked")
        toggler.tap()
        page.wait_for_timeout(250)
        settle()
        if page.locator("#navbarNav.show").count():
            errors.append("the toggle does not close the menu")
        if abs(page.evaluate("() => window.scrollY") - base_scroll) > 1:
            note.append("page scroll moved while the menu was open")

        # Tap the last top-level item: it must navigate.
        open_menu()
        last = top.nth(n_top - 1).locator(":scope > a.nav-link").first
        href = last.get_attribute("href")
        if check_item(last, "last item before tap"):
            box = last.bounding_box()
            if box:
                with page.expect_navigation(timeout=30000):
                    page.touchscreen.tap(box["x"] + min(box["width"] / 2, 40), box["y"] + min(box["height"] / 2, 12))
                if href and page.url.rstrip("/") != href.rstrip("/"):
                    errors.append("tapping the last item opened %s, not %s" % (page.url, href))
                else:
                    note.append("last item tap -> %s" % urlsplit(page.url).path)
    except Exception as e:  # noqa: BLE001
        errors.append("error: %s" % str(e).splitlines()[0])
    finally:
        try:
            ctx.close()
        finally:
            browser.close()
    return ("FAIL" if errors else "PASS"), (errors or note)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--url", default="https://exponential.earth/")
    ap.add_argument("--origin", default="", help="send the URL host's requests to this IP")
    ap.add_argument("--engines", default="chromium,webkit")
    ap.add_argument("--viewports", default=VIEWPORTS)
    ap.add_argument("--max-errors", type=int, default=6, help="error lines printed per run")
    a = ap.parse_args()
    fails = 0
    with sync_playwright() as pw:
        for engine in a.engines.split(","):
            for vp in a.viewports.split(","):
                w, h = (int(x) for x in vp.split("x"))
                status, lines = run_one(pw, engine, w, h, a.url, a.origin)
                if status == "FAIL":
                    fails += 1
                    print("FAIL %-8s %4dx%-4d %d problem(s)" % (engine, w, h, len(lines)))
                    for line in lines[: a.max_errors]:
                        print("       - " + line)
                    if len(lines) > a.max_errors:
                        print("       - ... %d more" % (len(lines) - a.max_errors))
                else:
                    print("%s %-8s %4dx%-4d %s" % (status, engine, w, h, "; ".join(lines)))
                sys.stdout.flush()
    print("RESULT: %s (%d failing run(s))" % ("FAIL" if fails else "PASS", fails))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
