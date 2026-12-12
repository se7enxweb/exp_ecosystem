{* Link - Line view *}

<div class="content-view-line">
    <div class="class-link">
        {if $node.object.data_map.category_image.has_content|eq(true())}
            <div class="category_image {$node.url|explode('/')|implode('-')}">
	        {def $category_image=fetch( 'content', 'node', hash( 'node_id', $node.data_map.category_image.content.relation_list.0.node_id ) )}
                {if and( $category_image, is_set( $category_image.data_map.image ) )}{attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$category_image.data_map.image}{/if}

                {* $node.data_map.category_image.content.main_node.data_map.image.content.original.url|attribute(show,1) *}
                {* $node.data_map.category_image.content|attribute(show,1) *}
            </div>
        {else}
	    {def $category_image=fetch( 'content', 'node', hash( 'node_id', 68915 ) )}
            <div class="category_image {$node.url|explode('/')|implode('-')}">
                {if and( $category_image, is_set( $category_image.data_map.image ) )}{attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$category_image.data_map.image}{/if}

                {* $node.data_map.category_image.content.main_node.data_map.image.content.original.url|attribute(show,1) *}
                {* $node.data_map.category_image.content|attribute(show,1) *}
            </div>
        {/if}

    <h2>{$node.name|wash}</h2>

    {if $node.data_map.description.has_content}
        <div class="attribute-long">
            {attribute_view_gui attribute=$node.data_map.description}
        </div>
    {/if}

    {if $node.data_map.location.has_content}
        <div class="attribute-link">
            <p><a href="{$node.data_map.location.content}"{if $node.data_map.open_in_new_window.content|eq( true() )} target="_blank"{/if}>{if $node.data_map.location.data_text|count|gt( 0 )}{$node.data_map.location.data_text|wash}{else}{$node.data_map.location.content|wash}{/if}</a></p>
        </div>
    {/if}

    {if or( $node.object.can_edit, $node.object.can_remove)}
    <div class="controls">
        <form action={"/content/action"|ezurl} method="post">
        {if $node.object.can_edit}
            <input type="image" name="EditButton" src={"edit.gif"|ezimage} alt="Edit" />
            <input type="hidden" name="ContentObjectLanguageCode" value="{$node.object.current_language}" />
        {/if}
                 
        {if $node.object.can_remove}
            <input type="image" name="ActionRemove" src={"trash.gif"|ezimage} alt="Remove" />
        {/if}
            <input type="hidden" name="ContentObjectID" value="{$node.object.id}" />
              <input type="hidden" name="NodeID" value="{$node.node_id}" />
              <input type="hidden" name="ContentNodeID" value="{$node.node_id}" />
        </form>
    </div>
    {/if}

    </div>
</div>