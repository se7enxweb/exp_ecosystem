{* Full view of the Partner page (folder node 949, /partner; override.ini of the exp siteaccess, [full_partner_page]).
   Benefits first (option A of the 2026-12-05 redesign, chosen by the owner) with the questions of option C: a header
   with the offer, the call to action and five facts; what a partner gets; the eight levels as cards with an Order link
   to each plan in the 7x store; how to join in five steps; the questions a company asks before it subscribes; one
   closing call to action; links to the program pages.
   Every price and fact comes from /partner, /partner/benefits and the store (store.se7enx.com, Exponential Partners).
   The node's own text and its children are not shown here; they stay at their own addresses (linked at the bottom).
   Note: step 4 (parts/partner/steps.tpl) says the partnership agreement is sent with
   the approval; a link to the agreement document can be added there.
   Parts: parts/partner/{benefits,levels,steps,faq}.tpl. Styles: stylesheets/download.css (dl-*),
   stylesheets/stackcompare.css (--sc-* tokens, sc-eyebrow), stylesheets/community.css (cm-path) and
   stylesheets/partner.css (pt-*). 2026-12-05. *}
<article class="dl-page pt-page" id="pt-page">
    <header class="dl-head pt-hero">
        <p class="sc-eyebrow">Exponential Partner Program, provided by the Exponential Foundation</p>
        <h1 class="dl-title">Build your business on Exponential, with its maintainers behind you</h1>
        <div class="dl-lead"><p>For agencies, integrators, designers, hosting companies, resellers, trainers and students who deliver
            products and services based on Exponential. Earn commissions, resell under your own name, get found by customers,
            and get answers from the Exponential Foundation and the maintainers of Exponential.</p></div>
        <div class="pt-cta-row">
            <a class="dl-btn dl-btn-primary pt-cta" href="/partner/apply/contact-us">Apply to become a partner</a>
            <a class="dl-btn pt-cta" href="#levels">Compare the 8 levels</a>
        </div>
        <ul class="dl-stats">
            <li><b>8</b> levels, Student to Platinum</li>
            <li>from <b>$25</b> a month</li>
            <li><b>10% / 20%</b> referral commission</li>
            <li>decision in <b>10</b> working days</li>
            <li>or join <b>free</b> with 5,000 points a year</li>
        </ul>
    </header>

    <section class="dl-section" id="benefits" aria-labelledby="pt-benefits-title">
        <p class="sc-eyebrow">What you get</p>
        <h2 class="dl-h2" id="pt-benefits-title">Six reasons partners join</h2>
        <p class="dl-sub">Every partner gets all of this from the first level on; higher levels add faster support, discounts and marketing.</p>
        {include uri='design:parts/partner/benefits.tpl'}
    </section>

    <section class="dl-section" id="levels" aria-labelledby="pt-levels-title">
        <p class="sc-eyebrow">Levels and prices</p>
        <h2 class="dl-h2" id="pt-levels-title">Pick the level that fits your business</h2>
        <p class="dl-sub">Monthly, in US dollars, ordered and billed through the 7x store. Apply first, then order the plan of your level. You are upgraded as soon as you qualify.</p>
        {include uri='design:parts/partner/levels.tpl'}
        <p class="dl-note">The store and the <a href="/partner/benefits">Benefits page</a> are authoritative; the Exponential Foundation may change the program.
            For Basic, a Kick-Off Package (program fee, a book, online training, certification and 8 hours of support) is offered for $3,200.</p>
    </section>

    <section class="dl-section" id="join" aria-labelledby="pt-join-title">
        <p class="sc-eyebrow">How to join</p>
        <h2 class="dl-h2" id="pt-join-title">From application to partner in five steps</h2>
        {include uri='design:parts/partner/steps.tpl'}
    </section>

    <section class="dl-section" id="faq" aria-labelledby="pt-faq-title">
        <p class="sc-eyebrow">Before you subscribe</p>
        <h2 class="dl-h2" id="pt-faq-title">Questions</h2>
        {include uri='design:parts/partner/faq.tpl'}
    </section>

    <section class="pt-band" aria-labelledby="pt-cta-title">
        <h2 class="dl-h2" id="pt-cta-title">Ready to grow with Exponential?</h2>
        <p>Tell us who you are and what you build: your company, your team and examples of your work.</p>
        <a class="dl-btn dl-btn-primary pt-cta" href="/partner/apply/contact-us">Apply to become a partner</a>
        <p class="pt-band-note">Questions first? <a href="/partner/contact-us">Write to the partner team</a>.</p>
    </section>

    <ul class="dl-links pt-more">
        <li><a href="/partner/program">The full program</a></li>
        <li><a href="/partner/requirements">Requirements</a></li>
        <li><a href="/partner/partner-classes">Partner profiles</a></li>
        <li><a href="https://doc.exponential.earth/exphelp/viewer/help/partners/partners-start-here.md">Partners: start here</a></li>
        <li><a href="https://doc.exponential.earth/exphelp/viewer/help/partners/partner-faq.md">Partner FAQ</a></li>
    </ul>
</article>
