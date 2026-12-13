{* Image - Line view *}
{def $orig_img_url=$node.data_map.image.content.original.url|ezurl
     $img_alias=$node.data_map.image.content.screenshot
     $img_loading='lazy'
     $img_fetchpriority='low'}

{if and( is_set( $index ), $index|eq( 0 ) )}
    {set $img_loading='eager'
         $img_fetchpriority='high'}
{/if}

{if or( is_unset( $img_alias ), $img_alias.is_valid|not )}
    {set $img_alias=$node.data_map.image.content.original}
{/if}

<div class="content-view-line">
    <div class="class-image">

    <h2>{$node.name|wash}</h2>

    <div class="content-image screenshots">
        <div class="changelog-img-wrap">
            <img src={$img_alias.url|ezurl} width="{$img_alias.width}" height="{$img_alias.height}" loading="{$img_loading}" decoding="async" fetchpriority="{$img_fetchpriority}" alt="{$node.name|wash}" style="max-width:100%; height:auto;" data-fallback="{$node.data_map.image.content.original.url}" />
            <a href={$orig_img_url} class="changelog-img-expand" target="_blank" rel="noopener" title="See Original Full Sized Image">
                <i class="bi bi-arrows-fullscreen"></i>
            </a>
        </div>
    </div>

    {if $node.data_map.caption.has_content}
    <div class="attribute-caption screenshot-caption">
        {attribute_view_gui attribute=$node.data_map.caption}
    </div>
    {/if}

    </div>
</div>
{undef $orig_img_url $img_alias $img_loading $img_fetchpriority}
