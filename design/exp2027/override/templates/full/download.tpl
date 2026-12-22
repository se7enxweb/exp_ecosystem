{* Full view of the Download page (folder node 974, override.ini of the exp siteaccess, [full_download_page]).
   A browser-window product switcher (radio inputs, no JavaScript needed), one panel per product with its latest
   release, requirements, downloads and install command, then a requirements matrix, past releases and the child pages.
   Sources of the facts (checked 2026-11-11; release numbers checked 2026-12-22): the latest GitHub release of each repository, Packagist, the installation
   book (doc/eng-us/install/02-requirements.md, 03-getting-the-code.md, 07-console-install.md) and the platforms'
   own READMEs and install guides. javascript/download.js refreshes the release tags, dates, archive links and pinned
   versions from javascript/github-activity.json (hourly snapshot) when the snapshot has a newer release of the same
   line; without JavaScript the values below are shown. Styles: stylesheets/download.css, code blocks and copy
   buttons from stackcompare.css (.sc-code, .sc-copy, javascript/copycode.js). *}
{set-block scope=global variable=cache_ttl}900{/set-block}
{set-block scope=root variable=cache_ttl}900{/set-block}
{* Release numbers of the product tabs, from the release catalog of exppackagestats (timer every 15 minutes;
   this view is cached 15 minutes): the newest release of each line. The value after each fetch is used when
   the catalog does not know the line. The Nexus 1.x.0.x lines are not in the catalog and stay typed here. *}
{def $dl_r_exp=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential', 'line', '6.0' ) )}
{def $dl_exp=first_set( $dl_r_exp.version, 'v6.0.14' )}
{def $dl_exp_date=first_set( $dl_r_exp.time, 1780845068 )|datetime( 'custom', '%Y-%m-%d' )}
{undef $dl_r_exp}
{def $dl_r_nx6=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-nexus', 'line', '6.0' ) )}
{def $dl_nx6=first_set( $dl_r_nx6.version, 'v6.0.0.1' )}
{undef $dl_r_nx6}
{def $dl_r_nx25=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-nexus', 'line', '2.5' ) )}
{def $dl_nx25=first_set( $dl_r_nx25.version, 'v2.5.0.14' )}
{undef $dl_r_nx25}
{def $dl_r_lg6=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-legacy', 'line', '6.0' ) )}
{def $dl_lg6=first_set( $dl_r_lg6.version, 'v6.0.0.0' )}
{undef $dl_r_lg6}
{def $dl_r_lg5=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-legacy', 'line', '5.0' ) )}
{def $dl_lg5=first_set( $dl_r_lg5.version, 'v5.0.3.12' )}
{def $dl_lg5_date=first_set( $dl_r_lg5.time, 1797777468 )|datetime( 'custom', '%Y-%m-%d' )}
{undef $dl_r_lg5}
{def $dl_r_lg46=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-legacy', 'line', '4.6' ) )}
{def $dl_lg46=first_set( $dl_r_lg46.version, 'v4.6.23.16' )}
{undef $dl_r_lg46}
{def $dl_r_lg33=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-legacy', 'line', '3.3' ) )}
{def $dl_lg33=first_set( $dl_r_lg33.version, 'v3.3.44.22' )}
{undef $dl_r_lg33}
{def $dl_r_lg25=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-legacy', 'line', '2.5' ) )}
{def $dl_lg25=first_set( $dl_r_lg25.version, 'v2.5.0.15' )}
{undef $dl_r_lg25}
{def $dl_r_sk2=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-dxp-skeleton', 'line', '2.0' ) )}
{def $dl_sk2=first_set( $dl_r_sk2.version, 'v2.0.0.10' )}
{def $dl_sk2_date=first_set( $dl_r_sk2.time, 1797788856 )|datetime( 'custom', '%Y-%m-%d' )}
{undef $dl_r_sk2}
{def $dl_r_sk3=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponential-platform-dxp-skeleton', 'line', '3.0' ) )}
{def $dl_sk3=first_set( $dl_r_sk3.version, 'v3.0.0.1' )}
{undef $dl_r_sk3}
{def $dl_r_bas=fetch( 'exppackagestats', 'latest', hash( 'package', 'se7enxweb/exponentialbasic', 'line', '2.4' ) )}
{def $dl_bas=first_set( $dl_r_bas.version, 'v2.4.0.11' )}
{def $dl_bas_date=first_set( $dl_r_bas.time, 1797417919 )|datetime( 'custom', '%Y-%m-%d' )}
{undef $dl_r_bas}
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
            <a href="#get">Get a product</a>
            <a href="#release-lines">Every release line</a>
            <a href="#documentation">Documentation</a>
            <a href="#requirements">Requirements</a>
            <a href="#databases">Databases</a>
            <a href="#past-releases">Past releases</a>
            <a href="#more">More downloads and help</a>
        </nav>
    </header>

    <section class="dl-section" id="get" aria-labelledby="dl-get-title">
        <h2 class="dl-h2" id="dl-get-title">Choose a product</h2>
        <p class="dl-sub">Each tab is one product: its newest release on GitHub, what it needs, where to download it and
            the command that installs it.</p>

        <div class="dl-window" id="dl-window" data-src={"javascript/github-activity.json"|ezdesign}>
            <div class="dl-chrome">
                <span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>
                <span class="dl-address"><span class="dl-lock" aria-hidden="true"></span>github.com/se7enxweb</span>
                <span class="dl-live" id="dl-live">Checked 2026-12-22</span>
            </div>

            <input type="radio" name="dl-tab" id="dl-tab-exp" class="dl-radio" checked>
            <input type="radio" name="dl-tab" id="dl-tab-nexus" class="dl-radio">
            <input type="radio" name="dl-tab" id="dl-tab-legacy" class="dl-radio">
            <input type="radio" name="dl-tab" id="dl-tab-dxp" class="dl-radio">
            <input type="radio" name="dl-tab" id="dl-tab-basic" class="dl-radio">

            <div class="dl-tabs">
                <label for="dl-tab-exp" class="dl-tab dl-tab-exp"><span class="dl-tab-star-name"><svg class="dl-star-sm" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M12 2.5l2.94 5.96 6.58.96-4.76 4.64 1.12 6.55L12 17.52l-5.88 3.09 1.12-6.55L2.48 9.42l6.58-.96z"/></svg>Exponential 6</span><small>Recommended &middot; {$dl_exp|wash} / 6.0.15</small></label>
                <label for="dl-tab-nexus" class="dl-tab dl-tab-nexus">Platform Nexus<small>{$dl_nx1.n130.version|wash} &middot; DXP 5</small></label>
                <label for="dl-tab-legacy" class="dl-tab dl-tab-legacy">Platform Legacy<small data-dl-repo="exponential-platform-legacy" data-dl-part="tag">{$dl_lg5|wash}</small></label>
                <label for="dl-tab-dxp" class="dl-tab dl-tab-dxp">Platform DXP<small>{$dl_sk2|wash}</small></label>
                <label for="dl-tab-basic" class="dl-tab dl-tab-basic">Exponential Basic<small data-dl-repo="exponentialbasic" data-dl-part="tag">{$dl_bas|wash}</small></label>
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
                            <a class="dl-badge dl-badge-latest" data-dl-repo="exponential" data-dl-part="release" href="https://github.com/se7enxweb/exponential/releases/tag/{$dl_exp|wash}">Latest release <b data-dl-repo="exponential" data-dl-part="tag">{$dl_exp|wash}</b></a>
                            <span class="dl-badge">Released <time data-dl-repo="exponential" data-dl-part="date" datetime="{$dl_exp_date}">{$dl_exp_date}</time></span>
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
                            <a class="dl-btn dl-btn-primary" data-dl-repo="exponential" data-dl-part="zip" href="https://github.com/se7enxweb/exponential/archive/refs/tags/{$dl_exp|wash}.zip">Download zip</a>
                            <a class="dl-btn" data-dl-repo="exponential" data-dl-part="tgz" href="https://github.com/se7enxweb/exponential/archive/refs/tags/{$dl_exp|wash}.tar.gz">tar.gz</a>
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
<pre id="dl-cmd-exp-release"><code>composer create-project se7enxweb/exponential:<span data-dl-repo="exponential" data-dl-part="tag">{$dl_exp|wash}</span> exponential</code></pre>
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
                <section class="dl-panel dl-panel-nexus" id="platform-nexus" aria-labelledby="dl-nexus-title">
                    <div class="dl-main">
                        <p class="dl-kicker">The media site on the DXP, with Exponential Platform Layouts and SQLite</p>
                        <h3 class="dl-name" id="dl-nexus-title">Exponential Platform Nexus</h3>
                        <div class="dl-badges">
                            <a class="dl-badge dl-badge-latest" href="https://github.com/se7enxweb/exponential-platform-nexus/releases/tag/{$dl_nx1.n130.version|wash}">Latest release <b>{$dl_nx1.n130.version|wash}</b></a>
                            <span class="dl-badge">Released <time datetime="{$dl_nx1.n130.date|wash}">{$dl_nx1.n130.date|wash}</time></span>
                            <span class="dl-badge dl-badge-next">Also {$dl_nx6|wash}, {$dl_nx25|wash}, {$dl_nx1.n120.version|wash}, {$dl_nx1.n110.version|wash}, {$dl_nx1.n100.version|wash}</span>
                        </div>
                        <p class="dl-text">Nexus v5: the media site, tags and the Exponential Platform Layouts 2 page builder on Exponential
                            Platform DXP 5 (Symfony 7.4 LTS, PHP 8.4 and 8.5), with SQLite as the zero-configuration default
                            database and the 7x fixes for current PHP. Nexus is versioned by 7x in several lines; this tab installs
                            <strong>1.3.0.x</strong>, and Nexus 6 (6.0.0.x) is the newest.</p>
                        <ul class="dl-lines">
                            <li><b>6.0.0.x</b> <span>{$dl_nx6|wash}</span> Nexus 6 on Exponential Platform DXP v3.0: Symfony 8 through 7x Synergy 8, PHP 8.4+, both kernels on one database. The newest line.</li>
                            <li><b>1.3.0.x</b> <span>{$dl_nx1.n130.version|wash}</span> Nexus v5 on DXP 5 OSS: Symfony 7.4 LTS, PHP 8.4+, Layouts 2, SQLite by default.</li>
                            <li><b>1.2.0.x</b> <span>{$dl_nx1.n120.version|wash}</span> Nexus on Platform v4 (DXP 4.6 OSS): Symfony 5.4 LTS, PHP 8.2+.</li>
                            <li><b>1.1.0.x</b> <span>{$dl_nx1.n110.version|wash}</span> Nexus on Platform v3 (3.3 OSS) with the legacy kernel: Symfony 5.4 LTS, PHP 8.0+.</li>
                            <li><b>2.5.0.x</b> <span>{$dl_nx25|wash}</span> The Platform 2.5 generation on the master branch: Symfony 3.4, PHP 8.0+.</li>
                            <li><b>1.0.0.x</b> <span>{$dl_nx1.n100.version|wash}</span> The first Nexus: Platform Legacy, Symfony 3.4 and Layouts 1.</li>
                        </ul>
                        <dl class="dl-facts">
                            <div><dt>PHP</dt><dd>6.0.0.x and 1.3.0.x: 8.4 or later (8.5 tested); 1.2.0.x: 8.2+; 1.1.0.x, 2.5.0.x and 1.0.0.x: 8.0+</dd></div>
                            <div><dt>Databases</dt><dd>SQLite 3.35+ (default), MySQL 8.0+, MariaDB 10.3+, PostgreSQL 14+</dd></div>
                            <div><dt>Also needs</dt><dd>Composer 2, Node.js for the theme build</dd></div>
                        </dl>
                        <div class="dl-buttons">
                            <a class="dl-btn dl-btn-primary" href="https://github.com/se7enxweb/exponential-platform-nexus/archive/refs/tags/{$dl_nx1.n130.version|wash}.zip">Download {$dl_nx1.n130.version|wash} zip</a>
                            <a class="dl-btn" href="https://github.com/se7enxweb/exponential-platform-nexus/archive/refs/tags/{$dl_nx1.n130.version|wash}.tar.gz">tar.gz</a>
                            <a class="dl-btn" href="https://sourceforge.net/projects/exponential-platform-nexus/files/latest/download">SourceForge</a>
                            <a class="dl-btn" href="https://packagist.org/packages/se7enxweb/exponential-platform-nexus">Packagist</a>
                        </div>
                    </div>
                    <div class="dl-side">
                        <p class="dl-cmd-title">Install the 1.3.0.x line (DXP 5, PHP 8.4+)</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#dl-cmd-nexus" aria-label="Copy the Nexus 1.3.0.x install command">Copy</button>
<pre id="dl-cmd-nexus"><code>composer create-project se7enxweb/exponential-platform-nexus:{$dl_nx1.n130.version|wash} nexus</code></pre>
                        </div>
                        <p class="dl-cmd-title">Or an earlier line</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#dl-cmd-nexus-older" aria-label="Copy the Nexus 1.2.0.x and 1.1.0.x install commands">Copy</button>
<pre id="dl-cmd-nexus-older"><code># 1.2.0.x: Platform v4, PHP 8.2+
composer create-project se7enxweb/exponential-platform-nexus:{$dl_nx1.n120.version|wash} nexus
# 1.1.0.x: Platform v3 with the legacy kernel, PHP 8.0+
composer create-project se7enxweb/exponential-platform-nexus:{$dl_nx1.n110.version|wash} nexus</code></pre>
                        </div>
                        <p class="dl-note">Always name a version: without one, Composer installs the upstream Media Site 3.1.6 that Packagist lists under the same name.</p>
                        <ul class="dl-links">
                            <li><a href="https://github.com/se7enxweb/exponential-platform-nexus/blob/1.3.0.x/doc/INSTALL.md">Installation guide (1.3.0.x)</a></li>
                            <li><a href="https://github.com/se7enxweb/exponential-platform-nexus/tree/1.3.0.x">The 1.3.0.x branch</a></li>
                            <li><a href="https://github.com/se7enxweb/exponential-platform-nexus/releases">All releases</a></li>
                            <li><a href="https://platform.exponential.earth/about/demo">Online demo</a></li>
                            <li><a href="https://platform.exponential.earth/about/screenshots">Screenshots</a></li>
                        </ul>
                    </div>
                </section>

                {* ---------- Exponential Platform Legacy ---------- *}
                <section class="dl-panel dl-panel-legacy" id="platform-legacy" aria-labelledby="dl-legacy-title">
                    <div class="dl-main">
                        <p class="dl-kicker">Symfony 7.4 platform with the full legacy kernel</p>
                        <h3 class="dl-name" id="dl-legacy-title">Exponential Platform Legacy</h3>
                        <div class="dl-badges">
                            <a class="dl-badge dl-badge-latest" data-dl-repo="exponential-platform-legacy" data-dl-part="release" href="https://github.com/se7enxweb/exponential-platform-legacy/releases/tag/{$dl_lg5|wash}">Latest release <b data-dl-repo="exponential-platform-legacy" data-dl-part="tag">{$dl_lg5|wash}</b></a>
                            <span class="dl-badge">Released <time data-dl-repo="exponential-platform-legacy" data-dl-part="date" datetime="{$dl_lg5_date}">{$dl_lg5_date}</time></span>
                            <span class="dl-badge dl-badge-next">Also {$dl_lg6|trim( 'v' )|wash}, {$dl_lg46|trim( 'v' )|wash}, {$dl_lg33|trim( 'v' )|wash}, {$dl_lg25|trim( 'v' )|wash}</span>
                        </div>
                        <p class="dl-text">Platform v5 on Symfony 7.4 LTS with the Legacy Bridge switched on: the legacy kernel, its
                            administration and siteaccesses run inside one Symfony application. Legacy 6 (6.0.0.x, PHP 8.4+, on Exponential Platform DXP v3.0)
                            is the newest line; the older lines (4.6, 3.3, 2.5) stay available for existing sites.</p>
                        <dl class="dl-facts">
                            <div><dt>PHP</dt><dd>8.3 or later (8.3 or 8.5 recommended); Exponential Platform Layouts 2 needs 8.4</dd></div>
                            <div><dt>Databases</dt><dd>MySQL 8.0+, MariaDB 10.3+, PostgreSQL 14+, SQLite 3.35+ (development and testing)</dd></div>
                            <div><dt>Also needs</dt><dd>Composer 2, Apache 2.4 or nginx 1.18+, Node.js and Yarn</dd></div>
                        </dl>
                        <div class="dl-buttons">
                            <a class="dl-btn dl-btn-primary" data-dl-repo="exponential-platform-legacy" data-dl-part="zip" href="https://github.com/se7enxweb/exponential-platform-legacy/archive/refs/tags/{$dl_lg5|wash}.zip">Download zip</a>
                            <a class="dl-btn" data-dl-repo="exponential-platform-legacy" data-dl-part="tgz" href="https://github.com/se7enxweb/exponential-platform-legacy/archive/refs/tags/{$dl_lg5|wash}.tar.gz">tar.gz</a>
                            <a class="dl-btn" href="https://packagist.org/packages/se7enxweb/exponential-platform-legacy">Packagist</a>
                        </div>
                    </div>
                    <div class="dl-side">
                        <p class="dl-cmd-title">Install with Composer</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#dl-cmd-legacy" aria-label="Copy the Platform Legacy install command">Copy</button>
<pre id="dl-cmd-legacy"><code>composer create-project se7enxweb/exponential-platform-legacy:~<span data-dl-repo="exponential-platform-legacy" data-dl-part="ver">{$dl_lg5|trim( 'v' )|wash}</span> exponential_website</code></pre>
                        </div>
                        <p class="dl-note">Always give the version constraint: the package holds several release lines.</p>
                        <ul class="dl-links">
                            <li><a href="https://github.com/se7enxweb/exponential-platform-legacy/blob/5.x/INSTALL.md">Installation guide</a></li>
                            <li><a href="https://github.com/se7enxweb/exponential-platform-legacy/releases">All releases</a></li>
                            <li><a href="https://platform.exponential.earth/about/demo">Online demo</a></li>
                            <li><a href="https://platform.exponential.earth/about/screenshots">Screenshots</a></li>
                        </ul>
                    </div>
                </section>

                {* ---------- Exponential Platform DXP ---------- *}
                <section class="dl-panel dl-panel-dxp" id="platform-dxp" aria-labelledby="dl-dxp-title">
                    <div class="dl-main">
                        <p class="dl-kicker">The new-stack digital experience platform</p>
                        <h3 class="dl-name" id="dl-dxp-title">Exponential Platform DXP</h3>
                        <div class="dl-badges">
                            <a class="dl-badge dl-badge-latest" href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton/releases/tag/{$dl_sk2|wash}">Latest release <b>{$dl_sk2|wash}</b></a>
                            <span class="dl-badge">Released <time datetime="{$dl_sk2_date}">{$dl_sk2_date}</time></span>
                            <span class="dl-badge dl-badge-next">Project skeleton &middot; also {$dl_sk3|wash} (DXP v3.0)</span>
                        </div>
                        <p class="dl-text">The ready-to-deploy project template for Exponential Platform DXP v5: a single-kernel
                            Symfony 7.4 LTS application on PHP 8.3 and later.</p>
                        <dl class="dl-facts">
                            <div><dt>PHP</dt><dd>8.3 or later (8.3 or 8.5 recommended)</dd></div>
                            <div><dt>Databases</dt><dd>MySQL 8.0+, MariaDB 10.3+, PostgreSQL 14+, SQLite 3.35+ (development and testing)</dd></div>
                            <div><dt>Also needs</dt><dd>Composer 2, Apache 2.4 or nginx 1.18+, Node.js 20 LTS and Yarn</dd></div>
                        </dl>
                        <div class="dl-buttons">
                            <a class="dl-btn dl-btn-primary" href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton/archive/refs/tags/{$dl_sk2|wash}.zip">Download zip</a>
                            <a class="dl-btn" href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton/archive/refs/tags/{$dl_sk2|wash}.tar.gz">tar.gz</a>
                            <a class="dl-btn" href="https://packagist.org/packages/se7enxweb/exponential-platform-dxp-skeleton">Packagist</a>
                        </div>
                    </div>
                    <div class="dl-side">
                        <p class="dl-cmd-title">Install with Composer</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#dl-cmd-dxp" aria-label="Copy the Platform DXP install command">Copy</button>
<pre id="dl-cmd-dxp"><code>composer create-project se7enxweb/exponential-platform-dxp-skeleton:~{$dl_sk2|trim( 'v' )|wash} exponential_website</code></pre>
                        </div>
                        <p class="dl-note">Then configure <code>.env.local</code> and import the database as the installation guide describes.</p>
                        <ul class="dl-links">
                            <li><a href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton/blob/5.x/INSTALL.md">Installation guide</a></li>
                            <li><a href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton/releases">All releases</a></li>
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
                            <a class="dl-badge dl-badge-latest" data-dl-repo="exponentialbasic" data-dl-part="release" href="https://github.com/se7enxweb/exponentialbasic/releases/tag/{$dl_bas|wash}">Latest release <b data-dl-repo="exponentialbasic" data-dl-part="tag">{$dl_bas|wash}</b></a>
                            <span class="dl-badge">Released <time data-dl-repo="exponentialbasic" data-dl-part="date" datetime="{$dl_bas_date}">{$dl_bas_date}</time></span>
                        </div>
                        <p class="dl-text">A small, simple content management system that keeps the design of the classic 2.x line,
                            brought up to date with PHP 8: a personal home page or a small site, standalone.</p>
                        <dl class="dl-facts">
                            <div><dt>PHP</dt><dd>8.2 or later</dd></div>
                            <div><dt>Databases</dt><dd>MySQL or SQLite</dd></div>
                            <div><dt>License</dt><dd>GNU GPL v2</dd></div>
                        </dl>
                        <div class="dl-buttons">
                            <a class="dl-btn dl-btn-primary" data-dl-repo="exponentialbasic" data-dl-part="zip" href="https://github.com/se7enxweb/exponentialbasic/archive/refs/tags/{$dl_bas|wash}.zip">Download zip</a>
                            <a class="dl-btn" data-dl-repo="exponentialbasic" data-dl-part="tgz" href="https://github.com/se7enxweb/exponentialbasic/archive/refs/tags/{$dl_bas|wash}.tar.gz">tar.gz</a>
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

    {* Documentation call-out, right below the product switcher. 8,817 = the .md files under doc/eng-us (counted 2026-11-11). *}
    {* 2026-12-20: every release line of every product, from the release catalog of exppackagestats (timer every 15
       minutes); parts/release_cards.tpl, the same cards as platform.exponential.earth/download *}
    {def $dl_rc=fetch( 'exppackagestats', 'releases', hash( 'families', array( 'kernel', 'nexus', 'legacy', 'dxp', 'platform', 'find', 'layouts', 'synergy', 'bridge' ) ) )}
    {if $dl_rc.available}
    <section class="dl-section rc-page" id="release-lines" aria-labelledby="dl-lines-title">
        <h2 class="dl-h2" id="dl-lines-title">Every release line</h2>
        <p class="dl-sub">The newest release of every maintained line, with the PHP it runs on and the command that
            installs it, from Packagist and GitHub (updated <time datetime="{$dl_rc.fetched_at|datetime( 'custom', '%Y-%m-%dT%H:%i:%sZ' )}">{$dl_rc.fetched_at|l10n( 'shortdatetime' )}</time>).</p>
        {include uri='design:parts/release_cards.tpl' rc=$dl_rc rc_heading='h3'}
        {* Starters: ready-to-run distributions without a Packagist package, so not in the release catalog. Each card
           comes from the GitHub releases of its repository (github_stats, renewed every 15 minutes by the cronjob
           part ezerefreshdownloadstatistics): the highest version of each line (first two numbers) that is neither
           a draft nor a pre-release, in the card markup of parts/release_cards.tpl. *}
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
             $dl_st_l=''
             $dl_st_cmd=''}
        <section class="rc-family" id="starters" aria-labelledby="rc-starters-title">
            <h3 class="dl-h2 rc-family-title" id="rc-starters-title">Starters</h3>
            <div class="rc-grid">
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
                {if $dl_st_order|count}
                <article class="rc-card" aria-labelledby="rc-se7enxweb-{$dl_st.repo|wash}">
                    <header class="rc-card-head">
                        <h4 class="rc-name" id="rc-se7enxweb-{$dl_st.repo|wash}">{$dl_st.name|wash}</h4>
                        <p class="rc-package"><code>se7enxweb/{$dl_st.repo|wash}</code></p>
                    </header>
                    <ul class="rc-lines">
                    {foreach $dl_st_order as $dl_st_i => $l}
                        {set $dl_st_cmd=concat( 'rc-cmd-se7enxweb-', $dl_st.repo, '-', $l.line|explode( '.' )|implode( '-' ) )}
                        <li class="rc-line">
                            <p class="rc-line-head">
                                <span class="rc-line-name">{$l.line|wash}</span>
                                <span class="rc-version">{$l.version|wash}</span>
                                {if $dl_st_i|eq( 0 )}<span class="rc-badge">Latest</span>{/if}
                            </p>
                            <p class="rc-meta">
                                <time datetime="{$l.time|datetime( 'custom', '%Y-%m-%d' )}">{$l.time|datetime( 'custom', '%F %j, %Y' )}</time>
                            </p>
                            {if and( $l.title|ne( '' ), $l.title|ne( $l.version ) )}<p class="rc-title">{$l.title|wash}</p>{/if}
                            <div class="sc-code">
                                <button type="button" class="sc-copy" data-copy="#{$dl_st_cmd|wash}" aria-label="Copy the install command of {$dl_st.name|wash} {$l.version|wash}">Copy</button>
<pre id="{$dl_st_cmd|wash}"><code>git clone --depth 1 --branch {$l.version|wash} https://github.com/se7enxweb/{$dl_st.repo|wash}.git {$dl_st.repo|wash}</code></pre>
                            </div>
                            <p class="rc-links">
                                <a href="{$l.url|wash}">Release notes</a>
                                <a href="https://github.com/se7enxweb/{$dl_st.repo|wash}">GitHub</a>
                            </p>
                        </li>
                    {/foreach}
                    </ul>
                </article>
                {/if}
            {/foreach}
            </div>
        </section>
        {undef $dl_st_repos $dl_st_lines $dl_st_order $dl_st_done $dl_st_pick $dl_st_max $dl_st_gh $dl_st_p $dl_st_d $dl_st_k $dl_st_l $dl_st_cmd}
    </section>
    {/if}
    {undef $dl_rc}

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

    <section class="dl-section" id="requirements" aria-labelledby="dl-req-title">
        <h2 class="dl-h2" id="dl-req-title">Requirements at a glance</h2>
        <p class="dl-sub">What each product needs on the server. Every product installs with Composer 2.</p>
        <div class="dl-table-wrap">
            <table class="dl-matrix">
                <thead>
                    <tr><th scope="col">Product</th><th scope="col">Version</th><th scope="col">PHP</th><th scope="col">Framework</th><th scope="col">Databases</th></tr>
                </thead>
                <tbody>
                    <tr><th scope="row">Exponential 6</th><td>6.0.15 (main)</td><td>8.0 to 8.6 (8.6 out of the box); 7.4 usable without support</td><td>Exponential kernel</td><td>SQLite 3, PostgreSQL, MongoDB, MariaDB, Oracle, MySQL</td></tr>
                    <tr><th scope="row">Exponential 6</th><td>{$dl_exp|wash}</td><td>8.1 or later</td><td>Exponential kernel</td><td>as above</td></tr>
                    <tr><th scope="row">Platform Nexus</th><td>{$dl_nx1.n130.version|wash} (1.3.0.x)</td><td>8.4 or later</td><td>DXP 5 OSS, Symfony 7.4 LTS, Exponential Platform Layouts 2</td><td>SQLite 3.35+ (default), MySQL 8.0+, MariaDB 10.3+, PostgreSQL 14+</td></tr>
                    <tr><th scope="row">Platform Nexus</th><td>{$dl_nx1.n120.version|wash} (1.2.0.x)</td><td>8.2 or later</td><td>Platform v4 (DXP 4.6 OSS), Symfony 5.4 LTS</td><td>as above</td></tr>
                    <tr><th scope="row">Platform Nexus</th><td>{$dl_nx1.n110.version|wash} (1.1.0.x)</td><td>8.0 or later</td><td>Platform v3 with the legacy kernel, Symfony 5.4 LTS</td><td>as above</td></tr>
                    <tr><th scope="row">Platform Legacy</th><td>{$dl_lg5|wash}</td><td>8.3 or later</td><td>Symfony 7.4 LTS with the Legacy Bridge</td><td>MySQL 8.0+, MariaDB 10.3+, PostgreSQL 14+, SQLite 3.35+</td></tr>
                    <tr><th scope="row">Platform DXP</th><td>{$dl_sk2|wash}</td><td>8.3 or later</td><td>Symfony 7.4 LTS</td><td>MySQL 8.0+, MariaDB 10.3+, PostgreSQL 14+, SQLite 3.35+</td></tr>
                    <tr><th scope="row">Exponential Basic</th><td>{$dl_bas|wash}</td><td>8.2 or later</td><td>Exponential Basic kernel</td><td>MySQL, SQLite</td></tr>
                </tbody>
            </table>
        </div>
    </section>

    <section class="dl-section" id="databases" aria-labelledby="dl-db-title">
        <h2 class="dl-h2" id="dl-db-title">Exponential 6 databases</h2>
        <p class="dl-sub">Supported, in the project's order of preference. The setup wizard checks a lower floor; run a
            release your vendor still supports.</p>
        <ol class="dl-db">
            <li><b>SQLite 3</b><span>The default, no server. 3.33 or later</span></li>
            <li><b>PostgreSQL</b><span>13 or later, with <code>pgcrypto</code></span></li>
            <li><b>MongoDB</b><span>6.0 or later, with PHP 8.2</span></li>
            <li><b>MariaDB</b><span>A release your vendor supports, UTF-8</span></li>
            <li><b>Oracle</b><span>19c, through the <code>ezoracle</code> extension</span></li>
            <li><b>MySQL</b><span>A release your vendor supports, UTF-8</span></li>
        </ol>
        <p class="dl-note">Microsoft SQL Server has no driver in 6.0.x; it is possible with additional work. Details:
            <a href="https://doc.exponential.earth/exphelp/viewer/install/02-requirements.md">Requirements</a> and
            <a href="https://doc.exponential.earth/exphelp/viewer/help/database-support.md">Database support</a>.</p>
    </section>

    <section class="dl-section" id="past-releases" aria-labelledby="dl-past-title">
        <h2 class="dl-h2" id="dl-past-title">Past releases</h2>
        <p class="dl-sub">Every release stays available. Pick the archive that suits you.</p>
        <ul class="dl-cards">
            <li><a href="/releases"><b>Releases on this site</b><span>Exponential 6 and the earlier releases of the original software, with upgrade notes</span></a></li>
            <li><a href="https://github.com/se7enxweb/exponential/releases"><b>GitHub releases</b><span>Every tagged release of Exponential with its notes and archives</span></a></li>
            <li><a href="https://sourceforge.net/projects/exponentialcms/files/"><b>SourceForge mirror</b><span>Release archives v6.0.0 to v6.0.14</span></a></li>
            <li><a href="/about/project/changelog"><b>Changelogs</b><span>What changed in each release</span></a></li>
            <li><a href="/download/statistics"><b>Download statistics</b><span>Downloads, clones and views from GitHub and SourceForge</span></a></li>
        </ul>
    </section>

    {* The child pages of the folder, as in full/folder.tpl *}
    {if $node.object.data_map.show_children.data_int}
        {def $page_limit = 20
             $classes = array( 'infobox' )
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
        <section class="dl-section dl-children" id="more" aria-labelledby="dl-more-title">
            <h2 class="dl-h2" id="dl-more-title">More downloads and help</h2>
            {foreach $children as $key => $child}
            <div class="mb-4">
                {node_view_gui view='line' content_node=$child index=$key}
            </div>
            {/foreach}
            <div class="d-flex justify-content-center mt-4">
                {include name=navigator
                         uri='design:navigator/google.tpl'
                         page_uri=$node.url_alias
                         item_count=$children_count
                         view_parameters=$view_parameters
                         item_limit=$page_limit}
            </div>
        </section>
        {/if}
        {undef $page_limit $classes $children $children_count}
    {/if}

    {if $node.view_count|ge( 2 )}
    <div class="mt-4 d-flex justify-content-end gap-3">
        <div class="decorative-header">Page Views: {$node.view_count}</div>
    </div>
    {/if}
{undef $dl_nx1 $dl_exp $dl_exp_date $dl_nx6 $dl_nx25 $dl_lg6 $dl_lg5 $dl_lg5_date $dl_lg46 $dl_lg33 $dl_lg25 $dl_sk2 $dl_sk2_date $dl_sk3 $dl_bas $dl_bas_date}
</article>
