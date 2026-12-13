{* Home page, right after the hero (2026-12-05): the Exponential Installer, install.exponential.earth. The commands are
   the ones its landing page documents (design ee_installer, full/installer_home.tpl: quickstart and --custom); keep
   them in step with it. The Composer and GitHub ways stay in parts/install_card.tpl (#install) further down.
   Copy buttons: javascript/copycode.js. Styles: stylesheets/stackcompare.css (sc-install-*), no styles of its own. *}
<section class="sc-install" id="installer" aria-labelledby="sc-installer-title">
    <div class="container">
        <p class="sc-eyebrow">New: the Exponential Installer</p>
        <h2 class="sc-demo-title" id="sc-installer-title">Install <span class="gradient-text">Exponential</span> with one command <a class="home-anchor" href="#installer" aria-label="Link to this section">#</a></h2>
        <p class="sc-lead">One line on a Linux server, a Mac or Windows sets up PHP if needed, the code, a database, the site and a
            web server, and prints the address and the administrator's password once. The installer and its downloads are
            signed and checked before anything runs.</p>

        <div class="sc-install-grid">
            <section class="sc-install-way">
                <p class="sc-install-badge">Quickstart, the default</p>
                <h3>Install, sign in, go live</h3>
                <p>No questions: system PHP 8.1 or later (or a signed static PHP), SQLite or the MySQL or PostgreSQL it
                    finds, a vhost for Apache, nginx or Caddy, cron as systemd timers.</p>
                <div class="sc-code">
                    <button type="button" class="sc-copy" data-copy="#installer-quick" aria-label="Copy the quickstart install command">Copy</button>
<pre id="installer-quick"><code>curl -fsSL https://install.exponential.earth/installer.sh | sh</code></pre>
                </div>
                <a class="sc-install-doc" href="https://install.exponential.earth/">install.exponential.earth</a>
            </section>

            <section class="sc-install-way">
                <p class="sc-install-badge sc-install-badge-alt">Every choice</p>
                <h3>Custom install or a recipe</h3>
                <p>Choose the database, host names, siteaccesses, design, web server, cache and cron, see the plan before
                    anything changes, or pick a recipe such as multisite or headless.</p>
                <div class="sc-code">
                    <button type="button" class="sc-copy" data-copy="#installer-custom" aria-label="Copy the custom install command">Copy</button>
<pre id="installer-custom"><code>curl -fsSL https://install.exponential.earth/installer.sh | sh -s -- --custom</code></pre>
                </div>
                <a class="sc-install-doc" href="https://install.exponential.earth/#docs">Installer documentation</a>
            </section>

            <section class="sc-install-way">
                <p class="sc-install-badge sc-install-badge-alt">Windows</p>
                <h3>Command Prompt, PowerShell or WSL</h3>
                <p>Run as administrator on Windows 10, 11 or Server 2019 and later: it brings a signed PHP for Windows
                    and sets the site up under IIS. Or use WSL with the Linux command.</p>
                <div class="sc-code">
                    <button type="button" class="sc-copy" data-copy="#installer-windows" aria-label="Copy the Windows Command Prompt install command">Copy</button>
<pre id="installer-windows"><code>curl -fsSLo %TEMP%\exp-installer.bat https://install.exponential.earth/installer.bat &amp;&amp; %TEMP%\exp-installer.bat</code></pre>
                </div>
                <div class="sc-code">
                    <button type="button" class="sc-copy" data-copy="#installer-windows-ps" aria-label="Copy the Windows PowerShell install command">Copy</button>
<pre id="installer-windows-ps"><code>irm https://install.exponential.earth/install.ps1 | iex</code></pre>
                </div>
                <a class="sc-install-doc" href="https://install.exponential.earth/#windows">Windows install guide</a>
            </section>
        </div>

        <p class="sc-demo-note">Prefer to read a script before you run it? <a href="https://install.exponential.earth/#verify">Check
            the signature by hand</a>. Rather use Composer or Git? <a href="#install">The Composer and GitHub ways</a> are
            below and on the <a href="/download">Download</a> page. How often it is used: the
            <a href="/download/statistics#installer">installer statistics</a>.</p>
    </div>
</section>
