{* Full view of the Give page (folder node 984, /give; override.ini of the exp siteaccess, [full_give_page]).
   A two-column key page in the model of the Community page (full/community.tpl): a header with pills and jump links;
   on the left the ways to give (donate to the Foundation, sponsor 7x, contribute, partner, buy services, spread the
   word), the two organizations side by side, giving without a GitHub account, giving as a company, and every child of
   this folder; on the right the sponsor pages, quick facts, questions and a safety note. The page's own description
   (with the sponsor tiers) stays available at the bottom, folded.
   Payment addresses and amounts are never invented here: every address below is one the page's own text or the
   organizations' own sites publish, and amounts are left to the live sponsor pages and the folded guide.
   Children: every child of node 984 is listed. The groups below name node ids; a child that is in no group is listed
   under "More ways to give", so a new child always shows up. A link child's address comes from its location
   attribute; without one, the child's own page is linked.
   Styles: stylesheets/download.css (dl-*), stylesheets/stackcompare.css (--sc-* tokens, sc-eyebrow) and
   stylesheets/community.css (cm-*). No styles of its own. 2026-12-01. *}
{def $children=fetch( 'content', 'list', hash( 'parent_node_id', $node.node_id,
                                               'sort_by', $node.sort_array,
                                               'class_filter_type', 'exclude',
                                               'class_filter_array', array( 'infobox' ) ) )
     $groups=array(
        hash( 'key', 'money', 'label', 'Donate and sponsor', 'info', 'One-time gifts, sustaining subscriptions and sponsored development.',
              'ids', array( 986, 987, 988, 989 ) ),
        hash( 'key', 'partner', 'label', 'Partner', 'info', 'For companies that deliver services based on Exponential.',
              'ids', array( 985 ) )
     )
     $grouped_ids=array()
     $more=array()
     $href=''
     $text=''}
{foreach $groups as $group}{set $grouped_ids=$grouped_ids|merge( $group.ids )}{/foreach}
{foreach $children as $child}{if $grouped_ids|contains( $child.node_id )|not}{set $more=$more|append( $child )}{/if}{/foreach}
<article class="dl-page cm-page">
    <header class="dl-head cm-head">
        <p class="sc-eyebrow">Free software is paid for by the people who use it</p>
        <h1 class="dl-title">{$node.data_map.name.content|wash}</h1>
        {if $node.object.data_map.short_description.has_content}
        <div class="dl-lead">{attribute_view_gui attribute=$node.data_map.short_description}</div>
        {/if}
        <ul class="dl-stats">
            <li><b>501(c)(3)</b> the Exponential Foundation</li>
            <li><b>2</b> sponsor pages on GitHub</li>
            <li><b>Monthly</b> or one-time</li>
            <li><b>Time</b> counts too</li>
        </ul>
        <nav class="dl-jump" aria-label="On this page">
            <a href="#ways">Ways to give</a>
            <a href="#two-organizations">Foundation or 7x</a>
            <a href="#other-ways">Without GitHub</a>
            <a href="#companies">For companies</a>
            <a href="#all-links">All give pages</a>
            <a href="#guide">Full guide</a>
        </nav>
    </header>

    <div class="cm-grid">
        <div class="cm-main">

            {* ---------- ways to give ---------- *}
            <section class="dl-section" id="ways" aria-labelledby="gv-ways-title">
                <p class="sc-eyebrow">Pick what suits you</p>
                <h2 class="dl-h2" id="gv-ways-title">Ways to give</h2>
                <p class="dl-sub">No license fees pay for the maintenance of Exponential: security fixes, support for each
                    new PHP version, releases, documentation and servers are paid for by the people and companies who use
                    it. A sustaining monthly sponsorship is the most dependable support; every one-time gift helps too.</p>
                <div class="cm-paths">
                    <section class="cm-path cm-path-owner" id="donate-foundation" aria-labelledby="gv-path-fdn">
                        <p class="dl-kicker">Donate</p>
                        <h3 class="cm-path-title" id="gv-path-fdn">Give to the Exponential Foundation</h3>
                        <p class="cm-path-text">The non-profit, tax-exempt under 501(c)(3), that operates the open source
                            project. It states that donations to it are tax deductible in the United States; confirm with
                            your adviser how that applies to you.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://foundation.exponential.earth">foundation.exponential.earth</a> <span>a sustaining subscription or a one-time donation</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/sponsors/billing-receipts-and-tax.md">Billing, receipts and tax</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://github.com/sponsors/exponentialcms">Sponsor the Foundation</a>
                    </section>
                    <section class="cm-path cm-path-dev" id="sponsor-7x" aria-labelledby="gv-path-7x">
                        <p class="dl-kicker">Sponsor</p>
                        <h3 class="cm-path-title" id="gv-path-7x">Sponsor 7x</h3>
                        <p class="cm-path-text">Fund the people doing the daily maintenance and development now, or sponsor
                            new software built on your behalf: a feature, a contract project, the next release.</p>
                        <ul class="cm-path-links">
                            <li><a href="/give/subscription">Sustaining support subscription</a> <span>become a GameChanger</span></li>
                            <li><a href="https://sponsor.se7enx.com/">sponsor.se7enx.com</a> <span>sponsor development</span></li>
                            <li><a href="/about/project/sponsor">Sponsor Exponential</a> <span>what your sponsorship does</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://github.com/sponsors/se7enxweb">Sponsor 7x on GitHub</a>
                    </section>
                    <section class="cm-path cm-path-contrib" id="contribute" aria-labelledby="gv-path-contrib">
                        <p class="dl-kicker">Contribute</p>
                        <h3 class="cm-path-title" id="gv-path-contrib">Code, documentation or translations</h3>
                        <p class="cm-path-text">Not every gift is money. Report and fix bugs, improve a help page or translate
                            the interface.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/community/contributing/your-first-contribution.md">Your first contribution</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/free-documentation.md">Improve the documentation</a></li>
                            <li><a href="/about/etp">Translate</a> <span>the Exponential Translation Project</span></li>
                            <li><a href="https://projects.exponential.earth">Share an extension</a> <span>Exponential Projects</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://github.com/se7enxweb/exponential">Exponential on GitHub</a>
                    </section>
                    <section class="cm-path cm-path-partner" id="partner" aria-labelledby="gv-path-partner">
                        <p class="dl-kicker">Partner</p>
                        <h3 class="cm-path-title" id="gv-path-partner">Become an Exponential Partner</h3>
                        <p class="cm-path-text">For companies that deliver services based on Exponential: levels, benefits,
                            referrals and a listing, and the project and its community supported in return.</p>
                        <ul class="cm-path-links">
                            <li><a href="/partner">The partner program</a></li>
                            <li><a href="/give/become-an-exponential-partner">Become a partner</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/partner/apply">Apply</a>
                    </section>
                    <section class="cm-path cm-path-new" id="services" aria-labelledby="gv-path-services">
                        <p class="dl-kicker">Buy services</p>
                        <h3 class="cm-path-title" id="gv-path-services">Support, hosting and development</h3>
                        <p class="cm-path-text">Services from 7x fund the work on Exponential while getting your own work
                            done.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://store.se7enx.com">The 7x store</a></li>
                            <li><a href="/support">Support options</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/support">Get support</a>
                    </section>
                    <section class="cm-path cm-path-ask" id="spread-the-word" aria-labelledby="gv-path-word">
                        <p class="dl-kicker">Spread the word</p>
                        <h3 class="cm-path-title" id="gv-path-word">Tell others what you built</h3>
                        <p class="cm-path-text">Show the banner on your site, answer a question in the forums, and share
                            the news.</p>
                        <ul class="cm-path-links">
                            <li><a href="/about/powered-by">Powered by Exponential banner</a></li>
                            <li><a href="/about/social-media">Social media</a></li>
                            <li><a href="https://share.exponential.earth">Share Exponential</a> <span>forums and blogs</span></li>
                            <li><a href="/about/press-kit">Press kit</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/about/community">The community</a>
                    </section>
                </div>
            </section>

            {* ---------- two organizations ---------- *}
            <section class="dl-section cm-migrate" id="two-organizations" aria-labelledby="gv-two-title">
                <p class="sc-eyebrow">Same code, same releases, same community</p>
                <h2 class="dl-h2" id="gv-two-title">The Foundation or 7x</h2>
                <p class="cm-migrate-lead">Two organizations carry Exponential, so there are two sponsor pages. Choose one, or
                    split your amount between them. Neither publishes a budget; ask them if you need one.</p>
                <div class="cm-migrate-cols">
                    <div class="cm-migrate-box cm-migrate-docs">
                        <p class="dl-kicker">The Exponential Foundation <span class="cm-tag cm-tag-free">501(c)(3)</span></p>
                        <h3 class="cm-path-title">The project as an institution</h3>
                        <ul class="cm-path-links">
                            <li><a href="https://github.com/sponsors/exponentialcms">github.com/sponsors/exponentialcms</a></li>
                            <li><a href="https://foundation.exponential.earth">foundation.exponential.earth</a> <span>founded on March 19, 2026</span></li>
                        </ul>
                        <p class="cm-path-text">Funds documentation, tutorials, extensions, the core libraries, the community
                            tooling and the long-term survival of the platform as free software.</p>
                    </div>
                    <div class="cm-migrate-box cm-migrate-paid">
                        <p class="dl-kicker">7x</p>
                        <h3 class="cm-path-title">The people doing the work now</h3>
                        <ul class="cm-path-links">
                            <li><a href="https://github.com/sponsors/se7enxweb">github.com/sponsors/se7enxweb</a></li>
                            <li><a href="https://sponsor.se7enx.com/">sponsor.se7enx.com</a> <span>and <a href="https://donate.se7enx.com/">donate.se7enx.com</a></span></li>
                        </ul>
                        <p class="cm-path-text">Funds the releases, the patches to the Zeta Components and the work behind every
                            new PHP version; tiers include services in return. Sponsoring 7x is not described as a donation.</p>
                    </div>
                </div>
                <p class="dl-note">Tiers and amounts are on the live sponsor pages, which are authoritative. How sponsors are
                    thanked: <a href="https://doc.exponential.earth/exphelp/viewer/help/sponsors/sponsor-recognition.md">How sponsors are recognized</a>
                    and the <a href="/about/project/sponsors">Sponsors</a> page.</p>
            </section>

            {* ---------- without GitHub ---------- *}
            <section class="dl-section" id="other-ways" aria-labelledby="gv-other-title">
                <p class="sc-eyebrow">Other channels</p>
                <h2 class="dl-h2" id="gv-other-title">Without a GitHub account</h2>
                <p class="dl-sub">GitHub Sponsors takes debit and credit cards. If you prefer another way, use the channels
                    the organizations publish themselves.</p>
                <ul class="cm-links">
                    <li><a href="https://foundation.exponential.earth"><b>The Exponential Foundation</b><span>a sustaining subscription or a one-time donation on its own site</span></a></li>
                    <li><a href="https://donate.se7enx.com/"><b>7x: the donation page</b><span>donate.se7enx.com</span></a></li>
                    <li><a href="https://www.paypal.me/7xweb"><b>7x: PayPal</b></a></li>
                    <li><a href="https://account.venmo.com/u/se7enxweb"><b>7x: Venmo</b></a></li>
                    <li><a href="https://cash.app/$7xweb"><b>7x: Cash App</b></a></li>
                </ul>
                <p class="dl-note">Stay safe: only use the addresses on this page or on the organizations' own websites. If a
                    request for money in the name of 7x or the Foundation reaches you another way, check it with them first
                    through <a href="https://se7enx.com/contact">se7enx.com/contact</a> or
                    <a href="https://foundation.exponential.earth">foundation.exponential.earth</a>.</p>
            </section>

            {* ---------- companies ---------- *}
            <section class="dl-section" id="companies" aria-labelledby="gv-co-title">
                <p class="sc-eyebrow">Invoices, tax and listings</p>
                <h2 class="dl-h2" id="gv-co-title">For companies</h2>
                <ul class="cm-links">
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/sponsors/sponsoring-as-a-company.md"><b>Sponsoring as a company</b><span>an organization account, billed by invoice</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/sponsors/billing-receipts-and-tax.md"><b>Billing, receipts and tax</b></a></li>
                    <li><a href="/partner"><b>The partner program</b><span>levels, benefits, referrals and a listing</span></a></li>
                    <li><a href="/about/project/sponsors"><b>Be listed as a sponsor</b></a></li>
                </ul>
            </section>

            {* ---------- every child of this folder ---------- *}
            <section class="dl-section" id="all-links" aria-labelledby="gv-links-title">
                <p class="sc-eyebrow">Everything under Give</p>
                <h2 class="dl-h2" id="gv-links-title">All give pages</h2>
                <p class="dl-sub">{$children|count} pages, grouped by kind.</p>
                {foreach $groups as $group}
                <section class="cm-group" id="links-{$group.key}" aria-labelledby="gv-group-{$group.key}">
                    <h3 class="cm-group-title" id="gv-group-{$group.key}">{$group.label|wash}</h3>
                    <p class="cm-group-info">{$group.info|wash}</p>
                    <ul class="cm-links">
                    {foreach $children as $child}{if $group.ids|contains( $child.node_id )}
                        {if and( is_set( $child.data_map.location ), $child.data_map.location.content|ne( '' ) )}{set $href=$child.data_map.location.content}{else}{set $href=$child.url_alias|ezurl( 'no' )}{/if}
                        {set $text=''}
                        {if and( is_set( $child.data_map.short_description ), $child.data_map.short_description.has_content )}{set $text=$child.data_map.short_description.content.output.output_text|strip_tags|trim|shorten( 110 )}
                        {elseif and( is_set( $child.data_map.description ), $child.data_map.description.has_content )}{set $text=$child.data_map.description.content.output.output_text|strip_tags|trim|shorten( 110 )}{/if}
                        <li><a href="{$href|wash}"><b>{$child.name|wash}</b>{if and( $text|ne( '' ), $text|ne( $child.name ) )}<span>{$text}</span>{/if}</a></li>
                    {/if}{/foreach}
                    </ul>
                </section>
                {/foreach}
                {if $more|count|gt( 0 )}
                <section class="cm-group" id="links-more" aria-labelledby="gv-group-more">
                    <h3 class="cm-group-title" id="gv-group-more">More ways to give</h3>
                    <ul class="cm-links">
                    {foreach $more as $child}
                        {if and( is_set( $child.data_map.location ), $child.data_map.location.content|ne( '' ) )}{set $href=$child.data_map.location.content}{else}{set $href=$child.url_alias|ezurl( 'no' )}{/if}
                        <li><a href="{$href|wash}"><b>{$child.name|wash}</b></a></li>
                    {/foreach}
                    </ul>
                </section>
                {/if}
            </section>

            {* ---------- the page's own description ---------- *}
            {if $node.object.data_map.description.has_content}
            <section class="dl-section" id="guide" aria-labelledby="gv-guide-title">
                <h2 class="dl-h2" id="gv-guide-title">The full guide to giving</h2>
                <details class="cm-guide">
                    <summary>Read it in detail: every way to give, the two organizations, what your support funds, sponsor tiers and recognition</summary>
                    <div class="cm-guide-body">{attribute_view_gui attribute=$node.data_map.description}</div>
                </details>
            </section>
            {/if}
        </div>

        <aside class="cm-side" aria-label="Sponsor pages and quick facts">
            <section class="cm-card" id="key-sites" aria-labelledby="gv-key-title">
                <h2 class="cm-card-title" id="gv-key-title">Sponsor pages</h2>
                <ul class="cm-key">
                    <li><a href="https://github.com/sponsors/exponentialcms"><b>The Foundation on GitHub</b><span>github.com/sponsors/exponentialcms</span></a></li>
                    <li><a href="https://github.com/sponsors/se7enxweb"><b>7x on GitHub</b><span>github.com/sponsors/se7enxweb</span></a></li>
                    <li><a href="https://foundation.exponential.earth"><b>foundation.exponential.earth</b><span>The Foundation's own site</span></a></li>
                    <li><a href="https://sponsor.se7enx.com/"><b>sponsor.se7enx.com</b><span>Sponsor development by 7x</span></a></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="gv-facts-title">
                <h2 class="cm-card-title" id="gv-facts-title">Quick facts</h2>
                <dl class="cm-facts">
                    <div><dt>Foundation</dt><dd>Non-profit, tax-exempt under 501(c)(3)</dd></div>
                    <div><dt>Founded</dt><dd>March 19, 2026</dd></div>
                    <div><dt>Payment on GitHub</dt><dd>Debit and credit cards, or invoice for organizations</dd></div>
                    <div><dt>The results</dt><dd><a href="/about/project/changelog">Changelog</a> and <a href="https://github.com/se7enxweb/exponential/commits/main/">commit history</a></dd></div>
                </dl>
            </section>
            <section class="cm-card" aria-labelledby="gv-q-title">
                <h2 class="cm-card-title" id="gv-q-title">Questions</h2>
                <ul class="cm-mini">
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/sponsors/sponsors-start-here.md">Sponsors: start here</a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/sponsors/sponsor-faq.md">Sponsor FAQ</a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/project/give-and-donate.md">Give and donate</a> <span>what your money pays for</span></li>
                    <li><a href="https://se7enx.com/contact">Contact 7x</a></li>
                </ul>
            </section>
        </aside>
    </div>
</article>
{undef $children $groups $grouped_ids $more $href $text}
