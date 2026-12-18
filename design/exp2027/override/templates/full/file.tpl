{* File - Full view. The ezwebin template, plus the Tech Deck's facts and its downloads pill on the deck's own page
   (object 6241, /about/exponential-foundation-exponential-tech-deck-2026-q4): parts/techdeck_stats.tpl. *}

<div class="border-box">

<div class="content-view-full">
    <div class="class-file">

    <div class="attribute-header">
        <h1>{$node.name|wash()}</h1>
    </div>

    {if eq( $node.contentobject_id, 6241 )}
        {include uri='design:parts/techdeck_stats.tpl'}
    {/if}

    {if $node.data_map.description.content.is_empty|not}
        <div class="attribute-long">
            {attribute_view_gui attribute=$node.data_map.description}
        </div>
    {/if}

    <div class="attribute-file">
        <p>{attribute_view_gui attribute=$node.data_map.file icon_title=$node.name}</p>
    </div>

    </div>
</div>

</div>
