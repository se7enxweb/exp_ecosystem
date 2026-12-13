{* Home page, "Open, Transparent, Ready": live activity of the key Exponential repositories on GitHub.
   Data: javascript/github-activity.json, written hourly by a snapshot of the GitHub API (latest release, stars,
   watchers, forks, issues, pull requests, recent commits). javascript/githubactivity.js renders it into
   #github-activity; without JavaScript the plain repository list below stays. Styles: stylesheets/stackcompare.css. *}
<div class="gh-activity" id="github-activity" data-src={"javascript/github-activity.json"|ezdesign}>
    <div class="gh-head">
        <h2 class="gh-title" id="github-activity-title">Live on GitHub: the Exponential repositories <a class="home-anchor" href="#github-activity" aria-label="Link to this section">#</a></h2>
        <p class="gh-lead">Latest release, recent commits, open issues and pull requests of every key product. Pick one, read the code, open an issue or send a pull request: that is how you become an Exponential developer.</p>
        <ul class="gh-totals" aria-live="polite"></ul>
    </div>
    <div class="gh-grid">
        <noscript>
            <ul class="gh-plain">
                <li><a href="https://github.com/se7enxweb/exponential">Exponential 6</a></li>
                <li><a href="https://github.com/se7enxweb/exponential-platform-legacy">Exponential Platform Legacy</a></li>
                <li><a href="https://github.com/se7enxweb/exponential-platform-nexus">Exponential Platform Nexus</a></li>
                <li><a href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton">Exponential Platform DXP</a></li>
                <li><a href="https://github.com/se7enxweb/exponential-velocity">Exponential Velocity</a></li>
                <li><a href="https://github.com/se7enxweb/explayouts">Exponential Layouts</a></li>
            </ul>
        </noscript>
    </div>
    <div class="gh-contribute">
        <span class="gh-contribute-label">Start contributing</span>
        <a href="https://doc.exponential.earth/exphelp/viewer/help/develop-with-git.md">Develop with Git</a>
        <a href="https://doc.exponential.earth/exphelp/viewer/help/contribute-extensions-back.md">Contribute extensions back</a>
        <a href="https://doc.exponential.earth/exphelp/viewer/help/php-developers/contributing-php-changes.md">Contributing PHP changes</a>
        <a href="https://doc.exponential.earth/exphelp/viewer/help/php-developers/php-developers-start-here.md">PHP developers start here</a>
        <a href="https://github.com/se7enxweb">All 7x repositories</a>
    </div>
    <p class="gh-updated"></p>
</div>
