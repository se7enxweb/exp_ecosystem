{* Partner page (full/partner.tpl, node 949), 2026-12-05: the eight Exponential Partner Program levels as cards.
   Facts as published on /partner, /partner/benefits and in the 7x store (store.se7enx.com, Exponential Partners);
   change them there first, then here. Order links go to the level's plan in the store. Response times are written
   as the levels state them ("within N hours"). Styles: stylesheets/download.css (dl-*), stylesheets/partner.css (pt-*). *}
{def $pt_store='https://store.se7enx.com/services/exponential-partners/'
     $pt_levels=array(
        hash( 'name', 'Student', 'kicker', 'Students only', 'slug', 'student', 'price', '$25',
              'who', 'Students, universities and schools. Not for commercial use.',
              'tickets', '2 a week', 'response', 'within 36 hours', 'meetings', '1 a quarter', 'revenue', 'none',
              'services', '', 'subs', '', 'lead', '', 'adds', 'Community support only' ),
        hash( 'name', 'Now', 'kicker', 'Learning partner', 'slug', 'now', 'price', '$45',
              'who', 'Individuals and small teams exploring Exponential.',
              'tickets', '2 a week', 'response', 'within 36 hours', 'meetings', '1 a quarter', 'revenue', 'none',
              'services', '', 'subs', '', 'lead', '', 'adds', 'Every partner benefit' ),
        hash( 'name', 'Starter', 'kicker', 'Learning partner', 'slug', 'starter', 'price', '$175',
              'who', 'Freelancers, startups and growing developers.',
              'tickets', '15 a month', 'response', 'within 36 hours', 'meetings', '1 a quarter', 'revenue', 'none',
              'services', '', 'subs', '', 'lead', '6', 'adds', 'Basic installation support' ),
        hash( 'name', 'Basic', 'kicker', 'Learning partner', 'slug', 'basic', 'price', '$300',
              'who', 'Small to mid-size firms with project experience.',
              'tickets', '15 a month', 'response', 'within 24 hours', 'meetings', '3 a quarter', 'revenue', 'none',
              'services', '', 'subs', '', 'lead', '5', 'adds', 'Extra visibility on share.exponential.earth' ),
        hash( 'name', 'Professional', 'kicker', 'Qualified partner', 'slug', 'professional', 'price', '$500',
              'who', 'Partners with proven knowledge and competence.',
              'tickets', '5 a week', 'response', 'within 12 hours', 'meetings', '2 a month', 'revenue', '$1,800 a quarter',
              'services', '5%', 'subs', '', 'lead', '4', 'adds', 'Pre-sales support, project referrals, white-label Exponential services' ),
        hash( 'name', 'Silver', 'kicker', 'Qualified partner', 'slug', 'silver', 'price', '$800',
              'who', 'Partners who share leads, projects and customer meetings with the Exponential Foundation.',
              'tickets', '7 a week', 'response', 'within 12 hours', 'meetings', '3 a month', 'revenue', '$3,000 a quarter',
              'services', '10%', 'subs', '15%', 'lead', '3', 'adds', 'Joint marketing, product roadmap requests' ),
        hash( 'name', 'Gold', 'kicker', 'Experienced partner', 'slug', 'gold', 'price', '$1,000',
              'who', 'Experienced partners with enterprise-level projects delivered.',
              'tickets', '10 a week', 'response', 'within 4 hours', 'meetings', '6 a quarter', 'revenue', '$4,500 a quarter',
              'services', '15%', 'subs', '20%', 'lead', '2', 'adds', 'Co-marketing budget of up to 5%, high placement' ),
        hash( 'name', 'Platinum', 'kicker', 'Expert partner', 'slug', 'platinum', 'price', '$2,600',
              'who', 'Agencies, resellers and businesses with many websites, in a strategic alliance with the Exponential Foundation.',
              'tickets', '15 a week', 'response', 'within 3 hours', 'meetings', '12 a quarter', 'revenue', '$7,500 a quarter',
              'services', '20%', 'subs', '25%', 'lead', '1', 'adds', 'Priority marketing placement' )
     )}
<ul class="pt-levels">
{foreach $pt_levels as $pt_level}
    <li class="pt-level{if eq( $pt_level.slug, 'professional' )} pt-level-mark{/if}">
        <p class="dl-kicker">{$pt_level.kicker}</p>
        <h3 class="pt-level-name">{$pt_level.name}</h3>
        <p class="pt-price"><b>{$pt_level.price}</b> / month</p>
        <p class="pt-level-who">{$pt_level.who}</p>
        <ul class="pt-level-facts">
            <li>GitHub issue tickets: {$pt_level.tickets}</li>
            <li>Response {$pt_level.response}</li>
            <li>Guidance meetings: {$pt_level.meetings}</li>
            {if ne( $pt_level.revenue, 'none' )}<li>Revenue from {$pt_level.revenue}</li>{/if}
            <li>{$pt_level.adds}</li>
        </ul>
        {if eq( $pt_level.slug, 'professional' )}<p class="pt-level-flag">White-label Exponential services start here</p>{/if}
        <a class="dl-btn pt-level-order" href="{concat( $pt_store, 'exponential-', $pt_level.slug, '-partner-plan' )}">Order {$pt_level.name}</a>
    </li>
{/foreach}
</ul>
{undef $pt_store $pt_levels}
