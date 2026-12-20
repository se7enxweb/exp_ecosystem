{* Full view of platform.exponential.earth/download (folder node 1154, override.ini of the platform siteaccess,
   [full_platform_download]). The cards are built from the release catalog of exppackagestats
   (fetch( 'exppackagestats', 'releases' ), refreshed every 15 minutes by the timer xsh-site-release-cards): one card
   per package, grouped by product family, with the newest release of every line. Nothing on this page is typed by
   hand except the node's own text (short description above the cards, description below them), so a new release,
   line or package shows up by itself. Pages never ask Packagist or GitHub: the catalog is read from ezsite_data.
   Styles: stylesheets/release-cards.css (rc-*), the --sc-* and --dl-* tokens of stackcompare.css and download.css,
   copy buttons .sc-code/.sc-copy with javascript/copycode.js. The three stylesheets are in the platform siteaccess's
   FrontendCSSFileList, because the exp_release_matrix and exp_latest tags use them on other pages too. 2026-12-20. *}
{def $rc=fetch( 'exppackagestats', 'releases' )}
{cache-block keys=array( 'platform_download_release_cards_v1', $node.node_id, $node.object.modified, cond( $rc.available, $rc.stamp, 'none' ) ) expiry=3600}
<article class="dl-page rc-page">
    <header class="dl-head">
        <p class="sc-eyebrow">Free and open source software</p>
        <h1 class="dl-title">{$node.data_map.name.content|wash}</h1>
        {if $node.object.data_map.short_description.has_content}
        <div class="dl-lead">{attribute_view_gui attribute=$node.data_map.short_description}</div>
        {/if}
        {if $rc.available}
        <nav class="dl-jump" aria-label="Product families">
            {foreach $rc.families as $f}<a href="#{$f.id|wash}">{$f.name|wash}</a>{/foreach}
        </nav>
        {/if}
    </header>

    {if $rc.available|not}
    <p class="rc-empty">The release list is being built. Every release is on
        <a href="https://github.com/se7enxweb">GitHub</a> and <a href="https://packagist.org/packages/se7enxweb/">Packagist</a>.</p>
    {else}
    {foreach $rc.families as $f}
    <section class="rc-family" id="{$f.id|wash}" aria-labelledby="rc-{$f.id|wash}-title">
        <h2 class="dl-h2" id="rc-{$f.id|wash}-title">{$f.name|wash}</h2>
        <div class="rc-grid">
        {foreach $f.packages as $p}
            <article class="rc-card{if $p.abandoned} rc-card-abandoned{/if}" aria-labelledby="rc-{$p.name|explode( '/' )|implode( '-' )|wash}">
                <header class="rc-card-head">
                    <h3 class="rc-name" id="rc-{$p.name|explode( '/' )|implode( '-' )|wash}">{$p.display|wash}</h3>
                    <p class="rc-package"><code>{$p.name|wash}</code></p>
                    {if $p.abandoned}
                    <p class="rc-abandoned">Replaced{if is_string( $p.abandoned )} by <code>{$p.abandoned|wash}</code>{/if}</p>
                    {/if}
                </header>
                <ul class="rc-lines">
                {foreach $p.lines as $l}
                    {def $rc_cmd_id=concat( 'rc-cmd-', $p.name|explode( '/' )|implode( '-' ), '-', $l.line|explode( '.' )|implode( '-' ) )}
                    <li class="rc-line">
                        <p class="rc-line-head">
                            <span class="rc-line-name">{$l.line_name|wash}</span>
                            <span class="rc-version">{$l.version|wash}</span>
                            {if $l.newest_line}<span class="rc-badge">Latest</span>{/if}
                        </p>
                        <p class="rc-meta">
                            <time datetime="{$l.time|datetime( 'custom', '%Y-%m-%d' )}">{$l.time|datetime( 'custom', '%F %j, %Y' )}</time>
                            {if $l.php}<span>PHP <code>{$l.php|wash}</code></span>{/if}
                            {if $l.synergy}<span>7x Synergy <code>{$l.synergy|wash}</code></span>{/if}
                        </p>
                        {if $l.note}<p class="rc-note">{$l.note|wash}</p>{/if}
                        {if and( is_set( $l.github ), $l.github.title )}<p class="rc-title">{$l.github.title|wash}</p>{/if}
                        <div class="sc-code">
                            <button type="button" class="sc-copy" data-copy="#{$rc_cmd_id|wash}" aria-label="Copy the install command of {$p.display|wash} {$l.version|wash}">Copy</button>
<pre id="{$rc_cmd_id|wash}"><code>{$l.command|wash}</code></pre>
                        </div>
                        <p class="rc-links">
                            {if $l.release_url}<a href="{if and( is_set( $l.github ), $l.github.url )}{$l.github.url|wash}{else}{$l.release_url|wash}{/if}">Release notes</a>{/if}
                            {if $p.repo}<a href="https://github.com/{$p.repo|wash}">GitHub</a>{/if}
                            <a href="{$p.packagist_url|wash}">Packagist</a>
                        </p>
                    </li>
                    {undef $rc_cmd_id}
                {/foreach}
                </ul>
            </article>
        {/foreach}
        </div>
    </section>
    {/foreach}
    <p class="rc-updated">From Packagist and GitHub, updated
        <time datetime="{$rc.fetched_at|datetime( 'custom', '%Y-%m-%dT%H:%i:%sZ' )}">{$rc.fetched_at|l10n( 'shortdatetime' )}</time>.
        Composer installs every command above with its security blocking on.</p>
    {/if}

    {if $node.object.data_map.description.has_content}
    <section class="rc-more">{attribute_view_gui attribute=$node.data_map.description}</section>
    {/if}
</article>
{/cache-block}
{foreach ezscriptfiles( array( 'copycode.js' ), 3, true() ) as $rc_js}<script src="{$rc_js}" defer></script>{/foreach}
{undef $rc}
