{* Load JavaScriptList (Splide before main.js via design.ini order). With the page anchors packed (pagelayout.tpl,
   $anchors_packed: PageAnchors=enabled, InjectAssets=disabled) their script joins the same bundle. *}

{if and( is_set( $anchors_packed ), $anchors_packed )}
{ezscript_load( array( ezini( 'JavaScriptSettings', 'JavaScriptList', 'design.ini' ), 'exp_anchors.js' ) )}
{else}
{ezscript_load( ezini( 'JavaScriptSettings', 'JavaScriptList', 'design.ini' ))}
{/if}
