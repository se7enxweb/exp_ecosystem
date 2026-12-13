{* Folder - Full view *}

<div class="border-box">
<div class="border-tl"><div class="border-tr"><div class="border-tc"></div></div></div>
<div class="border-ml"><div class="border-mr"><div class="border-mc float-break">

<div class="content-view-full">
    <div class="class-folder">
    {include uri='design:parts/community_banners.tpl'}
    {if $node.object.main_node.data_map.show_children.data_int}
        {def $page_limit = 20
                $classes = array( 'infobox' )
                $children = array()
                $children_count = ''
                $symlink_objects = array( 115211, 118758, 118740, 118744 )
                $symlink_children=array()
                $symlink_children_count=array()}

        {if le( $node.depth, '3')}
        {set $classes=array( 'link', 'infobox' )}
        {/if}

            {set $children=fetch_alias( 'children', hash( 'parent_node_id', $node.object.main_node.node_id,
                                                          'offset', $view_parameters.offset,
                                                          'sort_by', $node.object.main_node.sort_array,
                                                          'class_filter_type', 'exclude',
                                                          'class_filter_array', $classes,
                                                          'limit', $page_limit ) )
                 $children_count=fetch_alias( 'children_count', hash( 'parent_node_id', $node.object.main_node.node_id,
                                                                      'class_filter_type', 'exclude',
                                                                      'class_filter_array', $classes ) )}

            <div class="content-view-children gallery-items-main">
                {foreach $children as $child }
		<div class="content-border-line">
	            {if $symlink_objects|contains( $child.object.contentobject_id )}
                        {node_view_gui view='symlink' content_node=$child}
                    {else}
                        {node_view_gui view='line' content_node=$child}
		    {/if}
		</div>
                {/foreach}
            </div>
            <div class="d-flex justify-content-center mt-4">
                {include name=navigator
                    uri='design:navigator/google.tpl'
                    page_uri=$node.object.main_node.url_alias
                    item_count=$children_count
                    view_parameters=$view_parameters
                    item_limit=$page_limit}
            </div>

        {/if}

{*

#############################
## Additional HP Sections 1
#############################

        {if $node.object.main_node.object.data_map.show_children.data_int}
            {set $page_limit = 9
                 $classes = array( 'link', 'infobox' )
                 $children = array()
                 $children_count = ''
}
                 
            {if le( $node.object.main_node.depth, '3')}
                {set $classes=array( 'link', 'infobox' )}
            {/if}

            {set $symlink_children=fetch_alias( 'children', hash( 'parent_node_id', 65343,
                                                          'offset', $view_parameters.offset,
                                                          'sort_by', array('priority', false() ),
                                                          'class_filter_type', 'exclude',
                                                          'class_filter_array', $classes,
                                                          'limit', $page_limit ) )
                 $symlink_children_count=fetch_alias( 'children_count', hash( 'parent_node_id', $node.object.main_node.node_id,
                                                                      'class_filter_type', 'exclude',
                                                                      'class_filter_array', $classes ) )}

            {set $page_limit = 50
                 $classes = array( 'link', 'infobox' )
                 $children = array()
                 $children_count = ''
		 $root_node_home_page_secion1 = 68855}
                 
            {if le( $node.object.main_node.depth, '3')}
                {set $classes=array( 'link', 'infobox' )}
            {/if}

            {set $children=fetch_alias( 'children', hash( 'parent_node_id', $root_node_home_page_section1,
                                                          'offset', $view_parameters.offset,
                                                          'sort_by', array('priority', true() ),
                                                          'class_filter_type', 'exclude',
                                                          'class_filter_array', $classes,
                                                          'limit', $page_limit ) )
                 $children_count=fetch_alias( 'children_count', hash( 'parent_node_id', $node.object.main_node.node_id,
                                                                      'class_filter_type', 'exclude',
                                                                      'class_filter_array', $classes ) )}

            <div class="content-view-children gallery-items-main">
                {foreach $children as $child}
		{$child.object|attribute(show,1)}
	            {if $symlink_objects|contains( $child.object.contentobject_id )}
                        {node_view_gui view='symlink' content_node=$child}
                    {else}
                        {node_view_gui view='line' content_node=$child}
		    {/if}
                {/foreach}
            </div>

            {include name=navigator
                     uri='design:navigator/google.tpl'
                     page_uri=$node.object.main_node.url_alias
                     item_count=$children_count
                     view_parameters=$view_parameters
                     item_limit=$page_limit}

        {/if}



        {if $node.object.main_node.object.data_map.show_children.data_int}
            <div class="content-view-children gallery-items-main">
                {foreach $children as $child }
	            {if $symlink_objects|contains( $child.object.contentobject_id )}
                        {node_view_gui view='symlink' content_node=$child}
                    {else}
                        {node_view_gui view='line' content_node=$child}
		    {/if}
                {/foreach}
            </div>

            {include name=navigator
                     uri='design:navigator/google.tpl'
                     page_uri=$node.object.main_node.url_alias
                     item_count=$children_count
                     view_parameters=$view_parameters
                     item_limit=$page_limit}

        {/if}

    </div>
</div>

</div></div></div>
<div class="border-bl"><div class="border-br"><div class="border-bc"></div></div></div>
</div>
*}
