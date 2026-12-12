<div class="changelog-entry" id="changelog-entry-{$node.object.id}">
  <h3 class="h4 changelog-entry__title"><a href={$node.url_alias|ezurl} class="">
  {$node.data_map.name.content|wash} {$node.data_map.version.content|wash}{if $node.data_map.subversion.content|ne('')} {$node.data_map.subversion.content|wash}{/if}</a>
    <a href="#changelog-entry-{$node.object.id}" class="icon-link">
      <i class="bi bi-link-45deg"></i>
    </a>
  </h3>
  <p class="changelog-entry__date">{$node.object.modified|datetime('custom', '%Y/%m/%d @ %H:%i:%s %T')}</p>
  {if $node.object.data_map.full.has_content}
    <div class="changelog-entry__content">
        {attribute_view_gui attribute=$node.data_map.full}
    </div>
  {/if}
  {if $node.object.data_map.release.has_content}
    <div class="changelog-entry__content">
        <p><b>Download Release:</b> {attribute_view_gui attribute=$node.data_map.release}</p>
    </div>
  {/if}
  {if $node.object.data_map.changelog_items.has_content}
  <div class="changelog-entry__content">
  <h2 class="h5 changelog-entry__title"><span class="">Changelog Details</span></h2>
  <p></p>
    {attribute_view_gui attribute=$node.data_map.changelog_items}
  </div>
  {/if}
</div>
