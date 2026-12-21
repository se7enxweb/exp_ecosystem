{* The maintained release lines of one or more packages as a table (custom tag exp_release_matrix, content.ini
   [exp_release_matrix]), from the release catalog of exppackagestats: line, latest release (linked to its notes),
   date, PHP, 7x Synergy, what it is built on and whether it ships the Exponential 6 kernel (it requires Legacy
   Bridge). Replaces the hand-typed "Maintained release lines" tables, which went stale with every release.
     packages  comma separated Packagist names, e.g. se7enxweb/exponential-platform-legacy
     caption   optional table caption
   The tag's own text is shown below the table (notes the catalog cannot know). Styles: stylesheets/release-cards.css
   (rc-matrix) on the site's table classes. 2026-12-20. *}
{def $rm_names=array()}
{if and( is_set( $packages ), $packages )}{foreach $packages|explode( ',' ) as $rm_n}{set $rm_names=$rm_names|append( $rm_n|trim )}{/foreach}{/if}
{def $rm=fetch( 'exppackagestats', 'releases' )}
{if $rm.available}
<div class="table-responsive rc-matrix">
<table class="table table-sm align-middle">
    {if and( is_set( $caption ), $caption )}<caption>{$caption|wash}</caption>{/if}
    <thead><tr><th scope="col">Line</th><th scope="col">Latest release</th><th scope="col">Date</th><th scope="col">PHP</th>
        <th scope="col">7x Synergy</th><th scope="col">Built on</th><th scope="col">Exponential 6 kernel</th></tr></thead>
    <tbody>
    {foreach $rm.families as $rm_f}{foreach $rm_f.packages as $rm_p}{if $rm_names|contains( $rm_p.name )}
        {foreach $rm_p.lines as $rm_l}
        <tr>
            <th scope="row">{$rm_p.display|wash} {$rm_l.line_name|wash}{if $rm_l.newest_line} <span class="rc-badge">Latest</span>{/if}{if $rm_l.note}<span class="rc-note">{$rm_l.note|wash}</span>{/if}</th>
            <td><a href="{$rm_l.release_url|wash}">{$rm_l.version|wash}</a></td>
            <td><time datetime="{$rm_l.time|datetime( 'custom', '%Y-%m-%d' )}">{$rm_l.time|datetime( 'custom', '%Y-%m-%d' )}</time></td>
            <td>{if is_set( $rm_l.php_range )}{$rm_l.php_range|wash}{else}<code>{$rm_l.php|wash}</code>{/if}</td>
            <td>{if $rm_l.synergy}<code>{$rm_l.synergy|wash}</code>{else}through DXP{/if}</td>
            <td>{if $rm_l.dxp}DXP <code>{$rm_l.dxp|wash}</code>{else}&mdash;{/if}</td>
            <td>{if $rm_l.bridge}yes, Legacy Bridge <code>{$rm_l.bridge|wash}</code>{else}no{/if}</td>
        </tr>
        {/foreach}
    {/if}{/foreach}{/foreach}
    </tbody>
</table>
</div>
{/if}
{if $content}<div class="rc-matrix-notes">{$content}</div>{/if}
{undef $rm $rm_names}
