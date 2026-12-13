{if or( is_set( $node_view_count_limit )|not,
        and( is_set( $node_view_count_limit ), $node.view_count|ge( $node_view_count_limit ) ) )}
<div class="attribute-footer" style="margin-top: 2.3rem;">
  Page Views: {$node.view_count}
</div>
{/if}
