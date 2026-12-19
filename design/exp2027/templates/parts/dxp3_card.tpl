{* Home page, right after "Headless Out of the Box": Exponential Platform DXP v3.0, the 6.x line of the DXP skeleton
   (se7enxweb/exponential-platform-dxp-skeleton). Facts: the metapackage se7enxweb/exponential-platform-dxp, branch 6.0,
   requires the ibexa/* 6.0 packages synced into the 7x forks and Symfony ^8.1 (checked 2026-12-18). Released 2026-12-19:
   metapackage v6.0.0.1 (7x Synergy 8.2.3 for Symfony 8), skeleton v3.0.0.0, starter 2.0.0.0, PHP 8.4 to 8.7; the values
   are the variables below. Same markup and classes as parts/headless_card.tpl (stylesheets/stackcompare.css,
   .sc-docsec, .sc-headless*), so light and dark come from the existing rules; no styles of its own. *}
{def $dxp3_version = '3.0.0.0'
     $dxp3_meta    = '6.0.0.1'
     $dxp3_date    = 'December 19, 2026'
     $dxp3_php     = '8.4 to 8.7'}
<section class="sc-docsec sc-headless" id="dxp-v3" aria-labelledby="sc-dxp3-title">
    <div class="container">
        <p class="sc-eyebrow">New &middot; Platform 6 &middot; Symfony 8 &middot; PHP {$dxp3_php}</p>
        <h2 class="sc-demo-title" id="sc-dxp3-title"><span class="gradient-text">Exponential Platform DXP</span> v3.0 <a class="home-anchor" href="#dxp-v3" aria-label="Link to this section">#</a></h2>
        <p class="sc-lead">The next line of Exponential Platform DXP: the Platform 6 kernel, synced from the upstream open
            source 6.0 release into the 7x forks, on Symfony 8. One Symfony application with the Admin UI, REST,
            GraphQL and the Platform content repository, installed with Composer. Metapackage v{$dxp3_meta}, project skeleton v{$dxp3_version}, released
            {$dxp3_date}.</p>

        <ul class="sc-stats sc-headless-stats">
            <li><b>Platform 6</b> kernel</li>
            <li><b>Symfony 8</b> framework</li>
            <li><b>PHP</b> {$dxp3_php}</li>
            <li><b>Admin UI</b>, REST and GraphQL</li>
            <li><b>Upgrade</b> path from 2.x</li>
        </ul>

        <div class="sc-headless-grid">
            <ul class="sc-headless-tiles">
                <li>
                    <h3>Symfony 8</h3>
                    <p>DXP v3.0 runs on the current Symfony 8 release line through 7x Synergy: the framework, console, security, forms,
                        mailer and cache components all on 8.x.</p>
                    <a href="https://platform.exponential.earth/exponential-platform-dxp">Exponential Platform DXP</a>
                </li>
                <li>
                    <h3>Platform 6 kernel</h3>
                    <p>The core, the content repository, search, HTTP cache, rich text and the field types of the
                        upstream 6.0 release, kept in the 7x forks and released by 7x.</p>
                    <a href="https://github.com/se7enxweb/exponential-platform-dxp">The DXP metapackage</a>
                </li>
                <li>
                    <h3>Admin UI, REST and GraphQL</h3>
                    <p>The Platform 6 administration for editors, and the REST and GraphQL APIs for apps and decoupled
                        front ends, in the same install.</p>
                    <a href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton">The DXP skeleton</a>
                </li>
                <li>
                    <h3>From 2.x to 3.0</h3>
                    <p>Projects on DXP 2.x (Platform 5, Symfony 7.4 LTS) move to 3.0 with the upgrade guide; the 2.x
                        line stays maintained next to it.</p>
                    <a href="https://doc.exponential.earth/">The upgrade guide</a>
                </li>
            </ul>

            <div class="sc-window sc-headless-window">
                <div class="sc-chrome">
                    <span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>
                    <span class="sc-address">A new DXP v3.0 project</span>
                </div>
                <div class="sc-headless-body">
                    <p class="sc-headless-step"><b>1</b> Create the project with Composer</p>
                    <div class="sc-code">
                        <button type="button" class="sc-copy" data-copy="#sc-dxp3-cmd1" aria-label="Copy the command that creates a DXP v3.0 project">Copy</button>
<pre id="sc-dxp3-cmd1"><code>composer create-project \
  se7enxweb/exponential-platform-dxp-skeleton my-project ^3.0</code></pre>
                    </div>
                    <p class="sc-headless-step"><b>2</b> Follow the installation guide for your database</p>
                    <div class="sc-code">
                        <button type="button" class="sc-copy" data-copy="#sc-dxp3-cmd2" aria-label="Copy the command that opens the project">Copy</button>
<pre id="sc-dxp3-cmd2"><code>cd my-project &amp;&amp; php bin/console list</code></pre>
                    </div>
                </div>
            </div>
        </div>

        <p class="sc-docsec-cta sc-headless-cta">
            <a class="sc-demo-btn" href="https://platform.exponential.earth/exponential-platform-dxp">Explore DXP v3.0</a>
            <a class="sc-docsec-alt" href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton">Source on GitHub</a>
            <a class="sc-docsec-alt" href="https://doc.exponential.earth/">Documentation</a>
        </p>
    </div>
</section>
{undef $dxp3_version $dxp3_meta $dxp3_date $dxp3_php}
