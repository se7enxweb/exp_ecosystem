{* Full view of the Download Statistics page (folder node 983, override.ini of the exp siteaccess,
   [full_download_statistics_folder]). Laid out like the Download page (full/download.tpl): a header with pills and
   jump links, a browser-window dashboard with CSS-only radio tabs (one per product group plus a table of all
   repositories), the list of every se7enxweb package on Packagist and a call-out on how to read the figures.
   Data: the template operators of extension/githubstats, which keep each answer on disk for CacheTTL (10 hours)
   and ask again on the first render after that (an answer that failed is not kept, so it is asked again):
     github_stats( repo, 'clones'|'views' )   GitHub traffic API, last 14 days (needs the configured token)
     github_stats( repo, 'releases' )         GitHub releases, first page (30): the release count, the attached files
                                              and, for a repository without a Packagist package, the newest release
                                              (the highest version that is neither a draft nor a pre-release; GitHub
                                              lists them by tag date, so 1.0.0.9 can come before 1.0.0.10). The
                                              cronjob ezerefreshdownloadstatistics renews those every 15 minutes.
     packagist_stats( package )               Packagist package JSON: installs, and GitHub stars/watchers/forks
                                              as Packagist last read them
     sourceforge_stats( project )             SourceForge file downloads since the project was registered
   and, for every se7enxweb package on Packagist and npm, the extension exppackagestats (2026-12-12):
     fetch( 'exppackagestats', 'view', hash( 'source', 'packagist'|'npm' ) )   totals, rows, times
     fetch( 'exppackagestats', 'combined' )                                      both sources together, with shares
   whose figures a timer fetches every 6 hours and keeps in ezsite_data: the page never asks npm or Packagist. Its
   chart and full lists read /download/statistics/<source>.json (URL wildcard to exppackagestats/json).
   The newest release of a repository with a Packagist package comes from the release catalog of exppackagestats
   (1.0.5, the same one the /download release cards read, refreshed every 15 minutes by a timer):
     fetch( 'exppackagestats', 'latest', hash( 'package', package ) )   the newest release of the newest line
   so the tabs show the newest version by version number (not the release GitHub lists first) and move with each
   release. Every newest version is part of the cache-block key: a new release rebuilds the dashboard by itself.
   A figure an operator did not return is shown as "not available", never as 0. Repositories without a Packagist
   package or a SourceForge project do not call those operators at all.
   Styles: stylesheets/download.css (dl-*), stylesheets/download-statistics.css (ds-*) and the extension's
   stylesheets/exppackagestats.css (pks-*); its javascript/exppackagestats.js draws the charts and runs the tables.
   javascript/download-statistics.js opens a tab from a direct link (#all-repositories) and sorts the table. *}
{* 2026-12-18 (owner): 15 minutes, so the Installer section's figures are at most about 15 minutes old *}
{set-block scope=global variable=cache_ttl}900{/set-block}
<article class="dl-page ds-page">
{* The styles and script of the package statistics (extension exppackagestats), packed by ezjscore and loaded on this
   page only, so no other page's bundle grows. *}
{foreach ezcssfiles( array( 'exppackagestats.css' ), 3, true() ) as $pks_css}<link rel="stylesheet" href="{$pks_css}" />{/foreach}
{foreach ezscriptfiles( array( 'exppackagestats.js' ), 3, true() ) as $pks_js}<script src="{$pks_js}" defer></script>{/foreach}
    <header class="dl-head">
        <p class="sc-eyebrow">Open source, counted in the open</p>
        <h1 class="dl-title">{$node.data_map.name.content|wash}</h1>
        {if $node.object.data_map.short_description.has_content}
        <div class="dl-lead">{attribute_view_gui attribute=$node.data_map.short_description}</div>
        {/if}

{def $pks_stamp=fetch( 'exppackagestats', 'stamp' )
     $wz_stamp=fetch( 'exppackagestats', 'wizard_stamp' )}
{def $repos=array(
        hash( 'repo', 'exponential', 'name', 'Exponential 6', 'group', 'exp', 'package', 'se7enxweb/exponential', 'sf', 'exponentialcms', 'site', 'exponential.earth' ),
        hash( 'repo', 'exponential-starter', 'name', 'Exponential Starter', 'group', 'exp', 'package', '', 'sf', 'exponential-starter', 'site', 'exponential.earth' ),
        hash( 'repo', 'exponential-platform-legacy', 'name', 'Exponential Platform Legacy', 'group', 'platforms', 'package', 'se7enxweb/exponential-platform-legacy', 'sf', 'exponentialplatformlegacy', 'site', 'platform.exponential.earth' ),
        hash( 'repo', 'exponential-platform-nexus', 'name', 'Exponential Platform Nexus', 'group', 'platforms', 'package', 'se7enxweb/exponential-platform-nexus', 'sf', 'exponential-platform-nexus', 'site', 'platform.exponential.earth' ),
        hash( 'repo', 'cjw-exponential-platform-nexus', 'name', 'CJW Exponential Platform Nexus', 'group', 'platforms', 'package', '', 'sf', '', 'site', 'platform.exponential.earth' ),
        hash( 'repo', 'exponential-platform-dxp-skeleton', 'name', 'Exponential Platform DXP', 'group', 'platforms', 'package', 'se7enxweb/exponential-platform-dxp-skeleton', 'sf', '', 'site', 'platform.exponential.earth' ),
        hash( 'repo', 'exponential-platform-v4x-dxp-skeleton', 'name', 'Exponential Platform DXP 4.6', 'group', 'platforms', 'package', 'se7enxweb/exponential-platform-v4x-dxp-skeleton', 'sf', '', 'site', 'platform.exponential.earth' ),
        hash( 'repo', 'exponential-platform', 'name', 'Exponential Platform 3.2', 'group', 'platforms', 'package', 'se7enxweb/exponential-platform', 'sf', 'exponentialplatform', 'site', 'platform.exponential.earth' ),
        hash( 'repo', 'exponential-platform-legacy-starter', 'name', 'Platform Legacy Starter', 'group', 'starters', 'package', '', 'sf', 'exponential-platform-starter', 'site', 'platform.exponential.earth' ),
        hash( 'repo', 'exponential-platform-nexus-starter', 'name', 'Platform Nexus Starter', 'group', 'starters', 'package', '', 'sf', 'exponential-nexus-starter', 'site', 'platform.exponential.earth' ),
        hash( 'repo', 'exponential-platform-dxp-starter', 'name', 'Platform DXP Starter', 'group', 'starters', 'package', '', 'sf', 'exponential-dxp-starter', 'site', 'platform.exponential.earth' ),
        hash( 'repo', 'cjw-exponential-platform-nexus-starter', 'name', 'CJW Platform Nexus Starter', 'group', 'starters', 'package', '', 'sf', '', 'site', 'platform.exponential.earth' ),
        hash( 'repo', 'exponentialbasic', 'name', 'Exponential Basic', 'group', 'basic', 'package', 'se7enxweb/exponentialbasic', 'sf', 'exponentialbasic', 'site', 'basic.exponential.earth' )
     )}
{* the newest release of every repository, outside the cache block so that its versions can key it (a new release
   rebuilds the dashboard by itself): from the release catalog (exppackagestats) for a repository with a Packagist
   package, else from GitHub, the highest version that is neither a draft nor a pre-release *}
{def $rel_latest=hash()
     $rel_one=false()
     $rel_gh=array()
     $rel_best=0
     $vparts=array()
     $vkey=0
     $rel_key=array()}
{foreach $repos as $item}
    {set $rel_one=false()}
    {if $item.package|ne( '' )}
        {set $rel_one=fetch( 'exppackagestats', 'latest', hash( 'package', $item.package ) )}
        {if $rel_one}
            {set $rel_one=hash( 'version', $rel_one.version, 'date', $rel_one.time|datetime( 'custom', '%Y-%m-%d' ),
                                'url', cond( $rel_one.release_url|ne( '' ), $rel_one.release_url, $rel_one.packagist_url ) )}
        {/if}
    {/if}
    {if $rel_one|not}
        {set $rel_gh=github_stats( concat( 'se7enxweb/', $item.repo ), 'releases' ) $rel_best=0}
        {if and( is_array( $rel_gh ), is_set( $rel_gh.error )|not )}
            {foreach $rel_gh as $rel}
                {if and( is_set( $rel.tag_name ), $rel.draft|not, $rel.prerelease|not )}
                    {set $vparts=$rel.tag_name|explode( 'v' )|implode( '' )|explode( 'V' )|implode( '' )|explode( '.' ) $vkey=0}
                    {foreach array( 0, 1, 2, 3 ) as $vi}
                        {set $vkey=$vkey|mul( 1000 )}
                        {if is_set( $vparts[$vi] )}{set $vkey=$vkey|sum( $vparts[$vi]|int )}{/if}
                    {/foreach}
                    {if or( $rel_one|not, $vkey|gt( $rel_best ) )}
                        {set $rel_one=hash( 'version', $rel.tag_name, 'date', $rel.published_at|extract_left( 10 ), 'url', $rel.html_url ) $rel_best=$vkey}
                    {/if}
                {/if}
            {/foreach}
        {/if}
    {/if}
    {if $rel_one}{set $rel_latest=$rel_latest|merge( hash( $item.repo, $rel_one ) ) $rel_key=$rel_key|append( $rel_one.version )}{/if}
{/foreach}
{cache-block keys=array( 'download_stats_dashboard_v6', $node.node_id, $rel_key|implode( ',' ), $pks_stamp, $wz_stamp, cond( and( is_set( $view_parameters.figures ), $view_parameters.figures|eq( 'public' ) ), 'public', 'all' ) ) expiry=7200}
{def $groups=array(
        hash( 'key', 'exp', 'label', 'Exponential 6', 'sub', 'the CMS and its starter', 'kicker', 'The CMS' ),
        hash( 'key', 'platforms', 'label', 'Platforms', 'sub', 'Legacy, Nexus, DXP, 3.2', 'kicker', 'Symfony platform' ),
        hash( 'key', 'starters', 'label', 'Starters', 'sub', 'ready to run', 'kicker', 'Ready to run starter' ),
        hash( 'key', 'basic', 'label', 'Basic', 'sub', 'Exponential Basic', 'kicker', 'The simple CMS' )
     )
     $group_names=hash( 'exp', 'Exponential 6', 'platforms', 'Platforms', 'starters', 'Starters', 'basic', 'Basic' )
     $rows=array()
     $clones=array() $views=array() $rels=array() $pk=array() $sf=array()
     $newest=array() $relcount=0 $assets=0 $assetdl=0
     $t_clones=0 $t_clones_n=0 $t_views=0 $t_views_n=0 $t_sf=0 $t_sf_n=0 $sf_wanted=0
     $built=currentdate()}

{* ---------- collect: one pass over the operators ---------- *}
{foreach $repos as $item}
    {set $clones=github_stats( concat( 'se7enxweb/', $item.repo ), 'clones' )
         $views=github_stats( concat( 'se7enxweb/', $item.repo ), 'views' )
         $rels=github_stats( concat( 'se7enxweb/', $item.repo ), 'releases' )
         $pk=array()
         $sf=array()
         $newest=array()
         $relcount=0
         $assets=0
         $assetdl=0}
    {if $item.package|ne( '' )}{set $pk=packagist_stats( $item.package )}{/if}
    {if $item.sf|ne( '' )}{set $sf=sourceforge_stats( $item.sf ) $sf_wanted=inc( $sf_wanted )}{/if}
    {if and( is_array( $rels ), is_set( $rels.error )|not )}
        {foreach $rels as $rel}
            {if and( is_set( $rel.tag_name ), $rel.draft|not )}
                {set $relcount=inc( $relcount )}
                {foreach $rel.assets as $asset}
                    {set $assets=inc( $assets ) $assetdl=sum( $assetdl, $asset.download_count )}
                {/foreach}
            {/if}
        {/foreach}
    {/if}
    {if is_set( $rel_latest[$item.repo] )}{set $newest=$rel_latest[$item.repo]}{/if}
    {if is_set( $clones.count )}{set $t_clones=sum( $t_clones, $clones.count ) $t_clones_n=inc( $t_clones_n )}{/if}
    {if is_set( $views.count )}{set $t_views=sum( $t_views, $views.count ) $t_views_n=inc( $t_views_n )}{/if}
    {if is_set( $sf.total )}{set $t_sf=sum( $t_sf, $sf.total ) $t_sf_n=inc( $t_sf_n )}{/if}
    {set $rows=$rows|append( hash( 'item', $item, 'clones', $clones, 'views', $views, 'newest', $newest,
                                   'relcount', $relcount, 'assets', $assets, 'assetdl', $assetdl,
                                   'pk', $pk, 'sf', $sf ) )}
{/foreach}

{def $pks_packagist=fetch( 'exppackagestats', 'view', hash( 'source', 'packagist' ) )
     $pks_npm=fetch( 'exppackagestats', 'view', hash( 'source', 'npm' ) )
     $pks_combined=fetch( 'exppackagestats', 'combined', hash( 'sources', array( 'packagist', 'npm' ) ) )
     $pks_url=ezini( 'JsonSettings', 'PublicURL', 'exppackagestats.ini' )
     $pks_json_packagist=$pks_url|explode( '%s' )|implode( 'packagist' )
     $pks_json_npm=$pks_url|explode( '%s' )|implode( 'npm' )
     $wz=fetch( 'exppackagestats', 'wizard', hash( 'scope', cond( and( is_set( $view_parameters.figures ), $view_parameters.figures|eq( 'public' ) ), 'public', 'all' ) ) )}

        <ul class="dl-stats">
            <li><b>{$repos|count}</b> GitHub repositories</li>
            <li>{if $t_clones_n|gt( 0 )}<b>{$t_clones|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )}</b> clones{else}Clones not available{/if} <span class="ds-pill-src">GitHub, 14 days{if and( $t_clones_n|gt( 0 ), $t_clones_n|lt( $repos|count ) )}, {$t_clones_n} of {$repos|count} answered{/if}</span></li>
            <li>{if $t_views_n|gt( 0 )}<b>{$t_views|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )}</b> page views{else}Page views not available{/if} <span class="ds-pill-src">GitHub, 14 days{if and( $t_views_n|gt( 0 ), $t_views_n|lt( $repos|count ) )}, {$t_views_n} of {$repos|count} answered{/if}</span></li>
            <li>{if $pks_packagist.available}<b>{$pks_packagist.totals.total_f}</b> Composer installs <span class="ds-pill-src"><a href="#packagist">Packagist</a>, all time, {$pks_packagist.package_count_f} packages</span>{else}Composer installs not available{/if}</li>
            <li>{if $pks_npm.available}<b>{$pks_npm.totals.total_f}</b> npm downloads <span class="ds-pill-src"><a href="#npm">npm</a>, since first publish, {$pks_npm.package_count_f} packages</span>{else}npm downloads not available{/if}</li>
            <li>{if $t_sf_n|gt( 0 )}<b>{$t_sf|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )}</b> downloads <span class="ds-pill-src">SourceForge, since registration{if $t_sf_n|lt( $sf_wanted )}, {$t_sf_n} of {$sf_wanted} answered{/if}</span>{else}SourceForge downloads not available{/if}</li>
            {def $ix_pill=installer_stats( 30 )}
            <li>{if $ix_pill.error|eq( '' )}<b>{$ix_pill.installs}</b> installs <span class="ds-pill-src"><a href="#installer">Exponential Installer</a>, 30 days</span>{else}Installer figures not available{/if}</li>
            {undef $ix_pill}
            <li><b>{$wz.totals.installs_f}</b> installations <span class="ds-pill-src"><a href="#setup-wizard">every install path</a>, {$wz.totals.runs_f} runs{if and( is_set( $wz.includes_internal ), $wz.includes_internal )}, including 7x internal test runs{/if}</span></li>
        </ul>
        <nav class="dl-jump" aria-label="On this page">
            <a href="#downloads">All downloads</a>
            <a href="#dashboard">Dashboard</a>
            <a href="#all-repositories">All repositories</a>
            <a href="#installer">Installer</a>
            <a href="#setup-wizard">Installations</a>
            <a href="#packagist">Packagist packages</a>
            <a href="#npm">npm packages</a>
            <a href="#reading">How to read the figures</a>
            <a href="/download">Download</a>
        </nav>
    </header>

    {if $pks_combined.available}
    <section class="dl-section" id="downloads" aria-labelledby="ds-all-dl-title">
        <h2 class="dl-h2" id="ds-all-dl-title">All downloads at a glance</h2>
        <p class="dl-sub">Every se7enxweb package on Packagist and npm together: Composer installs and npm downloads, with
            the change against the period before and each source's share.</p>
        {include uri='design:exppackagestats/combined.tpl' combined=$pks_combined links=hash( 'packagist', '#packagist', 'npm', '#npm' )}
    </section>
    {/if}

    <section class="dl-section" id="dashboard" aria-labelledby="ds-dash-title">
        <h2 class="dl-h2" id="ds-dash-title">Repositories at a glance</h2>
        <p class="dl-sub">One tab per product group. Each card shows what GitHub, Packagist and SourceForge report for one
            repository: traffic of the last 14 days, the newest release, and the Composer and SourceForge downloads.</p>

        <div class="dl-window ds-window" id="ds-window">
            <div class="dl-chrome">
                <span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>
                <span class="dl-address"><span class="dl-lock" aria-hidden="true"></span>github.com/se7enxweb &middot; packagist.org/packages/se7enxweb &middot; sourceforge.net</span>
                <span class="dl-live">Built <time datetime="{$built|datetime( 'custom', '%Y-%m-%dT%H:%i' )}">{$built|datetime( 'custom', '%Y-%m-%d %H:%i' )} PT</time></span>
            </div>

            {foreach $groups as $index => $group}
            <input type="radio" name="ds-tab" id="ds-tab-{$group.key}" class="dl-radio"{if $index|eq( 0 )} checked{/if}>
            {/foreach}
            <input type="radio" name="ds-tab" id="ds-tab-all" class="dl-radio">

            <div class="dl-tabs">
                {foreach $groups as $group}
                <label for="ds-tab-{$group.key}" class="dl-tab ds-tab-{$group.key}">{$group.label}<small>{$group.sub}</small></label>
                {/foreach}
                <label for="ds-tab-all" class="dl-tab ds-tab-all">All repositories<small>one table, {$repos|count} rows</small></label>
            </div>

            <div class="ds-panels">
                {foreach $groups as $group}
                <section class="ds-panel ds-panel-{$group.key}" id="stats-{$group.key}" aria-label="{$group.label|wash}">
                    <div class="ds-cards">
                    {foreach $rows as $row}{if $row.item.group|eq( $group.key )}
                        <article class="ds-card" id="repo-{$row.item.repo}">
                            <p class="dl-kicker">{$group.kicker|wash}</p>
                            <h3 class="ds-card-name"><a href="https://github.com/se7enxweb/{$row.item.repo}">{$row.item.name|wash}</a></h3>
                            <p class="ds-card-repo">se7enxweb/{$row.item.repo}</p>
                            <div class="dl-badges">
                                {if $row.newest}
                                <a class="dl-badge dl-badge-latest" href="{$row.newest.url|wash}">Newest release <b>{$row.newest.version|wash}</b></a>
                                <span class="dl-badge">Released <time datetime="{$row.newest.date|wash}">{$row.newest.date|wash}</time></span>
                                {if $row.relcount|gt( 0 )}<span class="dl-badge">{if $row.relcount|ge( 30 )}30 or more{else}{$row.relcount}{/if} releases</span>{/if}
                                {else}
                                <span class="dl-badge">Releases not available</span>
                                {/if}
                            </div>
                            <div class="ds-metrics">
                                <div>
                                    <p class="ds-label">Clones</p>
                                    {if is_set( $row.clones.count )}
                                    <p class="ds-value"><b>{$row.clones.count|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )}</b><span>{$row.clones.uniques} unique cloners, last 14 days, GitHub</span></p>
                                    {else}
                                    <p class="ds-value"><span class="ds-na">not available</span><span>GitHub traffic, last 14 days</span></p>
                                    {/if}
                                </div>
                                <div>
                                    <p class="ds-label">Page views</p>
                                    {if is_set( $row.views.count )}
                                    <p class="ds-value"><b>{$row.views.count|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )}</b><span>{$row.views.uniques} unique visitors, last 14 days, GitHub</span></p>
                                    {else}
                                    <p class="ds-value"><span class="ds-na">not available</span><span>GitHub traffic, last 14 days</span></p>
                                    {/if}
                                </div>
                                <div>
                                    <p class="ds-label">Composer installs</p>
                                    {if is_set( $row.pk.package.downloads.total )}
                                    <p class="ds-value"><b>{$row.pk.package.downloads.total|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )}</b><span>{$row.pk.package.downloads.monthly|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )} monthly, {$row.pk.package.downloads.daily} daily, Packagist</span></p>
                                    {elseif $row.item.package|eq( '' )}
                                    <p class="ds-value"><span class="ds-na">not available</span><span>not published on Packagist</span></p>
                                    {else}
                                    <p class="ds-value"><span class="ds-na">not available</span><span>Packagist did not answer</span></p>
                                    {/if}
                                </div>
                                <div>
                                    <p class="ds-label">SourceForge</p>
                                    {if is_set( $row.sf.total )}
                                    <p class="ds-value"><b>{$row.sf.total|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )}</b><span>downloads since {$row.sf.start_date|extract_left( 10 )|wash}</span></p>
                                    {elseif $row.item.sf|eq( '' )}
                                    <p class="ds-value"><span class="ds-na">not available</span><span>no SourceForge project</span></p>
                                    {else}
                                    <p class="ds-value"><span class="ds-na">not available</span><span>SourceForge did not answer</span></p>
                                    {/if}
                                </div>
                                <div class="ds-metric-wide">
                                    <p class="ds-label">Stars, watchers, forks</p>
                                    {if is_set( $row.pk.package.github_stars )}
                                    <p class="ds-value"><b>{$row.pk.package.github_stars} / {$row.pk.package.github_watchers} / {$row.pk.package.github_forks}</b><span>GitHub, as Packagist last read them</span></p>
                                    {else}
                                    <p class="ds-value"><span class="ds-na">not available</span><span>reported through Packagist only</span></p>
                                    {/if}
                                </div>
                                {if $row.assets|gt( 0 )}
                                <div class="ds-metric-wide">
                                    <p class="ds-label">Release file downloads</p>
                                    <p class="ds-value"><b>{$row.assetdl}</b><span>{$row.assets} attached files, GitHub</span></p>
                                </div>
                                {/if}
                            </div>
                            <ul class="dl-links">
                                <li><a href="https://github.com/se7enxweb/{$row.item.repo}">GitHub</a></li>
                                <li><a href="https://github.com/se7enxweb/{$row.item.repo}/releases">Releases</a></li>
                                {if $row.item.package|ne( '' )}<li><a href="https://packagist.org/packages/{$row.item.package}">Packagist</a></li>{/if}
                                {if $row.item.sf|ne( '' )}<li><a href="https://sourceforge.net/projects/{$row.item.sf}/">SourceForge</a></li>{/if}
                                <li><a href="https://{$row.item.site}/">{$row.item.site}</a></li>
                            </ul>
                        </article>
                    {/if}{/foreach}
                    </div>
                </section>
                {/foreach}

                <section class="ds-panel ds-panel-all" id="all-repositories" aria-labelledby="ds-all-title">
                    <h3 class="ds-panel-title" id="ds-all-title">All repositories</h3>
                    <p class="dl-note ds-table-note">Ordered by product group; select a column heading to sort. <b>n/a</b>: not available. Clones and views: GitHub, last 14 days. Installs: Packagist, all time. Stars: as Packagist last read them. SourceForge: since registration.</p>
                    <div class="dl-table-wrap">
                        <table class="dl-matrix ds-table" id="ds-table">
                            <thead>
                                <tr>
                                    <th scope="col" data-ds-sort="text">Repository</th>
                                    <th scope="col" data-ds-sort="text">Group</th>
                                    <th scope="col" data-ds-sort="text">Newest release</th>
                                    <th scope="col" class="ds-num" data-ds-sort="num">Clones</th>
                                    <th scope="col" class="ds-num" data-ds-sort="num">Unique cloners</th>
                                    <th scope="col" class="ds-num" data-ds-sort="num">Views</th>
                                    <th scope="col" class="ds-num" data-ds-sort="num">Stars</th>
                                    <th scope="col" class="ds-num" data-ds-sort="num">Composer installs</th>
                                    <th scope="col" class="ds-num" data-ds-sort="num">SourceForge</th>
                                </tr>
                            </thead>
                            <tbody>
                            {foreach $rows as $row}
                                <tr>
                                    <th scope="row"><a href="#repo-{$row.item.repo}">{$row.item.name|wash}</a></th>
                                    <td>{$group_names[$row.item.group]|wash}</td>
                                    <td data-ds-value="{if $row.newest}{$row.newest.date|wash}{/if}">{if $row.newest}<a href="{$row.newest.url|wash}">{$row.newest.version|wash}</a> <span class="ds-date">{$row.newest.date|wash}</span>{else}<span class="ds-na">n/a</span>{/if}</td>
                                    {if is_set( $row.clones.count )}<td class="ds-num" data-ds-value="{$row.clones.count}">{$row.clones.count|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )}</td><td class="ds-num" data-ds-value="{$row.clones.uniques}">{$row.clones.uniques}</td>{else}<td class="ds-num" data-ds-value="-1"><span class="ds-na">n/a</span></td><td class="ds-num" data-ds-value="-1"><span class="ds-na">n/a</span></td>{/if}
                                    {if is_set( $row.views.count )}<td class="ds-num" data-ds-value="{$row.views.count}">{$row.views.count|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )}</td>{else}<td class="ds-num" data-ds-value="-1"><span class="ds-na">n/a</span></td>{/if}
                                    {if is_set( $row.pk.package.github_stars )}<td class="ds-num" data-ds-value="{$row.pk.package.github_stars}">{$row.pk.package.github_stars}</td>{else}<td class="ds-num" data-ds-value="-1"><span class="ds-na">n/a</span></td>{/if}
                                    {if is_set( $row.pk.package.downloads.total )}<td class="ds-num" data-ds-value="{$row.pk.package.downloads.total}">{$row.pk.package.downloads.total|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )}</td>{else}<td class="ds-num" data-ds-value="-1"><span class="ds-na">n/a</span></td>{/if}
                                    {if is_set( $row.sf.total )}<td class="ds-num" data-ds-value="{$row.sf.total}">{$row.sf.total|l10n( 'number' )|explode( '.' )|extract( 0, 1 )|implode( '' )}</td>{else}<td class="ds-num" data-ds-value="-1"><span class="ds-na">n/a</span></td>{/if}
                                </tr>
                            {/foreach}
                            </tbody>
                        </table>
                    </div>
                </section>
            </div>
        </div>
        <p class="dl-note">Built {$built|datetime( 'custom', '%Y-%m-%d %H:%i' )} Pacific time from the server's copies of the
            GitHub, Packagist and SourceForge answers. Each copy is renewed when it is older than 10 hours, and this part
            of the page is rebuilt every 2 hours, so a figure here can be up to 12 hours old. The Packagist and npm package
            lists below are fetched every 6 hours instead. The page itself can be kept for up to 6 hours by the site's
            page cache and for up to a day by Cloudflare, unless a change on the site clears them sooner.</p>
    </section>

    {* 2026-12-05: the Exponential Installer (install.exponential.earth). installer_stats() (extension githubstats,
       classes/installerstatsoperator.php) reads the installer's public statistics API, the figures its landing page
       shows: daily aggregates only, never a single install, no addresses. Copies are kept for 15 minutes and renewed by
       the cronjob part ezerefreshdownloadstatistics; this block is rebuilt every 15 minutes (2026-12-18, owner).
       2026-12-17: an "Updated" line under the window says when the figures were read from the API (fetched_at), like
       the npm and Packagist sections; when the API stops answering (failing_since) a status line says since when and
       that the figures shown are the last good answer. Styles: download-statistics.css (ds-ix-*), pks-updated. *}
    {cache-block keys=array( 'download_stats_installer_v6', $node.node_id ) expiry=900}
    {def $ix=installer_stats( 30 )
         $ix_built=currentdate()}
    <section class="dl-section ds-ix" id="installer" aria-labelledby="ds-ix-title">
        <p class="sc-eyebrow">One command, signed and checked</p>
        <h2 class="dl-h2" id="ds-ix-title">Exponential Installer</h2>
        <p class="dl-sub">The <a href="https://install.exponential.earth/">Exponential Installer</a> installs Exponential with
            one command: PHP, the code, a database, the site and a web server, ready to sign in to in a few minutes. These
            are its public figures for the last 30 days, as <a href="https://install.exponential.earth/#stats">its own
            statistics</a> show them: daily totals only, never a single install.</p>

        <div class="sc-code ds-ix-cmd">
            <button type="button" class="sc-copy" data-copy="#ds-ix-line" aria-label="Copy the Linux and macOS install command">Copy</button>
<pre id="ds-ix-line"><code>curl -fsSL https://install.exponential.earth/installer.sh | sh</code></pre>
        </div>
        <p class="dl-sub">On Windows 10, 11 or Server 2019 and later, as administrator, in the Command Prompt or PowerShell
            (or use WSL with the line above):</p>
        <div class="sc-code ds-ix-cmd">
            <button type="button" class="sc-copy" data-copy="#ds-ix-line-win" aria-label="Copy the Windows Command Prompt install command">Copy</button>
<pre id="ds-ix-line-win"><code>curl -fsSLo %TEMP%\exp-installer.bat https://install.exponential.earth/installer.bat &amp;&amp; %TEMP%\exp-installer.bat</code></pre>
        </div>
        <div class="sc-code ds-ix-cmd">
            <button type="button" class="sc-copy" data-copy="#ds-ix-line-ps" aria-label="Copy the Windows PowerShell install command">Copy</button>
<pre id="ds-ix-line-ps"><code>irm https://install.exponential.earth/install.ps1 | iex</code></pre>
        </div>

        <div class="dl-window ds-window ds-ix-window">
            <div class="dl-chrome">
                <span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>
                <span class="dl-address"><span class="dl-lock" aria-hidden="true"></span>install.exponential.earth/api/v1/stats/summary</span>
                <span class="dl-live">Built <time datetime="{$ix_built|datetime( 'custom', '%Y-%m-%dT%H:%i' )}">{$ix_built|datetime( 'custom', '%Y-%m-%d %H:%i' )} PT</time></span>
            </div>
            {if $ix.error|ne( '' )}
            <p class="dl-note ds-ix-body"><span class="ds-na">not available</span>: the installer's statistics did not answer{if $ix.failing_since|gt( 0 )} since <time datetime="{$ix.failing_since|datetime( 'custom', '%Y-%m-%dT%H:%i' )}">{$ix.failing_since|datetime( 'custom', '%Y-%m-%d %H:%i' )} PT</time>{else} when this page was built{/if}.</p>
            {else}
            <div class="ds-ix-body">
                <div class="ds-metrics ds-ix-metrics">
                    <div>
                        <p class="ds-label">Installs</p>
                        <p class="ds-value"><b>{$ix.installs}</b><span>started, {$ix.from} to {$ix.to}</span></p>
                    </div>
                    <div>
                        <p class="ds-label">Success rate</p>
                        {if $ix.success_pct|ne( '' )}
                        <p class="ds-value"><b>{$ix.success_pct}%</b><span>finished without an error, from opt-in reports</span></p>
                        {else}
                        <p class="ds-value"><span class="ds-na">not available</span><span>no opt-in reports yet</span></p>
                        {/if}
                    </div>
                    <div>
                        <p class="ds-label">Median quickstart</p>
                        {if $ix.median|ne( '' )}
                        <p class="ds-value"><b>{$ix.median}</b><span>from start to a running site</span></p>
                        {else}
                        <p class="ds-value"><span class="ds-na">not available</span><span>no opt-in reports yet</span></p>
                        {/if}
                    </div>
                    <div>
                        <p class="ds-label">Most used</p>
                        <p class="ds-value"><b>{if $ix.top_php|ne( '' )}{$ix.top_php|wash}{else}n/a{/if}</b><span>{if $ix.top_os|ne( '' )}on {$ix.top_os|wash}{else}system not reported{/if}</span></p>
                    </div>
                </div>

                <figure class="ds-ix-chart">
                    <figcaption class="ds-label">Installs started per day, {$ix.from} to {$ix.to} (UTC){if $ix.days_max|gt( 0 )}, the busiest day {$ix.days_max}{/if}</figcaption>
                    <svg class="ds-ix-bars" viewBox="0 0 {$ix.days_width} 60" preserveAspectRatio="none" role="img" aria-label="Installs started per day, last 30 days">
                        {foreach $ix.days as $d}
                        <rect class="{if $d.hits|gt( 0 )}ds-ix-bar{else}ds-ix-bar-zero{/if}" x="{$d.x|sum( 1 )}" y="{if $d.hits|gt( 0 )}{$d.y}{else}58{/if}" width="8" height="{if $d.hits|gt( 0 )}{$d.h}{else}2{/if}"><title>{$d.label|wash}: {$d.hits}</title></rect>
                        {/foreach}
                    </svg>
                    <div class="ds-ix-axis" aria-hidden="true"><span>{$ix.days[0].label|wash}</span><span>{$ix.days[$ix.days|count|dec].label|wash}</span></div>
                </figure>

                <div class="ds-ix-tables">
                    <div class="ds-ix-versions">
                        <h3 class="ds-panel-title">Installer versions</h3>
                        <div class="dl-table-wrap"><table class="dl-matrix ds-ix-table">
                            <thead><tr><th scope="col">Version</th><th scope="col">Released</th><th scope="col" class="ds-num">Downloads</th><th scope="col" class="ds-num">Requests</th></tr></thead>
                            <tbody>
                            {foreach $ix.versions as $v}
                                <tr><th scope="row">{$v.key|wash}{if $v.latest} <span class="dl-badge dl-badge-latest">newest</span>{/if}</th><td>{if $v.released|gt( 0 )}<time datetime="{$v.released|datetime( 'custom', '%Y-%m-%d' )}">{$v.released|datetime( 'custom', '%M %j' )}</time>{/if}</td><td class="ds-num">{$v.downloads}</td><td class="ds-num">{$v.runs}</td></tr>
                            {/foreach}
                            {if $ix.other_versions|gt( 0 )}
                                <tr><th scope="row">Test builds</th><td></td><td class="ds-num"></td><td class="ds-num">{$ix.other_versions}</td></tr>
                            {/if}
                            </tbody>
                        </table></div>
                    </div>
                    <div>
                        <h3 class="ds-panel-title">Quickstart or a recipe</h3>
                        <div class="dl-table-wrap"><table class="dl-matrix ds-ix-table">
                            <thead><tr><th scope="col">Recipe</th><th scope="col" class="ds-num">Fetched</th><th scope="col" class="ds-num">Share</th></tr></thead>
                            <tbody>
                            {foreach $ix.recipes as $r}
                                <tr><th scope="row">{$r.key|wash}{if $r.key|eq( 'quickstart' )} <span class="dl-badge">default</span>{/if}</th><td class="ds-num">{$r.hits}</td><td class="ds-num">{$r.pct}%</td></tr>
                            {/foreach}
                            </tbody>
                        </table></div>
                    </div>
                    <div>
                        <h3 class="ds-panel-title">Systems</h3>
                        <div class="dl-table-wrap"><table class="dl-matrix ds-ix-table">
                            <thead><tr><th scope="col">System</th><th scope="col" class="ds-num">Requests</th><th scope="col" class="ds-num">Share</th></tr></thead>
                            <tbody>
                            {foreach $ix.os as $o}
                                <tr><th scope="row">{$o.key|wash}</th><td class="ds-num">{$o.hits}</td><td class="ds-num">{$o.pct}%</td></tr>
                            {/foreach}
                            </tbody>
                        </table></div>
                    </div>
                </div>
            </div>
            {/if}
        </div>
        {if $ix.failing_since|gt( 0 )}
        <p class="pks-updated is-stale" role="status">Data source unavailable since <time datetime="{$ix.failing_since|datetime( 'custom', '%Y-%m-%dT%H:%i' )}">{$ix.failing_since|datetime( 'custom', '%Y-%m-%d %H:%i' )} PT</time>: the installer's statistics API does not answer{if and( $ix.error|eq( '' ), $ix.fetched_at|gt( 0 ) )}; these are the figures of its last answer, <time datetime="{$ix.fetched_at|datetime( 'custom', '%Y-%m-%dT%H:%i' )}">{$ix.fetched_at|datetime( 'custom', '%Y-%m-%d %H:%i' )} PT</time>, up to {$ix.to|wash} (UTC){/if}.</p>
        {elseif $ix.fetched_at|gt( 0 )}
        <p class="pks-updated">Updated <time datetime="{$ix.fetched_at|datetime( 'custom', '%Y-%m-%dT%H:%i' )}">{$ix.fetched_at|datetime( 'custom', '%Y-%m-%d %H:%i' )} PT</time> from the installer's public API (renewed at least every 15 minutes); counted up to {$ix.to|wash} (UTC).</p>
        {/if}
        <p class="dl-note">Installs are the installer's downloads of its launcher, each the start of an install. The success
            rate and the quickstart time come only from the reports people choose to send at the end of an install.
            Every released version is listed, also one nobody has used in these 30 days: downloads are the launchers handed
            out from here, requests come from the installer while it runs. Copies from other places, such as GitHub, are not
            in them. Systems count the requests that named one; recipes count the recipes it fetched.
            The installer keeps no addresses: <a href="https://install.exponential.earth/#privacy">what it counts
            and what it never keeps</a>.</p>
        <ul class="dl-links ds-ix-links">
            <li><a href="https://install.exponential.earth/">install.exponential.earth</a></li>
            <li><a href="https://install.exponential.earth/#docs">Installer documentation</a></li>
            <li><a href="https://github.com/se7enxweb/exponential-installer#readme">Commands and recipes</a></li>
            <li><a href="https://github.com/se7enxweb/exponential-installer">Source on GitHub</a></li>
        </ul>
    </section>
    {undef $ix $ix_built}
    {/cache-block}

    {* 2026-12-13: installations and upgrades of every install path (the setup wizard, kickstart.ini, the kickstarter,
       the Exponential Installer, the Basic installer, xne, the CJW multisite installer) report to the one call-in
       address install.exponential.earth/api/v1/telemetry (extension expinstaller); each run counts once. The section
       shows the view it keeps in ezsite_data (exppackagestats [WizardSettings] ViewSiteData=expinstaller_runs_view).
       Anonymous: a random run id, the install path, the version, the steps, the outcome, PHP and database type. *}
    <section class="dl-section" id="setup-wizard" aria-labelledby="ds-wz-title">
        <p class="sc-eyebrow">Installations</p>
        <h2 class="dl-h2" id="ds-wz-title">Exponential installations and upgrades</h2>
        <p class="dl-sub">Every Exponential installation from version 6.0.15 on, counted once whichever way it was made: the
            setup wizard in the browser, the wizard with kickstart.ini, the kickstarter on the command line, the Exponential
            Installer, the Basic installer, xne and the CJW multisite installer. New installations and re-installations,
            requirements checks only, each install path and each version, and the upgrades from and to a version.</p>
        {include uri='design:exppackagestats/wizard.tpl' wizard=$wz json_url='/download/statistics/setup-wizard.json' tz_label='PT' base_url=$node.url_alias}
        <p class="dl-note">An installation is a run that reached its end; a re-installation is one on a site that was
            installed before. Requirements checks only are runs that never went past the system check. Each run reports twice
            (the wizard from its server and from the browser; the command line and the installers their start and their
            result) and counts once. Upgrades are counted on their own and never as installations. Our own automation
            (demo rebuilds, tests) is on its own line. The reports are anonymous: a random id for the run, the install path,
            the version, the steps, the outcome, the PHP version and the database type; no addresses or host names are
            kept. They go to <a href="https://install.exponential.earth/schema/telemetry.schema.json">install.exponential.earth</a>
            and are turned off with <code>[SetupSettings] Telemetry=disabled</code>, <code>EXP_SETUP_TELEMETRY=0</code> or
            <code>DO_NOT_TRACK=1</code>.</p>
    </section>

    <section class="dl-section" id="packagist" aria-labelledby="ds-pk-title">
        <p class="sc-eyebrow">Composer</p>
        <h2 class="dl-h2" id="ds-pk-title">Every se7enxweb package on Packagist</h2>
        <p class="dl-sub">All Composer packages published by se7enxweb, ordered by total installs as Packagist counts them.
            Search, sort by any column, switch to cards, and copy the install command of each.</p>
        {include uri='design:exppackagestats/section.tpl' view=$pks_packagist json_url=$pks_json_packagist limit=25 tz_label='PT' schedule='every 6 hours'}
    </section>

    <section class="dl-section" id="npm" aria-labelledby="ds-npm-title">
        <p class="sc-eyebrow">JavaScript and TypeScript</p>
        <h2 class="dl-h2" id="ds-npm-title">Every se7enxweb package on npm</h2>
        <p class="dl-sub">The client libraries, framework integrations and tools for the Exponential APIs that se7enxweb
            publishes on npm, ordered by downloads since each package's first publish.</p>
        {include uri='design:exppackagestats/section.tpl' view=$pks_npm json_url=$pks_json_npm limit=50 tz_label='PT' schedule='every 6 hours'}
    </section>

{undef $groups $group_names $rows $clones $views $rels $pk $sf $newest $relcount $assets $assetdl
       $t_clones $t_clones_n $t_views $t_views_n $t_sf $t_sf_n $sf_wanted $built
       $pks_packagist $pks_npm $pks_combined $pks_url $pks_json_packagist $pks_json_npm $wz}
{/cache-block}
{undef $pks_stamp $wz_stamp $repos $rel_latest $rel_one $rel_gh $rel_best $vparts $vkey $rel_key}

    <section class="dl-section dl-docs" id="reading" aria-labelledby="ds-read-title">
        <div class="dl-docs-text">
            <p class="sc-eyebrow">Sources and periods</p>
            <h2 class="dl-h2" id="ds-read-title">How to read the figures</h2>
            <ol class="dl-docs-steps">
                <li><b>Clones and page views</b> come from GitHub's traffic API and cover the last 14 days only; GitHub keeps no older traffic.</li>
                <li><b>Composer installs</b> are Packagist's counts: all time as Packagist reports it; the last day, 7 days and 30 days from its daily figures, ending on the last whole day (UTC).</li>
                <li><b>npm downloads</b> are npm's daily counts: the last day, 7 days and 30 days end on the last day npm has counted; all time adds up every day since each package's first publish. Both lists are renewed every 6 hours and are also published as JSON: <a href="/download/statistics/packagist.json">packagist.json</a> and <a href="/download/statistics/npm.json">npm.json</a>.</li>
                <li><b>Top movers</b> are the three packages with the largest gain of the last 7 days over the 7 days before.</li>
                <li><b>SourceForge downloads</b> count every file download since the project was registered on SourceForge.</li>
                <li><b>Stars, watchers and forks</b> are GitHub's numbers as Packagist last read them, so they are shown only for repositories published on Packagist; Packagist's fork count can differ from GitHub's.</li>
                <li><b>Installation figures</b> are the anonymous reports of every Exponential install path, from version 6.0.15 on, sent to install.exponential.earth: one count per run, upgrades on their own, our own automation on its own line. Daily and monthly totals as JSON: <a href="/download/statistics/setup-wizard.json">setup-wizard.json</a> and <a href="https://install.exponential.earth/api/v1/stats/runs">install.exponential.earth/api/v1/stats/runs</a>.</li>
                <li><b>Installer figures</b> are the Exponential Installer's public statistics for the last 30 days: daily totals of its own requests, and success rate and quickstart time from opt-in reports only.</li>
                <li>GitHub does not count downloads of a release's source archives (zip, tar.gz), so a release download figure appears only where files are attached to a release.</li>
            </ol>
            {if $node.object.data_map.description.has_content}
            <div class="ds-desc-attr">{attribute_view_gui attribute=$node.data_map.description}</div>
            {/if}
        </div>
        <ul class="dl-docs-links">
            <li><a href="/download"><b>Download</b><span>Every product with its newest release and install command</span></a></li>
            <li><a href="https://install.exponential.earth/"><b>Exponential Installer</b><span>Install Exponential with one command, and its public statistics</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/README.md"><b>Installation book</b><span>Requirements, getting the code, the console install</span></a></li>
            <li><a href="https://github.com/se7enxweb"><b>GitHub</b><span>All se7enxweb repositories</span></a></li>
            <li><a href="https://packagist.org/packages/se7enxweb/"><b>Packagist</b><span>All se7enxweb Composer packages</span></a></li>
            <li><a href="https://www.npmjs.com/~se7enxweb"><b>npm</b><span>All se7enxweb npm packages</span></a></li>
            <li><a href="https://sourceforge.net/projects/exponentialcms/"><b>SourceForge</b><span>Exponential file releases</span></a></li>
        </ul>
    </section>

    {if $node.object.data_map.show_children.data_int}
        {def $page_limit = 20
             $children = fetch_alias( 'children', hash( 'parent_node_id', $node.node_id,
                                                        'offset', $view_parameters.offset,
                                                        'sort_by', $node.sort_array,
                                                        'class_filter_type', 'exclude',
                                                        'class_filter_array', array( 'infobox' ),
                                                        'limit', $page_limit ) )
             $children_count = fetch_alias( 'children_count', hash( 'parent_node_id', $node.node_id,
                                                                    'class_filter_type', 'exclude',
                                                                    'class_filter_array', array( 'infobox' ) ) )}
        {if $children_count}
        <section class="dl-section dl-children" id="more" aria-labelledby="ds-more-title">
            <h2 class="dl-h2" id="ds-more-title">More</h2>
            {foreach $children as $child}
                {node_view_gui view='line' content_node=$child}
            {/foreach}
            {include name=navigator
                     uri='design:navigator/google.tpl'
                     page_uri=$node.url_alias
                     item_count=$children_count
                     view_parameters=$view_parameters
                     item_limit=$page_limit}
        </section>
        {/if}
        {undef $page_limit $children $children_count}
    {/if}

    {if $node.view_count|ge( 2 )}
    <p class="dl-note ds-views">This page has been viewed {$node.view_count} times.</p>
    {/if}
</article>
