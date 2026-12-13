<?php /* #?ini charset="utf-8"?

# exponential.earth: the Download Statistics page (full/download_statistics.tpl, /download/statistics) shows every
# se7enxweb package on Packagist and npm through the extension exppackagestats. The figures are fetched every
# 6 hours by the timer on the serving node (extension/exppackagestats/bin/php/refresh.php) and kept in ezsite_data.

[npmSettings]
Maintainer=se7enxweb

[packagistSettings]
Vendor=se7enxweb
# old names, abandoned in favour of the Exponential ones; not listed on the page (as before)
ExcludePackages[]
ExcludePackages[]=se7enxweb/ezpublish-legacy-installer
ExcludePackages[]=se7enxweb/ezpublish
ExcludePackages[]=se7enxweb/ezpublishbasic

[JsonSettings]
# the URL wildcard download/statistics/*.json -> exppackagestats/json/{1} serves these
PublicURL=/download/statistics/%s.json

*/ ?>
