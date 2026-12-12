{* Article - Line view *}

<div class="content-view-line">
    <div class="class-article float-break">

    <h2><a href={$node.url_alias|ezurl}>{$node.data_map.title.content|wash}</a></h2>

    {section show=$node.data_map.image.has_content}
        {* <div class="attribute-image"> *}
            {if $node.object.data_map.category_image.has_content|eq(true())}
                <div class="category_image">
                    {* attribute_view_gui image_class=articlethumbnail href=$node.url_alias|ezurl attribute=$node.data_map.image *}

                    {attribute_view_gui image_class=articlethumbnail href=$node.url_alias|ezurl attribute=$node.data_map.category_image.content.main_node.data_map.image}
        
                    {* $node.data_map.category_image.content.main_node.data_map.image.content.original.url|attribute(show,1) *}
                    {* $node.data_map.category_image.content|attribute(show,1) *}
                 </div>
            {/if}
        {* </div> *}
    {/section}

    {section show=$node.data_map.intro.content.is_empty|not}
    <div class="attribute-short">
        {attribute_view_gui attribute=$node.data_map.intro}
    </div>
    {/section}

    {* section show=$node.data_map.body.content.is_empty|not}
    <div class="attribute-short">
        {attribute_view_gui attribute=$node.data_map.body}
    </div>
    {/section *}

    </div>
</div>
