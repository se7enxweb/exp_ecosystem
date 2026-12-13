# exp_ecosystem

The `exp_ecosystem` extension is the theme of [exponential.earth](https://exponential.earth/).
It provides the site's designs (`exp2027` is the active one), templates, stylesheets,
JavaScript, images and videos, together with the extension's settings, modules,
classes, cron jobs and command line scripts.

Version: 0.5.2 (see `ezinfo.php`).

## Installation

Place the extension in `extension/exp_ecosystem` of an Exponential installation and
activate it in `settings/override/site.ini.append.php`:

```ini
[ExtensionSettings]
ActiveExtensions[]=exp_ecosystem
```

Then regenerate the autoloads and clear the caches:

```bash
php bin/php/ezpgenerateautoloads.php -e
php bin/php/ezcache.php --clear-all
```

## Generated data

A few data files are written on the live site by scheduled jobs and are not
kept in this repository:

- `design/exp2027/data/catalog-report.json` and `design/exp2027/data/statuses.json`
  (the projects catalog, see `bin/php/generate_about_projects_catalog.php`)
- `design/exp2027/javascript/github-activity.json` (recent GitHub activity)

## Tests

`tests/mobile_nav_reachability.py` proves that the collapsed (mobile) header menu works on
phones: on 360x640, 375x667, 390x844, 412x915 and 844x390, in Chromium (Android Chrome) and
WebKit (iOS Safari) with touch, every menu item and submenu item can be scrolled to and tapped,
the open menu ends above the bottom of the visible screen and scrolls itself, a touch swipe
reaches the last item without moving the page behind, Escape and the toggle close the menu,
and keyboard focus stays in the open menu.

```bash
python3 tests/mobile_nav_reachability.py --url https://exponential.earth/
python3 tests/mobile_nav_reachability.py --origin <node IP>   # one node behind the CDN
```

It needs Playwright for Python with chromium and webkit (`python3 -m playwright install
chromium webkit`, or the `mcr.microsoft.com/playwright/python` image with the playwright
package installed). It prints PASS/FAIL per engine and viewport and exits non-zero on a failure.

## License

GNU General Public License v2, as stated in `ezinfo.php`.

Copyright (C) 1999 - 2014 Brookins Consulting and 2007 Damien POBEL.
