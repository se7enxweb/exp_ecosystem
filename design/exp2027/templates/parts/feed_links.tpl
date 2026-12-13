{* RSS and Atom feeds of one page (owner 2026-12-13): the changelog (node 4171) and the news (node 966).
   Feeds are kernel RSS exports (Setup, RSS): rss/feed/<access URL>. One map for both uses:
     mode='head': <link rel="alternate"> elements, from link.tpl (inside the pagelayout's head cache-block, keyed by URI)
     mode='body': the visible feed links at the top of the page content, from the page's full view template
   Parameters: node_id, mode. Styles: stylesheets/main.css (.exp-feed-links). *}
{def $feed_map = hash( 4171, hash( 'title', 'Exponential Changelog', 'rss', 'changelog', 'atom', 'changelog-atom' ),
                       966,  hash( 'title', 'Exponential News', 'rss', 'news', 'atom', 'news-atom' ) )}
{if and( is_set( $node_id ), is_set( $feed_map[$node_id] ) )}
{def $feed = $feed_map[$node_id]}
{if eq( $mode, 'head' )}
<link rel="alternate" type="application/rss+xml" title="{$feed.title|wash} (RSS)" href={concat( 'rss/feed/', $feed.rss )|ezurl( , 'full' )} />
<link rel="alternate" type="application/atom+xml" title="{$feed.title|wash} (Atom)" href={concat( 'rss/feed/', $feed.atom )|ezurl( , 'full' )} />
{else}
<ul class="exp-feed-links" aria-label="Subscribe to {$feed.title|wash}">
    <li><a class="exp-feed-link" href={concat( 'rss/feed/', $feed.rss )|ezurl} type="application/rss+xml" rel="alternate" aria-label="{$feed.title|wash}: RSS feed"><svg class="exp-feed-icon" viewBox="0 0 24 24" width="16" height="16" aria-hidden="true" focusable="false"><circle cx="6.18" cy="17.82" r="2.18" fill="currentColor"/><path fill="currentColor" d="M4 4.44v2.83c7.03 0 12.73 5.7 12.73 12.73h2.83c0-8.59-6.97-15.56-15.56-15.56zm0 5.66v2.83c3.9 0 7.07 3.17 7.07 7.07h2.83c0-5.47-4.43-9.9-9.9-9.9z"/></svg><span>RSS</span></a></li>
    <li><a class="exp-feed-link" href={concat( 'rss/feed/', $feed.atom )|ezurl} type="application/atom+xml" rel="alternate" aria-label="{$feed.title|wash}: Atom feed"><svg class="exp-feed-icon" viewBox="0 0 24 24" width="16" height="16" aria-hidden="true" focusable="false"><circle cx="6.18" cy="17.82" r="2.18" fill="currentColor"/><path fill="currentColor" d="M4 4.44v2.83c7.03 0 12.73 5.7 12.73 12.73h2.83c0-8.59-6.97-15.56-15.56-15.56zm0 5.66v2.83c3.9 0 7.07 3.17 7.07 7.07h2.83c0-5.47-4.43-9.9-9.9-9.9z"/></svg><span>Atom</span></a></li>
</ul>
{/if}
{undef $feed}
{/if}
{undef $feed_map}
