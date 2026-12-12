{* Home page, right after the stack chooser: "Headless Out of the Box", the REST, GraphQL and JSON services of the
   Exponential 6.0.15 kernel for apps and decoupled front ends. Every fact and command is taken from the 6.0.15
   documentation (features/6.0/graphql.md, guides/rest-api-v1-and-v2.md, INTEGRATING.md section 6, the
   exp:graphql:starter command page); the live call answers on the public demo (checked 2026-11-12). Sign-in is OAuth2
   tokens and personal API keys (no JWT in the kernel). REST v2 creates, updates and removes (ezprestapi 1.2.9 with
   the kernel's expContentWriter). Styles: stylesheets/stackcompare.css (.sc-headless*); copy buttons: javascript/copycode.js. *}
<section class="sc-docsec sc-headless" id="headless" aria-labelledby="sc-headless-title">
    <div class="container">
        <p class="sc-eyebrow">REST &middot; GraphQL &middot; JSON services &middot; webhooks</p>
        <h2 class="sc-demo-title" id="sc-headless-title"><span class="gradient-text">Headless</span> Out of the Box <a class="home-anchor" href="#headless" aria-label="Link to this section">#</a></h2>
        <p class="sc-lead">Exponential is ready to run your app's back end the day you install it. REST, GraphQL and JSON
            services are built into the kernel, not bolted on: no second stack, no plugin hunt. Switch the API on with one
            command, generate a working front end from your own content model, and ship a web, mobile or partner app in
            minutes, not weeks.</p>

        <ul class="sc-stats sc-headless-stats">
            <li><b>REST</b> v1 and v2</li>
            <li><b>GraphQL</b> schema from your classes</li>
            <li><b>5</b> starter kits, mobile included</li>
            <li><b>Real time</b> webhooks and subscriptions</li>
            <li><b>OAuth2</b> and personal API keys</li>
        </ul>

        <div class="sc-headless-grid">
            <ul class="sc-headless-tiles">
                <li>
                    <h3>GraphQL API</h3>
                    <p>Every content class becomes a type and every attribute a field. Queries, search, tags, layouts,
                        persisted queries with a response cache, and mutations that run the same policies, workflows and
                        audit as the administration. A playground in Setup &gt; GraphQL.</p>
                    <a href="https://doc.exponential.earth/exphelp/viewer/features/6.0/graphql.md">The GraphQL API</a>
                </li>
                <li>
                    <h3>REST API v1 and v2</h3>
                    <p>Read nodes, objects, fields and child lists in pages at <code>/api/ezp/v1</code> and
                        <code>/api/ezp/v2</code>; create, update and remove at v2, with form fields or JSON. Existing v1 apps keep working,
                        answer for answer.</p>
                    <a href="https://doc.exponential.earth/exphelp/viewer/guides/rest-api-v1-and-v2.md">REST API v1 and v2</a>
                </li>
                <li>
                    <h3>Apps in minutes</h3>
                    <p><code>exp:graphql:starter</code> writes a ready front end with one query per content class:
                        plain HTML, Next.js, Nuxt, Astro, or Expo for iOS and Android.</p>
                    <a href="https://doc.exponential.earth/exphelp/viewer/examples/commands/expgraphqlstarter.md">The starter kits</a>
                </li>
                <li>
                    <h3>Real time</h3>
                    <p>Signed webhooks for publish, update, move, hide and delete, with retries, and GraphQL
                        subscriptions over SSE, or WebSocket on Velocity. Your app hears about changes as they happen.</p>
                    <a href="https://doc.exponential.earth/exphelp/viewer/features/6.0/graphql.md#real-time-webhooks-and-subscriptions">Webhooks and subscriptions</a>
                </li>
                <li>
                    <h3>JSON services with ezjscore</h3>
                    <p>Any server function answers as JSON at <code>/ezjscore/call/&lt;server&gt;::&lt;function&gt;</code>,
                        and the remote services open the administration's own actions as an HTTP API.</p>
                    <a href="https://doc.exponential.earth/exphelp/viewer/help/creators/app-creators/json-endpoints-with-ezjscore.md">JSON endpoints with ezjscore</a>
                </li>
                <li>
                    <h3>Secure by default</h3>
                    <p>OAuth2 tokens for apps that act for their users, personal API keys for scripts, CORS per origin,
                        and every call checked against the user's roles and policies, exactly as in the web interface.</p>
                    <a href="https://doc.exponential.earth/exphelp/viewer/help/creators/app-creators/oauth-and-api-keys.md">OAuth and API keys</a>
                </li>
            </ul>

            <div class="sc-window sc-headless-window">
                <div class="sc-chrome">
                    <span class="sc-dots" aria-hidden="true"><span></span><span></span><span></span></span>
                    <span class="sc-address">From install to app</span>
                </div>
                <div class="sc-headless-body">
                    <p class="sc-headless-step"><b>1</b> Switch GraphQL on, let your app's origin call it, make a read key</p>
                    <div class="sc-code">
                        <button type="button" class="sc-copy" data-copy="#sc-headless-cmd1" aria-label="Copy the command that switches GraphQL on">Copy</button>
<pre id="sc-headless-cmd1"><code>./console exp:graphql:enable --siteaccess=site \
  --origin=https://app.example.com --key-for=frontend --apply</code></pre>
                    </div>
                    <p class="sc-headless-step"><b>2</b> Generate an app from your content model</p>
                    <div class="sc-code">
                        <button type="button" class="sc-copy" data-copy="#sc-headless-cmd2" aria-label="Copy the command that generates a starter app">Copy</button>
<pre id="sc-headless-cmd2"><code>./console exp:graphql:starter --kit=expo --to=../my-app \
  --endpoint=https://example.com/api/graphql --apply</code></pre>
                    </div>
                    <p class="sc-headless-step"><b>3</b> Ask for exactly the fields a screen needs</p>
                    <div class="sc-code">
                        <button type="button" class="sc-copy" data-copy="#sc-headless-cmd3" aria-label="Copy the GraphQL query">Copy</button>
<pre id="sc-headless-cmd3"><code>curl -s https://example.com/api/graphql \
  -H "Authorization: Bearer $EXP_API_KEY" \
  -H 'Content-Type: application/json' \
  -d '{ldelim}"query": "{ldelim} node(urlAlias: \"/\") {ldelim} name children(limit: 3) {ldelim} nodes {ldelim} name urlAlias {rdelim} {rdelim} {rdelim} {rdelim}"{rdelim}'</code></pre>
                    </div>
                    <p class="sc-headless-step"><b>Live now</b> A JSON service on the public demo</p>
                    <div class="sc-code">
                        <button type="button" class="sc-copy" data-copy="#sc-headless-cmd4" aria-label="Copy the live JSON call">Copy</button>
<pre id="sc-headless-cmd4"><code>curl -s 'https://demo.exponential.earth/ezjscore/call/expsession::whoami?ContentType=json'</code></pre>
                    </div>
                </div>
            </div>
        </div>

        <p class="sc-docsec-cta sc-headless-cta">
            <a class="sc-demo-btn" href="https://doc.exponential.earth/exphelp/viewer/help/creators/app-creators/headless-exponential.md">Build headless with Exponential</a>
            <a class="sc-docsec-alt" href="https://doc.exponential.earth/exphelp/viewer/help/businesses/mobile-and-headless/mobile-strategy.md">Mobile strategy</a>
            <a class="sc-docsec-alt" href="https://doc.exponential.earth/exphelp/viewer/features/6.0/remote-services-expservices.md">Remote services</a>
        </p>
    </div>
</section>
