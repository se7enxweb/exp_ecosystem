{**** ep image editor *****}
{* The image editor only works on an image that is already stored; a new one (registration, a new object) gets the
   plain upload field, without the editor's dialogs *}
{run-once}
{if and( is_set( $ezie_ajax_response )|not(), $attribute.content.original.is_valid )}
    {include uri='design:ezie/gui.tpl' attribute=$attribute}
{/if}
{/run-once}

{default attribute_base='ContentObjectAttribute'}
    {let attribute_content=$attribute.content}

    {* Current image. *}
    <div class="mb-3">
        {* <label class="form-label">{'Current image'|i18n( 'design/standard/content/datatype' )}:</label> *}
        {section show=$attribute_content.original.is_valid}
            <table class="table table-sm table-bordered align-middle">
                <thead>
                    <tr>
                        <th scope="col">{'Preview'|i18n( 'design/standard/content/datatype' )}</th>
                        <th scope="col">{'Filename'|i18n( 'design/standard/content/datatype' )}</th>
                        <th scope="col">{'MIME type'|i18n( 'design/standard/content/datatype' )}</th>
                        <th scope="col">{'Size'|i18n( 'design/standard/content/datatype' )}</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>{attribute_view_gui image_class=ezini( 'ImageSettings', 'DefaultEditAlias', 'content.ini' ) attribute=$attribute}
                        </td>
                        <td>{$attribute.content.original.original_filename|wash( xhtml )}</td>
                        <td>{$attribute.content.original.mime_type|wash( xhtml )}</td>
                        <td>{$attribute.content.original.filesize|si( byte )}</td>
                    </tr>
                </tbody>
            </table>

            {* Edit button *}
            <input type="button" class="btn btn-gradient mb-2 ezieEdit"
                name="ezieEdit[{array( "ezie/prepare", $attribute.contentobject_id, $attribute.language_code, $attribute.id, $attribute.version )|implode( '/' )|ezurl( no )}]"
                id="ezieEdit_{$attribute.id}_{$attribute.version}_{$attribute.contentobject_id}"
                value="{'Edit'|i18n( 'design/standard/ezie' )}" {if $attribute_content.original.is_valid|not}
                disabled="disabled" {/if} />

        {section-else}
            <p class="form-text">{'There is no image file.'|i18n( 'design/standard/content/datatype' )}</p>
        {/section}

        {* Remove image button *}
        {section show=$attribute_content.original.is_valid}
            <input class="btn btn-secondary-custom" type="submit" name="CustomActionButton[{$attribute.id}_delete_image]"
                value="{'Remove image'|i18n( 'design/standard/content/datatype' )}" />
        {section-else}
            <input class="btn btn-tertiary-custom" type="submit" name="CustomActionButton[{$attribute.id}_delete_image]"
                value="{'Remove image'|i18n( 'design/standard/content/datatype' )}" disabled="disabled" />
        {/section}

        {* New image file for upload. *}
        <div class="mb-3">
            <input type="hidden" name="MAX_FILE_SIZE"
                value="{$attribute.contentclass_attribute.data_int1|mul( 1024, 1024 )}" />
            <label
                for="ezcoa-{if ne( $attribute_base, 'ContentObjectAttribute' )}{$attribute_base}-{/if}{$attribute.contentclassattribute_id}_{$attribute.contentclass_attribute_identifier}_file"
                class="form-label">{'New image file for upload'|i18n( 'design/standard/content/datatype' )}:</label>
            <input
                id="ezcoa-{if ne( $attribute_base, 'ContentObjectAttribute' )}{$attribute_base}-{/if}{$attribute.contentclassattribute_id}_{$attribute.contentclass_attribute_identifier}_file"
                class="form-control ezcc-{$attribute.object.content_class.identifier} ezcca-{$attribute.object.content_class.identifier}_{$attribute.contentclass_attribute_identifier}"
                name="{$attribute_base}_data_imagename_{$attribute.id}" type="file" />
        </div>

        {* Alternative image text. *}
        <div class="mb-3">
            <label
                for="ezcoa-{if ne( $attribute_base, 'ContentObjectAttribute' )}{$attribute_base}-{/if}{$attribute.contentclassattribute_id}_{$attribute.contentclass_attribute_identifier}_alttext"
                class="form-label">{'Alternative image text'|i18n( 'design/standard/content/datatype' )}:</label>
            <input
                id="ezcoa-{if ne( $attribute_base, 'ContentObjectAttribute' )}{$attribute_base}-{/if}{$attribute.contentclassattribute_id}_{$attribute.contentclass_attribute_identifier}_alttext"
                class="form-control ezcc-{$attribute.object.content_class.identifier} ezcca-{$attribute.object.content_class.identifier}_{$attribute.contentclass_attribute_identifier}"
                name="{$attribute_base}_data_imagealttext_{$attribute.id}" type="text"
                value="{$attribute_content.alternative_text|wash(xhtml)}" />
        </div>
    </div>
    {/let}
{/default}