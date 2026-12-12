{* Extensions Layout / Folder - Full view *}
{def $node_view_count_limit=2}

<section class="extensions-hero">
    <div class="container">
    <div class="row justify-content-center text-center">
        <div class="col-lg-8">
        <h1 class="display-4 fw-bold mb-4">
            Exponential
            <span class="gradient-text">Extensions</span>
        </h1>
        <p class="lead text-muted">
            Extend Exponential's capabilities with powerful extensions
            created by our community. Find tools for productivity, automation,
            AI integration, and more.
        </p>
        </div>
    </div>
    </div>
</section>

<section class="search-section py-4">
    <div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-8">
        <div class="search-container">
            <div class="search-box">
            <i class="bi bi-search search-icon"></i>
            <input
                type="text"
                class="search-input"
                placeholder="Search extensions..."
                value=""
            />
            <button class="search-clear" aria-label="Clear search" style="display:none;">&#x2715;</button>
            </div>
        </div>
        </div>
    </div>
    <div class="row justify-content-center mt-4">
        <div class="col-lg-10">
        <div class="filter-tags">
            {def $categories=fetch( 'content', 'list', hash( 'parent_node_id', $node.parent.node_id,
                                    'class_filter_type',  'include', 'class_filter_array', array( 'folder' ) ) )
                $packages=fetch( 'content', 'list', hash( 'parent_node_id', $node.parent.node_id,
                                 'class_filter_type', 'include', 'class_filter_array', array( 'project' ),
                                 'sort_by', array( 'published', false() ), 'depth', 3 ) )
            }
            <div class="filter-tag"><a style="color: inherit; text-decoration: none;" 
                 href="/extensions">All</a></div>
            {foreach $categories as $category}
            <div class="filter-tag{if $node.name|eq($category.name|wash)} active{/if}">{$category.name|wash}</div>
            {/foreach}
        </div>
        </div>
    </div>
    </div>
</section>
<section class="extensions-section py-5">
    <div class="container">
    <div class="row">
        {if $packages|count|eq(0)}
        <div class="col-12">
            <div class="extensions-empty-state">
                <div class="extensions-empty-state__icon">
                    <i class="bi bi-rocket-takeoff"></i>
                </div>
                <h2 class="extensions-empty-state__heading">Coming Soon!</h2>
                <p class="extensions-empty-state__message">
                    We&rsquo;re curating the best <strong>{$node.name|wash}</strong> for you.
                    Check back soon &mdash; new additions land regularly!
                </p>
                <div class="extensions-empty-state__badges">
                    <span><i class="bi bi-stars"></i> Exciting things ahead</span>
                    <span><i class="bi bi-calendar2-check"></i> Updated frequently</span>
                    <span><i class="bi bi-people"></i> Community-driven</span>
                </div>
            </div>
        </div>
        {else}
        {foreach $packages as $index => $package}
            {def $category_name=$package.parent.name
                $category_name_lower=$package.parent.name|downcase|explode(' ')|implode('-')}

            {def $packageName=$package.data_map.composer.content|explode('/')[1]
                 $packageIdentifier=$package.data_map.composer.content
                 $packagistPackage=packagist_stats( $packageIdentifier ).package}

            <a
            href={concat('https://packages.exponential.earth/', $package.url_alias)|ezurl}
            class="col-lg-4 col-md-6 mb-4 extension-item {$category_name_lower}"
            ><div class="extension-card">
                <div class="extension-icon productivity">
                    {attribute_view_gui attribute=$package.data_map.icon.value.current.data_map.image}
                {*
                <img
                    src="https://api.nuget.org/v3-flatcontainer/windowsill.shorttermreminder/0.5.1/icon"
                    alt="Short Term Reminder"
                />
                *}
                </div>
                <div class="extension-content">
                <h5 class="extension-title">{$package.name|wash}</h5>
                <div class="extension-description text-truncate-3-lines">
                    {attribute_view_gui attribute=$package.data_map.intro}
                </div>
                </div>
                <div class="extension-meta">
                <span class="extension-category {$category_name_lower}"
                    >{$category_name}</span
                >
                </div>
                <div class="extension-footer">
                <div class="extension-footer-left">
                    <span class="extension-downloads" title="Total Installations / Monthly Installations"><i class="bi bi-download"></i> {$packagistPackage.downloads.total|l10n( 'number' )|explode('.00')|implode('')} / {$packagistPackage.downloads.monthly|l10n( 'number' )|explode('.00')|implode('')}</span>
                    <div class="info-row">
                        <code id="composer-pkg-id-{$index}" style="display:none;">composer require {$package.data_map.composer.content};</code>
                        <button class="btn btn-secondary-custom install-btn btn-round"
                                title="Copy Install Command"
                                data-copy-target="#composer-pkg-id-{$index}">
                            <i class="bi bi-download me-2"></i>Install
                        </button>
                    </div>
                </div>
                <span class="btn btn-outline-primary btn-sm">Learn More</span>
                </div>
            </div></a>
        {/foreach}
        {/if}
    </div>
    </div>
</section>

{include uri='design:parts/cta.tpl' node=$node}

{include uri='design:parts/views.tpl'}
