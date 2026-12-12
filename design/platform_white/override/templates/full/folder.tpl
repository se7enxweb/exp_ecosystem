{* Folder - Full view *}

{def $node_view_count_limit=2}

<div class="border-box">
<div class="border-tl"><div class="border-tr"><div class="border-tc"></div></div></div>
<div class="border-ml"><div class="border-mr"><div class="border-mc float-break">

<div class="content-view-full">
    <div class="class-folder">

        <div class="attribute-header">
            {if $node.object.data_map.category_image.has_content|eq(true())}
                <div class="category_image {$node.url}">
                    {* attribute_view_gui image_class=articlethumbnail href=$node.url_alias|ezurl attribute=$node.data_map.image *}

                    {attribute_view_gui image_class=original href=$node.url_alias|ezurl attribute=$node.data_map.category_image.content.main_node.data_map.image}
        
                    {* $node.data_map.category_image.content.main_node.data_map.image.content.original.url|attribute(show,1) *}
                    {* $node.data_map.category_image.content|attribute(show,1) *}
                 </div>
            {else}
                {def $category_image=fetch( 'content', 'node', hash( 'node_id', 69090 ) )}
                <div class="category_image {$node.url|explode('/')|implode('-')}">
                    {if and( $category_image, is_set( $category_image.data_map.image ) )}{attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$category_image.data_map.image}{/if}
                </div>
            {/if}
            <h1>{attribute_view_gui attribute=$node.data_map.name}</h1>
        </div>

        {if eq( ezini( 'folder', 'SummaryInFullView', 'content.ini' ), 'enabled' )}
            {if $node.object.data_map.short_description.has_content}
                <div class="attribute-short">
                    {attribute_view_gui attribute=$node.data_map.short_description}
                </div>
            {/if}
        {/if}

        {if $node.object.data_map.description.has_content}
            <div class="attribute-long">
                {attribute_view_gui attribute=$node.data_map.description}
            </div>
        {/if}

        {if $node.object.data_map.show_children.data_int}
            {def $page_limit = 20
                 $classes = array( 'infobox' )
                 $children = array()
                 $children_count = ''}
                 
            {if le( $node.depth, '3')}
                {set $classes=array( 'infobox' )}
            {/if}

            {set $children=fetch_alias( 'children', hash( 'parent_node_id', $node.object.main_node.node_id,
                                                          'offset', $view_parameters.offset,
                                                          'sort_by', $node.sort_array,
                                                          'class_filter_type', 'exclude',
                                                          'class_filter_array', $classes,
                                                          'limit', $page_limit ) )
                 $children_count=fetch_alias( 'children_count', hash( 'parent_node_id', $node.node_id,
                                                                      'class_filter_type', 'exclude',
                                                                      'class_filter_array', $classes ) )}

            <div class="content-view-children gallery-items-main">
                {foreach $children as $child }
                    {node_view_gui view='line' content_node=$child}
                {/foreach}
            </div>

            {include name=navigator
                     uri='design:navigator/google.tpl'
                     page_uri=$node.url_alias
                     item_count=$children_count
                     view_parameters=$view_parameters
                     item_limit=$page_limit}

        {/if}

	{if $node.view_count|ge( $node_view_count_limit )}
        <div class="attribute-footer">
            {* def $popular_nodes=fetch( 'content', 'view_top_list',
                                       hash( 'class_id',  2,
                                             'limit',    2,
                                             'offset',    0 ) )}
                {foreach $popular_nodes as $popular_node}
                    {$popular_node.name|wash} <br />
                {/foreach *}

                Page Views: {$node.view_count}
        </div>
        {/if}
    </div>
</div>

</div></div></div>
<div class="border-bl"><div class="border-br"><div class="border-bc"></div></div></div>
</div>
