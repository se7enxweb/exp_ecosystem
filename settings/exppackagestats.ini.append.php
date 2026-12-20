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

[ReleaseSettings]
# platform.exponential.earth/download (and exp_latest tags in any page): the newest release of every line of every
# se7enxweb package, built every 15 minutes by the timer xsh-site-release-cards (bin/php/releases.php). Packages,
# lines and "latest" are found by themselves; only overrides are kept here. A repository can name its own family
# with composer.json extra.exponential.family (and a line with extra.exponential.line); that beats the rules below.
Enabled=enabled
GitHubTokenSecret=appstore_github_token
FamilyOrder[]
FamilyOrder[]=dxp;Exponential Platform DXP
FamilyOrder[]=legacy;Exponential Platform Legacy
FamilyOrder[]=nexus;Exponential Platform Nexus
FamilyOrder[]=platform;Exponential Platform 3.2
FamilyOrder[]=synergy;7x Synergy
FamilyOrder[]=bridge;Legacy Bridge
FamilyOrder[]=layouts;Exponential Platform Layouts
FamilyOrder[]=find;Exponential Find
FamilyOrder[]=kernel;Exponential
FamilyOrder[]=platform-packages;Platform packages
FamilyOrder[]=components;Exponential Components
FamilyOrder[]=extensions;Extensions
FamilyOrder[]=projects;Projects and starters
FamilyOrder[]=libraries;Libraries and forks
# platform.exponential.earth/download (full/platform_download.tpl): families shown as cards, then families shown as
# compact collapsed tables (many packages each)
CardFamilies[]
CardFamilies[]=dxp
CardFamilies[]=legacy
CardFamilies[]=nexus
CardFamilies[]=platform
CardFamilies[]=synergy
CardFamilies[]=bridge
CardFamilies[]=layouts
CardFamilies[]=find
CardFamilies[]=kernel
CompactFamilies[]
CompactFamilies[]=platform-packages
CompactFamilies[]=components
CompactFamilies[]=libraries
FamilyRules[]
FamilyRules[]=se7enxweb/exponential-platform-dxp;dxp
FamilyRules[]=se7enxweb/exponential-platform-dxp-skeleton;dxp
FamilyRules[]=se7enxweb/exponential-platform-v4x-dxp-skeleton;dxp
FamilyRules[]=se7enxweb/exponential-platform-legacy;legacy
FamilyRules[]=se7enxweb/exponential-platform-nexus;nexus
FamilyRules[]=se7enxweb/exponential-platform;platform
FamilyRules[]=se7enxweb/synergy;synergy
FamilyRules[]=se7enxweb/symfony-*;synergy
FamilyRules[]=se7enxweb/legacy-bridge;bridge
FamilyRules[]=se7enxweb/ibexa-legacy-bridge;bridge
FamilyRules[]=se7enxweb/site-legacy-bundle;bridge
FamilyRules[]=se7enxweb/exponential-legacy-installer;bridge
FamilyRules[]=se7enxweb/layouts-*;layouts
FamilyRules[]=se7enxweb/content-browser*;layouts
FamilyRules[]=se7enxweb/exp_find*;find
FamilyRules[]=se7enxweb/exponential;kernel
FamilyRules[]=se7enxweb/exponential-platform-dxp-*;platform-packages
FamilyRules[]=se7enxweb/ezplatform-*;platform-packages
FamilyRules[]=se7enxweb/expcomponents*;components
# inside a family: the metapackage and the projects before their skeletons, Synergy before its single components
PackageOrder[]
PackageOrder[]=se7enxweb/exponential-platform-dxp
PackageOrder[]=se7enxweb/exponential-platform-dxp-skeleton
PackageOrder[]=se7enxweb/exponential-platform-v4x-dxp-skeleton
PackageOrder[]=se7enxweb/synergy
PackageOrder[]=se7enxweb/legacy-bridge
PackageOrder[]=se7enxweb/layouts-core
PackageOrder[]=se7enxweb/exp_find
PackageNames[]
PackageNames[]=se7enxweb/exponential-platform-dxp;Exponential Platform DXP (metapackage)
PackageNames[]=se7enxweb/exponential-platform-dxp-skeleton;DXP project skeleton
PackageNames[]=se7enxweb/exponential-platform-v4x-dxp-skeleton;DXP 4.6 project skeleton
PackageNames[]=se7enxweb/exponential-platform-legacy;Exponential Platform Legacy
PackageNames[]=se7enxweb/exponential-platform-nexus;Exponential Platform Nexus
PackageNames[]=se7enxweb/exponential-platform;Exponential Platform 3.2
PackageNames[]=se7enxweb/synergy;7x Synergy
PackageNames[]=se7enxweb/legacy-bridge;Legacy Bridge
PackageNames[]=se7enxweb/exp_find;Exponential Find
PackageNames[]=se7enxweb/layouts-core;Exponential Platform Layouts
LineNames[]
LineNames[]=se7enxweb/exponential-platform-dxp 6.0;6.x (DXP v3.0)
LineNames[]=se7enxweb/exponential-platform-dxp 1.5;6.x with Legacy Bridge
LineNames[]=se7enxweb/exponential-platform-dxp 0.0;DXP v2 (5.x)
LineNames[]=se7enxweb/exponential-platform-dxp 4.6;4.6
LineNames[]=se7enxweb/exponential-platform-dxp 1.2;4.6 with Legacy Bridge
LineNames[]=se7enxweb/exponential-platform-dxp 3.3;3.3
LineNames[]=se7enxweb/exponential-platform-dxp 2.5;2.5
LineNames[]=se7enxweb/exponential-platform-dxp-skeleton 3.0;6.x (DXP v3.0)
LineNames[]=se7enxweb/exponential-platform-dxp-skeleton 2.0;DXP v2 (5.x)
LineNames[]=se7enxweb/exponential-platform-v4x-dxp-skeleton 1.0;4.6
LineNames[]=se7enxweb/exponential-platform-nexus 6.0;Nexus 6
LineNames[]=se7enxweb/exponential-platform-nexus 2.5;Nexus 2.5 (master)
LineNames[]=se7enxweb/exponential-platform-legacy 6.0;Legacy 6
# Checked 2026-12-20 with Composer: these releases install on PHP 7.4 (not on PHP 8.x); the note ends with the next
# release of the line
LineNotes[]
LineNotes[]=se7enxweb/exponential-platform-dxp 2.5@v2.5.32.1;Installs on PHP 7.4
LineNotes[]=se7enxweb/exponential-platform-legacy 2.5@v2.5.0.11;Installs on PHP 7.4
# owner 2026-12-20: Exponential Find installs with ^ (composer require se7enxweb/exp_find:^3.0.21); its date-style
# upstream tags (v2017.12.0.1 and older) are left out by DateLines=ignore (the extension's default)
Constraints[]
Constraints[]=se7enxweb/exp_find;^
# the old names the download statistics leave out too, and the reference repository (never installed by users)
HiddenPackages[]
HiddenPackages[]=se7enxweb/ezpublish-legacy-installer
HiddenPackages[]=se7enxweb/ezpublish
HiddenPackages[]=se7enxweb/ezpublishbasic
HiddenPackages[]=se7enxweb/oss
# the first DXP 4.6 skeleton line (0.0.0.x); 4.6 projects use se7enxweb/exponential-platform-v4x-dxp-skeleton
HiddenLines[]
HiddenLines[]=se7enxweb/exponential-platform-dxp-skeleton 0.0
# 2026-12-20: these releases do not install yet (Composer on PHP 7.4 and 8.5, security blocking on): the 3.3
# metapackage v3.3.44.1 (a 7x package it requires still asks for Symfony 3.4), Nexus 1.0.0.13 and v2.5.0.11 (PHP 7
# packages, PHP 8 required), the 5.x skeleton v2.0.0.9 (installs development branches). "@version" keeps each line
# hidden only while that release is its newest: the fixed release shows by itself.
HiddenLines[]=se7enxweb/exponential-platform-dxp 3.3@v3.3.44.1
HiddenLines[]=se7enxweb/exponential-platform-nexus 1.0@1.0.0.13
HiddenLines[]=se7enxweb/exponential-platform-nexus 2.5@v2.5.0.11
HiddenLines[]=se7enxweb/exponential-platform-dxp-skeleton 2.0@v2.0.0.9

[WizardSettings]
# exppackagestats 1.0.2: the installations section shows the one store of every install path, kept by expinstaller
# behind install.exponential.earth/api/v1/telemetry (2026-12-13); the old /download/statistics/setup-wizard
# receiver answers 410
ViewSiteData=expinstaller_runs_view

[JsonSettings]
# the URL wildcard download/statistics/*.json -> exppackagestats/json/{1} serves these
PublicURL=/download/statistics/%s.json

*/ ?>
