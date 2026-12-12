<div class="imageElement">
    <h4>
        {$object.main_node.name|wash()}
    </h4>
    <figure>
        {attribute_view_gui attribute=$object.main_node.data_map.file width="620" height="440" poster="favicon/favicon-banner.png"}
        <figcaption>{if $object.main_node.data_map.description.has_content}{attribute_view_gui attribute=$object.main_node.data_map.description}{/if}</figcaption>
    </figure>
        {* attribute_view_gui attribute=$object.main_node.data_map.rating *}
</div>
