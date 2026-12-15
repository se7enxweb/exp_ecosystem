{* Full view of the Projects page (folder node 909, /about/projects; override.ini [full_about_projects_page]), 2026-12-03.
   In the model of the Project page (full/about_project.tpl): a header with counts and jump links, the four official
   statuses, the extension catalog in three tabs (Supported, Approved, Community Projects), how to help modernize a
   Community Project, the App Store and review calls to action, and the folder's own text (the sites and projects 7x
   runs) folded at the bottom.
   The catalog and the counts are GENERATED from the Official Status List export (design/exp2027/data/statuses.json) by
   extension/exp_ecosystem/bin/php/generate_about_projects_catalog.php into templates/parts/projects/*.tpl; see
   doc/README. Search: javascript/projects.js. Styles: stylesheets/projects.css on top of download.css, community.css
   and stackcompare.css; copy buttons: javascript/copycode.js. *}
<article class="dl-page cm-page pr-page">
    <header class="dl-head cm-head">
        <p class="sc-eyebrow">Extensions for Exponential 6</p>
        <h1 class="dl-title">{$node.data_map.name.content|wash}</h1>
        <div class="dl-lead"><p>Every extension with an official status, in one place. Find what your site needs, copy one
            <code>composer require</code> line, or pick a Community Project and help bring it up to date.</p></div>
        {include uri='design:parts/projects/stats.tpl'}
        <nav class="dl-jump" aria-label="On this page">
            <a href="#statuses">The statuses</a>
            <a href="#supported">Supported</a>
            <a href="#approved">Approved</a>
            <a href="#community">Community Projects</a>
            <a href="#modernize">Help modernize</a>
            <a href="#get">App Store and reviews</a>
            <a href="#family">The project family</a>
        </nav>
    </header>

    {* ---------- the four statuses ---------- *}
    <section class="dl-section" id="statuses" aria-labelledby="pr-statuses-title">
        <p class="sc-eyebrow">Four statuses, one list</p>
        <h2 class="dl-h2" id="pr-statuses-title">What the statuses mean</h2>
        <p class="dl-sub">Every Exponential extension package carries one official status, in its composer.json, its
            extension.xml and its ezinfo.php. Only packages of the type <code>exponential-extension</code> are listed.</p>
        <div class="cm-paths">
            <section class="cm-path cm-path-supported" aria-labelledby="pr-st-supported">
                <p class="dl-kicker">Officially Supported</p>
                <h3 class="cm-path-title" id="pr-st-supported">Maintained with Exponential</h3>
                <p class="cm-path-text">Kept current by 7x, CJW and the project, released and working with Exponential 6.
                    Most of them are built into every installation.</p>
            </section>
            <section class="cm-path cm-path-approved" aria-labelledby="pr-st-approved">
                <p class="dl-kicker">Officially Approved</p>
                <h3 class="cm-path-title" id="pr-st-approved">Reviewed and ready</h3>
                <p class="cm-path-text">Checked for Exponential 6: active, typed as an Exponential extension, clean on
                    PHP 8.5 and not a copy of a built-in feature. Listed in the App Store.</p>
            </section>
            <section class="cm-path cm-path-community" aria-labelledby="pr-st-community">
                <p class="dl-kicker">Official Community Project</p>
                <h3 class="cm-path-title" id="pr-st-community">Published, waiting for you</h3>
                <p class="cm-path-text">Installable, but not reviewed yet and not in the App Store. Each one moves up to
                    Approved once someone modernizes it.</p>
            </section>
            <section class="cm-path cm-path-ask" aria-labelledby="pr-st-deprecated">
                <p class="dl-kicker">Officially Deprecated</p>
                <h3 class="cm-path-title" id="pr-st-deprecated">Replaced, not listed</h3>
                <p class="cm-path-text">Absorbed into Exponential or superseded by a newer extension. Deprecated packages
                    are never shown here or in the App Store.</p>
            </section>
        </div>
    </section>

    {* ---------- the catalog (generated) ---------- *}
    <section class="dl-section" id="catalog" aria-labelledby="pr-catalog-title">
        <p class="sc-eyebrow">Find an extension</p>
        <h2 class="dl-h2" id="pr-catalog-title">The extensions</h2>
        <p class="dl-sub">Install any of them with Composer from the root of your installation, then activate it in the
            administration. Packages marked <em>first release pending</em> get their first Packagist release in the
            coming days.</p>
        {include uri='design:parts/projects/catalog.tpl'}
    </section>

    {* ---------- help modernize ---------- *}
    <section class="dl-section cm-migrate" id="modernize" aria-labelledby="pr-mod-title">
        <p class="sc-eyebrow">Bring an extension forward</p>
        <h2 class="dl-h2" id="pr-mod-title">Help modernize the Community Projects</h2>
        <p class="cm-migrate-lead">Most Community Projects were written for older PHP versions and wait for someone who
            needs them. Pick one, make it work on Exponential 6, and it moves up to Approved and into the App Store,
            with you named as a contributor.</p>
        <div class="cm-migrate-cols">
            <div class="cm-migrate-box cm-migrate-docs">
                <p class="dl-kicker">How a project moves up</p>
                <h3 class="cm-path-title">From Community to Approved</h3>
                <ol class="pr-steps">
                    <li>Pick a project from the <a href="#community">Community Projects</a> tab. <span>Say so in its issues, so nobody does the work twice.</span></li>
                    <li>Make it run on PHP 8.0 to 8.6. <span>A lint of every file is the first check.</span></li>
                    <li>Complete its composer.json (type <code>exponential-extension</code>), ezinfo.php and extension.xml.</li>
                    <li>Install it on an Exponential 6 test site and fix what you find.</li>
                    <li>Open a pull request, then request a review.</li>
                </ol>
                <a class="dl-btn cm-cta" href="https://doc.exponential.earth/exphelp/viewer/help/contribute-extensions-back.md">Contribute extensions back</a>
            </div>
            <div class="cm-migrate-box cm-migrate-docs">
                <p class="dl-kicker">Where to work</p>
                <h3 class="cm-path-title">Ask, share and coordinate</h3>
                <ul class="cm-path-links">
                    <li><a href="https://github.com/se7enxweb?tab=repositories">The repositories on GitHub</a> <span>every project's issues and pull requests</span></li>
                    <li><a href="https://share.exponential.earth">share.exponential.earth</a> <span>forums: ask, answer and report progress</span></li>
                    <li><a href="https://projects.exponential.earth">projects.exponential.earth</a> <span>extensions, designs and bundles from the community</span></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/community/contributing/your-first-contribution.md">Your first contribution</a></li>
                </ul>
                <a class="dl-btn cm-cta" href="/about/community">The community</a>
            </div>
        </div>
    </section>

    {* ---------- calls to action ---------- *}
    <section class="dl-section" id="get" aria-labelledby="pr-get-title">
        <h2 class="dl-h2" id="pr-get-title">App Store and reviews</h2>
        <div class="pr-cta">
            <div class="pr-cta-box">
                <p class="dl-kicker">Install in a few clicks</p>
                <h3 class="cm-path-title">The Exponential App Store</h3>
                <p class="cm-path-text">The Supported and Approved extensions that are not built in, with screenshots,
                    categories and install instructions.</p>
                <a class="dl-btn dl-btn-primary" href="https://appstore.exponential.earth/">Open the App Store</a>
            </div>
            <div class="pr-cta-box">
                <p class="dl-kicker">Made one ready?</p>
                <h3 class="cm-path-title">Request a review</h3>
                <p class="cm-path-text">Modernized a Community Project, or wrote a new extension? Ask for a review: it is
                    checked, tested on Exponential 6 and, once approved, listed in the App Store.</p>
                <a class="dl-btn" href="https://github.com/se7enxweb/exponential-community/issues/new?title=Review%20request%3A%20">Request a review</a>
            </div>
        </div>
    </section>

    {* ---------- the folder's own text: the sites and projects 7x runs ---------- *}
    <section class="dl-section" id="family" aria-labelledby="pr-family-title">
        <p class="sc-eyebrow">Beyond extensions</p>
        <h2 class="dl-h2" id="pr-family-title">The project family</h2>
        <p class="dl-sub">The sites and projects the Exponential project runs for everyone, with support from 7x, from the forums to the documentation and the
            translations. <a href="/about/project">About the project</a> tells who runs it.</p>
        {if or( $node.data_map.short_description.has_content, $node.data_map.description.has_content )}
        <details class="cm-guide pr-family">
            <summary>The projects we support and deliver to everyone</summary>
            <div class="cm-guide-body">
                {if $node.data_map.short_description.has_content}{attribute_view_gui attribute=$node.data_map.short_description}{/if}
                {if $node.data_map.description.has_content}{attribute_view_gui attribute=$node.data_map.description}{/if}
            </div>
        </details>
        {/if}
    </section>
</article>
