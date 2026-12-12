{if is_unset( $load_css_file_list )}
    {def $load_css_file_list = true()}
{/if}
{*
'core.css',
                      'debug.css',
                      'pagelayout.css',
                      'content.css',
                      'websitetoolbar.css',


*}

{* Critical CSS (stylesheets/critical-<date>.css; a new dated name for every change, since browsers keep it a year and asset links take no ?v=): render-blocking so the first paint stays stable, but a cached file of its
   own rather than about 22 KB inline before the content of every page. *}
<link rel="stylesheet" href={"stylesheets/critical-20261202b.css"|ezdesign} />

{* Preload the small subset icon fonts so they are ready before the icon CSS applies, avoiding layout shift *}
<link rel="preload" as="font" type="font/woff2" fetchpriority="low" crossorigin="anonymous" href={"stylesheets/libs/bootstrap/fonts/bootstrap-icons-subset.woff2"|ezdesign(no)} />
<link rel="preload" as="font" type="font/woff2" fetchpriority="low" crossorigin="anonymous" href={"stylesheets/libs/fontawesome/webfonts/fa-solid-900-subset.woff2"|ezdesign(no)} />
<link rel="preload" as="font" type="font/woff2" fetchpriority="low" crossorigin="anonymous" href={"stylesheets/libs/fontawesome/webfonts/fa-brands-400-subset.woff2"|ezdesign(no)} />

{* The packed stylesheet also carries the page anchors' stylesheet when they are packed (pagelayout.tpl,
   $anchors_packed) and, last, the print rules (ezpl-print.css, all inside @media print). *}
{def $css_files = ezcssfiles( array( ezini( 'StylesheetSettings', 'CSSFileList', 'design.ini' ),
                      ezini( 'StylesheetSettings', 'FrontendCSSFileList', 'design.ini' ),
                      cond( and( is_set( $anchors_packed ), $anchors_packed ), array( 'ezpl-anchors-2026-12-09.css' ), array() ),
                      'ezpl-print.css' ), 3, false() )}
{foreach $css_files as $css_url}
    {if $css_url|ne('')}
    {* Preload the stylesheet so it is ready before the non-blocking mobile link needs it (keeps LCP fast without blocking FCP). *}
    <link rel="preload" as="style" fetchpriority="high" href="{$css_url}" />
    {* Render-blocking on desktop so the full layout can be painted in one pass; print-onload fallback for mobile to keep FCP fast. *}
    <link rel="stylesheet" href="{$css_url}" media="screen and (min-width: 992px)" fetchpriority="high" />
    <link rel="stylesheet" href="{$css_url}" media="print" fetchpriority="low" onload="this.onload=null; if (window.matchMedia &amp;&amp; window.matchMedia('(max-width: 991px)').matches) this.media='all';" />
    <noscript><link rel="stylesheet" href="{$css_url}" /></noscript>
    {/if}
{/foreach}
{undef $css_files}

{* Bootstrap Icons subset — only the ~40 icons actually used on the site. *}
<link rel="stylesheet" href={"stylesheets/libs/bootstrap/bootstrap-icons-subset.css"|ezdesign} media="print" fetchpriority="low" onload="this.onload=null;this.media='all'" />
<noscript><link rel="stylesheet" href={"stylesheets/libs/bootstrap/bootstrap-icons-subset.css"|ezdesign} /></noscript>

{* Font Awesome subset — only the ~30 icons actually used on the site. *}
<link rel="stylesheet" href={"stylesheets/libs/fontawesome/css/all-subset.min.css"|ezdesign} media="print" onload="this.onload=null;this.media='all'" />
<noscript><link rel="stylesheet" href={"stylesheets/libs/fontawesome/css/all-subset.min.css"|ezdesign} /></noscript>

{*if $load_css_file_list}
  {ezcss_load( array(
                      ezini( 'StylesheetSettings', 'CSSFileList', 'design.ini' ),
                      ezini( 'StylesheetSettings', 'FrontendCSSFileList', 'design.ini' ) )}}
{else}
  {ezcss_load( array( 'core.css',
                      'debug.css',
                      'pagelayout.css',
                      'content.css',
                      'websitetoolbar.css' )}}
{/if*}

{*<link rel="stylesheet" type="text/css" href={ezini('StylesheetSettings','ClassesCSS','design.ini')|ezroot()} />
<link rel="stylesheet" type="text/css" href={ezini('StylesheetSettings','SiteCSS','design.ini')|ezroot()} />*}
<!-- IE conditional comments; for bug fixes for different IE versions -->
<!--[if IE 5]>     <style type="text/css"> @import url({"stylesheets/browsers/ie5.css"|ezdesign(no)});    </style> <![endif]-->
<!--[if lte IE 7]> <style type="text/css"> @import url({"stylesheets/browsers/ie7lte.css"|ezdesign(no)}); </style> <![endif]-->
