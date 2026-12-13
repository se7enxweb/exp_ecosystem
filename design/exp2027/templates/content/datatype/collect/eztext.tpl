{default attribute_base='ContentObjectAttribute'}

{let data_text=cond( is_set( $#collection_attributes[$attribute.id] ), $#collection_attributes[$attribute.id].data_text, $attribute.content )}

<div class="mb-3">
  <textarea class="form-control" name="{$attribute_base}_data_text_{$attribute.id}" cols="70"
    rows="{$attribute.contentclass_attribute.data_int1}"
    aria-label="{$attribute.contentclass_attribute.name|wash}">{$data_text|wash}</textarea>
</div>

{/let}
{/default}