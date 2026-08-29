$(document).ready(function() {
    // 导航栏滚动效果
    $(window).scroll(function() {
        if ($(this).scrollTop() > 50) {
            $('.navbar').addClass('navbar-scrolled');
        } else {
            $('.navbar').removeClass('navbar-scrolled');
        }
    });

    // 移动端导航菜单切换
    $('.navbar-toggle').click(function() {
        $(this).toggleClass('active');
        $('.navbar-menu').toggleClass('active');
        
        // 切换汉堡菜单图标
        if ($(this).hasClass('active')) {
            $('.toggle-icon').css('background', 'transparent');
            $('.toggle-icon::before').css('transform', 'rotate(45deg)');
            $('.toggle-icon::after').css('transform', 'rotate(-45deg)');
        } else {
            $('.toggle-icon').css('background', 'white');
            $('.toggle-icon::before').css('transform', 'translateY(-8px)');
            $('.toggle-icon::after').css('transform', 'translateY(8px)');
        }
    });

    // 关闭移动菜单当点击菜单项
    $('.nav-link').click(function() {
        if ($(window).width() <= 768) {
            $('.navbar-toggle').removeClass('active');
            $('.navbar-menu').removeClass('active');
            $('.toggle-icon').css('background', 'white');
            $('.toggle-icon::before').css('transform', 'translateY(-8px)');
            $('.toggle-icon::after').css('transform', 'translateY(8px)');
        }
    });

    // 平滑滚动效果
    $('a[href^="#"]').on('click', function(e) {
        e.preventDefault();
        var target = $(this.hash);
        if (target.length) {
            $('html, body').animate({
                scrollTop: target.offset().top - 70
            }, 800);
        }
    });

    // 返回顶部按钮
    var backToTop = $('<button>', {
        class: 'back-to-top',
        html: '<i class="fas fa-arrow-up"></i>',
        title: '返回顶部'
    }).appendTo('body');

    backToTop.css({
        'position': 'fixed',
        'bottom': '30px',
        'right': '30px',
        'width': '50px',
        'height': '50px',
        'border-radius': '50%',
        'background-color': '#1a73e8',
        'color': 'white',
        'border': 'none',
        'cursor': 'pointer',
        'opacity': '0',
        'visibility': 'hidden',
        'transition': 'all 0.3s ease',
        'z-index': '999',
        'box-shadow': '0 2px 10px rgba(0,0,0,0.1)',
        'display': 'flex',
        'align-items': 'center',
        'justify-content': 'center',
        'font-size': '1.2rem'
    });

    $(window).scroll(function() {
        if ($(this).scrollTop() > 300) {
            backToTop.css({
                'opacity': '1',
                'visibility': 'visible'
            });
        } else {
            backToTop.css({
                'opacity': '0',
                'visibility': 'hidden'
            });
        }
    });

    backToTop.click(function() {
        $('html, body').animate({scrollTop: 0}, 800);
        return false;
    });

    // 导航链接激活状态
    $('.nav-link').click(function() {
        $('.nav-link').removeClass('active');
        $(this).addClass('active');
    });

    // 页面加载动画
    $('body').css('opacity', '0').animate({'opacity': '1'}, 500);
});