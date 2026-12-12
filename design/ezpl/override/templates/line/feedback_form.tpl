<div class="mb-4 d-flex align-items-center justify-content-between gap-3 decorative-header">
    <h2 class="h2 mb-0"><a href={$node.url_alias|ezurl}>{$node.name|wash()}</a></h2>

    {if $node.object.data_map.category_image.has_content|eq(true())}
        <div class="category_image">
            {* attribute_view_gui image_class=articlethumbnail href=$node.url_alias|ezurl attribute=$node.data_map.image *}

            {attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$node.data_map.category_image.content.main_node.data_map.image}

            {* $node.data_map.category_image.content.main_node.data_map.image.content.original.url|attribute(show,1) *}
            {* $node.data_map.category_image.content|attribute(show,1) *}
        </div>
    {/if}
</div>
<div class="attribute-short">
    {attribute_view_gui attribute=$node.data_map.description}
</div>