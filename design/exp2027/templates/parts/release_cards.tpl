{* Release cards: one card per package, grouped by product family, with the newest release of every line (line
   name, version, "Latest" badge, date, PHP, 7x Synergy, note, GitHub release title, install command with a copy
   button, links to the release notes, GitHub and Packagist). Used by full/platform_download.tpl
   (platform.exponential.earth/download) and full/download.tpl (exponential.earth/download).
     rc          fetch( 'exppackagestats', 'releases' ) (required; nothing is shown when it is not available)
     rc_heading  h2 (default) or h3: the heading level of a family (a card's name is one level below)
     rc_compact  family ids shown as a compact, collapsed table (name, newest release, lines, Packagist) instead of
                 cards, for families with many packages (forks, libraries)
   Styles: stylesheets/release-cards.css (rc-*), .sc-code/.sc-copy of stackcompare.css with javascript/copycode.js.
   2026-12-20. *}
{def $rc_h=cond( and( is_set( $rc_heading ), $rc_heading|eq( 'h3' ) ), 'h3', 'h2' )
     $rc_hc=cond( $rc_h|eq( 'h3' ), 'h4', 'h3' )
     $rc_c=cond( and( is_set( $rc_compact ), is_array( $rc_compact ) ), $rc_compact, array() )}
{if $rc.available}
    {foreach $rc.families as $f}
    <section class="rc-family" id="{$f.id|wash}" aria-labelledby="rc-{$f.id|wash}-title">
        <{$rc_h} class="dl-h2 rc-family-title" id="rc-{$f.id|wash}-title">{$f.name|wash}</{$rc_h}>
        {if $rc_c|contains( $f.id )}
        <details class="rc-compact">
            <summary>{$f.packages|count} packages: newest release, lines and Packagist</summary>
            <div class="table-responsive">
            <table class="table table-sm align-middle rc-matrix">
                <thead><tr><th scope="col">Package</th><th scope="col">Newest release</th><th scope="col">Lines</th><th scope="col">PHP</th></tr></thead>
                <tbody>
                {foreach $f.packages as $p}
                    <tr>
                        <th scope="row"><a href="{$p.packagist_url|wash}">{$p.name|wash}</a></th>
                        <td><a href="{$p.lines.0.release_url|wash}">{$p.lines.0.version|wash}</a></td>
                        <td>{foreach $p.lines as $l}{delimiter}, {/delimiter}{$l.line_name|wash}{/foreach}</td>
                        <td>{if is_set( $p.lines.0.php_range )}{$p.lines.0.php_range|wash}{else}<code>{$p.lines.0.php|wash}</code>{/if}</td>
                    </tr>
                {/foreach}
                </tbody>
            </table>
            </div>
        </details>
        {else}
        <div class="rc-grid">
        {foreach $f.packages as $p}
            <article class="rc-card{if $p.abandoned} rc-card-abandoned{/if}" aria-labelledby="rc-{$p.name|explode( '/' )|implode( '-' )|wash}">
                <header class="rc-card-head">
                    <{$rc_hc} class="rc-name" id="rc-{$p.name|explode( '/' )|implode( '-' )|wash}">{$p.display|wash}</{$rc_hc}>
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
                            {if $l.php}<span>PHP {if is_set( $l.php_range )}{$l.php_range|wash}{else}<code>{$l.php|wash}</code>{/if}</span>{/if}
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
        {/if}
    </section>
    {/foreach}
{/if}
{undef $rc_h $rc_hc $rc_c}
