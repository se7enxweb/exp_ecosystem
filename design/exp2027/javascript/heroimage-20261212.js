/* Home page hero image (templates/parts/hero_image.tpl), 2026-12-02: opens the screenshot full size in an overlay
   built from Bootstrap's modal classes (the site loads Bootstrap's CSS, not its JavaScript). Closes with the X, the
   Escape key or a click on the backdrop; focus moves to the X, stays inside while open, and returns to the link. */
/* 2026-12-12: the overlay carries the hidden attribute while closed, so its full-size image (loading=lazy) is never
   fetched before it is opened, even while a phone has not applied the stylesheets yet. */
(function () {
  'use strict';

  function init() {
    var trigger = document.querySelector('.js-hero-zoom');
    var modal = document.getElementById('heroImageModal');
    if (!trigger || !modal) return;
    var closeBtn = modal.querySelector('.js-hero-zoom-close');
    var backdrop = null;
    var lastFocus = null;

    function open(e) {
      if (e) e.preventDefault();
      lastFocus = document.activeElement;
      backdrop = document.createElement('div');
      backdrop.className = 'modal-backdrop fade opacity-75';
      document.body.appendChild(backdrop);
      document.body.classList.add('modal-open');
      modal.hidden = false;
      modal.classList.add('d-block');
      modal.removeAttribute('aria-hidden');
      trigger.setAttribute('aria-expanded', 'true');
      // next frame: let the display change apply so the fade runs
      requestAnimationFrame(function () {
        backdrop.classList.add('show');
        modal.classList.add('show');
        closeBtn.focus();
      });
      document.addEventListener('keydown', onKey);
    }

    function close() {
      if (!modal.classList.contains('show')) return;
      modal.classList.remove('show', 'd-block');
      modal.hidden = true;
      modal.setAttribute('aria-hidden', 'true');
      trigger.setAttribute('aria-expanded', 'false');
      document.body.classList.remove('modal-open');
      if (backdrop && backdrop.parentNode) backdrop.parentNode.removeChild(backdrop);
      backdrop = null;
      document.removeEventListener('keydown', onKey);
      (lastFocus && lastFocus.focus ? lastFocus : trigger).focus();
    }

    function onKey(e) {
      if (e.key === 'Escape') {
        e.preventDefault();
        close();
      } else if (e.key === 'Tab') {
        // the X is the only control inside the overlay: keep focus on it
        e.preventDefault();
        closeBtn.focus();
      }
    }

    trigger.setAttribute('aria-expanded', 'false');
    trigger.addEventListener('click', open);
    closeBtn.addEventListener('click', close);
    modal.addEventListener('click', function (e) {
      // a click anywhere but on the picture itself closes (the backdrop and the empty space around the image)
      if (!e.target.closest('img')) close();
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
