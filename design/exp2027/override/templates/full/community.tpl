{* Full view of the Community page (folder node 795, /about/community; override.ini of the exp siteaccess,
   [full_community_page]). A two-column key page laid out like the Download Statistics page and the home page:
   a header with pills and jump links; on the left the paths by background (new, developer, agency or partner, site
   owner, contributor or translator), the block for people coming from eZ Publish or eZ Platform, the demos of
   Exponential 6 and of the Platform line, and every child of this folder grouped by kind; on the right the key
   sites, quick facts, chat, code and support. The page's own description (the long community guide) stays
   available at the bottom, folded.
   Children: every link child of node 795 is listed. The groups below name node ids; a child that is in no group is
   listed under "More from the community", so a new child always shows up. A link child's address comes from its
   location attribute; without one, the child's own page is linked.
   Styles: stylesheets/download.css (dl-*), stylesheets/stackcompare.css (--sc-* tokens, sc-eyebrow) and
   stylesheets/community.css (cm-*). 2026-12-01. *}
{def $children=fetch( 'content', 'list', hash( 'parent_node_id', $node.node_id,
                                               'sort_by', $node.sort_array,
                                               'class_filter_type', 'exclude',
                                               'class_filter_array', array( 'infobox' ) ) )
     $groups=array(
        hash( 'key', 'portals', 'label', 'Portals and documentation', 'info', 'Forums, projects, the manuals of every era and the wiki.',
              'ids', array( 798, 829, 800, 807, 808, 797, 799, 814, 809 ) ),
        hash( 'key', 'chat', 'label', 'Chat', 'info', 'Real-time help from other users and the maintainers. Free to join.',
              'ids', array( 802, 833, 834 ) ),
        hash( 'key', 'products', 'label', 'Product sites and the demo', 'info', 'The demo and the sites of the other products of the family.',
              'ids', array( 803, 831, 825 ) ),
        hash( 'key', 'code', 'label', 'Code and extensions', 'info', 'Repositories of 7x, of the mirror project and of the community.',
              'ids', array( 804, 806, 805, 823, 837, 801 ) ),
        hash( 'key', 'learn', 'label', 'Blogs and answers', 'info', 'Where people who know the software write about it, and years of questions answered.',
              'ids', array( 810, 832, 824, 811, 812, 813, 819, 830 ) ),
        hash( 'key', 'news', 'label', 'News and social', 'info', 'Follow 7x and Exponential, and join the groups.',
              'ids', array( 815, 816, 817, 818, 836, 835, 820, 822, 828 ) ),
        hash( 'key', 'history', 'label', 'Listings and talks', 'info', 'The FSF directory entry and talks from the eZ Publish years.',
              'ids', array( 821, 826, 827 ) )
     )
     $grouped_ids=array()
     $more=array()
     $href=''
     $text=''}
{foreach $groups as $group}{set $grouped_ids=$grouped_ids|merge( $group.ids )}{/foreach}
{foreach $children as $child}{if $grouped_ids|contains( $child.node_id )|not}{set $more=$more|append( $child )}{/if}{/foreach}
<article class="dl-page cm-page">
    <header class="dl-head cm-head">
        <p class="sc-eyebrow">Built in the open, with everyone who uses it</p>
        <h1 class="dl-title">{$node.data_map.name.content|wash}</h1>
        {if $node.object.data_map.short_description.has_content}
        <div class="dl-lead">{attribute_view_gui attribute=$node.data_map.short_description}</div>
        {/if}
        <ul class="dl-stats">
            <li><b>Free</b> to join, ask and contribute</li>
            <li><b>GPL</b> free software</li>
            <li><b>{$children|count}</b> community links on this page</li>
            <li><b>9</b> public demos</li>
            <li><b>3</b> chat channels</li>
        </ul>
        <nav class="dl-jump" aria-label="On this page">
            <a href="#start">Start here</a>
            <a href="#coming-from-ez">Coming from eZ Publish</a>
            <a href="#demos">Demos</a>
            <a href="#all-links">All community links</a>
            <a href="#key-sites">Key sites</a>
            <a href="#guide">Full guide</a>
        </nav>
    </header>

    <div class="cm-grid">
        <div class="cm-main">

            {* ---------- paths by background ---------- *}
            <section class="dl-section" id="start" aria-labelledby="cm-start-title">
                <p class="sc-eyebrow">Your story, your first step</p>
                <h2 class="dl-h2" id="cm-start-title">Start from where you are</h2>
                <p class="dl-sub">Pick the card that sounds like you. Each one names the first thing to do and the pages
                    that help most. Everything here is free unless it says paid.</p>
                <div class="cm-paths">
                    <section class="cm-path cm-path-new" id="new-to-exponential" aria-labelledby="cm-path-new">
                        <p class="dl-kicker">New to Exponential</p>
                        <h3 class="cm-path-title" id="cm-path-new">See it, then install it</h3>
                        <p class="cm-path-text">A content management system and framework in PHP, free software under the GPL.
                            Try a demo first: nothing to install, sign in and change anything.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://demo.exponential.earth/">Open the demo</a> <span>rebuilt daily</span></li>
                            <li><a href="https://doc.exponential.earth/choose">Choose your product</a> <span>6, Platform or Basic</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/community/community-start-here.md">Community: start here</a></li>
                            <li><a href="https://share.exponential.earth">Ask in the forums</a> <span>no question is too small</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/download">Download Exponential</a>
                    </section>
                    <section class="cm-path cm-path-dev" id="developer" aria-labelledby="cm-path-dev">
                        <p class="dl-kicker">Developer</p>
                        <h3 class="cm-path-title" id="cm-path-dev">Read the code, run it locally</h3>
                        <p class="cm-path-text">PHP 8.0 to 8.6 (8.6 out of the box), Composer, SQLite or a database server, and a console for every
                            task. The installation book and the PHP developer path take you from clone to first extension.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/README.md">Installation book</a> <span>requirements to upgrade</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/php-developers/php-developers-start-here.md">PHP developers: start here</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/develop-with-git.md">Develop with Git</a></li>
                            <li><a href="https://github.com/se7enxweb/exponential/discussions">GitHub Discussions</a> <span>ideas and show and tell</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://github.com/se7enxweb/exponential">Exponential on GitHub</a>
                    </section>
                    <section class="cm-path cm-path-partner" id="agency-or-partner" aria-labelledby="cm-path-partner">
                        <p class="dl-kicker">Agency or partner</p>
                        <h3 class="cm-path-title" id="cm-path-partner">Build client sites with us</h3>
                        <p class="cm-path-text">Partners get listed, earn points for community work and reach the Exponential Foundation directly for
                            escalations. Share an extension and every user of the software can find it.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/partners/partners-start-here.md">Partners: start here</a></li>
                            <li><a href="https://projects.exponential.earth">Publish your extension</a> <span>Exponential Projects</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/contribute-extensions-back.md">Contribute extensions back</a></li>
                            <li><a href="https://foundation.exponential.earth">The Exponential Foundation</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/partner">Become a partner</a>
                    </section>
                    <section class="cm-path cm-path-owner" id="site-owner" aria-labelledby="cm-path-owner">
                        <p class="dl-kicker">Site owner</p>
                        <h3 class="cm-path-title" id="cm-path-owner">Keep your site running well</h3>
                        <p class="cm-path-text">Stay on a supported release, know who to ask and plan the next step. Community
                            help is free; 7x offers paid support, upgrades and migrations.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/adopters/adopters-start-here.md">Adopters: start here</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/when-something-goes-wrong.md">When something goes wrong</a></li>
                            <li><a href="https://support.exponential.earth">Support Exponential</a> <span>support site</span></li>
                            <li><a href="https://status.exponential.earth/">Service status</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/support">Get support</a>
                    </section>
                    <section class="cm-path cm-path-contrib" id="contributor" aria-labelledby="cm-path-contrib">
                        <p class="dl-kicker">Contributor or translator</p>
                        <h3 class="cm-path-title" id="cm-path-contrib">Make it better for everyone</h3>
                        <p class="cm-path-text">File a bug, review a pull request, write a help page or translate the interface:
                            156 interface catalogs ship in the core, and every one can use another pair of eyes.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/community/contributing/your-first-contribution.md">Your first contribution</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/community/contributing/contributing-translations.md">Contributing translations</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/community/contributing/filing-a-bug.md">Filing a bug</a> <span>or <a href="https://github.com/se7enxweb/exponential/issues">open issues</a></span></li>
                            <li><a href="https://github.com/se7enxweb/exponential/pulls">Pull requests</a> <span>review and send</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://doc.exponential.earth/exphelp/viewer/help/community/contributing/README.md">Ways to contribute</a>
                    </section>
                    <section class="cm-path cm-path-ask" id="not-sure" aria-labelledby="cm-path-ask">
                        <p class="dl-kicker">Not sure yet</p>
                        <h3 class="cm-path-title" id="cm-path-ask">Just ask</h3>
                        <p class="cm-path-text">Tell people what you want to build and they will point you to the right
                            product, extension or page. Everyone started with a first question.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://t.me/exponentialcms">Telegram</a> <span>the official support channel</span></li>
                            <li><a href="https://discord.gg/zXzGMgfzej">Discord</a> <span>community server</span></li>
                            <li><a href="https://github.com/se7enxweb/exponential/discussions">GitHub Discussions</a> <span>for longer questions</span></li>
                            <li><a href="/faq">FAQ</a> <span>the common questions, answered</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://share.exponential.earth">Ask in the forums</a>
                    </section>
                </div>
            </section>

            {* ---------- coming from eZ Publish / eZ Platform ---------- *}
            <section class="dl-section cm-migrate" id="coming-from-ez" aria-labelledby="cm-ez-title">
                <p class="sc-eyebrow">Same code base, carried forward</p>
                <h2 class="dl-h2" id="cm-ez-title">Coming from eZ Publish or eZ Platform</h2>
                <p class="cm-migrate-lead">Exponential continues the code base of eZ Publish: sites built on 3.x, 4.x and 5.x
                    move to Exponential 6, and eZ Platform or Ibexa sites move to Exponential Platform Nexus or to the
                    Exponential 6 kernel. Do it yourself with the documentation, or let 7x do it.</p>
                <div class="cm-migrate-cols">
                    <div class="cm-migrate-box cm-migrate-paid">
                        <p class="dl-kicker">Migrations by 7x <span class="cm-tag">Paid</span></p>
                        <h3 class="cm-path-title">Let the team that develops Exponential move your site</h3>
                        <ul class="cm-path-links">
                            <li><a href="https://store.se7enx.com/services/established-services/exponential-cms-upgrades">Upgrade eZ Publish to Exponential 6</a> <span>eZ Publish 3, 4 or 5, in blocks of 50 hours</span></li>
                            <li><a href="https://store.se7enx.com/services/agentic/ai-assisted-site-migration-and-upgrade">AI-assisted site migration and upgrade</a> <span>to 6.0.15, every page checked before and after</span></li>
                            <li><a href="https://se7enx.com/about/data-migration">Data migration</a> <span>spreadsheets, old sites, other data</span></li>
                            <li><a href="https://store.se7enx.com/services/upgrades">All upgrade services</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://store.se7enx.com/services/established-services/exponential-cms-upgrades">Order a migration</a>
                    </div>
                    <div class="cm-migrate-box cm-migrate-docs">
                        <p class="dl-kicker">Developer migration path <span class="cm-tag cm-tag-free">Free</span></p>
                        <h3 class="cm-path-title">Do it yourself, chapter by chapter</h3>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/adopters/migrating/README.md">Migrating to Exponential</a> <span>which path is yours</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/14-migrating-from-4x.md">Migrating from 4.x</a> <span>installation book, chapter 14</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/15-migrating-from-5x-legacy.md">Migrating from 5.x legacy</a> <span>chapter 15</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/16-migrating-from-ez-platform-and-ibexa.md">Migrating from eZ Platform and Ibexa</a> <span>chapter 16</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/17-migration-reference.md">Migration reference</a> <span>chapter 17</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/adopters/migrating/from-an-older-exponential-release.md">From an older release</a> <span>for site owners</span></li>
                        </ul>
                        <a class="dl-btn cm-cta" href="https://doc.exponential.earth/exphelp/viewer/help/adopters/migrating/from-ez-platform-or-ibexa.md">From eZ Platform or Ibexa</a>
                    </div>
                </div>
            </section>

            {* ---------- demos ---------- *}
            <section class="dl-section" id="demos" aria-labelledby="cm-demo-title">
                <p class="sc-eyebrow">Try it now, nothing to install</p>
                <h2 class="dl-h2" id="cm-demo-title">Try the demos</h2>
                <p class="dl-sub">Public demonstration sites, reset on a schedule. Sign in, edit and publish freely; every change
                    is gone after the next rebuild. Do not enter real personal data on a demo.</p>
                <div class="sc-demo-login" role="group" aria-label="Demo sign-in">
                    <span class="sc-demo-login-label">Every demo: sign in with</span>
                    <span class="sc-demo-cred">Username <code>admin</code></span>
                    <span class="sc-demo-cred">Password <code>publish</code></span>
                    <span class="sc-demo-login-label">(Latest build of main: password <code>publishing</code>)</span>
                </div>
                <div class="cm-demos">
                    <section class="cm-demo cm-demo-v6" aria-labelledby="cm-demo-v6">
                        <p class="dl-kicker">Exponential 6</p>
                        <h3 class="cm-path-title" id="cm-demo-v6">The CMS, 6.0.15</h3>
                        <ul class="cm-demo-list">
                            <li><a href="https://demo.exponential.earth/"><b>Exponential demo</b><span>demo.exponential.earth</span></a>
                                <small><a href="https://edit.demo.exponential.earth/">administration</a> &middot; <a href="https://demo.exponential.earth/editor/user/login">editor portal</a></small></li>
                            <li><a href="https://latest.demo.exponential.earth/"><b>Latest build of main</b><span>latest.demo.exponential.earth</span></a>
                                <small><a href="https://latest.demo.exponential.earth/admin">administration</a> &middot; <code>admin</code> / <code>publishing</code></small></li>
                            <li><a href="https://site.cjw.demo.exponential.earth/"><b>CJW starter site, two languages</b><span>site.cjw.demo.exponential.earth</span></a>
                                <small><a href="https://site.cjw.demo.exponential.earth/admin">administration</a></small></li>
                            <li><a href="https://demo.se7enx.com/"><b>7x demo</b><span>demo.se7enx.com</span></a>
                                <small><a href="https://edit.demo.se7enx.com/">administration</a></small></li>
                        </ul>
                        <p class="dl-note">Sign in to every demo above with username <code>admin</code> and password
                            <code>publish</code>. Only the latest build of main uses the password <code>publishing</code>.</p>
                    </section>
                    <section class="cm-demo cm-demo-platform" aria-labelledby="cm-demo-platform">
                        <p class="dl-kicker">Exponential Platform</p>
                        <h3 class="cm-path-title" id="cm-demo-platform">Nexus, DXP and Legacy</h3>
                        <ul class="cm-demo-list">
                            <li><a href="https://nexus.platform.demo.exponential.earth"><b>Platform Nexus 5.0.6</b><span>nexus.platform.demo.exponential.earth</span></a>
                                <small><a href="https://edit.nexus.platform.demo.exponential.earth">administration</a></small></li>
                            <li><a href="https://dxp.demo.exponential.earth/"><b>Platform DXP 5.0.6</b><span>dxp.demo.exponential.earth</span></a>
                                <small><a href="https://edit.dxp.demo.exponential.earth/">administration</a></small></li>
                            <li><a href="https://ep.platform.demo.exponential.earth/"><b>Platform 5.0.6</b><span>ep.platform.demo.exponential.earth</span></a>
                                <small><a href="https://edit.ep.platform.demo.exponential.earth/">administration</a></small></li>
                            <li><a href="https://site.v2.cjw.platform.demo.exponential.earth/"><b>CJW Platform Nexus</b><span>site.v2.cjw.platform.demo.exponential.earth</span></a>
                                <small><a href="https://edit.site.v2.cjw.platform.demo.exponential.earth">administration</a></small></li>
                            <li><a href="https://platform.demo.exponential.earth"><b>Platform 2.5</b><span>platform.demo.exponential.earth</span></a>
                                <small><a href="https://edit.platform.demo.exponential.earth">administration</a></small></li>
                        </ul>
                        <p class="dl-note">Reset every day. Sign in to every Platform demo above with username
                            <code>admin</code> and password <code>publish</code>.</p>
                    </section>
                </div>
            </section>

            {* ---------- every child of this folder ---------- *}
            <section class="dl-section" id="all-links" aria-labelledby="cm-links-title">
                <p class="sc-eyebrow">Everything under Community</p>
                <h2 class="dl-h2" id="cm-links-title">All community links</h2>
                <p class="dl-sub">{$children|count} places where the community meets, writes and keeps the history, grouped by
                    kind.</p>
                {foreach $groups as $group}
                <section class="cm-group" id="links-{$group.key}" aria-labelledby="cm-group-{$group.key}">
                    <h3 class="cm-group-title" id="cm-group-{$group.key}">{$group.label|wash}</h3>
                    <p class="cm-group-info">{$group.info|wash}</p>
                    <ul class="cm-links">
                    {foreach $children as $child}{if $group.ids|contains( $child.node_id )}
                        {if and( is_set( $child.data_map.location ), $child.data_map.location.content|ne( '' ) )}{set $href=$child.data_map.location.content}{else}{set $href=$child.url_alias|ezurl( 'no' )}{/if}
                        {set $text=''}
                        {if and( is_set( $child.data_map.description ), $child.data_map.description.has_content )}{set $text=$child.data_map.description.content.output.output_text|strip_tags|trim|shorten( 110 )}{/if}
                        <li><a href="{$href|wash}"><b>{$child.name|wash}</b>{if and( $text|ne( '' ), $text|ne( $child.name ) )}<span>{$text}</span>{/if}</a></li>
                    {/if}{/foreach}
                    </ul>
                </section>
                {/foreach}
                {if $more|count|gt( 0 )}
                <section class="cm-group" id="links-more" aria-labelledby="cm-group-more">
                    <h3 class="cm-group-title" id="cm-group-more">More from the community</h3>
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
            <section class="dl-section" id="guide" aria-labelledby="cm-guide-title">
                <h2 class="dl-h2" id="cm-guide-title">The full community guide</h2>
                <details class="cm-guide">
                    <summary>Read every channel in detail: forums, chat, GitHub, extensions, learning, the Foundation, news and support</summary>
                    <div class="cm-guide-body">{attribute_view_gui attribute=$node.data_map.description}</div>
                </details>
            </section>
            {/if}
        </div>

        <aside class="cm-side" aria-label="Key sites and quick facts">
            <section class="cm-card" id="key-sites" aria-labelledby="cm-key-title">
                <h2 class="cm-card-title" id="cm-key-title">Key sites</h2>
                <ul class="cm-key">
                    <li><a href="https://share.exponential.earth"><b>share.exponential.earth</b><span>Forums, articles, blogs and the roadmap</span></a></li>
                    <li><a href="https://project.exponential.earth"><b>project.exponential.earth</b><span>Extensions, designs and bundles by the community</span></a></li>
                    <li><a href="https://doc.exponential.earth"><b>doc.exponential.earth</b><span>Every manual, in English and German</span></a></li>
                    <li><a href="https://foundation.exponential.earth"><b>foundation.exponential.earth</b><span>The non-profit that operates the project</span></a></li>
                    <li><a href="https://demo.exponential.earth/"><b>demo.exponential.earth</b><span>The Exponential 6 demo</span></a></li>
                    <li><a href="https://platform.exponential.earth/about/demo"><b>Platform demos</b><span>Nexus, DXP and Legacy</span></a></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="cm-facts-title">
                <h2 class="cm-card-title" id="cm-facts-title">Quick facts</h2>
                <dl class="cm-facts">
                    <div><dt>License</dt><dd>GNU GPL, free software</dd></div>
                    <div><dt>Maintained by</dt><dd><a href="/about/project">the Exponential project</a></dd></div>
                    <div><dt>Operated by</dt><dd><a href="https://foundation.exponential.earth">Exponential Foundation</a></dd></div>
                    <div><dt>PHP</dt><dd>8.0 to 8.6, PHP 8.6 out of the box (7.4 usable)</dd></div>
                    <div><dt>Releases</dt><dd><a href="https://github.com/se7enxweb/exponential/releases">GitHub releases</a></dd></div>
                    <div><dt>In progress</dt><dd><a href="https://github.com/se7enxweb/exponential/commits/main/">Built in public on main</a></dd></div>
                </dl>
            </section>
            <section class="cm-card" aria-labelledby="cm-chat-title">
                <h2 class="cm-card-title" id="cm-chat-title">Chat now</h2>
                <ul class="cm-mini">
                    <li><a href="https://t.me/exponentialcms">Telegram</a> <span>the official support channel</span></li>
                    <li><a href="https://discord.gg/zXzGMgfzej">Discord</a> <span>community server</span></li>
                    <li><a href="https://exponentialcms.slack.com">Slack</a> <span>community workspace</span></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="cm-code-title">
                <h2 class="cm-card-title" id="cm-code-title">Code and issues</h2>
                <ul class="cm-mini">
                    <li><a href="https://github.com/se7enxweb/exponential/issues">Report a bug</a> <span>Exponential issues</span></li>
                    <li><a href="https://github.com/se7enxweb/exponential-community/issues">Community issues</a> <span>this site and the portals</span></li>
                    <li><a href="https://github.com/se7enxweb/exponential/pulls">Pull requests</a> <span>contribute code</span></li>
                    <li><a href="https://github.com/se7enxweb?tab=repositories">All 7x repositories</a></li>
                    <li><a href="/extensions">Extensions directory</a></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="cm-keep-title">
                <h2 class="cm-card-title" id="cm-keep-title">Keep the project going</h2>
                <ul class="cm-mini">
                    <li><a href="/partner">Become a partner</a> <span>agencies and freelancers</span></li>
                    <li><a href="/give">Give support</a> <span>donations</span></li>
                    <li><a href="https://github.com/sponsors/se7enxweb">GitHub Sponsors</a></li>
                    <li><a href="/download/statistics">Download statistics</a> <span>counted in the open</span></li>
                </ul>
            </section>
        </aside>
    </div>
</article>
{undef $children $groups $grouped_ids $more $href $text}
