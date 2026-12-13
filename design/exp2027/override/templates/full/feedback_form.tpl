<section class="py-5">
        <div class="row justify-content-center px-3">
                <div class="col-12 col-md-8 col-xl-6 card border-0 shadow">
                        <div class="card-body py-4">
                                {* Category image and description *}
                                {if $node.object.data_map.category_image.has_content|eq(true())}
                                        <div class="mb-3 category_image">
                                                {attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$node.data_map.category_image.content.main_node.data_map.image}
                                        </div>
                                {/if}

                                {* Header with title *}
                                <h1 class="h3 mb-3">{$node.name|wash()}</h1>

                                {* Validation messages *}
                                {include name=Validation uri='design:content/collectedinfo_validation.tpl'
                         class='alert alert-warning'
                         validation=$validation collection_attributes=$collection_attributes}

                                {if $node.object.data_map.description.has_content}
                                        <p class="text-muted mb-4">
                                                {attribute_view_gui attribute=$node.data_map.description}
                                        </p>
                                {/if}

                                <form method="post" action={"content/action"|ezurl} class="row g-3">

                                        <div class="col-12">
                                                <label
                                                        class="form-label">{$node.data_map.sender_name.contentclass_attribute.name}</label>
                                                {attribute_view_gui attribute=$node.data_map.sender_name}
                                        </div>

                                        <div class="col-12">
                                                <label
                                                        class="form-label">{$node.data_map.email.contentclass_attribute.name}</label>
                                                {attribute_view_gui attribute=$node.data_map.email}
                                        </div>

                                        <div class="col-12">
                                                <label
                                                        class="form-label">{$node.data_map.subject.contentclass_attribute.name}</label>
                                                {attribute_view_gui attribute=$node.data_map.subject}
                                        </div>

                                        <div class="col-12">
                                                <label
                                                        class="form-label">{$node.data_map.message.contentclass_attribute.name}</label>
                                                {attribute_view_gui attribute=$node.data_map.message}
                                        </div>

                                        <div class="col-12 mt-3">
                                                <input type="submit" class="btn btn-gradient rounded-pill"
                                                        name="ActionCollectInformation"
                                                        value="{"Send form"|i18n("design/ezwebin/full/feedback_form")}" />
                                                <input type="hidden" name="ContentNodeID" value="{$node.node_id}" />
                                                <input type="hidden" name="ContentObjectID" value="{$node.object.id}" />
                                                <input type="hidden" name="ViewMode" value="full" />
                                        </div>

                                </form>
                        </div>
                </div>
        </div>
</section>