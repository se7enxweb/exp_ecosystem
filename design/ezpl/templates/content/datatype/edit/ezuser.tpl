{default attribute_base=ContentObjectAttribute}

{* User ID. *}
<div class="mb-3 d-flex gap-2">
    <label class="form-label">{'User ID'|i18n( 'design/standard/content/datatype' )}:</label>
    <p class="form-text">{$attribute.content.contentobject_id}</p>
</div>

{if ne( $attribute_base, 'ContentObjectAttribute' )}
    {def $id_base = concat( 'ezcoa-', $attribute_base, '-', $attribute.contentclassattribute_id, '_', $attribute.contentclass_attribute_identifier )}
{else}
    {def $id_base = concat( 'ezcoa-', $attribute.contentclassattribute_id, '_', $attribute.contentclass_attribute_identifier )}
{/if}

<div class="mb-3">

    {* Username. *}
    <div class="mb-3">
        <label for="{$id_base}_login" class="form-label">{'Username'|i18n( 'design/standard/content/datatype' )}:</label>
        {if $attribute.content.has_stored_login}
            <input id="{$id_base}_login" type="text" name="{$attribute_base}_data_user_login_{$attribute.id}_stored_login"
                class="form-control" value="{$attribute.content.login|wash()}" disabled="disabled" />
            <input id="{$id_base}_login_hidden" type="hidden" name="{$attribute_base}_data_user_login_{$attribute.id}"
                value="{$attribute.content.login|wash()}" />
        {else}
            <input id="{$id_base}_login"
                class="form-control ezcc-{$attribute.object.content_class.identifier} ezcca-{$attribute.object.content_class.identifier}_{$attribute.contentclass_attribute_identifier}"
                type="text" name="{$attribute_base}_data_user_login_{$attribute.id}" 
                value="{$attribute.content.login|wash()}" />
        {/if}
    </div>

    {* Password #1. *}
    <div class="mb-3">
        <label for="{$id_base}_password" class="form-label">{'Password'|i18n( 'design/standard/content/datatype' )}:</label>
        <input id="{$id_base}_password"
            class="form-control ezcc-{$attribute.object.content_class.identifier} ezcca-{$attribute.object.content_class.identifier}_{$attribute.contentclass_attribute_identifier}"
            type="password" name="{$attribute_base}_data_user_password_{$attribute.id}" 
            value="{if $attribute.content.original_password}{$attribute.content.original_password|wash}{else}{if $attribute.content.has_stored_login}_ezpassword{/if}{/if}" />
    </div>

    {* Password #2. *}
    <div class="mb-3">
        <label for="{$id_base}_password_confirm" class="form-label">{'Confirm password'|i18n( 'design/standard/content/datatype' )}:</label>
        <input id="{$id_base}_password_confirm"
            class="form-control ezcc-{$attribute.object.content_class.identifier} ezcca-{$attribute.object.content_class.identifier}_{$attribute.contentclass_attribute_identifier}"
            type="password" name="{$attribute_base}_data_user_password_confirm_{$attribute.id}" 
            value="{if $attribute.content.original_password_confirm}{$attribute.content.original_password_confirm|wash}{else}{if $attribute.content.has_stored_login}_ezpassword{/if}{/if}" />
    </div>

    {* Email. *}
    <div class="mb-3">
        <label for="{$id_base}_email" class="form-label">{'Email'|i18n( 'design/standard/content/datatype' )}:</label>
        <input id="{$id_base}_email"
            class="form-control ezcc-{$attribute.object.content_class.identifier} ezcca-{$attribute.object.content_class.identifier}_{$attribute.contentclass_attribute_identifier}"
            type="text" name="{$attribute_base}_data_user_email_{$attribute.id}" 
            value="{$attribute.content.email|wash( xhtml )}" />
    </div>

    {* Email #2. Require e-mail confirmation *}
    {if ezini( 'UserSettings', 'RequireConfirmEmail' )|eq( 'true' )}
        <div class="mb-3">
            <label for="{$id_base}_email_confirm" class="form-label">{'Confirm email'|i18n( 'design/standard/content/datatype' )}:</label>
            <input id="{$id_base}_email_confirm"
                class="form-control ezcc-{$attribute.object.content_class.identifier} ezcca-{$attribute.object.content_class.identifier}_{$attribute.contentclass_attribute_identifier}"
                type="text" name="{$attribute_base}_data_user_email_confirm_{$attribute.id}" 
                value="{cond( ezhttp_hasvariable( concat( $attribute_base, '_data_user_email_confirm_', $attribute.id ), 'post' ), ezhttp( concat( $attribute_base, '_data_user_email_confirm_', $attribute.id ), 'post')|wash( xhtml ), $attribute.content.email|wash )}" />
        </div>
    {/if}

</div>

{* Status *}
<div class="mb-3">
    <label class="form-label">{'Current account status:'|i18n( 'design/standard/content/datatype' )}
        {if $attribute.content.is_enabled}
            <span class="userstatus-enabled">{'enabled'|i18n( 'design/standard/content/datatype' )}</span>
        {else}
            <span class="userstatus-disabled">{'disabled'|i18n( 'design/standard/content/datatype' )}</span>
        {/if}
    </label>
</div>

{/default}