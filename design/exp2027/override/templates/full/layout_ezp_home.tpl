{* Folder - Full view *}

<div class="border-box">
<div class="border-tl"><div class="border-tr"><div class="border-tc"></div></div></div>
<div class="border-ml"><div class="border-mr"><div class="border-mc float-break">

<div class="content-view-full">
    <div class="class-folder">

        {* <div class="attribute-header">
            <h1>{attribute_view_gui attribute=$node.data_map.name}</h1>
        </div> *}

<div class="hero_list owl-carousel">
        <div class="hero-area style-one">
                <div class="container">
                        <div class="row">
                                <div class="col-lg-6">
                                        <div class="hero-content">
                                                <h1>Welcome To Exponential!</h1>
{*
                                                <h5>The Dependable CMS Solution <br class="d-none d-lg-block"> Serving Customers Worldwide</h5>
                                                <p>7x is your reliable IT partner, offering scalable, secure solutions that empower your business. With expert support and tailored services, we ensure your technology works seamlessly.
                                                </p>
*}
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

                                        </div>
                                        <div class="hero-button">
                                                <a href="/about/" class="btn btn-blue">About</a>
                                                <a class="btn btn-outline-white" href="https://se7enx.com/services">Support From 7x <i class="flaticon flaticon-computer"></i></a>
						<a class="btn btn-outline-white" href="https://sponsor.se7enx.com">Sponsor Us <i class="flaticon flaticon-computer"></i></a>
						<a class="btn btn-outline-white" href="https://share.exponential.earth/roadmap">Roadmap <i class="flaticon flaticon-computer"></i></a>
                                        </div>
                                </div>
                        </div>
                </div>
        </div>

<div class="hero-area style-three">
                <div class="container">
                        <div class="row">
                                <div class="col-lg-6">
                                        <div class="hero-content">
                                                <h1>Your Success, Powered by People With Business solutions in {currentdate()|datetime( 'custom', '%Y' )}</h1>
                                                <h2>Real solutions. Human Focus. Decoding Trends through <br class="d-none d-lg-block" /> Passion and People</h2>
						<p>7x delivers our software through the ease of use you have come to expect using GitHub. </p>

    <p>
        At <strong>7x</strong>, we believe technology should serve people — not the other way around. That’s why we’ve dedicated our work to building a smarter, freer, and more flexible future through open source software. Whether you’re a developer, designer, entrepreneur, or enterprise, our mission is to empower your vision with tools that are powerful, intuitive, and fully in your control.
    </p>
    <p>
        We don’t just follow trends — we help you decode them. Our commitment to the open source community ensures transparency, innovation, and security at every level of the stack. With easy access through <a href="https://github.com/se7enxweb/exponential" target="_blank">GitHub</a>, you can deploy, customize, and contribute to our products with confidence.
    </p>
    <p>
        7x proudly maintains the next generation of <strong>Exponential</strong>, an enterprise-grade content management system built to scale with your business. Whether you're launching a startup or transforming a legacy operation, our software adapts to your needs, integrates seamlessly with modern PHP frameworks, and offers unmatched freedom from vendor lock-in.
    </p>
    <p>
        Let’s move forward together — with passion, purpose, and open source at heart. Join our community. Build with us. Lead the web forward.
    </p>
                                        </div>
                                        <div class="hero-button">
                                                <a class="btn btn-blue" href="https://software.se7enx.com">DISCOVER MORE <i class="flaticon flaticon-computer"></i></a>
                                        </div>
                                </div>
                        </div>
                </div>
        </div>

<div class="hero-area style-two">
                <div class="container">
                        <div class="row">
                                <div class="col-lg-6">
                                        <div class="hero-content">
                                                <h1>Buy Performance Hosting Today!</h1>
						<h2>Reliable. Blazing Fast.<br class="d-none d-lg-block"> Hosting That Grows With Your Business.</h2>

                                                <h1>Best Web Hosting For Any Kind Of Business <br class="d-none d-lg-block" /> Performance meets reliablity</h1>
						<p>Hosting + Support + Exponential 6 CMS (Turn key installation).</p>
						<p><strong>Perfect for startups, agencies, and enterprise teams.</strong></p>

    <ul style="list-style: none; padding-left: 0;">
        <li>✅ <strong>All-in-One Package:</strong> Hosting + Exponential 6 CMS + Full Support</li>
        <li>🚀 <strong>High Performance:</strong> Optimized for speed, stability, and PHP 8.6 compatibility out of the box</li>
        <li>🔒 <strong>Secure by Design:</strong> Regular updates, DDoS protection, and daily backups</li>
        <li>🎛️ <strong>Turnkey Deployment:</strong> Your site is ready-to-run — no setup headaches</li>
        <li>🌍 <strong>Global Reach:</strong> Data centers across North America and Europe</li>
        <li>💡 <strong>Expert Support:</strong> Talk to real humans who know Exponential inside out</li>
    </ul>

    <p><strong>Simple pricing starts at just <span style="font-size: 1.2em;">$15/month</span> USD</strong> — with no surprise fees, contracts, or limits.</p>
    
    <p>
        Ready to launch? Choose peace of mind, power, and performance — all in one place.<br>
    </p>
                                        </div>
                                        <div class="hero-button">
                                                <a class="btn btn-blue"
                                                        href="https://se7enx.com/services/website-hosting/entry-level-managed-website-hosting-3-months">DISCOVER MORE <i class="flaticon flaticon-computer"></i></a>
					        <a href="https://my.se7enx.com/" class="btn btn-blue btn-primary mt-3">Get Started Now</a>

                                        </div>
                                </div>
                        </div>
                </div>
        </div>
        <div class="hero-area style-five">
                <div class="container">
                        <div class="row">
                                <div class="col-lg-6">
                                        <div class="hero-content">
                                                <h1>Buy Web Design Services</h1>
						<h2>Launch Your Brand Online with Exponential<br class="d-none d-lg-block"> Custom Design That Sets You Apart</h2>

    <p><strong>Professional, affordable, and tailored to your business goals.</strong></p>

    <ul style="list-style: none; padding-left: 0;">
        <li>🎨 <strong>Custom Designs:</strong> Built uniquely for your brand — no templates or shortcuts</li>
        <li>📱 <strong>Mobile-First:</strong> Fully responsive across all screen sizes and devices</li>
        <li>⚙️ <strong>Powered by Exponential:</strong> Flexible CMS backend with full content control</li>
        <li>🔧 <strong>End-to-End Service:</strong> From wireframes to launch — we handle everything</li>
        <li>🧠 <strong>Consulting Included:</strong> We'll help you map goals, content, and SEO</li>
        <li>💼 <strong>Great for Any Industry:</strong> Small business, agency, nonprofit, enterprise</li>
    </ul>

    <p><strong>Project pricing starts at just <span style="font-size: 1.2em;">$500 to $2500 USD</span></strong> — with transparent quotes and no hidden fees.</p>

    <p>
        Ready to turn your idea into a powerful online presence?
    </p>
                                        </div>
                                        <div class="hero-button">
                                                <a href="https://se7enx.com/contact" class="btn btn-blue btn-primary">Request a Free Consultation</a>
                                                <a class="btn btn-blue" href="https://se7enx.com/services/core-services/basic-web-design">
                                                DISCOVER MORE 
                                                <i class="flaticon flaticon-computer"></i>
                                                </a>
                                        </div>
                                </div>
                        </div>
                </div>
        </div>
        <div class="hero-area style-foure">
                <div class="container">
                        <div class="row">
                                <div class="col-lg-8 col-xl-6">
                                        <div class="hero-content">
                                                <h1>Buy Web Development For Your Website</h1>
						<h2>Scalable, Flexible, Powerful.<br class="d-none d-lg-block"> We Build Features That Grow With You</h2>

    <p><strong>As your business expands, your website should scale effortlessly — and we make that possible.</strong></p>

    <ul style="list-style: none; padding-left: 0;">
        <li>🔄 <strong>Modular Features:</strong> Add new functionality anytime — eCommerce, booking, memberships & more</li>
        <li>📈 <strong>Built to Scale:</strong> Engineered to handle growing traffic, data, and user demand</li>
        <li>🧩 <strong>Custom Integrations:</strong> Connect to CRMs, APIs, and third-party platforms with ease</li>
        <li>🛠️ <strong>Code You Can Trust:</strong> Clean, secure, and maintainable PHP code following best practices</li>
        <li>👥 <strong>User-Centric Design:</strong> We prioritize usability, accessibility, and simplicity</li>
        <li>🚀 <strong>Future-Proof:</strong> Fully compatible with Exponential 6 and modern web standards</li>
    </ul>

    <p><strong>Whether you’re upgrading a legacy site or building from scratch, we deliver custom features that put you in control.</strong></p>

    <p>
        Let’s develop something powerful — together.<br>
    </p>

                                        </div>
                                        <div class="hero-button">
                                                <a href="https://se7enx.com/services" class="btn btn-blue btn-primary mt-3">Start Your Project Today</a>
                                                <a class="btn btn-blue" href="https://se7enx.com/services/core-services/ez-publish-web-development-services">
                                                        DISCOVER MORE 
                                                        <i class="flaticon flaticon-computer"></i>
                                                </a>
                                        </div>
                                </div>
                        </div>
                </div>
        </div>
</div>




        {if $node.object.data_map.show_children.data_int}
            {def $page_limit = 20
                 $classes = array( 'link', 'infobox' )
                 $children = array()
                 $children_count = ''
		 $symlink_objects = array( 115211, 118758, 118740, 118744 )
		 $symlink_children=array()
		 $symlink_children_count=array()}

            {if le( $node.depth, '3')}
                {set $classes=array( 'link', 'infobox' )}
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
		<div class="content-border-line">
	            {if $symlink_objects|contains( $child.object.contentobject_id )}
                        {node_view_gui view='symlink' content_node=$child}
                    {else}
                        {node_view_gui view='line' content_node=$child}
		    {/if}
		</div>
                {/foreach}
            </div>

            {include name=navigator
                     uri='design:navigator/google.tpl'
                     page_uri=$node.url_alias
                     item_count=$children_count
                     view_parameters=$view_parameters
                     item_limit=$page_limit}

        {/if}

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


{*

#############################
## Additional HP Sections 1
#############################

        {if $node.object.data_map.show_children.data_int}
            {set $page_limit = 9
                 $classes = array( 'link', 'infobox' )
                 $children = array()
                 $children_count = ''
}
                 
            {if le( $node.depth, '3')}
                {set $classes=array( 'link', 'infobox' )}
            {/if}

            {set $symlink_children=fetch_alias( 'children', hash( 'parent_node_id', 65343,
                                                          'offset', $view_parameters.offset,
                                                          'sort_by', array('priority', false() ),
                                                          'class_filter_type', 'exclude',
                                                          'class_filter_array', $classes,
                                                          'limit', $page_limit ) )
                 $symlink_children_count=fetch_alias( 'children_count', hash( 'parent_node_id', $node.node_id,
                                                                      'class_filter_type', 'exclude',
                                                                      'class_filter_array', $classes ) )}

            {set $page_limit = 50
                 $classes = array( 'link', 'infobox' )
                 $children = array()
                 $children_count = ''
		 $root_node_home_page_secion1 = 68855}
                 
            {if le( $node.depth, '3')}
                {set $classes=array( 'link', 'infobox' )}
            {/if}

            {set $children=fetch_alias( 'children', hash( 'parent_node_id', $root_node_home_page_section1,
                                                          'offset', $view_parameters.offset,
                                                          'sort_by', array('priority', true() ),
                                                          'class_filter_type', 'exclude',
                                                          'class_filter_array', $classes,
                                                          'limit', $page_limit ) )
                 $children_count=fetch_alias( 'children_count', hash( 'parent_node_id', $node.node_id,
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
                     page_uri=$node.url_alias
                     item_count=$children_count
                     view_parameters=$view_parameters
                     item_limit=$page_limit}

        {/if}



        {if $node.object.data_map.show_children.data_int}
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
                     page_uri=$node.url_alias
                     item_count=$children_count
                     view_parameters=$view_parameters
                     item_limit=$page_limit}

        {/if}

*}

    </div>
</div>

</div></div></div>
<div class="border-bl"><div class="border-br"><div class="border-bc"></div></div></div>
</div>
