{* The newest release of a package line inside any page's text (custom tag exp_latest, content.ini [exp_latest]),
   from the release catalog of exppackagestats, so version numbers in pages never go stale.
     package  Packagist name, e.g. se7enxweb/exponential-platform-nexus
     line     a line (first two parts of a version: 1.3, 2.5, 0.0); empty: the package's newest line
     show     version (default), date, php, synergy, command (an inline code element), link (version as a link to
              its release notes)
   The tag's own text is shown when the catalog does not know the package, so a typo shows the editor's text, not
   nothing. Inline tag: content.ini [exp_latest] IsInline=true. 2026-12-20. *}
{def $xl=fetch( 'exppackagestats', 'latest', hash( 'package', cond( is_set( $package ), $package, '' ), 'line', cond( is_set( $line ), $line, '' ) ) )
     $xl_show=cond( and( is_set( $show ), $show ), $show, 'version' )}
{if $xl}{switch match=$xl_show}{case match='date'}<time datetime="{$xl.time|datetime( 'custom', '%Y-%m-%d' )}">{$xl.time|datetime( 'custom', '%F %j, %Y' )}</time>{/case}{case match='php'}{if is_set( $xl.php_range )}{$xl.php_range|wash}{else}{$xl.php|wash}{/if}{/case}{case match='synergy'}{$xl.synergy|wash}{/case}{case match='command'}<code>{$xl.command|wash}</code>{/case}{case match='link'}<a href="{$xl.release_url|wash}">{$xl.version|wash}</a>{/case}{case}{$xl.version|wash}{/case}{/switch}{else}{$content}{/if}
{undef $xl $xl_show}
