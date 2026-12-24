{* The header menu with its submenus for main.js (modules/navmenu/sub.php). Its links are relative, so one copy serves
   every host name of the siteaccess. The count of top items is part of the key, so a menu built while the database
   could not answer (empty) never stands in for the real one: it is kept for a minute only, under its own key. *}
{def $navmenu_top_count = fetch( 'content', 'list_count', hash( 'parent_node_id', 314,
                                 'class_filter_type', 'include', 'class_filter_array', array( 'menu', 'link', 'folder' ) ) )}
{cache-block keys=array( 'navmenu-sub', $access_type.name, $navmenu_top_count|gt( 0 ) ) expiry=cond( $navmenu_top_count|gt( 0 ), 86400, 60 )}
{include uri='design:menu/dropdown.tpl'}
{/cache-block}
{undef $navmenu_top_count}
