<?php
/**
 * navmenu: the header menu's submenus, served apart from the pages (design:navmenu/sub.tpl). Pages ship only the top
 * row of the menu so their content starts early in the HTML (agents and crawlers that read only the first part of a
 * page reach it); main.js loads the submenus from here once per visit and puts each into its top item.
 */
$Module = array( 'name' => 'navmenu' );

$ViewList = array();
$ViewList['sub'] = array(
    'script' => 'sub.php',
    'params' => array() );
