{* Full view of the Documentation page (folder node 934, /doc; override.ini of the exp siteaccess, [full_doc_page]).
   A two-column key page in the model of the Community page (full/community.tpl): a header with pills and jump links;
   on the left the paths by role (new, editor, install and run, developer, designer, solve a problem), API and
   reference, the manuals of every line, the help center, upgrade and migration, extension development, and every
   child of this folder grouped by kind; on the right the key sites, quick facts, help and how to improve the pages.
   The page's own description (the long documentation guide) stays available at the bottom, folded.
   Children: every child of node 934 is listed. The groups below name node ids; a child that is in no group is listed
   under "More documentation", so a new child always shows up. A link child's address comes from its location
   attribute; without one, the child's own page is linked.
   Styles: stylesheets/download.css (dl-*), stylesheets/stackcompare.css (--sc-* tokens, sc-eyebrow) and
   stylesheets/community.css (cm-*). No styles of its own. 2026-12-01. *}
{def $children=fetch( 'content', 'list', hash( 'parent_node_id', $node.node_id,
                                               'sort_by', $node.sort_array,
                                               'class_filter_type', 'exclude',
                                               'class_filter_array', array( 'infobox' ) ) )
     $groups=array(
        hash( 'key', 'guides', 'label', 'Guides, books and training', 'info', 'Step-by-step guides, free books and training material kept on this site.',
              'ids', array( 944, 935, 948, 5112 ) ),
        hash( 'key', 'sites', 'label', 'Documentation sites', 'info', 'The installation documentation and the manuals of earlier lines, each on a site of its own.',
              'ids', array( 939, 941, 940, 4200 ) ),
        hash( 'key', 'articles', 'label', 'Articles and videos', 'info', 'What people who know the software write and record about it.',
              'ids', array( 946, 942, 995, 947 ) )
     )
     $grouped_ids=array()
     $more=array()
     $href=''
     $text=''}
{foreach $groups as $group}{set $grouped_ids=$grouped_ids|merge( $group.ids )}{/foreach}
{foreach $children as $child}{if $grouped_ids|contains( $child.node_id )|not}{set $more=$more|append( $child )}{/if}{/foreach}
<article class="dl-page cm-page">
    <header class="dl-head cm-head">
        <p class="sc-eyebrow">Written down, free to read and share</p>
        <h1 class="dl-title">{$node.data_map.name.content|wash}</h1>
        {if $node.object.data_map.short_description.has_content}
        <div class="dl-lead">{attribute_view_gui attribute=$node.data_map.short_description}</div>
        {/if}
        <ul class="dl-stats">
            <li><b>8,817</b> pages in English</li>
            <li><b>8,817</b> in German</li>
            <li><b>17</b> chapters in the installation book</li>
            <li><b>6.x to 3.6</b> manuals kept</li>
            <li><b>GNU FDL 1.3</b> free documentation</li>
        </ul>
        <nav class="dl-jump" aria-label="On this page">
            <a href="#start">Start here</a>
            <a href="#reference">API and reference</a>
            <a href="#manuals">Manuals</a>
            <a href="#help-center">Help center</a>
            <a href="#upgrade">Upgrade and migrate</a>
            <a href="#extensions">Extensions</a>
            <a href="#apps">Apps and packages</a>
            <a href="#all-links">All documentation links</a>
            <a href="#guide">Full guide</a>
        </nav>
    </header>

    <div class="cm-grid">
        <div class="cm-main">

            {* ---------- paths by role ---------- *}
            <section class="dl-section" id="start" aria-labelledby="dc-start-title">
                <p class="sc-eyebrow">Your role, your first page</p>
                <h2 class="dl-h2" id="dc-start-title">Start from what you want to do</h2>
                <p class="dl-sub">Pick the card that fits. Each one names the first page to open and the pages that help
                    most. Every page lives at doc.exponential.earth, with a search box on every page.</p>
                <div class="cm-paths">
                    <section class="cm-path cm-path-new" id="new-to-exponential" aria-labelledby="dc-path-new">
                        <p class="dl-kicker">New to Exponential</p>
                        <h3 class="cm-path-title" id="dc-path-new">Get started</h3>
                        <p class="cm-path-text">Sign in, find your content, make a first change and know where to get help.
                            Not sure which product you need? Choose one first.</p>
                        <ul class="cm-path-links">
                            <li><a href="/faq/getting-started">Getting started with Exponential</a> <span>a guided tour with screenshots</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/getting-started.md">Getting started</a> <span>in the documentation</span></li>
                            <li><a href="https://doc.exponential.earth/choose">Choosing a product</a> <span>6, Platform or Basic</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/glossary.md">Glossary</a> <span>a word is new to you</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://doc.exponential.earth/">Open the documentation</a>
                    </section>
                    <section class="cm-path cm-path-owner" id="editor" aria-labelledby="dc-path-editor">
                        <p class="dl-kicker">Editor or site owner</p>
                        <h3 class="cm-path-title" id="dc-path-editor">Edit and publish</h3>
                        <p class="cm-path-text">The administration, the rich text editor, images, page layouts, versions and
                            the trash, explained for the people who keep the site current.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/admin-tour.md">A tour of the administration</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/editing-content.md">Creating and editing content</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/layouts-editor.md">The layouts editor</a> <span>zones and blocks</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/publishing-and-versions.md">Publishing, versions and the trash</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://doc.exponential.earth/exponential/6/user-manual">User manual 6.x</a>
                    </section>
                    <section class="cm-path cm-path-partner" id="install-and-run" aria-labelledby="dc-path-install">
                        <p class="dl-kicker">Administrator</p>
                        <h3 class="cm-path-title" id="dc-path-install">Install and run</h3>
                        <p class="cm-path-text">PHP 8.0 to 8.6 (8.6 out of the box), Composer and SQLite or a database server. The installation book
                            goes from the requirements to security hardening.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/02-requirements.md">Requirements</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/07-console-install.md">The console install</a> <span>one command with options</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/08-serving-the-site.md">Serving the site</a> <span>Velocity, FrankenPHP, Apache, nginx</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/10-after-installing.md">After installing</a> <span>cron, mail, caches, backups</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://doc.exponential.earth/exphelp/viewer/install/README.md">The installation book</a>
                    </section>
                    <section class="cm-path cm-path-dev" id="developer" aria-labelledby="dc-path-dev">
                        <p class="dl-kicker">Developer</p>
                        <h3 class="cm-path-title" id="dc-path-dev">Build on the code</h3>
                        <p class="cm-path-text">The request life cycle, module views, datatypes and Symfony on the Platform
                            line: a start page for each kind of developer.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/cms-developers/cms-developers-start-here.md">CMS developers: start here</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/php-developers/php-developers-start-here.md">PHP developers: start here</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/dxp-developers/dxp-developers-start-here.md">DXP developers: start here</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/develop-with-git.md">Develop with Git</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://doc.exponential.earth/exponential/6/technical-manual">Technical manual 6.x</a>
                    </section>
                    <section class="cm-path cm-path-contrib" id="designer" aria-labelledby="dc-path-design">
                        <p class="dl-kicker">Designer</p>
                        <h3 class="cm-path-title" id="dc-path-design">Design themes and templates</h3>
                        <p class="cm-path-text">The template language side by side with Smarty, theme extensions and how to
                            share a design, and the pages for building a shop.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/template-language/README.md">The template language</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/e-commerce/e-commerce-start-here.md">E-commerce: start here</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/layouts-editor.md">Exponential Layouts</a> <span>pages from zones and blocks</span></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://doc.exponential.earth/exphelp/viewer/help/designers/README.md">Designer help</a>
                    </section>
                    <section class="cm-path cm-path-ask" id="solve-a-problem" aria-labelledby="dc-path-solve">
                        <p class="dl-kicker">Something is wrong</p>
                        <h3 class="cm-path-title" id="dc-path-solve">Solve a problem</h3>
                        <p class="cm-path-text">Understand the error page, find the symptom and its fix, and close the doors
                            attackers use.</p>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/when-something-goes-wrong.md">When something goes wrong</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/12-troubleshooting.md">Troubleshooting</a> <span>symptom, cause and fix</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/security-hardening.md">Security hardening</a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/changelogs/6.0/6.0.15.md">What changed in 6.0.15</a></li>
                        </ul>
                        <a class="dl-btn dl-btn-primary cm-cta" href="https://doc.exponential.earth/exphelp/contents">All help pages</a>
                    </section>
                </div>
            </section>

            {* ---------- API and reference ---------- *}
            <section class="dl-section" id="reference" aria-labelledby="dc-ref-title">
                <p class="sc-eyebrow">Look it up</p>
                <h2 class="dl-h2" id="dc-ref-title">API and reference</h2>
                <p class="dl-sub">The reference part of the technical manual, the interfaces for other systems, and the
                    library Exponential builds on.</p>
                <ul class="cm-links">
                    <li><a href="https://doc.exponential.earth/exponential/6/technical-manual/reference"><b>Reference, technical manual 6.x</b><span>settings, template operators and functions, datatypes</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/whats-new-in-6-0-15-rest-api.md"><b>The REST API in 6.0.15</b><span>what is new for clients of the API</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/features/6.0/remote-services-expservices.md"><b>Remote services</b><span>expservices for other systems</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/INTEGRATING.md"><b>Integrating</b><span>connect Exponential with other systems</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/template-language/README.md"><b>The template language</b><span>syntax, variables and the object model</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/glossary.md"><b>Glossary</b><span>every term of the administration and the manuals</span></a></li>
                    <li><a href="https://zetacomponents.org/documentation/overview.html"><b>Zeta Components</b><span>the PHP component library underneath</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/contents"><b>All help pages</b><span>the full list, by audience and topic</span></a></li>
                </ul>
            </section>

            {* ---------- manuals of every line ---------- *}
            <section class="dl-section" id="manuals" aria-labelledby="dc-manuals-title">
                <p class="sc-eyebrow">The version you run, and the next one</p>
                <h2 class="dl-h2" id="dc-manuals-title">Manuals for every version</h2>
                <p class="dl-sub">A user manual and a technical manual for every line. Still running an older installation?
                    Its manuals are kept, so you can read about the version you have and plan the way up.</p>
                <div class="cm-demos">
                    <section class="cm-demo cm-demo-v6" aria-labelledby="dc-man-6">
                        <p class="dl-kicker">Exponential 6</p>
                        <h3 class="cm-path-title" id="dc-man-6">6.x, the supported line</h3>
                        <ul class="cm-demo-list">
                            <li><a href="https://doc.exponential.earth/exponential/6/user-manual"><b>User manual 6.x</b><span>for editors and site owners</span></a></li>
                            <li><a href="https://doc.exponential.earth/exponential/6/technical-manual"><b>Technical manual 6.x</b><span>installation, concepts, templates, features, reference</span></a></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/README.md"><b>The installation book</b><span>17 chapters, with Print and Download as PDF</span></a></li>
                            <li><a href="https://doc.exponential.earth/exponential/6/technical-manual/installation"><b>Installation, technical manual 6.x</b><span>the 6.0 installation chapter of the old documentation site</span></a></li>
                        </ul>
                    </section>
                    <section class="cm-demo cm-demo-platform" aria-labelledby="dc-man-old">
                        <p class="dl-kicker">Earlier lines</p>
                        <h3 class="cm-path-title" id="dc-man-old">5.x, 4.x and 3.x</h3>
                        <ul class="cm-demo-list">
                            <li><a href="https://doc.exponential.earth/exponential/5/user-manual"><b>User manual 5.x</b></a>
                                <small><a href="https://doc.exponential.earth/exponential/5/technical-manual">Technical manual 5.x</a></small></li>
                            <li><a href="https://doc.exponential.earth/exponential/4/user-manual"><b>User manual 4.x</b></a>
                                <small><a href="https://doc.exponential.earth/exponential/4/technical-manual">Technical manual 4.x</a></small></li>
                            <li><a href="https://doc.exponential.earth/exponential/user-manual"><b>All user manuals</b><span>4.7 to 4.3 and 3.10 to 3.6</span></a></li>
                            <li><a href="https://doc.exponential.earth/exponential/technical-manual"><b>All technical manuals</b><span>4.7 to 4.3 and 3.10 to 3.6</span></a></li>
                        </ul>
                    </section>
                </div>
            </section>

            {* ---------- the help center ---------- *}
            <section class="dl-section" id="help-center" aria-labelledby="dc-help-title">
                <p class="sc-eyebrow">The same help, in every installation</p>
                <h2 class="dl-h2" id="dc-help-title">The help center at doc.exponential.earth</h2>
                <p class="dl-sub">The documentation ships with Exponential: in an installation of the 6.0.15 line, open Help
                    center from the dashboard of the administration. The public copy is open to everyone, lists every help
                    page by audience and topic, and follows your interface language.</p>
                <ul class="cm-links">
                    <li><a href="https://doc.exponential.earth/exphelp/dashboard"><b>The help center</b><span>How can we help? One search box, filters by audience</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/contents"><b>All help pages</b><span>browse the full list</span></a></li>
                    <li><a href="https://doc.exponential.earth/exponential/frequently-asked-questions"><b>The documentation FAQ</b><span>extensions, distributions, web servers, contributing</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/project/documentation-sources.md"><b>Documentation sources</b><span>where every manual comes from</span></a></li>
                </ul>
            </section>

            {* ---------- upgrade and migrate ---------- *}
            <section class="dl-section cm-migrate" id="upgrade" aria-labelledby="dc-upgrade-title">
                <p class="sc-eyebrow">Moving up, chapter by chapter</p>
                <h2 class="dl-h2" id="dc-upgrade-title">Upgrade and migration guides</h2>
                <p class="cm-migrate-lead">Exponential continues the code base that was called eZ Publish: sites built on
                    3.x, 4.x and 5.x move to Exponential 6, and sites built on eZ Platform or Ibexa move to Exponential
                    Platform or to the Exponential 6 kernel. A 6.0 site follows the same seven update steps every time.</p>
                <div class="cm-migrate-cols">
                    <div class="cm-migrate-box cm-migrate-docs">
                        <p class="dl-kicker">Upgrade <span class="cm-tag cm-tag-free">Free</span></p>
                        <h3 class="cm-path-title">Keep an Exponential site current</h3>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/UPDATE.md">Updating Exponential 6.0</a> <span>the seven steps of every update</span></li>
                            <li><a href="https://doc.exponential.earth/exponential/upgrading">Upgrading</a> <span>from 3.x, 4.x, 5.x or any 6.0.x</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/adopters/migrating/from-an-older-exponential-release.md">From an older release</a> <span>for site owners</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/migrations/README.md">Migrations</a> <span>deploy content and settings changes</span></li>
                        </ul>
                        <a class="dl-btn cm-cta" href="https://doc.exponential.earth/exponential/upgrading">The upgrade guides</a>
                    </div>
                    <div class="cm-migrate-box cm-migrate-docs">
                        <p class="dl-kicker">Migrate <span class="cm-tag cm-tag-free">Free</span></p>
                        <h3 class="cm-path-title">From an eZ Publish or eZ Platform site</h3>
                        <ul class="cm-path-links">
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/help/adopters/migrating/README.md">Migrating to Exponential</a> <span>which path is yours</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/14-migrating-from-4x.md">Migrating from 4.x</a> <span>installation book, chapter 14</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/15-migrating-from-5x-legacy.md">Migrating from 5.x legacy</a> <span>chapter 15</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/16-migrating-from-ez-platform-and-ibexa.md">Migrating from eZ Platform and Ibexa</a> <span>chapter 16</span></li>
                            <li><a href="https://doc.exponential.earth/exphelp/viewer/install/17-migration-reference.md">Migration reference</a> <span>chapter 17</span></li>
                        </ul>
                        <a class="dl-btn cm-cta" href="https://doc.exponential.earth/exphelp/viewer/install/migration/README.md">Migrating to and from Exponential</a>
                    </div>
                </div>
                <p class="dl-note">Rather have it done? 7x, the team that develops Exponential, offers paid upgrades and
                    migrations: see <a href="/about/community#coming-from-ez">Coming from eZ Publish or eZ Platform</a> on the
                    community page.</p>
            </section>

            {* ---------- extensions ---------- *}
            <section class="dl-section" id="extensions" aria-labelledby="dc-ext-title">
                <p class="sc-eyebrow">Add what your site needs</p>
                <h2 class="dl-h2" id="dc-ext-title">Extensions documentation</h2>
                <p class="dl-sub">Write an extension, extend the kernel without changing it, and give your work back so every
                    user can find it.</p>
                <ul class="cm-links">
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/extension-development/README.md"><b>Extension development</b><span>from user to extension developer, in eight parts</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/extension-development/reading-paths.md"><b>Reading paths</b><span>the chapters to read for what you build</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/extension-development/index-of-topics.md"><b>Index of topics</b><span>every subject of the extension book</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/EXTENDING.md"><b>Extending Exponential</b><span>the ways to extend the kernel</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/contribute-extensions-back.md"><b>Contribute extensions back</b><span>share your extension with everyone</span></a></li>
                    <li><a href="/extensions"><b>Extensions directory</b><span>the extensions on this site</span></a></li>
                    <li><a href="https://projects.exponential.earth"><b>Exponential Projects</b><span>extensions, designs and bundles by the community</span></a></li>
                </ul>
            </section>

            {* ---------- the App Store and the package registry (parts/appstore_card.tpl) ---------- *}
            {include uri='design:parts/appstore_card.tpl' compact=true()}

            {* ---------- every child of this folder ---------- *}
            <section class="dl-section" id="all-links" aria-labelledby="dc-links-title">
                <p class="sc-eyebrow">Everything under Documentation</p>
                <h2 class="dl-h2" id="dc-links-title">All documentation links</h2>
                <p class="dl-sub">{$children|count} guides, books, older manuals and other sources kept on exponential.earth,
                    grouped by kind.</p>
                {foreach $groups as $group}
                <section class="cm-group" id="links-{$group.key}" aria-labelledby="dc-group-{$group.key}">
                    <h3 class="cm-group-title" id="dc-group-{$group.key}">{$group.label|wash}</h3>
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
                <section class="cm-group" id="links-more" aria-labelledby="dc-group-more">
                    <h3 class="cm-group-title" id="dc-group-more">More documentation</h3>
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
            <section class="dl-section" id="guide" aria-labelledby="dc-guide-title">
                <h2 class="dl-h2" id="dc-guide-title">The full documentation guide</h2>
                <details class="cm-guide">
                    <summary>Read it in detail: search, the pages for your role, every manual, the help center, the free books and the license</summary>
                    <div class="cm-guide-body">{attribute_view_gui attribute=$node.data_map.description}</div>
                </details>
            </section>
            {/if}
        </div>

        <aside class="cm-side" aria-label="Key sites and quick facts">
            <section class="cm-card" id="key-sites" aria-labelledby="dc-key-title">
                <h2 class="cm-card-title" id="dc-key-title">Key sites</h2>
                <ul class="cm-key">
                    <li><a href="https://doc.exponential.earth/"><b>doc.exponential.earth</b><span>Every manual, in English and German</span></a></li>
                    <li><a href="https://doc.exponential.earth/exphelp/dashboard"><b>The help center</b><span>Help pages by audience and topic</span></a></li>
                    <li><a href="https://share.exponential.earth/learn/exponential"><b>Share Exponential: articles</b><span>How-tos from the community portal</span></a></li>
                    <li><a href="https://ezpedia.exponential.earth/"><b>eZpedia</b><span>The community wiki</span></a></li>
                    <li><a href="https://www.youtube.com/@ExponentialCMSInsights"><b>ExponentialCMSInsights</b><span>Videos on YouTube</span></a></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="dc-facts-title">
                <h2 class="cm-card-title" id="dc-facts-title">Quick facts</h2>
                <dl class="cm-facts">
                    <div><dt>Pages</dt><dd>8,817 in English, the same in German</dd></div>
                    <div><dt>License</dt><dd><a href="https://doc.exponential.earth/exphelp/viewer/help/free-documentation.md">GNU FDL 1.3 or later</a></dd></div>
                    <div><dt>Formats</dt><dd>Print and Download as PDF on every help page</dd></div>
                    <div><dt>Built in</dt><dd>The help center of every 6.0.15 installation</dd></div>
                    <div><dt>Source</dt><dd><a href="https://github.com/se7enxweb/exponential/tree/main/doc">The doc folder on GitHub</a></dd></div>
                </dl>
            </section>
            <section class="cm-card" id="still-stuck" aria-labelledby="dc-stuck-title">
                <h2 class="cm-card-title" id="dc-stuck-title">Still stuck?</h2>
                <ul class="cm-mini">
                    <li><a href="https://doc.exponential.earth/">Search the documentation</a> <span>free, at any hour</span></li>
                    <li><a href="https://share.exponential.earth">Ask in the forums</a> <span>free</span></li>
                    <li><a href="https://t.me/exponentialcms">Telegram</a> <span>the official support channel</span></li>
                    <li><a href="/about/community">The community page</a> <span>every place people meet</span></li>
                    <li><a href="/support">Paid support</a> <span>from 7x or any PHP agency</span></li>
                </ul>
            </section>
            <section class="cm-card" aria-labelledby="dc-improve-title">
                <h2 class="cm-card-title" id="dc-improve-title">Improve the documentation</h2>
                <ul class="cm-mini">
                    <li><a href="https://github.com/se7enxweb/exponential/issues">Report a mistake</a> <span>in the issue tracker</span></li>
                    <li><a href="https://github.com/se7enxweb/exponential/tree/main/doc">Send a pull request</a> <span>the pages are in the repository</span></li>
                    <li><a href="https://doc.exponential.earth/exphelp/viewer/help/community/contributing/contributing-translations.md">Translate</a> <span>the help follows your language</span></li>
                </ul>
            </section>
        </aside>
    </div>
</article>
{undef $children $groups $grouped_ids $more $href $text}
