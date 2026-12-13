<section class="py-5">
    <article>
        {* Header: title + category image *}
        <div class="mb-4 d-flex align-items-center justify-content-between gap-3 decorative-header">
            <h1 class="h2 mb-0">
                {$node.data_map.title.content|wash()}
            </h1>

            {if $node.object.data_map.category_image.has_content|eq(true())}
                <div class="category_image {$node.url}">
                    {attribute_view_gui image_class=original href=$node.url_alias|ezurl attribute=$node.data_map.category_image.content.main_node.data_map.image}
                </div>
            {else}
                {def $category_image=fetch('content', 'node', hash('node_id', 69090))}
                <div class="category_image {$node.url|explode('/')|implode('-')}">
                    {if and( $category_image, is_set( $category_image.data_map.image ) )}{attribute_view_gui image_class=medium href=$node.url_alias|ezurl attribute=$category_image.data_map.image}{/if}
                </div>
            {/if}
        </div>

        {* Intro / summary *}
        {if $node.data_map.intro.content.is_empty|not}
            <div class="attribute-short mb-4">
                {attribute_view_gui attribute=$node.data_map.intro}
            </div>
        {/if}

        {* Main image *}
        {if eq( ezini( 'article', 'ImageInFullView', 'content.ini' ), 'enabled' )}
            {if $node.data_map.image.has_content}
                <div class="attribute-image mb-4 text-center">
                    {attribute_view_gui attribute=$node.data_map.image image_class=large href=$node.object.data_map.image.content[original].full_path|ezurl lightbox_class="large"}

                    {if $node.data_map.caption.has_content}
                        <div class="caption text-muted mt-2 small">
                            {attribute_view_gui attribute=$node.data_map.caption}
                        </div>
                    {/if}
                </div>
            {/if}
        {/if}

        {* Body content *}
        {if $node.data_map.body.has_content}
            <div class="attribute-long mb-5">
                {attribute_view_gui attribute=$node.data_map.body}
            </div>
        {/if}

        {* Comments section *}
        {if and( is_unset( $versionview_mode ), is_set( $node.data_map.enable_comments ), $node.data_map.enable_comments.data_int )}
            <div class="border rounded p-3 mb-5">
                <h2 class="h5 mb-3">{"Comments"|i18n("design/ezwebin/full/article")}</h2>

                <div class="content-view-children mb-3">
                    {foreach fetch_alias( comments, hash( parent_node_id, $node.node_id ) ) as $comment}
                        <div class="mb-3">
                            {node_view_gui view='line' content_node=$comment}
                        </div>
                    {/foreach}
                </div>

                {if fetch( 'content', 'access', hash( 'access', 'create',
                                                              'contentobject', $node,
                                                              'contentclass_id', 'comment' ) )}
                <form method="post" action={"content/action"|ezurl}>
                    <input type="hidden" name="ClassIdentifier" value="comment" />
                    <input type="hidden" name="NodeID" value="{$node.object.main_node.node_id}" />
                    <input type="hidden" name="ContentLanguageCode"
                        value="{ezini( 'RegionalSettings', 'Locale', 'site.ini')}" />
                    <button type="submit" name="NewButton"
                        class="btn btn-gradient">{"New comment"|i18n('design/ezwebin/full/article')}</button>
                </form>
            {else}
                <p class="text-muted">
                    {'%login_link_startLog in%login_link_end or %create_link_startcreate a user account%create_link_end to comment.'|i18n( 'design/ezwebin/full/article', , hash(
                                    '%login_link_start', concat('<a href="', '/user/login'|ezurl(no), '">'),
                                    '%login_link_end', '</a>',
                                    '%create_link_start', concat('<a href="', "/user/register"|ezurl(no), '">'),
                                    '%create_link_end', '</a>'
                                ) )}
                </p>
            {/if}
        </div>
        {/if}

    </article>
</section>