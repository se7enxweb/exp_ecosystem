{* Organization Folder - Line view *}

<div class="content-view-line">
    <div class="class-folder-org">
      <div class="org-logo">
        <img src={"images/ezpublishicon.png"|ezdesign()} alt="{$node.name|wash()}">
      </div>
      
      <h2><a href={$node.url_alias|ezurl}>{$node.name|wash()}</a></h2>

       {section show=$node.data_map.short_description.content.is_empty|not}
        <div class="attribute-short">
        {attribute_view_gui attribute=$node.data_map.short_description}
        </div>
       {/section}

       {section show=$node.data_map.description.content.is_empty|not}
        <div class="attribute-short">
        {attribute_view_gui attribute=$node.data_map.description}
        </div>
       {/section}

       <div class="learn-more">
            <p><a href={$node.url_alias|ezurl}>{"See Extensions"|i18n("design/base")}</a></p>
        </div>

    </div>
</div>
