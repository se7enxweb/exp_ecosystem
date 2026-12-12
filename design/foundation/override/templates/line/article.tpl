<div class="mb-4 d-flex align-items-center justify-content-between gap-3 decorative-header">
    <h2 class="h3 mb-0"><a href={$node.url_alias|ezurl}>{$node.data_map.title.content|wash}</a></h2>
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
        </div>
    {/if}
</div>

{* section show=$node.data_map.image.has_content}
    {if $node.object.data_map.category_image.has_content|eq(true())}
        <div class="category_image">
            {attribute_view_gui image_class=articlethumbnail href=$node.url_alias|ezurl attribute=$node.data_map.category_image.content.main_node.data_map.image}

        </div>
    {/if}
{/section *}

{* section show=$node.data_map.intro.content.is_empty|not}
    <div class="attribute-short">
        {attribute_view_gui attribute=$node.data_map.intro}
    </div>
{/section *}

{* section show=$node.data_map.body.content.is_empty|not}
    <div class="attribute-short">
        {attribute_view_gui attribute=$node.data_map.body}
    </div>
{/section *}