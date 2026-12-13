(function ($) {
    'use strict';

    // hero Active Home Four 
    $('.hero_list').owlCarousel({
        loop: true,
        autoplay: true,
        smartSpeed: 1800,
        autoplayTimeout: 18500,
        margin: 10,
        dots: false,
        nav: true,
        navText: ["<i class='bi bi-chevron-left''></i>", "<i class='bi bi-chevron-right''></i>"],
        responsive: {
            0: {
                items: 1,
		autoHeight:false
            },
            768: {
                items: 1
            },
            992: {
                items: 1
            },
            1000: {
                items: 1
            },
            1920: {
                items: 1
            }
        }
    }) 

})(jQuery);

