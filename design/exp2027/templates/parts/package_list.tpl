{* /download/(list)/packages: every package of the release catalog in one table with a filter field (full/download.tpl).
     page_url  the url alias of the download page
   The filter is javascript/download.js; without JavaScript the field stays hidden and the whole table is shown. *}
{def $pl_rc=fetch( 'exppackagestats', 'releases', hash( 'families', array() ) )}
<article class="dl-page">
    <header class="dl-head">
        <p class="sc-eyebrow">Free and open source software</p>
        <h1 class="dl-title">All packages</h1>
        <div class="dl-lead"><p>The libraries, bridges and add-ons behind the products. The products install what they need by
            themselves; this list is for your own Composer projects. Looking for a product? <a href={$page_url|ezurl}>Back to the downloads</a>.</p></div>
    </header>
    {if $pl_rc.available}
    <p class="dl-filter" id="dl-filter-row" hidden><label for="dl-filter">Find a package</label>
        <input type="search" id="dl-filter" autocomplete="off" aria-controls="dl-packages"> <span id="dl-filter-count" role="status"></span></p>
    <div class="dl-table-wrap"><table class="dl-matrix dl-pkg" id="dl-packages">
        <thead><tr><th scope="col">Package</th><th scope="col">Group</th><th scope="col">Newest release</th><th scope="col">Released</th><th scope="col">Lines</th><th scope="col">PHP</th></tr></thead>
        <tbody>
        {foreach $pl_rc.families as $f}{foreach $f.packages as $p}
            <tr>
                <th scope="row"><a href="{$p.packagist_url|wash}">{$p.name|wash}</a></th>
                <td data-label="Group">{$f.name|wash}</td>
                <td data-label="Newest release"><a href="{$p.lines.0.release_url|wash}">{$p.lines.0.version|wash}</a></td>
                <td data-label="Released"><time datetime="{$p.lines.0.time|datetime( 'custom', '%Y-%m-%d' )}">{$p.lines.0.time|datetime( 'custom', '%Y-%m-%d' )}</time></td>
                <td data-label="Lines">{foreach $p.lines as $l}{$l.line|wash}{delimiter}, {/delimiter}{/foreach}</td>
                <td data-label="PHP">{if is_set( $p.lines.0.php_range )}{$p.lines.0.php_range|wash}{else}{$p.lines.0.php|wash}{/if}</td>
            </tr>
        {/foreach}{/foreach}
        </tbody>
    </table></div>
    <button type="button" class="dl-btn dl-pkg-all" id="dl-pkg-all" hidden>Show all packages</button>
    {else}
    <p class="dl-note">The list is not available right now. Every package is on <a href="https://packagist.org/packages/se7enxweb/">Packagist</a>.</p>
    {/if}
</article>
{undef $pl_rc}
