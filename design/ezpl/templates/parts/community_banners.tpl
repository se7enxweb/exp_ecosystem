<div class="hero_list owl-carousel">
        <div class="hero-area style-one">
                <div class="container">
                        <div class="row">
                                <div class="col-lg-12">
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
                                                <a href="/about/" class="btn btn-gradient px-4">About</a>
                                                <a class="btn btn-outline-dark px-4 rounded-pill" href="https://github.com/sponsors/exponentialcms">Sponsor the Exponential Foundation <i class="flaticon flaticon-computer"></i></a>
                                                <a class="btn btn-outline-dark px-4 rounded-pill" href="https://github.com/sponsors/se7enxweb">Sponsor 7x @ GitHub <i class="flaticon flaticon-computer"></i></a>
                                                <a class="btn btn-outline-dark px-4 rounded-pill" href="https://share.exponential.earth/roadmap">Official Roadmap <i class="flaticon flaticon-computer"></i></a>
                                        </div>
                                </div>
                        </div>
                </div>
        </div>

<div class="hero-area style-three">
                <div class="container">
                        <div class="row">
                                <div class="col-lg-12">
                                        <div class="hero-content">
                                                <h1>Discover the Exponential Platform</h1>
                                                <h2>Enterprise-Grade CMS Built on Open Source<!--<br class="d-none d-lg-block" />--> Freedom and Flexibility</h2>
						<p>The Exponential Platform delivers powerful content management capabilities through an intuitive, extensible architecture.</p>

    <p>
        The <strong>Exponential Platform</strong> is an enterprise-grade content management system designed for developers, agencies, and organizations that need complete control over their digital presence. Built on proven PHP architecture and compatible with modern frameworks, Exponential offers unmatched flexibility without vendor lock-in.
    </p>
    <p>
        Access the full source code through <a href="https://github.com/se7enxweb/exponential" target="_blank">GitHub</a>, where you can review, customize, and contribute to the platform. The open source model ensures transparency, security, and continuous improvement from a global community of developers.
    </p>
    <p>
        Whether you're building a simple site or a complex multi-site installation, Exponential scales with your needs. The platform integrates seamlessly with existing systems and provides robust APIs for custom development.
    </p>
    <p>
        Join the Exponential community and experience content management built for real-world challenges.
    </p>
                                        </div>
                                        <div class="hero-button">
                                                <a class="btn btn-gradient px-4" href="https://software.se7enx.com">VIEW 7X GITHUB REPOSITORIES <i class="flaticon flaticon-computer"></i></a>
                                        </div>
                                </div>
                        </div>
                </div>
        </div>

<div class="hero-area style-two">
                <div class="container">
                        <div class="row">
                                <div class="col-lg-12">
                                        <div class="hero-content">
                                                <h1>Explore Exponential Extensions</h1>
						<h2>Powerful Add-Ons and Modules<!--<br class="d-none d-lg-block">--> Extend Your Platform Capabilities</h2>

                                                <h1>Find Extensions at Projects.Exponential.earth<!--<br class="d-none d-lg-block" />--> Community-Driven Innovation</h1>
						<p>Discover hundreds of extensions to enhance your Exponential installation.</p>
						<p><strong>Perfect for adding new features and functionality to your site.</strong></p>

    <ul style="list-style: none; padding-left: 0;">
        <li>✅ <strong>Extension Repository:</strong> Browse community and official extensions</li>
        <li>🚀 <strong>Easy Installation:</strong> Simple integration with your existing platform</li>
        <li>🔒 <strong>Tested & Secure:</strong> Quality extensions reviewed by the community</li>
        <li>🎛️ <strong>Wide Variety:</strong> eCommerce, SEO, forms, media, and more</li>
        <li>🌍 <strong>Global Community:</strong> Extensions from developers worldwide</li>
        <li>💡 <strong>Open Source:</strong> Transparent code you can review and modify</li>
    </ul>

    <p><strong>All extensions available at <span style="font-size: 1.2em;">Projects.Exponential.earth</span></strong> — your central hub for Exponential add-ons.</p>
    
    <p>
        Extend your platform with powerful features developed by the community.
    </p>
                                        </div>
                                        <div class="hero-button">
                                                <a class="btn btn-gradient px-4"
                                                        href="https://projects.exponential.earth">BROWSE EXTENSIONS <i class="flaticon flaticon-computer"></i></a>
				        <a href="https://share.exponential.earth" class="btn btn-outline-dark px-4 rounded-pill">Community Portal</a>

                                        </div>
                                </div>
                        </div>
                </div>
        </div>
        <div class="hero-area style-five">
                <div class="container">
                        <div class="row">
                                <div class="col-lg-12">
                                        <div class="hero-content">
                                                <h1>The Exponential Foundation</h1>
						<h2>Supporting Open Source Development<!--<br class="d-none d-lg-block">--> Non-Profit Leadership for the Community</h2>

    <p><strong>Guiding the future of Exponential through community collaboration.</strong></p>

    <ul style="list-style: none; padding-left: 0;">
        <li>🎨 <strong>Community Leadership:</strong> Non-profit foundation advocating for open source</li>
        <li>📱 <strong>Project Guidance:</strong> Steering development priorities and roadmap</li>
        <li>⚙️ <strong>Documentation Support:</strong> Funding guides, tutorials, and training materials</li>
        <li>🔧 <strong>Developer Resources:</strong> Supporting contributors and maintainers</li>
        <li>🧠 <strong>Educational Initiatives:</strong> Screencasts, articles, and learning resources</li>
        <li>💼 <strong>Open Governance:</strong> Transparent decision-making for the project</li>
    </ul>

    <p><strong>Learn more at <span style="font-size: 1.2em;">Foundation.Exponential.earth</span></strong> — the home of the Exponential Foundation.</p>

    <p>
        Join us in building a better open source future for content management.
    </p>
                                        </div>
                                        <div class="hero-button">
                                                <a href="https://foundation.exponential.earth" class="btn btn-gradient px-4 ">Visit Foundation Site</a>
                                                <a class="btn btn-outline-dark px-4 rounded-pill" href="https://github.com/sponsors/exponentialcms">
                                                Support the Project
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
                                <div class="col-lg-12">
                                        <div class="hero-content">
                                                <h1>Access Multiple GitHub Repositories</h1>
						<h2>Maintained by 7x - Complete Source Code Access</h2>

    <p><strong>Explore the full Exponential ecosystem across multiple GitHub repositories hosted by 7x.</strong></p>

    <ul style="list-style: none; padding-left: 0;">
        <li>🔄 <strong>Core Platform:</strong> Main Exponential CMS repository with full source code</li>
        <li>📈 <strong>Extensions Library:</strong> Dozens of official and community extensions</li>
        <li>🧩 <strong>Development Tools:</strong> CLI tools, installers, and developer utilities</li>
        <li>🛠️ <strong>Documentation:</strong> Installation guides, API docs, and tutorials</li>
        <li>👥 <strong>Community Contributions:</strong> Submit pull requests and collaborate</li>
        <li>🚀 <strong>Active Maintenance:</strong> Regular updates and security patches from 7x</li>
    </ul>

    <p><strong>Visit <span style="font-size: 1.2em;">software.se7enx.com</span> to see the complete list of available repositories.</strong></p>

    <p>
        Clone, fork, and contribute to the future of Exponential.
    </p>

                                        </div>
                                        <div class="hero-button">
                                                <a class="btn btn-outline-dark px-4 rounded-pill" href="https://github.com/se7enxweb?tab=repositories">
                                                        View on 7x's GitHub
                                                        <i class="flaticon flaticon-computer"></i>
                                                </a>
                                                <a class="btn btn-outline-dark px-4 rounded-pill" href="https://github.com/brookinsconsulting?tab=repositories">
                                                        View on Brookins Consulting's GitHub
                                                        <i class="flaticon flaticon-computer"></i>
                                                </a>
                                                <a class="btn btn-outline-dark px-4 rounded-pill" href="https://github.com/ezpublishlegacyprojects?tab=repositories">
                                                        View on eZ Publish Legacy Projects (Community)'s GitHub
                                                        <i class="flaticon flaticon-computer"></i>
                                                </a>
                                                <a class="btn btn-outline-dark px-4 rounded-pill" href="https://github.com/ezpublishlegacy?tab=repositories">
                                                        View on eZ Publish Legacy (Community)'s GitHub
                                                        <i class="flaticon flaticon-computer"></i>
                                                </a>
                                                <a class="btn btn-outline-dark px-4 rounded-pill" href="https://github.com/ezecosystem?tab=repositories">
                                                        View on eZ Platform Bundles (Community)'s GitHub
                                                        <i class="flaticon flaticon-computer"></i>
                                                </a>
                                        </div>
                                </div>
                        </div>
                </div>
        </div>
</div>
