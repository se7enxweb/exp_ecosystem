{* Full view of the About page (folder node 792, /about; override.ini of the exp siteaccess, [full_about_page]).
   A two-column key page in the model of the Community page (full/community.tpl): a header with pills and jump links;
   on the left what Exponential is (the software, the Foundation, the project, the community, 7x, licenses), the product
   family, history and roadmap, the project's websites and every child of this folder grouped by kind; on the right
   the key sites, quick facts, contact and how to keep the project going. The page's own description (with the
   screenshot tour) stays available at the bottom, folded.
   Children: every child of node 792 is listed. The groups below name node ids; a child that is in no group is listed
   under "More about Exponential", so a new child always shows up. A link child's address comes from its location
   attribute; without one, the child's own page is linked.
   Styles: stylesheets/download.css (dl-*), stylesheets/stackcompare.css (--sc-* tokens, sc-eyebrow) and
   stylesheets/community.css (cm-*). No styles of its own. 2026-12-01. *}
{def $children=fetch( 'content', 'list', hash( 'parent_node_id', $node.node_id,
                                               'sort_by', $node.sort_array,
                                               'class_filter_type', 'exclude',
                                               'class_filter_array', array( 'infobox' ) ) )
     $groups=array(
        hash( 'key', 'project', 'label', 'Exponential and the project', 'info', 'The software, the Foundation, the project, its distributions and its plans.',
              'ids', array( 5126, 854, 4258, 793, 848, 909, 844, 4169, 5111 ) ),
        hash( 'key', 'community', 'label', 'Community and portals', 'info', 'Where users meet, translate, write and follow the news.',
              'ids', array( 795, 847, 920, 4180, 856, 843, 908 ) ),
        hash( 'key', 'use', 'label', 'Try and use', 'info', 'The demo, the answers, the packages and the state of the services.',
              'ids', array( 845, 841, 913, 914, 919 ) ),
        hash( 'key', 'press', 'label', 'Press and news', 'info', 'What others write about Exponential, and material for writers.',
              'ids', array( 869, 4172 ) ),
        hash( 'key', 'legal', 'label', 'Licenses and policies', 'info', 'Your freedoms, the license, the copyright and the policies of this site.',
              'ids', array( 911, 917, 916, 915, 4173, 4174 ) ),
        hash( 'key', 'site', 'label', 'This site', 'info', 'Contact, search and the maps of this site.',
              'ids', array( 794, 842, 839, 838 ) )
     )
     $grouped_ids=array()
     $more=array()
     $href=''
     $text=''}
{foreach $groups as $group}{set $grouped_ids=$grouped_ids|merge( $group.ids )}{/foreach}
{foreach $children as $child}{if $grouped_ids|contains( $child.node_id )|not}{set $more=$more|append( $child )}{/if}{/foreach}
<article class="dl-page cm-page">
    <header class="dl-head cm-head">
        <p class="sc-eyebrow">Free software, built in the open</p>
        <h1 class="dl-title">{$node.data_map.name.content|wash}</h1>
        {if $node.object.data_map.short_description.has_content}
        <div class="dl-lead">{attribute_view_gui attribute=$node.data_map.short_description}</div>
        {/if}
        <ul class="dl-stats">
            <li><b>GPL v2</b> or later, free software</li>
            <li><b>6.0.15</b> the current line</li>
            <li><b>5</b> products in the family</li>
            <li><b>Since 1999</b> one code base</li>
            <li><b>{$children|count}</b> pages about the project</li>
        </ul>
        <nav class="dl-jump" aria-label="On this page">
            <a href="#what">What it is</a>
            <a href="#family">The family</a>
            <a href="#history">History and roadmap</a>
            <a href="#sites">The websites</a>
            <a href="#apps">Apps and packages</a>
            <a href="#all-links">All about pages</a>
            <a href="#guide">Full guide</a>
        </nav>
    </header>

    <div class="cm-grid">
        <div class="cm-main">

            {* ---------- what Exponential is ---------- *}
            <section class="dl-section" id="what" aria-labelledby="ab-what-title">
                <p class="sc-eyebrow">Who and what stands behind it</p>
                <h2 class="dl-h2" id="ab-what-title">What Exponential is</h2>
                <p class="dl-sub">An open source content management system and web development framework written in PHP,
                    maintained by the Exponential project and its maintainers, operated by the Exponential Foundation
                    with support from 7x, and built with everyone who uses it.</p>
                <div class="cm-paths">
                    <section class="cm-path cm-path-new" aria-labelledby="ab-what-cms">
                        <p class="dl-kicker">The software</p>
                        <h3 class="cm-path-title" id="ab-what-cms">A CMS and a framework</h3>
                        <p class="cm-path-text">One installation gives you the website, an editor portal and the
                            administration. Try it in the demo, nothing to install.</p>
                        <ul class="cm-path-links">
                            <li><a href="/about/about-exponential">About Exponential</a></li>
                            <li><a href="/about/about-exponential/screenshots">Screenshot gallery</a> <span>light and dark</span></li>
                            <li><a href="https://demo.exponential.earth/">The public demo</a> <span>rebuilt daily</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/download">Download Exponential</a>
                    </section>
                    <section class="cm-path cm-path-owner" aria-labelledby="ab-what-fdn">
                        <p class="dl-kicker">The Foundation</p>
                        <h3 class="cm-path-title" id="ab-what-fdn">The Exponential Foundation</h3>
                        <p class="cm-path-text">The non-profit that operates the project for its users and community, and
                            the steward of the software's rights, license and history.</p>
                        <ul class="cm-path-links">
                            <li><a href="/about/about-exponential-foundation">About the Foundation</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/who-is-the-exponential-foundation.md">Who is the Exponential Foundation?</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://foundation.exponential.earth/">foundation.exponential.earth</a>
                    </section>
                    <section class="cm-path cm-path-dev" aria-labelledby="ab-what-project">
                        <p class="dl-kicker">The project</p>
                        <h3 class="cm-path-title" id="ab-what-project">Goals, releases and code</h3>
                        <p class="cm-path-text">Who runs the project, the releases, the repositories, how to contribute and
                            what comes next.</p>
                        <ul class="cm-path-links">
                            <li><a href="/about/about-this-project">About this site</a></li>
                            <li><a href="/about/projects">Projects we support</a></li>
                            <li><a href="https://github.com/se7enxweb/exponential">Exponential on GitHub</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/about/project">The project</a>
                    </section>
                    <section class="cm-path cm-path-contrib" aria-labelledby="ab-what-community">
                        <p class="dl-kicker">The community</p>
                        <h3 class="cm-path-title" id="ab-what-community">Everyone who uses it</h3>
                        <p class="cm-path-text">Members use, contribute to, promote and develop with Exponential. You belong
                            as soon as you do one of the four.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://share.exponential.earth/forums">The forums</a> <span>Share Exponential</span></li>
                            <li><a href="https://t.me/exponentialcms">Telegram</a> <span>the official support channel</span></li>
                            <li><a href="/about/etp">Translate</a> <span>the Exponential Translation Project</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/about/community">The community</a>
                    </section>
                    <section class="cm-path cm-path-partner" aria-labelledby="ab-what-7x">
                        <p class="dl-kicker">7x</p>
                        <h3 class="cm-path-title" id="ab-what-7x">A company that contributes to and sponsors the project</h3>
                        <p class="cm-path-text">One of the maintainers: develops code, reviews and merges contributions, and supports customers
                            with hosting, development and support. Known as Brookins Consulting before 2022.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/who-is-7x.md">Who is 7x?</a></li>
                            <li><a href="/support">Support</a> <span>paid help from 7x</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://se7enx.com/">se7enx.com</a>
                    </section>
                    <section class="cm-path cm-path-ask" aria-labelledby="ab-what-free">
                        <p class="dl-kicker">Your freedoms</p>
                        <h3 class="cm-path-title" id="ab-what-free">Free and open source</h3>
                        <p class="cm-path-text">The GNU GPL, version 2 or later. The copyright is held by the Exponential
                            Foundation, together with 7x for the code 7x wrote.</p>
                        <ul class="cm-path-links">
                            <li><a href="/about/free-software">Free software</a></li>
                            <li><a href="/about/open-source">Open source</a></li>
                            <li><a href="/about/copyright">Copyright</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/about/license">The license</a>
                    </section>
                </div>
            </section>

            {* ---------- product family ---------- *}
            <section class="dl-section" id="family" aria-labelledby="ab-family-title">
                <p class="sc-eyebrow">One family, one choice for every site</p>
                <h2 class="dl-h2" id="ab-family-title">The product family</h2>
                <p class="dl-sub">All of them are free, open source software, install with Composer 2 and are maintained by
                    7x. <a href="https://doc.exponential.earth/choose">Choosing a product</a> helps you pick one.</p>
                <ul class="cm-links">
                    <li><a href="https://github.com/se7enxweb/exponential"><b>Exponential 6</b><span>The CMS that runs this site: kernel, administration, editor portal and website</span></a></li>
                    <li><a href="https://github.com/se7enxweb/exponential-platform-legacy"><b>Exponential Platform Legacy</b><span>Symfony with the full legacy kernel inside one application</span></a></li>
                    <li><a href="https://github.com/se7enxweb/exponential-platform-nexus"><b>Exponential Platform Nexus</b><span>The media site with Exponential Platform Layouts 2 and SQLite</span></a></li>
                    <li><a href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton"><b>Exponential Platform DXP</b><span>The new-stack digital experience platform, as a project skeleton</span></a></li>
                    <li><a href="https://github.com/se7enxweb/exponentialbasic"><b>Exponential Basic</b><span>The classic 2.x CMS, modernized for PHP 8</span></a></li>
                    <li><a href="https://github.com/se7enxweb/exponential-velocity"><b>Exponential Velocity</b><span>The application server: HTTP and HTTPS without a separate web server</span></a></li>
                    <li><a href="https://github.com/se7enxweb/explayouts"><b>Exponential Layouts</b><span>The page layout editor</span></a></li>
                    <li><a href="/about/distros"><b>Distributions</b><span>Each one compared</span></a></li>
                </ul>
            </section>

            {* ---------- history and roadmap ---------- *}
            <section class="dl-section" id="history" aria-labelledby="ab-history-title">
                <p class="sc-eyebrow">Where it comes from, where it goes</p>
                <h2 class="dl-h2" id="ab-history-title">History and roadmap</h2>
                <div class="cm-demos">
                    <section class="cm-demo cm-demo-v6" aria-labelledby="ab-hist">
                        <p class="dl-kicker">History</p>
                        <h3 class="cm-path-title" id="ab-hist">From 1999 to 6.0.15</h3>
                        <ul class="cm-demo-list">
                            <li><b>1999</b><small>eZ Systems wrote eZ publish; the kernel Exponential continues dates from the 3.x line.</small></li>
                            <li><b>2002 to 2014</b><small>The 3.x, 4.x and 5.x legacy lines, all on the same kernel.</small></li>
                            <li><b>2023 and 2024</b><small>7x forked the maintained legacy kernel; 6.0.0 ran stable on PHP 8, with SQLite.</small></li>
                            <li><b>August 2025</b><small>Renamed Exponential; 6.0.10 was the first release under the new name.</small></li>
                            <li><b>Today</b><small>6.0.15, the current line, PHP 8.6 compatible out of the box (8.0 to 8.6).</small></li>
                        </ul>
                        <p class="dl-note"><a href="https://doc.exponential.earth/exphelp/viewer/HISTORY.md">History of Exponential (1999 to 2026)</a></p>
                    </section>
                    <section class="cm-demo cm-demo-platform" aria-labelledby="ab-road">
                        <p class="dl-kicker">Roadmap</p>
                        <h3 class="cm-path-title" id="ab-road">What comes next</h3>
                        <ul class="cm-demo-list">
                            <li><a href="https://share.exponential.earth/roadmap"><b>The roadmap</b><span>on Share Exponential</span></a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/project/roadmap.md"><b>How the roadmap works</b><span>and how to shape it</span></a></li>
                            <li><a href="/roadmap"><b>Roadmap on this site</b></a></li>
                            <li><a href="/about/project/changelog"><b>Changelog</b><span>what changed, in order</span></a></li>
                        </ul>
                    </section>
                </div>
                <p class="dl-note">About the name: at the request of Ibexa, the project took the name Exponential on August
                    11, 2025. It is not associated with eZ Systems, the original developer of eZ Publish, or with Ibexa,
                    and credits eZ Systems as its original developer, as the license requires.</p>
            </section>

            {* ---------- websites ---------- *}
            <section class="dl-section" id="sites" aria-labelledby="ab-sites-title">
                <p class="sc-eyebrow">Where to find what</p>
                <h2 class="dl-h2" id="ab-sites-title">The project's websites</h2>
                <ul class="cm-links">
                    <li><a href="https://doc.exponential.earth/"><b>doc.exponential.earth</b><span>The documentation and the help center</span></a></li>
                    <li><a href="https://demo.exponential.earth/"><b>demo.exponential.earth</b><span>The public demo of 6.0.15</span></a></li>
                    <li><a href="https://share.exponential.earth/"><b>share.exponential.earth</b><span>Forums, blogs, articles and the roadmap</span></a></li>
                    <li><a href="https://projects.exponential.earth/"><b>projects.exponential.earth</b><span>Extensions, designs and community projects</span></a></li>
                    <li><a href="https://packages.exponential.earth/"><b>packages.exponential.earth</b><span>The packages the setup wizard installs</span></a></li>
                    <li><a href="https://ezpedia.exponential.earth/"><b>ezpedia.exponential.earth</b><span>The community wiki</span></a></li>
                    <li><a href="https://support.exponential.earth/"><b>support.exponential.earth</b><span>The official support network</span></a></li>
                    <li><a href="https://platform.exponential.earth/"><b>platform.exponential.earth</b><span>The Platform distributions</span></a></li>
                    <li><a href="https://basic.exponential.earth/"><b>basic.exponential.earth</b><span>Exponential Basic</span></a></li>
                    <li><a href="https://status.exponential.earth/"><b>status.exponential.earth</b><span>Whether the services are up</span></a></li>
                </ul>
                <p class="dl-note">The full list is in <a href="https://doc.exponential.earth/exphelp/viewer/COMMUNITY.md">Exponential Community</a>.</p>
            </section>

            {* ---------- the App Store and the package registry (parts/appstore_card.tpl) ---------- *}
            {include uri='design:parts/appstore_card.tpl' compact=true()}

            {* ---------- every child of this folder ---------- *}
            <section class="dl-section" id="all-links" aria-labelledby="ab-links-title">
                <p class="sc-eyebrow">Everything under About</p>
                <h2 class="dl-h2" id="ab-links-title">All about pages</h2>
                <p class="dl-sub">{$children|count} pages about Exponential, the project and this site, grouped by kind.</p>
                {foreach $groups as $group}
                <section class="cm-group" id="links-{$group.key}" aria-labelledby="ab-group-{$group.key}">
                    <h3 class="cm-group-title" id="ab-group-{$group.key}">{$group.label|wash}</h3>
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
                <section class="cm-group" id="links-more" aria-labelledby="ab-group-more">
                    <h3 class="cm-group-title" id="ab-group-more">More about Exponential</h3>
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
            <section class="dl-section" id="guide" aria-labelledby="ab-guide-title">
                <h2 class="dl-h2" id="ab-guide-title">The full guide, with the screenshot tour</h2>
                <details class="cm-guide">
                    <summary>Read it in detail: who maintains Exponential, its history, the family, the websites, how to take part and 6.0.15 in screenshots</summary>
                    <div class="cm-guide-body">{attribute_view_gui attribute=$node.data_map.description}</div>
                </details>
            </section>
            {/if}
        </div>

        <aside class="cm-side" aria-label="Key sites and quick facts">
            <section class="cm-card" id="key-sites" aria-labelledby="ab-key-title">
                <h2 class="cm-card-title" id="ab-key-title">Key sites</h2>
                <ul class="cm-key">
                    <li><a href="https://doc.exponential.earth"><b>doc.exponential.earth</b><span>Every manual, in English and German</span></a></li>
                    <li><a href="https://demo.exponential.earth/"><b>demo.exponential.earth</b><span>The Exponential 6 demo</span></a></li>
                    <li><a href="https://share.exponential.earth"><b>share.exponential.earth</b><span>Forums, articles, blogs and the roadmap</span></a></li>
                    <li><a href="https://foundation.exponential.earth"><b>foundation.exponential.earth</b><span>The non-profit that operates the project</span></a></li>
                    <li><a href="https://github.com/se7enxweb/exponential"><b>GitHub</b><span>The code, issues and pull requests</span></a></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="ab-facts-title">
                <h2 class="cm-card-title" id="ab-facts-title">Quick facts</h2>
                <dl class="cm-facts">
                    <div><dt>License</dt><dd>GNU GPL v2 or later</dd></div>
                    <div><dt>Maintained by</dt><dd><a href="/about/project">the Exponential project</a></dd></div>
                    <div><dt>Operated by</dt><dd><a href="https://foundation.exponential.earth">Exponential Foundation</a></dd></div>
                    <div><dt>PHP</dt><dd>8.0 to 8.6, PHP 8.6 out of the box (7.4 usable)</dd></div>
                    <div><dt>Database</dt><dd>SQLite by default, no server needed</dd></div>
                </dl>
            </section>
            <section class="cm-card" aria-labelledby="ab-contact-title">
                <h2 class="cm-card-title" id="ab-contact-title">Contact and news</h2>
                <ul class="cm-mini">
                    <li><a href="/about/contact-us">Contact us</a></li>
                    <li><a href="/about/press-kit">Press kit</a> <span>names, logos and facts</span></li>
                    <li><a href="/about/social-media">Social media</a></li>
                    <li><a href="/about/rss-feeds">RSS feeds</a></li>
                    <li><a href="https://status.exponential.earth/">Service status</a></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="ab-keep-title">
                <h2 class="cm-card-title" id="ab-keep-title">Keep the project going</h2>
                <ul class="cm-mini">
                    <li><a href="/give">Give support</a> <span>every way to give</span></li>
                    <li><a href="/partner">Become a partner</a></li>
                    <li><a href="/about/project/sponsor">Sponsor Exponential</a></li>
                    <li><a href="/about/powered-by">Powered by banner</a> <span>spread the word</span></li>
                </ul>
            </section>
        </aside>
    </div>
</article>
{undef $children $groups $grouped_ids $more $href $text}
