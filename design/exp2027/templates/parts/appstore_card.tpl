{* "Apps and Packages": the Exponential App Store (appstore.exponential.earth) and the package registry
   (packages.exponential.earth). Two forms:
   - default: the home page section after "Demo Exponential Today!" (#apps), built like "Install Exponential Today!"
     (sc-install, sc-install-way, sc-code with a copy button from javascript/copycode.js, sc-docsec-cta);
   - compact=true(): a section inside a key page (dl-page/cm-page: /doc, /about), built from cm-migrate boxes.
   The facts come from the two sites themselves, read on 2026-12-01: the App Store's own text (Composer or the App Store
   tab of a site, paid apps with a license, a 90-day warranty and a 14-day money-back guarantee, partners sell with
   one-time or subscription prices) and the registry's packages.json and front page (Composer v2 metadata, signed dist
   zips with a public key, private packages by license key, REST and GraphQL APIs). No counts are written here: they
   change, and the sites show them live. Styles: stylesheets/stackcompare.css, download.css and community.css; none
   of its own. *}
{if and( is_set( $compact ), $compact )}
<section class="dl-section cm-migrate" id="apps" aria-labelledby="apps-title">
    <p class="sc-eyebrow">Extend your site</p>
    <h2 class="dl-h2" id="apps-title">Apps and packages</h2>
    <p class="cm-migrate-lead">Extensions, themes and tools for Exponential come from two places: the App Store to find and
        buy them, and the package registry that Composer installs them from.</p>
    <div class="cm-migrate-cols">
        <div class="cm-migrate-box cm-migrate-docs">
            <p class="dl-kicker">App Store <span class="cm-tag cm-tag-free">Free and paid</span></p>
            <h3 class="cm-path-title">Browse and install apps</h3>
            <ul class="cm-path-links">
                <li><a href="https://appstore.exponential.earth/">Featured and most downloaded</a> <span>install with Composer or from the App Store tab of your site</span></li>
                <li><a href="https://appstore.exponential.earth/appstore/view/categories">All categories</a></li>
                <li><a href="https://appstore.exponential.earth/market/seller">Sell your apps</a> <span>for Exponential Partners</span></li>
            </ul>
            <a class="dl-btn dl-btn-primary cm-cta" href="https://appstore.exponential.earth/">Open the App Store</a>
        </div>
        <div class="cm-migrate-box cm-migrate-docs">
            <p class="dl-kicker">Package registry <span class="cm-tag cm-tag-free">Composer</span></p>
            <h3 class="cm-path-title">Install with Composer</h3>
            <div class="sc-code">
                <button type="button" class="sc-copy" data-copy="#apps-registry-compact" aria-label="Copy the Composer repository command">Copy</button>
<pre id="apps-registry-compact"><code>composer config repositories.exponential composer https://packages.exponential.earth</code></pre>
            </div>
            <ul class="cm-path-links">
                <li><a href="https://packages.exponential.earth/registry/list">Browse packages</a> <span>signed dists, private packages by license key</span></li>
            </ul>
            <a class="dl-btn cm-cta" href="https://packages.exponential.earth/">Open the registry</a>
        </div>
    </div>
</section>
{else}
<section class="sc-install" id="apps" aria-labelledby="sc-apps-title">
    <div class="container">
        <p class="sc-eyebrow">Extensions, themes and tools</p>
        <h2 class="sc-demo-title" id="sc-apps-title">Apps and <span class="gradient-text">Packages</span> <a class="home-anchor" href="#apps" aria-label="Link to this section">#</a></h2>
        <p class="sc-lead">Add what your site needs. Find apps from Exponential Partners and the community in the App Store,
            and install them with Composer from the Exponential package registry.</p>

        <div class="sc-install-grid">
            <section class="sc-install-way">
                <p class="sc-install-badge">App Store</p>
                <h3>Browse and install apps</h3>
                <p>Extensions, themes and tools for Exponential, free and paid. Install them with Composer or with one click
                    from the App Store tab of your site's administration.</p>
                <ul>
                    <li>Featured apps the Exponential team runs on its own sites, and the most downloaded ones.</li>
                    <li>Paid apps come with a license for updates, a 90-day warranty, support and a 14-day money-back guarantee.</li>
                    <li>Exponential Partners sell their own apps: one-time or subscription, licensed Composer installs.</li>
                </ul>
                <div class="sc-docsec-cta">
                    <a class="sc-demo-btn" href="https://appstore.exponential.earth/">Open the App Store</a>
                    <a class="sc-docsec-alt" href="https://appstore.exponential.earth/market/seller">Sell your apps</a>
                </div>
            </section>

            <section class="sc-install-way">
                <p class="sc-install-badge sc-install-badge-alt">Package registry</p>
                <h3>The Composer repository for Exponential</h3>
                <p>Composer v2 metadata for Exponential packages, with signed dist archives and private packages unlocked by a
                    license key. Add it to a project once:</p>
                <div class="sc-code">
                    <button type="button" class="sc-copy" data-copy="#apps-registry" aria-label="Copy the Composer repository command">Copy</button>
<pre id="apps-registry"><code>composer config repositories.exponential composer https://packages.exponential.earth</code></pre>
                </div>
                <ul>
                    <li>Signed dists: verify them with the registry's <a href="https://packages.exponential.earth/keys/registry.pub">public key</a>.</li>
                    <li>Private packages: a license key gives your project access.</li>
                    <li>REST and GraphQL APIs, and <a href="https://packages.exponential.earth/registry/stats">download statistics</a>.</li>
                </ul>
                <div class="sc-docsec-cta">
                    <a class="sc-demo-btn" href="https://packages.exponential.earth/">Open the registry</a>
                    <a class="sc-docsec-alt" href="https://packages.exponential.earth/registry/list">Browse packages</a>
                </div>
            </section>
        </div>

        <p class="sc-demo-note">Apps are Exponential extensions. Building your own? See <a href="https://doc.exponential.earth/exphelp/viewer/help/extension-development/README.md">extension development</a>
            and <a href="https://doc.exponential.earth/exphelp/viewer/help/contribute-extensions-back.md">contributing extensions back</a>.</p>
    </div>
</section>
{/if}
