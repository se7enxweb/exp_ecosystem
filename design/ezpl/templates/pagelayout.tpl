<!DOCTYPE html>
<html lang="{$site.http_equiv.Content-language|wash}">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  {literal}
    <script>
      (function() {
        const theme = localStorage.getItem("siteTheme");
        if (theme && theme !== "default") {
          document.documentElement.setAttribute("data-theme", theme);
        }
      })();
    </script>
  {/literal}
  {def $basket = fetch( shop, basket )
        $basket_qty        = 0
        $basket_is_empty   = cond( $current_user.is_logged_in, fetch( shop, basket ).is_empty, 1 )
        $user_hash         = concat( $current_user.role_id_list|implode( ',' ), ',', $current_user.limited_assignment_value_list|implode( ',' ) )
        $path_array        = array()
        $path_normalized   = ''
        $indexpage         = ezini( 'NodeSettings', 'RootNode', 'content.ini' )
        $pagerootdepth    = ezini( 'SiteSettings', 'RootNodeDepth', 'site.ini' )
    }
  {foreach $basket.items as $cart_item}{set $basket_qty = $basket_qty|sum( $cart_item.item_count )}{/foreach}
  {include uri='design:page_head_displaystyles.tpl'}

  {if is_set( $extra_cache_key )|not}
    {def $extra_cache_key = ''}
  {/if}
  {* The menus carry absolute links built from the request host, so every host name gets its own cache blocks *}
  {set $extra_cache_key = concat( $extra_cache_key, '|', ezsys( 'hostname' ) )}

  {cache-block keys=array( $module_result.uri, $basket_is_empty, $current_user.contentobject_id, $extra_cache_key )}
  {def $pagedata         = ezpagedata()
          $pagestyle        = $pagedata.css_classes
          $locales          = fetch( 'content', 'translation_list' )
          $pagedesign       = $pagedata.template_look
          $pagedesign_class = fetch( 'content', 'class', hash( 'class_id', 'template_look' ) )
          $current_node_id  = $pagedata.node_id}
  {if $pagedesign_class.object_count|eq( 0 )|not}{set $pagedesign = $pagedesign_class.object_list[0]}{/if}{if is_set( $module_result.content_info )}{set $content_info = $module_result.content_info}{/if}

  {include uri='design:page_head.tpl'}
  {* For AI agents and other readers that fetch HTML: the same page without header, menu, styles and scripts
     (layout.ini [text], text_pagelayout.tpl) *}
  {if is_set( $module_result.node_id )}<link rel="alternate" type="text/html" title="Text version (page content only)" href={concat( 'layout/set/text/', fetch( 'content', 'node', hash( 'node_id', $module_result.node_id ) ).url_alias )|ezurl( 'double', 'full' )} />{/if}

  {* Preload the homepage hero image before any stylesheets so it starts on the first network slot. *}
  {if and( is_set( $module_result.node_id ), eq( $module_result.node_id, $indexpage ) )}
  <link rel="preload" as="image" type="image/webp" href={"exp/img/hero-6015.webp"|ezimage( no )} fetchpriority="high" />
  {/if}

  <!-- Bootstrap: render-blocking on desktop to avoid a full style switch; print-onload fallback keeps mobile FCP fast -->
  <link rel="preload" as="style" fetchpriority="high" href={"stylesheets/libs/bootstrap/bootstrap-5.3.7.min.css"|ezdesign()} />
  <link rel="stylesheet" href={"stylesheets/libs/bootstrap/bootstrap-5.3.7.min.css"|ezdesign()} media="screen and (min-width: 992px)" fetchpriority="high" />
  <link rel="stylesheet" href={"stylesheets/libs/bootstrap/bootstrap-5.3.7.min.css"|ezdesign()} media="print" fetchpriority="low" onload="this.onload=null; if (window.matchMedia &amp;&amp; window.matchMedia('(max-width: 991px)').matches) this.media='all';" />
  <noscript><link rel="stylesheet" href={"stylesheets/libs/bootstrap/bootstrap-5.3.7.min.css"|ezdesign()} /></noscript>

  <!-- Bootstrap Icons (already bundled in main.css) -->

  <!-- PrismJS — only loaded when the page actually contains code blocks -->
  {literal}
  <script>
    document.addEventListener("DOMContentLoaded", function () {
      if (!document.querySelector('pre, code[class*="language-"]')) return;

      const theme = document.createElement("link");
      theme.rel = "stylesheet";
      theme.href = "https://cdn.jsdelivr.net/npm/prismjs@1.30.0/themes/prism-tomorrow.min.css";
      theme.integrity = "sha256-GxX+KXGZigSK67YPJvbu12EiBx257zuZWr0AMiT1Kpg=";
      theme.crossOrigin = "anonymous";
      document.head.appendChild(theme);

      const prism = document.createElement("script");
      prism.src = "https://cdn.jsdelivr.net/npm/prismjs@1.30.0/prism.min.js";
      prism.async = true;
      prism.crossOrigin = "anonymous";
      prism.onload = function () {
        const auto = document.createElement("script");
        auto.src = "https://cdn.jsdelivr.net/npm/prismjs@1.30.0/plugins/autoloader/prism-autoloader.min.js";
        auto.async = true;
        auto.crossOrigin = "anonymous";
        document.body.appendChild(auto);
      };
      document.body.appendChild(prism);
    });
  </script>
  {/literal}

  <!-- Custom Styles -->
  {include uri='design:page_head_style.tpl'}

  <!-- <script>
var ezpRoot = "{'/'|ezurl( no )|rtrim( '/' )}";
var ezpFilesRoot = "{'/'|ezroot( no )|rtrim( '/' )}";
var ezpCurrentURL = {cond( is_set( $module_result.node_id ), concat( '"', $module_result.uri|wash( 'javascript' ), '"' ), 'false' )};
var ezpReturnURL = {cond( is_set( $module_result.node_id ), $module_result.uri, '/' )|ezurl( , 'full' )};
      </script> -->
</head>

<body>
  <!-- Header area: START -->
  {include uri='design:page_header.tpl'}
  <!-- Header area: END -->
  <main class="main-content">
    <div class="container">
      {if and( is_set( $pagedata.persistent_variable.extra_template_list ),
              $pagedata.persistent_variable.extra_template_list|count() )}
      {foreach $pagedata.persistent_variable.extra_template_list as $extra_template}
        {include uri=concat('design:extra/', $extra_template)}
      {/foreach}
      {/if}

      {cache-block keys=array( $module_result.uri, $user_hash, $extra_cache_key )}
      {*<!-- Top menu area: START -->
      {if $pagedata.top_menu}
        {include uri='design:page_topmenu.tpl'}
      {/if}
      <!-- Top menu area: END -->*}

      {*<!-- Path area: START -->
      {if $pagedata.show_path}
        {include uri='design:page_toppath.tpl'}
      {/if}
      <!-- Path area: END -->*}

      {if and( $pagedata.website_toolbar, $pagedata.is_edit|not)}
        <!-- Toolbar area: START -->
        {include uri='design:page_toolbar.tpl'}
        <!-- Toolbar area: END -->
      {/if}

      {*<!-- Side menu area: START -->
      {if $pagedata.left_menu}
          {include uri='design:page_leftmenu.tpl'}
      {/if}
      <!-- Side menu area: END -->*}
      {/cache-block}
      {/cache-block}

      {foreach $module_result.path as $index => $path}
        {if $index|ge($pagerootdepth)}
          {set $path_array = $path_array|append($path)}
        {/if}
        {if is_set($path.node_id)}
          {set $path_normalized = $path_normalized|append( concat('subtree_level_', $index, '_node_id_', $path.node_id, ' ' ))}
        {/if}
      {/foreach}

      <!-- Path area: START -->
      <div id="path">
        {include uri='design:parts/path.tpl'}
      </div>
      <!-- Path area: END -->

      {def $notices_node_id=69145
      $notices=fetch('content','list', hash( 'parent_node_id', $notices_node_id ) )
      $notice=$notices.0}
      {if is_object($nodice)}
        <!-- Disclaimer: START -->
        <div id="path" style="padding-bottom: 1rem;">
          {attribute_view_gui attribute=$notice.data_map.short_description}
        </div>
        <!-- Disclaimer: END -->
      {/if}
      {*include uri='design:page_mainarea.tpl'*}
      {$module_result.content}

      {cache-block keys=array( $module_result.uri, $user_hash, $access_type.name, $extra_cache_key )}
      {if is_unset($pagedesign)}
        {def $pagedata   = ezpagedata()
                  $pagedesign = $pagedata.template_look}
      {/if}

      {*<!-- Extra area: START -->
      {if $pagedata.extra_menu}
          {include uri='design:page_extramenu.tpl'}
      {/if}
      <!-- Extra area: END -->*}
    </div>
  </main>

  <!-- Footer area: START -->
  {include uri='design:page_footer.tpl'}
  <!-- Footer area: END -->

  {*include uri="design:page_footer_secondary.tpl"*}

  <!-- Scroll to Top: START -->
  <div class="scroll-to-top-box fixed left-0 bottom-8 xl:bottom-12 w-full pointer-events-none">
    <div class="scroll-to-top-container lg:container mx-auto relative">
      <button type="button" id="scroll-to-top"
        class="scroll-to-top inline-flex items-center justify-center border border-solid border-orange-500 bg-orange-500 text-base text-white font-medium p-2 transition duration-500 hover:bg-orange-600 hover:text-white w-10 h-10 absolute bottom-0 right-4 z-30 pointer-events-auto"
        aria-label="Scroll to top">
        <i class="bi bi-arrow-up" aria-hidden="true"></i>
      </button>
    </div>
  </div>
  <!-- Scroll to Top: END -->

  <!-- Custom Scripts -->
  {include uri='design:page_head_script.tpl'}

  <!-- Google tag (gtag.js) -->
  {'false'|bc_ga_urchin()}
  {/cache-block}

  {* This comment will be replaced with actual debug report (if debug is on). *}
  <!--DEBUG_REPORT-->
</body>

</html>
