{default attribute_base=ContentObjectAttribute}

{let data_text=cond( is_set( $#collection_attributes[$attribute.id] ), $#collection_attributes[$attribute.id].data_text, $attribute.content )}

<div class="mb-3">
  <input type="text" class="form-control" name="{$attribute_base}_data_text_{$attribute.id}"
    value="{$data_text|wash(xhtml)}" size="20" aria-label="{$attribute.contentclass_attribute.name|wash}" />
</div>

{/let}
{/default}