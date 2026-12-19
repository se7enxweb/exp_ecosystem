{* Full view of the Project page (folder node 848, /about/project; override.ini of the exp siteaccess,
   [full_project_page]). A two-column key page in the model of the Community page (full/community.tpl): a header with
   pills and jump links; on the left the goals, who runs the project, the releases, the repositories, how to
   contribute, the roadmap and every child of this folder grouped by kind; on the right the key sites, quick facts,
   security and how to support the project. The page's own description stays available at the bottom, folded.
   Children: every child of node 848 is listed. The groups below name node ids; a child that is in no group is listed
   under "More about the project", so a new child always shows up. A link child's address comes from its location
   attribute; without one, the child's own page is linked.
   Styles: stylesheets/download.css (dl-*), stylesheets/stackcompare.css (--sc-* tokens, sc-eyebrow) and
   stylesheets/community.css (cm-*). No styles of its own. 2026-12-01. *}
{def $children=fetch( 'content', 'list', hash( 'parent_node_id', $node.node_id,
                                               'sort_by', $node.sort_array,
                                               'class_filter_type', 'exclude',
                                               'class_filter_array', array( 'infobox' ) ) )
     $groups=array(
        hash( 'key', 'code', 'label', 'Code, trackers and releases', 'info', 'The repository, its issues and pull requests, the changelog, the advisories and the roadmap.',
              'ids', array( 863, 861, 862, 864, 4171, 4265, 851 ) ),
        hash( 'key', 'family', 'label', 'The products and sub-projects', 'info', 'Exponential and the projects maintained next to it.',
              'ids', array( 855, 860, 859, 868, 991 ) ),
        hash( 'key', 'community', 'label', 'Community', 'info', 'Where users meet, ask and write.',
              'ids', array( 867, 865, 866, 857 ) ),
        hash( 'key', 'sponsor', 'label', 'Sponsoring', 'info', 'Fund the work and be listed for it.',
              'ids', array( 850, 852 ) )
     )
     $grouped_ids=array()
     $more=array()
     $href=''
     $text=''}
{foreach $groups as $group}{set $grouped_ids=$grouped_ids|merge( $group.ids )}{/foreach}
{foreach $children as $child}{if $grouped_ids|contains( $child.node_id )|not}{set $more=$more|append( $child )}{/if}{/foreach}
<article class="dl-page cm-page">
    <header class="dl-head cm-head">
        <p class="sc-eyebrow">Maintained by the Exponential project, operated by the Exponential Foundation</p>
        <h1 class="dl-title">{$node.data_map.name.content|wash}</h1>
        {if $node.object.data_map.short_description.has_content}
        <div class="dl-lead">{attribute_view_gui attribute=$node.data_map.short_description}</div>
        {/if}
        <ul class="dl-stats">
            <li><b>GPL v2</b> or later, free software</li>
            <li><b>6.0.15</b> in progress on main</li>
            <li><b>5</b> products in the family</li>
            <li><b>PHP 8.0 to 8.6</b> on 6.0.15, 8.6 out of the box</li>
            <li><b>{$children|count}</b> project links on this page</li>
        </ul>
        <nav class="dl-jump" aria-label="On this page">
            <a href="#goals">Goals</a>
            <a href="#governance">Who runs it</a>
            <a href="#releases">Releases</a>
            <a href="#repositories">Repositories</a>
            <a href="#contributing">Contributing</a>
            <a href="#roadmap">Roadmap</a>
            <a href="#all-links">All project links</a>
            <a href="#guide">Full guide</a>
        </nav>
    </header>

    <div class="cm-grid">
        <div class="cm-main">

            {* ---------- goals ---------- *}
            <section class="dl-section" id="goals" aria-labelledby="pj-goals-title">
                <p class="sc-eyebrow">What the project is for</p>
                <h2 class="dl-h2" id="pj-goals-title">Goals</h2>
                <p class="dl-sub">The project fosters the growth, support and maintenance of Exponential and its family:
                    a content management system that stays free, current with PHP, documented, and open to everyone who
                    uses it. The documentation states the goals in full.</p>
                <div class="cm-paths">
                    <section class="cm-path cm-path-dev" aria-labelledby="pj-goal-maintain">
                        <p class="dl-kicker">Maintained</p>
                        <h3 class="cm-path-title" id="pj-goal-maintain">Current with every PHP release</h3>
                        <p class="cm-path-text">One maintained line, 6.0, with security fixes made on main and published in
                            the next 6.0.x release.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://github.com/se7enxweb/exponential/commits/main/">Recent changes</a> <span>every change, as it is made</span></li>
                            <li><a href="/sa">Security advisories</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://doc.exponential.earth/exphelp/viewer/goals.md">The project's goals</a>
                    </section>
                    <section class="cm-path cm-path-owner" aria-labelledby="pj-goal-free">
                        <p class="dl-kicker">Free</p>
                        <h3 class="cm-path-title" id="pj-goal-free">Free software for every use</h3>
                        <p class="cm-path-text">The GNU GPL, version 2 or later: no editions, no license keys, no fees. The
                            documentation is free under the GNU FDL 1.3.</p>
                        <ul class="cm-path-links">
                            <li><a href="/about/license">License</a></li>
                            <li><a href="/about/free-software">Free software</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/faq/licensing">Licensing questions</a>
                    </section>
                    <section class="cm-path cm-path-new" aria-labelledby="pj-goal-doc">
                        <p class="dl-kicker">Documented</p>
                        <h3 class="cm-path-title" id="pj-goal-doc">Written down for every role</h3>
                        <p class="cm-path-text">The installation book, the user and technical manuals and the help center
                            that ships in every installation.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/">doc.exponential.earth</a></li>
                            <li><a href="/doc">The documentation page</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://doc.exponential.earth/exphelp/viewer/help/project/about-the-project.md">About the project</a>
                    </section>
                    <section class="cm-path cm-path-partner" aria-labelledby="pj-goal-open">
                        <p class="dl-kicker">Open</p>
                        <h3 class="cm-path-title" id="pj-goal-open">Built with everyone who uses it</h3>
                        <p class="cm-path-text">Extensions, designs and answers from the community, and the code reviewed in
                            public.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://projects.exponential.earth">Exponential Projects</a></li>
                            <li><a href="/about/projects">Projects we support</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="/about/community">The community</a>
                    </section>
                </div>
            </section>

            {* ---------- governance ---------- *}
            <section class="dl-section cm-migrate" id="governance" aria-labelledby="pj-gov-title">
                <p class="sc-eyebrow">Governance</p>
                <h2 class="dl-h2" id="pj-gov-title">Who runs the project</h2>
                <p class="cm-migrate-lead">The copyright of the code is held by the Exponential Foundation, together with 7x for the code 7x wrote.
                    The community uses the software, answers questions, reports bugs, sends pull requests and shares
                    extensions; the maintainers review and merge what they receive.</p>
                <div class="cm-migrate-cols">
                    <div class="cm-migrate-box cm-migrate-docs">
                        <p class="dl-kicker">7x</p>
                        <h3 class="cm-path-title">Contributes to and sponsors the project</h3>
                        <ul class="cm-path-links">
                            <li><a href="https://se7enx.com">se7enx.com</a> <span>builds and publishes the releases since 2023</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/who-is-7x.md">Who is 7x?</a></li>
                            <li><a href="/about/project/sponsor">Sponsor the project</a> <span>7x is the project's first sponsor</span></li>
                        </ul>
                    </div>
                    <div class="cm-migrate-box cm-migrate-docs">
                        <p class="dl-kicker">The Exponential Foundation</p>
                        <h3 class="cm-path-title">Operates the open source project</h3>
                        <ul class="cm-path-links">
                            <li><a href="https://foundation.exponential.earth">foundation.exponential.earth</a> <span>a non-profit, tax-exempt under 501(c)(3)</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/who-is-the-exponential-foundation.md">Who is the Exponential Foundation?</a></li>
                            <li><a href="/about/about-exponential-foundation">About the Foundation</a></li>
                        </ul>
                    </div>
                </div>
                <p class="dl-note">How people work together is set out in the <a href="https://doc.exponential.earth/exphelp/viewer/help/project/code-of-conduct.md">code of conduct</a>.</p>
            </section>

            {* ---------- releases ---------- *}
            <section class="dl-section" id="releases" aria-labelledby="pj-rel-title">
                <p class="sc-eyebrow">What ships, and when</p>
                <h2 class="dl-h2" id="pj-rel-title">Releases</h2>
                <p class="dl-sub">Every product is free software under the GPL. A published release tag is never changed: a
                    fix reaches you as the next release.</p>
                <div class="cm-demos">
                    <section class="cm-demo cm-demo-v6" aria-labelledby="pj-rel-6">
                        <p class="dl-kicker">Exponential 6</p>
                        <h3 class="cm-path-title" id="pj-rel-6">The CMS and framework</h3>
                        <ul class="cm-demo-list">
                            <li><a href="https://github.com/se7enxweb/exponential/releases"><b>GitHub releases</b><span>6.0.14 tagged; 6.0.15 in progress on main</span></a></li>
                            <li><a href="/about/project/changelog"><b>Changelog</b><span>updates, enhancements and fixes, in order</span></a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/changelogs/6.0/6.0.15.md"><b>What changed in 6.0.15</b></a></li>
                            <li><a href="/download"><b>Download</b><span>install commands and requirements</span></a></li>
                        </ul>
                    </section>
                    <section class="cm-demo cm-demo-platform" aria-labelledby="pj-rel-family">
                        <p class="dl-kicker">The family</p>
                        <h3 class="cm-path-title" id="pj-rel-family">Platform and Basic</h3>
                        <ul class="cm-demo-list">
                            <li><a href="https://github.com/se7enxweb/exponential-platform-legacy/releases"><b>Exponential Platform Legacy</b><span>Symfony with the Exponential 6 kernel built in</span></a></li>
                            <li><a href="https://github.com/se7enxweb/exponential-platform-nexus/releases"><b>Exponential Platform Nexus</b><span>the media site with Exponential Platform Layouts 2</span></a></li>
                            <li><a href="https://github.com/se7enxweb/exponential-platform/releases"><b>Exponential Platform</b><span>the new kernel design under Symfony</span></a></li>
                            <li><a href="https://github.com/se7enxweb/exponentialbasic/releases"><b>Exponential Basic</b><span>the original kernel design, on PHP 8</span></a></li>
                        </ul>
                        <p class="dl-note"><a href="https://doc.exponential.earth/choose">Choosing a product</a> compares them.</p>
                    </section>
                </div>
            </section>

            {* ---------- repositories ---------- *}
            <section class="dl-section" id="repositories" aria-labelledby="pj-repo-title">
                <p class="sc-eyebrow">Read the code</p>
                <h2 class="dl-h2" id="pj-repo-title">Repositories</h2>
                <p class="dl-sub">Every repository is public on GitHub, with its full history.</p>
                <ul class="cm-links">
                    <li><a href="https://github.com/se7enxweb/exponential"><b>exponential</b><span>Exponential 6: kernel, administration, editor portal</span></a></li>
                    <li><a href="https://github.com/se7enxweb/exponential-velocity"><b>exponential-velocity</b><span>the application server</span></a></li>
                    <li><a href="https://github.com/se7enxweb/explayouts"><b>explayouts</b><span>Exponential Layouts, the page layout editor</span></a></li>
                    <li><a href="https://github.com/se7enxweb/exponential-platform-legacy"><b>exponential-platform-legacy</b></a></li>
                    <li><a href="https://github.com/se7enxweb/exponential-platform-nexus"><b>exponential-platform-nexus</b></a></li>
                    <li><a href="https://github.com/se7enxweb/exponential-platform-dxp-skeleton"><b>exponential-platform-dxp-skeleton</b></a></li>
                    <li><a href="https://github.com/se7enxweb/exponentialbasic"><b>exponentialbasic</b></a></li>
                    <li><a href="https://github.com/se7enxweb/exponential-community/issues"><b>exponential-community</b><span>issues with the websites and the project</span></a></li>
                    <li><a href="https://github.com/se7enxweb?tab=repositories"><b>All 7x repositories</b></a></li>
                </ul>
            </section>

            {* ---------- contributing ---------- *}
            <section class="dl-section cm-migrate" id="contributing" aria-labelledby="pj-con-title">
                <p class="sc-eyebrow">Make it better for everyone</p>
                <h2 class="dl-h2" id="pj-con-title">Contributing</h2>
                <p class="cm-migrate-lead">Fork the repository, make one focused change on a branch and open a pull request.
                    A contribution to the core kernel is merged once its author's signed Contributor Licensing Agreement is
                    on file; you sign once.</p>
                <div class="cm-migrate-cols">
                    <div class="cm-migrate-box cm-migrate-docs">
                        <p class="dl-kicker">Code</p>
                        <h3 class="cm-path-title">Bugs and pull requests</h3>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/community/contributing/your-first-contribution.md">Your first contribution</a></li>
                            <li><a href="https://github.com/se7enxweb/exponential/pulls">Pull requests</a> <span>review and send</span></li>
                            <li><a href="https://github.com/se7enxweb/exponential/issues">Issues</a> <span>report a bug</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/contribute-extensions-back.md">Contribute extensions back</a></li>
                        </ul>
                        <a class="dl-btn cm-cta" href="https://doc.exponential.earth/exphelp/viewer/help/project/contribute-to-the-project.md">Contribute to the project</a>
                    </div>
                    <div class="cm-migrate-box cm-migrate-docs">
                        <p class="dl-kicker">Beyond code</p>
                        <h3 class="cm-path-title">Words, languages and answers</h3>
                        <ul class="cm-path-links">
                            <li><a href="/about/etp">Exponential Translation Project</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/community/contributing/contributing-translations.md">Contributing translations</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/free-documentation.md">Improve the documentation</a></li>
                            <li><a href="https://share.exponential.earth">Answer questions in the forums</a></li>
                        </ul>
                        <a class="dl-btn cm-cta" href="https://doc.exponential.earth/exphelp/viewer/help/community/contributing/README.md">Ways to contribute</a>
                    </div>
                </div>
            </section>

            {* ---------- roadmap ---------- *}
            <section class="dl-section" id="roadmap" aria-labelledby="pj-road-title">
                <p class="sc-eyebrow">What comes next</p>
                <h2 class="dl-h2" id="pj-road-title">Roadmap</h2>
                <p class="dl-sub">The planned work is public, and anyone can comment on it.</p>
                <ul class="cm-links">
                    <li><a href="https://share.exponential.earth/roadmap"><b>The roadmap</b><span>on Share Exponential</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/project/roadmap.md"><b>How the roadmap works</b><span>and how to shape it</span></a></li>
                    <li><a href="/roadmap"><b>Roadmap on this site</b></a></li>
                    <li><a href="https://github.com/se7enxweb/exponential/commits/main/"><b>Built in public on main</b><span>the next release, change by change</span></a></li>
                </ul>
            </section>

            {* ---------- every child of this folder ---------- *}
            <section class="dl-section" id="all-links" aria-labelledby="pj-links-title">
                <p class="sc-eyebrow">Everything under Project</p>
                <h2 class="dl-h2" id="pj-links-title">All project links</h2>
                <p class="dl-sub">{$children|count} sites, trackers, sub-projects and sponsor pages, grouped by kind.</p>
                {foreach $groups as $group}
                <section class="cm-group" id="links-{$group.key}" aria-labelledby="pj-group-{$group.key}">
                    <h3 class="cm-group-title" id="pj-group-{$group.key}">{$group.label|wash}</h3>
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
                <section class="cm-group" id="links-more" aria-labelledby="pj-group-more">
                    <h3 class="cm-group-title" id="pj-group-more">More about the project</h3>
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
            <section class="dl-section" id="guide" aria-labelledby="pj-guide-title">
                <h2 class="dl-h2" id="pj-guide-title">The full project guide</h2>
                <details class="cm-guide">
                    <summary>Read it in detail: who runs the project, the products, following the work, security, support and the name</summary>
                    <div class="cm-guide-body">{attribute_view_gui attribute=$node.data_map.description}</div>
                </details>
            </section>
            {/if}
        </div>

        <aside class="cm-side" aria-label="Key sites and quick facts">
            <section class="cm-card" id="key-sites" aria-labelledby="pj-key-title">
                <h2 class="cm-card-title" id="pj-key-title">Key sites</h2>
                <ul class="cm-key">
                    <li><a href="https://github.com/se7enxweb/exponential"><b>github.com/se7enxweb/exponential</b><span>The primary repository</span></a></li>
                    <li><a href="https://share.exponential.earth/roadmap"><b>The roadmap</b><span>What is planned next</span></a></li>
                    <li><a href="https://doc.exponential.earth"><b>doc.exponential.earth</b><span>Every manual, in English and German</span></a></li>
                    <li><a href="https://foundation.exponential.earth"><b>foundation.exponential.earth</b><span>The non-profit that operates the project</span></a></li>
                    <li><a href="https://projects.exponential.earth"><b>projects.exponential.earth</b><span>Extensions, designs and bundles</span></a></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="pj-facts-title">
                <h2 class="cm-card-title" id="pj-facts-title">Quick facts</h2>
                <dl class="cm-facts">
                    <div><dt>License</dt><dd>GNU GPL v2 or later</dd></div>
                    <div><dt>Maintained by</dt><dd><a href="/about/project">the Exponential project</a></dd></div>
                    <div><dt>Operated by</dt><dd><a href="https://foundation.exponential.earth">Exponential Foundation</a></dd></div>
                    <div><dt>Latest tag</dt><dd><a href="https://github.com/se7enxweb/exponential/releases">6.0.14</a></dd></div>
                    <div><dt>In progress</dt><dd><a href="https://github.com/se7enxweb/exponential/commits/main/">6.0.15 on main</a></dd></div>
                </dl>
            </section>
            <section class="cm-card" aria-labelledby="pj-sec-title">
                <h2 class="cm-card-title" id="pj-sec-title">Security</h2>
                <ul class="cm-mini">
                    <li><a href="/sa">Security advisories</a> <span>published fixes</span></li>
                    <li><a href="https://github.com/se7enxweb/exponential/blob/main/SECURITY.md">Security policy</a> <span>report privately, never in a public issue</span></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="pj-keep-title">
                <h2 class="cm-card-title" id="pj-keep-title">Support the project</h2>
                <ul class="cm-mini">
                    <li><a href="/about/project/sponsor">Sponsor Exponential</a></li>
                    <li><a href="/about/project/sponsors">Sponsors</a> <span>be listed as a sponsor</span></li>
                    <li><a href="/partner">Become a partner</a></li>
                    <li><a href="/give">Every way to give</a></li>
                </ul>
            </section>
        </aside>
    </div>
</article>
{undef $children $groups $grouped_ids $more $href $text}
