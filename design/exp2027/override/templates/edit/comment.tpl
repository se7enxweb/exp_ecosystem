<section class="py-5">

    <div class="content-edit">
        <div class="class-comment">

            <form enctype="multipart/form-data" method="post"
                action={concat( "/content/edit/", $object.id, "/", $edit_version, "/", $edit_language|not|choose( concat( $edit_language, "/" ), '' ) )|ezurl}>

                <div class="mb-4">
                    <h1 class="h3">
                        {"Edit %1 - %2"|i18n("design/ezwebin/edit/comment",,array( $class.name|wash(), $object.name|wash() ) )}
                    </h1>
                </div>

                {include uri="design:content/edit_validation.tpl"}

                {* Subject *}
                {def $attribute=$object.data_map.subject}
                <div class="mb-3">
                    <label for="subject_{$attribute.id}"
                        class="form-label">{$attribute.contentclass_attribute.name}</label>
                    <input type="hidden" name="ContentObjectAttribute_id[]" value="{$attribute.id}" />
                    <input id="subject_{$attribute.id}" type="text" class="form-control"
                        name="ContentObjectAttribute_ezstring_data_text_{$attribute.id}" value="" />
                </div>

                {* Author *}
                {def $current_user=fetch( 'user', 'current_user' )
                     $attribute=$object.data_map.author}
                <div class="mb-3">
                    {if $current_user.is_logged_in}
                        <input type="hidden" name="ContentObjectAttribute_ezstring_data_text_{$attribute.id}"
                            value="{$current_user.contentobject.name|wash}" />
                    {else}
                        <label for="author_{$attribute.id}"
                            class="form-label">{$attribute.contentclass_attribute.name}</label>
                        <input type="hidden" name="ContentObjectAttribute_id[]" value="{$attribute.id}" />
                        <input id="author_{$attribute.id}" type="text" class="form-control"
                            name="ContentObjectAttribute_ezstring_data_text_{$attribute.id}" value="" />
                    {/if}
                </div>

                {* Message *}
                {def $attribute=$object.data_map.message}
                <div class="mb-4">
                    <label for="message_{$attribute.id}"
                        class="form-label">{$attribute.contentclass_attribute.name}</label>
                    <input type="hidden" name="ContentObjectAttribute_id[]" value="{$attribute.id}" />
                    <textarea id="message_{$attribute.id}" class="form-control" rows="10"
                        name="ContentObjectAttribute_data_text_{$attribute.id}"></textarea>
                </div>

                {* Buttons *}
                <div class="d-flex gap-2 flex-wrap">
                    <button type="submit" name="DiscardButton"
                        class="btn btn-secondary-custom rounded-pill">{'Discard'|i18n('design/ezwebin/edit/comment')}</button>
                    <input type="hidden" name="MainNodeID" value="{$main_node_id}" />
                    <input type="hidden" name="DiscardConfirm" value="0" />
                    <button type="submit" name="PublishButton"
                        class="btn btn-gradient">{'Send for publishing'|i18n('design/ezwebin/edit/comment')}</button>
                </div>

            </form>

        </div>
    </div>

</section>