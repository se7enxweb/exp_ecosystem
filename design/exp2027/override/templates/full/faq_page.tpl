{* Full view of the FAQ page (folder node 840, /faq; override.ini of the exp siteaccess, [full_faq_page]).
   A two-column key page in the model of the Community page (full/community.tpl): a header with pills and jump links
   to every topic; on the left the questions grouped by topic as cards (each question links to the quick answer on
   this page or to the FAQ article that answers it), the quick answers themselves (the page's own description, left
   open because it is the answer text), and every FAQ article grouped by kind; on the right a "Still stuck?" box with
   support, community and documentation links, key sites and quick facts.
   The question texts are the questions of the FAQ articles (about-exponential, working-with-exponential, licensing)
   and the quick-answer headings of this page; they have no anchors of their own, so each links to its article.
   Children: every child of node 840 is listed. The groups below name node ids; a child that is in no group is listed
   under "More answers", so a new child always shows up.
   Styles: stylesheets/download.css (dl-*), stylesheets/stackcompare.css (--sc-* tokens, sc-eyebrow) and
   stylesheets/community.css (cm-*). No styles of its own. 2026-12-01. *}
{def $children=fetch( 'content', 'list', hash( 'parent_node_id', $node.node_id,
                                               'sort_by', $node.sort_array,
                                               'class_filter_type', 'exclude',
                                               'class_filter_array', array( 'infobox' ) ) )
     $groups=array(
        hash( 'key', 'start', 'label', 'Get started', 'info', 'From a first look to a site that is live.',
              'ids', array( 943, 972, 4268 ) ),
        hash( 'key', 'decide', 'label', 'Decide', 'info', 'Whether Exponential fits your project, and how it compares.',
              'ids', array( 906, 971, 4319 ) ),
        hash( 'key', 'questions', 'label', 'Questions and answers', 'info', 'The project, working with it, and the license.',
              'ids', array( 968, 969, 967 ) ),
        hash( 'key', 'develop', 'label', 'Develop and help', 'info', 'Write code the way the project does, and help it grow.',
              'ids', array( 973, 970 ) )
     )
     $grouped_ids=array()
     $more=array()
     $href=''
     $text=''}
{foreach $groups as $group}{set $grouped_ids=$grouped_ids|merge( $group.ids )}{/foreach}
{foreach $children as $child}{if $grouped_ids|contains( $child.node_id )|not}{set $more=$more|append( $child )}{/if}{/foreach}
<article class="dl-page cm-page">
    <header class="dl-head cm-head">
        <p class="sc-eyebrow">Short, current answers</p>
        <h1 class="dl-title">{$node.data_map.name.content|wash}</h1>
        {if $node.object.data_map.short_description.has_content}
        <div class="dl-lead">{attribute_view_gui attribute=$node.data_map.short_description}</div>
        {/if}
        <ul class="dl-stats">
            <li><b>8</b> topics</li>
            <li><b>{$children|count}</b> FAQ articles</li>
            <li><b>8,817</b> documentation pages behind them</li>
            <li><b>Free</b> to ask the community</li>
        </ul>
        <nav class="dl-jump" aria-label="Topics">
            <a href="#topic-start">Getting started</a>
            <a href="#topic-install">Hosting and installation</a>
            <a href="#topic-upgrade">Upgrade</a>
            <a href="#topic-develop">Development</a>
            <a href="#topic-license">Licensing</a>
            <a href="#topic-project">The project</a>
            <a href="#topic-help">Help and security</a>
            <a href="#topic-compare">Coming from elsewhere</a>
            <a href="#quick-answers">Quick answers</a>
            <a href="#all-links">All FAQ articles</a>
        </nav>
    </header>

    <div class="cm-grid">
        <div class="cm-main">

            {* ---------- questions by topic ---------- *}
            <section class="dl-section" id="topics" aria-labelledby="fq-topics-title">
                <p class="sc-eyebrow">Find your question</p>
                <h2 class="dl-h2" id="fq-topics-title">Questions by topic</h2>
                <p class="dl-sub">Each question opens its answer: a quick answer further down this page, or the FAQ article
                    with the details.</p>
                <div class="cm-paths">
                    <section class="cm-path cm-path-new" id="topic-start" aria-labelledby="fq-t-start">
                        <p class="dl-kicker">Getting started</p>
                        <h3 class="cm-path-title" id="fq-t-start">First look, first site</h3>
                        <ul class="cm-path-links">
                            <li><a href="#what-is-exponential">What is Exponential?</a></li>
                            <li><a href="#try-it">How can I try it?</a> <span>in the public demo</span></li>
                            <li><a href="/faq/getting-started">How do I go from a first look to a live site?</a></li>
                            <li><a href="/faq/getting-started-hosting-your-first-exponential-website">How do I host my first website?</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/faq/getting-started">Getting started guide</a>
                    </section>
                    <section class="cm-path cm-path-partner" id="topic-install" aria-labelledby="fq-t-install">
                        <p class="dl-kicker">Hosting and installation</p>
                        <h3 class="cm-path-title" id="fq-t-install">Install and run it</h3>
                        <ul class="cm-path-links">
                            <li><a href="#install">How do I install it?</a> <span>one command, or a few with Composer</span></li>
                            <li><a href="https://install.exponential.earth/">Exponential Installer</a> <span>install.exponential.earth</span></li>
                            <li><a href="#requirements">What does it run on?</a> <span>PHP 8.0 to 8.6, six databases</span></li>
                            <li><a href="/faq/getting-started-hosting-your-first-exponential-website">What do I need to put a site online?</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/12-troubleshooting.md">Why does my install fail?</a> <span>troubleshooting</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://doc.exponential.earth/exphelp/viewer/install/README.md">The installation book</a>
                    </section>
                    <section class="cm-path cm-path-owner" id="topic-upgrade" aria-labelledby="fq-t-upgrade">
                        <p class="dl-kicker">Upgrade</p>
                        <h3 class="cm-path-title" id="fq-t-upgrade">Stay current, move up</h3>
                        <ul class="cm-path-links">
                            <li><a href="#upgrade">How do I upgrade?</a> <span>the same seven steps every time</span></li>
                            <li><a href="/faq/about-exponential">When and how are new versions released?</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/adopters/migrating/README.md">How do I move an eZ Publish or eZ Platform site?</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://doc.exponential.earth/exponential/upgrading">The upgrade guides</a>
                    </section>
                    <section class="cm-path cm-path-dev" id="topic-develop" aria-labelledby="fq-t-develop">
                        <p class="dl-kicker">Development</p>
                        <h3 class="cm-path-title" id="fq-t-develop">Build with it</h3>
                        <ul class="cm-path-links">
                            <li><a href="/faq/working-with-exponential">What is an Exponential module?</a></li>
                            <li><a href="/faq/working-with-exponential">What is a design? What is a distribution?</a></li>
                            <li><a href="/faq/working-with-exponential">May I change the core files for my site?</a></li>
                            <li><a href="/faq/working-with-exponential">Does Exponential use code conventions?</a> <span>and the <a href="/faq/code-standards">code standards</a></span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/build">Build with Exponential</a>
                    </section>
                    <section class="cm-path cm-path-contrib" id="topic-license" aria-labelledby="fq-t-license">
                        <p class="dl-kicker">Licensing</p>
                        <h3 class="cm-path-title" id="fq-t-license">The GPL, in practice</h3>
                        <ul class="cm-path-links">
                            <li><a href="#free">Is it free?</a> <span>GNU GPL v2 or later, no editions or keys</span></li>
                            <li><a href="/faq/licensing">Who holds the copyright for Exponential?</a></li>
                            <li><a href="/faq/licensing">Do I have to license my module or design under the GPL?</a></li>
                            <li><a href="/faq/licensing">Can I sell Exponential, a module or a design?</a></li>
                            <li><a href="/faq/licensing">Do I have to give my site's code to its visitors?</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/faq/licensing">All licensing questions</a>
                    </section>
                    <section class="cm-path cm-path-dev" id="topic-project" aria-labelledby="fq-t-project">
                        <p class="dl-kicker">The project</p>
                        <h3 class="cm-path-title" id="fq-t-project">Why, who and how</h3>
                        <ul class="cm-path-links">
                            <li><a href="/faq/why-choose-exponential">There are many CMS choices. Why choose Exponential?</a></li>
                            <li><a href="/faq/about-exponential">What is the Exponential Project?</a></li>
                            <li><a href="/faq/about-exponential">How can I help and contribute?</a></li>
                            <li><a href="#the-name">Why is the project called Exponential?</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/faq/reasons-to-use-exponential">Reasons to use Exponential</a>
                    </section>
                    <section class="cm-path cm-path-owner" id="topic-help" aria-labelledby="fq-t-help">
                        <p class="dl-kicker">Help and security</p>
                        <h3 class="cm-path-title" id="fq-t-help">When you need someone</h3>
                        <ul class="cm-path-links">
                            <li><a href="#help">How do I get help?</a> <span>documentation, community, paid support</span></li>
                            <li><a href="#security">Is it secure?</a> <span>a maintained line, private reporting</span></li>
                            <li><a href="/faq/working-with-exponential">Where can I get help working with Exponential?</a></li>
                            <li><a href="/faq/support">How can I support Exponential?</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/support">Get support</a>
                    </section>
                    <section class="cm-path cm-path-ask" id="topic-compare" aria-labelledby="fq-t-compare">
                        <p class="dl-kicker">Coming from elsewhere</p>
                        <h3 class="cm-path-title" id="fq-t-compare">Another system today</h3>
                        <ul class="cm-path-links">
                            <li><a href="/faq/coming-from-another-stack">How does Exponential compare with my stack?</a></li>
                            <li><a href="/faq/working-with-exponential">Can I migrate a WordPress site to Exponential?</a></li>
                            <li><a href="https://doc.exponential.earth/choose">Which product of the family do I need?</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/faq/coming-from-another-stack">Compare stacks</a>
                    </section>
                </div>
            </section>

            {* ---------- the page's own description: the quick answers ---------- *}
            {if $node.object.data_map.description.has_content}
            <section class="dl-section" id="quick-answers" aria-labelledby="fq-quick-title">
                <p class="sc-eyebrow">A few lines each</p>
                <h2 class="dl-h2" id="fq-quick-title">Quick answers</h2>
                <div class="cm-guide">
                    <div class="cm-guide-body">{attribute_view_gui attribute=$node.data_map.description}</div>
                </div>
            </section>
            {/if}

            {* ---------- every child of this folder ---------- *}
            <section class="dl-section" id="all-links" aria-labelledby="fq-links-title">
                <p class="sc-eyebrow">Everything under FAQ</p>
                <h2 class="dl-h2" id="fq-links-title">All FAQ articles</h2>
                <p class="dl-sub">{$children|count} articles and guides, grouped by what you want to do.</p>
                {foreach $groups as $group}
                <section class="cm-group" id="links-{$group.key}" aria-labelledby="fq-group-{$group.key}">
                    <h3 class="cm-group-title" id="fq-group-{$group.key}">{$group.label|wash}</h3>
                    <p class="cm-group-info">{$group.info|wash}</p>
                    <ul class="cm-links">
                    {foreach $children as $child}{if $group.ids|contains( $child.node_id )}
                        {if and( is_set( $child.data_map.location ), $child.data_map.location.content|ne( '' ) )}{set $href=$child.data_map.location.content}{else}{set $href=$child.url_alias|ezurl( 'no' )}{/if}
                        {set $text=''}
                        {if and( is_set( $child.data_map.short_description ), $child.data_map.short_description.has_content )}{set $text=$child.data_map.short_description.content.output.output_text|strip_tags|trim|shorten( 110 )}
                        {elseif and( is_set( $child.data_map.intro ), $child.data_map.intro.has_content )}{set $text=$child.data_map.intro.content.output.output_text|strip_tags|trim|shorten( 110 )}
                        {elseif and( is_set( $child.data_map.description ), $child.data_map.description.has_content )}{set $text=$child.data_map.description.content.output.output_text|strip_tags|trim|shorten( 110 )}{/if}
                        <li><a href="{$href|wash}"><b>{$child.name|wash}</b>{if and( $text|ne( '' ), $text|ne( $child.name ) )}<span>{$text}</span>{/if}</a></li>
                    {/if}{/foreach}
                    </ul>
                </section>
                {/foreach}
                {if $more|count|gt( 0 )}
                <section class="cm-group" id="links-more" aria-labelledby="fq-group-more">
                    <h3 class="cm-group-title" id="fq-group-more">More answers</h3>
                    <ul class="cm-links">
                    {foreach $more as $child}
                        {if and( is_set( $child.data_map.location ), $child.data_map.location.content|ne( '' ) )}{set $href=$child.data_map.location.content}{else}{set $href=$child.url_alias|ezurl( 'no' )}{/if}
                        <li><a href="{$href|wash}"><b>{$child.name|wash}</b></a></li>
                    {/foreach}
                    </ul>
                </section>
                {/if}
            </section>
        </div>

        <aside class="cm-side" aria-label="Help and quick facts">
            <section class="cm-card" id="still-stuck" aria-labelledby="fq-stuck-title">
                <h2 class="cm-card-title" id="fq-stuck-title">Still stuck?</h2>
                <ul class="cm-mini">
                    <li><a href="https://doc.exponential.earth/">Search the documentation</a> <span>free, at any hour</span></li>
                    <li><a href="https://doc.exponential.earth/exponential/frequently-asked-questions">The documentation FAQ</a></li>
                    <li><a href="https://share.exponential.earth/forums">Ask in the forums</a> <span>free, for longer questions</span></li>
                    <li><a href="https://t.me/exponentialcms">Telegram</a> <span>the official support channel</span></li>
                    <li><a href="https://discord.gg/zXzGMgfzej">Discord</a> <span>community server</span></li>
                    <li><a href="https://github.com/se7enxweb/exponential/discussions">GitHub Discussions</a></li>
                    <li><a href="/about/community">The community page</a> <span>every place people meet</span></li>
                    <li><a href="/support">Paid support</a> <span>from 7x or any PHP agency</span></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="fq-key-title">
                <h2 class="cm-card-title" id="fq-key-title">Key sites</h2>
                <ul class="cm-key">
                    <li><a href="https://doc.exponential.earth"><b>doc.exponential.earth</b><span>Every manual and the help center</span></a></li>
                    <li><a href="https://demo.exponential.earth/"><b>demo.exponential.earth</b><span>Try it, nothing to install</span></a></li>
                    <li><a href="https://support.exponential.earth/"><b>support.exponential.earth</b><span>The official support network</span></a></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="fq-facts-title">
                <h2 class="cm-card-title" id="fq-facts-title">Quick facts</h2>
                <dl class="cm-facts">
                    <div><dt>License</dt><dd>GNU GPL v2 or later</dd></div>
                    <div><dt>Current line</dt><dd>6.0.15, on main</dd></div>
                    <div><dt>PHP</dt><dd>8.0 to 8.6, PHP 8.6 out of the box (7.4 usable)</dd></div>
                    <div><dt>Database</dt><dd>SQLite by default, no server needed</dd></div>
                </dl>
            </section>
            <section class="cm-card" aria-labelledby="fq-bug-title">
                <h2 class="cm-card-title" id="fq-bug-title">Found a problem?</h2>
                <ul class="cm-mini">
                    <li><a href="https://github.com/se7enxweb/exponential/issues">Report a bug</a></li>
                    <li><a href="https://github.com/se7enxweb/exponential/blob/main/SECURITY.md">Report a security issue</a> <span>privately, never in public</span></li>
                </ul>
            </section>
        </aside>
    </div>
</article>
{undef $children $groups $grouped_ids $more $href $text}
