{* Home page hero, 2026-12-02: one high-resolution screenshot in place of the image slider (the slider stays on
   /about/introduction, see full/layout_home.tpl). The screenshot is the folder edit view of the Exponential 6.0.15
   administration on the public demo (edit.demo.exponential.earth, folder "Archives"), taken at 2x: 2880 x 1800, WebP
   with a JPEG fallback, 1440 px versions for smaller screens. Images: images/exp/img/admin-folder-edit-20261202-*.
   A click or tap opens it full size in an overlay (Bootstrap's modal classes, no Bootstrap JavaScript): the big X,
   Escape and a click on the backdrop close it; focus moves to the X and returns to the image link.
   Script: javascript/heroimage-20261212.js. Without JavaScript the link opens the full-size image. No styles of its
   own: Bootstrap utility classes and main.css's hero styles. *}
{def $hi_1440_webp="exp/img/admin-folder-edit-20261202-1440.webp"|ezimage( no )
     $hi_2880_webp="exp/img/admin-folder-edit-20261202-2880.webp"|ezimage( no )
     $hi_1440_jpg="exp/img/admin-folder-edit-20261202-1440.jpg"|ezimage( no )
     $hi_2880_jpg="exp/img/admin-folder-edit-20261202-2880.jpg"|ezimage( no )}
{* For pagelayout.tpl: preload exactly the WebP candidate the <source> below will pick, before any stylesheet *}
{ezpagedata_set( 'hero_preload_srcset', concat( $hi_1440_webp, ' 1440w, ', $hi_2880_webp, ' 2880w' ) )}
{ezpagedata_set( 'hero_preload_sizes', '(max-width: 1400px) 100vw, 1320px' )}
<div class="hero-slide">
    <a class="d-block js-hero-zoom" href="{$hi_2880_webp}" aria-haspopup="dialog" aria-controls="heroImageModal"
       aria-label="Open the screenshot full size: editing a folder in the Exponential 6.0.15 administration">
        <picture>
            <source type="image/webp" srcset="{$hi_1440_webp} 1440w, {$hi_2880_webp} 2880w" sizes="(max-width: 1400px) 100vw, 1320px">
            <img src="{$hi_1440_jpg}" srcset="{$hi_1440_jpg} 1440w, {$hi_2880_jpg} 2880w" sizes="(max-width: 1400px) 100vw, 1320px"
                 class="hero-img" width="2880" height="1800" loading="eager" decoding="async" fetchpriority="high"
                 alt="Editing a folder in the Exponential 6.0.15 administration: the edit form with its fields, the publish buttons and the side columns">
        </picture>
    </a>
</div>
<div class="modal fade" id="heroImageModal" tabindex="-1" role="dialog" aria-modal="true" aria-hidden="true" hidden
     aria-label="Screenshot: editing a folder in the Exponential 6.0.15 administration">
    <div class="modal-dialog modal-fullscreen">
        <div class="modal-content bg-transparent border-0">
            <div class="modal-header border-0 justify-content-end">
                <button type="button" class="btn-close btn-close-white opacity-100 fs-1 js-hero-zoom-close" aria-label="Close the screenshot"></button>
            </div>
            <div class="modal-body d-flex align-items-center justify-content-center p-2 p-md-4 pt-0 js-hero-zoom-body">
                <picture>
                    <source type="image/webp" srcset="{$hi_2880_webp}">
                    <img src="{$hi_2880_jpg}" class="img-fluid rounded-3 shadow" width="2880" height="1800" loading="lazy" decoding="async"
                         alt="Editing a folder in the Exponential 6.0.15 administration, full size">
                </picture>
            </div>
        </div>
    </div>
</div>
<script src={"javascript/heroimage-20261212.js"|ezdesign} defer></script>
{undef $hi_1440_webp $hi_2880_webp $hi_1440_jpg $hi_2880_jpg}
