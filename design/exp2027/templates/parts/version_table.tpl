{* Every version line of a Platform product in one table, newest first (full/download.tpl).
     vt_id    id prefix of the commands
     vt_name  product name, for the labels of the copy buttons
     vt_rows  gen (v6), line, repo, version, time (timestamp or a Y-m-d text), php, what, command;
              set: true for a package set, which has a release page but no archive worth downloading
   Styles: stylesheets/download.css (dl-vt), copy buttons of stackcompare.css with javascript/copycode.js. *}
<div class="dl-table-wrap"><table class="dl-matrix dl-vt">
    <thead><tr><th scope="col">Version</th><th scope="col">Latest release</th><th scope="col">Released</th><th scope="col">PHP</th><th scope="col">Download</th><th scope="col">Install command</th></tr></thead>
    <tbody>
    {foreach $vt_rows as $vt_i => $r}
        <tr>
            <th scope="row"><span class="dl-vt-gen">{$r.gen|wash}</span> <span class="dl-vt-line">{$r.line|wash}</span>{if $vt_i|eq( 0 )} <span class="dl-badge dl-badge-latest">newest</span>{/if}
                <span class="dl-vt-what">{$r.what|wash}</span></th>
            <td data-label="Latest release"><a href="https://github.com/se7enxweb/{$r.repo|wash}/releases/tag/{$r.version|wash}">{$r.version|wash}</a></td>
            <td data-label="Released">{if $r.time|is_string}<time datetime="{$r.time|wash}">{$r.time|wash}</time>{elseif $r.time|gt( 0 )}<time datetime="{$r.time|datetime( 'custom', '%Y-%m-%d' )}">{$r.time|datetime( 'custom', '%Y-%m-%d' )}</time>{/if}</td>
            <td data-label="PHP">{$r.php|wash}</td>
            <td data-label="Download" class="dl-vt-files">{if is_set( $r.set )}<a class="dl-btn" href="https://github.com/se7enxweb/{$r.repo|wash}/releases/tag/{$r.version|wash}">Release page</a>{else}<a class="dl-btn{if $vt_i|eq( 0 )} dl-btn-primary{/if}" href="https://github.com/se7enxweb/{$r.repo|wash}/archive/refs/tags/{$r.version|wash}.zip" aria-label="Download {$vt_name|wash} {$r.version|wash} as zip">zip</a> <a class="dl-btn" href="https://github.com/se7enxweb/{$r.repo|wash}/archive/refs/tags/{$r.version|wash}.tar.gz" aria-label="Download {$vt_name|wash} {$r.version|wash} as tar.gz">tar.gz</a>{/if}</td>
            <td class="dl-vt-cmd"><div class="sc-code"><button type="button" class="sc-copy" data-copy="#dl-cmd-{$vt_id|wash}-{$vt_i}" aria-label="Copy the install command of {$vt_name|wash} {$r.version|wash}">Copy</button><pre id="dl-cmd-{$vt_id|wash}-{$vt_i}"><code>{$r.command|wash}</code></pre></div></td>
        </tr>
    {/foreach}
    </tbody>
</table></div>
