{* The text version of a page (layout.ini [text], /layout/set/text/<page path>) for AI agents and other readers that
   fetch HTML: the page's content only, with its title, the address of the full page and nothing before it, no header,
   menu, styles or scripts. Not indexed by search engines; the full page is the canonical one. Its links lead to the
   text versions of the pages they name (ezurl keeps the layout), so a reader stays on light pages. *}
{def $tl_node = cond( is_set( $module_result.node_id ), fetch( 'content', 'node', hash( 'node_id', $module_result.node_id ) ), false() )
     $tl_url = concat( 'https://', ezsys( 'hostname' ), '/', cond( $tl_node, $tl_node.url_alias, '' ) )
     $tl_title = cond( $tl_node, $tl_node.name, ezini( 'SiteSettings', 'SiteName' ) )}
<!DOCTYPE html>
<html lang="{$site.http_equiv.Content-language|wash}">
<head>
<meta charset="utf-8">
<title>{$tl_title|wash} - text version</title>
<meta name="robots" content="noindex, follow">
<link rel="canonical" href="{$tl_url|wash}">
</head>
<body>
<p>Text version of <a href="{$tl_url|wash}">{$tl_url|wash}</a>. Site index for agents: <a href={'/llms.txt'|ezroot( 'no', 'full' )}>{'/llms.txt'|ezroot( 'no', 'full' )}</a>.</p>
<main>
{$module_result.content}
</main>
</body>
</html>
{undef $tl_node $tl_url $tl_title}
