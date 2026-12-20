{* Full view of platform.exponential.earth/download (folder node 1154, override.ini of the platform siteaccess,
   [full_platform_download]). The cards are built from the release catalog of exppackagestats
   (fetch( 'exppackagestats', 'releases' ), refreshed every 15 minutes by the timer xsh-site-release-cards): one card
   per package, grouped by product family, with the newest release of every line. Nothing on this page is typed by
   hand except the node's own text (short description above the cards, description below them), so a new release,
   line or package shows up by itself. Pages never ask Packagist or GitHub: the catalog is read from ezsite_data.
   Styles: stylesheets/release-cards.css (rc-*), the --sc-* and --dl-* tokens of stackcompare.css and download.css,
   copy buttons .sc-code/.sc-copy with javascript/copycode.js. The three stylesheets are in the platform siteaccess's
   FrontendCSSFileList, because the exp_release_matrix and exp_latest tags use them on other pages too. 2026-12-20. *}
{set-block scope=global variable=cache_ttl}900{/set-block}
{set-block scope=root variable=cache_ttl}900{/set-block}
{* families on this page and which of them are compact tables: exppackagestats.ini [ReleaseSettings] of the site *}
{def $rc_cards=ezini( 'ReleaseSettings', 'CardFamilies', 'exppackagestats.ini' )
     $rc_compact=ezini( 'ReleaseSettings', 'CompactFamilies', 'exppackagestats.ini' )
     $rc=fetch( 'exppackagestats', 'releases', hash( 'families', $rc_cards|merge( $rc_compact ) ) )}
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
    {include uri='design:parts/release_cards.tpl' rc=$rc rc_compact=$rc_compact}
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
{undef $rc $rc_cards $rc_compact}
