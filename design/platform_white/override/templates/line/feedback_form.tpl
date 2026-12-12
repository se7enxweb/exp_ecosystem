{* Feedback form - Line view *}

<div class="content-view-line">
    <div class="class-feedback-form">

        <h2><a href={$node.url_alias|ezurl}>{$node.name|wash()}</a></h2>

        <div class="attribute-short">
                {if $node.object.data_map.category_image.has_content|eq(true())}
                <div class="category_image">
                    {* attribute_view_gui image_class=articlethumbnail href=$node.url_alias|ezurl attribute=$node.data_map.image *}

                    {attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$node.data_map.category_image.content.main_node.data_map.image}
        
                    {* $node.data_map.category_image.content.main_node.data_map.image.content.original.url|attribute(show,1) *}
                    {* $node.data_map.category_image.content|attribute(show,1) *}
                 </div>
                {/if}

                {attribute_view_gui attribute=$node.data_map.description}
        </div>

    </div>
</div>