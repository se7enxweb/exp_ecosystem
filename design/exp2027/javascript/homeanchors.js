/*
 * Direct links to sections and cards on every page of the site (https://exponential.earth/<page>#<id>).
 *
 * 1. The site header is fixed, and its height depends on the page width. This measures it and sets
 *    --exp-anchor-offset on <html> (its bottom edge plus a gap); stackcompare.css uses it as scroll-padding-top,
 *    so every anchor, followed from a link or typed in, stops below the header instead of under it.
 * 2. The browser jumps to an anchor before sliders, videos and images above it have their final size, so the target
 *    can drift. Once the page has loaded, and once more after late layout shifts, the target is put back in place.
 *    This stops as soon as the visitor scrolls, clicks or types, so it never fights the reader.
 */
(function () {
    'use strict';
    var GAP = 16;
    var root = document.documentElement;
    var userMoved = false;

    function headerBottom() {
        var bottom = 0;
        var nodes = document.querySelectorAll('header, nav, .navbar, [class*="header"]');
        for (var i = 0; i < nodes.length; i++) {
            var style = window.getComputedStyle(nodes[i]);
            if (style.position !== 'fixed' && style.position !== 'sticky') {
                continue;
            }
            var rect = nodes[i].getBoundingClientRect();
            // a header bar pinned to the top of the window, not a fixed footer or side panel
            if (rect.top <= 40 && rect.height > 0 && rect.height < window.innerHeight / 2 && rect.width > window.innerWidth / 2) {
                bottom = Math.max(bottom, rect.bottom);
            }
        }
        return bottom;
    }

    function setOffset() {
        var bottom = headerBottom();
        root.style.setProperty('--exp-anchor-offset', Math.round(bottom > 0 ? bottom + GAP : GAP) + 'px');
    }

    function target() {
        var id = window.location.hash ? decodeURIComponent(window.location.hash.slice(1)) : '';
        return id ? document.getElementById(id) : null;
    }

    // A link to a collapsed panel (<details>), or to something inside one, opens it first
    function reveal(el) {
        if (el.tagName === 'DETAILS') {
            el.open = true;
        }
        for (var d = el.parentElement ? el.parentElement.closest('details') : null; d; d = d.parentElement ? d.parentElement.closest('details') : null) {
            d.open = true;
        }
    }

    function place() {
        var el = target();
        if (el && !userMoved) {
            reveal(el);
            el.scrollIntoView({ block: 'start', behavior: 'auto' });
        }
    }

    ['wheel', 'touchstart', 'keydown', 'mousedown'].forEach(function (type) {
        window.addEventListener(type, function () { userMoved = true; }, { passive: true, once: true });
    });

    setOffset();
    document.addEventListener('DOMContentLoaded', setOffset);
    window.addEventListener('resize', setOffset, { passive: true });

    window.addEventListener('load', function () {
        setOffset();
        place();
        window.setTimeout(function () { setOffset(); place(); }, 600);
        window.setTimeout(function () { setOffset(); place(); }, 1500);
    });

    window.addEventListener('hashchange', function () {
        userMoved = false;
        setOffset();
        var el = target();
        if (el) {
            reveal(el);
        }
        window.setTimeout(place, 50);
    });
}());
