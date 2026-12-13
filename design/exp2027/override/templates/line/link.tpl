<div class="d-flex align-items-center justify-content-between mb-3 gap-3 decorative-header">
    <h2 class="h5 mb-0">
        <a href={$node.url_alias|ezurl} class="text-decoration-none">
            {$node.name|wash}
        </a>
    </h2>
    {if $node.object.data_map.category_image.has_content|eq(true())}
        {def $category_image=fetch('content', 'node', hash('node_id', $node.data_map.category_image.content.relation_list.0.node_id))}
        <div class="category_image flex-shrink-0">
            {if and( $category_image, is_set( $category_image.data_map.image ) )}{attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$category_image.data_map.image}{/if}
        </div>
    {else}
        {def $category_image=fetch('content', 'node', hash('node_id', 68915))}
        <div class="category_image flex-shrink-0">
            {if and( $category_image, is_set( $category_image.data_map.image ) )}{attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$category_image.data_map.image}{/if}
        </div>
    {/if}
</div>

{if $node.data_map.description.has_content}
    <div class="mb-2 text-muted">
        {attribute_view_gui attribute=$node.data_map.description}
    </div>
{/if}

{if $node.data_map.location.has_content}
    <div class="mb-3">
        <a href="{$node.data_map.location.content}" class="link-primary"
            {if $node.data_map.open_in_new_window.content|eq(true)} target="_blank" {/if}>
            {if $node.data_map.location.data_text|count|gt(0)}
                {$node.data_map.location.data_text|wash}
            {else}
                {$node.data_map.location.content|wash}
            {/if}
        </a>
    </div>
{/if}

{if or($node.object.can_edit, $node.object.can_remove)}
    <div class="d-flex gap-2 mb-3">
        <form action={"/content/action"|ezurl} method="post" class="d-inline-flex gap-1">
            {if $node.object.can_edit}
                <button type="submit" name="EditButton" class="btn btn-sm btn-secondary" title="Edit">
                    <img src={"edit.gif"|ezimage} alt="Edit" />
                </button>
                <input type="hidden" name="ContentObjectLanguageCode" value="{$node.object.current_language}" />
            {/if}

            {if $node.object.can_remove}
                <button type="submit" name="ActionRemove" class="btn btn-sm btn-danger" title="Remove">
                    <img src={"trash.gif"|ezimage} alt="Remove" />
                </button>
            {/if}

            <input type="hidden" name="ContentObjectID" value="{$node.object.id}" />
            <input type="hidden" name="NodeID" value="{$node.node_id}" />
            <input type="hidden" name="ContentNodeID" value="{$node.node_id}" />
        </form>
    </div>
{/if}