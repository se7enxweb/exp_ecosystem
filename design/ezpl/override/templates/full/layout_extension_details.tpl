{* Folder - Full view *}
{def $node_view_count_limit=2}
{def $category_name=$node.parent.name
     $category_name_lower=$node.parent.name|downcase|explode(' ')|implode('-')}

{def $packageName=$node.data_map.composer.content|explode('/')[1]
     $packageIdentifier=$node.data_map.composer.content
     $packagistPackage=packagist_stats( $packageIdentifier ).package}
<section class="extension-detail-hero">
    <div class="container">
        <div class="row">
            <div class="col-lg-8">
                <div class="extension-main-info">
                    <div class="d-flex align-items-center">
                        <div class="extension-icon-xl">
                            {attribute_view_gui image_class=original href=$node.url_alias|ezurl attribute=$node.data_map.icon.content.main_node.data_map.image}
                        </div>
                        <div class="extension-details ms-4">
                            <div class="extension-category-badge">
                                <span class="category-label {$category_name_lower}">{$category_name}</span>
                            </div>
                            <h1 class="extension-name">{$node.name}</h1>
                            {* <p class="extension-author">by Graham Brookins</p> *}
                            {* <div class="extension-stats">
                <span class="stat-item"
                    ><i class="bi bi-download"></i> 2.6k downloads
                </span>
                <span class="stat-separator">&bull;</span>
                <span class="stat-item"
                    ><i class="bi bi-calendar3"></i> Updated Sep 25,
                    2025</span
                >
                </div> *}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="extension-content-section py-5">
    <div class="container">
        <div class="row">
            <div class="col-lg-8">
                <div class="content-section mb-5">
                    <h2 class="section-title">Overview</h2>
                    <div class="section-content">
                        <p class="extension-overview">
                            {foreach $packagistPackage.versions|sort|reverse as $index => $version}
                            {if $version.version_normalized}
                                {$version.description}
                                {break}
                            {/if}
                            {/foreach}
			    {*$node.data_map|dump*}
			    {attribute_view_gui attribute=$node.data_map.brief}
   			    {attribute_view_gui attribute=$node.data_map.full}
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="info-panel">
                    <h3 class="info-title">Information</h3>
                    <div class="info-section">
                        {* {$packagistPackage.versions|dump} *}

                        {*
                        <div class="info-row">
                            <span class="info-label">Size</span>
                            <span class="info-value">57.2 KB</span>
                        </div>
                        *}

                        {* {foreach $packagistPackage.versions as $index => $version}
                        {if $version.version_normalized}
                            {$version|dump}
                            {break}
                        {/if}
                        {/foreach} *}

                        <div class="info-row">
                            <span class="info-label">Version</span>
                            <span class="info-value">
                            {foreach $packagistPackage.versions|sort|reverse as $index => $version}
                            {if $version.version_normalized}
                                {$version.version_normalized}
                                {break}
                            {/if}
                            {/foreach}
                            </span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">License</span>
                            <span class="info-value">
                            {foreach $packagistPackage.versions|sort|reverse as $index => $version}
                            {if $version.version_normalized}
                                {$version.license.0}
                                {break}
                            {/if}
                            {/foreach}
                            </span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Updated</span>
                            <span class="info-value">
                            {foreach $packagistPackage.versions|sort|reverse as $index => $version}
                            {if $version.version_normalized}
                                {$version.time|datetime( 'custom', '%Y/%m/%d @ %H:%i' )}
                                {break}
                            {/if}
                            {/foreach}
                            </span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Created</span>
                            <span class="info-value">
                            {$packagistPackage.time|datetime( 'custom', '%Y/%m/%d @ %H:%i' )}
                            </span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Stars</span>
                            <span class="info-value">{$packagistPackage.github_stars}</span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Watchers</span>
                            <span class="info-value">{$packagistPackage.github_watchers}</span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Category</span>
                            <span class="info-value">{$category_name}</span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Composer</span>
                            <span class="info-value package-id">
                                <code id="composer-pkg-id">composer require {$node.data_map.composer.content};</code>
                                <button class="copy-btn" title="Copy Package ID" data-copy-target="#composer-pkg-id">
                                    <i class="bi bi-clipboard"></i>
                                </button>
                            </span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Package ID</span>
                            <span class="info-value package-id">
                                <code id="pkg-id">{$node.data_map.composer.content}</code>
                                <button class="copy-btn" title="Copy Package ID" data-copy-target="#pkg-id">
                                    <i class="bi bi-clipboard"></i>
                                </button>
                            </span>
                        </div>

                        <div class="info-row">
                            <div class="info-value extension-actions-panel">
                                <button class="btn btn-secondary-custom install-btn btn-round w-100" 
                                        title="Copy Package ID" data-copy-target="#composer-pkg-id">
                                    <i class="bi bi-download me-2"></i>&nbsp;Install Extension
                                    {* <a href="javascript:void();">Download Extension</a> *}
                                </button>
                            </div>
                        </div>
                    </div>

                    <div class="info-section mt-4">
                        <h4 class="info-title">Contribute</h4>
                        <div class="info-links">

                        <a href={$node.data_map.external_url.content|ezurl} class="btn btn-tertiary-custom btn-round w-100 mb-3">
                        <i class="bi bi-box-arrow-up-right me-2"></i>Package Details</a>

                        <a href="https://support.exponential.earth/org/7x/{$packageName}"
                            class="btn btn-gradient btn-round w-100 mb-3">
                            <i class="bi bi-heart-fill me-2"></i>Support this extension
                        </a>
                        <a href="{$packagistPackage.repository}"
                            class="btn btn-gradient btn-round w-100 mb-3">
                            <i class="bi bi-github me-2"></i>Source code @ GitHub
                        </a>
                        <a href="https://extension.exponential.earth/org/se7enxweb/{$packageName}"
                            class="btn btn-gradient btn-round w-100 mb-3">
                            <i class="bi bi-globe me-2"></i>Contribute to the project
                        </a>

                        {* <a href="mailto:support@exponential.earth?subject=Report Extension {$node.name|urlencode} Issue"
                            target="_blank" class="btn btn-quaternary-custom"><i
                                class="bi bi-flag-fill me-2"></i>Report this extension
                        </a> *}
                        {* <a
                            href="../index.html"
                            target="_blank"
                            class="btn btn-tertiary-custom"
                            ><i class="bi bi-box-arrow-up-right me-2"></i>Project
                            website </a
                            >
                            *}{* <a
                            href="https://github.com/Exponential -app/Exponential .ShortTermReminder"
                            target="_blank"
                            class="btn btn-tertiary-custom"
                            ><i class="bi bi-git me-2"></i>Source code </a
                            > *}{* <a
                            href="https://www.nuget.org/packages/Exponential .ShortTermReminder/0.5.1/license"
                            target="_blank"
                            class="btn btn-tertiary-custom"
                            ><i class="bi bi-file-text me-2"></i>License </a
                            > *}
                        </div>
                    </div>
                </div>
            </div>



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
</section>