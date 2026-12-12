{* Folder - Full view *}
{def $node_view_count_limit=2}

<section class="page-header">
    <div class="container">
        <div class="row justify-content-center text-center">
            <div class="col-lg-8">
                <h1 class="display-4 fw-bold mb-4">
                    Exponential
                    <span class="gradient-text">{attribute_view_gui attribute=$node.data_map.name}</span>
                </h1>
                {if eq( ezini( 'folder', 'SummaryInFullView', 'content.ini' ), 'enabled' )}
                    {if $node.object.data_map.short_description.has_content}
                        <div class="lead text-muted">
                            {attribute_view_gui attribute=$node.data_map.short_description}
                        </div>
                    {/if}
                {/if}
                {if $node.object.data_map.description.has_content}
                    <div class="lead text-muted">
                        {attribute_view_gui attribute=$node.data_map.description}
                    </div>
                {/if}
            </div>
        </div>
    </div>
</section>


<section class="py-5">
    <div class="container" style="max-width: 1100px">
        <div class="row justify-content-center text-center">
            <div class="col-lg-8">
                <h2 class="display-5 fw-bold mb-4">
                    Community <span class="gradient-text">Roadmap</span>
                </h2>
                <p class="text-muted mb-3">
                    We are committed to building a vibrant and inclusive community around
                    Exponential. Here’s our community roadmap for continued community growth and stablity:
                </p>
                <a href="https://share.exponential.earth/community-roadmap" class="link-underline-danger"
                    target="_blank">
                    <i class="bi bi-graph-up me-2"></i>
                    Submit your feature requests and feedback
                </a>
            </div>
        </div>
    </div>
</section>

<section class="py-5">
    <div class="container" style="max-width: 1100px">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="press-info-grid">

                    <!-- Telegram -->
                    <div class="press-info-item mb-4">
                        <h3 class="fw-bold mb-2">Telegram Channel</h3>
                        <p class="fs-5 mb-3">
                            Stay up to date with the latest news, announcements, and
                            discussions on our official Telegram channel. Join the
                            conversation and share your insights with the community.
                        </p>
                        <a href="https://t.me/exponentialcms" class="link-underline-danger" target="_blank">
                            <i class="bi bi-telegram me-2"></i>
                            Join on Telegram
                        </a>
                    </div>

                    <!-- Share Forums -->
                    <div class="press-info-item mb-4">
                        <h3 class="fw-bold mb-2">Share Forums</h3>
                        <p class="fs-5 mb-3">
                            Join our community forums to engage with other users, ask questions, and share your
                            experiences with Exponential. A great place to connect with the community and get support.
                        </p>
                        <a href="https://share.exponential.earth/forums" class="link-underline-danger" target="_blank">
                            <i class="bi bi-chat-text me-2"></i>
                            Post your support requests in our Forums
                        </a>
                    </div>

                    <!-- GitHub -->
                    <div class="press-info-item mb-4">
                        <h3 class="fw-bold mb-2">GitHub Repository</h3>
                        <p class="fs-5 mb-3">
                            Explore our GitHub repository to track development progress,
                            report issues, request features, and contribute to
                            Exponential’s open-source ecosystem.
                        </p>
                        <a href="https://github.com/se7enxweb/exponential" class="link-underline-danger"
                            target="_blank">
                            <i class="bi bi-github me-2"></i>
                            View on GitHub
                        </a>
                    </div>

                    <!-- Slack -->
                    <div class="press-info-item mb-4">
                        <h3 class="fw-bold mb-2">Slack Workspace</h3>
                        <p class="fs-5 mb-3">
                            Collaborate with other users, exchange ideas, and get
                            real-time support in our Slack workspace. A perfect place for
                            deeper engagement with the Exponential team.
                        </p>
                        <a href="https://app.slack.com/client/T09JPLNEYR0" class="link-underline-danger"
                            target="_blank">
                            <i class="bi bi-slack me-2"></i>
                            Join Our Slack
                        </a>
                    </div>

                    <!-- Discord -->
                    <div class="press-info-item mb-4">
                        <h3 class="fw-bold mb-2">Discord Community</h3>
                        <p class="fs-5 mb-3">
                            Join our Discord server to connect with the Exponential
                            community, get support, share feedback, and discuss new
                            features and improvements.
                        </p>
                        <a href="https://discord.gg/zXzGMgfzej" class="link-underline-danger" target="_blank">
                            <i class="bi bi-discord me-2"></i>
                            Join Our Discord
                        </a>
                    </div>

                    <!-- GitHub -->
                    <div class="press-info-item mb-4">
                        <h3 class="fw-bold mb-2">7x GitHub Repositories</h3>
                        <p class="fs-5 mb-3">
                            Explore our GitHub repositories to track development progress,
                            report issues, request features, and contribute to
                            Exponential’s open-source ecosystem.
                        </p>
                        <a href="https://github.com/se7enxweb?tab=repositories" class="link-underline-danger"
                            target="_blank">
                            <i class="bi bi-github me-2"></i>
                            View 7x GitHub Repositories (Extensions and tools)
                        </a>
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

<section class="py-5">
    <div class="container" style="max-width: 1100px">
        <div class="row justify-content-center">
            <div class="col-lg-8 text-center">
                <div class="alert alert-info d-flex align-items-center" role="alert">
                    <i class="bi bi-lightbulb me-3 fs-4"></i>
                    <div>
                        <strong>Get Involved:</strong> Your feedback and suggestions
                        help us prioritize features and improvements. Join our community
                        today!
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>