<section class="py-5">
    <div class="row justify-content-center px-3">
        <div class="col-12 col-lg-8 col-xl-6 card border-0 shadow">
            <div class="card-body py-4">
                <form enctype="multipart/form-data" action={"/user/register/"|ezurl} method="post" name="Register">
                    <h1 class="h3">{"Register user"|i18n("design/ezwebin/user/register")}</h1>
                    <p class="text-muted mb-4">
                        {"Please fill in the form below to register a new user."|i18n("design/ezwebin/user/register")}
                    </p>
                    {if and( and( is_set( $checkErrNodeId ), $checkErrNodeId ), eq( $checkErrNodeId, true() ) )}
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <p>[{currentdate()|l10n( shortdatetime )}]</span> {$errMsg}</p>
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    {/if}
                    {if $validation.processed}
                        {if $validation.attributes|count|gt(0)}
                            <div class="alert alert-warning alert-dismissible fade show" role="alert">
                                <h4>{"Input did not validate"|i18n("design/ezwebin/user/register")}</h4>
                                <ul class="mb-0">
                                    {foreach $validation.attributes as $attribute}
                                        <li>{$attribute.name}: {$attribute.description}</li>
                                    {/foreach}
                                </ul>
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        {else}
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                <p>{"Input was stored successfully"|i18n("design/ezwebin/user/register")}</p>
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        {/if}
                    {/if}

                    {if count($content_attributes)|gt(0)}
                        <div class="row g-3">
                            {foreach $content_attributes as $attribute}
                                <div class="col-12">
                                    <input type="hidden" name="ContentObjectAttribute_id[]" value="{$attribute.id}" />
                                    <label class="form-label">{$attribute.contentclass_attribute.name}</label>
                                    {attribute_edit_gui attribute=$attribute}
                                </div>
                            {/foreach}
                        </div>

                        <div class="d-flex flex-wrap gap-2 mt-4">
                            <input class="btn btn-gradient rounded-pill" type="hidden" name="UserID"
                                value="{$content_attributes[0].contentobject_id}" />
                            <input class="btn btn-secondary-custom rounded-pill" type="submit" id="CancelButton"
                                name="CancelButton" value="{'Discard'|i18n('design/ezwebin/user/register')}"
                                onclick="window.setTimeout( disableButtons, 1 ); return true;" />
                            {if and( is_set( $checkErrNodeId ), $checkErrNodeId )|not()}
                                <input class="btn btn-gradient rounded-pill" type="submit" id="PublishButton"
                                    name="PublishButton" value="{'Register'|i18n('design/ezwebin/user/register')}"
                                    onclick="window.setTimeout( disableButtons, 1 ); return true;" />
                            {else}
                                <input class="btn btn-gradient rounded-pill" type="submit" id="PublishButton"
                                    name="PublishButton" disabled="disabled"
                                    value="{'Register'|i18n('design/ezwebin/user/register')}"
                                    onclick="window.setTimeout( disableButtons, 1 ); return true;" />
                            {/if}
                        </div>
                    {else}
                        <div class="alert alert-warning alert-dismissible fade show" role="alert">
                            <p>{"Unable to register new user"|i18n("design/ezwebin/user/register")}</p>
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                        <input class="btn btn-secondary-custom rounded-pill" type="submit" id="CancelButton"
                            name="CancelButton" value="{'Back'|i18n('design/ezwebin/user/register')}"
                            onclick="window.setTimeout( disableButtons, 1 ); return true;" />
                    {/if}
                </form>
            </div>
        </div>
    </div>
</section>

{literal}
    <script type="text/javascript">
        function disableButtons() {
            document.getElementById('PublishButton').disabled = true;
            document.getElementById('CancelButton').disabled = true;
        }
    </script>
{/literal}