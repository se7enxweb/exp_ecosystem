{* Folder - Full view *}

<div class="border-box">
<div class="border-tl"><div class="border-tr"><div class="border-tc"></div></div></div>
<div class="border-ml"><div class="border-mr"><div class="border-mc float-break">

<div class="content-view-full">
    <div class="class-folder">
        {*
        <div class="attribute-header">
            <h1>{attribute_view_gui attribute=$node.data_map.name}</h1>
        </div>
	*}

        <section id="intro">
            <h1>Welcome to the Exponential Support & Development Network</h1>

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

	    <a href="https://7xWebsites.com/services" class="box-btn">Explore Services</a>
        </section>

    <div class="box-container-support">
        <div class="box-item">
            <img class="image" src="https://cdn-icons-png.flaticon.com/512/1006/1006771.png" alt="Support Icon">
            <h2>Get Exponential Support</h2>
            <p>Expert assistance to resolve technical issues. Reliable support to keep your website running efficiently.</p>
            <a href="https://my.se7enx.com/store/website-support" class="box-btn">Get Support</a>
        </div>
        <div class="box-item">
            <img class="image" src="https://cdn-icons-png.flaticon.com/512/2910/2910791.png" alt="Design Icon">
            <h2>New Website Design</h2>
            <p>Revamp your website with a fresh and modern look. Improve user engagement and aesthetics.</p>
            <a href="https://my.se7enx.com/store/web-design" class="box-btn">Get a New Design</a>
        </div>
        <div class="box-item">
            <img class="image" src="https://cdn-icons-png.flaticon.com/512/1055/1055666.png" alt="Feature Development Icon">
            <h2>Feature Development</h2>
            <p>Add new functionalities and improve user experience with custom feature development.</p>
            <a href="https://my.se7enx.com/store/website-feature-development" class="box-btn">Get New Features</a>
        </div>
        <div class="box-item">
            <img class="image" src="https://cdn-icons-png.flaticon.com/512/747/747310.png" alt="Maintenance Icon">
            <h2>Long-term Maintenance</h2>
            <p>Keep your website secure and updated with ongoing maintenance and on going support services from 7x.</p>
            <a href="https://my.se7enx.com/store/website-support/ongoing-support" class="box-btn">Get Long-term Maintenance</a>
        </div>
        <div class="box-item">
            <img class="image" src="https://cdn-icons-png.flaticon.com/512/609/609803.png" alt="Custom Solutions Icon">
            <h2>Custom Solutions</h2>
            <p>Tailored solutions to meet your business needs. Scalable, flexible, and reliable.</p>
            <a href="https://my.se7enx.com/store/web-development" class="box-btn">Get Customized Solutions</a>
        </div>
	{*
        <div class="box-item">
            <img class="image" src="https://cdn-icons-png.flaticon.com/512/2331/2331942.png" alt="Funding Icon">
            <h2>Open Funding</h2>
            <p>Fund the Exponential development you need. Support new features and improvements.</p>
            <a href="#" class="box-btn">Get Funded</a>
        </div>
	*}
        <div class="box-item">
            <img class="image" src="https://cdn-icons-png.flaticon.com/512/3069/3069161.png" alt="Optimization Icon">
            <h2>Performance Optimization</h2>
            <p>Enhance website speed and efficiency. Optimize for peak performance.</p>
            <a href="https://my.se7enx.com/store/website-support/website-performance-optimization" class="box-btn">Get A Speed Optimization</a>
        </div>
        <div class="box-item">
            <img class="image" src="https://cdn-icons-png.flaticon.com/512/2331/2331942.png" alt="Funding Icon">
            <h2>Give Support, Get supported</h2>
            <p>Fund the Exponential development you need. Support new features and improvements.</p>
            <a href="https://github.com/sponsors/se7enxweb" class="box-btn">Sponsor 7x</a>
        </div>
    </div>
    
{*        <div class="separator"></div> *}
        {* 7x Insert boxes html markup here :: END *}

        {* if $node.object.data_map.show_children.data_int}
            {def $page_limit = 20
                 $classes = array( 'infobox' )
                 $children = array()
                 $children_count = ''}
                 
            {if le( $node.depth, '3')}
                {set $classes=array( 'infobox' )}
            {/if}

            {set $children=fetch_alias( 'children', hash( 'parent_node_id', $node.node_id,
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

        {/if *}
    </div>
</div>

</div></div></div>
<div class="border-bl"><div class="border-br"><div class="border-bc"></div></div></div>
</div>
