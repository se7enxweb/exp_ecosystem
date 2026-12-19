{* Full view of the Build page (folder node 4266, object 4261; override.ini of the exp siteaccess, [full_build_page]).
   The prose is the object's own text (short_description as the lead, description as "Why build with Exponential"),
   so editors keep it in the administration; the structure is here: a browser window with four ways to start (radio
   tabs, no JavaScript needed), the ready-made features of 6.0.15 read from stackfeatures.ini [Area_ready], the product
   family and the starters, developer guides, a second window with the developer tools (each with light and dark
   screenshots from the Screenshots folder, node 882), running in production, extensions and help.
   Sources of the facts (checked 2026-11-11): gh release list -R se7enxweb/<repository> for every version shown; the
   installation book (doc/eng-us/install/03-getting-the-code.md, 07-console-install.md, 08, 10, 11, 13); the
   Velocity page (help/velocity-is-part-of-exponential-6-0-15.md); help/migrations/commands.md;
   guides/upgrading-with-the-console.md; help/extension-development/part-8-reference/console-commands-for-developers.md;
   DISTRIBUTIONS.md and branch-overview.md for the starters; stackfeatures.ini for the feature cards.
   6.0.15 is the main branch and has no release; never name a 6.0.15 release here.
   javascript/build.js: a direct link to a tab (#start-github, #tool-migrations ...) opens it, and the release tags
   follow javascript/github-activity.json when it has a newer release of the same line. Styles: stylesheets/build.css,
   code blocks and copy buttons from stackcompare.css (.sc-code, .sc-copy, javascript/copycode.js). *}
{def $bd_ini   = 'stackfeatures.ini'
     $bd_dir   = 'extension/exp_ecosystem/settings'
     $bd_ready = ezini( 'Area_ready', 'Features', $bd_ini, $bd_dir, true() )
     $bd_parts = array()
     $bd_shot  = false()}
<article class="bd-page" data-bd-src={"javascript/github-activity.json"|ezdesign}>
    <header class="bd-head">
        <p class="sc-eyebrow">Free and open source, GPL v2 or later</p>
        <h1 class="bd-title">{$node.data_map.name.content|wash}</h1>
        {if $node.object.data_map.short_description.has_content}
        <div class="bd-lead">{attribute_view_gui attribute=$node.data_map.short_description}</div>
        {/if}
        <ul class="bd-stats">
            <li>Exponential <b data-bd-repo="exponential" data-bd-part="tag">v6.0.14</b> latest release</li>
            <li><b>6.0.15</b> on the main branch</li>
            <li>PHP <b>8.0 to 8.6</b></li>
            <li><b>6</b> database engines</li>
            <li><b>{$bd_ready|count}</b> ready-made features</li>
            <li><b>5</b> products, <b>6</b> starters</li>
        </ul>
        <nav class="bd-jump" aria-label="On this page">
            <a href="#start">Start</a>
            <a href="#why">Why Exponential</a>
            <a href="#ready">Ready to use</a>
            <a href="#family">Product family</a>
            <a href="#develop">Develop</a>
            <a href="#tools">Developer tools</a>
            <a href="#run">Deploy and run</a>
            <a href="#extend">Extensions and themes</a>
            <a href="#help">Help</a>
        </nav>
    </header>

    {* ---------- 1. Start ---------- *}
    <section class="bd-section" id="start" aria-labelledby="bd-start-title">
        <p class="sc-eyebrow">From an empty folder to a running site</p>
        <h2 class="bd-h2" id="bd-start-title">Start building in minutes</h2>
        <p class="bd-sub">Pick the way that suits you. Each one ends with a website and an administration you can sign in
            to. You need PHP 8.0 to 8.6 (PHP 8.6 works out of the box) and Composer 2; no database server, because SQLite is the default.</p>

        <div class="bd-window bd-start" id="bd-start-window">
            <div class="bd-chrome">
                <span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>
                <span class="bd-address"><span class="bd-lock" aria-hidden="true"></span>~/sites</span>
                <span class="bd-chrome-note">Checked 2026-11-11</span>
            </div>

            <input type="radio" name="bd-start" id="bd-start-composer" class="bd-radio" checked>
            <input type="radio" name="bd-start" id="bd-start-github" class="bd-radio">
            <input type="radio" name="bd-start" id="bd-start-starter" class="bd-radio">
            <input type="radio" name="bd-start" id="bd-start-release" class="bd-radio">

            <div class="bd-tabs">
                <label for="bd-start-composer" class="bd-tab bd-tab-composer">Composer<small>Quickest</small></label>
                <label for="bd-start-github" class="bd-tab bd-tab-github">From GitHub<small>For building sites</small></label>
                <label for="bd-start-starter" class="bd-tab bd-tab-starter">A starter<small>Ready to run</small></label>
                <label for="bd-start-release" class="bd-tab bd-tab-release">A release<small data-bd-repo="exponential" data-bd-part="tag">v6.0.14</small></label>
            </div>

            <div class="bd-panels">
                <section class="bd-panel bd-panel-composer" id="start-composer" aria-labelledby="bd-sc-title">
                    <div class="bd-main">
                        <p class="bd-kicker">One command fetches everything</p>
                        <h3 class="bd-name" id="bd-sc-title">With Composer only</h3>
                        <p class="bd-text"><code>dev-main</code> is the 6.0.15 line, developed on the <code>main</code>
                            branch. <code>exp:install --apply</code> installs the 7x MultiSite site package on SQLite and
                            prints the site address, the administration address and the login <code>admin</code> with its
                            password. The last command serves it with PHP's built-in server.</p>
                        <ol class="bd-steps">
                            <li><b>Run the four commands</b> as the user your web server's PHP runs as.</li>
                            <li><b>Open</b> <code>http://localhost:8087/</code> for the website.</li>
                            <li><b>Sign in</b> to the administration address <code>exp:install</code> printed.</li>
                        </ol>
                        <ul class="bd-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/07-console-install.md">The console install: exp:install</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/features/6.0/install-in-one-command.md">Installing in one command</a></li>
                        </ul>
                    </div>
                    <div class="bd-side">
                        <p class="bd-cmd-title">Install the 6.0.15 line <span class="bd-tag">Recommended</span></p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#bd-cmd-composer" aria-label="Copy the Composer install commands">Copy</button>
<pre id="bd-cmd-composer"><code>composer create-project se7enxweb/exponential:dev-main exponential
cd exponential
php bin/php/console exp:install --apply
php bin/php/console exp:webserver start --reconfigure --engine=php --port=8087</code></pre>
                        </div>
                        <p class="bd-note">Want a preview first? <code>exp:install --dry-run</code> shows what it would do
                            and changes nothing.</p>
                    </div>
                </section>

                <section class="bd-panel bd-panel-github" id="start-github" aria-labelledby="bd-sg-title">
                    <div class="bd-main">
                        <p class="bd-kicker">Change, update and contribute</p>
                        <h3 class="bd-name" id="bd-sg-title">From GitHub, with Composer</h3>
                        <p class="bd-text">The kernel arrives as a Git clone with its whole history, and with the
                            <code>preferred-install</code> setting every 7x extension does too: 67 extensions on
                            <code>main</code>, each a Git repository of its own in <code>extension/</code>. Your site lives
                            on a branch of your own, so updating is <code>git merge</code> followed by
                            <code>composer update</code>.</p>
                        <ul class="bd-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/03-getting-the-code.md">Getting the code, step by step</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/develop-with-git.md">Develop with Git</a></li>
                        </ul>
                    </div>
                    <div class="bd-side">
                        <p class="bd-cmd-title">Clone, branch and install</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#bd-cmd-github" aria-label="Copy the GitHub install commands">Copy</button>
<pre id="bd-cmd-github"><code>composer config --global 'preferred-install.se7enxweb/*' source
git clone https://github.com/se7enxweb/exponential.git
cd exponential
git switch -c my-site
composer install
php bin/php/console exp:install --apply
php bin/php/console exp:webserver start --reconfigure --engine=php --port=8087</code></pre>
                        </div>
                        <p class="bd-cmd-title">Later: take in the newest changes</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#bd-cmd-github-update" aria-label="Copy the update commands">Copy</button>
<pre id="bd-cmd-github-update"><code>git fetch origin --tags
git merge origin/main
composer update</code></pre>
                        </div>
                        <p class="bd-note">Always Git first, then Composer.</p>
                    </div>
                </section>

                <section class="bd-panel bd-panel-starter" id="start-starter" aria-labelledby="bd-ss-title">
                    <div class="bd-main">
                        <p class="bd-kicker">Preconfigured, SQLite, vendor directory included</p>
                        <h3 class="bd-name" id="bd-ss-title">A starter distribution</h3>
                        <p class="bd-text">A starter is a ready-to-run installation in a repository of its own, with its
                            own release tags: the settings are in place, the SQLite database is included and the Composer
                            <code>vendor</code> directory comes with it. Clone it, point a web server at it and sign in.
                            There is one for Exponential 6 and one for each platform.</p>
                        <ul class="bd-links">
                            <li><a href="https://github.com/se7enxweb/exponential-starter">Exponential Starter</a></li>
                            <li><a href="#starters">All six starters</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/DISTRIBUTIONS.md">Distributions of Exponential</a></li>
                        </ul>
                    </div>
                    <div class="bd-side">
                        <p class="bd-cmd-title">Clone the Exponential Starter</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#bd-cmd-starter" aria-label="Copy the starter command">Copy</button>
<pre id="bd-cmd-starter"><code>git clone https://github.com/se7enxweb/exponential-starter.git
cd exponential-starter</code></pre>
                        </div>
                        <p class="bd-note">The README of each starter names its database file, its administrator and how
                            to serve it. Newest tag of the Exponential Starter:
                            <b data-bd-repo="exponential-starter" data-bd-part="tag">1.0.0.7</b>.</p>
                    </div>
                </section>

                <section class="bd-panel bd-panel-release" id="start-release" aria-labelledby="bd-sr-title">
                    <div class="bd-main">
                        <p class="bd-kicker">A tag that never changes</p>
                        <h3 class="bd-name" id="bd-sr-title">Pin the latest release</h3>
                        <p class="bd-text">Exponential <span data-bd-repo="exponential" data-bd-part="tag">v6.0.14</span>
                            is the newest tagged release. A published tag, and the Packagist version built from it, never
                            changes; a fix always comes as the next version. Without a version Composer takes the newest
                            stable release.</p>
                        <ul class="bd-links">
                            <li><a href="https://github.com/se7enxweb/exponential/releases">GitHub releases</a></li>
                            <li><a href="/download">Download page</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/changelogs/6.0/6.0.15.md">Changelog 6.0.15</a></li>
                        </ul>
                    </div>
                    <div class="bd-side">
                        <p class="bd-cmd-title">Install a tagged release</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#bd-cmd-release" aria-label="Copy the release install command">Copy</button>
<pre id="bd-cmd-release"><code>composer create-project se7enxweb/exponential:<span data-bd-repo="exponential" data-bd-part="tag">v6.0.14</span> exponential</code></pre>
                        </div>
                        <p class="bd-note">The 6.0.14 tag asks for PHPUnit 13.0.0 as a development tool, which needs PHP
                            8.4; on PHP 8.1 to 8.3 follow
                            <a href="https://doc.exponential.earth/exphelp/viewer/install/03-getting-the-code.md">Getting the code, 3.3</a>.
                            On a production server add <code>--no-dev</code>.</p>
                    </div>
                </section>
            </div>
        </div>
    </section>

    {* ---------- 2. Why: the object's description ---------- *}
    {if $node.object.data_map.description.has_content}
    <section class="bd-section bd-prose" id="why">
        {attribute_view_gui attribute=$node.data_map.description}
    </section>
    {/if}

    {* ---------- 3. Ready to use: stackfeatures.ini [Area_ready] ---------- *}
    <section class="bd-section" id="ready" aria-labelledby="bd-ready-title">
        <p class="sc-eyebrow">What ships with Exponential 6.0.15</p>
        <h2 class="bd-h2" id="bd-ready-title">{ezini( 'Area_ready', 'Title', $bd_ini, $bd_dir, true() )|wash}</h2>
        <p class="bd-sub">{ezini( 'Area_ready', 'Intro', $bd_ini, $bd_dir, true() )|wash}</p>
        <ul class="bd-features">
            {foreach $bd_ready as $f max 12}
            {set $bd_parts = $f|explode( '|' )}
            <li><b>{$bd_parts[0]|wash}</b><span>{$bd_parts[1]|wash}</span></li>
            {/foreach}
        </ul>
        {if $bd_ready|count|gt( 12 )}
        <details class="bd-more">
            <summary>Show all {$bd_ready|count} ready-made features</summary>
            <ul class="bd-features">
                {foreach $bd_ready as $f offset 12}
                {set $bd_parts = $f|explode( '|' )}
                <li><b>{$bd_parts[0]|wash}</b><span>{$bd_parts[1]|wash}</span></li>
                {/foreach}
            </ul>
        </details>
        {/if}
        <p class="bd-note">Every feature in every area, {ezini( 'StackFeatures', 'Areas', $bd_ini, $bd_dir, true() )|count} areas in all:
            <a href="/faq/coming-from-another-stack#features">What you get in Exponential 6.0.15</a>.
            The site packages are described in <a href="https://doc.exponential.earth/exphelp/viewer/help/site-packages/README.md">Site packages: start here</a>.</p>
    </section>

    {* ---------- 4. Product family and starters ---------- *}
    <section class="bd-section" id="family" aria-labelledby="bd-family-title">
        <p class="sc-eyebrow">One family, one kernel lineage</p>
        <h2 class="bd-h2" id="bd-family-title">The product family to build on</h2>
        <p class="bd-sub">Five products share the content model and the way of working of Exponential. Choose by the stack
            you want to run: the Exponential kernel on its own, Symfony with the legacy kernel inside, Symfony alone, or the
            small classic CMS. The versions are the newest releases on GitHub.</p>
        <ul class="bd-family">
            <li class="bd-fam bd-fam-exp bd-fam-star">
                <p class="bd-kicker">The CMS: kernel, administration and site</p>
                <h3>Exponential 6</h3>
                <p class="dl-recommended">
                    <svg class="dl-star" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M12 2.5l2.94 5.96 6.58.96-4.76 4.64 1.12 6.55L12 17.52l-5.88 3.09 1.12-6.55L2.48 9.42l6.58-.96z"/></svg>
                    <span><b>Strongly recommended</b> The product to start with</span>
                </p>
                <p class="bd-badges"><a class="bd-badge bd-badge-latest" data-bd-repo="exponential" data-bd-part="release" href="https://github.com/se7enxweb/exponential/releases/tag/v6.0.14">Latest release <b data-bd-repo="exponential" data-bd-part="tag">v6.0.14</b></a><span class="bd-badge bd-badge-next">6.0.15 on main</span></p>
                <p>PHP 8.0 to 8.6 on the 6.0.15 line, PHP 8.6 out of the box in every installation; SQLite, PostgreSQL, MongoDB, MariaDB, Oracle and MySQL. The product
                    this page is about, and the one this site runs on.</p>
                <p class="bd-fam-links"><a href="/download#exponential-6">Download</a><a href="https://github.com/se7enxweb/exponential">GitHub</a><a href="https://demo.exponential.earth/">Demo</a></p>
            </li>
            <li class="bd-fam bd-fam-nexus">
                <p class="bd-kicker">The media site on the DXP, with Exponential Platform Layouts and SQLite</p>
                <h3>Exponential Platform Nexus</h3>
                <p class="bd-badges"><a class="bd-badge bd-badge-latest" href="https://github.com/se7enxweb/exponential-platform-nexus/releases/tag/1.3.0.11">Latest release <b>1.3.0.11</b></a><span class="bd-badge bd-badge-next">Also v1.2.0.5, v1.1.0.14</span></p>
                <p>Nexus v5 on Exponential Platform DXP 5: the media site, tags and the Exponential Platform Layouts 2 page builder,
                    Symfony 7.4 LTS, PHP 8.4+, SQLite by default. 7x versions Nexus in four lines (1.0.0.x to 1.3.0.x);
                    start with 1.3.0.x and always name a version when you install it.</p>
                <p class="bd-fam-links"><a href="/download#platform-nexus">Download</a><a href="https://github.com/se7enxweb/exponential-platform-nexus">GitHub</a><a href="https://platform.exponential.earth/about/demo">Demo</a></p>
            </li>
            <li class="bd-fam bd-fam-legacy">
                <p class="bd-kicker">Symfony 7.4 with the full legacy kernel</p>
                <h3>Exponential Platform Legacy</h3>
                <p class="bd-badges"><a class="bd-badge bd-badge-latest" href="https://github.com/se7enxweb/exponential-platform-legacy/releases/tag/v5.0.3.8">Latest release <b>v5.0.3.8</b></a><span class="bd-badge bd-badge-next">Also 4.6.23.10, 3.3.44.15</span></p>
                <p>Platform v5 with the Legacy Bridge switched on: the legacy kernel, its administration and siteaccesses
                    run inside one Symfony application. PHP 8.3 or later.</p>
                <p class="bd-fam-links"><a href="/download#platform-legacy">Download</a><a href="https://github.com/se7enxweb/exponential-platform-legacy">GitHub</a></p>
            </li>
            <li class="bd-fam bd-fam-dxp">
                <p class="bd-kicker">The new-stack digital experience platform</p>
                <h3>Exponential Platform DXP</h3>
                <p class="bd-badges"><a class="bd-badge bd-badge-latest" href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton/releases/tag/v2.0.0.5">Latest release <b>v2.0.0.5</b></a><span class="bd-badge bd-badge-next">Also 0.0.0.5 (4.6)</span></p>
                <p>The project skeleton of Exponential Platform DXP v5, a single-kernel Symfony 7.4 LTS application on
                    PHP 8.3 and later, created with <code>composer create-project</code>.</p>
                <p class="bd-fam-links"><a href="/download#platform-dxp">Download</a><a href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton">GitHub</a></p>
            </li>
            <li class="bd-fam bd-fam-basic">
                <p class="bd-kicker">The classic 2.x CMS, modernized for PHP 8</p>
                <h3>Exponential Basic</h3>
                <p class="bd-badges"><a class="bd-badge bd-badge-latest" data-bd-repo="exponentialbasic" data-bd-part="release" href="https://github.com/se7enxweb/exponentialbasic/releases/tag/v2.4.0.5">Latest release <b data-bd-repo="exponentialbasic" data-bd-part="tag">v2.4.0.5</b></a></p>
                <p>A small, simple content management system for a personal home page or a small site, standalone.
                    PHP 8.2 or later, MySQL or SQLite.</p>
                <p class="bd-fam-links"><a href="/download#exponential-basic">Download</a><a href="https://github.com/se7enxweb/exponentialbasic">GitHub</a><a href="https://basic.exponential.earth/">Website</a></p>
            </li>
        </ul>
        <p class="bd-note">Not sure which one? <a href="https://doc.exponential.earth/exphelp/viewer/help/dxp-developers/choosing-dxp-legacy-nexus-or-exponential-6.md">Choosing DXP, Legacy, Nexus or Exponential 6</a>
            compares them, and the <a href="/download#requirements">requirements matrix</a> lists what each needs.</p>

        <h3 class="bd-h3" id="starters">Starters: ready-to-run copies</h3>
        <p class="bd-sub">Each starter is a complete installation in a repository of its own, tuned for SQLite, with its own
            release tags. Clone one and you have a working site to change.</p>
        <ul class="bd-cards">
            <li><a href="https://github.com/se7enxweb/exponential-starter"><b>Exponential Starter</b><span>Exponential 6, preconfigured on SQLite. Newest tag <i data-bd-repo="exponential-starter" data-bd-part="tag">1.0.0.7</i></span></a></li>
            <li><a href="https://github.com/se7enxweb/exponential-platform-nexus-starter"><b>Platform Nexus Starter</b><span>Platform Nexus as a ready-to-run copy. Newest tag 1.0.0.1</span></a></li>
            <li><a href="https://github.com/se7enxweb/cjw-exponential-platform-nexus-starter"><b>CJW Platform Nexus Starter</b><span>Platform Nexus with the CJW demo content, tuned for SQLite. Newest tag 1.0.0.8</span></a></li>
            <li><a href="https://github.com/se7enxweb/exponential-platform-legacy-starter"><b>Platform Legacy Starter</b><span>Platform v5 with the legacy kernel, ready to run. Newest tag 1.0.0.2</span></a></li>
            <li><a href="https://github.com/se7enxweb/exponential-platform-dxp-starter"><b>Platform DXP Starter</b><span>Platform DXP, ready to run. Newest tag 1.0.0.0</span></a></li>
            <li><a href="https://github.com/se7enxweb/exponential-static-site-starter"><b>Static Site Starter</b><span>A template: build a static copy of an Exponential site with GitHub Actions and host it on GitHub Pages</span></a></li>
        </ul>
    </section>

    {* ---------- 5. Develop ---------- *}
    <section class="bd-section" id="develop" aria-labelledby="bd-develop-title">
        <p class="sc-eyebrow">Guides by role, free under the GNU FDL 1.3</p>
        <h2 class="bd-h2" id="bd-develop-title">Develop with Exponential</h2>
        <p class="bd-sub">Start where you stand. Each guide opens with a "start here" page and a reading path, and every
            page links to the next step.</p>
        <ul class="bd-roles">
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/cms-developers/cms-developers-start-here.md"><b>CMS developers</b><span>Content classes, datatypes, templates, caching and site structure</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/php-developers/php-developers-start-here.md"><b>PHP developers</b><span>How a request runs, modules as classes, datatypes, operators, console commands and tests</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/extension-development/README.md"><b>Extension development</b><span>The book: from user to builder to extension developer, in parts</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/designers/designers-start-here.md"><b>Designers</b><span>Templates, theme design and the life of a design project</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/theme-designers/theme-designers-start-here.md"><b>Theme designers</b><span>Palettes, components, listings, empty states and a design checklist</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/migrations/README.md"><b>Migrations</b><span>Changes to content and settings as files under version control</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/layouts-editor.md"><b>Exponential Layouts</b><span>The layouts editor: zones, blocks, rules and shared layouts</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/develop-with-git.md"><b>Develop with Git</b><span>Grow from user to developer on a branch of your own</span></a></li>
        </ul>
    </section>

    {* ---------- 6. Developer tools ---------- *}
    <section class="bd-section" id="tools" aria-labelledby="bd-tools-title">
        <p class="sc-eyebrow">New and improved in 6.0.15</p>
        <h2 class="bd-h2" id="bd-tools-title">The developer tools</h2>
        <p class="bd-sub">One console runs every script of the kernel and of the active extensions. Commands that change
            something are a dry run until you add <code>--apply</code>. Each tab shows the commands and the matching screen
            of the administration.</p>

        <div class="bd-window bd-tools" id="bd-tools-window">
            <div class="bd-chrome">
                <span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>
                <span class="bd-address"><span class="bd-lock" aria-hidden="true"></span>./console</span>
            </div>

            <input type="radio" name="bd-tool" id="bd-tool-console" class="bd-radio" checked>
            <input type="radio" name="bd-tool" id="bd-tool-upgrade" class="bd-radio">
            <input type="radio" name="bd-tool" id="bd-tool-migrations" class="bd-radio">
            <input type="radio" name="bd-tool" id="bd-tool-velocity" class="bd-radio">
            <input type="radio" name="bd-tool" id="bd-tool-rad" class="bd-radio">
            <input type="radio" name="bd-tool" id="bd-tool-layouts" class="bd-radio">

            <div class="bd-tabs">
                <label for="bd-tool-console" class="bd-tab bd-tab-console">Console<small>./console list</small></label>
                <label for="bd-tool-upgrade" class="bd-tab bd-tab-upgrade">Upgrades<small>exp:upgrade</small></label>
                <label for="bd-tool-migrations" class="bd-tab bd-tab-migrations">Migrations<small>exp:migration</small></label>
                <label for="bd-tool-velocity" class="bd-tab bd-tab-velocity">Velocity<small>exp:velocity</small></label>
                <label for="bd-tool-rad" class="bd-tab bd-tab-rad">RAD wizards<small>Setup &gt; RAD</small></label>
                <label for="bd-tool-layouts" class="bd-tab bd-tab-layouts">Layouts<small>Page builder</small></label>
            </div>

            <div class="bd-panels">
                <section class="bd-panel bd-panel-console" id="tool-console" aria-labelledby="bd-tc-title">
                    <div class="bd-main">
                        <h3 class="bd-name" id="bd-tc-title">One console for everything</h3>
                        <p class="bd-text"><code>./console</code> at the installation's root runs every command line
                            script under one name, about 300 on an installation with many extensions. The scripts are
                            also reachable as <code>php bin/php/&lt;script&gt;.php</code>, and an extension's own scripts
                            appear as <code>ext:</code> commands.</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#bd-cmd-console" aria-label="Copy the console commands">Copy</button>
<pre id="bd-cmd-console"><code>./console list                      # every command
./console help exp:ini              # one command's options
./console exp:ezpgenerateautoloads -e
./console exp:systeminfo</code></pre>
                        </div>
                        <ul class="bd-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/extension-development/part-8-reference/console-commands-for-developers.md">Console commands for developers</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/php-developers/write-a-console-command.md">Write a console command</a></li>
                        </ul>
                    </div>
                    <figure class="bd-shot">
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4404 ) )}
                        {if $bd_shot}<img class="bd-shot-light" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4405 ) )}
                        {if $bd_shot}<img class="bd-shot-dark" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        <figcaption>Setup &gt; Cronjobs runs a cronjob part or a single script from the browser and follows its output live.</figcaption>
                    </figure>
                </section>

                <section class="bd-panel bd-panel-upgrade" id="tool-upgrade" aria-labelledby="bd-tu-title">
                    <div class="bd-main">
                        <h3 class="bd-name" id="bd-tu-title">Upgrades you can check and undo</h3>
                        <p class="bd-text"><code>exp:upgrade --apply</code> first takes a caption (a database dump,
                            <code>var/</code> storage, settings, Composer files, Git commits and a checksum of every file),
                            then runs the code, libraries, database, scripts and finish stages in order and stops at the
                            first failure. Every step inspects the installation, so work already done shows as not needed.</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#bd-cmd-upgrade" aria-label="Copy the upgrade commands">Copy</button>
<pre id="bd-cmd-upgrade"><code>./console exp:upgrade                  # dry run: what would happen
./console exp:upgrade --apply          # caption, then every stage
./console exp:upgrade:verify --after   # smoke URLs, tests, new log lines</code></pre>
                        </div>
                        <ul class="bd-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/guides/upgrading-with-the-console.md">Upgrading with the console</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/11-upgrading.md">Upgrading (installation book)</a></li>
                        </ul>
                    </div>
                    <figure class="bd-shot">
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4398 ) )}
                        {if $bd_shot}<img class="bd-shot-light" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4399 ) )}
                        {if $bd_shot}<img class="bd-shot-dark" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        <figcaption>Setup &gt; Upgrade check compares every file with the release checksum list and the database with the shipped schema.</figcaption>
                    </figure>
                </section>

                <section class="bd-panel bd-panel-migrations" id="tool-migrations" aria-labelledby="bd-tm-title">
                    <div class="bd-main">
                        <h3 class="bd-name" id="bd-tm-title">Migrations under version control</h3>
                        <p class="bd-text">Timestamped migration files (PHP, YAML, SQL or INI) are applied in order on every
                            installation. A run takes a caption first and restores it after a failure; the record of each
                            run can be committed, tagged and pushed. Setup &gt; Migrations shows the same status, history,
                            dry runs and deploys in the browser.</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#bd-cmd-migrations" aria-label="Copy the migration commands">Copy</button>
<pre id="bd-cmd-migrations"><code>./console exp:migration:status
./console exp:migration:check          # lint, no database needed
./console exp:migration:migrate        # dry run
./console exp:migration:migrate --apply</code></pre>
                        </div>
                        <ul class="bd-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/migrations/commands.md">Migration commands</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/guides/migrations-tutorial.md">A first PHP migration, step by step</a></li>
                        </ul>
                    </div>
                    <figure class="bd-shot">
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4408 ) )}
                        {if $bd_shot}<img class="bd-shot-light" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4409 ) )}
                        {if $bd_shot}<img class="bd-shot-dark" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        <figcaption>Setup &gt; Migrations: the status of every migration on this installation.</figcaption>
                    </figure>
                </section>

                <section class="bd-panel bd-panel-velocity" id="tool-velocity" aria-labelledby="bd-tv-title">
                    <div class="bd-main">
                        <h3 class="bd-name" id="bd-tv-title">Velocity, the built-in server</h3>
                        <p class="bd-text">As of 6.0.15 the Velocity Internet and web application server is part of
                            Exponential: <code>composer.json</code> requires it, so every Composer installation has it, on
                            PHP 8.0 to 8.6. <code>exp:velocity deploy</code> refreshes autoloads, settings, caches, the PHP
                            processes and the server in one ordered run and stops at the first failure. Newest Velocity
                            release: <b data-bd-repo="exponential-velocity" data-bd-part="tag">v0.0.4.59</b>.</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#bd-cmd-velocity" aria-label="Copy the Velocity commands">Copy</button>
<pre id="bd-cmd-velocity"><code>./console exp:velocity start            # start the configured engine
./console exp:velocity deploy           # after a change: everything in order
./console exp:velocity restart          # workers load changed classes
./console exp:velocity cache clear --apply</code></pre>
                        </div>
                        <ul class="bd-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/velocity-is-part-of-exponential-6-0-15.md">Velocity is part of Exponential 6.0.15</a></li>
                            <li><a href="https://github.com/se7enxweb/exponential-velocity">Velocity on GitHub</a></li>
                        </ul>
                    </div>
                    <figure class="bd-shot">
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4392 ) )}
                        {if $bd_shot}<img class="bd-shot-light" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4393 ) )}
                        {if $bd_shot}<img class="bd-shot-dark" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        <figcaption>Setup &gt; Caches lists every cache, the Velocity response cache among them, with its clear button.</figcaption>
                    </figure>
                </section>

                <section class="bd-panel bd-panel-rad" id="tool-rad" aria-labelledby="bd-tr-title">
                    <div class="bd-main">
                        <h3 class="bd-name" id="bd-tr-title">Wizards that write working extensions</h3>
                        <p class="bd-text">Setup &gt; RAD lists 68 extension points in seven groups, 64 of them with a tool
                            that writes code. The wizards generate design, template operator, settings, content class,
                            datatype, workflow event, module and kernel override extensions. Every file is shown before
                            anything is written, and a wizard never overwrites an existing extension.</p>
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#bd-cmd-rad" aria-label="Copy the command">Copy</button>
<pre id="bd-cmd-rad"><code>./console exp:ezpgenerateautoloads -e   # after adding or renaming a class
./console exp:checkclasses              # report classes PHP refuses to load</code></pre>
                        </div>
                        <ul class="bd-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/features/6.0/rad-tools.md">RAD tools</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/extension-development/README.md">Extension development</a></li>
                        </ul>
                    </div>
                    <figure class="bd-shot">
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4534 ) )}
                        {if $bd_shot}<img class="bd-shot-light" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4535 ) )}
                        {if $bd_shot}<img class="bd-shot-dark" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        <figcaption>Setup &gt; RAD: the catalogue of extension points and the wizards.</figcaption>
                    </figure>
                </section>

                <section class="bd-panel bd-panel-layouts" id="tool-layouts" aria-labelledby="bd-tl-title">
                    <div class="bd-main">
                        <h3 class="bd-name" id="bd-tl-title">Exponential Layouts, the page builder</h3>
                        <p class="bd-text">Layouts, zones, blocks and mapping rules live in their own tables; a rule picks
                            the layout for each request. Exponential Layouts ships 46 block definitions with templates and
                            twelve ready content queries, and has two editors: a server-rendered one and a drag-and-drop
                            single-page app.</p>
                        <ul class="bd-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/layouts-editor.md">The layouts editor</a></li>
                            <li><a href="https://demo.exponential.earth/">A site built with it</a></li>
                        </ul>
                    </div>
                    <figure class="bd-shot">
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4438 ) )}
                        {if $bd_shot}<img class="bd-shot-light" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        {set $bd_shot = fetch( 'content', 'node', hash( 'node_id', 4439 ) )}
                        {if $bd_shot}<img class="bd-shot-dark" src={$bd_shot.data_map.image.content['billboard'].url|ezroot} width="{$bd_shot.data_map.image.content['billboard'].width}" height="{$bd_shot.data_map.image.content['billboard'].height}" alt="{$bd_shot.name|wash}" loading="lazy" decoding="async">{/if}
                        <figcaption>The drag-and-drop layouts editor of the administration.</figcaption>
                    </figure>
                </section>
            </div>
        </div>
        <p class="bd-note">More screens of the administration and the editor, in light and dark:
            <a href="/about/about-exponential/screenshots">Screenshots</a>.</p>
    </section>

    {* ---------- 7. Deploy and run ---------- *}
    <section class="bd-section" id="run" aria-labelledby="bd-run-title">
        <p class="sc-eyebrow">From a laptop to production</p>
        <h2 class="bd-h2" id="bd-run-title">Deploy and run</h2>
        <p class="bd-sub">The installation book covers the way to a live site, chapter by chapter. These four are the ones
            to read before a site goes public.</p>
        <ol class="bd-run">
            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/08-serving-the-site.md"><b>Serving the site</b><span>Velocity, Apache, nginx and FrankenPHP, with ready configurations</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/10-after-installing.md"><b>After installing</b><span>The operations handbook: cronjobs, caches, logs, backups, mail</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/13-security-hardening.md"><b>Security hardening</b><span>What to lock down before production</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/11-upgrading.md"><b>Upgrading</b><span>Moving a site to a newer release, and back if needed</span></a></li>
        </ol>
        <p class="bd-note">Moving an older site? The book has chapters for migrating from 4.x, from 5.x legacy and from
            eZ Platform and Ibexa: <a href="https://doc.exponential.earth/exphelp/viewer/install/README.md">Installing and running Exponential 6.0: the book</a>.</p>
    </section>

    {* ---------- 8. Extensions and themes ---------- *}
    <section class="bd-section" id="extend" aria-labelledby="bd-extend-title">
        <p class="sc-eyebrow">Add what your site needs</p>
        <h2 class="bd-h2" id="bd-extend-title">Extensions, themes, modules and plugins</h2>
        <p class="bd-sub">Everything you add to Exponential is an extension: a theme is a design inside an extension, a
            module adds pages with their own address, a plugin hooks into one of the kernel's extension points. Install
            them with Composer, and find them here.</p>
        <ul class="bd-cards">
            <li><a href="https://projects.exponential.earth/"><b>Exponential Projects</b><span>The community's project directory: download extensions and publish your own</span></a></li>
            <li><a href="/extensions"><b>Extensions directory</b><span>Extension packages for productivity, automation, AI and more</span></a></li>
            <li><a href="/download/themes"><b>Themes</b><span>The designs that ship, led by the media design, and how to make your own</span></a></li>
            <li><a href="/download/modules"><b>Modules</b><span>Module views as classes since 6.0.15, and how to write one with a wizard</span></a></li>
            <li><a href="/download/plugins"><b>Plugins</b><span>Datatypes, template operators, workflow events, listeners and the other extension points</span></a></li>
        </ul>
    </section>

    {* ---------- 9. Help ---------- *}
    <section class="bd-section bd-help" id="help" aria-labelledby="bd-help-title">
        <div class="bd-help-text">
            <p class="sc-eyebrow">Before you ask for help</p>
            <h2 class="bd-h2" id="bd-help-title">Read the documentation first</h2>
            <p>Most questions about building, running and upgrading Exponential already have a written answer:
                <b>8,817 English pages</b> on doc.exponential.earth, with a search box on every page, free under the
                <a href="https://doc.exponential.earth/exphelp/viewer/help/free-documentation.md">GNU Free Documentation License 1.3</a>.</p>
            <ol class="bd-help-steps">
                <li><b>Search the documentation.</b> The error message or the task usually finds the page.</li>
                <li><b>Ask the community</b> on the forums, Telegram or Discord, at no cost.</li>
                <li><b>Paid support</b> from 7x or any PHP agency when you need it faster:
                    <a href="https://exponential.earth/support/">Get support</a>.</li>
            </ol>
            <a class="bd-btn bd-btn-primary" href="https://doc.exponential.earth/">Open the documentation</a>
        </div>
        <ul class="bd-help-links">
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/getting-started.md"><b>Getting started</b><span>Your first steps after installing</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/when-something-goes-wrong.md"><b>When something goes wrong</b><span>Where to look first, step by step</span></a></li>
            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/12-troubleshooting.md"><b>Troubleshooting</b><span>Symptoms, causes and fixes</span></a></li>
            <li><a href="https://share.exponential.earth/forums"><b>Community forums</b><span>Questions and answers on Share Exponential</span></a></li>
            <li><a href="https://t.me/exponentialcms"><b>Telegram</b><span>Real-time help from the community</span></a></li>
            <li><a href="https://discord.gg/zXzGMgfzej"><b>Discord</b><span>Development discussion and chat</span></a></li>
        </ul>
    </section>

    <p class="bd-give">Exponential saves you time or earns you money? <a href="https://github.com/sponsors/se7enxweb">Sponsor the project on GitHub</a>,
        contribute code or documentation, or tell others about it.</p>

    {if $node.view_count|ge( 2 )}
    <div class="mt-4 d-flex justify-content-end gap-3">
        <div class="decorative-header">Page Views: {$node.view_count}</div>
    </div>
    {/if}
</article>
{undef $bd_ini $bd_dir $bd_ready $bd_parts $bd_shot}
