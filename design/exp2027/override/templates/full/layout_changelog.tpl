{* Folder - Full view *}
{def $node_view_count_limit=2}
<section class="page-header">
    <div class="container">
        <div class="row justify-content-center text-center">
            <div class="col-lg-8">
                <h1 class="display-4 fw-bold mb-4">
                    <span class="gradient-text">{attribute_view_gui attribute=$node.data_map.name}</span>
                </h1>

                {include uri='design:parts/feed_links.tpl' node_id=$node.node_id mode='body'}

                {if eq( ezini( 'folder', 'SummaryInFullView', 'content.ini' ), 'enabled' )}
                    {if $node.object.data_map.short_description.has_content}
                        <div class="attribute-short lead text-muted">
                            {attribute_view_gui attribute=$node.data_map.short_description}
                        </div>
                    {/if}
                {/if}

                {if $node.object.data_map.description.has_content}
                    <div class="attribute-long lead text-muted">
                        {attribute_view_gui attribute=$node.data_map.description}
                    </div>
                {/if}
            </div>
        </div>
    </div>
</section>

<section class="py-5 changelog-section">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="row align-items-start">
                    <div class="col-lg-8">
                        <div class="card">
                            <div class="card-body align-items-start">
                                <h2 class="h5 mb-3">Recent Updates:</h2>
                                <p class="d-inline-block pb-1 border-bottom border-dark-subtle">
                                    Exponential CMS
                                </p>
                                {def $page_limit = 20
                                    $classes = array( 'infobox' )
                                    $children = array()
                                    $children_count = ''}
                                {if le( $node.depth, '3')}
                                    {set $classes=array( 'infobox' )}
                                {/if}
                                <ul class="d-flex flex-column align-items-start list-none gap-1">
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

                                    {foreach $children as $child}
                                        <li>
                                            <a href="#changelog-entry-{$child.object.id}">{$child.name|wash}</a>
                                        </li>
                                    {/foreach}
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4 sticky-lg-top">
                        <div class="card">
                            <div class="card-body align-items-start">
                                <h2 class="h5 mb-3">Legend:</h2>
                                <ul class="legends-list">
                                    <li>
                                        <span class="changelog-icon added">+</span>
                                        <span>new feature</span>
                                    </li>
                                    <li>
                                        <span class="changelog-icon improved">*</span>
                                        <span>functionality improved</span>
                                    </li>
                                    <li>
                                        <span class="changelog-icon fixed">-</span>
                                        <span>issue resolved</span>
                                    </li>
                                    <li>
                                        <span class="changelog-icon attention">!</span>
                                        <span>pay attention</span>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="col-12 pt-5">
                        {* Children nodes *}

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
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>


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