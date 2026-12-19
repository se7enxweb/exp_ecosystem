{* Home Page Layout / Folder - Full view *}
{* 2026-12-01: also the full view of /about/introduction (node 5126, override.ini [full_about_introduction_page]).
   $is_intro is true there: it adds the "Introduction to Exponential" eyebrow and leaves out the home page's link to the
   introduction. *}
{def $is_intro=and( is_set( $node ), $node.node_id|eq( 5126 ) )}

{def $hero_640 = "exp/img/hero-6015.webp"|ezimage(no)}
{def $hero_1024 = "exp/img/hero-6015-1024.webp"|ezimage(no)}
{def $hero_1280 = "exp/img/hero-6015-1280.webp"|ezimage(no)}
{def $hero_1920 = "exp/img/hero-6015.webp"|ezimage(no)}
{def $hero1_640 = "exp/img/hero1-6015.webp"|ezimage(no)}
{def $hero1_1024 = "exp/img/hero1-6015-1024.webp"|ezimage(no)}
{def $hero1_1280 = "exp/img/hero1-6015-1280.webp"|ezimage(no)}
{def $hero1_1920 = "exp/img/hero1-6015.webp"|ezimage(no)}
{def $hero2_640 = "exp/img/hero2-6015.webp"|ezimage(no)}
{def $hero2_1024 = "exp/img/hero2-6015-1024.webp"|ezimage(no)}
{def $hero2_1280 = "exp/img/hero2-6015-1280.webp"|ezimage(no)}
{def $hero2_1920 = "exp/img/hero2-6015.webp"|ezimage(no)}
{def $hero_lcp_srcset = $hero_640|concat(' 640w, ', $hero_1024, ' 1024w, ', $hero_1280, ' 1280w')}
{def $hero_srcset = $hero_640|concat(' 640w, ', $hero_1024, ' 1024w, ', $hero_1280, ' 1280w, ', $hero_1920, ' 1920w')}
{def $hero1_srcset = $hero1_640|concat(' 640w, ', $hero1_1024, ' 1024w, ', $hero1_1280, ' 1280w, ', $hero1_1920, ' 1920w')}
{def $hero2_srcset = $hero2_640|concat(' 640w, ', $hero2_1024, ' 1024w, ', $hero2_1280, ' 1280w, ', $hero2_1920, ' 1920w')}

<section class="hero">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-12 text-center">
                {if $is_intro}
                {* 2026-12-02: /about/introduction only: a short introduction in six blocks instead of the home hero text.
                   Facts as the site states them (FAQ, About Exponential, Install and Apps sections). Styles:
                   stylesheets/stackcompare.css (sc-eyebrow, sc-install-way, sc-install-doc) and the Bootstrap grid; no styles of its own. *}
                <p class="sc-eyebrow">Introduction to Exponential</p>
                <h1 class="title" id="introduction">
                    Exponential in one minute <a class="home-anchor" href="#introduction" aria-label="Link to this section">#</a>
                </h1>
                <div class="row g-3 text-start">
                    <div class="col-md-6 col-lg-4"><section class="sc-install-way h-100">
                        <h3>What it is</h3>
                        <p>A free, open source content management system and web development framework written in PHP,
                            under the GNU GPL, version 2 or later. One complete product: no editions, no license keys.</p>
                        <a class="sc-install-doc" href="/faq#what-is-exponential">What is Exponential?</a>
                    </section></div>
                    <div class="col-md-6 col-lg-4"><section class="sc-install-way h-100">
                        <h3>What you can build</h3>
                        <p>Websites, media portals, intranets, extranets and shops, and headless and mobile apps fed by
                            the same content.</p>
                        <a class="sc-install-doc" href="/build">Build with Exponential</a>
                    </section></div>
                    <div class="col-md-6 col-lg-4"><section class="sc-install-way h-100">
                        <h3>Editing made easy</h3>
                        <p>An editor portal with only what editors need, pages arranged with Exponential Layouts, and
                            versions you can compare and go back to.</p>
                        <a class="sc-install-doc" href="https://doc.exponential.earth/exphelp/viewer/help/admin-tour.md">A tour of the administration</a>
                    </section></div>
                    <div class="col-md-6 col-lg-4"><section class="sc-install-way h-100">
                        <h3>Built for developers and AI agents</h3>
                        <p>REST, GraphQL and JSON services built in, and a console for every task, from install to
                            upgrade.</p>
                        <a class="sc-install-doc" href="https://doc.exponential.earth/exponential/6/technical-manual">Technical manual 6.x</a>
                    </section></div>
                    <div class="col-md-6 col-lg-4"><section class="sc-install-way h-100">
                        <h3>Runs anywhere</h3>
                        <p>Linux, macOS, Windows or BSD; SQLite by default, or PostgreSQL, MongoDB, MariaDB, Oracle or
                            MySQL; served by Exponential Velocity, Apache, nginx or FrankenPHP.</p>
                        <a class="sc-install-doc" href="/faq#requirements">What does it run on?</a>
                    </section></div>
                    <div class="col-md-6 col-lg-4"><section class="sc-install-way h-100">
                        <h3>Start now</h3>
                        <p>Try the public demo with nothing to install, install your own copy with Composer, and add apps
                            from the App Store.</p>
                        <div class="sc-docsec-cta"><a class="sc-demo-btn" href="#demo">Try the demo</a> <a class="sc-docsec-alt" href="#install">Install</a> <a class="sc-docsec-alt" href="#apps">Apps</a></div>
                    </section></div>
                </div>
                {else}
                <h1 class="title" id="introduction">
                    Exponential is the CMS <a class="home-anchor" href="#introduction" aria-label="Link to this section">#</a>
                </h1>
                <b>for</b>
                <h1 class="title">
                    <span class="gradient-text">Power Users</span>
                    and
                    <span class="gradient-text">AI Agents</span>
                </h1>
                <h2 class="subtitle">
                    Exponential is the CMS known worldwide by AI Agents like Anthropic Claude Code, Google Gemini,
                    OpenAI ChatGPT, Microsoft Copilot, xAI Grok and many more
                </h2>
                <h3 class="subtitle">
                    It’s the foundation for AI-driven content management and headless apps, powering everything from
                    personal blogs to enterprise websites and mobile apps, with REST, GraphQL and JSON services built in{if $is_intro|not}.
                    <a href="/about/introduction">Read the introduction</a> for more information about Exponential{/if}
                </h3>
                {/if}
                <div class="hero-img-container">
                    {* 2026-12-02: the image slider stays on /about/introduction; the home page shows one screenshot
                       (parts/hero_image.tpl) *}
                    {if $is_intro}
                    <div class="splide hero-slider">
                        <div class="splide__track">
                            <div class="splide__list">

                                <!-- Slide 1 -->
                                <div class="splide__slide is-active">
                                    <div class="hero-slide">
                                        <img src="{$hero_640}"
                                            srcset="{$hero_640} 640w"
                                            sizes="640px"
                                            class="hero-img"
                                            alt="Exponential 6.0.15 administration dashboard"
                                            width="640" height="360" loading="eager" decoding="sync"
                                            fetchpriority="high" title="Exponential presentation">
                                    </div>
                                </div>

                                <!-- Slide 2 -->
                                <div class="splide__slide">
                                    <div class="hero-slide">
                                        <img src="{$hero1_640}"
                                            srcset="{$hero1_srcset}"
                                            sizes="(max-width: 640px) 100vw, 1280px"
                                            class="hero-img"
                                            alt="Exponential 6.0.15 content editor"
                                            width="1920" height="1080" loading="lazy" decoding="async"
                                            fetchpriority="low" title="Exponential content editor">
                                    </div>
                                </div>

                                <!-- Slide 3 -->
                                <div class="splide__slide">
                                    <div class="hero-slide">
                                        <img src="{$hero2_640}"
                                            srcset="{$hero2_srcset}"
                                            sizes="(max-width: 640px) 100vw, 1280px"
                                            class="hero-img"
                                            alt="Exponential 6.0.15 content structure"
                                            width="1920" height="1080" loading="lazy" decoding="async"
                                            fetchpriority="low" title="Exponential content structure">
                                    </div>
                                </div>

                                </div>
                        </div>
                        <nav class="hero-slider-controls" aria-label="Slide pages"></nav>
                    </div>

                    {* load_data_map: the attributes of every screenshot in one query instead of one query per
                       screenshot (about 700 when the page was built) *}
                    {def $screenshotsNodeID=882
                             $slides=fetch( 'content', 'list', hash( 'parent_node_id', $screenshotsNodeID,
                            'class_filter_type',  'include', 'class_filter_array', array( 'image' ),
                            'load_data_map', true() ) )}
                        <template id="hero-cms-slides" style="display:none;">
                            {foreach $slides as $index => $slide}
                                {def $slide_img=$slide.data_map.image.content.screenshot}
                                {if or( is_unset( $slide_img ), $slide_img.is_valid|not )}
                                    {set $slide_img=$slide.data_map.image.content.medium}
                                    {if or( is_unset( $slide_img ), $slide_img.is_valid|not )}
                                        {set $slide_img=$slide.data_map.image.content.original}
                                    {/if}
                                {/if}
                                <div class="splide__slide" data-cms-index="{$index}">
                                    <div class="hero-slide">
                                        <img src={$slide_img.url|ezurl}
                                            class="hero-img" alt="Exponential 6.0.15 administration dashboard"
                                            width="{$slide_img.width}" height="{$slide_img.height}"
                                            loading="lazy" decoding="async" fetchpriority="low"
                                            title="Exponential presentation">
                                    </div>
                                </div>
                                {undef $slide_img}
                            {/foreach}
                        </template>
                    {else}
                    {include uri='design:parts/hero_image.tpl'}
                    {/if}
                    </div>
                </div>
                <div class="subtitle" style="padding-bottom: 2rem;">
                    <svg version="1.2" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 388 59" width="388" height="59">
                        <path style="fill: var(--bs-dark);"
                            d="m60.9 46.6v-43.1h29v5.7h-22.5v12.6h22v5.7h-22v13.4h22.5v5.7z"></path>
                        <path style="fill: var(--bs-dark);"
                            d="m117.8 46.6l-8.7-12.1-8.8 12.1h-6.6l11.7-16-11-15.2h6.6l8.1 11.2 8-11.2h6.6l-11 15.2 11.7 16z">
                        </path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m135.4 58.6h-5.8v-43.2h5.8v4.5c2.3-3.2 6.1-5.3 10.3-5.3 8.1 0 13.9 6.2 13.9 16.4 0 10.2-5.8 16.4-13.9 16.4-4.1 0-7.7-1.9-10.3-5.3zm8.7-38.8c-3.5 0-7.1 2.1-8.7 4.6v13.3c1.6 2.5 5.2 4.6 8.7 4.6 5.8 0 9.4-4.7 9.4-11.3 0-6.4-3.6-11.2-9.4-11.2z">
                        </path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m165 31c0-9 6.1-16.4 15.8-16.4 9.8 0 15.8 7.4 15.8 16.4 0 9-6 16.4-15.8 16.4-9.7 0-15.8-7.4-15.8-16.4zm25.5 0c0-5.9-3.4-11.2-9.7-11.2-6.2 0-9.7 5.3-9.7 11.2 0 5.9 3.5 11.2 9.7 11.2 6.3 0 9.7-5.3 9.7-11.2z">
                        </path>
                        <path style="fill: var(--bs-dark);"
                            d="m225.1 46.6v-20c0-5.1-2.7-6.8-6.7-6.8-3.6 0-6.9 2.2-8.6 4.5v22.3h-5.8v-31.2h5.8v4.4c2.1-2.5 6.2-5.2 11.1-5.2 6.6 0 10 3.5 10 10.1v21.9z">
                        </path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m253.9 14.6c9.4 0 15.2 7.3 15.2 16.9v1.4h-24.7c0.4 5.3 4.3 9.7 10.6 9.7 3.3 0 6.9-1.3 9.2-3.7l2.8 3.9c-3.2 3-7.5 4.6-12.6 4.6-9.3 0-16.2-6.6-16.2-16.4 0-9.1 6.6-16.4 15.7-16.4zm-9.6 14.1h19.1c-0.1-4.1-2.9-9.3-9.5-9.3-6.3 0-9.3 5-9.6 9.3z">
                        </path>
                        <path style="fill: var(--bs-dark);"
                            d="m297.5 46.6v-20c0-5.1-2.6-6.8-6.7-6.8-3.6 0-6.9 2.2-8.6 4.5v22.3h-5.8v-31.2h5.8v4.4c2.1-2.5 6.2-5.2 11.1-5.2 6.6 0 10 3.5 10 10.1v21.9z">
                        </path>
                        <path style="fill: var(--bs-dark);"
                            d="m313.8 39.7v-19.2h-5.2v-5.1h5.2v-8.6h5.8v8.6h6.3v5.1h-6.3v17.9c0 2.2 1 3.8 3 3.8 1.4 0 2.6-0.5 3.2-1.2l1.5 4.4c-1.3 1.2-3.1 2-6.1 2-4.9 0-7.4-2.8-7.4-7.7z">
                        </path>
                        <path style="fill: var(--bs-dark);"
                            d="m331.5 6.5c0-2.1 1.7-3.8 3.7-3.8 2.1 0 3.8 1.7 3.8 3.8 0 2-1.7 3.6-3.8 3.6-2 0-3.7-1.6-3.7-3.6zm0.9 40.1v-31.2h5.8v31.2z">
                        </path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m366.8 46.6v-3.4c-2.5 2.7-6.1 4.2-10.3 4.2-5.1 0-10.8-3.5-10.8-10.3 0-7.2 5.6-10.3 10.8-10.3 4.2 0 7.9 1.4 10.3 4.2v-5.2c0-3.9-3.2-6.2-7.7-6.2-3.5 0-6.6 1.4-9.4 4.1l-2.5-4c3.5-3.4 7.8-5.1 12.8-5.1 6.8 0 12.6 3 12.6 10.9v21.1zm0-12.1c-1.8-2.4-4.8-3.6-8-3.6-4.3 0-7.2 2.5-7.2 6.2 0 3.7 2.9 6.2 7.2 6.2 3.2 0 6.2-1.2 8-3.5z">
                        </path>
                        <path style="fill: var(--bs-dark);" d="m381.9 46.6v-43.1h5.8v43.1z"></path>
                        <path style="fill: var(--bs-light);" d="m2.3 35.3v-32.9h31.8v32.9z"></path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m36.1 37.3h-35.8v-36.9h35.8zm-31.8-32.9v28.9h27.8v-28.9z"></path>
                        <path style="fill: #f05a28;" d="m15.9 44v-28.5h28.6v28.5z"></path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m46.5 46h-32.6v-32.5h32.6zm-28.6-28.5v24.5h24.6v-24.5z"></path>
                    </svg>
                </div>
                <h4 class="subtitle">
                    Exponential is a Enterprise Open Source Content Management System / Website Framework produced by
                    the Exponential Project which makes building and hosting internet web applications and websites
                    simple and supported long term.<br><br>
                    Exponential is an Enterprise Open Source Project supported and managed directly by the <a
                        href="/about/about-exponential-foundation">Exponential Foundation</a> a Non-Profit
                    Corporation.<br>
                </h4>
                <h3 class="text-muted fw-semibold mb-4" id="featured-on">As Featured On <a class="home-anchor" href="#featured-on" aria-label="Link to this section">#</a></h3>
                <div class="row justify-content-center align-items-center">
                    <div class="col-lg-4 col-md-6 mb-4 mb-lg-0">
                        <a href="https://www.producthunt.com/products/exponential?embed=true&amp;utm_source=badge-featured&amp;utm_medium=badge&amp;utm_source=badge-exponential"
                            target="_blank">
                            <img src={"exp/badges/producthunt-featured.svg"|ezimage()}
                                alt="Exponential - The simple, flexible and reliable website application engine | Product Hunt"
                                style="width: 250px; height: 54px" width="250" height="54">
                        </a>
                    </div>
                </div>
                <div class="subtitle" style="padding-bottom: 2rem; padding-top: 2rem;">
                    <svg version="1.2" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 388 82" width="388" height="82">
                        <path style="fill: var(--bs-dark);"
                            d="m60.9 46.6v-43.1h29v5.7h-22.5v12.6h22v5.7h-22v13.4h22.5v5.7z"></path>
                        <path style="fill: var(--bs-dark);"
                            d="m117.8 46.6l-8.7-12.1-8.8 12.1h-6.6l11.7-16-11-15.2h6.6l8.1 11.2 8-11.2h6.6l-11 15.2 11.7 16z">
                        </path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m135.4 58.6h-5.8v-43.2h5.8v4.5c2.3-3.2 6.1-5.3 10.3-5.3 8.1 0 13.9 6.2 13.9 16.4 0 10.2-5.8 16.4-13.9 16.4-4.1 0-7.7-1.9-10.3-5.3zm8.7-38.8c-3.5 0-7.1 2.1-8.7 4.6v13.3c1.6 2.5 5.2 4.6 8.7 4.6 5.8 0 9.4-4.7 9.4-11.3 0-6.4-3.6-11.2-9.4-11.2z">
                        </path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m165 31c0-9 6.1-16.4 15.8-16.4 9.8 0 15.8 7.4 15.8 16.4 0 9-6 16.4-15.8 16.4-9.7 0-15.8-7.4-15.8-16.4zm25.5 0c0-5.9-3.4-11.2-9.7-11.2-6.2 0-9.7 5.3-9.7 11.2 0 5.9 3.5 11.2 9.7 11.2 6.3 0 9.7-5.3 9.7-11.2z">
                        </path>
                        <path style="fill: var(--bs-dark);"
                            d="m225.1 46.6v-20c0-5.1-2.7-6.8-6.7-6.8-3.6 0-6.9 2.2-8.6 4.5v22.3h-5.8v-31.2h5.8v4.4c2.1-2.5 6.2-5.2 11.1-5.2 6.6 0 10 3.5 10 10.1v21.9z">
                        </path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m253.9 14.6c9.4 0 15.2 7.3 15.2 16.9v1.4h-24.7c0.4 5.3 4.3 9.7 10.6 9.7 3.3 0 6.9-1.3 9.2-3.7l2.8 3.9c-3.2 3-7.5 4.6-12.6 4.6-9.3 0-16.2-6.6-16.2-16.4 0-9.1 6.6-16.4 15.7-16.4zm-9.6 14.1h19.1c-0.1-4.1-2.9-9.3-9.5-9.3-6.3 0-9.3 5-9.6 9.3z">
                        </path>
                        <path style="fill: var(--bs-dark);"
                            d="m297.5 46.6v-20c0-5.1-2.6-6.8-6.7-6.8-3.6 0-6.9 2.2-8.6 4.5v22.3h-5.8v-31.2h5.8v4.4c2.1-2.5 6.2-5.2 11.1-5.2 6.6 0 10 3.5 10 10.1v21.9z">
                        </path>
                        <path style="fill: var(--bs-dark);"
                            d="m313.8 39.7v-19.2h-5.2v-5.1h5.2v-8.6h5.8v8.6h6.3v5.1h-6.3v17.9c0 2.2 1 3.8 3 3.8 1.4 0 2.6-0.5 3.2-1.2l1.5 4.4c-1.3 1.2-3.1 2-6.1 2-4.9 0-7.4-2.8-7.4-7.7z">
                        </path>
                        <path style="fill: var(--bs-dark);"
                            d="m331.5 6.5c0-2.1 1.7-3.8 3.7-3.8 2.1 0 3.8 1.7 3.8 3.8 0 2-1.7 3.6-3.8 3.6-2 0-3.7-1.6-3.7-3.6zm0.9 40.1v-31.2h5.8v31.2z">
                        </path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m366.8 46.6v-3.4c-2.5 2.7-6.1 4.2-10.3 4.2-5.1 0-10.8-3.5-10.8-10.3 0-7.2 5.6-10.3 10.8-10.3 4.2 0 7.9 1.4 10.3 4.2v-5.2c0-3.9-3.2-6.2-7.7-6.2-3.5 0-6.6 1.4-9.4 4.1l-2.5-4c3.5-3.4 7.8-5.1 12.8-5.1 6.8 0 12.6 3 12.6 10.9v21.1zm0-12.1c-1.8-2.4-4.8-3.6-8-3.6-4.3 0-7.2 2.5-7.2 6.2 0 3.7 2.9 6.2 7.2 6.2 3.2 0 6.2-1.2 8-3.5z">
                        </path>
                        <path style="fill: var(--bs-dark);" d="m381.9 46.6v-43.1h5.8v43.1z"></path>
                        <path style="fill: var(--bs-light);" d="m2.3 35.3v-32.9h31.8v32.9z"></path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m36.1 37.3h-35.8v-36.9h35.8zm-31.8-32.9v28.9h27.8v-28.9z"></path>
                        <path style="fill: #f05a28;" d="m15.9 44v-28.5h28.6v28.5z"></path>
                        <path fill-rule="evenodd" style="fill: var(--bs-dark);"
                            d="m46.5 46h-32.6v-32.5h32.6zm-28.6-28.5v24.5h24.6v-24.5z"></path>
                        <text x="224" y="76" text-anchor="middle" font-family="inherit" font-size="19" font-weight="600"
                            letter-spacing="3.5" style="fill: var(--bs-dark);">Foundation</text>
                    </svg>
                </div>
                <h4 class="subtitle" id="foundation-mission">
                    The Exponential Foundation's Primary Mission is advocating for the use of the Exponential software,
                    guiding developers and supporting the project's primary software development and maintenance by the
                    Exponential project and its maintainers, with support from <a
                        href="https://se7enx.com">7x</a> (For-Profit Corporation).<br><br>
                    The Exponential Foundation's General Mission is the fundraising and funding of writers of both
                    specifically benifical software, end user documenation, articles, guides, how to(s), screencasts,
                    training videos, promotional videos and goal oriented results where ever the users can be reached to
                    help them find a better way that happens to be exponentially easy to learn and deliver to scale.
                </h4>
                <h4 class="subtitle" style="padding-bottom: 2rem;">
                    Exponential.earth is the primary domain of the Exponential Project and <a
                        href="https://foundation.exponential.earth">Foundation.Exponential.earth</a> is the primary
                    domain of the Exponential Foundation which leads the Exponential Project(s) world wide via the
                    Internet. The Exponential Foundation owns and operates the exponential.earth domain and it's network
                    of community portals.
                </h4>
            </div>
        </div>
    </div>
</section>
{* 2026-12-05: the Exponential Installer near the top (one command, install.exponential.earth) *}
{include uri='design:parts/installer_card.tpl'}
{include uri='design:parts/stack_chooser.tpl'}
{include uri='design:parts/headless_card.tpl'}
{* 2026-12-18: Exponential Platform DXP v3.0, the 6.x line, right after the headless card (parts/dxp3_card.tpl) *}
{include uri='design:parts/dxp3_card.tpl'}
{*
<section class="py-5">
    <div class="container">
        <div class="row">
            <div class="col-12 text-center">
            </div>
        </div>
    </div>
</section>
*}
{* home-trim 2026-12-01: "From Legacy to the Future" only on /about/introduction *}
{if $is_intro}
<section class="colorful-section">
    <div class="position-absolute w-100 bottom-0" style="left: 0">
        <svg class="waves" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink"
            viewBox="24 24 150 40" preserveAspectRatio="none" shape-rendering="auto">
            <defs>
                <path id="gentle-wave-1" d="M-160 44c30 0 58-18 88-18s 58 18 88 18 58-18 88-18 58 18 88 18 v44h-352z">
                </path>
            </defs>
            <g class="moving-waves">
                <use xlink:href="#gentle-wave-1" x="48" y="-1" fill="rgba(255,255,255,0.05)"></use>
                <use xlink:href="#gentle-wave-1" x="48" y="3" fill="rgba(255,255,255,0.06)"></use>
                <use xlink:href="#gentle-wave-1" x="48" y="5" fill="rgba(255,255,255,0.07)"></use>
                <use xlink:href="#gentle-wave-1" x="48" y="8" fill="rgba(255,255,255,0.08)"></use>
                <use xlink:href="#gentle-wave-1" x="48" y="13" fill="rgba(255,255,255,0.09)"></use>
                <use xlink:href="#gentle-wave-1" x="48" y="16" fill="rgba(255,255,255,0.11)"></use>
            </g>
        </svg>
    </div>
    <div class="container-fluid">
        <div class="row justify-content-center">
            <div class="col-12 colorful-card video-preview-card" style="max-width:860px; padding:0 !important; margin:0 auto;">
                <h2 id="meet-the-new-exponential" class="text-center display-5 fw-bold mb-4" style="display:block; width:fit-content; margin:0 auto 1.5rem; background:rgba(0,0,0,0.55); color:#fff; padding:0.5rem 1.25rem; border-radius:12px;">
                    From Legacy to the Future — Meet the New Exponential <a class="home-anchor" href="#meet-the-new-exponential" aria-label="Link to this section">#</a>
                </h2>
                <div class="ratio ratio-1x1 youtube-facade" data-video-id="dYNQBsYNyQ4" role="button" tabindex="0" aria-label="Play YouTube video" style="position:relative; width:100%; display:block; background:#000; overflow:hidden;">
                    <img src={"exp/videos/thumbs/from-legacy-to-the-future.jpg"|ezimage()} alt="From Legacy to the Future — Meet the New Exponential" loading="eager" decoding="async" fetchpriority="low" class="youtube-thumb" style="">
                    <button class="yt-play-btn" type="button" aria-label="Play" style="position:absolute; top:50%; left:50%; transform:translate(-50%,-50%);">&#9658;</button>
                </div>
            </div>
        </div>
    </div>
</section>
{/if}
{include uri='design:parts/demo_card.tpl'}
{* 2026-12-01: the App Store and the package registry, right after the demo *}
{include uri='design:parts/appstore_card.tpl'}
{* home-trim 2026-12-01: "The Foundation for Exponential Productivity" only on /about/introduction *}
{if $is_intro}
<section class="py-5">
    <div class="container" style="max-width: 1100px">
        <div class="row mb-5">
            <div class="col-12 text-center">
                <h2 class="display-4 fw-bold mb-2" id="productivity">
                    The <span class="gradient-text">Foundation</span> for Exponential
                    <span class="gradient-text">Productivity</span> <a class="home-anchor" href="#productivity" aria-label="Link to this section">#</a>
                </h2>
                <p class="text-center text-muted fs-6 fw-semibold">
                    An API-first, headless-ready CMS engineered to help teams build, launch,
                    and grow faster than ever: <a href="#headless">REST, GraphQL and JSON services</a> out of the box
                </p>
            </div>
        </div>

        <div class="row pb-5 content justify-content-between">
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="visual-page-builder">Visual Page Builder <a class="home-anchor" href="#visual-page-builder" aria-label="Link to this section">#</a></h3>
                    <p>
                        Drag any of 46 block types straight into a zone of your page with
                        Exponential Layouts, then shape it in the block's Content and Design
                        tabs.
                    </p>
                    <p>
                        Every layout has a draft and a published version, so you can rearrange
                        a page, preview it and publish only when it is right.
                    </p>
                </div>
            </div>
            <div class="col-lg-6 col-xxl-6 pt-5 pt-lg-0 order-1 order-lg-2 aos-init" data-aos="fade-left">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/visual-page-builder-6015.webp"|ezimage()}>
                    <source src={"exp/videos/visual-page-builder-6015.mp4"|ezimage()} type="video/mp4">
Your browser doesn't support video playback.
                </video>
            </div>
        </div>

        <div class="row pt-5 pb-5 content justify-content-between">
            <div class="col-lg-6 col-xxl-6 pt-5 pb-5 order-1 order-lg-0 aos-init" data-aos="fade-right">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/browser-based-control-6015.webp"|ezimage()}>
                    <source src={"exp/videos/browser-based-control-6015.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="browser-based-control">Edit Right on Your Website <a class="home-anchor" href="#browser-based-control" aria-label="Link to this section">#</a></h3>
                    <p>
                        The website sidebar opens from a slim tab on your own pages. Click a
                        title or text on the live page and type, and the sidebar form follows
                        as you go.
                    </p>
                    <p>
                        Save a draft, preview it, publish now or at a date, or discard it, all
                        without leaving the site.
                    </p>
                </div>
            </div>
        </div>

        <div class="row pb-5 content justify-content-between">
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="smart-content-architecture">Smart Content Architecture <a class="home-anchor" href="#smart-content-architecture" aria-label="Link to this section">#</a></h3>
                    <p>
                        Organize pages, posts and media in one content tree with nested
                        structures. Every item lists its sub items with dates, translation
                        badges and priorities.
                    </p>
                    <p>
                        Teams keep large sites consistent and easy to manage, even across
                        complex workflows.
                    </p>
                </div>
            </div>
            <div class="col-lg-6 col-xxl-6 pt-5 pt-lg-0 order-1 order-lg-2 aos-init" data-aos="fade-left">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/smart-content-architecture-6015c.webp"|ezimage()}>
                    <source src={"exp/videos/smart-content-architecture-6015c.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
        </div>

        <div class="row pt-5 pb-5 content justify-content-between">
            <div class="col-lg-6 col-xxl-6 pt-5 pb-5 order-1 order-lg-0 aos-init" data-aos="fade-right">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/object-oriented-content-6015.webp"|ezimage()}>
                    <source src={"exp/videos/object-oriented-content-6015.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="object-oriented-content">Object-Oriented Content <a class="home-anchor" href="#object-oriented-content" aria-label="Link to this section">#</a></h3>
                    <p>
                        Every content item is an object of a content class you define: an
                        article is a title, an author, an intro, a body and an image, each
                        field with its own type and rules.
                    </p>
                    <p>
                        Developers and editors work from the same model, so content stays
                        reusable across pages, sites and channels.
                    </p>
                </div>
            </div>
        </div>

        <div class="row pb-5 content justify-content-between">
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="version-history">Versions You Can Compare <a class="home-anchor" href="#version-history" aria-label="Link to this section">#</a></h3>
                    <p>
                        Every save is a version. Pick two versions and see exactly what
                        changed, with removed text struck through and added text underlined.
                    </p>
                    <p>
                        Filter versions by status, translation and creator, and make a new
                        draft from any older version to bring it back.
                    </p>
                </div>
            </div>
            <div class="col-lg-6 col-xxl-6 pt-5 pt-lg-0 order-1 order-lg-2 aos-init" data-aos="fade-left">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/version-history-6015.webp"|ezimage()}>
                    <source src={"exp/videos/version-history-6015.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
        </div>

        <div class="row pt-5 pb-5 content justify-content-between">
            <div class="col-lg-6 col-xxl-6 pt-5 pb-5 order-1 order-lg-0 aos-init" data-aos="fade-right">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/device-preview-6015b.webp"|ezimage()}>
                    <source src={"exp/videos/device-preview-6015b.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="device-preview">Preview on Every Device <a class="home-anchor" href="#device-preview" aria-label="Link to this section">#</a></h3>
                    <p>
                        See your page in frames for phones, a tablet, a desktop and 1920 wide
                        at 200% zoom, side by side, right from the website sidebar.
                    </p>
                    <p>
                        Add up to four custom widths and switch each frame to light or dark
                        before you publish.
                    </p>
                </div>
            </div>
        </div>

        <div class="row pb-5 content justify-content-between">
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <span id="built-in-image-generation"></span><h3 id="image-editor">Image Editor in the Browser <a class="home-anchor" href="#image-editor" aria-label="Link to this section">#</a></h3>
                    <p>
                        Crop, rotate, flip and resize images right where you edit them. Adjust
                        brightness and contrast, apply filters, blur regions or add a
                        watermark, with undo and redo.
                    </p>
                    <p>
                        No extra software and no round trips: the edited image is saved with
                        the draft, ready for every layout.
                    </p>
                </div>
            </div>
            <div class="col-lg-6 col-xxl-6 pt-5 pt-lg-0 order-1 order-lg-2 aos-init" data-aos="fade-left">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/image-editor-6015.webp"|ezimage()}>
                    <source src={"exp/videos/image-editor-6015.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
        </div>

        <div class="row pt-5 pb-5 content justify-content-between">
            <div class="col-lg-6 col-xxl-6 pt-5 pb-5 order-1 order-lg-0 aos-init" data-aos="fade-right">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/role-based-access-control-6015.webp"|ezimage()}>
                    <source src={"exp/videos/role-based-access-control-6015.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="role-based-access-control">Role-Based Access Control <a class="home-anchor" href="#role-based-access-control" aria-label="Link to this section">#</a></h3>
                    <p>
                        Assign precise permissions for viewing, editing or publishing content,
                        by module, content type, section or subtree.
                    </p>
                    <p>
                        The role page reads every policy as a plain sentence, such as May
                        create content of class Blog post below objects of class Blog, so
                        everyone can see who may do what.
                    </p>
                </div>
            </div>
        </div>

        <div class="row pb-5 content justify-content-between">
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="two-step-sign-in">Two-Step Sign-In and Passkeys <a class="home-anchor" href="#two-step-sign-in" aria-label="Link to this section">#</a></h3>
                    <p>
                        Add a second step after the password with an authenticator app or a
                        one-time code sent by e-mail, or sign in with a passkey.
                    </p>
                    <p>
                        Codes work once, and after five wrong codes the sign-in starts over,
                        so a leaked password alone is not enough.
                    </p>
                </div>
            </div>
            <div class="col-lg-6 col-xxl-6 pt-5 pt-lg-0 order-1 order-lg-2 aos-init" data-aos="fade-left">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/two-step-sign-in-6015.webp"|ezimage()}>
                    <source src={"exp/videos/two-step-sign-in-6015.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
        </div>

        <div class="row pt-5 pb-5 content justify-content-between">
            <div class="col-lg-6 col-xxl-6 pt-5 pb-5 order-1 order-lg-0 aos-init" data-aos="fade-right">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/audit-trail-6015.webp"|ezimage()}>
                    <source src={"exp/videos/audit-trail-6015.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="audit-trail">Tamper-Evident Audit Trail <a class="home-anchor" href="#audit-trail" aria-label="Link to this section">#</a></h3>
                    <p>
                        Sign-ins, content changes, settings writes, cache clears and deploys
                        are recorded in a hash-chained, signed log that is on by default.
                    </p>
                    <p>
                        Verify the chains with one click, follow the charts, and set alert
                        rules for brute-force attempts or mass deletes.
                    </p>
                </div>
            </div>
        </div>

        <div class="row pb-5 content justify-content-between">
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="real-time-notifications">Notifications on Your Terms <a class="home-anchor" href="#real-time-notifications" aria-label="Link to this section">#</a></h3>
                    <p>
                        Follow the content that matters to you and get an e-mail when
                        something is published below it, at once or as a daily, weekly or
                        monthly digest.
                    </p>
                    <p>
                        The notification status page shows pending events, subscriptions and
                        recent runs, with Run now and a dry-run preview.
                    </p>
                </div>
            </div>
            <div class="col-lg-6 col-xxl-6 pt-5 pt-lg-0 order-1 order-lg-2 aos-init" data-aos="fade-left">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/real-time-notifications-6015b.webp"|ezimage()}>
                    <source src={"exp/videos/real-time-notifications-6015b.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
        </div>

        <div class="row pt-5 pb-5 content justify-content-between">
            <div class="col-lg-6 col-xxl-6 pt-5 pb-5 order-1 order-lg-0 aos-init" data-aos="fade-right">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/advanced-url-management-6015.webp"|ezimage()}>
                    <source src={"exp/videos/advanced-url-management-6015.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="advanced-url-management">Advanced URL Management <a class="home-anchor" href="#advanced-url-management" aria-label="Link to this section">#</a></h3>
                    <p>
                        Give any page extra URL aliases in a few keystrokes, next to the
                        addresses generated from its name.
                    </p>
                    <p>
                        Renamed or moved pages keep their old addresses as 301 redirects, and
                        URL maps import and export with a preview first, so links keep
                        working.
                    </p>
                </div>
            </div>
        </div>

        <div class="row pb-5 content justify-content-between">
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="instant-search">Search as You Type <a class="home-anchor" href="#instant-search" aria-label="Link to this section">#</a></h3>
                    <p>
                        The header search suggests content, pages of PDF documents, user
                        accounts, content classes and administration pages in groups while you
                        type.
                    </p>
                    <p>
                        Each group shows only what you may see, and View all results opens the
                        full search with filters and sorting.
                    </p>
                </div>
            </div>
            <div class="col-lg-6 col-xxl-6 pt-5 pt-lg-0 order-1 order-lg-2 aos-init" data-aos="fade-left">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/instant-search-6015b.webp"|ezimage()}>
                    <source src={"exp/videos/instant-search-6015b.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
        </div>

        <div class="row pt-5 pb-5 content justify-content-between">
            <div class="col-lg-6 col-xxl-6 pt-5 pb-5 order-1 order-lg-0 aos-init" data-aos="fade-right">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/cache-control-6015.webp"|ezimage()}>
                    <source src={"exp/videos/cache-control-6015.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="cache-control">Every Cache in One Place <a class="home-anchor" href="#cache-control" aria-label="Link to this section">#</a></h3>
                    <p>
                        Setup &gt; Caches lists every cache with what it holds, where it
                        lives, and when it was last cleared and by whom.
                    </p>
                    <p>
                        Clear one cache, a group or everything after an in-place confirmation,
                        including the HTTP cache, OPcache and Velocity's response cache.
                    </p>
                </div>
            </div>
        </div>

        <div class="row pb-5 content justify-content-between">
            <div class="col-lg-5 col-xxl-5 pt-4 pt-lg-0 d-lg-flex align-items-center aos-init" data-aos="fade-up">
                <div>
                    <h3 id="flexible-extensions">Flexible Extensions <a class="home-anchor" href="#flexible-extensions" aria-label="Link to this section">#</a></h3>
                    <p>
                        Setup &gt; Extensions shows each extension as a card with its version,
                        license, dependencies and real loading position.
                    </p>
                    <p>
                        Reorder, activate or deactivate extensions and review the risks before
                        anything is written. Develop your own or install new ones as your team
                        grows.
                    </p>
                    <p>
                        <a class="btn btn-gradient px-4" href="/extensions">
                            Browse Extensions
                        </a>
                    </p>
                </div>
            </div>
            <div class="col-lg-6 col-xxl-6 pt-5 pt-lg-0 order-1 order-lg-2 aos-init" data-aos="fade-left">
                <video class="js-video-trigger js-lazy-video features-video mx-auto" width="640" height="360" preload="none" muted loop playsinline
                    disablepictureinpicture data-poster={"exp/videos/flexible-extensions-6015.webp"|ezimage()}>
                    <source src={"exp/videos/flexible-extensions-6015.mp4"|ezimage()} type="video/mp4">
                </video>
            </div>
        </div>
    </div>
</section>
{/if}
{* home-trim 2026-12-01: "Works with Any Database" only on /about/introduction *}
{if $is_intro}
<section class="colorful-section">
    <div class="position-absolute w-100 bottom-0" style="left: 0">
        <svg class="waves" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink"
            viewBox="24 24 150 40" preserveAspectRatio="none" shape-rendering="auto">
            <defs>
                <path id="gentle-wave-2" d="M-160 44c30 0 58-18 88-18s 58 18 88 18 58-18 88-18 58 18 88 18 v44h-352z">
                </path>
            </defs>
            <g class="moving-waves">
                <use xlink:href="#gentle-wave-2" x="48" y="-1" fill="rgba(255,255,255,0.05)"></use>
                <use xlink:href="#gentle-wave-2" x="48" y="3" fill="rgba(255,255,255,0.06)"></use>
                <use xlink:href="#gentle-wave-2" x="48" y="5" fill="rgba(255,255,255,0.07)"></use>
                <use xlink:href="#gentle-wave-2" x="48" y="8" fill="rgba(255,255,255,0.08)"></use>
                <use xlink:href="#gentle-wave-2" x="48" y="13" fill="rgba(255,255,255,0.09)"></use>
                <use xlink:href="#gentle-wave-2" x="48" y="16" fill="rgba(255,255,255,0.11)"></use>
            </g>
        </svg>
    </div>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-10 colorful-card">
                <h2 id="any-database" class="text-center display-5 fw-bold mb-4">
                    Works with Any Database <a class="home-anchor" href="#any-database" aria-label="Link to this section">#</a>
                </h2>
                <p class="text-center text-muted fs-6 fw-semibold mb-4">
                    Exponential integrates seamlessly with all major database systems.
                    From relational to NoSQL and even fully custom solutions via plugins,
                    you retain complete flexibility over your data architecture.
                </p>
                <div class="splide app-scroller">
                    <div class="splide__track">
                        <div class="splide__list app-list">

                            <!-- MariaDB -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/mariadb.svg"|ezimage()} alt="MariaDB" width="48"
                                    height="48">
                                <div>
                                    <p>MariaDB</p>
                                    <p class="text-muted">Relational Database</p>
                                </div>
                            </div>

                            <!-- SQLite -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/sqlite.svg"|ezimage()} alt="SQLite" width="48"
                                    height="48">
                                <div>
                                    <p>SQLite</p>
                                    <p class="text-muted">Embedded Database</p>
                                </div>
                            </div>

                            <!-- MySQL -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/mysql.svg"|ezimage()}
                                    alt="MySQL" width="48" height="48">
                                <div>
                                    <p>MySQL</p>
                                    <p class="text-muted">Relational Database</p>
                                </div>
                            </div>

                            <!-- PostgreSQL -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/postgresql.svg"|ezimage()}
                                    alt="PostgreSQL" width="48" height="48">
                                <div>
                                    <p>PostgreSQL</p>
                                    <p class="text-muted">Advanced RDBMS</p>
                                </div>
                            </div>

                            <!-- Oracle -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/oracle.svg"|ezimage()}
                                    alt="Oracle DB" width="48" height="48">
                                <div>
                                    <p>Oracle</p>
                                    <p class="text-muted">Enterprise Database</p>
                                </div>
                            </div>

                            <!-- MongoDB -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/mongodb.svg"|ezimage()}
                                    alt="MongoDB" width="48" height="48">
                                <div>
                                    <p>MongoDB</p>
                                    <p class="text-muted">NoSQL Database</p>
                                </div>
                            </div>

                            <!-- SQL Server -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/microsoftsqlserver.svg"|ezimage()}
                                    alt="SQL Server" width="48" height="48">
                                <div>
                                    <p>SQL Server</p>
                                    <p class="text-muted">Microsoft RDBMS</p>
                                </div>
                            </div>

                            <!-- MS Access -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/ms-sql-server.png"|ezimage()} alt="MS Access" width="48"
                                    height="48">
                                <div>
                                    <p>MS Access</p>
                                    <p class="text-muted">Desktop Database</p>
                                </div>
                            </div>

                            <!-- Custom DB via Plugins -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/kde.svg"|ezimage()} alt="Custom Database" width="48"
                                    height="48">
                                <div>
                                    <p>Custom Databases</p>
                                    <p class="text-muted">Via Plugin System</p>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
{/if}
{* home-trim 2026-12-01: "Empowering Teams, Amplifying Impact" only on /about/introduction *}
{if $is_intro}
<section class="colorful-section" id="impact">
    <div class="position-absolute w-100 bottom-0" style="left: 0">
        <svg class="waves" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink"
            viewBox="24 24 150 40" preserveAspectRatio="none" shape-rendering="auto">
            <defs>
                <path id="gentle-wave-3" d="M-160 44c30 0 58-18 88-18s 58 18 88 18 58-18 88-18 58 18 88 18 v44h-352z">
                </path>
            </defs>
            <g class="moving-waves">
                <use xlink:href="#gentle-wave-3" x="48" y="-1" fill="rgba(255,255,255,0.05)"></use>
                <use xlink:href="#gentle-wave-3" x="48" y="3" fill="rgba(255,255,255,0.06)"></use>
                <use xlink:href="#gentle-wave-3" x="48" y="5" fill="rgba(255,255,255,0.07)"></use>
                <use xlink:href="#gentle-wave-3" x="48" y="8" fill="rgba(255,255,255,0.08)"></use>
                <use xlink:href="#gentle-wave-3" x="48" y="13" fill="rgba(255,255,255,0.09)"></use>
                <use xlink:href="#gentle-wave-3" x="48" y="16" fill="rgba(255,255,255,0.11)"></use>
            </g>
        </svg>
    </div>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-10 colorful-card">
                <h2 class="text-center display-5 fw-bold mb-4">
                    Empowering Teams, Amplifying Impact <a class="home-anchor" href="#impact" aria-label="Link to this section">#</a>
                </h2>
                <p class="text-center text-muted fs-6 fw-semibold mb-4">
                    Exponential gives your team the tools to create, manage, and
                    deliver content faster, smarter, and at scale — all from one
                    unified platform.
                </p>
                <div class="video-wrapper" id="empowering-video" style="display: block; margin: 0 auto;">
                    <video class="features-video js-lazy-video" width="640" height="360" preload="none" muted loop playsinline
                        disablepictureinpicture data-poster={"exp/videos/empowering-teams.webp"|ezimage()}>
                        <source src={"exp/videos/empowering-teams.mp4"|ezimage()} type="video/mp4">
                    </video>
                    <div class="play-overlay" aria-hidden="true"></div>
                </div>
            </div>
        </div>
    </div>
</section>
{/if}
{* home-trim 2026-12-01: "Multi-Platform" only on /about/introduction *}
{if $is_intro}
<section class="colorful-section">
    <div class="position-absolute w-100 bottom-0" style="left: 0">
        <svg class="waves" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink"
            viewBox="24 24 150 40" preserveAspectRatio="none" shape-rendering="auto">
            <defs>
                <path id="gentle-wave-4" d="M-160 44c30 0 58-18 88-18s 58 18 88 18 58-18 88-18 58 18 88 18 v44h-352z">
                </path>
            </defs>
            <g class="moving-waves">
                <use xlink:href="#gentle-wave-4" x="48" y="-1" fill="rgba(255,255,255,0.05)"></use>
                <use xlink:href="#gentle-wave-4" x="48" y="3" fill="rgba(255,255,255,0.06)"></use>
                <use xlink:href="#gentle-wave-4" x="48" y="5" fill="rgba(255,255,255,0.07)"></use>
                <use xlink:href="#gentle-wave-4" x="48" y="8" fill="rgba(255,255,255,0.08)"></use>
                <use xlink:href="#gentle-wave-4" x="48" y="13" fill="rgba(255,255,255,0.09)"></use>
                <use xlink:href="#gentle-wave-4" x="48" y="16" fill="rgba(255,255,255,0.11)"></use>
            </g>
        </svg>
    </div>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-10 colorful-card">
                <h2 id="multi-platform" class="text-center display-5 fw-bold mb-4">
                    Multi-Platform - Write Once, Run on Any OS <a class="home-anchor" href="#multi-platform" aria-label="Link to this section">#</a>
                </h2>
                <p class="text-center text-muted fs-6 fw-semibold mb-4">
                    Exponential is fully compatible with all major operating systems,
                    giving you the freedom to manage content from Windows, macOS, Linux or BSD.
                    Write Once. Your workflow stays seamless, no matter the platform you choose. Self host with ease!
                </p>
                <div class="splide app-scroller">
                    <div class="splide__track">
                        <div class="splide__list app-list">

                            <!-- Linux -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/linux.svg"|ezimage()}
                                    alt="Linux" width="48" height="48">
                                <div>
                                    <p>Linux</p>
                                    <p class="text-muted">Operating System</p>
                                </div>
                            </div>

                            <!-- macOS -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/apple.svg"|ezimage()}
                                    alt="macOS" width="48" height="48">
                                <div>
                                    <p>macOS</p>
                                    <p class="text-muted">Operating System</p>
                                </div>
                            </div>

                            <!-- Windows -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/windows11.svg"|ezimage()}
                                    alt="Windows" width="48" height="48">
                                <div>
                                    <p>Windows</p>
                                    <p class="text-muted">Operating System</p>
                                </div>
                            </div>

                            <!-- FreeBSD -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/freebsd.svg"|ezimage()} alt="FreeBSD" width="48"
                                    height="48">
                                <div>
                                    <p>FreeBSD</p>
                                    <p class="text-muted">Operating System</p>
                                </div>
                            </div>

                            <!-- OpenBSD -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/openbsd.svg"|ezimage()} alt="OpenBSD" width="48"
                                    height="48">
                                <div>
                                    <p>OpenBSD</p>
                                    <p class="text-muted">Operating System</p>
                                </div>
                            </div>

                            <!-- NetBSD -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/netbsd.svg"|ezimage()} alt="NetBSD" width="48"
                                    height="48">
                                <div>
                                    <p>NetBSD</p>
                                    <p class="text-muted">Operating System</p>
                                </div>
                            </div>

                            <!-- Haiku -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/haiku.svg"|ezimage()} alt="Haiku OS"
                                    width="48" height="48">
                                <div>
                                    <p>Haiku OS</p>
                                    <p class="text-muted">Operating System</p>
                                </div>
                            </div>

                            <!-- Solaris -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/solaris.webp"|ezimage()}
                                    alt="Solaris" width="48" height="48">
                                <div>
                                    <p>Solaris</p>
                                    <p class="text-muted">Unix OS</p>
                                </div>
                            </div>

                            <!-- Ubuntu -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/ubuntu.svg"|ezimage()}
                                    alt="Ubuntu" width="48" height="48">
                                <div>
                                    <p>Ubuntu</p>
                                    <p class="text-muted">Linux Distribution</p>
                                </div>
                            </div>

                            <!-- Darwin -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/img/os/darwin.webp"|ezimage()} alt="Darwin" width="48" height="48">
                                <div>
                                    <p>Darwin</p>
                                    <p class="text-muted">Unix-based Core OS</p>
                                </div>
                            </div>

                            <!-- Red Hat -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/redhat.svg"|ezimage()} alt="Red Hat" width="48"
                                    height="48">
                                <div>
                                    <p>Red Hat</p>
                                    <p class="text-muted">Enterprise Linux</p>
                                </div>
                            </div>

                            <!-- CentOS -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/centos.svg"|ezimage()} alt="CentOS" width="48"
                                    height="48">
                                <div>
                                    <p>CentOS</p>
                                    <p class="text-muted">Linux Distribution</p>
                                </div>
                            </div>

                            <!-- AlmaLinux -->
                            <div class="splide__slide d-flex align-items-center gap-3">
                                <img src={"exp/tech-icons/almalinux.svg"|ezimage()} alt="AlmaLinux" width="48"
                                    height="48">
                                <div>
                                    <p>AlmaLinux</p>
                                    <p class="text-muted">Enterprise Linux</p>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
{/if}






{*
<section class="pricing-section py-5" id="pricing">
    <div class="container" style="max-width: 1100px">
        <div class="row mb-5">
            <div class="col-12 text-center">
                <h2 class="display-4 fw-bold mb-2">
                    <span class="gradient-text">Simple Pricing, Maximum Value</span>
                </h2>
                <p class="text-center text-muted fs-6 fw-semibold mb-4">
                    Choose a plan that scales with your team. Transparent, flexible
                    pricing designed to give you all the features you need—nothing
                    hidden, everything included
                </p>
                <h3 class="display-5 fw-bold mb-4">Find The Best Plan For You</h3>
            </div>
        </div>

        <div class="row mb-5 justify-content-center">
            <div class="col-lg-11">
                <div class="pricing-table-wrapper">
                    <div class="table-responsive">
                        <table class="table pricing-table">
                            <thead>
                                <tr>
                                    <th scope="col" class="feature-col">Feature</th>
                                    <th scope="col" class="plan-col free-col">
                                        <div class="plan-header">
                                            <h4 class="fw-bold">Free</h4>
                                        </div>
                                    </th>
                                    <th scope="col" class="plan-col lifetime-col">
                                        <div class="plan-header">
                                            <h4 class="fw-bold">Development</h4>
                                        </div>
                                    </th>
                                    <th scope="col" class="plan-col subscription-col">
                                        <div class="plan-header">
                                            <h4 class="fw-bold">Subscription</h4>
                                        </div>
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="feature-name">Smart Content</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">No-limit to number of pages</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">No-limit to amount of traffic</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Object-Oriented</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Role-Based Access Control</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Real-Time Notifications</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Advanced URL Management</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Built-In Image Generation</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Browser-Based Control</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Dynamic Templates</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Database Flexibility</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Content Import / Export</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Flexible Extensions</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Custom Development</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">AI Agents Understand How to Use</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Publish content via REST APIs using AI Agents</td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Custom Feature Development by 7x</td>
                                    <td class="text-center">
                                        <i class="bi bi-x-lg text-danger fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">Custom Theme Design Development by 7x</td>
                                    <td class="text-center">
                                        <i class="bi bi-x-lg text-danger fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">One to One Support</td>
                                    <td class="text-center">
                                        <i class="bi bi-x-lg text-danger fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name">
                                        <div class="d-flex align-items-center">
                                            Hosting Support
                                        </div>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-x-lg text-danger fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                    <td class="text-center">
                                        <i class="bi bi-check-lg text-success fs-4"></i>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="feature-name fw-bold">Cost</td>
                                    <td class="text-center">
                                        <span class="fw-bold text-muted">Free</span>
                                    </td>
                                    <td class="text-center">
                                        <span class="fw-bold text-muted">$3700 one-time</span>
                                    </td>
                                    <td class="text-center">
                                        <span class="fw-bold text-muted">$1600/month</span>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
*}
<section class="pt-5">
    <div class="container" style="max-width: 1100px">
        <div class="row">
            <div class="col-12 text-center">
                <h1 id="open-transparent-ready" class="title">
                    <span class="gradient-text">Open, Transparent, Ready</span> <a class="home-anchor" href="#open-transparent-ready" aria-label="Link to this section">#</a>
                </h1>
                <p class="text-center text-muted fs-6 fw-semibold">
                    See how Exponential works under the hood and join the development
                    journey
                </p>
                <a href="https://github.com/se7enxweb/exponential" target="_blank"
                    class="d-inline-flex gap-3 align-items-center justify-content-center p-3 border border-dark border-opacity-50 rounded link-dark text-decoration-none mt-3">
                    <i class="bi bi-github display-2"></i>
                    <span class="d-flex flex-column align-items-start">
                        <span class="mb-1 fs-4 fw-semibold">View on GitHub</span>
                        <span class="text-muted">
                            Star us and follow our journey!
                        </span>
                    </span></a>
            </div>
        </div>
        {include uri='design:parts/github_activity.tpl'}
    </div>
</section>
{include uri='design:parts/install_card.tpl'}
{include uri='design:parts/docs_card.tpl'}
{include uri='design:parts/techdeck_card.tpl'}
{include uri='design:parts/world_card.tpl'}

{* def $node_view_count_limit=2 *}

{include uri='design:parts/views.tpl'}
{include uri='design:parts/video_modal.tpl'}
