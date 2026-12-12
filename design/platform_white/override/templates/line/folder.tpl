{* Folder - Line view *}

<div class="content-view-line">
    <div class="class-folder">
        {if $node.object.data_map.category_image.has_content|eq(true())}
            <div class="category_image {$node.url|explode('/')|implode('-')}">
                {attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$node.data_map.category_image.content.main_node.data_map.image}

                {* $node.data_map.category_image.content.main_node.data_map.image.content.original.url|attribute(show,1) *}
                {* $node.data_map.category_image.content|attribute(show,1) *}
            </div>
        {else}
            {def $category_image=fetch( 'content', 'node', hash( 'node_id', 69090 ) )}
            <div class="category_image {$node.url|explode('/')|implode('-')}">
                {if and( $category_image, is_set( $category_image.data_map.image ) )}{attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$category_image.data_map.image}{/if}

                {* $node.data_map.category_image.content.main_node.data_map.image.content.original.url|attribute(show,1) *}
                {* $node.data_map.category_image.content|attribute(show,1) *}
            </div>
        {/if}

        <h2><a href={$node.url_alias|ezurl}>{$node.data_map.name.content|wash()}</a></h2>

       {section show=$node.data_map.short_description.content.is_empty|not}
        <div class="attribute-short">
        {attribute_view_gui attribute=$node.data_map.short_description}
        </div>
       {/section}

       {* section show=$node.data_map.description.content.is_empty|not}
        <div class="attribute-short">
        {attribute_view_gui attribute=$node.data_map.description}
        </div>
       {/section *}

{*
        <div class="attribute-link">
            <p><a href={$node.url_alias|ezurl}>{"View list"|i18n("design/base")}</a></p>
        </div>
*}
    </div>
</div>
