/*
 * Copy buttons for code blocks: <button class="sc-copy" data-copy="#id"> copies the text of the element #id.
 * Uses the Clipboard API, with a hidden text area as fallback for older browsers and plain http. The button says
 * "Copied" for two seconds; without JavaScript the commands stay selectable by hand. data-copy-plain on the button
 * copies the text exactly, without the closing line break (user names and passwords of the demo page).
 */
(function () {
    'use strict';

    function fallback(text) {
        var area = document.createElement('textarea');
        area.value = text;
        area.setAttribute('readonly', '');
        area.className = 'sc-copy-buffer';
        document.body.appendChild(area);
        area.select();
        var ok = false;
        try { ok = document.execCommand('copy'); } catch (e) { ok = false; }
        document.body.removeChild(area);
        return ok;
    }

    function done(button, ok) {
        var label = button.textContent;
        button.textContent = ok ? 'Copied' : 'Select and copy';
        button.classList.toggle('is-copied', ok);
        window.setTimeout(function () {
            button.textContent = label;
            button.classList.remove('is-copied');
        }, 2000);
    }

    document.addEventListener('click', function (event) {
        var button = event.target.closest ? event.target.closest('.sc-copy[data-copy]') : null;
        if (!button) { return; }
        var source = document.querySelector(button.getAttribute('data-copy'));
        if (!source) { return; }
        var text = source.textContent.replace(/\s+$/, '') + (button.hasAttribute('data-copy-plain') ? '' : '\n');
        if (navigator.clipboard && window.isSecureContext) {
            navigator.clipboard.writeText(text).then(function () { done(button, true); }, function () { done(button, fallback(text)); });
        } else {
            done(button, fallback(text));
        }
    });
}());
