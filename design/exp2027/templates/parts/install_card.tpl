{* Home page, after "Open, Transparent, Ready": install Exponential from the home page. The commands are the ones of
   the installation book on doc.exponential.earth (install/03-getting-the-code.md, install/07-console-install.md,
   features/6.0/web-server-and-solr-commands.md); keep them in step with it. Copy buttons: javascript/copycode.js.
   Styles: stylesheets/stackcompare.css. *}
<section class="sc-install" id="install" aria-labelledby="sc-install-title">
    <div class="container">
        <p class="sc-eyebrow">Free, open source, GPL v2 or later</p>
        <h2 class="sc-demo-title" id="sc-install-title">Install <span class="gradient-text">Exponential</span> Today! <a class="home-anchor" href="#install" aria-label="Link to this section">#</a></h2>
        <p class="sc-lead">Three commands from an empty folder to a running site with an administration you can sign in to.
            You need PHP 8.0 to 8.6 (8.6 works out of the box), Composer 2 and, for the GitHub way, Git. No database server: SQLite is the default.</p>
        <p class="sc-lead">On a server, one command does it all: <code>curl -fsSL https://install.exponential.earth/installer.sh | sh</code>,
            the <a href="#installer">Exponential Installer</a> (<a href="https://install.exponential.earth/">install.exponential.earth</a>).</p>

        <div class="sc-install-grid">
            <section class="sc-install-way">
                <p class="sc-install-badge">Recommended for building sites</p>
                <h3>From GitHub, with Composer</h3>
                <p>The kernel and every 7x extension arrive as Git clones with their full history, so you can change,
                    update and contribute.</p>
                <div class="sc-code">
                    <button type="button" class="sc-copy" data-copy="#install-github" aria-label="Copy the GitHub install commands">Copy</button>
<pre id="install-github"><code>composer config --global 'preferred-install.se7enxweb/*' source
git clone https://github.com/se7enxweb/exponential.git
cd exponential
git switch -c my-site
composer install
php bin/php/console exp:install --apply
php bin/php/console exp:webserver start --reconfigure --engine=php --port=8087</code></pre>
                </div>
                <a class="sc-install-doc" href="https://doc.exponential.earth/exphelp/viewer/install/03-getting-the-code.md">Getting the code, step by step</a>
            </section>

            <section class="sc-install-way">
                <p class="sc-install-badge sc-install-badge-alt">Quickest</p>
                <h3>With Composer only</h3>
                <p>One command fetches Exponential and everything it needs. <code>dev-main</code> is the 6.0.15 line;
                    leave it out for the newest tagged release.</p>
                <div class="sc-code">
                    <button type="button" class="sc-copy" data-copy="#install-composer" aria-label="Copy the Composer install commands">Copy</button>
<pre id="install-composer"><code>composer create-project se7enxweb/exponential:dev-main exponential
cd exponential
php bin/php/console exp:install --apply
php bin/php/console exp:webserver start --reconfigure --engine=php --port=8087</code></pre>
                </div>
                <a class="sc-install-doc" href="https://doc.exponential.earth/exphelp/viewer/install/07-console-install.md">The console install: exp:install</a>
            </section>
        </div>

        <ol class="sc-install-steps">
            <li><strong>exp:install --apply</strong> installs the 7x MultiSite site package on SQLite and prints the site
                address, the administration address and the login <code>admin</code> with its password.</li>
            <li><strong>Open</strong> <code>http://localhost:8087/</code> for the website, then sign in to the administration it printed.</li>
            <li><strong>Going live?</strong> Serve it with Velocity, Apache, nginx or FrankenPHP and read the security chapter first.</li>
        </ol>
        <p class="sc-demo-note">Run the commands as the user your web server's PHP runs as. Want a preview first? Use
            <code>exp:install --dry-run</code>, or <a href="#demo">try the online demo</a>. The installation book and the rest of the documentation are in <a href="#documentation">Study the Documentation</a> below.</p>

    </div>
</section>
