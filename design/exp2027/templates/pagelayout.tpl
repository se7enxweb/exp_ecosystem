<!DOCTYPE html>
{* Page anchors (site.ini [PageAnchorSettings]): with InjectAssets=disabled their script and stylesheet are in the
   packed bundles (page_head_script.tpl, page_head_style.tpl), so what covers the top of the window travels here
   instead of on the script's own tag. *}
{def $anchors_packed = and( ezini( 'PageAnchorSettings', 'PageAnchors', 'site.ini' )|eq( 'enabled' ),
                            ezini( 'PageAnchorSettings', 'InjectAssets', 'site.ini' )|eq( 'disabled' ) )}
<html lang="{$site.http_equiv.Content-language|wash}"{if $anchors_packed} data-exp-anchor-offset-selectors="{ezini( 'PageAnchorSettings', 'OffsetSelectors', 'site.ini' )|implode( ',' )|wash}" data-exp-anchor-offset-gap="{ezini( 'PageAnchorSettings', 'OffsetGap', 'site.ini' )|wash}"{/if}>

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
  {* hover preloading for anonymous visitors (site.ini [SpeculationSettings]), outside every cache-block *}
  {include uri='design:page_head_speculation_rules.tpl'}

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

  {* Preload the home page hero before any stylesheet, so it starts on the first network slot. parts/hero_image.tpl
     sets hero_preload_srcset (and _sizes) in the page data: the same WebP candidates and sizes as its <source>, so
     the browser fetches exactly the file the picture will use. No href: a browser without imagesrcset would fetch a
     second copy. Only from 992px: on phones the preload scanner can pick a candidate before the viewport is known
     (measured: Chromium on a Pixel 7 profile preloaded the 2880w file while the picture used the 1440w one). *}
  {if and( is_set( $pagedata.persistent_variable.hero_preload_srcset ), $pagedata.persistent_variable.hero_preload_srcset )}
  <link rel="preload" as="image" type="image/webp" imagesrcset="{$pagedata.persistent_variable.hero_preload_srcset|wash}" imagesizes="{$pagedata.persistent_variable.hero_preload_sizes|wash}" media="(min-width: 992px)" fetchpriority="high" />
  {/if}

  <!-- Bootstrap: render-blocking on desktop to avoid a full style switch; print-onload fallback keeps mobile FCP fast -->
  <link rel="preload" as="style" fetchpriority="high" href={"stylesheets/libs/bootstrap/bootstrap-5.3.7.min.css"|ezdesign()} />
  <link rel="stylesheet" href={"stylesheets/libs/bootstrap/bootstrap-5.3.7.min.css"|ezdesign()} media="screen and (min-width: 992px)" fetchpriority="high" />
  <link rel="stylesheet" href={"stylesheets/libs/bootstrap/bootstrap-5.3.7.min.css"|ezdesign()} media="print" fetchpriority="low" onload="this.onload=null; if (window.matchMedia &amp;&amp; window.matchMedia('(max-width: 991px)').matches) this.media='all';" />
  <noscript><link rel="stylesheet" href={"stylesheets/libs/bootstrap/bootstrap-5.3.7.min.css"|ezdesign()} /></noscript>

  <!-- Bootstrap Icons (already bundled in main.css) -->

  {* PrismJS 1.30.0, served from the theme (javascript/prism, stylesheets/prism) and packed by ezjscore: one script
     (core with markup/css/clike/javascript, bash, the autoloader) and one stylesheet (prism-tomorrow). Loaded only
     when the page holds a block Prism highlights or styles (a language-* class); other languages come from
     javascript/prism/components through the autoloader. The scripts are packed at level 1 (joined, not rewritten:
     the files are minified already, and the optimizer's comment stripping would touch Prism's own patterns). *}
  {def $prism_js = ezscriptfiles( array( 'prism/prism.min.js', 'prism/components/prism-bash.min.js', 'prism/plugins/autoloader/prism-autoloader.min.js' ), 1, true() )
       $prism_css = ezcssfiles( array( 'prism/prism-tomorrow.min.css' ), 3, true() )}
  <script data-prism-js="{$prism_js|implode( ' ' )|wash}" data-prism-css="{$prism_css|implode( ' ' )|wash}" data-prism-components="{'javascript/prism/components/prism-bash.min.js'|ezdesign( 'no' )|wash}">
  {literal}
    (function () {
      var self = document.currentScript;
      document.addEventListener("DOMContentLoaded", function () {
        if (!self || !document.querySelector('[class*="language-"], code[class*="lang-"], [class*="lang-"] code')) return;
        self.getAttribute("data-prism-css").split(" ").forEach(function (href) {
          if (!href) return;
          var link = document.createElement("link");
          link.rel = "stylesheet";
          link.href = href;
          document.head.appendChild(link);
        });
        var components = self.getAttribute("data-prism-components").replace(/[^\/]*$/, "");
        self.getAttribute("data-prism-js").split(" ").forEach(function (src) {
          if (!src) return;
          var script = document.createElement("script");
          script.src = src;
          script.async = false;
          script.setAttribute("data-autoloader-path", components);
          document.body.appendChild(script);
        });
      });
    })();
  {/literal}
  </script>
  {undef $prism_js $prism_css}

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

  {* Scarf usage pixel (owner 2026-12-16), only with the visitor's consent to statistics. The image sits inert in a
     <template> (a template's content is never requested) and is copied into the page once, when the cookie banner's
     statistics category ("analytics", window.ExpCookieConsent.has( 'analytics' )) is accepted, or when a banner calls
     window.expScarfPixelConsent(). Without a consent nothing is requested from Scarf; no cookie of our own is set.
     Static markup, so cached pages keep working. Scarf Systems, Inc. receives the IP address, user agent and
     referrer; the privacy policy page names it. *}
  <template id="exp-scarf-pixel"><img referrerpolicy="no-referrer-when-downgrade" src="https://static.scarf.sh/a.png?x-pxid=869297bb-1dda-405a-a9e2-5536a4422dde" alt="" /></template>
  {literal}
  <script>
    (function () {
      var shown = false;
      function show() {
        var holder = document.getElementById("exp-scarf-pixel");
        if (shown || !holder || !holder.content) return;
        shown = true;
        document.body.appendChild(document.importNode(holder.content, true));
      }
      window.expScarfPixelConsent = show;
      function check() {
        var consent = window.ExpCookieConsent;
        if (consent && typeof consent.has === "function" && consent.has("analytics")) show();
      }
      if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", check); else check();
    })();
  </script>
  {/literal}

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
  {* The tags bc_ga_urchin() writes (bcwebsitestatistics.ini: account, script, host name) are kept inert in a
     <template> and started after the page has loaded and painted (idle time after the load event), in the same
     order, so the Google tag never competes with the page's own files for the first paint. *}
  <template id="exp-deferred-gtag">{'false'|bc_ga_urchin()}</template>
  {literal}
  <script>
    (function () {
      function start() {
        var holder = document.getElementById("exp-deferred-gtag");
        if (!holder || !holder.content) return;
        Array.prototype.forEach.call(holder.content.querySelectorAll("script"), function (inert) {
          var script = document.createElement("script");
          Array.prototype.forEach.call(inert.attributes, function (a) { script.setAttribute(a.name, a.value); });
          if (!inert.hasAttribute("async")) script.async = false;
          if (inert.textContent) script.textContent = inert.textContent;
          document.body.appendChild(script);
        });
      }
      function later() {
        if ("requestIdleCallback" in window) requestIdleCallback(start, { timeout: 2000 }); else setTimeout(start, 1);
      }
      if (document.readyState === "complete") later(); else window.addEventListener("load", later, { once: true });
    })();
  </script>
  {/literal}
  {/cache-block}

  {* This comment will be replaced with actual debug report (if debug is on). *}
  <!--DEBUG_REPORT-->
</body>

</html>
