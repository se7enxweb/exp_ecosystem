<section class="py-5">
    {def $node_view_count_limit=2}

    {* Header with category image and title *}
    <div class="mb-4 d-flex align-items-center justify-content-between gap-3 decorative-header">
        <h1 class="h2 mb-0">{attribute_view_gui attribute=$node.data_map.name}</h1>
        {if $node.object.data_map.category_image.has_content|eq(true())}
            <div class="category_image {$node.url}">
                {attribute_view_gui image_class=original href=$node.url_alias|ezurl attribute=$node.data_map.category_image.content.main_node.data_map.image}
            </div>
        {else}
            {def $category_image=fetch( 'content', 'node', hash( 'node_id', 69090 ) )}
            <div class="category_image {$node.url|explode('/')|implode('-')}">
                {if and( $category_image, is_set( $category_image.data_map.image ) )}{attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$category_image.data_map.image}{/if}
            </div>
        {/if}
    </div>

    {* RSS and Atom links of folders that have their own feeds (parts/feed_links.tpl; nothing for the others) *}
    {include uri='design:parts/feed_links.tpl' node_id=$node.node_id mode='body'}

    {* Short description / summary *}
    {if eq( ezini( 'folder', 'SummaryInFullView', 'content.ini' ), 'enabled' )}
        {if $node.object.data_map.short_description.has_content}
            <div class="mb-3 text-muted attribute-short">
                {attribute_view_gui attribute=$node.data_map.short_description}
            </div>
        {/if}
    {/if}

    {* Full description *}
    {if $node.object.data_map.description.has_content}
        <div class="mb-4 attribute-long">
            {attribute_view_gui attribute=$node.data_map.description}
        </div>
    {/if}

    {* Children nodes *}
    {if $node.object.data_map.show_children.data_int}
        {def $page_limit = 20
                 $classes = array( 'infobox' )
                 $children = array()
                 $children_count = ''}
        {if le( $node.depth, '3')}
            {set $classes=array( 'infobox' )}
        {/if}

        {set $children=fetch_alias( 'children', hash(
                'parent_node_id', $node.object.main_node.node_id,
                'offset', $view_parameters.offset,
                'sort_by', $node.sort_array,
                'class_filter_type', 'exclude',
                'class_filter_array', $classes,
                'limit', $page_limit
            ))}

        {set $children_count=fetch_alias( 'children_count', hash(
                'parent_node_id', $node.node_id,
                'class_filter_type', 'exclude',
                'class_filter_array', $classes
            ))}

        {foreach $children as $key => $child}
            <div class="mb-4">
                {node_view_gui view='line' content_node=$child index=$key}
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

    {* Footer with page views *}
    {if $node.view_count|ge( $node_view_count_limit )}
        <div class="mt-4 d-flex justify-content-end gap-3">
            <div class="decorative-header">
                Page Views: {$node.view_count}
            </div>
        </div>
    {/if}

</section>