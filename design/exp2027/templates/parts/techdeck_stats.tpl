{* The Tech Deck's facts as pills (stylesheets/stackcompare.css .sc-stats, .sc-deck-stats), on the home page section
   #tech-deck (parts/techdeck_card.tpl) and on the deck's own page (override/templates/full/file.tpl, object 6241).
   The "downloads" pill is the kernel's own counter of the PDF (ezbinaryfile.download_count of attribute 70461, raised
   by content/download for every download), read by javascript/techdeck-downloads.js from the ezjscore call
   expecosystem::downloadCount (classes/expecosystemserverfunctions.php) when the page is shown, so a cached page
   still shows the current figure. It stays hidden until a valid figure arrives: no figure, no pill. *}
<ul class="sc-stats sc-deck-stats">
    <li><b>45</b> slides</li>
    <li><b>v1.1</b> 11 November 2026</li>
    <li><b>PDF</b> 476 KB</li>
    <li><b>GNU GPLv2</b> or later</li>
    <li class="sc-deck-downloads" data-exp-download-count={"/ezjscore/call/expecosystem::downloadCount::6241::70461"|ezurl} hidden><b></b> <span>downloads</span></li>
</ul>
{ezscript_load( array( 'techdeck-downloads.js' ) )}
