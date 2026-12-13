{* Layout - Status - Full view *}

{def $contact_form_node_id=95
     $banner=fetch('content', 'node', hash( 'node_id', $node.data_map.image.content.main_node.node_id ))}

{* include uri='design:parts/path_node.tpl' node=$node view="Status" *}

{* include uri='design:parts/path_node.tpl' node=$node label="Contact Us" desc="Contact Tetra Web Systems Today! Get the answers you want fast!" *}

<div class="contact-area style-three inner">
	<div class="container">
		<div class="row add-white-bg {* align-items-center *}">
			<div class="col-lg-8 col-md-12">
				{if is_object($banner)}
					<div class="blog-details-thumb-alt">
						<img src={$banner.data_map.image.content.original.url|ezurl()} alt="{$banner.data_map.image.content.original.alternative_text}">
					</div>
				{/if}
                <div class="single-contact-box">
					<div class="attribute-header top">
						<h1><i class="fas fa-network-wired"></i> Status Center {* attribute_view_gui attribute=$node.data_map.name *}</h1>
					</div>

					{if eq( ezini( 'folder', 'SummaryInFullView', 'content.ini' ), 'enabled' )}
						{if $node.object.data_map.short_description.has_content}
							<div class="attribute-short">
								{attribute_view_gui attribute=$node.data_map.short_description}
							</div>
						{/if}
					{/if}

                {def $page_limit = 20
                 $classes = array( 'infobox' )
                 $children = array()
                 $children_count = ''
			     $rand=false()
			     $banner_node_id=875}

            {set $children=fetch_alias( 'children', hash( 'parent_node_id', $banner_node_id,
                            'offset', $view_parameters.offset,
                            'sort_by', $node.sort_array,
                            'class_filter_type', 'exclude',
                            'class_filter_array', $classes,
			                'depth', 4,
                            'limit', $page_limit ) )
                  $children_count=fetch_alias( 'children_count', hash( 'parent_node_id', $banner_node_id,
                            'class_filter_type', 'exclude',
                            'class_filter_array', $classes,
			                'depth', 4 ) )}
			    <div>                {* <div class="content-view-children gallery-items-main"> *}
			    {if $children_count|le( 0 )}
			    {else}
                    <h3><i class="fas fa-bullhorn"></i></h3>
                        {set-block scope=root variable=cache_ttl}0{/set-block}
                        {set $rand=rand( 0, $children_count|sub(1) )}
                        {set $children=array( $children[ $rand ] )}
                        {foreach $children as $child}
                            {node_view_gui view='banner' content_node=$child}
                        {/foreach}
                {/if}
                </div>

                <div class="separator"></div>
   
                {if $node.object.data_map.description.has_content}
	            <div class="attribute-long">
        		 {attribute_view_gui attribute=$node.data_map.description}
                </div>
                {/if}

                <script>
                {literal}
                    async function checkServersAreOnline() {
                        const ip1 ='exponential.earth';
                        const ip2 = 'exponential.doc.exponential.earth';
                        const ip3 = 'share.exponential.earth';
                        const ip4 = 'ezpedia.exponential.earth';
                        const ip5 = 'github.com';
                        const ip6 = 'packagist.org';
                        const status1Div = document.getElementById("server1-status");
                        const status2Div = document.getElementById("server2-status");
                        const status3Div = document.getElementById("server3-status");
                        const status4Div = document.getElementById("server4-status");
                        const status5Div = document.getElementById("server5-status");
                        const status6Div = document.getElementById("server6-status");
			
                        status1Div.innerHTML = "<i class='fas fa-spinner fa-spin'></i> Checking...";
                        status2Div.innerHTML = "<i class='fas fa-spinner fa-spin'></i> Checking...";
                        status3Div.innerHTML = "<i class='fas fa-spinner fa-spin'></i> Checking...";
			status4Div.innerHTML = "<i class='fas fa-spinner fa-spin'></i> Checking...";
			status5Div.innerHTML = "<i class='fas fa-spinner fa-spin'></i> Checking...";
			status6Div.innerHTML = "<i class='fas fa-spinner fa-spin'></i> Checking...";

                        try {
                            const response1 = await fetch(`https://api.allorigins.win/raw?url=http://ip-api.com/json/${ip1}`);
                            const data1 = await response1.json();

                            if (data1.status === "fail") {
                                throw new Error("Invalid IP");
                            }
                            status1Div.innerHTML = `<i class='fas fa-check-circle' style='color: green;'></i> Online`;
                            status1Div.className = "server-status online";

                        } catch (error) {
                            status1Div.innerHTML = "<i class='fas fa-times-circle' style='color: red;'></i> Offline";
                            status1Div.className = "server-status offline";
                        }
                        try {
                            const response2 = await fetch(`https://api.allorigins.win/raw?url=http://ip-api.com/json/${ip2}`);
                            const data2 = await response2.json();

                            if (data2.status === "fail") {
                                throw new Error("Invalid IP");
                            }

                            status2Div.innerHTML = `<i class='fas fa-check-circle' style='color: green;'></i> Online`;
                            status2Div.className = "server-status online";

                        } catch (error) {
                            status2Div.innerHTML = "<i class='fas fa-times-circle' style='color: red;'></i> Offline";
                            status2Div.className = "server-status offline";
                        }
                        try {
                            const response3= await fetch(`https://api.allorigins.win/raw?url=http://ip-api.com/json/${ip3}`);
                            const data3 = await response3.json();

                            if (data3.status === "fail") {
                                throw new Error("Invalid IP");
                            }

                            status3Div.innerHTML = `<i class='fas fa-check-circle' style='color: green;'></i> Online`;
                            status3Div.className = "server-status online";

                        } catch (error) {
                            status3Div.innerHTML = "<i class='fas fa-times-circle' style='color: red;'></i> Offline";
                            status3Div.className = "server-status offline";
                        }
                        try {
                            const response4= await fetch(`https://api.allorigins.win/raw?url=http://ip-api.com/json/${ip4}`);
                            const data4 = await response4.json();

                            if (data4.status === "fail") {
                                throw new Error("Invalid IP");
                            }

                            status4Div.innerHTML = `<i class='fas fa-check-circle' style='color: green;'></i> Online`;
                            status4Div.className = "server-status online";

                        } catch (error) {
                            status4Div.innerHTML = "<i class='fas fa-times-circle' style='color: red;'></i> Offline";
                            status4Div.className = "server-status offline";
                        }
                        try {
                            const response5= await fetch(`https://api.allorigins.win/raw?url=http://ip-api.com/json/${ip5}`);
                            const data5 = await response5.json();

                            if (data5.status === "fail") {
                                throw new Error("Invalid IP");
                            }

                            status5Div.innerHTML = `<i class='fas fa-check-circle' style='color: green;'></i> Online`;
                            status5Div.className = "server-status online";

                        } catch (error) {
                            status5Div.innerHTML = "<i class='fas fa-times-circle' style='color: red;'></i> Offline";
                            status5Div.className = "server-status offline";
                        }
                        try {
                            const response6= await fetch(`https://api.allorigins.win/raw?url=http://ip-api.com/json/${ip6}`);
                            const data6 = await response6.json();

                            if (data6.status === "fail") {
                                throw new Error("Invalid IP");
                            }

                            status6Div.innerHTML = `<i class='fas fa-check-circle' style='color: green;'></i> Online`;
                            status6Div.className = "server-status online";

                        } catch (error) {
                            status6Div.innerHTML = "<i class='fas fa-times-circle' style='color: red;'></i> Offline";
                            status6Div.className = "server-status offline";
                        }
			
                    }
                    document.addEventListener('DOMContentLoaded', function() {
                        checkServersAreOnline();
                    }, false);
                {/literal}
                </script>
                <div class="box-container">
                    <!-- Server Status Section -->
                    <section class="server-container">
                    <div class="server">
                        <i class="fa-solid fa-server"></i>
                        <div class="server-details">
                            <div class="server-name">exponential.earth Project Website</div>
                            <div id="server1-status" class="server-status online">Online</div>
                            {* <div class="input-container"></div> *}
                        </div>
                    </div>

                    <div class="server">
                        <i class="fa-solid fa-server"></i>
                        <div class="server-details">
                            <div class="server-name">exponential.doc.exponential.earth Documentation Website</div>
                            <div id="server2-status" class="server-status online">Online</div>
                            {* <div class="input-container"></div> *}
                        </div>
                    </div>

                    <div class="server">
                        <i class="fa-solid fa-server"></i>
                        <div class="server-details">
                            <div class="server-name">Share.exponential.earth Community Website</div>
                            <div id="server3-status" class="server-status online">Online</div>
                            {* <div class="input-container"></div> *}
                        </div>
                    </div>

                    <div class="server">
                        <i class="fa-solid fa-server"></i>
                        <div class="server-details">
                            <div class="server-name">eZpedia.exponential.earth Wiki Website</div>
                            <div id="server4-status" class="server-status online">Online</div>
                            {* <div class="input-container"></div> *}
                        </div>
                    </div>

                    <div class="server">
                        <i class="fa-solid fa-server"></i>
                        <div class="server-details">
                            <div class="server-name">GitHub Repositories for Project</div>
                            <div id="server5-status" class="server-status online">Online</div>
                            {* <div class="input-container"></div> *}
                        </div>
                    </div>
                    <div class="server">
                        <i class="fa-solid fa-server"></i>
                        <div class="server-details">
                            <div class="server-name">Composer Packages for Project</div>
                            <div id="server6-status" class="server-status online">Online</div>
                            {* <div class="input-container"></div> *}
                        </div>
                    </div>

		    </section>
                </div>

                <div class="separator"></div>

                    {* <div class="content-below">
                    <h2><i class="fas fa-cogs"></i> Other Features Coming Soon...</h2>
                    </div> *}

                    <div class="box-container check-status">
                        <h2><i class="fas fa-search"></i> Check Server Status</h2>
                        <div class="input-container input">
                            <input type="text" id="serverIP" placeholder="Enter Domain Name or IP Address" autocomplete="on" onkeyup="if (event.keyCode === 13) checkServer()">
                        </div>
                        <div class="input-container button">
                            <button onclick="checkServer()"><i class="fas fa-play"></i> Check</button>
                        </div>
                        <div id="display-status" class="display-status">
                            <i class="fas fa-cogs" style="color: #007bff;"></i> <span> Waiting for input...</span>
                        </div>
                        <div id="status-details"></div>
                    </div>

                    <script>
                    {literal}
                        async function checkServer() {
                            const ip = document.getElementById("serverIP").value.trim();
                            if (!ip) {
                                alert("Please enter a valid IP address.");
                                return;
                            }

                            const statusDiv = document.getElementById("display-status");
                            const detailsDiv = document.getElementById("status-details");
                            statusDiv.innerHTML = "<i class='fas fa-spinner fa-spin'></i> Checking...";
                            detailsDiv.innerHTML = "";

                            try {
                                const response = await fetch(`https://api.allorigins.win/raw?url=http://ip-api.com/json/${ip}`);
                                const data = await response.json();

                                if (data.status === "fail") {
                                    throw new Error("Invalid IP");
                                }

                                statusDiv.innerHTML = `<i class='fas fa-check-circle' style='color: green;'></i> <span class='online'> Server is Online</span>`;
                                statusDiv.className = "status online";

                                detailsDiv.innerHTML = `
                                    <div class="section">
                                        <h3><i class='fas fa-server'></i> Server Details</h3>
                                        <p><strong>IP Address:</strong> ${data.query}</p>
                                        <p><strong>Country:</strong> ${data.country} (${data.countryCode})</p>
                                        <p><strong>Region:</strong> ${data.regionName}</p>
                                        <p><strong>City:</strong> ${data.city}</p>
                                        <p><strong>ISP:</strong> ${data.isp}</p>
                                        <p><strong>Organization:</strong> ${data.org || "N/A"}</p>
                                    </div>
                                `;
                            } catch (error) {
                                statusDiv.innerHTML = "<i class='fas fa-times-circle' style='color: red;'></i> Invalid IP Address";
                                statusDiv.className = "status offline";
                                detailsDiv.innerHTML = "<p>Could not retrieve server details.</p>";
                            }
                        }
                    {/literal}
                    </script>

                    {if $node.object.data_map.show_children.data_int}
                        {def $page_limit = 20
                             $classes = array( 'infobox' )
                             $children = array()
                             $children_count = ''
			                 $status_node_id=708}

                        {* if le( $node.depth, '3')}
                            {set $classes=array( 'infobox' )}
                        {/if *}

                        {set $children=fetch_alias( 'children', hash( 'parent_node_id', $status_node_id,
                            'offset', $view_parameters.offset,
                            'sort_by', $node.sort_array,
                            'class_filter_type', 'exclude',
                            'class_filter_array', $classes,
			                'depth', 4,
                            'limit', $page_limit ) )
                            $children_count=fetch_alias( 'children_count', hash( 'parent_node_id', $status_node_id,
                            'class_filter_type', 'exclude',
                            'class_filter_array', $classes ),
			                'depth', 4 )}
                        
                        <div class="separator"></div>

                        <div class="box-container">
                        <div class="attribute-header outages">
                          <h2><i class="fas fa-exclamation-triangle"></i> Outages</h2>
                        </div>
				
                        <div class="content-view-children gallery-items-main">
                        {if $children_count|le( 0 )}
                            <div class="content-view-line">
                                <div class="class-article float-break">
                                <p>No outages reported.</p>
                                </div>
                            </div>
                        {else}
                            {foreach $children as $child }
                                {node_view_gui view='line' content_node=$child}
                            {/foreach}
                        {/if}
                        </div>

                        {include name=navigator
                            uri='design:navigator/google.tpl'
                            page_uri=$node.url_alias
                            item_count=$children_count
                            view_parameters=$view_parameters
                            item_limit=$page_limit}

                        </div>
                        
                       {def $page_limit = 20
                            $classes = array( 'infobox' )
                            $children = array()
                            $children_count = ''
			                $upcomming_node_id=707}

                        {* if le( $node.depth, '3')}
                            {set $classes=array( 'infobox' )}
                        {/if *}

                        {set $children=fetch_alias( 'children', hash( 'parent_node_id', $upcomming_node_id,
                            'offset', $view_parameters.offset,
                            'sort_by', $node.sort_array,
                            'class_filter_type', 'exclude',
                            'class_filter_array', $classes,
			                'depth', 4,
                            'limit', $page_limit ) )
                            $children_count=fetch_alias( 'children_count', hash( 'parent_node_id', $upcomming_node_id,
                            'class_filter_type', 'exclude',
                            'class_filter_array', $classes ),
                            'depth', 4 )}

                        <div class="separator"></div>

                        <div class="box-container">
                        <div class="attribute-header scheduled">
                          <h2><i class="fas fa-tools"></i> Scheduled Maintenance</h2>
                        </div>

                        <div class="content-view-children gallery-items-main">
                        {if $children_count|le( 0 )}
                        <div class="content-view-line">
                            <div class="class-article float-break">
                            <p>No maintenence is currently scheduled.</p>
                            </div>
                            </div>
                        {else}
                            {foreach $children as $child }
                                {node_view_gui view='line' content_node=$child}
                            {/foreach}
                        {/if}
                        </div>

                        {include name=navigator
                            uri='design:navigator/google.tpl'
                            page_uri=$node.url_alias
                            item_count=$children_count
                            view_parameters=$view_parameters
                            item_limit=$page_limit}

                    {/if}
                    </div>

                    <div class="separator"></div>

                    <div class="box-container">
                    <div class="attribute-header scheduled">
                      <h2><i class="fas fa-bullhorn"></i> Experiencing Issues?</h2>
                    </div>

                    <div class="content-view-children gallery-items-main">
                    <div class="content-view-line">
                        <div class="class-article float-break">
                            <p>Experiencing issues? Report your outage <a href="https://exponential.se7enx.com/about/contact-us" target="_blank">on our Contact Form</a>.</p>
                        </div>
                    </div>
                    </div>
                </div>
                <div class="separator"></div>
		</div>
	</div>
</div>

{* include uri='design:parts/brand.tpl' *}
