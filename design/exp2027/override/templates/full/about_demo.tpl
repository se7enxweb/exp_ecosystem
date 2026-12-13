{* Full view of the Demo page (folder node 845, /about/demo; override.ini of the exp siteaccess, [full_about_demo_page]).
   Every word of the page is the node's own content: the name and the short description make the header, the
   description holds one card per public demo (custom tag demo_card, ezxmltags/demo_card.tpl), the comparison table
   and the notes on how the demos work. Headings in the description carry anchor names (demos, compare, how) that the
   jump links below point at. Children of the folder are not listed (they are links to the demos themselves).
   Styles: stylesheets/demo.css (dm-*) on download.css (dl-*) and the --sc-* tokens of stackcompare.css.
   Copy buttons: javascript/copycode.js. 2026-12-12. *}
<article class="dl-page dm-page" id="dm-page">
    <header class="dl-head dm-hero">
        <p class="sc-eyebrow">Try Exponential, free, in your browser</p>
        <h1 class="dl-title">{$node.data_map.name.content|wash}</h1>
        {if $node.data_map.short_description.has_content}
        <div class="dl-lead">{attribute_view_gui attribute=$node.data_map.short_description}</div>
        {/if}
        <nav class="dl-jump dm-jump" aria-label="On this page">
            <a href="#demos">The demos</a>
            <a href="#compare">Compare</a>
            <a href="#how">How the demos work</a>
        </nav>
    </header>
    <div class="dm-content">
        {attribute_view_gui attribute=$node.data_map.description}
    </div>
    {if $node.view_count|gt( 0 )}
    <p class="dm-views">Page views: {$node.view_count}</p>
    {/if}
</article>
