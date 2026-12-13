{*if $videoWidth|is_integer|not}{set $videoWidth = ezini( 'YoutubeSettings', 'DefaultWidth', 'embedtag.ini' )}{/if}
{if $videoHeight|is_integer|not}{set $videoHeight = ezini( 'YoutubeSettings', 'DefaultHeight', 'embedtag.ini' )}{/if*}
{*def $embedUrl = fetch( 'embedtag', 'youtube_embed_url', hash( 'video_url', $video ) )*}
{def $embed_url = $video|str_replace( 'youtube.com', 'youtube-nocookie.com' )}
<div class="jvembed jvembed-youtube">
    <iframe width="{$videoWidth}" height="{$videoHeight}" data-src="{$embed_url}" src="about:blank" frameborder="0" loading="lazy" allowfullscreen title="YouTube video"></iframe>
</div>
