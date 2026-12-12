{def $node_view_count_limit=2}

{* Header: title + category image *}
<div class="mb-4 d-flex align-items-center justify-content-between gap-3 decorative-header">
    <h2 class="h3 mb-0">
        <a href={$node.object.main_node.url_alias|ezurl} class="text-decoration-none">
            {attribute_view_gui attribute=$node.data_map.name}
        </a>
    </h2>

    {if $node.object.data_map.category_image.has_content|eq(true())}
        <div class="category_image {$node.url}">
            {attribute_view_gui image_class=original href=$node.url_alias|ezurl attribute=$node.data_map.category_image.content.main_node.data_map.image}
        </div>
    {else}
        {def $category_image=fetch('content', 'node', hash('node_id', 69090))}
        <div class="category_image {$node.url|explode('/')|implode('-')}">
            {if and( $category_image, is_set( $category_image.data_map.image ) )}{attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$category_image.data_map.image}{/if}
        </div>
    {/if}
</div>

{* Short description *}
{section show=$node.data_map.short_description.content.is_empty|not}
    <div class="text-muted mb-2 attribute-short">
        {attribute_view_gui attribute=$node.data_map.short_description}
    </div>
{/section}

{* Full description *}
{* section show=$node.data_map.description.content.is_empty|not}
    <div class="text-muted mb-2 attribute-short">
        {attribute_view_gui attribute=$node.data_map.description}
    </div>
{/section *}


    {* Children nodes *}
    {if $node.object.data_map.show_children.data_int}
        {def $page_limit = 20
                 $classes = array( 'article' )
                 $children = array()
                 $children_count = ''}
        {if le( $node.depth, '3')}
            {set $classes=array( 'article' )}
        {/if}

        {set $children=fetch_alias( 'children', hash(
                'parent_node_id', $node.object.main_node.node_id,
                'offset', $view_parameters.offset,
                'sort_by', $node.sort_array,
                'class_filter_type', 'include',
                'class_filter_array', $classes,
                'limit', $page_limit,
                'depth', 4
            ))}

        {set $children_count=fetch_alias( 'children_count', hash(
                'parent_node_id', $node.object.main_node..node_id,
                'class_filter_type', 'include',
                'class_filter_array', $classes,
                'depth', 4
            ))}

        {foreach $children as $child}
            <div class="mb-4">
                {node_view_gui view='line' content_node=$child}
            </div>
        {/foreach}

        <div class="d-flex justify-content-center mt-4">
            {include name=navigator
                    uri='design:navigator/google.tpl'
                    page_uri=$node.url_alias
                    item_count=$children_count
                    view_parameters=$view_parameters
                    item_limit=$page_limit}
        </div>
    {/if}


{* Page views (if applicable) *}
{if and(true()|eq(false()), $node.view_count|ge($node_view_count_limit))}
    <div class="text-muted small mt-2 attribute-footer">
        {def $popular_nodes=fetch('content', 'view_top_list',
                hash('class_id', 2, 'limit', 2, 'offset', 0))}
        {foreach $popular_nodes as $popular_node}
            {$popular_node.name|wash} <br />
        {/foreach}
        Page Views: {$node.view_count}
    </div>
{/if}