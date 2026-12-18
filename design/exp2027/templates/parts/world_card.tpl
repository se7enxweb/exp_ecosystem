{* Home page, after "Read the Tech Deck": Exponential World, the network of Exponential sites (the project home, the
   documentation, Share, eZpedia and the regional portals for the Americas, Africa, Europe and Asia). The full story is
   the documentation page EXPONENTIAL_WORLD.md; the sites come from the exp_world extension's expworld.ini, the one list
   the regional portals and the footers read too. Styles: stylesheets/stackcompare.css (.sc-world*). *}
<section class="sc-docsec sc-world" id="exponential-world" aria-labelledby="sc-world-title">
    <div class="container">
        <p class="sc-eyebrow">The Exponential network &middot; 8 sites</p>
        <h2 class="sc-demo-title" id="sc-world-title">Explore <span class="gradient-text">Exponential World</span> <a class="home-anchor" href="#exponential-world" aria-label="Link to this section">#</a></h2>
        <p class="sc-lead">One open-source platform, one community, sites around the world. The project home, the
            documentation, Share and eZpedia serve everyone; the regional portals introduce Exponential to the Americas,
            Africa, Europe and Asia.</p>

        <div class="sc-deck-grid sc-world-grid">
            {def $world_host = ezsys( 'hostname' )|downcase
                 $world_here = false()}
            <ul class="sc-world-sites">
            {foreach ezini( 'ExponentialWorld', 'SiteList', 'expworld.ini' ) as $world_id}
                {set $world_here = ezini( concat( 'Site_', $world_id ), 'Hosts', 'expworld.ini' )|contains( $world_host )}
                <li><a href="{ezini( concat( 'Site_', $world_id ), 'Url', 'expworld.ini' )|wash}"{if $world_here} aria-current="page"{/if}><b>{ezini( concat( 'Site_', $world_id ), 'Name', 'expworld.ini' )|wash}</b> <span>{ezini( concat( 'Site_', $world_id ), 'Purpose', 'expworld.ini' )|wash}{if $world_here} You are here.{/if}</span></a></li>
            {/foreach}
            </ul>
            {undef $world_host $world_here}
            <div class="sc-deck-text">
                <ul class="sc-stats sc-deck-stats">
                    <li><b>8</b> sites</li>
                    <li><b>4</b> regional portals</li>
                    <li><b>EN + DE</b> documentation</li>
                    <li><b>1</b> community wiki</li>
                </ul>
                <p>Every regional portal shows the whole network as cards and links back to every other site in its
                    footer, so a visitor from any region finds the project home, the documentation and the community.</p>
                <p class="sc-docsec-cta sc-deck-cta">
                    <a class="sc-demo-btn" href="https://doc.exponential.earth/exphelp/viewer/EXPONENTIAL_WORLD.md">Explore the network</a>
                    <a class="sc-docsec-alt" href="https://share.exponential.earth/">Join the community</a>
                </p>
            </div>
        </div>
    </div>
</section>
