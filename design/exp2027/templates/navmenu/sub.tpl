{* The header menu with its submenus for main.js (modules/navmenu/sub.php). Cached per host: the menu's links are
   absolute. *}
{cache-block keys=array( 'navmenu-sub', ezsys( 'hostname' ) )}
{include uri='design:menu/dropdown.tpl'}
{/cache-block}
