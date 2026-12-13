{* $attribute.data_text|wash( xhtml )
   $attribute.content|explode('/')[4]|wash( xhtml )
*}
{def $filename=false
     $protocol='https'}
{if $attribute.content|explode('/')[4]|eq('')}
{set $filename=$attribute.content|explode('/')[3]}
{else}
{set $filename=$attribute.content|explode('/')[4]}
{/if}
{if $attribute.content}<a href={concat( $protocol, '://', ezini( 'S3Settings', 'Bucket', 's3.ini' ),'.s3.amazonaws.com/', $attribute.content )|ezurl}>{$filename|wash( xhtml )}</a> {$attribute.data_int|si( byte, 'mega' )}{/if}