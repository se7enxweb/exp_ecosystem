# ezecosystem

The `ezecosystem` extension is the theme of [exponential.earth](https://exponential.earth/).
It provides the site's designs (`ezpl` is the active one), templates, stylesheets,
JavaScript, images and videos, together with the extension's settings, modules,
classes, cron jobs and command line scripts.

Version: 0.5.2 (see `ezinfo.php`).

## Installation

Place the extension in `extension/ezecosystem` of an Exponential installation and
activate it in `settings/override/site.ini.append.php`:

```ini
[ExtensionSettings]
ActiveExtensions[]=ezecosystem
```

Then regenerate the autoloads and clear the caches:

```bash
php bin/php/ezpgenerateautoloads.php -e
php bin/php/ezcache.php --clear-all
```

## Generated data

A few data files are written on the live site by scheduled jobs and are not
kept in this repository:

- `design/ezpl/data/catalog-report.json` and `design/ezpl/data/statuses.json`
  (the projects catalog, see `bin/php/generate_about_projects_catalog.php`)
- `design/ezpl/javascript/github-activity.json` (recent GitHub activity)

## License

GNU General Public License v2, as stated in `ezinfo.php`.

Copyright (C) 1999 - 2014 Brookins Consulting and 2007 Damien POBEL.
