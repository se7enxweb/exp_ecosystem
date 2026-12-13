(() => {
  const GB = {};

  // Header menus: the collapsed (hamburger) menu, its submenus (.multi-dropdown) and the settings/theme dropdowns
  // (.dropdown). Only one of them is open at a time: opening one closes the others (a submenu keeps its parent
  // submenus open), and a click outside the header, a followed link, a theme choice or Esc closes them all.
  const headerMenus = {
    collapseClose: () => {},

    closeSubmenus(keep) {
      document.querySelectorAll('.multi-dropdown.active, .multi-dropdown-toggle.active, .multi-dropdown-menu.show')
        .forEach((el) => {
          const item = el.closest('.multi-dropdown');
          if (keep && item && item.contains(keep)) return; // an ancestor of the submenu being opened stays open
          el.classList.remove('active', 'show');
          if (el.classList.contains('multi-dropdown-toggle')) el.setAttribute('aria-expanded', 'false');
        });
    },

    closeDropdowns(except) {
      document.querySelectorAll('.dropdown').forEach((d) => {
        if (d === except) return;
        d.classList.remove('show');
        const m = d.querySelector('.dropdown-menu');
        if (m) m.classList.remove('show');
        const t = d.querySelector('.dropdown-toggle');
        if (t) t.setAttribute('aria-expanded', 'false');
      });
    },

    closeAll() {
      headerMenus.closeSubmenus(null);
      headerMenus.closeDropdowns(null);
      headerMenus.collapseClose();
    },
  };

  // manage navbar
  GB.navbarToggle = () => {
    const toggler = document.querySelector('[data-collapse-menu], .navbar-toggler, [data-bs-toggle="collapse"]');
    if (!toggler) return;

    const targetId = toggler.getAttribute('data-bs-target') ||
                     toggler.getAttribute('data-collapse-menu') ||
                     (toggler.getAttribute('aria-controls') ? '#' + toggler.getAttribute('aria-controls') : '');
    const navbar = (targetId && document.querySelector(targetId)) ||
                   document.querySelector('#navbarNav, #navbarCollapse');

    if (!navbar) return;

    const resetDropdwon = function () {
      document.body.classList.remove("overflow-y-hidden");
      toggler.classList.remove("active");
      toggler.setAttribute("aria-expanded", "false");
      navbar.classList.remove("show");
      navbar.style.removeProperty("--ezpl-menu-top");
      headerMenus.closeSubmenus(null);
    };

    // The open panel is the menu's only scrolling box and must end above the bottom of the visible screen
    // (main.res.css caps it at 100dvh minus its top edge). Its top edge depends on the header bar, which wraps on
    // narrow screens, so it is measured here instead of guessed, and again whenever the visible screen changes.
    const measureMenu = () => {
      if (!navbar.classList.contains("show")) return;
      const top = Math.max(0, Math.round(navbar.getBoundingClientRect().top));
      navbar.style.setProperty("--ezpl-menu-top", top + "px");
    };
    window.addEventListener("resize", measureMenu, { passive: true });
    window.addEventListener("orientationchange", measureMenu, { passive: true });
    if (window.visualViewport) window.visualViewport.addEventListener("resize", measureMenu, { passive: true });

    // While the menu is open, keyboard focus stays in the header: Tab from its last control goes to the first,
    // Shift+Tab from the first to the last (Escape closes the menu and returns focus to the toggle, multiDropdown()).
    const header = navbar.closest("#navbar, nav, header") || navbar;
    header.addEventListener("keydown", (e) => {
      if (e.key !== "Tab" || !navbar.classList.contains("show")) return;
      const items = [...header.querySelectorAll('a[href], button:not([disabled]), input:not([disabled]), select, textarea, [tabindex]:not([tabindex="-1"])')]
        .filter((el) => el.getClientRects().length && getComputedStyle(el).visibility !== "hidden");
      if (!items.length) return;
      const first = items[0];
      const last = items[items.length - 1];
      if (e.shiftKey && document.activeElement === first) {
        e.preventDefault();
        last.focus();
      } else if (!e.shiftKey && document.activeElement === last) {
        e.preventDefault();
        first.focus();
      }
    });
    headerMenus.collapseClose = () => {
      if (toggler.classList.contains("active") || navbar.classList.contains("show")) resetDropdwon();
    };

    const toggleCallback = function () {
      if (!toggler.classList.contains("active")) {
        headerMenus.closeDropdowns(null);
        document.body.classList.add("overflow-y-hidden");
        toggler.classList.add("active");
        toggler.setAttribute("aria-expanded", "true");
        navbar.classList.add("show");
        measureMenu();
        return;
      }

      resetDropdwon();
    };

    toggler.addEventListener("click", toggleCallback);

    window.addEventListener("resize", () => {
      if (window.innerWidth >= 992) {
        resetDropdwon();
      }
    });

    // Crossing the 992px breakpoint either way (a resize, a zoom, a rotation) closes every header menu, so no
    // submenu or dropdown opened in one layout is left open in the other.
    if (window.matchMedia) {
      const wide = window.matchMedia("(min-width: 992px)");
      const onCross = () => headerMenus.closeAll();
      if (wide.addEventListener) wide.addEventListener("change", onCross); else if (wide.addListener) wide.addListener(onCross);
    }
  };

  // The stylesheets are linked twice: render-blocking for screens from 992px, and as print with an onload that turns
  // them on only when the page loaded below 992px. A page loaded wide and then made narrow (a resize, or zooming in)
  // would lose them below 992px and break the collapsed menu, so turn the second link on once the screen is narrow.
  GB.narrowStyles = () => {
    if (!window.matchMedia) return;
    const narrow = window.matchMedia("(max-width: 991.98px)");
    const apply = () => {
      if (!narrow.matches) return;
      document.querySelectorAll('link[rel="stylesheet"][media="screen and (min-width: 992px)"]').forEach((wideLink) => {
        document.querySelectorAll('link[rel="stylesheet"][media="print"]').forEach((l) => {
          if (l.getAttribute("href") === wideLink.getAttribute("href")) {
            l.onload = null;
            l.media = "all";
          }
        });
      });
    };
    apply();
    if (narrow.addEventListener) narrow.addEventListener("change", apply); else if (narrow.addListener) narrow.addListener(apply);
  };


  // dropdown menu (Bootstrap dropdown behavior without Bootstrap JS)
  GB.dropdown = () => {
    const toggle = (dropdown) => {
      const isOpen = dropdown.classList.contains('show');
      headerMenus.closeDropdowns(dropdown);
      const menu = dropdown.querySelector('.dropdown-menu');
      const btn = dropdown.querySelector('.dropdown-toggle');
      if (isOpen) {
        dropdown.classList.remove('show');
        if (menu) menu.classList.remove('show');
        if (btn) btn.setAttribute('aria-expanded', 'false');
      } else {
        // a settings or theme menu opens alone: the hamburger menu and its submenus close
        headerMenus.closeSubmenus(null);
        headerMenus.collapseClose();
        dropdown.classList.add('show');
        if (menu) menu.classList.add('show');
        if (btn) btn.setAttribute('aria-expanded', 'true');
      }
    };

    document.addEventListener('click', (e) => {
      const toggleBtn = e.target.closest('.dropdown-toggle');

      if (toggleBtn) {
        e.preventDefault();
        const dropdown = toggleBtn.closest('.dropdown');
        if (dropdown) toggle(dropdown);
        return;
      }

      // a followed link or a theme choice inside a dropdown closes it
      if (e.target.closest('.dropdown-menu a[href], .dropdown-menu .theme-item')) {
        headerMenus.closeDropdowns(null);
        return;
      }

      if (!e.target.closest('.dropdown')) {
        headerMenus.closeDropdowns(null);
      }
    });
  };

  // multi-dropdown (nested submenu toggles inside the mobile navbar)
  GB.multiDropdown = () => {
    document.addEventListener('click', (e) => {
      const toggle = e.target.closest('.multi-dropdown-toggle');
      if (!toggle) return;

      e.preventDefault();

      const item = toggle.closest('.multi-dropdown');
      const menu = toggle.nextElementSibling;

      if (toggle.classList.contains('active')) {
        // closing a submenu also closes the submenus inside it
        if (item) item.querySelectorAll('.multi-dropdown.active, .multi-dropdown-toggle.active, .multi-dropdown-menu.show')
          .forEach((el) => el.classList.remove('active', 'show'));
        toggle.classList.remove('active');
        toggle.setAttribute('aria-expanded', 'false');
        if (item) item.classList.remove('active');
        if (menu) menu.classList.remove('show');
      } else {
        headerMenus.closeSubmenus(item); // other submenus close; the ones this item sits in stay open
        headerMenus.closeDropdowns(null);
        toggle.classList.add('active');
        toggle.setAttribute('aria-expanded', 'true');
        if (item) item.classList.add('active');
        if (menu) menu.classList.add('show');
      }
    });

    // A click outside the header closes every header menu; a followed menu link closes them too, so the open
    // hamburger menu does not stay over the page when the link is an anchor on the same page.
    document.addEventListener('click', (e) => {
      if (e.target.closest('.multi-dropdown-toggle, .dropdown-toggle, .navbar-toggler')) return;
      const inHeader = e.target.closest('#navbar, header');
      const link = e.target.closest('#navbarNav a[href]');
      if (!inHeader || link) headerMenus.closeAll();
    });

    document.addEventListener('keydown', (e) => {
      if (e.key !== 'Escape' && e.key !== 'Esc') return;
      const open = document.querySelector('.multi-dropdown-menu.show, .dropdown.show, #navbarNav.show');
      if (!open) return;
      headerMenus.closeAll();
      const toggler = document.querySelector('.navbar-toggler');
      if (toggler && toggler.offsetParent !== null) toggler.focus();
    });
  };

  // Header submenus. A page ships only the top row of the menu (menu/dropdown.tpl), so its content starts early in
  // the HTML for agents and crawlers that read only the first part of a page. The submenus come from navmenu/sub
  // (the whole menu, cached), once: when the browser is idle after the load, or as soon as the menu is used. Each
  // submenu goes into its top item right after the toggle (multiDropdown() opens nextElementSibling), and the links
  // of the current page and its sections are marked active as the server-side menu did.
  GB.navMenu = () => {
    const list = document.querySelector('ul[data-navmenu-src]');
    if (!list) return;
    let state = 'idle';
    const mark = (sub) => {
      const here = location.pathname.replace(/\/+$/, '');
      sub.querySelectorAll('a[href]').forEach((a) => {
        let url;
        try { url = new URL(a.getAttribute('href'), location.href); } catch (e) { return; }
        const path = url.pathname.replace(/\/+$/, '');
        if (url.host !== location.host || !path) return;
        if (path === here) a.classList.add('active', 'current');
        else if (here.indexOf(path + '/') === 0) a.classList.add('active');
      });
    };
    const load = () => {
      if (state !== 'idle') return;
      state = 'loading';
      fetch(list.getAttribute('data-navmenu-src'), { credentials: 'omit' })
        .then((r) => (r.ok ? r.text() : Promise.reject(new Error('navmenu ' + r.status))))
        .then((html) => {
          const doc = new DOMParser().parseFromString(html, 'text/html');
          doc.querySelectorAll('li[data-navmenu-id]').forEach((src) => {
            const sub = src.querySelector(':scope > ul.multi-dropdown-menu');
            const item = list.querySelector('li[data-navmenu-id="' + src.getAttribute('data-navmenu-id') + '"]');
            if (!sub || !item || item.querySelector(':scope > ul.multi-dropdown-menu')) return;
            const node = document.importNode(sub, true);
            mark(node);
            item.appendChild(node);
          });
          state = 'done';
        })
        .catch(() => { state = 'idle'; });
    };
    ['pointerover', 'focusin', 'touchstart'].forEach((ev) => list.addEventListener(ev, load, { passive: true }));
    const idle = () => ('requestIdleCallback' in window ? requestIdleCallback(load, { timeout: 3000 }) : setTimeout(load, 1500));
    if (document.readyState === 'complete') idle(); else window.addEventListener('load', idle, { once: true });
  };

  // Desktop submenus (from 992px; they open on hover and on keyboard focus (:focus-visible), critical.css). Keep every open panel
  // inside the viewport: when an item is entered or focused, and on resize, measure its panel and set classes
  // only (never a style): .is-flip-x (level 2: right-aligned to its item; level 3+: opens to the left),
  // .is-flip-y (level 3+: grows upward from its item), .is-scroll (scrolls inside; deeper levels open in place)
  // and .is-inline (level 3+ with no room on either side: opens in place). Also keeps aria-expanded on the
  // toggles in step with what is open, and Escape closes the open panels (.is-dismissed) and leaves the focus
  // on the top item. The collapsed menu below 992px keeps its click toggles (multiDropdown).
  GB.subMenus = () => {
    const nav = document.getElementById('navbarNav');
    if (!nav || !window.matchMedia) return;
    const wide = window.matchMedia('(min-width: 992px)');
    const FLAGS = ['is-flip-x', 'is-flip-y', 'is-scroll', 'is-inline'];
    const placed = new Set(); // items whose panel is open and measured; measured again only once closed
    const gutter = () => (parseFloat(getComputedStyle(document.documentElement).fontSize) || 16);
    const isOpen = (li) => li.matches(':hover, :has(:focus-visible)') && !li.closest('.is-dismissed');

    const markToggles = (root) => {
      root.querySelectorAll('.multi-dropdown-toggle:not([aria-expanded])').forEach((t) => t.setAttribute('aria-expanded', 'false'));
    };

    const place = (menu) => {
      menu.classList.remove(...FLAGS);
      if (!wide.matches) return;
      const parentPanel = menu.parentElement && menu.parentElement.closest('.multi-dropdown-menu');
      // a level inside a scrolling or in-place panel opens in place (critical.css); nothing to measure
      if (parentPanel && parentPanel.closest('.is-scroll, .is-inline')) return;
      const vw = document.documentElement.clientWidth;
      const vh = window.innerHeight;
      const g = gutter();
      let r = menu.getBoundingClientRect();
      if (!parentPanel) {
        // level 2: below its item, left-aligned; right-aligned when the left alignment would cross the right edge
        if (r.right > vw - g) {
          const leftAligned = r;
          menu.classList.add('is-flip-x');
          r = menu.getBoundingClientRect();
          if (r.left < g && (vw - leftAligned.left) > r.right) {
            menu.classList.remove('is-flip-x');
            r = leftAligned;
          }
        }
        if (r.bottom > vh - g) menu.classList.add('is-scroll');
        return;
      }
      // level 3 and deeper: to the right of the parent panel, else to the left, else in place
      if (r.right > vw - g) {
        menu.classList.add('is-flip-x');
        r = menu.getBoundingClientRect();
        if (r.left < g) {
          menu.classList.remove('is-flip-x');
          menu.classList.add('is-inline');
          // the parent panel just grew: it may need to scroll now
          const pr = parentPanel.getBoundingClientRect();
          if (pr.bottom > vh - g) parentPanel.classList.add('is-scroll');
          return;
        }
      }
      if (r.bottom > vh - g) {
        menu.classList.add('is-flip-y');
        r = menu.getBoundingClientRect();
        if (r.top < g) {
          // fits on neither side: the side with more room, scrolling (it always holds half the viewport)
          const item = menu.parentElement.getBoundingClientRect();
          if (vh - item.top >= item.bottom) menu.classList.remove('is-flip-y');
          menu.classList.add('is-scroll');
        }
      }
    };

    const placeItem = (li) => {
      const menu = li && li.querySelector(':scope > .multi-dropdown-menu');
      if (menu) place(menu);
      placed.add(li);
    };

    let pending = 0;
    const sync = () => {
      if (pending) return;
      pending = requestAnimationFrame(() => {
        pending = 0;
        nav.querySelectorAll('li.multi-dropdown').forEach((li) => {
          if (li.classList.contains('is-dismissed') && !li.matches(':hover, :has(:focus-visible)')) li.classList.remove('is-dismissed');
          const open = isOpen(li);
          if (!open) placed.delete(li);
          if (!wide.matches) return; // the collapsed menu sets aria-expanded on its click toggles
          const t = li.querySelector(':scope > .multi-dropdown-toggle');
          if (t) t.setAttribute('aria-expanded', open ? 'true' : 'false');
        });
      });
    };

    const enter = (e) => {
      const li = e.target.closest && e.target.closest('li.multi-dropdown');
      if (li && nav.contains(li) && wide.matches && !li.classList.contains('is-dismissed')) {
        // the items this one sits in first, then this one; a panel already open is not measured again, so a
        // panel scrolled inside keeps its scroll position
        const chain = [];
        for (let el = li; el && nav.contains(el); el = el.parentElement.closest('li.multi-dropdown')) chain.unshift(el);
        chain.forEach((el) => { if (!placed.has(el)) placeItem(el); });
      }
      sync();
    };
    nav.addEventListener('pointerover', enter, { passive: true });
    nav.addEventListener('focusin', enter);
    nav.addEventListener('pointerout', sync, { passive: true });
    nav.addEventListener('focusout', sync);

    document.addEventListener('keydown', (e) => {
      if ((e.key !== 'Escape' && e.key !== 'Esc') || !wide.matches) return;
      const open = [...nav.querySelectorAll('li.multi-dropdown')].filter(isOpen);
      if (!open.length) return;
      open.forEach((li) => li.classList.add('is-dismissed'));
      const top = open[0].closest('.navbar-nav > li');
      const link = top && top.querySelector(':scope > a');
      if (link && top.contains(document.activeElement) && document.activeElement !== link) link.focus();
      sync();
    });

    // on resize, the open panels are measured again, top-down
    let resizing = 0;
    window.addEventListener('resize', () => {
      if (resizing) return;
      resizing = requestAnimationFrame(() => {
        resizing = 0;
        placed.clear();
        nav.querySelectorAll('li.multi-dropdown').forEach((li) => { if (isOpen(li)) placeItem(li); });
        sync();
      });
    }, { passive: true });
    const onCross = () => {
      placed.clear();
      nav.querySelectorAll('.multi-dropdown-menu').forEach((m) => m.classList.remove(...FLAGS));
      nav.querySelectorAll('.is-dismissed').forEach((li) => li.classList.remove('is-dismissed'));
    };
    if (wide.addEventListener) wide.addEventListener('change', onCross); else if (wide.addListener) wide.addListener(onCross);

    markToggles(nav);
    // the submenus arrive later from navmenu/sub (GB.navMenu): give their toggles aria-expanded too
    if ('MutationObserver' in window) new MutationObserver(() => markToggles(nav)).observe(nav, { childList: true, subtree: true });
  };

  // scroll to top
  GB.scrollToTop = () => {
    const trigger = document.getElementById("scroll-to-top");

    const goTop = () => {
      const scrollPosition = window.scrollY;

      if (scrollPosition >= 10) {
        setTimeout(function () {
          window.scrollTo(0, scrollPosition - 30);
          goTop();
        }, 5);
      }
    };

    trigger.addEventListener("click", goTop);
  };

  // Theme switcher in the header dropdown: Pink, Dark, Orange, Blue
  GB.initThemeSwitch = () => {
    const items = document.querySelectorAll('.theme-item[data-theme]');
    if (!items.length) return;

    items.forEach((item) => {
      item.addEventListener('click', (e) => {
        e.preventDefault();
        const theme = item.getAttribute('data-theme');
        if (theme) {
          if (theme === 'default') {
            localStorage.removeItem('siteTheme');
            document.documentElement.removeAttribute('data-theme');
          } else {
            localStorage.setItem('siteTheme', theme);
            document.documentElement.setAttribute('data-theme', theme);
          }
        }
      });
    });
  };

  // Hero/screenshot slider with Splide. Mount the 3 design slides upfront so
  // images render immediately, then append CMS slides in small idle chunks.
  GB.initHeroSlider = () => {
    if (typeof window.Splide !== 'function') return;
    const el = document.querySelector('.hero-slider');
    if (!el) return;

    const list = el.querySelector('.splide__list');
    const designSlides = list ? Array.from(list.children).filter((n) => n.classList && n.classList.contains('splide__slide')) : [];
    const designCount = designSlides.length || 3;
    const cmsTemplate = document.getElementById('hero-cms-slides');

    const splide = new window.Splide(el, {
      type: 'slide',
      autoplay: true,
      rewind: true,
      interval: 5000,
      pauseOnHover: true,
      arrows: true,
      pagination: '.hero-slider-controls',
      speed: 600,
      easing: 'cubic-bezier(0.25, 1, 0.5, 1)'
    });

    // Add slide nodes in small chunks (up to 3 per idle callback) to stay under 50 ms.
    const addSlidesInChunks = (slides, onDone, chunkSize = 3) => {
      let i = 0;
      const addNext = (deadline) => {
        if (i >= slides.length) {
          if (typeof onDone === 'function') onDone();
          return;
        }
        const batch = [];
        while (i < slides.length && batch.length < chunkSize && (!deadline || deadline.timeRemaining() > 0)) {
          batch.push(slides[i]);
          i += 1;
        }
        if (batch.length) {
          splide.add(batch.length === 1 ? batch[0] : batch);
        }
        if (i < slides.length) {
          if ('requestIdleCallback' in window) {
            requestIdleCallback(addNext);
          } else {
            setTimeout(addNext, 16);
          }
        } else if (typeof onDone === 'function') {
          onDone();
        }
      };
      if ('requestIdleCallback' in window) {
        requestIdleCallback(addNext);
      } else {
        setTimeout(addNext, 0);
      }
    };

    const preloadAdjacent = (newIndex) => {
      const slides = splide.Components.Elements?.slides || [];
      // Only the active and immediately upcoming slide need to be ready.
      // Earlier/later slides are already resolved or can stay lazy.
      [-1, 0, 1].forEach((offset) => {
        const slide = slides[newIndex + offset];
        if (!slide) return;
        const isActive = offset === 0;
        const isNext = offset === 1;
        slide.querySelectorAll('img').forEach((img) => {
          img.loading = 'eager';
          img.setAttribute('loading', 'eager');
          // Decode the active slide synchronously so it is ready for LCP/current view.
          // Adjacent slides can decode asynchronously in the background.
          img.decoding = isActive ? 'sync' : 'async';
          img.setAttribute('decoding', isActive ? 'sync' : 'async');
          // Keep active and the upcoming slide at high priority; others at low.
          img.fetchPriority = isActive || isNext ? 'high' : 'low';
          img.setAttribute('fetchpriority', isActive || isNext ? 'high' : 'low');
          if (isActive && img.decode) {
            img.decode().catch(() => {});
          }
        });
      });
    };

    let cmsAdded = false;
    const addCmsSlides = () => {
      if (cmsAdded || !cmsTemplate) return;
      cmsAdded = true;
      const slides = Array.from(cmsTemplate.content.children)
        .filter((n) => n.classList && n.classList.contains('splide__slide'))
        .map((n) => document.importNode(n, true));
      if (!slides.length) return;
      addSlidesInChunks(slides, () => {
        if (cmsTemplate.parentNode) cmsTemplate.parentNode.removeChild(cmsTemplate);
      });
    };

    splide.on('moved', (newIndex) => {
      if (!cmsAdded && newIndex === designCount - 1) {
        requestAnimationFrame(addCmsSlides);
      }
    });

    // Preload the slide that is about to become active so it is decoded
    // before the transition, not after.
    splide.on('move', (newIndex) => {
      preloadAdjacent(newIndex);
    });

    splide.mount();

    // Preload the initial active slide immediately so it decodes ASAP.
    // Adjacent slides are still prepared but without forcing decode on the main thread.
    preloadAdjacent(splide.index || 0);
  };

  // Legacy hero-list carousel on community pages (was Owl Carousel, now Splide)
  GB.initCommunitySlider = () => {
    if (typeof window.Splide !== 'function') return;
    const el = document.querySelector('.hero_list');
    if (!el || el.classList.contains('is-initialized') || el.classList.contains('splide')) return;

    // Splide needs a track/list structure; wrap the existing hero-area slides.
    const slides = Array.from(el.children).filter((n) => n.nodeType === 1);
    if (!slides.length) return;

    const track = document.createElement('div');
    track.className = 'splide__track';
    const list = document.createElement('div');
    list.className = 'splide__list';

    slides.forEach((slide) => {
      slide.classList.add('splide__slide');
      list.appendChild(slide);
    });

    track.appendChild(list);
    el.appendChild(track);
    el.classList.add('splide');

    const splide = new window.Splide(el, {
      type: 'loop',
      autoplay: true,
      interval: 8000,
      speed: 800,
      pauseOnHover: true,
      arrows: true,
      pagination: false,
      perPage: 1,
      perMove: 1,
      easing: 'cubic-bezier(0.25, 1, 0.5, 1)'
    });

    splide.mount();
  };

  // Tech / app scrollers with Splide (auto-scroll extension if available)
  // Mount only when near the viewport to avoid forced reflows during initial paint.
  GB.initAppScroller = () => {
    if (typeof window.Splide !== 'function') return;

    const autoScrollExt = window.splide?.Extensions?.AutoScroll;

    const mount = (el) => {
      const options = {
        type: 'loop',
        autoplay: !autoScrollExt,
        interval: 4000,
        pauseOnHover: true,
        arrows: true,
        pagination: false,
        perPage: 3,
        perMove: 1,
        gap: '1.5rem',
        speed: 500,
        easing: 'cubic-bezier(0.25, 1, 0.5, 1)',
        mediaQuery: 'min',
        breakpoints: {
          0: { perPage: 1, gap: '2rem' },
          768: { perPage: 2, gap: '1.5rem' },
          992: { perPage: 3, gap: '1.5rem' }
        }
      };

      if (autoScrollExt) {
        options.autoScroll = { speed: 0.6, pauseOnHover: true };
      }

      const splide = new window.Splide(el, options);

      if (autoScrollExt) {
        splide.mount({ AutoScroll: autoScrollExt });
      } else {
        splide.mount();
      }
    };

    if ('IntersectionObserver' in window) {
      const observer = new IntersectionObserver((entries, obs) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            requestAnimationFrame(() => {
              mount(entry.target);
              obs.unobserve(entry.target);
            });
          }
        });
      }, { rootMargin: '100px 0px 100px 0px' });

      document.querySelectorAll('.app-scroller').forEach((el) => observer.observe(el));
    } else {
      document.querySelectorAll('.app-scroller').forEach(mount);
    }
  };

  // Lazy-load video poster images until the videos are near the viewport
  GB.initLazyVideos = () => {
    if (!('IntersectionObserver' in window)) return;
    const observer = new IntersectionObserver((entries, obs) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          const video = entry.target;
          const poster = video.dataset.poster;
          if (poster) {
            video.poster = poster;
            video.removeAttribute('data-poster');
          }
          obs.unobserve(video);
        }
      });
    }, { rootMargin: '0px' });
    document.querySelectorAll('video.js-lazy-video[data-poster]').forEach((video) => observer.observe(video));
  };

  // Click/keyboard play-pause for videos with a js-video-trigger overlay
  // Wrap videos only when near the viewport to avoid forced reflows during initial paint.
  GB.initVideoTriggers = () => {
    const setPoster = (video) => {
      const poster = video.dataset.poster;
      if (poster && !video.poster) {
        video.poster = poster;
        video.removeAttribute('data-poster');
      }
    };

    const updateLabel = (video) => {
      video.setAttribute('aria-label', video.paused ? 'Play video' : 'Pause video');
    };

    const toggle = (video, wrapper) => {
      setPoster(video);
      if (video.preload === 'none') {
        video.preload = 'metadata';
      }
      if (video.paused || video.ended) {
        video.play().catch(() => {});
      } else {
        video.pause();
      }
    };

    const wrapVideo = (video) => {
      const wrapper = document.createElement('div');
      wrapper.className = 'video-wrapper';
      if (video.style.cssText) {
        wrapper.style.cssText = video.style.cssText;
        video.style.cssText = '';
      }
      video.parentNode.insertBefore(wrapper, video);
      wrapper.appendChild(video);

      const overlay = document.createElement('div');
      overlay.className = 'play-overlay';
      overlay.setAttribute('aria-hidden', 'true');
      overlay.innerHTML = '<i class="fa-solid fa-play"></i>';
      wrapper.appendChild(overlay);

      if (!video.hasAttribute('tabindex')) {
        video.setAttribute('tabindex', '0');
      }
      if (!video.hasAttribute('aria-label')) {
        video.setAttribute('aria-label', 'Play video');
      }

      video.addEventListener('click', (e) => {
        e.preventDefault();
        toggle(video, wrapper);
      });

      video.addEventListener('keydown', (e) => {
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          toggle(video, wrapper);
        }
      });

      video.addEventListener('play', () => { updateLabel(video); wrapper.classList.add('is-playing'); });
      video.addEventListener('pause', () => { updateLabel(video); wrapper.classList.remove('is-playing'); });
      video.addEventListener('ended', () => { updateLabel(video); wrapper.classList.remove('is-playing'); });
    };

    document.querySelectorAll('video.js-video-trigger').forEach(wrapVideo);
  };

  // YouTube facade: load the iframe only when the user clicks the thumbnail
  GB.initYouTubeFacade = () => {
    document.querySelectorAll('.youtube-facade').forEach((facade) => {
      const play = () => {
        const id = facade.dataset.videoId;
        if (!id) return;
        const iframe = document.createElement('iframe');
        iframe.width = '860';
        iframe.height = '665';
        iframe.loading = 'lazy';
        iframe.src = 'https://www.youtube-nocookie.com/embed/' + encodeURIComponent(id) + '?autoplay=1&rel=0';
        iframe.title = 'YouTube video player';
        iframe.frameBorder = '0';
        iframe.setAttribute('allow', 'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share');
        iframe.setAttribute('referrerpolicy', 'strict-origin-when-cross-origin');
        iframe.setAttribute('allowfullscreen', '');
        iframe.className = 'youtube-facade';
        iframe.style.cssText = '';
        facade.replaceWith(iframe);
      };
      facade.addEventListener('click', play);
      facade.addEventListener('keydown', (e) => {
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          play();
        }
      });
    });
  };

  // window on load
  document.addEventListener("DOMContentLoaded", () => {
    GB.narrowStyles();
    GB.navbarToggle();
    GB.dropdown();
    GB.multiDropdown();
    GB.navMenu();
    GB.subMenus();
    GB.scrollToTop();
    GB.initYouTubeFacade();
    GB.initThemeSwitch();

    // Wait until after the first paint to run layout-dependent initializers.
    // Split them so no single long task blocks the main thread.
    const scheduleIdle = (fn) => {
      if ('requestIdleCallback' in window) {
        requestIdleCallback(fn, { timeout: 2000 });
      } else {
        setTimeout(fn, 0);
      }
    };

    requestAnimationFrame(() => {
      requestAnimationFrame(() => {
        scheduleIdle(GB.initHeroSlider);
        scheduleIdle(GB.initLazyVideos);
        scheduleIdle(GB.initVideoTriggers);
        if (typeof GB.initAppScroller === 'function') {
          scheduleIdle(GB.initAppScroller);
        }
        if (typeof GB.initCommunitySlider === 'function') {
          scheduleIdle(GB.initCommunitySlider);
        }
      });
    });
  });

  // Fallback for hero slides whose WebP alias URL was constructed from the original PNG
  document.querySelectorAll("img.hero-img[data-fallback]").forEach((img) => {
    img.addEventListener("error", () => {
      const fb = img.dataset.fallback;
      if (fb && img.src !== fb) img.src = fb;
    });
  });
})();
