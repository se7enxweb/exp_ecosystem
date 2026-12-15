{* Full view of the FAQ article "Coming from another stack to Exponential" (override.ini of the exp siteaccess,
   [full_stack_compare]). The comparison itself comes from extension/exp_ecosystem/settings/stackcompare.ini, the same
   data as the home page path chooser (parts/stack_chooser.tpl). Styles: stylesheets/stackcompare.css. *}
{def $sc_ini    = 'stackcompare.ini'
     $sc_groups = ezini( 'StackCompare', 'Groups', $sc_ini, 'extension/exp_ecosystem/settings', true() )
     $sc_ids    = ezini( 'StackCompare', 'Competitors', $sc_ini, 'extension/exp_ecosystem/settings', true() )
     $sc_c      = ''
     $sc_name   = ''
     $sc_pp     = array()}
<article class="sc-page">
    <header class="sc-page-head">
        <div class="container">
            <p class="sc-eyebrow">Frequently asked questions</p>
            <h1 class="sc-page-title">{$node.data_map.title.content|wash}</h1>
            {if $node.data_map.intro.has_content}
            <div class="sc-page-intro">{attribute_view_gui attribute=$node.data_map.intro}</div>
            {/if}
            <ul class="sc-stats">
                <li><b>{$sc_ids|count}</b> stacks compared</li>
                <li><b>6,547</b> extension points</li>
                <li><b>5</b> database engines</li>
                <li><b>PHP 7.4 to 8.6</b></li>
                <li><b>0</b> license fees</li>
                <li><b>0</b> vendor lock-in</li>
            </ul>
            <nav class="sc-jump" aria-label="Groups">
                {foreach $sc_groups as $gkey => $glabel}
                <a href="#group-{$gkey|wash}">{$glabel|wash}</a>
                {/foreach}
                <a href="#who">Who it helps</a>
                <a href="#freedom">True freedom</a>
                <a href="#cost">Total cost of ownership</a>
                <a href="#security">Security by design</a>
                <a href="#features">What you get in 6.0.15</a>
                <a href="#family">Exponential family</a>
                <a href="#moving">Moving over</a>
            </nav>
        </div>
    </header>

    <section class="sc-roles" id="who" aria-labelledby="sc-who-title">
        <div class="container">
            <h2 class="sc-h2" id="sc-who-title">Who stops having these problems</h2>
            <p class="sc-lead">The problems below are not only a developer's concern. Here is what changes for everyone who touches the site.</p>
            <div class="sc-role-grid">
                <section class="sc-role">
                    <h3>Visitors</h3>
                    <ul>
                        <li>Fast pages: static, HTTP, view and template block caches answer before PHP renders anything.</li>
                        <li>The same site in every language you publish, with per-language URLs.</li>
                        <li>Accounts protected by two-factor sign-in and security headers on every page.</li>
                    </ul>
                </section>
                <section class="sc-role">
                    <h3>Editors</h3>
                    <ul>
                        <li>Forms built from your own content classes, not one big text box.</li>
                        <li>Drafts, versions you can compare and restore, translations side by side.</li>
                        <li>Exponential Layouts: drag blocks into zones, preview, publish when ready.</li>
                        <li>Timed publishing and unpublishing, workflows and approval.</li>
                    </ul>
                </section>
                <section class="sc-role">
                    <h3>Developers</h3>
                    <ul>
                        <li>6,547 extension points: datatypes, modules, operators, events, commands, overrides.</li>
                        <li>Templates in the native template language, Twig or Smarty.</li>
                        <li>211 console commands with one output contract; REST and GraphQL APIs.</li>
                        <li>Composer packages with immutable releases and a changelog for every change.</li>
                    </ul>
                </section>
                <section class="sc-role">
                    <h3>System administrators</h3>
                    <ul>
                        <li>Apache with PHP-FPM, nginx, or the Velocity application server; no <code>.htaccess</code> needed.</li>
                        <li>One-command deploys, and upgrades with backup, dry run and rollback.</li>
                        <li>PHP 7.4 to 8.6 (8.6 out of the box), Linux or Windows, single server to cluster.</li>
                    </ul>
                </section>
                <section class="sc-role">
                    <h3>Database administrators</h3>
                    <ul>
                        <li>MySQL/MariaDB, PostgreSQL, SQLite, Oracle or MongoDB.</li>
                        <li>Schema upgrades in recorded steps, each with a dry run.</li>
                        <li>Standard backups of your own database; no vendor cloud in between.</li>
                    </ul>
                </section>
                <section class="sc-role">
                    <h3>Site owners</h3>
                    <ul>
                        <li>GNU GPL version 2 or later: no license fees, any number of sites.</li>
                        <li>Your content and code, on your servers or any host you choose.</li>
                        <li>A foundation and a maintaining company, with in-place upgrades that protect what you built.</li>
                    </ul>
                </section>
            </div>
        </div>
    </section>

    {* Freedom and total cost of ownership: [StackFreedom] and [StackCost] in stackcompare.ini *}
    <section class="sc-freedom" id="freedom" aria-labelledby="sc-freedom-title">
        <div class="container">
            <h2 class="sc-h2" id="sc-freedom-title">{ezini( 'StackFreedom', 'Title', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</h2>
            <p class="sc-lead">{ezini( 'StackFreedom', 'Lead', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</p>
            <div class="sc-role-grid sc-freedom-grid">
                {foreach ezini( 'StackFreedom', 'Items', $sc_ini, 'extension/exp_ecosystem/settings', true() ) as $line}
                {set $sc_pp = $line|explode( '|' )}
                <section class="sc-role sc-freedom-item">
                    <h3>{$sc_pp[0]|wash}</h3>
                    <p>{if is_set( $sc_pp[1] )}{$sc_pp[1]|wash}{/if}</p>
                </section>
                {/foreach}
            </div>
        </div>
    </section>

    <section class="sc-cost" id="cost" aria-labelledby="sc-cost-title">
        <div class="container">
            <h2 class="sc-h2" id="sc-cost-title">{ezini( 'StackCost', 'Title', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</h2>
            <p class="sc-lead">{ezini( 'StackCost', 'Lead', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</p>
            <div class="sc-matrix-wrap">
                <table class="sc-matrix sc-cost-table">
                    <thead><tr><th scope="col">Cost you carry for the life of the site</th><th scope="col">What the other stacks document</th><th scope="col">With Exponential</th></tr></thead>
                    <tbody>
                    {foreach ezini( 'StackCost', 'Rows', $sc_ini, 'extension/exp_ecosystem/settings', true() ) as $line}
                    {set $sc_pp = $line|explode( '|' )}
                    <tr><td>{$sc_pp[0]|wash}</td><td>{if is_set( $sc_pp[1] )}{$sc_pp[1]|wash}{/if}</td><td class="sc-cost-exp">{if is_set( $sc_pp[2] )}{$sc_pp[2]|wash}{/if}</td></tr>
                    {/foreach}
                    </tbody>
                </table>
            </div>
            <p class="sc-cost-total">{ezini( 'StackCost', 'Total', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</p>
            <blockquote class="sc-cost-quote">{ezini( 'StackCost', 'Brooks', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</blockquote>
            <p class="sc-cost-note">The examples come from the sourced points in the comparison cards below; each one links to its source.</p>
        </div>
    </section>

    <section class="sc-security" id="security" aria-labelledby="sc-security-title">
        <div class="container">
            <h2 class="sc-h2" id="sc-security-title">Security by design: three portals, not one</h2>
            <p class="sc-lead">Most stacks put the public site, the editing screens and the administration behind one host name
                and one login page. Exponential separates them. Each portal is its own siteaccess on its own address, with
                its own features, its own settings and its own protection.</p>

            <div class="sc-portals">
                <section class="sc-portal sc-portal-site">
                    <p class="sc-portal-bar"><span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>www.example.com</p>
                    <h3>Public site</h3>
                    <ul>
                        <li>Pages, search, accounts for visitors.</li>
                        <li>No editing screens and no administration in it at all.</li>
                        <li>Can be cached, or published as a static copy.</li>
                    </ul>
                </section>
                <section class="sc-portal sc-portal-edit">
                    <p class="sc-portal-bar"><span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>edit.example.com</p>
                    <h3>Editor portal</h3>
                    <ul>
                        <li>Only content features: write, translate, schedule, lay out pages, review.</li>
                        <li>No setup, settings or system tools to distract editors or to be misused.</li>
                        <li>Behind its own password prompt before the login form.</li>
                    </ul>
                </section>
                <section class="sc-portal sc-portal-admin">
                    <p class="sc-portal-bar"><span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>admin.internal</p>
                    <h3>Administration portal</h3>
                    <ul>
                        <li>Setup, roles, classes, caches, upgrades.</li>
                        <li>Does not have to be on the public internet at all: an internal host name, a VPN or an IP allow list.</li>
                        <li>When it is public, a password prompt in front of it, then the Exponential login.</li>
                    </ul>
                </section>
            </div>

            <div class="sc-rec">
                <p class="sc-rec-badge">7x Security Recommendation #1</p>
                <h3>Put a web server password in front of the editor and administration portals</h3>
                <p>Protect each editing and administration host with HTTP basic authentication in the web server
                    (an <code>htpasswd</code> file, in the virtual host, not in <code>.htaccess</code>), and keep the
                    administration off the public internet where you can. Every request is then refused before it reaches
                    the CMS: two logins stand between the internet and the administration.</p>
                <ul class="sc-rec-list">
                    <li><b>Bots never see a login form.</b> Password guessing, credential stuffing and login scanners stop at the web server.</li>
                    <li><b>Flaws in admin code cannot be reached.</b> A vulnerability in an editing or administration page needs a request that gets through; without the first password, none does.</li>
                    <li><b>Nothing to fingerprint.</b> Scanners cannot tell which CMS, version or extensions run behind the prompt.</li>
                    <li><b>The public site stays fast and open.</b> It has no editing or administration code to protect.</li>
                </ul>
                <p class="sc-rec-note">Done in production, the editing and administration code has zero exposure to the
                    public internet: there is nothing of it left for an attacker to target, and this one measure blocks almost
                    every attack aimed at a CMS's administration. It is how this site runs.</p>
            </div>

            <div class="sc-vs">
                <h3>Why other stacks cannot simply do the same</h3>
                <ul>
                    <li><b>WordPress</b> serves its administration from the public host (<code>/wp-admin</code>, <code>/wp-login.php</code>). Many
                        front-end features call <code>/wp-admin/admin-ajax.php</code> from public pages, so the administration cannot just be
                        closed off or moved to a host the public never reaches.</li>
                    <li><b>Drupal</b> and <b>Joomla</b> answer their login and administration paths on the same host as the site
                        (<code>/user/login</code>, <code>/admin</code>, <code>/administrator</code>); separating them takes a second setup
                        and careful configuration.</li>
                    <li><b>Framework and custom builds</b> usually mount their admin panel inside the same application and host name,
                        with every feature in one place for every user.</li>
                    <li><b>SaaS platforms</b> keep the administration on the vendor's own login, on the public internet, for every customer.</li>
                    <li><b>Exponential</b> separates the portals from the first installation on: different host names, different
                        features, different protection.</li>
                </ul>
            </div>
        </div>
    </section>

    {def $sx_ini   = 'stackfeatures.ini'
         $sx_areas = ezini( 'StackFeatures', 'Areas', $sx_ini, 'extension/exp_ecosystem/settings', true() )
         $sx_a     = ''
         $sx_parts = array()
         $sx_total = 0}
    {foreach $sx_areas as $aid}
        {set $sx_total = sum( $sx_total, ezini( concat( 'Area_', $aid ), 'Features', $sx_ini, 'extension/exp_ecosystem/settings', true() )|count )}
    {/foreach}
    {if gt( $sx_total, 0 )}
    <section class="sc-features" id="features" aria-labelledby="sc-features-title">
        <div class="container">
            <h2 class="sc-h2" id="sc-features-title">What you get in Exponential 6.0.15</h2>
            <p class="sc-lead">{ezini( 'StackFeatures', 'Lead', $sx_ini, 'extension/exp_ecosystem/settings', true() )|wash}
                Below are {$sx_total} of them, area by area, each one checked against the changelog or the documentation.</p>
            <nav class="sc-jump sc-jump-left" aria-label="Feature areas">
                {foreach $sx_areas as $aid}
                <a href="#features-{$aid|wash}">{ezini( concat( 'Area_', $aid ), 'Title', $sx_ini, 'extension/exp_ecosystem/settings', true() )|wash}</a>
                {/foreach}
            </nav>
            {foreach $sx_areas as $aid}
            {set $sx_a = concat( 'Area_', $aid )}
            <details class="sc-area" id="features-{$aid|wash}">
                <summary>
                    <span class="sc-area-title">{ezini( $sx_a, 'Title', $sx_ini, 'extension/exp_ecosystem/settings', true() )|wash}</span>
                    <span class="sc-area-count">{ezini( $sx_a, 'Features', $sx_ini, 'extension/exp_ecosystem/settings', true() )|count} features</span>
                </summary>
                <p class="sc-area-intro">{ezini( $sx_a, 'Intro', $sx_ini, 'extension/exp_ecosystem/settings', true() )|wash}</p>
                <ul class="sc-feature-list">
                    {foreach ezini( $sx_a, 'Features', $sx_ini, 'extension/exp_ecosystem/settings', true() ) as $f}
                    {set $sx_parts = $f|explode( '|' )}
                    <li class="sc-feature"><b>{$sx_parts[0]|wash}</b> <span>{$sx_parts[1]|wash}</span></li>
                    {/foreach}
                </ul>
            </details>
            {/foreach}
        </div>
    </section>
    {/if}
    {undef $sx_ini $sx_areas $sx_a $sx_parts $sx_total}

    {def $sf_ids   = ezini( 'StackFamily', 'Products', $sc_ini, 'extension/exp_ecosystem/settings', true() )
         $sf_c     = ''
         $sf_parts = array()}
    <section class="sc-family" id="family" aria-labelledby="sc-family-title">
        <div class="container">
            <h2 class="sc-h2" id="sc-family-title">The Exponential family: a path forward from every version</h2>
            <p class="sc-lead">eZ Publish, eZ Platform and Ibexa sites were never meant to become dead ends. 7x keeps a
                maintained line for every generation of this software, so a site moves forward from the version it runs
                today, one supported step at a time, instead of being rebuilt.</p>
            <p class="sc-legend">
                <span class="sc-v-chip sc-v-current">current</span>
                <span class="sc-v-chip sc-v-maintained">maintained</span>
                <span class="sc-v-chip sc-v-archive">archive (available)</span>
                <span class="sc-v-chip sc-v-beta">beta</span>
            </p>

            <div class="sc-family-grid">
                {foreach $sf_ids as $fid}
                {set $sf_c = concat( 'Family_', $fid )}
                <section class="sc-fam" id="family-{$fid|wash}" aria-labelledby="sc-fam-{$fid|wash}">
                    <p class="sc-portal-bar"><span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>{ezini( $sf_c, 'Repository', $sc_ini, 'extension/exp_ecosystem/settings', true() )|explode( 'https://' )|implode( '' )|wash}</p>
                    <div class="sc-fam-body">
                        <h3 id="sc-fam-{$fid|wash}">{ezini( $sf_c, 'Name', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</h3>
                        <p class="sc-fam-tag">{ezini( $sf_c, 'Tagline', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</p>
                        <h4>Supported version points</h4>
                        <ul class="sc-versions">
                            {foreach ezini( $sf_c, 'Versions', $sc_ini, 'extension/exp_ecosystem/settings', true() ) as $v}
                            {set $sf_parts = $v|explode( '|' )}
                            <li class="sc-v sc-v-{$sf_parts[2]|wash}"><b>{$sf_parts[0]|wash}</b> <span>{$sf_parts[1]|wash}</span> <em>{$sf_parts[2]|wash}</em></li>
                            {/foreach}
                        </ul>
                        <h4>For you if you run</h4>
                        <ul class="sc-fam-list">
                            {foreach ezini( $sf_c, 'For', $sc_ini, 'extension/exp_ecosystem/settings', true() ) as $line}
                            <li>{$line|wash}</li>
                            {/foreach}
                        </ul>
                        <h4>How you move</h4>
                        <ol class="sc-fam-list">
                            {foreach ezini( $sf_c, 'Steps', $sc_ini, 'extension/exp_ecosystem/settings', true() ) as $line}
                            <li>{$line|wash}</li>
                            {/foreach}
                        </ol>
                        <a class="sc-fam-repo" href="{ezini( $sf_c, 'Repository', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}">Source and releases on GitHub</a>
                    </div>
                </section>
                {/foreach}
            </div>

            <h3 class="sc-matrix-title">You run today, you move to</h3>
            <div class="sc-matrix-wrap">
                <table class="sc-matrix">
                    <thead><tr><th scope="col">You run today</th><th scope="col">Move to</th><th scope="col">Start from</th></tr></thead>
                    <tbody>
                        <tr><td>eZ Publish 2.x</td><td><a href="#family-basic">Exponential Basic</a></td><td>2.4.0.5 (current)</td></tr>
                        <tr><td>eZ Publish 3.x or 4.x</td><td><a href="#family-exponential">Exponential 6</a></td><td>6.0.15, in place</td></tr>
                        <tr><td>eZ Publish 5.x, legacy site only</td><td><a href="#family-exponential">Exponential 6</a></td><td>6.0.15, in place</td></tr>
                        <tr><td>eZ Publish 5.x with both kernels</td><td><a href="#family-platformlegacy">Platform Legacy</a> or <a href="#family-platformnexus">Platform Nexus</a></td><td>Legacy 2.5; Nexus 1.0.0.x</td></tr>
                        <tr><td>eZ Platform 1.x</td><td><a href="#family-platformlegacy">Platform Legacy</a> or <a href="#family-platformnexus">Platform Nexus</a></td><td>Legacy: your 1.7 to 1.13 branch, then up; Nexus 1.0.0.x</td></tr>
                        <tr><td>eZ Platform 2.x</td><td><a href="#family-platformlegacy">Platform Legacy</a> or <a href="#family-platformnexus">Platform Nexus</a></td><td>Legacy 2.0, 2.2 or 2.5; Nexus 1.0.0.x</td></tr>
                        <tr><td>eZ Platform 3.x / Ibexa 3.3</td><td><a href="#family-platformlegacy">Platform Legacy</a>, <a href="#family-platformdxp">Platform DXP</a> or <a href="#family-platformnexus">Platform Nexus</a></td><td>3.x / 3.3; Nexus 1.1.0.x</td></tr>
                        <tr><td>Ibexa OSS or DXP 4.x</td><td><a href="#family-platformdxp">Platform DXP</a>, <a href="#family-platformlegacy">Platform Legacy</a> or <a href="#family-platformnexus">Platform Nexus</a></td><td>4.6 / 4.6.x; Nexus 1.2.0.x</td></tr>
                        <tr><td>Ibexa OSS or DXP 5</td><td><a href="#family-platformdxp">Platform DXP</a>, <a href="#family-platformlegacy">Platform Legacy</a> or <a href="#family-platformnexus">Platform Nexus</a></td><td>5 / 5.x; Nexus 1.3.0.x (current, Layouts and SQLite)</td></tr>
                        <tr><td>Anything else on this page</td><td><a href="#family-starters">A starter distribution</a></td><td>then import your content</td></tr>
                    </tbody>
                </table>
            </div>
        </div>
    </section>
    {undef $sf_ids $sf_c $sf_parts}

    {foreach $sc_groups as $gkey => $glabel}
    <section class="sc-group" id="group-{$gkey|wash}" aria-labelledby="sc-group-{$gkey|wash}">
        <div class="container">
            <h2 class="sc-h2" id="sc-group-{$gkey|wash}">{$glabel|wash}</h2>
            {foreach $sc_ids as $id}
            {set $sc_c = concat( 'Competitor_', $id )}
            {if eq( ezini( $sc_c, 'Group', $sc_ini, 'extension/exp_ecosystem/settings', true() ), $gkey )}
            {set $sc_name = ezini( $sc_c, 'Name', $sc_ini, 'extension/exp_ecosystem/settings', true() )}
            <section class="sc-card" id="{$id|wash}" aria-labelledby="sc-name-{$id|wash}">
                <div class="sc-card-head">
                    <span class="sc-mono sc-mono-{$gkey|wash}" aria-hidden="true">{ezini( $sc_c, 'Mono', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</span>
                    <div>
                        <h3 class="sc-card-title" id="sc-name-{$id|wash}">Coming from {$sc_name|wash}</h3>
                        <p class="sc-card-teaser">{ezini( $sc_c, 'Teaser', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</p>
                    </div>
                </div>
                <div class="sc-card-body">
                    <div class="sc-col sc-col-pain">
                        <h4>What you deal with on {$sc_name|wash}: how it limits your freedom</h4>
                        <ul>
                            {if ezini_hasvariable( $sc_c, 'Build', $sc_ini, 'extension/exp_ecosystem/settings', true() )}
                            <li class="sc-build"><strong>You build it yourself:</strong> {ezini( $sc_c, 'Build', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</li>
                            {/if}
                            {foreach ezini( $sc_c, 'Pains', $sc_ini, 'extension/exp_ecosystem/settings', true() ) as $line}
                            {set $sc_pp = $line|explode( '|' )}
                            <li>{$sc_pp[0]|wash}{if is_set( $sc_pp[1] )}{if $sc_pp[1]|begins_with( 'https://' )} <a class="sc-src" href="{$sc_pp[1]|wash}" rel="nofollow noopener" target="_blank">source</a>{/if}{/if}</li>
                            {/foreach}
                        </ul>
                    </div>
                    <div class="sc-col sc-col-answer">
                        <h4>With Exponential: your freedom back, no lock-in</h4>
                        <ul>
                            <li class="sc-build"><strong>{ezini( 'StackBuild', 'Answer', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</strong></li>
                            {foreach ezini( $sc_c, 'Answers', $sc_ini, 'extension/exp_ecosystem/settings', true() ) as $line}
                            <li>{$line|wash}</li>
                            {/foreach}
                        </ul>
                    </div>
                </div>
                {if or( eq( $gkey, 'lineage' ), eq( $id, 'ibexadxp' ) )}
                <a class="sc-family-link" href="#family">Your upgrade path in the Exponential family &rarr;</a>
                {/if}
                <a class="sc-top" href="#who">Back to the overview</a>
            </section>
            {/if}
            {/foreach}
        </div>
    </section>
    {/foreach}

    <section class="sc-moving" id="moving" aria-labelledby="sc-moving-title">
        <div class="container">
            <h2 class="sc-h2" id="sc-moving-title">How moving over works</h2>
            <ol class="sc-steps">
                <li><b>Model your content.</b> Recreate your types as Exponential content classes, with the fields they really have.</li>
                <li><b>Import.</b> Bring content in with the import tools and the console, in batches you can repeat and undo.</li>
                <li><b>Keep your URLs.</b> Old addresses are mapped to the new pages with permanent redirects.</li>
                <li><b>Design.</b> Start from a ready theme and Exponential Layouts, or port your templates.</li>
                <li><b>Go live without downtime.</b> Build beside the old site, test on a copy, switch over in one step.</li>
            </ol>
            <p class="sc-moving-more">Next: <a href="/faq/getting-started">Getting started</a> and
                <a href="/faq/getting-started-hosting-your-first-exponential-website">hosting your first Exponential website</a>.</p>
            <p class="sc-fineprint">Every statement about another product is meant to be a documented fact. If one is out of date, tell us and we correct it.
                Product names and trademarks belong to their owners.</p>
        </div>
    </section>
</article>
{undef $sc_ini $sc_groups $sc_ids $sc_c $sc_name $sc_pp}
