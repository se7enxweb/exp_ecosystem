<?php
/**
 * The whole header menu with its submenus (design:menu/dropdown.tpl with navmenu_full), without the page layout, for
 * main.js to take the submenus from. The same for every page and visitor (the current page is marked by main.js), so
 * it is cached by the browser for 10 minutes and as a template cache block on the server.
 */
$tpl = eZTemplate::factory();
$tpl->setVariable( 'current_node_id', (int)eZINI::instance( 'content.ini' )->variable( 'NodeSettings', 'RootNode' ) );
$tpl->setVariable( 'ui_context', 'navigation' );
$tpl->setVariable( 'pagedata', array( 'is_edit' => false ) );
$tpl->setVariable( 'navmenu_full', true );

header( 'Cache-Control: public, max-age=600' );
header( 'X-Robots-Tag: noindex' );

$Result = array();
$Result['content'] = $tpl->fetch( 'design:navmenu/sub.tpl' );
$Result['pagelayout'] = false;
$Result['path'] = array( array( 'url' => false, 'text' => 'navmenu' ) );
