
{def $current_node = fetch( 'content', 'node', hash( 'node_id', $current_node_id ) ) 
  $root_node = fetch( 'content', 'node', hash( 'node_id', 314 ) )
  $top_menu_class_filter = ezini( 'MenuContentSettings', 'TopIdentifierList', 'menu.ini' )
  $top_menu_items = fetch( 'content', 'list', hash('parent_node_id', $root_node.node_id,
                                                  'sort_by', $root_node.sort_array,
              'class_filter_type', 'include', 'class_filter_array', array('menu','link','folder'), 'ignore_visibility', false() ))
  $top_menu_items_count = $top_menu_items|count()
  $item_class = array()
  $level_2_items = 0
  $level_3_items = 0
  $level_4_items = 0
  $level_5_items = 0
  $level_6_items = 0
  $level_7_items = 0
  $level_8_items = 0
  $level_9_items = 0
  $level_10_items = 0
  $top_level_exclude_items = array( 17338, 65391 )
  $newest_first_node_ids = array( 4171 )
  $level_2_limit = 24
  $level_3_limit = 24
  $level_4_limit = 24
  $level_5_limit = 24
  $level_6_limit = 24
  $level_7_limit = 24
  $level_8_limit = 24
  $level_9_limit = 24
  $level_10_limit = 24}

{* Only one top item is "active": the one whose target is deepest on the current page's path. /about/community lights
   Community, not About as well; the same for every page that has its own top item below another one. *}
{def $active_top_node_id = 0
     $active_top_depth = 0
     $current_path = $current_node.object.main_node.path_array}
{foreach $top_menu_items as $candidate}
  {if $top_level_exclude_items|contains( $candidate.node_id )}{continue}{/if}
  {if and( $candidate.class_identifier|eq('folder'), $candidate.data_map.exclude_from_top_menu.content|eq( true() ) )}{continue}{/if}
  {if and( is_set( $candidate.data_map.location ), $candidate.data_map.location.content )}
    {def $candidate_target = $candidate.data_map.location.content.main_node}
    {if and( $candidate_target, $current_path|contains( $candidate_target.node_id ), $candidate_target.depth|gt( $active_top_depth ) )}
      {set $active_top_node_id = $candidate_target.node_id
           $active_top_depth = $candidate_target.depth}
    {/if}
    {undef $candidate_target}
  {/if}
{/foreach}

{def $menu_full = and( is_set( $navmenu_full ), $navmenu_full )}
<ul class="navbar-nav mx-auto py-2 py-lg-0"{if $menu_full|not} data-navmenu-src="{'navmenu/sub'|ezurl( 'no' )}"{/if}>
  {if $top_menu_items_count}
    {foreach $top_menu_items as $key => $item}
      {if $top_level_exclude_items|contains( $item.node_id )}
        {continue}
      {/if}
      {if and( $item.class_identifier|eq('folder'), $item.data_map.exclude_from_top_menu.content|eq( true() ) )}
        {continue}
      {/if}
      {* $item.data_map.location.content|attribute(show,1) *}
      {set $item_class = array()
        $item_dropdown_class = array()}
      {* Fetch level-2 children: reverse-chronological (newest first) for specific nodes e.g. Changelog. Only for the
         whole menu (navmenu/sub, navmenu_full): a page ships the top row alone and main.js loads the submenus, so the
         page's content starts early in its HTML. *}
      {if $menu_full|not}
        {set $level_2_items = array()}
      {elseif and( is_set( $item.data_map.show_children ), $item.data_map.show_children.data_int|not )}
        {set $level_2_items = array()}
      {elseif $newest_first_node_ids|contains( $item.data_map.location.content.main_node.node_id )}
        {set $level_2_items = fetch('content', 'list', hash( 'parent_node_id', $item.data_map.location.content.main_node.node_id, 'sort_by', array( 'published', false() ), 'load_data_map', true(), 'limit', $level_2_limit))}
      {else}
        {set $level_2_items = fetch('content', 'list', hash( 'parent_node_id', $item.data_map.location.content.main_node.node_id, 'sort_by', array( 'priority', false() ), 'load_data_map', true(), 'limit', $level_2_limit))}
      {/if}
      {set $item_class = $item_class|append("nav-link")}
      {if and( $active_top_node_id|gt( 0 ), $item.data_map.location.content.main_node.node_id|eq( $active_top_node_id ) )}
        {set $item_class = $item_class|append("active")}
      {/if}
      {if $key|eq(0)}
        {set $item_class = $item_class|append("firstli")}
      {/if}
      {if $top_menu_items_count|eq($key|inc)}
        {set $item_class = $item_class|append("lastli")}
      {/if}
      {if $item.data_map.location.content.main_node.node_id|eq($current_node_id)}
        {set $item_class = $item_class|append("current")}
      {/if}
      {if eq( $item.class_identifier, 'link')}
        <li class="nav-item" data-node-id="{$item.node_id}">
          <a 
            {if eq( $ui_context, 'browse' )}
              href={concat("content/browse/", $item.node_id)|ezurl}
            {else}
              href={$item.data_map.location.content|ezurl}
              {if and( is_set( $item.data_map.open_in_new_window ), $item.data_map.open_in_new_window.data_int )}
                target="_blank"
              {/if}
            {/if}
            {if $pagedata.is_edit}
              onclick="return false;"
            {/if}
              title="{$item.data_map.location.data_text|wash}"
            {if $item_class}
              class="{$item_class|implode(" ")}"
            {/if}
            rel={$item.url_alias|ezurl}>
            {if $item.data_map.location.data_text}
              {$item.data_map.location.data_text|wash()}
            {else}
              {$item.name|wash()}
            {/if}
          </a>
        </li>
      {else}
        {* $item|attribute(show,1)}<hr /> *}
        {if or( $item.data_map.location.content.main_node.children_count|eq(0), $item.data_map.location.content.main_node.node_id|eq( 180 ), and( is_set( $item.data_map.show_children ), $item.data_map.show_children.data_int|not ) )}
          {*set $item_class=array()*}
          <li class="nav-item">
            <a
              href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item.data_map.location.content.main_node.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item.data_map.location.content.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
              {if $item_class}class="{$item_class|implode(" ")}"{/if}
              {if $pagedata.is_edit}
                onclick="return false;"
              {/if}>
              {if $item.data_map.location.content.main_node.data_map.short_name.content|ne('')}
                {$item.data_map.location.content.main_node.data_map.short_name.content|wash()}
              {elseif $item.data_map.location.content.main_node.data_map.name.content|ne('')}
                {$item.data_map.location.content.main_node.data_map.name.content|wash()}
              {else}
                {$item.data_map.location.content.main_node.name|wash()}
              {/if}
            </a>
          </li>
        {else}
          <li class="nav-item multi-dropdown" data-navmenu-id="{$item.node_id}">
            <a
              class="{$item_class|implode(" ")}"
              href="{if $item.data_map.location.content.main_node.class_identifier|eq('link')}{$item.data_map.location.content.main_node.data_map.location.content|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item.data_map.location.content.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
            >
                {if $item.data_map.location.content.main_node.data_map.short_name.content|ne('')}
                  {$item.data_map.location.content.main_node.data_map.short_name.content|wash()}
                {elseif $item.data_map.location.content.main_node.data_map.name.content|ne('')}
                  {$item.data_map.location.content.main_node.data_map.name.content|wash()}
                {else}
                  {$item.data_map.location.content.main_node.name|wash()}
                {/if}
            </a>
            <button type="button" class="multi-dropdown-toggle" aria-label="Toggle submenu">
              <i class="bi bi-chevron-down"></i>
            </button>
            {if $level_2_items|count()}
              <ul class="multi-dropdown-menu level-2">
                {foreach $level_2_items as $key_2 => $item_2}
                  {set $item_class = array()}
                  {if $newest_first_node_ids|contains( $item_2.node_id )}
                    {set $level_3_items = fetch('content', 'list', hash( 'parent_node_id', $item_2.node_id, 'sort_by', array( 'published', false() ), 'load_data_map', true(), 'limit', $level_3_limit))}
                  {else}
                    {set $level_3_items = fetch('content', 'list', hash( 'parent_node_id', $item_2.node_id, 'sort_by', array( 'priority', false() ), 'load_data_map', true(), 'limit', $level_3_limit))}
                  {/if}
                  {set $item_class = $item_class|append("nav-link")}
                  {if $current_node.object.main_node.path_array|contains($item_2.node_id)}
                    {set $item_class = $item_class|append("active")}
                  {/if}
                  {if $key_2|eq(0)}
                    {set $item_class = $item_class|append("firstli")}
                  {/if}
                  {if $item_2.node_id|eq( $current_node_id )}
                    {set $item_class = $item_class|append("current")}
                  {/if}
                  {if eq( $item_2.class_identifier, 'link')}
                    <li data-node-id="{$item_2.node_id}" class="nav-item">
                      <a
                        {if eq( $ui_context, 'browse' )} 
                          href={concat("content/browse/", $item_2.node_id)|ezurl}
                        {else}
                          href={$item_2.data_map.location.content|ezurl}
                          {if and( is_set( $item_2.data_map.open_in_new_window ), $item_2.data_map.open_in_new_window.data_int )}
                            target="_blank"
                          {/if}
                        {/if}
                        {if $pagedata.is_edit}
                          onclick="return false;" 
                        {/if}
                        title="{$item_2.data_map.location.data_text|wash}"
                        {if $item_class}
                          class="{$item_class|implode(" ")}"
                        {/if}
                        rel={$item_2.url_alias|ezurl}>
                          {if $item_2.data_map.location.data_text}
                            {$item_2.data_map.location.data_text|wash()}
                          {else}
                            {if $item_2.object.data_map.short_name.content|ne('')}{$item_2.object.data_map.short_name.content|wash()}{else}{$item_2.name|wash()}{/if}
                          {/if}
                      </a>
                    </li>
                  {else}
                    {if or( $item_2.children_count|eq(0), $level_3_items|count()|eq(0) )}
                      <li class="nav-item">
                        <a
                          href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_2.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_2.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                          {if $item_class}
                            class="{$item_class|implode(" ")}"
                          {/if}
                          {if $pagedata.is_edit}
                            onclick="return false;"
                          {/if}>
                            {if $item_2.object.data_map.short_name.content|ne('')}{$item_2.object.data_map.short_name.content|wash()}{else}{$item_2.name|wash()}{/if}
                        </a>
                      </li>
                    {else}
                      <li class="nav-item multi-dropdown">
                        <a
                          {if $item_class}class="{$item_class|implode(" ")}"{/if}
                          href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_2.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_2.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                        >
                          {if $item_2.object.data_map.short_name.content|ne('')}{$item_2.object.data_map.short_name.content|wash()}{else}{$item_2.name|wash()}{/if}
                        </a>
                        <button type="button" class="multi-dropdown-toggle" aria-label="Toggle submenu">
                          <i class="bi bi-chevron-down"></i>
                        </button>
                        {if $level_3_items|count()}
                          <ul class="multi-dropdown-menu level-3">
                            {foreach $level_3_items as $key_3 => $item_3}
                              {set $item_class = array()}
                              {if $newest_first_node_ids|contains( $item_3.node_id )}
                                {set $level_4_items = fetch('content', 'list', hash( 'parent_node_id', $item_3.node_id, 'sort_by', array( 'published', false() ), 'load_data_map', true(), 'limit', $level_4_limit))}
                              {else}
                                {set $level_4_items = fetch('content', 'list', hash( 'parent_node_id', $item_3.node_id, 'sort_by', array( 'priority', false() ), 'load_data_map', true(), 'limit', $level_4_limit))}
                              {/if}
                              {set $item_class = $item_class|append("nav-link")}
                              {if $current_node.object.main_node.path_array|contains($item_3.node_id)}
                                {set $item_class = $item_class|append("active")}
                              {/if}
                              {if $key_3|eq(0)}
                                {set $item_class = $item_class|append("firstli")}
                              {/if}
                              {if $item_3.node_id|eq( $current_node_id )}
                                {set $item_class = $item_class|append("current")}
                              {/if}
                              {if eq( $item_3.class_identifier, 'link')}
                                <li data-node-id="{$item_3.node_id}" class="nav-item">
                                  <a
                                    {if eq( $ui_context, 'browse' )} 
                                      href={concat("content/browse/", $item_3.node_id)|ezurl}
                                    {else}
                                      href={$item_3.data_map.location.content|ezurl}
                                      {if and( is_set( $item_3.data_map.open_in_new_window ), $item_3.data_map.open_in_new_window.data_int )}
                                        target="_blank"
                                      {/if}
                                    {/if}
                                    {if $pagedata.is_edit}
                                      onclick="return false;" 
                                    {/if}
                                    title="{$item_3.data_map.location.data_text|wash}"
                                    {if $item_class}
                                      class="{$item_class|implode(" ")}"
                                    {/if}
                                    rel={$item_3.url_alias|ezurl}>
                                      {if $item_3.data_map.location.data_text}
                                        {$item_3.data_map.location.data_text|wash()}
                                      {else}
                                        {if $item_3.object.data_map.short_name.content|ne('')}{$item_3.object.data_map.short_name.content|wash()}{else}{$item_3.name|wash()}{/if}
                                      {/if}
                                  </a>
                                </li>
                              {else}
                                {if or( $item_3.children_count|eq(0), $level_4_items|count()|eq(0) )}
                                  <li class="nav-item">
                                    <a
                                      href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_3.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_3.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                      {if $item_class}
                                        class="{$item_class|implode(" ")}"
                                      {/if}
                                      {if $pagedata.is_edit}
                                        onclick="return false;"
                                      {/if}>
                                        {if $item_3.object.data_map.short_name.content|ne('')}{$item_3.object.data_map.short_name.content|wash()}{else}{$item_3.name|wash()}{/if}
                                    </a>
                                  </li>
                                {else}
                                  <li class="nav-item multi-dropdown">
                                    <a
                                      {if $item_class}class="{$item_class|implode(" ")}"{/if}
                                      href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_3.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_3.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                    >
                                      {if $item_3.object.data_map.short_name.content|ne('')}{$item_3.object.data_map.short_name.content|wash()}{else}{$item_3.name|wash()}{/if}
                                    </a>
                                    <button type="button" class="multi-dropdown-toggle" aria-label="Toggle submenu">
                                      <i class="bi bi-chevron-down"></i>
                                    </button>
                                    {if $level_4_items|count()}
                                      <ul class="multi-dropdown-menu level-4">
                                        {foreach $level_4_items as $key_4 => $item_4}
                                          {set $item_class = array()}
                                          {if $newest_first_node_ids|contains( $item_4.node_id )}
                                            {set $level_5_items = fetch('content', 'list', hash( 'parent_node_id', $item_4.node_id, 'sort_by', array( 'published', false() ), 'load_data_map', true(), 'limit', $level_5_limit))}
                                          {else}
                                            {set $level_5_items = fetch('content', 'list', hash( 'parent_node_id', $item_4.node_id, 'sort_by', array( 'priority', false() ), 'load_data_map', true(), 'limit', $level_5_limit))}
                                          {/if}
                                          {set $item_class = $item_class|append("nav-link")}
                                          {if $current_node.object.main_node.path_array|contains($item_4.node_id)}
                                            {set $item_class = $item_class|append("active")}
                                          {/if}
                                          {if $key_4|eq(0)}
                                            {set $item_class = $item_class|append("firstli")}
                                          {/if}
                                          {if $item_4.node_id|eq( $current_node_id )}
                                            {set $item_class = $item_class|append("current")}
                                          {/if}
                                          {if eq( $item_4.class_identifier, 'link')}
                                            <li data-node-id="{$item_4.node_id}" class="nav-item">
                                              <a
                                                {if eq( $ui_context, 'browse' )} 
                                                  href={concat("content/browse/", $item_4.node_id)|ezurl}
                                                {else}
                                                  href={$item_4.data_map.location.content|ezurl}
                                                  {if and( is_set( $item_4.data_map.open_in_new_window ), $item_4.data_map.open_in_new_window.data_int )}
                                                    target="_blank"
                                                  {/if}
                                                {/if}
                                                {if $pagedata.is_edit}
                                                  onclick="return false;" 
                                                {/if}
                                                title="{$item_4.data_map.location.data_text|wash}"
                                                {if $item_class}
                                                  class="{$item_class|implode(" ")}"
                                                {/if}
                                                rel={$item_4.url_alias|ezurl}>
                                                  {if $item_4.data_map.location.data_text}
                                                    {$item_4.data_map.location.data_text|wash()}
                                                  {else}
                                                    {if $item_4.object.data_map.short_name.content|ne('')}{$item_4.object.data_map.short_name.content|wash()}{else}{$item_4.name|wash()}{/if}
                                                  {/if}
                                              </a>
                                            </li>
                                          {else}
                                            {if or( $item_4.children_count|eq(0), $level_5_items|count()|eq(0) )}
                                              <li class="nav-item">
                                                <a
                                                  href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_4.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_4.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                  {if $item_class}
                                                    class="{$item_class|implode(" ")}"
                                                  {/if}
                                                  {if $pagedata.is_edit}
                                                    onclick="return false;"
                                                  {/if}>
                                                    {if $item_4.object.data_map.short_name.content|ne('')}{$item_4.object.data_map.short_name.content|wash()}{else}{$item_4.name|wash()}{/if}
                                                </a>
                                              </li>
                                            {else}
                                              <li class="nav-item multi-dropdown">
                                                <a
                                                  {if $item_class}class="{$item_class|implode(" ")}"{/if}
                                                  href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_4.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_4.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                >
                                                  {if $item_4.object.data_map.short_name.content|ne('')}{$item_4.object.data_map.short_name.content|wash()}{else}{$item_4.name|wash()}{/if}
                                                </a>
                                                <button type="button" class="multi-dropdown-toggle" aria-label="Toggle submenu">
                                                  <i class="bi bi-chevron-down"></i>
                                                </button>
                                                {if $level_5_items|count()}
                                                  <ul class="multi-dropdown-menu level-5">
                                                    {foreach $level_5_items as $key_5 => $item_5}
                                                      {set $item_class = array()}
                                                      {if $newest_first_node_ids|contains( $item_5.node_id )}
                                                        {set $level_6_items = fetch('content', 'list', hash( 'parent_node_id', $item_5.node_id, 'sort_by', array( 'published', false() ), 'load_data_map', true(), 'limit', $level_6_limit))}
                                                      {else}
                                                        {set $level_6_items = fetch('content', 'list', hash( 'parent_node_id', $item_5.node_id, 'sort_by', array( 'priority', false() ), 'load_data_map', true(), 'limit', $level_6_limit))}
                                                      {/if}
                                                      {set $item_class = $item_class|append("nav-link")}
                                                      {if $current_node.object.main_node.path_array|contains($item_5.node_id)}
                                                        {set $item_class = $item_class|append("active")}
                                                      {/if}
                                                      {if $key_5|eq(0)}
                                                        {set $item_class = $item_class|append("firstli")}
                                                      {/if}
                                                      {if $item_5.node_id|eq( $current_node_id )}
                                                        {set $item_class = $item_class|append("current")}
                                                      {/if}
                                                      {if eq( $item_5.class_identifier, 'link')}
                                                        <li data-node-id="{$item_5.node_id}" class="nav-item">
                                                          <a
                                                            {if eq( $ui_context, 'browse' )} 
                                                              href={concat("content/browse/", $item_5.node_id)|ezurl}
                                                            {else}
                                                              href={$item_5.data_map.location.content|ezurl}
                                                              {if and( is_set( $item_5.data_map.open_in_new_window ), $item_5.data_map.open_in_new_window.data_int )}
                                                                target="_blank"
                                                              {/if}
                                                            {/if}
                                                            {if $pagedata.is_edit}
                                                              onclick="return false;" 
                                                            {/if}
                                                            title="{$item_5.data_map.location.data_text|wash}"
                                                            {if $item_class}
                                                              class="{$item_class|implode(" ")}"
                                                            {/if}
                                                            rel={$item_5.url_alias|ezurl}>
                                                              {if $item_5.data_map.location.data_text}
                                                                {$item_5.data_map.location.data_text|wash()}
                                                              {else}
                                                                {if $item_5.object.data_map.short_name.content|ne('')}{$item_5.object.data_map.short_name.content|wash()}{else}{$item_5.name|wash()}{/if}
                                                              {/if}
                                                          </a>
                                                        </li>
                                                      {else}
                                                        {if or( $item_5.children_count|eq(0), $level_6_items|count()|eq(0) )}
                                                          <li class="nav-item">
                                                            <a
                                                              href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_5.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_5.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                              {if $item_class}
                                                                class="{$item_class|implode(" ")}"
                                                              {/if}
                                                              {if $pagedata.is_edit}
                                                                onclick="return false;"
                                                              {/if}>
                                                                {if $item_5.object.data_map.short_name.content|ne('')}{$item_5.object.data_map.short_name.content|wash()}{else}{$item_5.name|wash()}{/if}
                                                            </a>
                                                          </li>
                                                        {else}
                                                          <li class="nav-item multi-dropdown">
                                                            <a
                                                              {if $item_class}class="{$item_class|implode(" ")}"{/if}
                                                              href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_5.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_5.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                            >
                                                              {if $item_5.object.data_map.short_name.content|ne('')}{$item_5.object.data_map.short_name.content|wash()}{else}{$item_5.name|wash()}{/if}
                                                            </a>
                                                            <button type="button" class="multi-dropdown-toggle" aria-label="Toggle submenu">
                                                              <i class="bi bi-chevron-down"></i>
                                                            </button>
                                                            {if $level_6_items|count()}
                                                              <ul class="multi-dropdown-menu level-6">
                                                                {foreach $level_6_items as $key_6 => $item_6}
                                                                  {set $item_class = array()}
                                                                  {if $newest_first_node_ids|contains( $item_6.node_id )}
                                                                    {set $level_7_items = fetch('content', 'list', hash( 'parent_node_id', $item_6.node_id, 'sort_by', array( 'published', false() ), 'load_data_map', true(), 'limit', $level_7_limit))}
                                                                  {else}
                                                                    {set $level_7_items = fetch('content', 'list', hash( 'parent_node_id', $item_6.node_id, 'sort_by', array( 'priority', false() ), 'load_data_map', true(), 'limit', $level_7_limit))}
                                                                  {/if}
                                                                  {set $item_class = $item_class|append("nav-link")}
                                                                  {if $current_node.object.main_node.path_array|contains($item_6.node_id)}
                                                                    {set $item_class = $item_class|append("active")}
                                                                  {/if}
                                                                  {if $key_6|eq(0)}
                                                                    {set $item_class = $item_class|append("firstli")}
                                                                  {/if}
                                                                  {if $item_6.node_id|eq( $current_node_id )}
                                                                    {set $item_class = $item_class|append("current")}
                                                                  {/if}
                                                                  {if eq( $item_6.class_identifier, 'link')}
                                                                    <li data-node-id="{$item_6.node_id}" class="nav-item">
                                                                      <a
                                                                        {if eq( $ui_context, 'browse' )} 
                                                                          href={concat("content/browse/", $item_6.node_id)|ezurl}
                                                                        {else}
                                                                          href={$item_6.data_map.location.content|ezurl}
                                                                          {if and( is_set( $item_6.data_map.open_in_new_window ), $item_6.data_map.open_in_new_window.data_int )}
                                                                            target="_blank"
                                                                          {/if}
                                                                        {/if}
                                                                        {if $pagedata.is_edit}
                                                                          onclick="return false;" 
                                                                        {/if}
                                                                        title="{$item_6.data_map.location.data_text|wash}"
                                                                        {if $item_class}
                                                                          class="{$item_class|implode(" ")}"
                                                                        {/if}
                                                                        rel={$item_6.url_alias|ezurl}>
                                                                          {if $item_6.data_map.location.data_text}
                                                                            {$item_6.data_map.location.data_text|wash()}
                                                                          {else}
                                                                            {if $item_6.object.data_map.short_name.content|ne('')}{$item_6.object.data_map.short_name.content|wash()}{else}{$item_6.name|wash()}{/if}
                                                                          {/if}
                                                                      </a>
                                                                    </li>
                                                                  {else}
                                                                    {if or( $item_6.children_count|eq(0), $level_7_items|count()|eq(0) )}
                                                                      <li class="nav-item">
                                                                        <a
                                                                          href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_6.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_6.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                                          {if $item_class}
                                                                            class="{$item_class|implode(" ")}"
                                                                          {/if}
                                                                          {if $pagedata.is_edit}
                                                                            onclick="return false;"
                                                                          {/if}>
                                                                            {if $item_6.object.data_map.short_name.content|ne('')}{$item_6.object.data_map.short_name.content|wash()}{else}{$item_6.name|wash()}{/if}
                                                                        </a>
                                                                      </li>
                                                                    {else}
                                                                      <li class="nav-item multi-dropdown">
                                                                        <a
                                                                          {if $item_class}class="{$item_class|implode(" ")}"{/if}
                                                                          href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_6.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_6.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                                        >
                                                                          {if $item_6.object.data_map.short_name.content|ne('')}{$item_6.object.data_map.short_name.content|wash()}{else}{$item_6.name|wash()}{/if}
                                                                        </a>
                                                                        <button type="button" class="multi-dropdown-toggle" aria-label="Toggle submenu">
                                                                          <i class="bi bi-chevron-down"></i>
                                                                        </button>
                                                                        {if $level_7_items|count()}
                                                                          <ul class="multi-dropdown-menu level-7">
                                                                            {foreach $level_7_items as $key_7 => $item_7}
                                                                              {set $item_class = array()}
                                                                              {if $newest_first_node_ids|contains( $item_7.node_id )}
                                                                                {set $level_8_items = fetch('content', 'list', hash( 'parent_node_id', $item_7.node_id, 'sort_by', array( 'published', false() ), 'load_data_map', true(), 'limit', $level_8_limit))}
                                                                              {else}
                                                                                {set $level_8_items = fetch('content', 'list', hash( 'parent_node_id', $item_7.node_id, 'sort_by', array( 'priority', false() ), 'load_data_map', true(), 'limit', $level_8_limit))}
                                                                              {/if}
                                                                              {set $item_class = $item_class|append("nav-link")}
                                                                              {if $current_node.object.main_node.path_array|contains($item_7.node_id)}
                                                                                {set $item_class = $item_class|append("active")}
                                                                              {/if}
                                                                              {if $key_7|eq(0)}
                                                                                {set $item_class = $item_class|append("firstli")}
                                                                              {/if}
                                                                              {if $item_7.node_id|eq( $current_node_id )}
                                                                                {set $item_class = $item_class|append("current")}
                                                                              {/if}
                                                                              {if eq( $item_7.class_identifier, 'link')}
                                                                                <li data-node-id="{$item_7.node_id}" class="nav-item">
                                                                                  <a
                                                                                    {if eq( $ui_context, 'browse' )} 
                                                                                      href={concat("content/browse/", $item_7.node_id)|ezurl}
                                                                                    {else}
                                                                                      href={$item_7.data_map.location.content|ezurl}
                                                                                      {if and( is_set( $item_7.data_map.open_in_new_window ), $item_7.data_map.open_in_new_window.data_int )}
                                                                                        target="_blank"
                                                                                      {/if}
                                                                                    {/if}
                                                                                    {if $pagedata.is_edit}
                                                                                      onclick="return false;" 
                                                                                    {/if}
                                                                                    title="{$item_7.data_map.location.data_text|wash}"
                                                                                    {if $item_class}
                                                                                      class="{$item_class|implode(" ")}"
                                                                                    {/if}
                                                                                    rel={$item_7.url_alias|ezurl}>
                                                                                      {if $item_7.data_map.location.data_text}
                                                                                        {$item_7.data_map.location.data_text|wash()}
                                                                                      {else}
                                                                                        {if $item_7.object.data_map.short_name.content|ne('')}{$item_7.object.data_map.short_name.content|wash()}{else}{$item_7.name|wash()}{/if}
                                                                                      {/if}
                                                                                  </a>
                                                                                </li>
                                                                              {else}
                                                                                {if or( $item_7.children_count|eq(0), $level_8_items|count()|eq(0) )}
                                                                                  <li class="nav-item">
                                                                                    <a
                                                                                      href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_7.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_7.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                                                      {if $item_class}
                                                                                        class="{$item_class|implode(" ")}"
                                                                                      {/if}
                                                                                      {if $pagedata.is_edit}
                                                                                        onclick="return false;"
                                                                                      {/if}>
                                                                                        {if $item_7.object.data_map.short_name.content|ne('')}{$item_7.object.data_map.short_name.content|wash()}{else}{$item_7.name|wash()}{/if}
                                                                                    </a>
                                                                                  </li>
                                                                                {else}
                                                                                  <li class="nav-item multi-dropdown">
                                                                                    <a
                                                                                      {if $item_class}class="{$item_class|implode(" ")}"{/if}
                                                                                      href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_7.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_7.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                                                    >
                                                                                      {if $item_7.object.data_map.short_name.content|ne('')}{$item_7.object.data_map.short_name.content|wash()}{else}{$item_7.name|wash()}{/if}
                                                                                    </a>
                                                                                    <button type="button" class="multi-dropdown-toggle" aria-label="Toggle submenu">
                                                                                      <i class="bi bi-chevron-down"></i>
                                                                                    </button>
                                                                                    {if $level_8_items|count()}
                                                                                      <ul class="multi-dropdown-menu level-8">
                                                                                        {foreach $level_8_items as $key_8 => $item_8}
                                                                                          {set $item_class = array()}
                                                                                          {if $newest_first_node_ids|contains( $item_8.node_id )}
                                                                                            {set $level_9_items = fetch('content', 'list', hash( 'parent_node_id', $item_8.node_id, 'sort_by', array( 'published', false() ), 'load_data_map', true(), 'limit', $level_9_limit))}
                                                                                          {else}
                                                                                            {set $level_9_items = fetch('content', 'list', hash( 'parent_node_id', $item_8.node_id, 'sort_by', array( 'priority', false() ), 'load_data_map', true(), 'limit', $level_9_limit))}
                                                                                          {/if}
                                                                                          {set $item_class = $item_class|append("nav-link")}
                                                                                          {if $current_node.object.main_node.path_array|contains($item_8.node_id)}
                                                                                            {set $item_class = $item_class|append("active")}
                                                                                          {/if}
                                                                                          {if $key_8|eq(0)}
                                                                                            {set $item_class = $item_class|append("firstli")}
                                                                                          {/if}
                                                                                          {if $item_8.node_id|eq( $current_node_id )}
                                                                                            {set $item_class = $item_class|append("current")}
                                                                                          {/if}
                                                                                          {if eq( $item_8.class_identifier, 'link')}
                                                                                            <li data-node-id="{$item_8.node_id}" class="nav-item">
                                                                                              <a
                                                                                                {if eq( $ui_context, 'browse' )} 
                                                                                                  href={concat("content/browse/", $item_8.node_id)|ezurl}
                                                                                                {else}
                                                                                                  href={$item_8.data_map.location.content|ezurl}
                                                                                                  {if and( is_set( $item_8.data_map.open_in_new_window ), $item_8.data_map.open_in_new_window.data_int )}
                                                                                                    target="_blank"
                                                                                                  {/if}
                                                                                                {/if}
                                                                                                {if $pagedata.is_edit}
                                                                                                  onclick="return false;" 
                                                                                                {/if}
                                                                                                title="{$item_8.data_map.location.data_text|wash}"
                                                                                                {if $item_class}
                                                                                                  class="{$item_class|implode(" ")}"
                                                                                                {/if}
                                                                                                rel={$item_8.url_alias|ezurl}>
                                                                                                  {if $item_8.data_map.location.data_text}
                                                                                                    {$item_8.data_map.location.data_text|wash()}
                                                                                                  {else}
                                                                                                    {if $item_8.object.data_map.short_name.content|ne('')}{$item_8.object.data_map.short_name.content|wash()}{else}{$item_8.name|wash()}{/if}
                                                                                                  {/if}
                                                                                              </a>
                                                                                            </li>
                                                                                          {else}
                                                                                            {if or( $item_8.children_count|eq(0), $level_9_items|count()|eq(0) )}
                                                                                              <li class="nav-item">
                                                                                                <a
                                                                                                  href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_8.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_8.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                                                                  {if $item_class}
                                                                                                    class="{$item_class|implode(" ")}"
                                                                                                  {/if}
                                                                                                  {if $pagedata.is_edit}
                                                                                                    onclick="return false;"
                                                                                                  {/if}>
                                                                                                    {if $item_8.object.data_map.short_name.content|ne('')}{$item_8.object.data_map.short_name.content|wash()}{else}{$item_8.name|wash()}{/if}
                                                                                                </a>
                                                                                              </li>
                                                                                            {else}
                                                                                              <li class="nav-item multi-dropdown">
                                                                                                <a
                                                                                                  {if $item_class}class="{$item_class|implode(" ")}"{/if}
                                                                                                  href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_8.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_8.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                                                                >
                                                                                                  {if $item_8.object.data_map.short_name.content|ne('')}{$item_8.object.data_map.short_name.content|wash()}{else}{$item_8.name|wash()}{/if}
                                                                                                </a>
                                                                                                <button type="button" class="multi-dropdown-toggle" aria-label="Toggle submenu">
                                                                                                  <i class="bi bi-chevron-down"></i>
                                                                                                </button>
                                                                                                {if $level_9_items|count()}
                                                                                                  <ul class="multi-dropdown-menu level-9">
                                                                                                    {foreach $level_9_items as $key_9 => $item_9}
                                                                                                      {set $item_class = array()
                                                                                                        $level_10_items = fetch('content', 'list', hash( 'parent_node_id', $item_9.node_id, 'sort_by', array( 'priority', false() ), 'load_data_map', true(), 'limit', $level_10_limit))}
                                                                                                      {set $item_class = $item_class|append("nav-link")}
                                                                                                      {if $current_node.object.main_node.path_array|contains($item_9.node_id)}
                                                                                                        {set $item_class = $item_class|append("active")}
                                                                                                      {/if}
                                                                                                      {if $key_9|eq(0)}
                                                                                                        {set $item_class = $item_class|append("firstli")}
                                                                                                      {/if}
                                                                                                      {if $item_9.node_id|eq( $current_node_id )}
                                                                                                        {set $item_class = $item_class|append("current")}
                                                                                                      {/if}
                                                                                                      {if eq( $item_9.class_identifier, 'link')}
                                                                                                        <li data-node-id="{$item_9.node_id}" class="nav-item">
                                                                                                          <a
                                                                                                            {if eq( $ui_context, 'browse' )} 
                                                                                                              href={concat("content/browse/", $item_9.node_id)|ezurl}
                                                                                                            {else}
                                                                                                              href={$item_9.data_map.location.content|ezurl}
                                                                                                              {if and( is_set( $item_9.data_map.open_in_new_window ), $item_9.data_map.open_in_new_window.data_int )}
                                                                                                                target="_blank"
                                                                                                              {/if}
                                                                                                            {/if}
                                                                                                            {if $pagedata.is_edit}
                                                                                                              onclick="return false;" 
                                                                                                            {/if}
                                                                                                            title="{$item_9.data_map.location.data_text|wash}"
                                                                                                            {if $item_class}
                                                                                                              class="{$item_class|implode(" ")}"
                                                                                                            {/if}
                                                                                                            rel={$item_9.url_alias|ezurl}>
                                                                                                              {if $item_9.data_map.location.data_text}
                                                                                                                {$item_9.data_map.location.data_text|wash()}
                                                                                                              {else}
                                                                                                                {if $item_9.object.data_map.short_name.content|ne('')}{$item_9.object.data_map.short_name.content|wash()}{else}{$item_9.name|wash()}{/if}
                                                                                                              {/if}
                                                                                                          </a>
                                                                                                        </li>
                                                                                                      {else}
                                                                                                        {if or( $item_9.children_count|eq(0), $level_10_items|count()|eq(0) )}
                                                                                                          <li class="nav-item">
                                                                                                            <a
                                                                                                              href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_9.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_9.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                                                                              {if $item_class}
                                                                                                                class="{$item_class|implode(" ")}"
                                                                                                              {/if}
                                                                                                              {if $pagedata.is_edit}
                                                                                                                onclick="return false;"
                                                                                                              {/if}>
                                                                                                                {if $item_9.object.data_map.short_name.content|ne('')}{$item_9.object.data_map.short_name.content|wash()}{else}{$item_9.name|wash()}{/if}
                                                                                                            </a>
                                                                                                          </li>
                                                                                                        {else}
                                                                                                          <li class="nav-item multi-dropdown">
                                                                                                            <a
                                                                                                              {if $item_class}class="{$item_class|implode(" ")}"{/if}
                                                                                                              href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_9.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_9.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                                                                            >
                                                                                                              {if $item_9.object.data_map.short_name.content|ne('')}{$item_9.object.data_map.short_name.content|wash()}{else}{$item_9.name|wash()}{/if}
                                                                                                            </a>
                                                                                                            <button type="button" class="multi-dropdown-toggle" aria-label="Toggle submenu">
                                                                                                              <i class="bi bi-chevron-down"></i>
                                                                                                            </button>
                                                                                                            {if $level_10_items|count()}
                                                                                                              <ul class="multi-dropdown-menu level-10">
                                                                                                                {foreach $level_10_items as $key_10 => $item_10}
                                                                                                                  {set $item_class = array()}
                                                                                                                  {set $item_class = $item_class|append("nav-link")}
                                                                                                                  {if $current_node.object.main_node.path_array|contains($item_10.node_id)}
                                                                                                                    {set $item_class = $item_class|append("active")}
                                                                                                                  {/if}
                                                                                                                  {if $key_10|eq(0)}
                                                                                                                    {set $item_class = $item_class|append("firstli")}
                                                                                                                  {/if}
                                                                                                                  {if $item_10.node_id|eq( $current_node_id )}
                                                                                                                    {set $item_class = $item_class|append("current")}
                                                                                                                  {/if}
                                                                                                                  {if eq( $item_10.class_identifier, 'link')}
                                                                                                                    <li data-node-id="{$item_10.node_id}" class="nav-item">
                                                                                                                      <a
                                                                                                                        {if eq( $ui_context, 'browse' )} 
                                                                                                                          href={concat("content/browse/", $item_10.node_id)|ezurl}
                                                                                                                        {else}
                                                                                                                          href={$item_10.data_map.location.content|ezurl}
                                                                                                                          {if and( is_set( $item_10.data_map.open_in_new_window ), $item_10.data_map.open_in_new_window.data_int )}
                                                                                                                            target="_blank"
                                                                                                                          {/if}
                                                                                                                        {/if}
                                                                                                                        {if $pagedata.is_edit}
                                                                                                                          onclick="return false;" 
                                                                                                                        {/if}
                                                                                                                        title="{$item_10.data_map.location.data_text|wash}"
                                                                                                                        {if $item_class}
                                                                                                                          class="{$item_class|implode(" ")}"
                                                                                                                        {/if}
                                                                                                                        rel={$item_10.url_alias|ezurl}>
                                                                                                                          {if $item_10.data_map.location.data_text}
                                                                                                                            {$item_10.data_map.location.data_text|wash()}
                                                                                                                          {else}
                                                                                                                            {if $item_10.object.data_map.short_name.content|ne('')}{$item_10.object.data_map.short_name.content|wash()}{else}{$item_10.name|wash()}{/if}
                                                                                                                          {/if}
                                                                                                                      </a>
                                                                                                                    </li>
                                                                                                                  {else}
                                                                                                                    <li class="nav-item">
                                                                                                                      <a
                                                                                                                        href="{if eq( $ui_context, 'browse' )}{concat("content/browse/", $item_10.node_id)|ezurl(no, 'relative', hash('absolute', true()))}{else}{$item_10.object.main_node.url_alias|ezurl(no, 'relative', hash('absolute', true()))|explode('/ez-publish/')|implode('/')}{/if}"
                                                                                                                        {if $item_class}
                                                                                                                          class="{$item_class|implode(" ")}"
                                                                                                                        {/if}
                                                                                                                        {if $pagedata.is_edit}
                                                                                                                          onclick="return false;"
                                                                                                                        {/if}>
                                                                                                                          {if $item_10.object.data_map.short_name.content|ne('')}{$item_10.object.data_map.short_name.content|wash()}{else}{$item_10.name|wash()}{/if}
                                                                                                                      </a>
                                                                                                                    </li>
                                                                                                                  {/if}
                                                                                                                {/foreach}
                                                                                                              </ul>
                                                                                                            {/if}
                                                                                                          </li>
                                                                                                        {/if}
                                                                                                      {/if}
                                                                                                    {/foreach}
                                                                                                  </ul>
                                                                                                {/if}
                                                                                              </li>
                                                                                            {/if}
                                                                                          {/if}
                                                                                        {/foreach}
                                                                                      </ul>
                                                                                    {/if}
                                                                                  </li>
                                                                                {/if}
                                                                              {/if}
                                                                            {/foreach}
                                                                          </ul>
                                                                        {/if}
                                                                      </li>
                                                                    {/if}
                                                                  {/if}
                                                                {/foreach}
                                                              </ul>
                                                            {/if}
                                                          </li>
                                                        {/if}
                                                      {/if}
                                                    {/foreach}
                                                  </ul>
                                                {/if}
                                              </li>
                                            {/if}
                                          {/if}
                                        {/foreach}
                                      </ul>
                                    {/if}
                                  </li>
                                {/if}
                              {/if}
                            {/foreach}
                          </ul>
                        {/if}
                      </li>
                    {/if}
                  {/if}
                {/foreach}
              </ul>
            {/if}
          </li>
        {/if}
      {/if}
    {/foreach}
  {/if}
</ul>
{undef $menu_full $level_2_items $level_3_items $level_4_items $level_5_items $level_6_items $level_7_items $level_8_items $level_9_items $level_10_items $root_node $top_menu_items $item_class $top_menu_items_count}