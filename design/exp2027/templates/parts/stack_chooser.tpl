{* Home page: "Coming from another stack to Exponential", a browser-window path chooser.
   Data: extension/exp_ecosystem/settings/stackcompare.ini (shared with full/stack_compare.tpl).
   Tabs are radio inputs (no JavaScript); styles in stylesheets/stackcompare.css. *}
{def $sc_ini   = 'stackcompare.ini'
     $sc_groups = ezini( 'StackCompare', 'Groups', $sc_ini, 'extension/exp_ecosystem/settings', true() )
     $sc_ids    = ezini( 'StackCompare', 'Competitors', $sc_ini, 'extension/exp_ecosystem/settings', true() )
     $sc_page   = ezini( 'StackCompare', 'Page', $sc_ini, 'extension/exp_ecosystem/settings', true() )
     $sc_first  = true()
     $sc_group  = ''
     $sc_dp     = array()}
<section class="sc-section" id="coming-from-another-stack" aria-labelledby="sc-title">
    <div class="container">
        <div class="sc-intro">
            <p class="sc-eyebrow">Switching made simple</p>
            <h2 class="sc-title" id="sc-title">Coming from another stack to <span class="gradient-text">Exponential</span> <a class="home-anchor" href="#coming-from-another-stack" aria-label="Link to this section">#</a></h2>
            <p class="sc-lead">Pick where you are today. Every tile opens the full comparison: what that stack makes hard,
                and why your visitors, editors, developers, system administrators and database administrators will not
                meet it here.</p>
            <ul class="sc-stats">
                <li><b>{$sc_ids|count}</b> stacks compared</li>
                <li><b>6,547</b> extension points</li>
                <li><b>5</b> database engines</li>
                <li><b>PHP 7.4 to 8.6</b></li>
                <li><b>0</b> license fees</li>
            </ul>
        </div>

        <div class="sc-window">
            <div class="sc-chrome">
                <span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>
                <span class="sc-address"><span class="sc-lock" aria-hidden="true"></span>exponential.earth{$sc_page|wash}</span>
            </div>

            {foreach $sc_groups as $gkey => $glabel}
            <input type="radio" name="sc-tab" id="sc-tab-{$gkey|wash}" class="sc-radio"{if $sc_first} checked{/if}>
            {set $sc_first = false()}
            {/foreach}

            <div class="sc-tabs">
                {foreach $sc_groups as $gkey => $glabel}
                <label for="sc-tab-{$gkey|wash}" class="sc-tab sc-tab-{$gkey|wash}">{$glabel|wash}</label>
                {/foreach}
            </div>

            <div class="sc-panels">
                {foreach $sc_groups as $gkey => $glabel}
                <div class="sc-panel sc-panel-{$gkey|wash}">
                    {foreach $sc_ids as $id}
                    {set $sc_group = ezini( concat( 'Competitor_', $id ), 'Group', $sc_ini, 'extension/exp_ecosystem/settings', true() )}
                    {if eq( $sc_group, $gkey )}
                    <div class="sc-tile">
                        <a class="sc-tile-link" href="{$sc_page|wash}#{$id|wash}">
                            <span class="sc-mono sc-mono-{$gkey|wash}" aria-hidden="true">{ezini( concat( 'Competitor_', $id ), 'Mono', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</span>
                            <span class="sc-name">{ezini( concat( 'Competitor_', $id ), 'Name', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</span>
                            <span class="sc-teaser">{ezini( concat( 'Competitor_', $id ), 'Teaser', $sc_ini, 'extension/exp_ecosystem/settings', true() )|wash}</span>
                            <span class="sc-go" aria-hidden="true">Compare &rarr;</span>
                        </a>
                        {* Key documentation for this move, from doc.exponential.earth ([Competitor_*] Docs[]=label|url) *}
                        {if ezini_hasvariable( concat( 'Competitor_', $id ), 'Docs', $sc_ini, 'extension/exp_ecosystem/settings', true() )}
                        <ul class="sc-docs" aria-label="Documentation">
                            {foreach ezini( concat( 'Competitor_', $id ), 'Docs', $sc_ini, 'extension/exp_ecosystem/settings', true() ) as $sc_doc}
                            {set $sc_dp = $sc_doc|explode( '|' )}
                            {if is_set( $sc_dp[1] )}<li><a href="{$sc_dp[1]|wash}">{$sc_dp[0]|wash}</a></li>{/if}
                            {/foreach}
                        </ul>
                        {/if}
                    </div>
                    {/if}
                    {/foreach}
                </div>
                {/foreach}
            </div>

            <div class="sc-footer">
                <span class="sc-footer-note">Every comparison sticks to documented facts. Product names are trademarks of their owners.</span>
                <a class="sc-cta" href="{$sc_page|wash}">Read the full comparison</a>
            </div>
        </div>
    </div>
</section>
{undef $sc_ini $sc_groups $sc_ids $sc_page $sc_first $sc_group $sc_dp}
