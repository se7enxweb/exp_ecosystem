{* One public demo as a card (custom tag demo_card, content.ini [demo_card]; used by the /about/demo page, node 845).
   Screenshot (image = node id of an image object, its original), badge, name, address, the tag's own text (what the
   demo shows and a "What to try" list), the sign-in box with copy buttons (javascript/copycode.js, data-copy-plain:
   no line break is added) and the reset schedule. Up to two sign-ins; without a password the box shows signin_note.
   Styles: stylesheets/demo.css (dm-*) on the --sc-* tokens of stackcompare.css and the dl-btn of download.css.
   2026-12-12. *}
{def $dc_id=cond( and( is_set( $anchor ), $anchor ), $anchor, 'demo-card' )
     $dc_title=cond( and( is_set( $title ), $title ), $title, '' )
     $dc_img_node=false()
     $dc_img=false()
     $dc_signins=array()}
{if and( is_set( $image ), $image )}
    {set $dc_img_node=fetch( 'content', 'node', hash( 'node_id', $image ) )}
{/if}
{if and( $dc_img_node, is_set( $dc_img_node.data_map.image ), $dc_img_node.data_map.image.has_content )}
    {set $dc_img=$dc_img_node.data_map.image.content.original}
{/if}
{if and( is_set( $password ), $password )}
    {set $dc_signins=$dc_signins|append( hash( 'key', 'a', 'label', cond( and( is_set( $signin_label ), $signin_label ), $signin_label, 'Administration' ),
                                                'url', cond( is_set( $admin_url ), $admin_url, '' ), 'user', cond( is_set( $user ), $user, 'admin' ), 'password', $password ) )}
{/if}
{if and( is_set( $password2 ), $password2 )}
    {set $dc_signins=$dc_signins|append( hash( 'key', 'b', 'label', cond( and( is_set( $signin2_label ), $signin2_label ), $signin2_label, 'Second sign-in' ),
                                                'url', cond( is_set( $admin2_url ), $admin2_url, '' ), 'user', cond( is_set( $user2 ), $user2, '' ), 'password', $password2 ) )}
{/if}
<article class="dm-card" id="{$dc_id|wash}" aria-labelledby="{$dc_id|wash}-title">
    <div class="dm-shot">
    {if $dc_img}
        <a href="{$url|wash}" tabindex="-1" aria-hidden="true"><img src={$dc_img.url|ezroot} width="{$dc_img.width}" height="{$dc_img.height}" alt="" loading="lazy" decoding="async" /></a>
    {/if}
    </div>
    <div class="dm-body">
        {if and( is_set( $badge ), $badge )}<p class="dm-badge">{$badge|wash}</p>{/if}
        <h3 class="dm-title" id="{$dc_id|wash}-title">{$dc_title|wash}</h3>
        {if and( is_set( $url ), $url )}
        <p class="dm-url"><a href="{$url|wash}">{cond( and( is_set( $url_label ), $url_label ), $url_label, $url )|wash}</a></p>
        {/if}
        <div class="dm-text">{$content}</div>
        <div class="dm-signin">
            <p class="dm-signin-title">Sign in and try it</p>
        {if $dc_signins|count}
            {foreach $dc_signins as $dc_s}
            <div class="dm-signin-row">
                <p class="dm-signin-label">{if $dc_s.url}<a class="dl-btn dl-btn-primary dm-signin-open" href="{$dc_s.url|wash}" aria-describedby="{$dc_id|wash}-title">{$dc_s.label|wash}</a>{else}{$dc_s.label|wash}{/if}</p>
                <div class="dm-cred">
                    <div class="dm-cred-item">
                        <span class="dm-cred-name" id="{$dc_id|wash}-{$dc_s.key}-user-label">User</span>
                        <span class="dm-cred-value"><code id="{$dc_id|wash}-{$dc_s.key}-user">{$dc_s.user|wash}</code>
                            <button type="button" class="sc-copy dm-copy" data-copy="#{$dc_id|wash}-{$dc_s.key}-user" data-copy-plain="1" aria-describedby="{$dc_id|wash}-{$dc_s.key}-user-label">Copy</button></span>
                    </div>
                    <div class="dm-cred-item">
                        <span class="dm-cred-name" id="{$dc_id|wash}-{$dc_s.key}-password-label">Password</span>
                        <span class="dm-cred-value"><code id="{$dc_id|wash}-{$dc_s.key}-password">{$dc_s.password|wash}</code>
                            <button type="button" class="sc-copy dm-copy" data-copy="#{$dc_id|wash}-{$dc_s.key}-password" data-copy-plain="1" aria-describedby="{$dc_id|wash}-{$dc_s.key}-password-label">Copy</button></span>
                    </div>
                </div>
            </div>
            {/foreach}
        {else}
            {if and( is_set( $admin_url ), $admin_url )}<p class="dm-signin-label"><a class="dl-btn dm-signin-open" href="{$admin_url|wash}" aria-describedby="{$dc_id|wash}-title">{cond( and( is_set( $signin_label ), $signin_label ), $signin_label, 'Administration' )|wash}</a></p>{/if}
            {if and( is_set( $signin_note ), $signin_note )}<p class="dm-signin-note">{$signin_note|wash}</p>{/if}
        {/if}
        </div>
        {if and( is_set( $resets ), $resets )}
        <p class="dm-resets"><span class="dm-resets-label">Resets</span> {$resets|wash}</p>
        {/if}
    </div>
</article>
{undef $dc_id $dc_title $dc_img_node $dc_img $dc_signins}
