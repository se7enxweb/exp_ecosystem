{let search=false()}
{section show=$use_template_search}
    {set page_limit=10}
    {set search=fetch(content,search,
        hash(text,$search_text,
            section_id,$search_section_id,
            subtree_array,$search_subtree_array,
            sort_by,array('modified',false()),
            offset,$view_parameters.offset,
            limit,$page_limit))}
    {set search_result=$search['SearchResult']}
    {set search_count=$search['SearchCount']}
    {set stop_word_array=$search['StopWordArray']}
    {set search_data=$search}
{/section}

<section class="py-5">
    <h1 class="h3 text-center">{"Search"|i18n("design/ezwebin/content/search")}</h1>
    <p class="text-muted mb-5 text-center">
        {"Enter keywords below to search content."|i18n("design/ezwebin/content/search")}
    </p>

    <form action={"/content/search/"|ezurl} method="get">

        {* Hidden fields *}
        <input type="hidden" name="SubTreeArray" value="425">

        <div class="input-group mb-3">
            <input type="text" class="form-control form-control-lg" style="border-bottom-left-radius: 50rem; border-top-left-radius: 50rem;" placeholder="Type keywords…" id="Search" name="SearchText" value="{$search_text|wash}">
            <button class="btn btn-gradient btn-lg" type="submit" name="SearchButton">{"Search"|i18n("design/ezwebin/content/search")}</button>
        </div>

        {section show=$stop_word_array}
        <div class="mb-3">
            <div class="alert alert-warning py-2 mb-0" role="alert">
                <small class="text-muted">
                    {"The following words were excluded from the search:"|i18n("design/ezwebin/content/search")}
                    {section name=StopWord loop=$stop_word_array}
                        {$StopWord:item.word|wash}{delimiter}, {/delimiter}
                    {/section}
                </small>
            </div>
        </div>
        {/section}

        {switch name=Sw match=$search_count}
        {case match=0}
        <div class="mb-3">
            <div class="alert alert-warning">
                <h5 class="mb-2">{'No results found for "%1".'|i18n("design/ezwebin/content/search",,array($search_text|wash))}</h5>
                <p class="mb-1">{'Search tips'|i18n('design/ezwebin/content/search')}</p>
                <ul class="mb-0 ps-3">
                    <li>{'Check spelling of keywords.'|i18n('design/ezwebin/content/search')}</li>
                    <li>{'Try changing some keywords (eg, "car" instead of "cars").'|i18n('design/ezwebin/content/search')}</li>
                    <li>{'Try searching with less specific keywords.'|i18n('design/ezwebin/content/search')}</li>
                    <li>{'Reduce number of keywords to get more results.'|i18n('design/ezwebin/content/search')}</li>
                </ul>
            </div>
        </div>
        {/case}
        {case}
        <div class="mb-3">
            <div class="alert alert-info">
                <h5 class="mb-0">{'Search for "%1" returned %2 matches'|i18n("design/ezwebin/content/search",,array($search_text|wash,$search_count))}</h5>
            </div>
        </div>
        {/case}
        {/switch}

        {section name=SearchResult loop=$search_result sequence=array(bglight,bgdark)}
        <div class="mb-2">
            {node_view_gui view=line sequence=$:sequence use_url_translation=$use_url_translation content_node=$:item}
        </div>
        {/section}

        <div class="mt-4">
            {include name=Navigator
                uri='design:navigator/google.tpl'
                page_uri='/content/search'
                page_uri_suffix=concat('?SubTreeArray=','425&','SearchText=',$search_text|urlencode,$search_timestamp|gt(0)|choose('',concat('&SearchTimestamp=',$search_timestamp)))
                item_count=$search_count
                view_parameters=$view_parameters
                item_limit=$page_limit}
        </div>
    </form>
</section>