{let matrix=$attribute.content}
<ul>
    {section name=Rows loop=$matrix.rows.sequential}
        <li>

            {* COLUMN 0 → subtitle *}
            {if $Rows:item.columns[0]|ne('')}
                <h4 class="h5 changelog-entry__subtitle">
                    {$Rows:item.columns[0]}
                </h4>
            {/if}

            {* COLUMN 1 + 2 → main paragraph *}
            <p>
                {switch match=$Rows:item.columns[1]}
                {case match='+'}
                <span class="changelog-icon added">+</span>
                {/case}
                {case match='-'}
                <span class="changelog-icon fixed">-</span>
                {/case}
                {case match='*'}
                <span class="changelog-icon improved">*</span>
                {/case}
                {case match='!'}
                <span class="changelog-icon attention">!</span>
                {/case}
                {/switch}

                {$Rows:item.columns[2]}
            </p>

            {* OPTIONAL: code block using column 3 *}
            {if $Rows:item.columns[3]|ne('')}
                <pre class="language-bash">{$Rows:item.columns[3]}</pre>
            {/if}

            {* OPTIONAL: Image using column 4 *}
            {if $Rows:item.columns[4]|ne('')}
                {def $image_file_uri = fetch( 'content', 'object', hash(
                    'object_id', $Rows:item.columns[4],
                    'column', 4
                ))}
                {def $image_url = $image_file_uri.current.data_map.image.content.original.url|ezurl}
                <div class="changelog-img-wrap">
                    <img src={$image_url} alt="Screenshot" />
                    <a href={$image_url} class="changelog-img-expand" target="_blank" rel="noopener" title="View full size">
                        <i class="bi bi-arrows-fullscreen"></i>
                    </a>
                </div>
                {undef $image_url}
            {/if}

            {* OPTIONAL: Additional data using column 5 *}
            {if $Rows:item.columns[5]|ne('')}
                <p>{$Rows:item.columns[5]}</p>
            {/if}

        </li>
    {/section}
</ul>
{/let}