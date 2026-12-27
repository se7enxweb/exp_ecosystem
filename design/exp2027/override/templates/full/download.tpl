{* Full view of the Download page (folder node 974, override.ini of the exp siteaccess, [full_download_page]).
   A browser-window product switcher (radio inputs, no JavaScript needed), one panel per product with its latest
   release, requirements, downloads and install command, then a requirements matrix, past releases and the child pages.
   Sources of the facts (checked 2026-11-11; release numbers checked 2026-12-22): the latest GitHub release of each repository, Packagist, the installation
   book (doc/eng-us/install/02-requirements.md, 03-getting-the-code.md, 07-console-install.md) and the platforms'
   own READMEs and install guides. The version numbers come from the server only
   (release catalog and GitHub releases, renewed every 15 minutes): a browser script used to write an older snapshot
   over them. The Platform tabs list every version line in one table (parts/version_table.tpl). The packages behind
   the products are on their own view, /download/(list)/packages (parts/package_list.tpl). Styles: stylesheets/download.css, code blocks and copy
   buttons from stackcompare.css (.sc-code, .sc-copy, javascript/copycode.js). *}
{set-block scope=global variable=cache_ttl}900{/set-block}
{set-block scope=root variable=cache_ttl}900{/set-block}
{* Release numbers of the product tabs, from the release catalog of exppackagestats (timer every 15 minutes;
   this view is cached 15 minutes): the newest release of each line. The value after each fetch is used when
   the catalog does not know the line. The Nexus 1.x.0.x lines are not in the catalog and stay typed here. *}
{def $dl_r_exp=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential', 'line', '6.0' ) )}
{def $dl_exp=first_set( $dl_r_exp.version, 'v6.0.14' )}
{def $dl_exp_date=first_set( $dl_r_exp.time, 1780845068 )|datetime( 'custom', '%Y-%m-%d' )}
{def $dl_r_nx6=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-nexus', 'line', '6.0' ) )}
{def $dl_nx6=first_set( $dl_r_nx6.version, 'v6.0.0.1' )}
{def $dl_r_nx25=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-nexus', 'line', '2.5' ) )}
{def $dl_nx25=first_set( $dl_r_nx25.version, 'v2.5.0.14' )}
{def $dl_r_lg6=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-legacy', 'line', '6.0' ) )}
{def $dl_lg6=first_set( $dl_r_lg6.version, 'v6.0.0.0' )}
{def $dl_r_lg5=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-legacy', 'line', '5.0' ) )}
{def $dl_lg5=first_set( $dl_r_lg5.version, 'v5.0.3.12' )}
{def $dl_lg5_date=first_set( $dl_r_lg5.time, 1797777468 )|datetime( 'custom', '%Y-%m-%d' )}
{def $dl_r_lg46=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-legacy', 'line', '4.6' ) )}
{def $dl_lg46=first_set( $dl_r_lg46.version, 'v4.6.23.16' )}
{def $dl_r_lg33=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-legacy', 'line', '3.3' ) )}
{def $dl_lg33=first_set( $dl_r_lg33.version, 'v3.3.44.22' )}
{def $dl_r_lg25=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-legacy', 'line', '2.5' ) )}
{def $dl_lg25=first_set( $dl_r_lg25.version, 'v2.5.0.15' )}
{def $dl_r_sk2=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-dxp-skeleton', 'line', '2.0' ) )}
{def $dl_sk2=first_set( $dl_r_sk2.version, 'v2.0.0.10' )}
{def $dl_sk2_date=first_set( $dl_r_sk2.time, 1797788856 )|datetime( 'custom', '%Y-%m-%d' )}
{def $dl_r_sk3=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-dxp-skeleton', 'line', '3.0' ) )}
{def $dl_sk3=first_set( $dl_r_sk3.version, 'v3.0.0.1' )}
{def $dl_r_bas=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponentialbasic', 'line', '2.4' ) )}
{def $dl_bas=first_set( $dl_r_bas.version, 'v2.4.0.11' )}
{def $dl_bas_date=first_set( $dl_r_bas.time, 1797417919 )|datetime( 'custom', '%Y-%m-%d' )}
{def $dl_r_v4s=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-v4x-dxp-skeleton', 'line', '1.0' ) )
     $dl_r_p32=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform', 'line', '3.2' ) )
     $dl_r_d25=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-dxp', 'line', '2.5' ) )}
{* The Nexus 1.x.0.x lines are not in the release catalog (Packagist files them under the upstream Media Site 1.x
   versions). They come from the GitHub releases of the repository (github_stats, first page, renewed by the cronjob
   part ezerefreshdownloadstatistics): the highest version of each three-part line that is neither a draft nor a
   pre-release. The values typed here are the floor, kept when the line is not on that page. *}
{def $dl_nx1=hash( 'n130', hash( 'version', '1.3.0.16', 'date', '2026-12-20', 'key', 1003000016 ),
                   'n120', hash( 'version', 'v1.2.0.11', 'date', '2026-12-20', 'key', 1002000011 ),
                   'n110', hash( 'version', 'v1.1.0.17', 'date', '2026-12-21', 'key', 1001000017 ),
                   'n100', hash( 'version', '1.0.0.18', 'date', '2026-12-21', 'key', 1000000018 ) )
     $dl_gh=github_stats( 'se7enxweb/exponential-platform-nexus', 'releases' )
     $dl_vp=array()
     $dl_vk=0
     $dl_lk=''}
{if and( is_array( $dl_gh ), is_set( $dl_gh.error )|not )}
    {foreach $dl_gh as $dl_gr}
        {if and( is_set( $dl_gr.tag_name ), $dl_gr.draft|not, $dl_gr.prerelease|not )}
            {set $dl_vp=$dl_gr.tag_name|explode( 'v' )|implode( '' )|explode( '.' )}
            {if $dl_vp|count|eq( 4 )}
                {set $dl_lk=concat( 'n', $dl_vp[0], $dl_vp[1], $dl_vp[2] )
                     $dl_vk=$dl_vp[0]|int|mul( 1000 )|sum( $dl_vp[1]|int )|mul( 1000 )|sum( $dl_vp[2]|int )|mul( 1000 )|sum( $dl_vp[3]|int )}
                {if and( is_set( $dl_nx1[$dl_lk] ), $dl_vk|gt( $dl_nx1[$dl_lk].key ) )}
                    {set $dl_nx1=$dl_nx1|merge( hash( $dl_lk, hash( 'version', $dl_gr.tag_name, 'date', $dl_gr.published_at|extract_left( 10 ), 'key', $dl_vk ) ) )}
                {/if}
            {/if}
        {/if}
    {/foreach}
{/if}
{undef $dl_gh $dl_vp $dl_vk $dl_lk}
{if and( is_set( $view_parameters.list ), $view_parameters.list|eq( 'packages' ) )}
{include uri='design:parts/package_list.tpl' page_url=$node.url_alias}
{else}
{def $dl_rc=fetch( 'exppackagestats', 'releases', hash( 'families', array( 'synergy' ) ) )}
<article class="dl-page">
    <header class="dl-head">
        <p class="sc-eyebrow">Free and open source software</p>
        <h1 class="dl-title">{$node.data_map.name.content|wash}</h1>
        {if $node.object.data_map.short_description.has_content}
        <div class="dl-lead">{attribute_view_gui attribute=$node.data_map.short_description}</div>
        {/if}
        <ul class="dl-stats">
            <li><b>5</b> products</li>
            <li>Exponential <b>{$dl_exp|trim( 'v' )|wash}</b> latest release</li>
            <li><b>6.0.15</b> on the main branch</li>
            <li>PHP <b>8.0 to 8.6</b></li>
            <li><b>6</b> database engines</li>
        </ul>
        <nav class="dl-jump" aria-label="On this page">
            <a href="#get">Products</a>
            <a href="#starters">Starters</a>
            <a href="#synergy">7x Synergy</a>
            <a href="#requirements">Requirements</a>
            <a href="#documentation">Documentation</a>
            <a href="#more">Past releases and help</a>
            <a href={concat( $node.url_alias, '/(list)/packages' )|ezurl}>All packages</a>
        </nav>
    </header>

    <section class="dl-section" id="get" aria-labelledby="dl-get-title">
        <h2 class="dl-h2" id="dl-get-title">Choose a product</h2>
        <p class="dl-sub">Each tab is one product. The Platform tabs list every version line, the newest first, each with its
            latest release, the downloads and the command that installs it.</p>

        <div class="dl-window" id="dl-window">
            <div class="dl-chrome">
                <span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>
                <span class="dl-address"><span class="dl-lock" aria-hidden="true"></span>github.com/se7enxweb</span>
                {if $dl_rc.available}<span class="dl-live is-live" id="dl-live">Checked <time datetime="{$dl_rc.fetched_at|datetime( 'custom', '%Y-%m-%dT%H:%i:%sZ' )}">{$dl_rc.fetched_at|l10n( 'shortdatetime' )}</time></span>{/if}
            </div>

            <input type="radio" name="dl-tab" id="dl-tab-exp" class="dl-radio" checked>
            <input type="radio" name="dl-tab" id="dl-tab-nexus" class="dl-radio">
            <input type="radio" name="dl-tab" id="dl-tab-legacy" class="dl-radio">
            <input type="radio" name="dl-tab" id="dl-tab-dxp" class="dl-radio">
            <input type="radio" name="dl-tab" id="dl-tab-basic" class="dl-radio">

            <div class="dl-tabs">
                <label for="dl-tab-exp" class="dl-tab dl-tab-exp"><span class="dl-tab-star-name"><svg class="dl-star-sm" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M12 2.5l2.94 5.96 6.58.96-4.76 4.64 1.12 6.55L12 17.52l-5.88 3.09 1.12-6.55L2.48 9.42l6.58-.96z"/></svg>Exponential 6</span><small>Recommended &middot; {$dl_exp|wash} / 6.0.15</small></label>
                <label for="dl-tab-nexus" class="dl-tab dl-tab-nexus">Platform Nexus<small>Versions v6 to v2</small></label>
                <label for="dl-tab-legacy" class="dl-tab dl-tab-legacy">Platform Legacy<small>Versions v6 to v2</small></label>
                <label for="dl-tab-dxp" class="dl-tab dl-tab-dxp">Platform DXP<small>Versions v6 to v2</small></label>
                <label for="dl-tab-basic" class="dl-tab dl-tab-basic">Exponential Basic<small>{$dl_bas|wash}</small></label>
            </div>

            <div class="dl-panels">

                {* ---------- Exponential 6 ---------- *}
                <section class="dl-panel dl-panel-exp" id="exponential-6" aria-labelledby="dl-exp-title">
                    <div class="dl-main">
                        <p class="dl-kicker">The CMS: kernel, administration and site</p>
                        <div class="dl-name-row">
                            <h3 class="dl-name" id="dl-exp-title">Exponential 6</h3>
                            <p class="dl-recommended">
                                <svg class="dl-star" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M12 2.5l2.94 5.96 6.58.96-4.76 4.64 1.12 6.55L12 17.52l-5.88 3.09 1.12-6.55L2.48 9.42l6.58-.96z"/></svg>
                                <span><b>Strongly recommended</b> The product to start with</span>
                            </p>
                        </div>
                        <div class="dl-badges">
                            <a class="dl-badge dl-badge-latest" href="https://github.com/se7enxweb/exponential/releases/tag/{$dl_exp|wash}">Latest release <b>{$dl_exp|wash}</b></a>
                            <span class="dl-badge">Released <time datetime="{$dl_exp_date}">{$dl_exp_date}</time></span>
                            <span class="dl-badge dl-badge-next">6.0.15 on the main branch</span>
                        </div>
                        <p class="dl-text">The stable, easy to use content management system that leaves you free to focus on your
                            design and content. 6.0.15 is the current line: it is developed on the <code>main</code> branch
                            and has no release tag yet.</p>
                        <dl class="dl-facts">
                            <div><dt>PHP</dt><dd>8.0 to 8.6 on the 6.0.15 line, PHP 8.6 out of the box (7.4 usable without support); the 6.0.14 release needs 8.1 or later</dd></div>
                            <div><dt>Databases</dt><dd>SQLite 3 (default, no server), PostgreSQL, MongoDB, MariaDB, Oracle, MySQL</dd></div>
                            <div><dt>Web server</dt><dd>None needed to start (Velocity or PHP's built-in server); Apache or nginx with PHP-FPM</dd></div>
                            <div><dt>License</dt><dd>GNU GPL v2 or later</dd></div>
                        </dl>
                        <div class="dl-buttons">
                            <a class="dl-btn dl-btn-primary" href="https://github.com/se7enxweb/exponential/archive/refs/tags/{$dl_exp|wash}.zip">Download zip</a>
                            <a class="dl-btn" href="https://github.com/se7enxweb/exponential/archive/refs/tags/{$dl_exp|wash}.tar.gz">tar.gz</a>
                            <a class="dl-btn" href="https://sourceforge.net/projects/exponentialcms/files/latest/download">SourceForge</a>
                            <a class="dl-btn" href="https://packagist.org/packages/se7enxweb/exponential">Packagist</a>
                            <a class="dl-btn" href="https://github.com/se7enxweb/exponential/archive/refs/heads/main.zip">6.0.15 snapshot (main.zip)</a>
                        </div>
                    </div>
                    <div class="dl-side">
                        <p class="dl-cmd-title">Install the 6.0.15 line <span class="dl-tag">Recommended</span></p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#dl-cmd-exp" aria-label="Copy the Exponential 6.0.15 install commands">Copy</button>
<pre id="dl-cmd-exp"><code>composer create-project se7enxweb/exponential:dev-main exponential
cd exponential
php bin/php/console exp:install --apply
php bin/php/console exp:webserver start --reconfigure --engine=php --port=8087</code></pre>
                        </div>
                        <p class="dl-note">SQLite, no database server needed. Then open <code>http://localhost:8087/</code> and sign in with the administrator <code>exp:install</code> printed.</p>
                        <p class="dl-cmd-title">Or pin the latest release</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#dl-cmd-exp-release" aria-label="Copy the Exponential release install command">Copy</button>
<pre id="dl-cmd-exp-release"><code>composer create-project se7enxweb/exponential:{$dl_exp|wash} exponential</code></pre>
                        </div>
                        <p class="dl-note">The 6.0.14 tag asks for PHPUnit 13.0.0 as a development tool, which needs PHP 8.4; on PHP 8.1 to 8.3 follow <a href="https://doc.exponential.earth/exphelp/viewer/install/03-getting-the-code.md">Getting the code, 3.3</a>.</p>
                        <ul class="dl-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/README.md">Installation book</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/changelogs/6.0/6.0.15.md">Changelog 6.0.15</a></li>
                            <li><a href="https://demo.exponential.earth/">Online demo</a></li>
                            <li><a href="/about/about-exponential/screenshots">Screenshots</a></li>
                        </ul>
                    </div>
                </section>

                {* ---------- Exponential Platform Nexus ---------- *}
                <section class="dl-panel dl-panel-nexus dl-panel-wide" id="platform-nexus" aria-labelledby="dl-nexus-title">
                    <div class="dl-main">
                        <p class="dl-kicker">The media site on the DXP, with Exponential Platform Layouts and SQLite</p>
                        <h3 class="dl-name" id="dl-nexus-title">Exponential Platform Nexus</h3>
                        <p class="dl-text">A complete media site with tags and the page builder, on SQLite by default. Take the newest version line your PHP allows; the older lines are maintained for existing sites.</p>
                        {include uri='design:parts/version_table.tpl' vt_id='nexus' vt_name='Exponential Platform Nexus'
                                 vt_rows=array( hash( 'gen', 'v6', 'line', '6.0.0.x', 'repo', 'exponential-platform-nexus', 'version', $dl_nx6, 'time', first_set( $dl_r_nx6.time, 0 ), 'php', '8.4+', 'what', 'Symfony 8, Exponential Platform DXP v3.0, both kernels on one database', 'command', concat( 'composer create-project se7enxweb/exponential-platform-nexus:', $dl_nx6, ' nexus' ) ),
                                                hash( 'gen', 'v5', 'line', '1.3.0.x', 'repo', 'exponential-platform-nexus', 'version', $dl_nx1.n130.version, 'time', $dl_nx1.n130.date, 'php', '8.4+', 'what', 'Symfony 7.4 LTS, DXP 5, Exponential Platform Layouts 2', 'command', concat( 'composer create-project se7enxweb/exponential-platform-nexus:', $dl_nx1.n130.version, ' nexus' ) ),
                                                hash( 'gen', 'v4', 'line', '1.2.0.x', 'repo', 'exponential-platform-nexus', 'version', $dl_nx1.n120.version, 'time', $dl_nx1.n120.date, 'php', '8.2+', 'what', 'Symfony 5.4 LTS, DXP 4.6', 'command', concat( 'composer create-project se7enxweb/exponential-platform-nexus:', $dl_nx1.n120.version, ' nexus' ) ),
                                                hash( 'gen', 'v3', 'line', '1.1.0.x', 'repo', 'exponential-platform-nexus', 'version', $dl_nx1.n110.version, 'time', $dl_nx1.n110.date, 'php', '8.0+', 'what', 'Symfony 5.4 LTS, Platform 3.3 with the legacy kernel', 'command', concat( 'composer create-project se7enxweb/exponential-platform-nexus:', $dl_nx1.n110.version, ' nexus' ) ),
                                                hash( 'gen', 'v2', 'line', '2.5.0.x', 'repo', 'exponential-platform-nexus', 'version', $dl_nx25, 'time', first_set( $dl_r_nx25.time, 0 ), 'php', '8.0+', 'what', 'Symfony 3.4, Platform 2.5', 'command', concat( 'composer create-project se7enxweb/exponential-platform-nexus:', $dl_nx25, ' nexus' ) ),
                                                hash( 'gen', 'v2', 'line', '1.0.0.x', 'repo', 'exponential-platform-nexus', 'version', $dl_nx1.n100.version, 'time', $dl_nx1.n100.date, 'php', '8.0+', 'what', 'Symfony 3.4, Platform Legacy and Layouts 1: the first Nexus', 'command', concat( 'composer create-project se7enxweb/exponential-platform-nexus:', $dl_nx1.n100.version, ' nexus' ) ) )}
                        <p class="dl-note">Always name a version, as these commands do: without one, Composer installs the upstream Media Site 3.1.6 that Packagist lists under the same name.</p>
                        <dl class="dl-facts">
                            <div><dt>Databases</dt><dd>SQLite 3.35+ (default), MySQL 8.0+, MariaDB 10.3+, PostgreSQL 14+</dd></div>
                            <div><dt>Also needs</dt><dd>Composer 2, Node.js for the theme build</dd></div>
                        </dl>
                        <ul class="dl-links">
                            <li><a href="https://github.com/se7enxweb/exponential-platform-nexus/blob/1.3.0.x/doc/INSTALL.md">Installation guide</a></li>
                            <li><a href="https://github.com/se7enxweb/exponential-platform-nexus/releases">All releases</a></li>
                            <li><a href="https://packagist.org/packages/se7enxweb/exponential-platform-nexus">Packagist</a></li>
                            <li><a href="https://sourceforge.net/projects/exponential-platform-nexus/files/latest/download">SourceForge</a></li>
                            <li><a href="https://platform.exponential.earth/about/demo">Online demo</a></li>
                            <li><a href="https://platform.exponential.earth/about/screenshots">Screenshots</a></li>
                        </ul>
                    </div>
                </section>

                {* ---------- Exponential Platform Legacy ---------- *}
                <section class="dl-panel dl-panel-legacy dl-panel-wide" id="platform-legacy" aria-labelledby="dl-legacy-title">
                    <div class="dl-main">
                        <p class="dl-kicker">The Platform with the full legacy kernel</p>
                        <h3 class="dl-name" id="dl-legacy-title">Exponential Platform Legacy</h3>
                        <p class="dl-text">The Platform with the Legacy Bridge switched on: the legacy kernel, its administration and siteaccesses run inside one Symfony application.</p>
                        {include uri='design:parts/version_table.tpl' vt_id='legacy' vt_name='Exponential Platform Legacy'
                                 vt_rows=array( hash( 'gen', 'v6', 'line', '6.0', 'repo', 'exponential-platform-legacy', 'version', $dl_lg6, 'time', first_set( $dl_r_lg6.time, 0 ), 'php', '8.4+', 'what', 'Symfony 8, Exponential Platform DXP v3.0', 'command', concat( 'composer create-project se7enxweb/exponential-platform-legacy:', $dl_lg6, ' exponential_website' ) ),
                                                hash( 'gen', 'v5', 'line', '5.0', 'repo', 'exponential-platform-legacy', 'version', $dl_lg5, 'time', first_set( $dl_r_lg5.time, 0 ), 'php', '8.3+', 'what', 'Symfony 7.4 LTS', 'command', concat( 'composer create-project se7enxweb/exponential-platform-legacy:', $dl_lg5, ' exponential_website' ) ),
                                                hash( 'gen', 'v4', 'line', '4.6', 'repo', 'exponential-platform-legacy', 'version', $dl_lg46, 'time', first_set( $dl_r_lg46.time, 0 ), 'php', '7.4+', 'what', 'Symfony 5.4 LTS', 'command', concat( 'composer create-project se7enxweb/exponential-platform-legacy:', $dl_lg46, ' exponential_website' ) ),
                                                hash( 'gen', 'v3', 'line', '3.3', 'repo', 'exponential-platform-legacy', 'version', $dl_lg33, 'time', first_set( $dl_r_lg33.time, 0 ), 'php', '8.0+', 'what', 'Symfony 5.4 LTS', 'command', concat( 'composer create-project se7enxweb/exponential-platform-legacy:', $dl_lg33, ' exponential_website' ) ),
                                                hash( 'gen', 'v2', 'line', '2.5', 'repo', 'exponential-platform-legacy', 'version', $dl_lg25, 'time', first_set( $dl_r_lg25.time, 0 ), 'php', '7.1+', 'what', 'Symfony 3.4', 'command', concat( 'composer create-project se7enxweb/exponential-platform-legacy:', $dl_lg25, ' exponential_website' ) ) )}
                        <p class="dl-note">Always name a version, as these commands do: the package holds several version lines.</p>
                        <dl class="dl-facts">
                            <div><dt>Databases</dt><dd>MySQL 8.0+, MariaDB 10.3+, PostgreSQL 14+, SQLite 3.35+ (development and testing)</dd></div>
                            <div><dt>Also needs</dt><dd>Composer 2, Apache 2.4 or nginx 1.18+, Node.js and Yarn</dd></div>
                        </dl>
                        <ul class="dl-links">
                            <li><a href="https://github.com/se7enxweb/exponential-platform-legacy/blob/5.x/INSTALL.md">Installation guide</a></li>
                            <li><a href="https://github.com/se7enxweb/exponential-platform-legacy/releases">All releases</a></li>
                            <li><a href="https://packagist.org/packages/se7enxweb/exponential-platform-legacy">Packagist</a></li>
                            <li><a href="https://platform.exponential.earth/about/demo">Online demo</a></li>
                            <li><a href="https://platform.exponential.earth/about/screenshots">Screenshots</a></li>
                        </ul>
                    </div>
                </section>

                {* ---------- Exponential Platform DXP ---------- *}
                <section class="dl-panel dl-panel-dxp dl-panel-wide" id="platform-dxp" aria-labelledby="dl-dxp-title">
                    <div class="dl-main">
                        <p class="dl-kicker">The new-stack digital experience platform</p>
                        <h3 class="dl-name" id="dl-dxp-title">Exponential Platform DXP</h3>
                        <p class="dl-text">The Platform without the legacy kernel: a single Symfony application, ready to build a project on.</p>
                        {include uri='design:parts/version_table.tpl' vt_id='dxp' vt_name='Exponential Platform DXP'
                                 vt_rows=array( hash( 'gen', 'v6', 'line', '3.0', 'repo', 'exponential-platform-dxp-skeleton', 'version', $dl_sk3, 'time', first_set( $dl_r_sk3.time, 0 ), 'php', '8.4+', 'what', 'Symfony 8, project skeleton', 'command', concat( 'composer create-project se7enxweb/exponential-platform-dxp-skeleton:', $dl_sk3, ' exponential_website' ) ),
                                                hash( 'gen', 'v5', 'line', '2.0', 'repo', 'exponential-platform-dxp-skeleton', 'version', $dl_sk2, 'time', first_set( $dl_r_sk2.time, 0 ), 'php', '8.3+', 'what', 'Symfony 7.4 LTS, project skeleton', 'command', concat( 'composer create-project se7enxweb/exponential-platform-dxp-skeleton:', $dl_sk2, ' exponential_website' ) ),
                                                hash( 'gen', 'v4', 'line', '4.6', 'repo', 'exponential-platform-v4x-dxp-skeleton', 'version', first_set( $dl_r_v4s.version, 'v1.0.0.7' ), 'time', first_set( $dl_r_v4s.time, 0 ), 'php', '7.4+', 'what', 'Symfony 5.4 LTS, project skeleton', 'command', concat( 'composer create-project se7enxweb/exponential-platform-v4x-dxp-skeleton:', first_set( $dl_r_v4s.version, 'v1.0.0.7' ), ' exponential_website' ) ),
                                                hash( 'gen', 'v3', 'line', '3.2', 'repo', 'exponential-platform', 'version', first_set( $dl_r_p32.version, 'v3.2.13' ), 'time', first_set( $dl_r_p32.time, 0 ), 'php', '7.4+', 'what', 'Symfony 5.4 LTS, complete project', 'command', concat( 'composer create-project se7enxweb/exponential-platform:', first_set( $dl_r_p32.version, 'v3.2.13' ), ' exponential_website' ) ),
                                                hash( 'gen', 'v2', 'line', '2.5', 'repo', 'exponential-platform-dxp', 'version', first_set( $dl_r_d25.version, 'v2.5.32.3' ), 'time', first_set( $dl_r_d25.time, 0 ), 'php', '7.4+', 'what', 'Symfony 3.4, package set for an existing project', 'command', concat( 'composer require se7enxweb/exponential-platform-dxp:', first_set( $dl_r_d25.version, 'v2.5.32.3' ) ), 'set', true() ) )}
                        <p class="dl-note">After the install, configure <code>.env.local</code> and import the database as the installation guide describes.</p>
                        <dl class="dl-facts">
                            <div><dt>Databases</dt><dd>MySQL 8.0+, MariaDB 10.3+, PostgreSQL 14+, SQLite 3.35+ (development and testing)</dd></div>
                            <div><dt>Also needs</dt><dd>Composer 2, Apache 2.4 or nginx 1.18+, Node.js 20 LTS and Yarn</dd></div>
                        </dl>
                        <ul class="dl-links">
                            <li><a href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton/blob/5.x/INSTALL.md">Installation guide</a></li>
                            <li><a href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton/releases">All releases</a></li>
                            <li><a href="https://packagist.org/packages/se7enxweb/exponential-platform-dxp-skeleton">Packagist</a></li>
                            <li><a href="https://platform.exponential.earth/about/demo">Online demo</a></li>
                            <li><a href="https://platform.exponential.earth/about/screenshots">Screenshots</a></li>
                        </ul>
                    </div>
                </section>

                {* ---------- Exponential Basic ---------- *}
                <section class="dl-panel dl-panel-basic" id="exponential-basic" aria-labelledby="dl-basic-title">
                    <div class="dl-main">
                        <p class="dl-kicker">The classic 2.x CMS, modernized for PHP 8</p>
                        <h3 class="dl-name" id="dl-basic-title">Exponential Basic</h3>
                        <div class="dl-badges">
                            <a class="dl-badge dl-badge-latest" href="https://github.com/se7enxweb/exponentialbasic/releases/tag/{$dl_bas|wash}">Latest release <b>{$dl_bas|wash}</b></a>
                            <span class="dl-badge">Released <time datetime="{$dl_bas_date}">{$dl_bas_date}</time></span>
                        </div>
                        <p class="dl-text">A small, simple content management system that keeps the design of the classic 2.x line,
                            brought up to date with PHP 8: a personal home page or a small site, standalone.</p>
                        <dl class="dl-facts">
                            <div><dt>PHP</dt><dd>8.2 or later</dd></div>
                            <div><dt>Databases</dt><dd>MySQL or SQLite</dd></div>
                            <div><dt>License</dt><dd>GNU GPL v2</dd></div>
                        </dl>
                        <div class="dl-buttons">
                            <a class="dl-btn dl-btn-primary" href="https://github.com/se7enxweb/exponentialbasic/archive/refs/tags/{$dl_bas|wash}.zip">Download zip</a>
                            <a class="dl-btn" href="https://github.com/se7enxweb/exponentialbasic/archive/refs/tags/{$dl_bas|wash}.tar.gz">tar.gz</a>
                            <a class="dl-btn" href="https://sourceforge.net/projects/exponentialbasic/files/latest/download">SourceForge</a>
                            <a class="dl-btn" href="https://packagist.org/packages/se7enxweb/exponentialbasic">Packagist</a>
                        </div>
                    </div>
                    <div class="dl-side">
                        <p class="dl-cmd-title">Install with Composer</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#dl-cmd-basic" aria-label="Copy the Exponential Basic install command">Copy</button>
<pre id="dl-cmd-basic"><code>composer create-project se7enxweb/exponentialbasic exponentialbasic</code></pre>
                        </div>
                        <p class="dl-note">Then create the database and load its schema and content as the README describes.</p>
                        <ul class="dl-links">
                            <li><a href="https://github.com/se7enxweb/exponentialbasic#installation-via-composer--packagist">Installation steps</a></li>
                            <li><a href="https://basic.exponential.earth/download">Project download page</a></li>
                            <li><a href="https://basic.exponential.earth/about/demo">Online demo</a></li>
                            <li><a href="https://basic.exponential.earth/about/screenshots">Screenshots</a></li>
                        </ul>
                    </div>
                </section>

            </div>
        </div>
    </section>

        {* Starters: ready-to-run distributions without a Packagist package, so not in the release catalog. Each row
           comes from the GitHub releases of its repository (github_stats, renewed every 15 minutes by the cronjob
           part ezerefreshdownloadstatistics): the highest version of each line (first two numbers) that is neither
           a draft nor a pre-release. *}
        {def $dl_st_repos=array( hash( 'repo', 'exponential-starter', 'name', 'Exponential 6 starter' ),
                                 hash( 'repo', 'exponential-platform-nexus-starter', 'name', 'Exponential Platform Nexus starter' ),
                                 hash( 'repo', 'exponential-platform-legacy-starter', 'name', 'Exponential Platform Legacy starter' ),
                                 hash( 'repo', 'exponential-platform-dxp-starter', 'name', 'Exponential Platform DXP starter' ),
                                 hash( 'repo', 'cjw-exponential-platform-nexus-starter', 'name', 'CJW Exponential Platform Nexus Starter' ) )
             $dl_st_lines=hash()
             $dl_st_order=array()
             $dl_st_done=hash()
             $dl_st_pick=''
             $dl_st_max=0
             $dl_st_gh=array()
             $dl_st_p=array()
             $dl_st_d=array()
             $dl_st_k=0
             $dl_st_l=''}
    <section class="dl-section" id="starters" aria-labelledby="dl-starters-title">
        <h2 class="dl-h2" id="dl-starters-title">Starters</h2>
        <p class="dl-sub">Ready-made projects to clone and run, one for each product.</p>
        <div class="dl-table-wrap"><table class="dl-matrix dl-vt">
            <thead><tr><th scope="col">Starter</th><th scope="col">Latest release</th><th scope="col">Released</th><th scope="col">Download</th><th scope="col">Install command</th></tr></thead>
            <tbody>
            {foreach $dl_st_repos as $dl_st}
                {set $dl_st_lines=hash() $dl_st_order=array() $dl_st_done=hash() $dl_st_gh=github_stats( concat( 'se7enxweb/', $dl_st.repo ), 'releases' )}
                {if and( is_array( $dl_st_gh ), is_set( $dl_st_gh.error )|not )}
                    {foreach $dl_st_gh as $dl_sr}
                        {if and( is_set( $dl_sr.tag_name ), $dl_sr.draft|not, $dl_sr.prerelease|not )}
                            {set $dl_st_p=$dl_sr.tag_name|explode( 'v' )|implode( '' )|explode( '.' ) $dl_st_k=0}
                            {foreach array( 0, 1, 2, 3 ) as $dl_vi}
                                {set $dl_st_k=$dl_st_k|mul( 1000 )}
                                {if is_set( $dl_st_p[$dl_vi] )}{set $dl_st_k=$dl_st_k|sum( $dl_st_p[$dl_vi]|int )}{/if}
                            {/foreach}
                            {set $dl_st_l=concat( 'l', $dl_st_p[0]|int, '_', first_set( $dl_st_p[1], 0 )|int )}
                            {if or( is_set( $dl_st_lines[$dl_st_l] )|not, $dl_st_k|gt( first_set( $dl_st_lines[$dl_st_l].key, 0 ) ) )}
                                {set $dl_st_d=$dl_sr.published_at|extract_left( 10 )|explode( '-' )}
                                {set $dl_st_lines=$dl_st_lines|merge( hash( $dl_st_l, hash( 'line', concat( $dl_st_p[0]|int, '.', first_set( $dl_st_p[1], 0 )|int ),
                                                                                             'version', $dl_sr.tag_name,
                                                                                             'time', maketime( 12, 0, 0, $dl_st_d[1]|int, $dl_st_d[2]|int, $dl_st_d[0]|int ),
                                                                                             'url', $dl_sr.html_url,
                                                                                             'title', first_set( $dl_sr.name, '' ),
                                                                                             'key', $dl_st_k ) ) )}
                            {/if}
                        {/if}
                    {/foreach}
                {/if}
                {* the newest line first *}
                {foreach $dl_st_lines as $dl_st_x}
                    {set $dl_st_pick='' $dl_st_max=-1}
                    {foreach $dl_st_lines as $dl_st_lk => $dl_st_ln}
                        {if and( is_set( $dl_st_done[$dl_st_lk] )|not, $dl_st_ln.key|gt( $dl_st_max ) )}{set $dl_st_pick=$dl_st_lk $dl_st_max=$dl_st_ln.key}{/if}
                    {/foreach}
                    {set $dl_st_done=$dl_st_done|merge( hash( $dl_st_pick, 1 ) ) $dl_st_order=$dl_st_order|append( $dl_st_lines[$dl_st_pick] )}
                {/foreach}
                {foreach $dl_st_order as $l max 1}
                <tr>
                    <th scope="row">{$dl_st.name|wash}</th>
                    <td data-label="Latest release"><a href="{$l.url|wash}">{$l.version|wash}</a></td>
                    <td data-label="Released"><time datetime="{$l.time|datetime( 'custom', '%Y-%m-%d' )}">{$l.time|datetime( 'custom', '%F %j, %Y' )}</time></td>
                    <td data-label="Download" class="dl-vt-files"><a class="dl-btn" href="https://github.com/se7enxweb/{$dl_st.repo|wash}/archive/refs/tags/{$l.version|wash}.zip">zip</a> <a class="dl-btn" href="https://github.com/se7enxweb/{$dl_st.repo|wash}/archive/refs/tags/{$l.version|wash}.tar.gz">tar.gz</a></td>
                    <td class="dl-vt-cmd"><div class="sc-code"><button type="button" class="sc-copy" data-copy="#dl-cmd-{$dl_st.repo|wash}" aria-label="Copy the install command of {$dl_st.name|wash}">Copy</button><pre id="dl-cmd-{$dl_st.repo|wash}"><code>git clone --depth 1 --branch {$l.version|wash} https://github.com/se7enxweb/{$dl_st.repo|wash}.git</code></pre></div></td>
                </tr>
                {/foreach}
            {/foreach}
            </tbody>
        </table></div>
    </section>
    {undef $dl_st_repos $dl_st_lines $dl_st_order $dl_st_done $dl_st_pick $dl_st_max $dl_st_gh $dl_st_p $dl_st_d $dl_st_k $dl_st_l}

    {if $dl_rc.available}
    {foreach $dl_rc.families.0.packages as $p}{if $p.name|eq( 'se7enxweb/synergy' )}
    <section class="dl-section" id="synergy" aria-labelledby="dl-synergy-title">
        <h2 class="dl-h2" id="dl-synergy-title">7x Synergy</h2>
        <p class="dl-sub">The Symfony framework, maintained by 7x for every version line the products use. The Platform
            products install it by themselves; take it from here for your own Symfony project.</p>
        <div class="dl-table-wrap"><table class="dl-matrix dl-vt">
            <thead><tr><th scope="col">Line</th><th scope="col">Latest release</th><th scope="col">Released</th><th scope="col">PHP</th><th scope="col">Download</th><th scope="col">Install command</th></tr></thead>
            <tbody>
            {foreach $p.lines as $i => $l}
                <tr>
                    <th scope="row">{$l.line|wash}{if $i|eq( 0 )} <span class="dl-badge dl-badge-latest">newest</span>{/if}</th>
                    <td data-label="Latest release"><a href="{$l.release_url|wash}">{$l.version|wash}</a></td>
                    <td data-label="Released"><time datetime="{$l.time|datetime( 'custom', '%Y-%m-%d' )}">{$l.time|datetime( 'custom', '%F %j, %Y' )}</time></td>
                    <td data-label="PHP">{if is_set( $l.php_range )}{$l.php_range|wash}{else}{$l.php|wash}{/if}</td>
                    <td data-label="Download" class="dl-vt-files"><a class="dl-btn" href="https://github.com/se7enxweb/synergy/archive/refs/tags/{$l.version|wash}.zip">zip</a> <a class="dl-btn" href="https://github.com/se7enxweb/synergy/archive/refs/tags/{$l.version|wash}.tar.gz">tar.gz</a></td>
                    <td class="dl-vt-cmd"><div class="sc-code"><button type="button" class="sc-copy" data-copy="#dl-cmd-synergy-{$i}" aria-label="Copy the install command of 7x Synergy {$l.version|wash}">Copy</button><pre id="dl-cmd-synergy-{$i}"><code>{$l.command|wash}</code></pre></div></td>
                </tr>
            {/foreach}
            </tbody>
        </table></div>
        <p class="dl-note">Looking for a single library, bridge or add-on? The products bring what they need. All of them are in the
            <a href={concat( $node.url_alias, '/(list)/packages' )|ezurl}>package list</a>.</p>
    </section>
    {/if}{/foreach}
    {/if}

    <section class="dl-section" id="requirements" aria-labelledby="dl-req-title">
        <h2 class="dl-h2" id="dl-req-title">Requirements and databases</h2>
        <p class="dl-sub">What each product needs on the server, with Composer 2. The PHP version of every line is in the tabs above.</p>
        <div class="dl-table-wrap">
            <table class="dl-matrix dl-req">
                <thead><tr><th scope="col">Product</th><th scope="col">PHP</th><th scope="col">Databases</th></tr></thead>
                <tbody>
                    <tr><th scope="row">Exponential 6</th><td data-label="PHP">6.0.15 line: 8.0 to 8.6; {$dl_exp|trim( 'v' )|wash}: 8.1 or later</td><td data-label="Databases">SQLite 3.33+ (default, no server), PostgreSQL 13+, MongoDB 6.0+, MariaDB, Oracle 19c, MySQL</td></tr>
                    <tr><th scope="row">Platform Nexus</th><td data-label="PHP">8.0 or later, by line</td><td data-label="Databases">SQLite 3.35+ (default), MySQL 8.0+, MariaDB 10.3+, PostgreSQL 14+</td></tr>
                    <tr><th scope="row">Platform Legacy and DXP</th><td data-label="PHP">7.1 or later, by line</td><td data-label="Databases">MySQL 8.0+, MariaDB 10.3+, PostgreSQL 14+, SQLite 3.35+ (development and testing)</td></tr>
                    <tr><th scope="row">Exponential Basic</th><td data-label="PHP">8.2 or later</td><td data-label="Databases">MySQL, SQLite</td></tr>
                </tbody>
            </table>
        </div>
        <p class="dl-note">Details: <a href="https://doc.exponential.earth/exphelp/viewer/install/02-requirements.md">Requirements</a> and
            <a href="https://doc.exponential.earth/exphelp/viewer/help/database-support.md">Database support</a>.</p>
    </section>

    <section class="dl-section dl-docs" id="documentation" aria-labelledby="dl-docs-title">
        <div class="dl-docs-text">
            <p class="sc-eyebrow">Before you ask for help</p>
            <h2 class="dl-h2" id="dl-docs-title">Read the Exponential Documentation first</h2>
            <p>Most questions about installing, running and upgrading Exponential already have a written answer:
                <b>8,817 English pages</b> on doc.exponential.earth, with a search box on every page. The installation
                book alone has 17 chapters, from the requirements to troubleshooting, upgrading and security hardening.
                It is free, and licensed under the <a href="https://doc.exponential.earth/exphelp/viewer/help/free-documentation.md">GNU Free Documentation License 1.3</a>.</p>
            <ol class="dl-docs-steps">
                <li><b>Search the documentation.</b> The error message or the task usually finds the page.</li>
                <li><b>Ask the community</b> on the forums, Telegram, Discord or Slack, at no cost.</li>
                <li><b>Paid support</b> from 7x or any PHP agency when you need it faster.
                    See <a href="/support">Get support</a>.</li>
            </ol>
            <a class="dl-btn dl-btn-primary" href="https://doc.exponential.earth/">Open the documentation</a>
        </div>
        <ul class="dl-docs-links">
            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/README.md"><b>The installation book</b><span>Chapters 1 to 17: requirements to migrating</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/12-troubleshooting.md"><b>Troubleshooting</b><span>Symptoms, causes and fixes</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/when-something-goes-wrong.md"><b>When something goes wrong</b><span>Where to look first, step by step</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/11-upgrading.md"><b>Upgrading</b><span>Moving a site to a newer release</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/13-security-hardening.md"><b>Security hardening</b><span>Before a site goes live</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/getting-started.md"><b>Getting started</b><span>Your first steps after installing</span></a></li>
        </ul>
    </section>

    {* Past releases and the child pages of the folder, as one row of links *}
    <section class="dl-section" id="more" aria-labelledby="dl-more-title">
        <h2 class="dl-h2" id="dl-more-title">Past releases and help</h2>
        <ul class="dl-links dl-more">
            <li><a href="https://github.com/se7enxweb/exponential/releases">GitHub releases</a></li>
            <li><a href="https://sourceforge.net/projects/exponentialcms/files/">SourceForge mirror</a></li>
            <li><a href="/about/project/changelog">Changelogs</a></li>
            <li><a href={concat( $node.url_alias, '/(list)/packages' )|ezurl}>All packages</a></li>
            {foreach fetch_alias( 'children', hash( 'parent_node_id', $node.node_id, 'sort_by', $node.sort_array, 'class_filter_type', 'exclude', 'class_filter_array', array( 'infobox' ), 'limit', 20 ) ) as $child}
            <li><a href={cond( and( $child.class_identifier|eq( 'link' ), $child.data_map.location.has_content ), $child.data_map.location.content, $child.url_alias )|ezurl}>{$child.name|wash}</a></li>
            {/foreach}
        </ul>
    </section>

    {if $node.view_count|ge( 2 )}
    <div class="mt-4 d-flex justify-content-end gap-3">
        <div class="decorative-header">Page Views: {$node.view_count}</div>
    </div>
    {/if}
{undef $dl_rc}
</article>
{/if}
{undef $dl_r_exp $dl_r_nx6 $dl_r_nx25 $dl_r_lg6 $dl_r_lg5 $dl_r_lg46 $dl_r_lg33 $dl_r_lg25 $dl_r_sk2 $dl_r_sk3 $dl_r_bas $dl_r_v4s $dl_r_p32 $dl_r_d25}
{undef $dl_nx1 $dl_exp $dl_exp_date $dl_nx6 $dl_nx25 $dl_lg6 $dl_lg5 $dl_lg5_date $dl_lg46 $dl_lg33 $dl_lg25 $dl_sk2 $dl_sk2_date $dl_sk3 $dl_bas $dl_bas_date}
